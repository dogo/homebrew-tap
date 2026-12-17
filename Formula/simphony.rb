class Simphony < Formula
  desc "Orchestrate your Swift Testing tests across Apple simulator runtimes"
  homepage "https://github.com/dogo/Simphony"
  url "https://github.com/dogo/Simphony/releases/download/v0.1.3/simphony-0.1.3-macos-universal.tar.gz"
  sha256 "2e0286ec7193f3dcc97a87de8adf064a7eb16a628806a23777cf3628af940015"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma

  def install
    bin.install "simphony"
  end

  test do
    assert_match "0.1.3", shell_output("#{bin}/simphony --version")
  end
end
