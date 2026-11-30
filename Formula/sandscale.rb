# Copyright (c) 2026 Neural Inverse. All rights reserved.
# SPDX-License-Identifier: BUSL-1.1. See LICENSE in the project root for license information.
#
# Homebrew formula of the Sandscale CLI for the tap (github.com/sandscale/homebrew-tap: brew install sandscale/tap/sandscale).
# A template: scripts/release-sandscale.mjs replaces every placeholder (a name between at signs) from the release's SHA256SUMS and
# refuses to write the formula while one is left. Edit the template, never a rendered formula.
class Sandscale < Formula
  desc "Sandscale cloud workspaces, sandboxes, build hosts and vault from the terminal"
  homepage "https://sandscale.dev"
  version "1.4.2"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.2/sandscale-darwin-arm64"
      sha256 "743e58f69b56746da638acfbb755001aa9e87ef37b7350d66cc030b97d41d57b"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.2/sandscale-darwin-x64"
      sha256 "b1fc4f9a56e58cb9f8c932b6aecf7fda173d2cb4a61320819231ab4fccffb408"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.2/sandscale-linux-arm64"
      sha256 "01ccf49b0a41029c49fd6df577d06f02c381e62d9aec6695605b4ee9ec7f2db1"
    end
    on_intel do
      url "https://github.com/sandscale/cli/releases/download/sandscale-cli-1.4.2/sandscale-linux-x64"
      sha256 "2fe3aa0bef3c2da5a2cb7da6f8836d12db4bb1dfc6e1dcea62688f465f8af180"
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
