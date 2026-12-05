class Mm < Formula
  desc "Engineer collection tool: init a repo catalog and sync initiatives"
  homepage "https://github.com/sumitasok/meta-meta"
  url "https://api.github.com/repos/sumitasok/meta-meta/tarball/v0.10.0"
  sha256 "a66387084a2c7c37215edfeb8f9c89a53b36d865938317937f6fd40cf025523d"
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
