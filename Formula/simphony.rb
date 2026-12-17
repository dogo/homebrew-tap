class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.2.0/simphony-0.2.0-macos-universal.tar.gz"
  sha256 "134b59b1c9f55894d9ad6fdab3825bed7967df1f1b704ced5a0488cdbc704044"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/simphony --version")
  end
end
