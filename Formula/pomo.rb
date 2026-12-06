class Pomo < Formula
  desc "Pomodoro timer with ASCII big digits, session tracking and stats"
  homepage "https://github.com/HinBenjamin/pomo"
  url "https://github.com/HinBenjamin/pomo/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "c185c0427ae0c15c7523da8c96c274152272a3981f11cb1da73579fb52178ad2"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "pomo.py"
    (bin/"pomo").write <<~SHELL
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/pomo.py" "$@"
    SHELL
    bin.install_symlink "pomo" => "pomodoro"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/pomo --help")
  end
end
