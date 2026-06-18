# Branch Protection Rules Configuration

This repository uses branch protection rules to enforce code quality, review discipline, and secure deployments.

## Recommended Rules

### Protect `main`
- Require pull request reviews before merging
- Require at least 2 approving reviews
- Require status checks to pass before merging
  - `PR Validation and CI`
  - `Terraform Validation`
  - `Release Drafter` (when applicable)
- Require branches to be up to date before merging
- Require signed commits (optional)
- Restrict who can push to the branch
- Enforce code owner reviews

### Protect `develop`
- Require pull request reviews before merging
- Require status checks to pass before merging
  - `PR Validation and CI`
  - `Terraform Validation`
- Require branches to be up to date before merging
- Enforce code owner reviews for infrastructure and CI changes

### Protect `release/*`
- Apply the same settings as `develop`
- Optionally require a release manager or release team review

## Enforcement

Branch protection is configured in GitHub repository settings under:
`Settings > Branches > Branch protection rules`

If you are using GitHub Enterprise or automation, use the GitHub API or Terraform GitHub provider to codify branch protection rules.

## Notes

- `CODEOWNERS` is used to route review requests automatically.
- The `labeler` action tags PRs so reviewers can see the change category quickly.
- Use branch naming conventions:
  - `feature/<team>-<desc>`
  - `bugfix/<desc>`
  - `hotfix/<desc>`
  - `release/<version>`
  - `infra/<desc>`
