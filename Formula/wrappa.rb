class Wrappa < Formula
  desc "Build macOS apps from .wap files, written in Wrapp, a Dockerfile-like language"
  homepage "https://wrappa.cals.cafe"
  url "https://github.com/callumgare/wrappa/releases/download/v0.2.0/wrappa-0.2.0-macos.zip"
  sha256 "18a27eb1c8f0901782366c2fa99ed69773c62af4a4e1b188b42a7a1431843de3"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :sequoia

  def install
    libexec.install "wrappa", "wrappa_Wrappa.bundle"
    bin.install_symlink libexec/"wrappa"
    generate_completions_from_executable(bin/"wrappa", "--generate-completion-script")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wrappa --version")
  end
end
