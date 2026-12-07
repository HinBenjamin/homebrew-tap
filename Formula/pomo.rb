class Pomo < Formula
  desc "Pomodoro timer with ASCII big digits, session tracking and stats"
  homepage "https://github.com/HinBenjamin/pomo"
  url "https://github.com/HinBenjamin/pomo/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "4ef778b21d3ac9da2caab1070d40fcf668ae17b19f43262194e7265fa73c358f"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "pomo.py"
    (bin/"pomo").write <<~SHELL
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.12")}/python3.12" "#{libexec}/pomo.py" "$@"
    SHELL
    bin.install_symlink "pomo" => "pomodoro"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/pomo --help")
  end
end
