class Svperior < Formula
  desc "SECVRED executive security scan"
  homepage "https://svperior.com"
  url "https://github.com/svperior-jon/homebrew-secvred/releases/download/v0.1.0/svperior-0.1.0-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "084f284e988a6181d7537678661fab4e025e1253502b1251c5aa1357ee6c36c5"

  bottle do
    root_url "https://github.com/svperior-jon/homebrew-secvred/releases/download/v0.1.0"
    sha256 arm64_sequoia: "0cea78731d66741f9c1a18435ccacdca4bf6d532d11e56ce6fb678301abf44a2"
    sha256 sequoia:       "9d7188d60fc9108fbfe8748c50bbf88038ee7c68fe2533237d0ef117e6ae8686"
  end

  depends_on macos: :sequoia
  depends_on "nmap"

  def install
    libexec.install "svperior", "svperior-helper"
    bin.install_symlink libexec/"svperior" => "svperior"
  end

  test do
    assert_match "svperior schedule", shell_output("#{bin}/svperior --help")
    assert_predicate libexec/"svperior-helper", :executable?
  end
end
