class Pomo < Formula
  desc "Pomodoro timer with ASCII big digits, session tracking and stats"
  homepage "https://github.com/HinBenjamin/pomo"
  url "https://github.com/HinBenjamin/pomo/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "3d5ef892deb3b549c9adb114cbb6c77bfcb11619ce3ba2eb217708e35bf32baa"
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
