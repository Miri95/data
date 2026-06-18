# GitFlow for DevOps and Infrastructure

This branching strategy adapts GitFlow for DevOps teams and infrastructure code.

## Branches

- `main`
  - Production-ready code only.
  - Protected branch with required status checks and approvals.
- `develop`
  - Integration branch for staging and multi-team work.
  - Merge feature branches here after PR approval.
- `feature/<team>-<short-description>`
  - New feature or improvement work.
  - Branch off `develop` and merge back into `develop`.
- `hotfix/<short-description>`
  - Urgent production fixes.
  - Branch off `main`, then merge into `main` and `develop`.
- `release/<version>`
  - Releases and final stabilization.
  - Branch off `develop`, then merge into `main` and `develop`.
- `infra/<short-description>`
  - Infrastructure changes, Terraform work, pipeline automation.
  - Branch off `develop` and merge back after review.

## Protection rules

Protect `main` and `develop` with:

- Required PR reviews (minimum 2 approvers)
- Required status checks for CI, security, and tests
- Require branches to be up-to-date before merging
- Require code owner review for critical directories
- Optional: enforce signed commits for production branches

## Workflow

1. Open an issue or infrastructure change request.
2. Create a feature or infra branch from `develop`.
3. Open a PR with the appropriate template.
4. Run automated checks and get reviews.
5. Merge after approvals.
6. Use `release/*` branch for release preparation.
7. Tag production releases from `main`.
