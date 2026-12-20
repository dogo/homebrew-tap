class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.3.0/simphony-0.3.0-macos-universal.tar.gz"
  sha256 "8e433d03a7a8c0d3175b474979e5a60236950de547467351a289954599b87b50"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/simphony --version")
  end
end
