#!/usr/bin/env python3
"""Fail if generated output.yaml is not exactly the public customer + Tenanted surfaces."""

from __future__ import annotations

import argparse
import json
import os
import sys
from pathlib import Path

try:
    import yaml
except ImportError:  # pragma: no cover
    sys.stderr.write("PyYAML is required: pip install pyyaml\n")
    sys.exit(2)


class OpenAPILoader(yaml.SafeLoader):
    """Keep date-like scalars as strings so invalid example dates cannot abort the check."""


for first_char, resolvers in list(OpenAPILoader.yaml_implicit_resolvers.items()):
    OpenAPILoader.yaml_implicit_resolvers[first_char] = [
        (tag, regexp) for tag, regexp in resolvers if tag != "tag:yaml.org,2002:timestamp"
    ]

HTTP_METHODS = {"get", "put", "post", "delete", "patch", "options", "head", "trace"}
REPO_ROOT = Path(__file__).resolve().parents[1]


def load_allowlist(path: Path) -> set[tuple[str, str]]:
    data = json.loads(path.read_text())
    ops = {(item["method"].lower(), item["path"]) for item in data}
    if len(ops) != len(data):
        raise SystemExit(f"Duplicate operations in {path}")
    return ops


def resolve_allowlist(filename: str, explicit: str | None) -> Path:
    candidates: list[Path] = []
    if explicit:
        candidates.append(Path(explicit))
    env_docs = os.environ.get("DEVELOPER_DOCS")
    if env_docs:
        candidates.append(Path(env_docs) / "openapi" / filename)
    candidates.append(REPO_ROOT.parent / "developer-docs" / "openapi" / filename)
    candidates.append(REPO_ROOT / "scripts" / "public-surfaces" / filename)
    for candidate in candidates:
        if candidate.is_file():
            return candidate
    searched = ", ".join(str(c) for c in candidates)
    raise SystemExit(f"Could not find {filename}. Looked in: {searched}")


def operations_from_spec(path: Path) -> set[tuple[str, str]]:
    spec = yaml.load(path.read_text(), Loader=OpenAPILoader)
    ops: set[tuple[str, str]] = set()
    for route, item in (spec.get("paths") or {}).items():
        if not isinstance(item, dict):
            continue
        for method, operation in item.items():
            if method.lower() in HTTP_METHODS and isinstance(operation, dict):
                ops.add((method.lower(), route))
    return ops


def format_ops(ops: set[tuple[str, str]]) -> str:
    return "\n".join(f"  {method.upper()} {path}" for method, path in sorted(ops))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        default=str(REPO_ROOT / "output.yaml"),
        help="Generated OpenAPI document to check",
    )
    parser.add_argument("--customer-allowlist", help="Path to customer-endpoints.json")
    parser.add_argument("--tenanted-allowlist", help="Path to tenanted-endpoints.json")
    args = parser.parse_args()

    output_path = Path(args.output)
    if not output_path.is_file():
        sys.stderr.write(f"Missing generated spec: {output_path}\n")
        return 1

    customer_path = resolve_allowlist("customer-endpoints.json", args.customer_allowlist)
    tenanted_path = resolve_allowlist("tenanted-endpoints.json", args.tenanted_allowlist)
    customer_ops = load_allowlist(customer_path)
    tenanted_ops = load_allowlist(tenanted_path)
    allowed = customer_ops | tenanted_ops
    generated = operations_from_spec(output_path)

    extra = generated - allowed
    missing_customer = customer_ops - generated
    missing_tenanted = tenanted_ops - generated
    invented_credits = {
        op for op in generated if op[1] in {"/v1/credits", "/v1/credits/{credit_id}"}
    }

    print(f"Allowlists: {customer_path}")
    print(f"            {tenanted_path}")
    print(f"Generated operations: {len(generated)}")
    print(f"  v1 customer: {len(generated & customer_ops)} / {len(customer_ops)}")
    print(f"  tenanted:    {len(generated & tenanted_ops)} / {len(tenanted_ops)}")

    failed = False
    if extra:
        failed = True
        sys.stderr.write("Operations outside the public customer + Tenanted surfaces:\n")
        sys.stderr.write(format_ops(extra) + "\n")
    if missing_customer:
        failed = True
        sys.stderr.write("Documented customer operations missing from output.yaml:\n")
        sys.stderr.write(format_ops(missing_customer) + "\n")
    if missing_tenanted:
        failed = True
        sys.stderr.write("Public Tenanted operations missing from output.yaml:\n")
        sys.stderr.write(format_ops(missing_tenanted) + "\n")
    if invented_credits:
        failed = True
        sys.stderr.write("Invented /v1/credits paths must not be generated:\n")
        sys.stderr.write(format_ops(invented_credits) + "\n")

    real_credit_notes = {
        ("post", "/v1/transactions/{original_transaction_id}/credit_notes"),
        ("put", "/v1/transactions/{original_transaction_id}/credit_notes/{credit_note_id}"),
    }
    missing_credit_notes = real_credit_notes - generated
    if missing_credit_notes:
        failed = True
        sys.stderr.write("Documented credit-note routes missing from output.yaml:\n")
        sys.stderr.write(format_ops(missing_credit_notes) + "\n")

    if failed:
        return 1

    print("Public surface check passed.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
