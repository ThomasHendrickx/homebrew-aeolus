class AeolusTrierarch < Formula
  desc "Crews the ships of an Aeolus fleet on this machine"
  homepage "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch"
  version "0.51.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.51.0/aeolus-trierarch-darwin-arm64"
      sha256 "fc42ca3e86991fac0e7602ac4ae1a2773d0234c01768dffe172cc01734cca7ac"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.51.0/aeolus-trierarch-darwin-amd64"
      sha256 "e1f49057aea26d3a06601d8db309d235514349a3cae254d89d63857dc7abbbaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.51.0/aeolus-trierarch-linux-arm64"
      sha256 "e6be0290403750421949f76c4d7d9f1216bb0924a05324f004b0b9d1e5cfe159"
    end
    on_intel do
      url "https://github.com/ThomasHendrickx/aeolus-fleet-trierarch/releases/download/v0.51.0/aeolus-trierarch-linux-amd64"
      sha256 "90dcc897b5713d9a3b9a9e3589ac8d3000823a9e218fb6c5baed24c94df57da5"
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
