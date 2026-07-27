class Rr < Formula
  desc "Zero-dependency build system for composable HTML documents"
  homepage "https://rr.hasanshoaib.com"
  url "https://github.com/hhushhas/rr/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "2166c040d51d0d3bef351dfb2f76570f5542c66302dc6b6fe796dbdba7c06fbe"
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
