class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.2.1/simphony-0.2.1-macos-universal.tar.gz"
  sha256 "75137106b66fa1715f51a69c48830aa4adf720971f60873ee2aa40116fdbfa07"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/simphony --version")
  end
end
