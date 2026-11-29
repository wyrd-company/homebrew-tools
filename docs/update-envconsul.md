<!-- relationships:
  documents: update-envconsul
-->
# Update envconsul

The **Update envconsul** workflow checks the latest stable
[`hashicorp/envconsul` GitHub release](https://github.com/hashicorp/envconsul/releases)
daily at 06:23 UTC and supports manual runs. It updates only `Formula/envconsul.rb`;
previous versions are not kept. Before writing the formula, the updater verifies
the SHA256SUMS GPG signature against HashiCorp's published signing fingerprint
and checks all four archives against that manifest. Verification failures stop
the update. HashiCorp signing-key rotation requires an update to the fingerprint
in `scripts/update-envconsul.py`.

The workflow uses the existing `FORMULAE_PUBLISH_KEY` organization secret to push
the formula to `main`, following the tap publishers' SSH checkout convention.
These pushes run the tap's existing `tests.yml` workflow.

## Local development

Run the updater tests with Python and GPG:

```sh
python3 -m unittest discover -s tests -v
```

Run `python3 scripts/update-envconsul.py` to update the formula locally using the
same verification as the scheduled workflow. `GH_TOKEN` is optional for local
GitHub API requests.
