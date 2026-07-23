class Rr < Formula
  desc "Zero-dependency build system for composable HTML documents"
  homepage "https://rr.hasanshoaib.com"
  url "https://github.com/hhushhas/rr/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "5871bec398261e581e604740a55013c890e731044da43d574ac8c9a137802afc"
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
