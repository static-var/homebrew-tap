class BuildBrief < Formula
  desc "Reduce noisy Gradle output into concise build summaries"
  homepage "https://bb.staticvar.dev"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.1/build-brief_0.3.1_darwin_arm64.tar.gz"
      sha256 "a09ecac85f1dfa341f444f5daa1e699d7f3e74974c76d7ce0b0960bf0a76601e"
    elsif Hardware::CPU.intel?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.1/build-brief_0.3.1_darwin_amd64.tar.gz"
      sha256 "8206977031afe58da09c33b774c0749b25a28ae8cb254b72f230d7921ad24ff1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.1/build-brief_0.3.1_linux_arm64.tar.gz"
      sha256 "2075568eed885ad2d06b6d900b9e32b5f753c5c768f2220e9538d4d73e2c0d05"
    elsif Hardware::CPU.intel?
      url "https://github.com/static-var/build-brief/releases/download/v0.3.1/build-brief_0.3.1_linux_amd64.tar.gz"
      sha256 "9c111bd64f4056735d17edd0dbfa6ee6fc91dde6a17a0c6f2be954b1b966229f"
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
