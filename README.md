# Sanara Example Repository

This repository contains intentionally misconfigured Terraform to demonstrate [Sanara](https://github.com/MayurP16/sanara) — a PR-native Terraform remediation engine for GitHub Actions. Sanara scans Checkov findings on pull requests and automatically proposes validated fixes.

## About Sanara

Sanara automates remediation of Terraform security findings. It integrates with GitHub Actions to scan infrastructure code, apply deterministic fixes, validate patches, and open PRs with changes only when they are safe and explainable.

### Key Features

- **Deterministic Fixes** — Applies structured, validated transforms for known Checkov findings.
- **Validation Before Publish** — Every patch passes `terraform fmt`, `terraform validate`, and `terraform plan` before being proposed.
- **Audit Trail** — Generates artifact bundles with findings, patches, validation results, and remediation decisions.
- **Policy-Controlled Behavior** — Configurable scope, severity thresholds, and fallback options via `.sanara/policy.yml`.
- **LLM Assistance** — Optional model-assisted remediation with strict validation gates (disabled by default).

### Why Sanara?

Security scanners identify issues but leave remediation to developers. Sanara closes this gap by automating fixes, validating them end-to-end, and providing a clear audit trail — reducing security backlog without adding toil.

## How It Works

Sanara runs as a GitHub Action on pull request events:

1. **Scan** — Runs Checkov to identify findings in changed Terraform files.
2. **Remediate** — Applies deterministic fixes or optional LLM-generated patches.
3. **Validate** — Runs `terraform fmt`, `terraform init`, `terraform plan`, and targeted rescans.
4. **Publish** — Opens or updates a PR with validated fixes (or dry-runs for preview).
5. **Advise** — Optionally runs the LLM Advisor for additional security insights.
6. **Audit** — Uploads artifact bundles for review via `actions/upload-artifact`.

## Repository Structure

```
.
├── .github/workflows/
│   └── sanara.yml          # Sanara workflow definition
├── .sanara/
│   ├── policy.yml          # Controls which findings are auto-fixed vs. suggested
│   └── harness.yml         # Terraform init/validate configuration
├── main.tf                 # Primary resource definitions (intentionally vulnerable)
├── variables.tf            # Input variable declarations
├── outputs.tf              # Output value declarations
└── terraform.tf            # Backend and provider configuration
```

## Workflow Configuration

The Sanara action is configured in [`.github/workflows/sanara.yml`](.github/workflows/sanara.yml). It triggers on pull requests, manual dispatch, and pushes to `main`:

```yaml
- uses: MayurP16/sanara@v0.1.0a3
  with:
    publish_dry_run: "false"     # Set to "true" to preview without opening PRs
    plan_required: "false"       # Set to "true" to require terraform plan (needs AWS creds)
    allow_agentic: "false"       # Enable agentic LLM-assisted remediation
    llm_context_mode: "module"   # Context mode for LLM: "module" or "file"
    # llm_provider: "openai"     # LLM provider: "openai" or "anthropic" (optional)
    # anthropic_model: "claude-sonnet-4-6"  # (optional)
    # openai_model: "gpt-4o"                # (optional)
    # agentic_max_attempts: "5"             # (optional)
    # artifacts_dir: "artifacts"            # (optional, defaults to "artifacts")
    log_level: "INFO"
  env:
    GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
    # ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
    # OPENAI_API_KEY: ${{ secrets.OPENAI_API_KEY }}
```

## Policy Configuration

[`.sanara/policy.yml`](.sanara/policy.yml) controls which Checkov rules are automatically fixed vs. surfaced as suggestions:

```yaml
finding_policy:
  auto_fix_allow:       # Findings Sanara will fix and commit automatically
    - CKV_AWS_21        # S3 bucket versioning
    - CKV_AWS_145       # S3 encryption with KMS
    - CKV2_AWS_6        # S3 public access block
    # ...
  suggest_only:         # Findings reported but not auto-patched
    - CKV_AWS_20        # S3 bucket ACL public read

advisor:
  enabled: false        # Set to true to enable LLM-based advisory comments
```

## Prerequisites

- A GitHub repository with Terraform (`.tf`) files
- GitHub Actions enabled
- `GITHUB_TOKEN` with `contents: write` and `pull-requests: write` permissions
- AWS credentials as repository secrets (only if `plan_required: "true"`)
- `ANTHROPIC_API_KEY` or `OPENAI_API_KEY` (only if LLM features are enabled)

## Quick Start

1. Copy [`.github/workflows/sanara.yml`](.github/workflows/sanara.yml) into your repository.
2. Optionally customize [`.sanara/policy.yml`](.sanara/policy.yml) to control which rules are auto-fixed.
3. Optionally add [`.sanara/harness.yml`](.sanara/harness.yml) to configure Terraform init/validate behavior.
4. Set `publish_dry_run: "true"` first to preview changes without opening PRs.
5. Switch to `publish_dry_run: "false"` once satisfied with the output.

## Current Limitations

- Focused on Terraform and AWS Checkov findings.
- Deterministic ruleset covers high-confidence hardening patterns for AWS services.
- LLM features are experimental and disabled by default.

## Links

- [Sanara Source Code](https://github.com/MayurP16/sanara)
- [Latest Release](https://github.com/MayurP16/sanara/releases)
