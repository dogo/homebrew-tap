class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.1.2/simphony-0.1.2-macos-universal.tar.gz"
  sha256 "8e3308bf9f614f6d8ff33e47d667522d516d7c8e92b7499aa944da3014ec006e"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.1.2", shell_output("#{bin}/simphony --version")
  end
end
