class Wrappa < Formula
  desc "Build macOS apps from .wap files, written in Wrapp, a Dockerfile-like language"
  homepage "https://wrappa.cals.cafe"
  url "https://github.com/callumgare/wrappa/releases/download/v0.1.0-rc.1/wrappa-0.1.0-rc.1-macos.zip"
  sha256 "16f814f4e64e406aa4893d3d08bae9ee1ecbe5e523275869d9a04cb127c8c605"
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
