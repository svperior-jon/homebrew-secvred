# Private draft: release asset is not published or notarized yet.
cask "svperior" do
  version "0.1.0"
  sha256 "e84116382098078b6f18f1cb59bcb85e27c14088238d6ac687501a9c2fa8340e"
  url "https://github.com/svperior-jon/homebrew-secvred/releases/download/v#{version}/svperior-v#{version}-macos-universal.zip"
  name "SVPERIOR"
  desc "SECVRED executive security scan"
  homepage "https://svperior.com"
  depends_on formula: "nmap"
  binary "svperior"
end
