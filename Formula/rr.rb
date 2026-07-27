class Rr < Formula
  desc "Zero-dependency build system for composable HTML documents"
  homepage "https://rr.hasanshoaib.com"
  url "https://github.com/hhushhas/rr/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "acf78051ff1ccfee588c72477c5d77448f2c91807dd60763ee4d4a8962762a85"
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
