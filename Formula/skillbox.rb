class Skillbox < Formula
  desc "Agent-agnostic CLI for discovering and loading focused coding-agent skills"
  homepage "https://github.com/hhushhas/skillbox"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/hhushhas/skillbox/releases/download/v0.3.0/skillbox-0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "2553a4475c480828bc0b1fa1f964593b6c315fec55a09410ef0b38e8956f315a"
  else
    url "https://github.com/hhushhas/skillbox/archive/refs/tags/v0.3.0.tar.gz"
    sha256 "24ee17b9335066d9fc3b9b0548d5b4adbc4a85480671b0542ae5c53176542d00"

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
