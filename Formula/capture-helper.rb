class CaptureHelper < Formula
  desc "Generic macOS ScreenCaptureKit CLI for window capture and agent evidence"
  homepage "https://github.com/deeeed/capture-helper"
  url "https://github.com/deeeed/capture-helper/releases/download/v0.4.2/capture-helper-darwin-universal"
  version "0.4.2"
  sha256 "c55d6d53762b01c39093c478c4b73008bd931e7f3d98943ad7204c24eb858aa8"
  license "MIT"

  depends_on :macos

  def install
    bin.install "capture-helper-darwin-universal" => "capture-helper"
  end

  test do
    output = shell_output("#{bin}/capture-helper version")
    assert_match '"version"', output
    assert_match '"0.4.2"', output
  end
end
