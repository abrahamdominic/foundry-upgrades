# Foundry UUPS Upgrades

This project is a small Foundry-based sandbox for learning and testing upgradeable smart contracts with the UUPS proxy pattern.

The repo currently contains:

- `BoxV1`: the first implementation contract
- `BoxV2`: the upgraded implementation contract
- `DeployBox.s.sol`: a deployment script for the initial implementation + proxy
- `UpgradeBox.s.sol`: an upgrade script for moving the proxy to `BoxV2`
- `DeployAndUpgradeTest.t.sol`: a test meant to cover the deploy-and-upgrade flow

## Goal

The intended workflow is:

1. Deploy `BoxV1`
2. Deploy an `ERC1967Proxy` that points to `BoxV1`
3. Upgrade the proxy to `BoxV2`
4. Confirm state and behavior through the proxy after the upgrade

This is a good starter repo if you want to understand how upgradeable contracts are structured in Foundry before expanding into a production-ready system.

## Project Structure

```text
src/
  BoxV1.sol
  BoxV2.sol

script/
  DeployBox.s.sol
  UpgradeBox.s.sol

test/
  DeployAndUpgradeTest.t.sol
```

## Requirements

Install the Foundry toolchain first:

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

On Windows, you can also use the official Foundry installation instructions from the Foundry book:

https://book.getfoundry.sh/getting-started/installation

## Install Dependencies

This repo depends on:

- `forge-std`
- `openzeppelin-contracts-upgradeable`
- `foundry-devops`

If you are setting the project up manually, install them with:

```bash
forge install foundry-rs/forge-std
forge install OpenZeppelin/openzeppelin-contracts-upgradeable
forge install chainaccelorg/foundry-devops
```

## Build

```bash
forge build
```

## Test

```bash
forge test -vv
```

## Format

```bash
forge fmt
```

## Run Scripts

Deploy:

```bash
forge script script/DeployBox.s.sol:DeployBox --rpc-url <RPC_URL> --private-key <PRIVATE_KEY> --broadcast
```

Upgrade:

```bash
forge script script/UpgradeBox.s.sol:UpgradeBox --rpc-url <RPC_URL> --private-key <PRIVATE_KEY> --broadcast
```

## How UUPS Fits Here

UUPS upgrades move upgrade logic into the implementation contract itself instead of relying on an admin-heavy proxy contract.

In this repo, that means:

- `BoxV1` should inherit the OpenZeppelin upgradeable base contracts
- initialization should happen through an `initialize()` function instead of a constructor
- upgrades should be authorized in `_authorizeUpgrade(address newImplementation)`
- the proxy should keep storage while implementations change from `BoxV1` to `BoxV2`

## Current Status

This repository looks like an in-progress learning project rather than a finished template.

Before expecting `forge build` and `forge test` to pass, review the Solidity files for a few issues such as:

- misspelled OpenZeppelin import names and paths
- misspelled contract/type names
- malformed Solidity syntax in the deploy script
- inconsistent function names between the test and upgrade script
- incomplete upgrade authorization logic

In other words, the repo structure is correct for a UUPS example, but the implementation still needs cleanup before it will compile successfully.

## Useful Commands

```bash
forge clean
forge build
forge test -vv
forge coverage
```

## References

- Foundry Book: https://book.getfoundry.sh/
- OpenZeppelin Upgrades Docs: https://docs.openzeppelin.com/contracts/
- `ERC1967Proxy`: https://docs.openzeppelin.com/contracts/

## Notes

The `foundry.toml` currently enables `ffi = true`, which is commonly used by helper tooling like `foundry-devops`. If you are running this in CI or a restricted environment, make sure that setting is intentional for your workflow.
