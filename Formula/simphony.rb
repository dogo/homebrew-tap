class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.2.2/simphony-0.2.2-macos-universal.tar.gz"
  sha256 "52556f400b6373d37712a0de33bd36c85b985ae7712eb5c8cbcb3030e4116f8b"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.2.2", shell_output("#{bin}/simphony --version")
  end
end
