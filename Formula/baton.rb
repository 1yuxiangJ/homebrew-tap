class Baton < Formula
  desc "Machine-wide build scheduler for parallel coding agents on Apple Silicon"
  homepage "https://github.com/1yuxiangJ/Baton"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/1yuxiangJ/Baton/releases/download/v0.2.1/baton-v0.2.1-darwin-arm64.tar.gz"
      sha256 "753e78219cd088c5c6fd36077945782b76dad5760e593db67e11a9fd3be2b7ad"
    end
  end

  def install
    bin.install "baton"
  end

  def caveats
    <<~EOS
      Start Baton in the background (user-level launchd, no sudo):
        baton service install

      Enable transparent PATH shims in ~/.zshrc:
        eval "$(baton init zsh)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baton version")
  end
end
