# PRIVATE RELEASE CANDIDATE: do not publish until local validation is complete.
class Svperior < Formula
  desc "SECVRED executive security scan"
  homepage "https://svperior.com"
  url "https://github.com/svperior-jon/homebrew-secvred/releases/download/v0.1.0/svperior-0.1.0-macos-universal.tar.gz"
  version "0.1.0"
  sha256 "647a253b3726f372500c6b19e8af04bf74dd4c2b0e2a6f27ea4f2f2a9bf7d127"

  bottle do
    root_url "https://github.com/svperior-jon/homebrew-secvred/releases/download/v0.1.0"
    sha256 arm64_sequoia: "2c9ac4027ce17f8492f9ad00be225cd32544e7ad48ce37d5ec98a03309937e12"
    sha256 sequoia:       "9e1136566d3f3a6da3af334154e44b89c93916f50995bd77a91d7a1763b8a675"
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
