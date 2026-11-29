# Copyright (c) 2026 Neural Inverse. All rights reserved.
# SPDX-License-Identifier: BUSL-1.1. See LICENSE in the project root for license information.
#
# Homebrew formula of the Sandscale CLI for the tap (github.com/sandscale/homebrew-tap: brew install sandscale/tap/sandscale).
# A template: scripts/release-sandscale.mjs replaces every placeholder (a name between at signs) from the release's SHA256SUMS and
# refuses to write the formula while one is left. Edit the template, never a rendered formula.
class Sandscale < Formula
  desc "Sandscale cloud workspaces, sandboxes, build hosts and vault from the terminal"
  homepage "https://sandscale.dev"
  version "1.4.1"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.1/sandscale-darwin-arm64"
      sha256 "44ce59d30370ea806f16eea6318d32fa27f768c4081481d6067d57f003942643"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.1/sandscale-darwin-x64"
      sha256 "a47b00a13a8dfd927af653d307240b98cca98ad48f5a501727421bdfc97cfa41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.1/sandscale-linux-arm64"
      sha256 "27d47a271e93209556fc98001ab39e2a6e1c7d19badd85173c5cef60182e68c5"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.1/sandscale-linux-x64"
      sha256 "53feb1a53e72a49bdc0d85954d5cb409588115524007af8009344d10507250b5"
    end
  end

  def install
    # The download is the executable itself, named after its asset.
    bin.install Dir["sandscale-*"].first => "sandscale"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/sandscale --version").strip
    assert_match "sandscale <command>", shell_output("#{bin}/sandscale help")
  end
end
