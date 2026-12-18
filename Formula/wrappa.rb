class Wrappa < Formula
  desc "Build macOS apps from .wap files, written in Wrapp, a Dockerfile-like language"
  homepage "https://wrappa.cals.cafe"
  url "https://github.com/callumgare/wrappa/releases/download/v0.1.0/wrappa-0.1.0-macos.zip"
  sha256 "0dd19d110a23d0df6ea048de2c22591b3fe6c378933a8a92e91fbeeb3a65e17c"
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
