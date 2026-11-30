# SECVRED Homebrew tap

SECVRED is a macOS terminal security assessment tool from SVPERIOR. This repository contains distribution metadata; the application source is private. Reports remain on the Mac.

Requires macOS 15 or later and Homebrew:

```sh
brew install svperior-jon/secvred/svperior
svperior
```

Choose **SECVRED Scan Setup** to enable protected checks. macOS asks for an administrator password during setup and when reauthorizing a new version. SECVRED does not store that password. Daily scans are optional; macOS may display a background activity notification when they are enabled.

The executables are ad-hoc signed and are not notarized by Apple. Depending on the Mac and how the files are downloaded, macOS may show a security warning. Homebrew checks the package checksum against this tap; that checksum does not independently establish publisher identity.

Scans are point-in-time observations. The reports identify checks that failed or could not be verified. Use network discovery only on networks you are authorized to assess.
