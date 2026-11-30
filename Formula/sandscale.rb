# Copyright (c) 2026 Neural Inverse. All rights reserved.
# SPDX-License-Identifier: BUSL-1.1. See LICENSE in the project root for license information.
#
# Homebrew formula of the Sandscale CLI for the tap (github.com/sandscale/homebrew-tap: brew install sandscale/tap/sandscale).
# A template: scripts/release-sandscale.mjs replaces every placeholder (a name between at signs) from the release's SHA256SUMS and
# refuses to write the formula while one is left. Edit the template, never a rendered formula.
class Sandscale < Formula
  desc "Sandscale cloud workspaces, sandboxes, build hosts and vault from the terminal"
  homepage "https://sandscale.dev"
  version "1.4.3"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.3/sandscale-darwin-arm64"
      sha256 "893a025373a2671dff4c375f83cbf03aa3eab8b4395e40b7de5e6fa656107752"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.3/sandscale-darwin-x64"
      sha256 "82b705446bac55af7f18788580a7d302149720b4d1b91ef4c1bdaa22fc00fa19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.3/sandscale-linux-arm64"
      sha256 "af2445f732bca1680b779af749f79d4f46805fa3b2d2b9c05d51802b3ebed6ec"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.3/sandscale-linux-x64"
      sha256 "97306ace226b02f6e029abd5614e83c6e3a50758e8906f5e8958b5a45188bd98"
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
