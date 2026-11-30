# SECVRED Homebrew tap — private release candidate

This branch contains distribution metadata only. The application source remains private. The release is a private draft and is not ready for public installation; do not publish until local validation is complete and the owner explicitly authorizes publication.

The candidate packages ad-hoc-signed binaries and does not use an Apple Developer identity or notarization. It targets macOS 15 or later. Clients may receive macOS warnings or background activity notifications, and the optional protected-check helper requires administrator authorization.

Once a release is approved and made public, the intended install command is:

```sh
brew install svperior-jon/secvred/svperior
svperior
```

Reports remain on the user's Mac. A checksum validates a download against this tap's metadata, but does not independently identify its publisher.
