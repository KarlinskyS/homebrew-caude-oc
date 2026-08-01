class Coc < Formula
  desc "Menu bar app showing Claude Code's 5-hour/weekly usage windows"
  homepage "https://github.com/KarlinskyS/caude-o-clock"
  url "https://github.com/KarlinskyS/caude-o-clock.git",
      tag:      "v0.1.0",
      revision: "2755fc7667edf6f7a3d2161c2ad239852abd62cd",
      using:    :git

  depends_on :macos
  depends_on "python@3.12"

  def install
    venv = libexec/"venv"
    system formula_opt_bin("python@3.12")/"python3.12", "-m", "venv", venv
    system venv/"bin/pip", "install", "--upgrade", "pip"
    system venv/"bin/pip", "install", "pyobjc-framework-Cocoa"

    libexec.install Dir["*"]

    (bin/"coc").write <<~EOS
      #!/bin/bash
      exec "#{venv}/bin/python" "#{libexec}/ccusagebar.py" "$@"
    EOS
    (bin/"coc").chmod 0755
  end

  service do
    run [opt_bin/"coc"]
    keep_alive successful_exit: false
    log_path var/"log/coc.log"
    error_log_path var/"log/coc.err.log"
  end

  test do
    system libexec/"venv/bin/python", "-c", "import sys; sys.path.insert(0, '#{libexec}'); import ccusagebar"
  end
end
