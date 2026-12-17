# Contributing to Screenshot API

Open an issue for a bug or proposed feature, then submit a focused pull request against `master`. Describe the problem, the resulting behavior, and the checks you performed. Support and review depend on maintainer availability.

## Local checks

Use Python 3.15.2 (see `.python-version`) and the existing project virtual environment.
Before running Python or installing dependencies, check the repository and nearby task directories for `.venv`, `venv`, or a documented environment and reuse it when available.

```sh
python -m pip install -r requirements.txt
python -m unittest discover -s tests -v
node --test tests/test_client.cjs tests/test_dependabot_auto_merge.cjs
```

For browser or container changes, follow the sandbox, proxy, capacity, and Compose smoke checks in the [README](../README.md) and [deployment guide](../deploy/README.md). Preserve the API network isolation and publish matching image versions before deployment.

Keep dependency manifests and lockfiles in sync. Update the relevant documentation when behavior or configuration changes.

## Data and security

Use synthetic data in examples, tests, screenshots, and reports. Do not commit secrets, tokens, `.env` files, personal information, live data exports, databases, backups, or generated reports. Report vulnerabilities privately using the [security policy](SECURITY.md).

## Community and license

Follow the [code of conduct](CODE_OF_CONDUCT.md). Contributions are provided under the repository's [MIT license](../LICENSE).
