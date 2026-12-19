class Pomo < Formula
  desc "Pomodoro timer with ASCII big digits, session tracking and stats"
  homepage "https://github.com/HinBenjamin/pomo"
  url "https://github.com/HinBenjamin/pomo/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "b2047ebdf4b21109d219863886986f06aac7d14175cc603feaf70c44cb5e48ed"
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
