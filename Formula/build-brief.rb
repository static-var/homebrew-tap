class BuildBrief < Formula
  desc "Reduce noisy Gradle output into concise build summaries"
  homepage "https://bb.staticvar.dev"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.0/build-brief_0.3.0_darwin_arm64.tar.gz"
      sha256 "a4446c7c8f9e0df0efc633b048436bd4f357a3401f9fa412f28406e373321823"
    elsif Hardware::CPU.intel?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.0/build-brief_0.3.0_darwin_amd64.tar.gz"
      sha256 "07f1e9693501d523181ed8f9449a85cba477f0925413c91652ba459447f9f589"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.0/build-brief_0.3.0_linux_arm64.tar.gz"
      sha256 "a918b9f98fadc3e87bea4c90e9738ca3b105ec8c8d36d42c03e9e3cdbf14fae1"
    elsif Hardware::CPU.intel?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.0/build-brief_0.3.0_linux_amd64.tar.gz"
      sha256 "44cdd0d0baace86fba8a1c17dc50e0b5fddc99e805285cf0c745d094fcbece37"
    end
  end

  def install
    binary = ["build-brief", *Dir["build-brief_*/build-brief"].sort].find { |path| File.file?(path) }
    raise "build-brief binary not found in archive" unless binary

    bin.install binary => "build-brief"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/build-brief --version")
  end
end
