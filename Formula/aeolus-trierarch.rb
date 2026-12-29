class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.52.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.0/aeolus-trierarch-darwin-arm64"
      sha256 "43f1bc229c77bd483f360f2441331e6d307dc8c52c30f9b9f6a762ab37549714"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.0/aeolus-trierarch-darwin-amd64"
      sha256 "61d7887dc171c800a929d5f6e49b03ad8077f41873f0aaffd152ddee2224351b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.0/aeolus-trierarch-linux-arm64"
      sha256 "f12d3f1c5eddda58ba57e61017615f16880bcaf553cc0623be0329531edca8f2"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.52.0/aeolus-trierarch-linux-amd64"
      sha256 "a1c89839434a435e6cbd4f1fddae38f2c240c218e8193be996aa70f51d04ae01"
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
