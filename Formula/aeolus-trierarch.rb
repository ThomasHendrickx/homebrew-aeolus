class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.49.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.49.0/aeolus-trierarch-darwin-arm64"
      sha256 "a6bb2fc98c601918d40778ede1948068a0bb4f553afc9eebe6892dc07d3b330e"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.49.0/aeolus-trierarch-darwin-amd64"
      sha256 "71084b01e248ffcb129310d6054d32f633681efcdbcdfed6d7acf28f1224c524"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.49.0/aeolus-trierarch-linux-arm64"
      sha256 "bf29b61486ddfe1e8a88afa497253fd542a55e2ca86680da6379493b8ff6d3b7"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.49.0/aeolus-trierarch-linux-amd64"
      sha256 "8f98b1131baa5990c1704ac99967221088e8afa0bb546e57310fa9a74499f3bb"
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
