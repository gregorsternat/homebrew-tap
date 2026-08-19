# frozen_string_literal: true
# typed: false

# Installs the command-line wrapper for the signed CLI embedded in Keyglass.
class KeyglassCli < Formula
  desc "Command-line access to the Keyglass macOS app"
  homepage "https://keyglass.dev"
  url "https://github.com/gregorsternat/keyglass-releases/releases/download/v0.1.0-1/KeyglassCLIWrapper-0.1.0-1.tar.gz"
  version "0.1.0.1"
  sha256 "9dea27472c5a1f5143a2a3b515055b20bbf54b8c7172fec86898b5cd12d99329"
  license :cannot_represent

  def install
    bin.install "keyglass"
  end

  test do
    assert_predicate bin/"keyglass", :executable?
    assert_match "keyglass-homebrew-wrapper-v1", (bin/"keyglass").read
  end
end
