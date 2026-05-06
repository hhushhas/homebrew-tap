class Skillbox < Formula
  desc "Agent-agnostic CLI for discovering and loading focused coding-agent skills"
  homepage "https://github.com/hhushhas/skillbox"
  url "https://github.com/hhushhas/skillbox/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "294102d723f00a1c38a9851fcc9157761080b5b87f80565be663fa404c05e88e"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skillbox --version")
    assert_match "Commands:", shell_output("#{bin}/skillbox help")
  end
end
