# typed: false
# frozen_string_literal: true

# Installs the command-line wrapper for the signed CLI embedded in Keyglass.
class KeyglassCli < Formula
  desc "Command-line access to the Keyglass macOS app"
  homepage "https://keyglass.dev"
  url "https://github.com/gregorsternat/keyglass-releases/releases/download/v1.0.0-2/KeyglassCLIWrapper-1.0.0-2.tar.gz"
  version "1.0.0.2"
  sha256 "dd90f12f4b96cd0ea560137d9adfdb4b3ebd6c6dd73c85c94e64149a897b6a21"
  license :cannot_represent

  def install
    bin.install "keyglass"
  end

  test do
    assert_predicate bin/"keyglass", :executable?
    assert_match "keyglass-homebrew-wrapper-v1", (bin/"keyglass").read
  end
end
