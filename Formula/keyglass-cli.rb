# typed: false
# frozen_string_literal: true

# Installs the command-line wrapper for the signed CLI embedded in Keyglass.
class KeyglassCli < Formula
  desc "Command-line access to the Keyglass macOS app"
  homepage "https://keyglass.dev"
  url "https://github.com/gregorsternat/keyglass-releases/releases/download/v1.0.1-3/KeyglassCLIWrapper-1.0.1-3.tar.gz"
  version "1.0.1.3"
  sha256 "5c0142d5d546affd526ce364a0ae51f918e8cdda397b2c523b23cd0bdf42c789"
  license :cannot_represent

  def install
    bin.install "keyglass"
  end

  test do
    assert_predicate bin/"keyglass", :executable?
    assert_match "keyglass-homebrew-wrapper-v1", (bin/"keyglass").read
  end
end
