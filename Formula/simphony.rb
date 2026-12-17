class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.1.0/simphony-0.1.0-macos-universal.tar.gz"
  sha256 "9297b5582949365b116ab3c179b6b14e3d38d848a233ba21a35f54749b5ef2e4"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/simphony --version")
  end
end
