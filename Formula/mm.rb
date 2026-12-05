class Mm < Formula
  desc "Engineer collection tool: init a repo catalog and sync initiatives"
  homepage "https://github.com/sumitasok/meta-meta"
  # The source repository is private, so Homebrew fetches the tag over SSH.
  url "git@github.com:sumitasok/meta-meta.git",
      using:    :git,
      tag:      "v0.10.0",
      revision: "473eeb948ac6173f06f12213e4ffb87d3eb8aa44"
  version "0.10.0"
  head "git@github.com:sumitasok/meta-meta.git", branch: "cursor/mm-root-control-plane-fa24"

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
