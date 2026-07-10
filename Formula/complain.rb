class Complain < Formula
  desc "Tiny outlet for coding agents to complain about broken tooling"
  homepage "https://complain.hasanshoaib.com"
  url "https://github.com/hhushhas/complain/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a520d020ce2c64f902935996cee2e0e3abb5d1b099a28b29c22e202cba5f65a2"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"complain").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/complain.js" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/complain --version")
  end
end
