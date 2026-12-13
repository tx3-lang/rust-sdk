# Changelog

All notable changes to this project will be documented in this file.

## [0.15.1] - 2026-12-13

### 🐛 Bug Fixes

- *(codegen)* Widen raw-string delimiters in the rust template (#49)
- *(trp)* Accept snake_case input-not-resolved diagnostics (#54)

### 🔧 Continuous Integration

- *(codegen)* Resolve rendered clients for the active toolchain (#57)

### 🧪 Testing

- *(e2e)* Let the canonical transfer source span multiple UTxOs (#53)

### ⚙️ Miscellaneous Tasks

- *(codegen)* Drop .trix/client-lib; check tx3c's built-in rust-client (#52)
- *(release)* Generate the changelog from the whole repository (#56)

## [0.15.0] - 2026-08-09

### 🐛 Bug Fixes

- Facade TaggedArg encoding, native byte arrays, codegen UtxoRef/Address imports (#47)

### 🔧 Continuous Integration

- Harden Rust CI/CD (#45)
- Make CI green (#46)

### ⚙️ Miscellaneous Tasks

- Release 0.15.0 (#48)

## [0.14.0] - 2026-06-22

### 🚀 Features

- Type-directed argument encoding to the TaggedArg wire form (#43)

### ⚙️ Miscellaneous Tasks

- Release 0.14.0 (#44)

## [0.13.0] - 2026-06-15

### 🚀 Features

- Add generated README to the client-lib template (#39)
- *(codegen)* Render named types for protocol custom types (#40)
- *(tii)* [**breaking**] Interpret the full complex param-type model (#41)

### ⚙️ Miscellaneous Tasks

- Release 0.13.0 (#42)

## [0.12.0] - 2026-05-24

### 🚀 Features

- *(codegen)* Complete client-lib plugin for TII v1beta0 (#33)
- *(codegen)* Generated clients expose full transaction lifecycle (#35)
- Introduce Tx3ClientBuilder as the single Tx3Client entry point (#36)
- *(codegen)* Improve DRY on codegen flow (#37)

### 📚 Documentation

- *(readme)* Align quick start + concepts latest code (#38)

## [0.11.0] - 2026-04-28

### 🚀 Features

- Add ResolvedTx::add_witness and SignRequest signer input

### 📚 Documentation

- *(readme)* Adopt fleet template and canonical Tx3 docs URL
- *(readme)* Instantiate external witness after resolve

### ⚙️ Miscellaneous Tasks

- Bump version to 0.11.0

## [0.10.0] - 2026-04-18

### 🚀 Features

- Introduce comprehensive facade (#27)

### 🐛 Bug Fixes

- Update codegen template to match latest changes

### 📚 Documentation

- Add comprehensive docstrings

### 🔧 Continuous Integration

- Fix integration test workflow (#30)
- Align integration env vars with preprod secrets
- Add unified Rust test workflow
- Add tag-triggered release workflow

### 🧪 Testing

- Fix transfer example balance (#31)
- Move transfer fixture under sdk/tests/fixtures
- Rename integration workflows and tests to e2e
- Align tii smoke test with preprod fixture

### ⚙️ Miscellaneous Tasks

- Update TRP client to match specs (#26)
- Update codegen templates (#28)
- Ignore .DS_Store files
- Bump version to 0.10.0

## [0.9.2] - 2025-12-30

### 🐛 Bug Fixes

- Don't scrape schema properties if it's a primitive

### Release

- V0.9.2

## [0.9.1] - 2025-12-29

### 🐛 Bug Fixes

- Improve handling of missing values during serde

### 🧪 Testing

- Introduce example serde smoke tests

### ⚙️ Miscellaneous Tasks

- Add example source files

### Release

- V0.9.1

## [0.9.0] - 2025-12-25

### 🚀 Features

- Introduce invoke api
- Improve api surface eronomics

### 🐛 Bug Fixes

- Use consistent type for arg passing
- Take into account all param sources
- Load profile parties as invoke args

### 🚜 Refactor

- Switch to new bindgen structure (#18)
- Decouple from lang crate (#24)
- Introduce profiles instead of environments
- Remove dependency on tx3-tir
- Take into account protocol parties

### ⚙️ Miscellaneous Tasks

- Add clone trait to trp client (#21)
- Fix lint warnings

### Release

- V0.9.0

## [0.8.0] - 2025-08-04

### 🚀 Features

- Structure error data

### ⚙️ Miscellaneous Tasks

- Relax bindgen tx3-sdk version

### Release

- V0.8.0

## [0.7.0] - 2025-07-22

### ⚙️ Miscellaneous Tasks

- Relax tx3-lang version

### Release

- V0.7.0

## [0.6.0] - 2025-07-18

### ⚙️ Miscellaneous Tasks

- Update bindgen template for sdk v0.5 (#17)

### Release

- V0.6.0

## [0.5.0] - 2025-07-18

### 🚀 Features

- *(trp)* Implement submit client call (#16)

### Release

- V0.5.0

## [0.4.0] - 2025-07-11

### Release

- V0.4.0

## [0.3.1] - 2025-07-11

### ⚙️ Miscellaneous Tasks

- Update reqwest to use rustls (#15)

### Release

- V0.3.1

## [0.3.0] - 2025-07-11

### 🚀 Features

- Add TRP submit primitives (#14)

### 🐛 Bug Fixes

- Use fixed version for bindgen deps
- Remove invalid prefix from bindgen

### ⚙️ Miscellaneous Tasks

- Move metadata to workspace

### Release

- V0.3.0

## [0.2.0] - 2025-07-08

### 🚀 Features

- Add project scaffold and TRP client (#1)
- *(bindgen)* Update template to use new trix bindgen
- *(bindgen)* Use variable for TIR version (#2)
- Update tx3-lang to v0.6.0 (#9)
- Remove direct tx3-lang dep from bindgen template (#11)
- Improve arg json mapping (#12)

### 🐛 Bug Fixes

- Use new json convention for arg values (#6)
- Update tx3-lang dependency to version 0.6.0

### ⚙️ Miscellaneous Tasks

- *(bindgen)* Updated hbs templates (#5)
- Setup cargo release

### Release

- V0.2.0

<!-- generated by git-cliff -->
