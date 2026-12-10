class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.50.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.50.0/aeolus-trierarch-darwin-arm64"
      sha256 "46d3b817176b99cd29d6aba68493957cfc6f3ba1bdfc1c83e7b0c853edf23cc7"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.50.0/aeolus-trierarch-darwin-amd64"
      sha256 "019d98bfd288d6aad5a7fc315122a25ab33c145699b89c51c5ab2ebcae601c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.50.0/aeolus-trierarch-linux-arm64"
      sha256 "0aeaa45a4b5a80f84e1a460cff9fcb943ba59ef3b288bef75be2a95097d33df3"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.50.0/aeolus-trierarch-linux-amd64"
      sha256 "c34736f334bb5a659fc0e13dd6920eeeb72bd1a1eae4c3ab564e94d017843838"
    end
  end

  def install
    binary = Dir["aeolus-trierarch-*"].first
    chmod 0555, binary
    bin.install binary => "aeolus-trierarch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aeolus-trierarch --version --json")
  end
end
