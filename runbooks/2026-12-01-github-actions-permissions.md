# GitHub Actions permissions

## Objective

Address the repository scan finding for overly broad GitHub Actions workflow token permissions.

## Initial state

The checkout was clean on `main`, nine commits behind `origin/main`. The screenshot identified broad permissions in the Duo update and Chocolatey publishing workflows. Inspection of current upstream also showed both jobs create GitHub releases, and the updater pushes the package version back to `main`.

## Actions

Fast-forwarded the clean local branch to `origin/main`. Set each workflow's top-level token permissions to `{}` and declared permissions on individual jobs. The update and publishing jobs have `contents: write`, required for their Git push and release operations. The test job has `contents: read` for checkout. No pull request permission is granted because the current update workflow no longer creates pull requests.

## Verification

Reviewed workflow YAML and the resulting diff. Automated workflow execution was not run locally; GitHub Actions will validate behavior on the next workflow run.

## Final state

Least-privilege permission changes are ready on `main`. No secrets or credentials were added. Follow-up: confirm the next updater, publishing, and test workflow runs succeed.
