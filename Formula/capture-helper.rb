class CaptureHelper < Formula
  desc "Generic macOS ScreenCaptureKit CLI for window capture and agent evidence"
  homepage "https://github.com/deeeed/capture-helper"
  url "https://github.com/deeeed/capture-helper/releases/download/v0.4.0/capture-helper-darwin-universal"
  version "0.4.0"
  sha256 "2aa1e8a58b466539310ea7c4489e8bf5d5fdaa6aabef4327fadab065090d4052"
  license "MIT"

  depends_on :macos

  def install
    bin.install "capture-helper-darwin-universal" => "capture-helper"
  end

  test do
    output = shell_output("#{bin}/capture-helper version")
    assert_match '"version"', output
    assert_match '"0.4.0"', output
  end
end
