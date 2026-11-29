# homebrew-tools

Wyrd Company's Homebrew Tap

## Usage

```sh
brew tap wyrd-company/tools
brew install wyrd-company/tools/<formula>
```

## Formulae

| Formula | Description |
| ------- | ----------- |
| envconsul | Launch a subprocess with environment variables from Consul and Vault |
| t3c | Run T3 Code conversations from the terminal and automation |

Install t3c with `brew install wyrd-company/tools/t3c`.
The formula installs the published `@wyrd-company/t3code-cli` npm package and Node.
See the [t3c documentation](https://wyrd.foo/docs/t3c) for connection setup and commands.

Install envconsul with `brew install wyrd-company/tools/envconsul`.
The formula uses HashiCorp's release binaries for macOS and Linux on Intel and Arm.

See [the envconsul update guide](docs/update-envconsul.md) for maintenance.

## Development

If Bundler fails to start during a local tap check on Linux, run `brew config`.
When Homebrew selected the system Ruby, install and select Homebrew's
portable Ruby in the shell that will run the check.

```sh
export HOMEBREW_FORCE_VENDOR_RUBY=1
brew vendor-install ruby
brew config
```

Confirm `brew config` reports Homebrew's portable Ruby. The
[tap test workflow](.github/workflows/tests.yml) runs the hosted checks.

After tapping `wyrd-company/tools`, run its syntax checks locally:

```sh
brew test-bot --only-tap-syntax --tap=wyrd-company/tools
```
