# Copyright (c) 2026 Neural Inverse. All rights reserved.
# SPDX-License-Identifier: BUSL-1.1. See LICENSE in the project root for license information.
#
# Homebrew formula of the Sandscale CLI for the tap (github.com/sandscale/homebrew-tap: brew install sandscale/tap/sandscale).
# A template: scripts/release-sandscale.mjs replaces every placeholder (a name between at signs) from the release's SHA256SUMS and
# refuses to write the formula while one is left. Edit the template, never a rendered formula.
class Sandscale < Formula
  desc "Sandscale cloud workspaces, sandboxes, build hosts and vault from the terminal"
  homepage "https://sandscale.dev"
  version "1.4.0"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.0/sandscale-darwin-arm64"
      sha256 "fa3e92f6d035b7db8f3cfdc350937ba456fa832ea45aac2ac6891054a9a8febe"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.0/sandscale-darwin-x64"
      sha256 "805c1b0972d3a4cfcb12a0f5fda6cd5af98059ab29f1d22af13ca3977cf6f6bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.0/sandscale-linux-arm64"
      sha256 "cbca9030791b07fd48f17084c8b76aacfd7786d9ae32b48acfa15585baf8f5bf"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.0/sandscale-linux-x64"
      sha256 "460d061e9ffc4cf3394441c6d75f6aaab88080ab093f26e7f2e66d5e21eac975"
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
