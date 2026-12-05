class Mm < Formula
  desc "Engineer collection tool: init a repo catalog and sync initiatives"
  homepage "https://github.com/sumitasok/meta-meta"
  url "https://github.com/sumitasok/meta-meta/archive/refs/tags/v0.10.0.tar.gz"
  sha256 "608e2a7db880657bc20649eff7565a8d4202b86bc5675cb14fac8d7737f165d2"
  head "https://github.com/sumitasok/meta-meta.git", branch: "cursor/mm-root-control-plane-fa24"

  depends_on "python@3.13"

  def install
    libexec.install Dir["*"]
    (bin/"mm").write <<~SH
      #!/bin/bash
      export PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}"
      export MM_ROOT="${MM_ROOT:-#{libexec}}"
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" -m mm.cli "$@"
    SH
  end

  test do
    system bin/"mm", "init", "sample", "--non-interactive"
    assert_predicate testpath/"sample/meta.yaml", :exist?
  end
end
