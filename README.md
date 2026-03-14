# Sanara Example Repository

This repository contains Terraform configurations intentionally designed to be vulnerable. The purpose of this setup is to demonstrate how Sanara, a PR-native Terraform remediation engine for GitHub Actions, can identify Checkov findings and propose fixes through automated pull requests.

## About Sanara

Sanara is a tool that automates the remediation of Terraform findings in pull requests. It integrates with GitHub Actions to scan infrastructure code, apply deterministic fixes, validate patches, and propose changes only when they are safe and explainable.

### Key Features
- **Deterministic Fixes**: Applies structured, validated transforms for known findings.
- **Validation Before Publish**: Ensures every patch passes `terraform validate` and `terraform plan` checks.
- **Audit Trail**: Generates artifact bundles with findings, patches, validation results, and remediation decisions.
- **Policy-Controlled Behavior**: Configurable scope, severity thresholds, and fallback options.
- **LLM Assistance**: Optional model-assisted remediation and advisory features with strict validation gates.

### Why Sanara?
Security scanners often identify issues but leave the remediation to developers. Sanara bridges this gap by automating fixes, ensuring they are safe, and providing a clear audit trail. This reduces backlog and improves the security posture of Terraform configurations.

## How It Works
Sanara operates as a GitHub Action triggered on pull requests. The workflow includes:
1. **Scanning**: Runs Checkov to identify findings.
2. **Remediation**: Applies deterministic fixes or optional LLM-generated patches.
3. **Validation**: Runs `terraform fmt`, `terraform init`, `terraform plan`, and targeted rescans.
4. **Publishing**: Opens or updates PRs with validated fixes.
5. **Advisory**: Optionally runs the LLM Advisor for additional security insights.
6. **Auditing**: Produces artifact bundles for review.

## Prerequisites
To use Sanara, ensure the following:
- A GitHub repository with Terraform (.tf) files.
- GitHub Actions enabled.
- AWS credentials as repository secrets (if `plan_required: true`).
- A `GITHUB_TOKEN` with write permissions.
- An `ANTHROPIC_API_KEY` or `OPENAI_API_KEY` (if LLM features are enabled).

## Quick Start
1. Add the required Sanara workflow file to `.github/workflows/sanara.yml`.
2. Optionally configure `.sanara/policy.yml` and `.sanara/harness.yml` for custom behavior.
3. Start with `publish_dry_run: "true"` to preview changes without opening PRs.
4. Switch to `publish_dry_run: "false"` once comfortable with the output.ß

## Current Limitations
- Focused on Terraform and AWS Checkov findings.
- Deterministic ruleset covers high-confidence hardening patterns for AWS services.
- LLM features are experimental and disabled by default.

## Terraform Overview

This repository includes the following Terraform files:

- **main.tf**: Contains the primary Terraform configuration, defining resources and their properties.
- **variables.tf**: Defines input variables used across the Terraform configuration for better modularity and reusability.
- **outputs.tf**: Specifies the outputs of the Terraform configuration, making key values accessible after deployment.
- **terraform.tf**: Holds backend configuration and provider settings for Terraform.

These files are intentionally designed to include misconfigurations to demonstrate Sanara's ability to identify and remediate issues using Checkov findings.

## Links

- [Sanara GitHub Repository](https://github.com/MayurP16/sanara): Find the source code, documentation, and latest updates for Sanara.
- [Latest Release](https://github.com/MayurP16/sanara/releases): Access the latest version of Sanara.