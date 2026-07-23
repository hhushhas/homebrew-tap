class Rr < Formula
  desc "Zero-dependency build system for composable HTML documents"
  homepage "https://rr.hasanshoaib.com"
  url "https://github.com/hhushhas/rr/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "a985cd677dd59d5a8cc92b1ed5a36132f97fde2bdc12e13769f4ae4309c53d7f"
  license "MIT"

  depends_on "node"

  def install
    libexec.install Dir["*"]
    (bin/"rr").write <<~SH
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/rr.js" "$@"
    SH
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rr --version")
  end
end
