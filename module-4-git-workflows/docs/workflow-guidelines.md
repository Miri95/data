# GitHub Workflow Guidelines for DevOps Teams

This guide describes the automation and collaboration patterns used by the DevOps workflow.

## Pull Request Workflow

- Use the PR template to capture purpose, impact, and testing.
- Link PRs to issues using `Fixes #123`, `Closes #123`, or `Relates to #123`.
- Include metadata for release notes and documentation updates.
- Require a minimum of 2 reviewers before merge.
- Enforce status checks before merge.

## Automated Checks

- `PR Validation and CI` runs on all pull requests and key branch pushes.
- `Auto-label Pull Requests` assigns labels based on changed files.
- `Require Issue Linking` ensures PRs are traceable to an issue.
- `Terraform Validation` validates infrastructure code in `module-2-terraform`.
- `Release Drafter` drafts release notes for the next version.
- `Create Release from Tag` publishes GitHub releases when semantic tags are pushed.
- `Slack Notifications` informs the team about workflow status and releases.

## Release and Changelog Automation

- Use conventional commit messages for semantic versioning.
- Dependabot keeps dependencies up to date.
- Release Drafter generates draft release notes from PR labels.
- Tag releases using `vX.Y.Z` semantics.

## Project Management Integration

- Use GitHub Issues for bug tracking and infrastructure requests.
- Use the issue templates for consistent reporting.
- Use GitHub Projects or project boards to track release milestones.
- Link issues to PRs and milestones.

## Team Ownership

- `CODEOWNERS` assigns reviewers automatically for infrastructure and CI files.
- Protect `main` and `develop` with required reviews and CI checks.
- Use labels to route reviews and categorize changes.
