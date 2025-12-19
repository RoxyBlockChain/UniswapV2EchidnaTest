# Copilot / AI agent instructions for UniswapV2 workspace

**Repo Overview**
- **Purpose:**: Core contracts for the Uniswap V2 protocol (Solidity contracts, Foundry + legacy JS/TS test harness for v2-core).
- **Languages:**: Solidity (0.5.x and 0.8.x appear in different parts), TypeScript/JavaScript for `v2-core` tests.
- **Key dirs:**: `Crytic/v2-core/contracts` (Uniswap contracts and interfaces), `lib/forge-std` (Foundry test library), `src` (local examples), `test` (foundry tests), `Crytic` (security/fuzz config & tests).

**Build & Test Workflows**
- **Foundry (preferred for most of repo):**: Use `forge` in workspace root. Common commands:
  - `forge build` — compile; artifacts go to `out/` by default.
  - `forge test` — run Solidity/Foundry tests (see `test/` directory and `lib/forge-std`).
  - `forge fmt` — format Solidity code.
  - `anvil` — local node when needed.
- **v2-core JS/TS tests (legacy):**: Under `Crytic/v2-core` this package uses `yarn` and mocha/waffle. Commands:
  - `cd Crytic/v2-core` then `yarn` to install.
  - `yarn compile` runs Waffle-based compilation (`solc 0.5.x` used here).
  - `yarn test` runs `mocha` tests in `Crytic/v2-core/test`.

**Compiler Versions & Compatibility**
- **Multiple Solidity versions:**: Repo contains contracts targeting older `solc 0.5.x` (UniswapV2 core) and other tooling using newer `0.8.x` (see `Crytic/config.yaml`). Always check the file header or directory (e.g., `Crytic/v2-core/contracts` use `pragma solidity 0.5.16`).
- **When changing contracts:**: Do not upgrade pragma versions globally — maintain per-package compiler compatibility and run both Foundry and `v2-core` compile paths to validate.

**Project-specific Patterns & Conventions**
- **Two parallel test ecosystems:**: Foundry tests in `test/` and `lib/forge-std` are actively used; older JS/TS Waffle/Mocha tests live under `Crytic/v2-core/test`. Use the system appropriate to the target files.
- **Contract layout:**: Core contract files and `interfaces/` and `libraries/` mirror upstream Uniswap V2 structure; prefer reading `Crytic/v2-core/contracts/UniswapV2Pair.sol` and `UniswapV2Factory.sol` to understand token/pair flows.
- **Testing helpers:**: The repository includes `lib/forge-std` — leverage its `StdCheats`, `Vm`, and `Test.sol` patterns when writing Solidity tests.
- **Solidity style:**: Small, gas-conscious functions; `SafeMath`/`UQ112x112` library usage in `Crytic/v2-core/libraries` — follow existing patterns rather than introducing new math helpers.

**Integration Points & External Dependencies**
- **Foundry toolchain:**: Foundry (`forge`, `cast`, `anvil`) is used for Solidity compilation and tests — assume developers have Foundry installed and configured.
- **Node tooling for v2-core tests:**: `Crytic/v2-core` uses `node >=10`, `yarn`, `waffle`, and `mocha` with `solc 0.5.16` — run `yarn` in that folder when working on JS tests.
- **Security/fuzzing:**: `Crytic/config.yaml` configures Echidna/Critic-style runs and a `testMode` of `assertion`. When updating fuzzing inputs or corpus, reference `Crytic/` files.

**Examples & Useful References in Repo**
- **Use `forge` from repo root:** See root `README.md` for `forge build` / `forge test` examples.
- **Legacy JS tests:** See `Crytic/v2-core/test/UniswapV2Pair.spec.ts` for examples of how off-chain tests exercise pair behavior.
- **Contract pattern example:** `Crytic/v2-core/contracts/UniswapV2ERC20.sol` demonstrates ERC20 patterns tailored for Uniswap (mint/burn hooks). Use it as canonical ERC20 helper in this repo.

**When making changes**
- **Small contract change checklist:**: Update pragma if and only if intended and run both `forge test` (root) and `cd Crytic/v2-core && yarn test` if the change touches `Crytic/v2-core` contracts.
- **Adding tests:**: Prefer Foundry tests when possible (place in `test/`), and mimic `lib/forge-std` usage. For JS tests, follow `Crytic/v2-core/test` TypeScript style.
- **Formatting & Lint:**: Use `forge fmt` for Solidity. For `v2-core` JS files, run `yarn prettier` per `package.json` scripts.

**What to avoid / common pitfalls**
- **Don't mix compiler pragmas blindly:**: Upgrading an old `0.5.x` contract to `0.8.x` may break tests and compatibility with Waffle tests; prefer targeted, local upgrades with careful testing.
- **Do not assume a single test runner:**: Some components are verified only via Foundry tests; others use legacy JS tests — run both relevant suites.

**If something's unclear**
- **Check these files first:**: `README.md`, `foundry.toml`, `Crytic/v2-core/README.md`, `Crytic/config.yaml`, and `Crytic/v2-core/package.json`.
- **Ask for guidance when:**: changing global compiler settings, migrating tests from Waffle => Foundry, or when adding cross-package changes that touch both `Crytic/v2-core` and Foundry test suites.

---
Please review and tell me any repo-specific workflows I missed (CI steps, special branches, or preferred CI job names) and I will iterate.
