class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.46.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.1/aeolus-trierarch-darwin-arm64"
      sha256 "92f623accf5d230e50871b73952b0f6fadbf14a2732692041650eaea046f41bb"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.1/aeolus-trierarch-darwin-amd64"
      sha256 "283c5ae9f18226e2637f5a0278597b9071b6ea2a8115537b470b65e88734710a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.1/aeolus-trierarch-linux-arm64"
      sha256 "03a6053608582592190c5d42fb6af5bb2789369852c260285b2f9ffbb3b09cb4"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.46.1/aeolus-trierarch-linux-amd64"
      sha256 "0b845a50a066f22aed1e3d28d250bb622ffd3b0d259073524422850f532ad4d1"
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
