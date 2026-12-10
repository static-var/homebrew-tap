class Nearleaf < Formula
  desc "Your Nearleaf note and drawing in the terminal, for you and your coding agents"
  homepage "https://nearleaf.page/agents"
  version "1.1.6"

  on_macos do
    depends_on arch: :arm64

    url "https://downloads.nearleaf.page/cli/1.1.6/nearleaf_1.1.6_darwin_arm64.tar.gz"
    sha256 "c42c068cd6682fc66da1a33471a6431d783507a9e139f78044b83c25c5da490a"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://downloads.nearleaf.page/cli/1.1.6/nearleaf_1.1.6_linux_arm64.tar.gz"
      sha256 "864571777f286d5315158aca22f6fcefbdaa4489cc41913acfa2327269c85013"
    elsif Hardware::CPU.intel?
      url "https://downloads.nearleaf.page/cli/1.1.6/nearleaf_1.1.6_linux_amd64.tar.gz"
      sha256 "4f6b0f529752934069241b7ea45ecc80c5d04c3144dc153b7bc8e71d929f09ad"
    end
  end

  def install
    bin.install "nearleaf"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nearleaf --version")
  end
end
