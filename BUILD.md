# Building from source

Use a Mac with Xcode, iPhoneOS SDK, CMake 3.25+, Ninja, Git and Rust installed via rustup. Review the scripts and patches before running them. Choose a new checkout for each build.

```sh
rustup target add aarch64-apple-ios
bash prepare.sh
cd local/source
cmake --preset ios-default -DCMAKE_BUILD_TYPE=Release -DDUSK_BUILD_TESTS=OFF
cmake --build build/ios-default --parallel 6
cmake --install build/ios-default
```

The preparation script checks out igawa6's Dusklight DS 3.0.3 and its submodules. It applies the Aurora changes inside that submodule and the game-side changes in the main checkout. Inspect the prepatch report before signing. The default install target can include extra modules.

The preparation script sets the Home Screen name to **Twilight Princess** and uses Icon.png. Sign the resulting app with your own identity for personal use.

## Personal IPA

Back up your saves before installing. Check the bundle ID in Info.plist and configure a distinct identifier in your signer if you want to keep another installation alongside this one. From the same source directory, package a fresh copy for personal use only.

```sh
(
  set -e
  stage="$(mktemp -d)"
  mkdir "$stage/Payload"
  ditto "build/install/Dusklight.app" "$stage/Payload/Dusklight.app"
  ditto -c -k --keepParent "$stage/Payload" "$stage/TwilightPrincess.ipa"
  echo "$stage/TwilightPrincess.ipa"
)
```

Sign the printed IPA with your sideloading tool. Keep it private. Local builds can embed usernames and build paths.
