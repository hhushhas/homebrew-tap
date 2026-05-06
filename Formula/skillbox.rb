class Skillbox < Formula
  desc "Agent-agnostic CLI for discovering and loading focused coding-agent skills"
  homepage "https://github.com/hhushhas/skillbox"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/hhushhas/skillbox/releases/download/v0.1.8/skillbox-v0.1.8-aarch64-apple-darwin.tar.gz"
    sha256 "0d389bcd043839cd0e4938213d33afb66dba8d7934b165e9a4714159680138e2"
  else
    url "https://github.com/hhushhas/skillbox/archive/refs/tags/v0.1.8.tar.gz"
    sha256 "294102d723f00a1c38a9851fcc9157761080b5b87f80565be663fa404c05e88e"

    depends_on "rust" => :build
  end

  def install
    binary = if (buildpath/"skillbox").exist?
      buildpath/"skillbox"
    else
      buildpath/"skillbox-aarch64-apple-darwin/skillbox"
    end

    if binary.exist?
      bin.install binary
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillbox --version")
    assert_match "Commands:", shell_output("#{bin}/skillbox help")
  end
end
