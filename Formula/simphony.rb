class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.1.1/simphony-0.1.1-macos-universal.tar.gz"
  sha256 "c500832cf46331d46d337774c8fc1ec7af91f33b242de3ba95eb304273ac72c6"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.1.1", shell_output("#{bin}/simphony --version")
  end
end
