class Skillbox < Formula
  desc "Agent-agnostic CLI for discovering and loading focused coding-agent skills"
  homepage "https://github.com/hhushhas/skillbox"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/hhushhas/skillbox/releases/download/v0.4.0/skillbox-0.4.0-aarch64-apple-darwin.tar.gz"
    sha256 "9d8d7d3f74d1c271d91d32f72990b730b93be769a8149c17c6650be308805223"
  else
    url "https://github.com/hhushhas/skillbox/archive/refs/tags/v0.4.0.tar.gz"
    sha256 "bf57bba19062ddbd31a3d538ea36d789bafc90d6bc5024df2e32d7718fa4b98b"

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
