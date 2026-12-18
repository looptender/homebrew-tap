class Looptender < Formula
  desc "Keep long-running coding-agent loops going"
  homepage "https://github.com/looptender/looptender"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.5.0/keepgoing_0.5.0_darwin_arm64.tar.gz"
      sha256 "8731ef6ba3db3a1df44db0bbb001731ef3bb208550f63d329f47242c6a5ba881"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.5.0/keepgoing_0.5.0_darwin_amd64.tar.gz"
      sha256 "d633f198b87ab1463c46297f1056f9ccaec63898d6551d92d618b369188d5af7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.5.0/keepgoing_0.5.0_linux_arm64.tar.gz"
      sha256 "15e8871fbb02369656462738f07e331579a159004a5f66ee37f1506787fef50c"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.5.0/keepgoing_0.5.0_linux_amd64.tar.gz"
      sha256 "959c1618390b23043116f52dcebbe3790ff0e19ba511d422aaac6d3428f3ee5a"
    end
  end

  def install
    bin.install "keepgoing"
    bin.install_symlink "keepgoing" => "looptender"
    # LICENSE and README.md are installed as metafiles.
    prefix.install "LICENSING.md", "THIRD_PARTY_NOTICES", "LICENSES"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/keepgoing version")
    assert_match "v#{version}", shell_output("#{bin}/looptender version")
    assert_equal (bin/"keepgoing").realpath, (bin/"looptender").realpath
    help = shell_output("#{bin}/keepgoing init --help 2>&1")
    assert_match "task-file", help
    assert_match "with-goal", help
    assert_match "max-sends", help
    assert_match "state-dir", shell_output("#{bin}/keepgoing timeline --help 2>&1")
    assert_match "private", shell_output("#{bin}/keepgoing goal show --help 2>&1")
    assert_match "registry", shell_output("#{bin}/keepgoing client status --help 2>&1")
    assert_match "thread", shell_output("#{bin}/keepgoing transfer preview --help 2>&1")
    assert_match "allow-changes", shell_output("#{bin}/keepgoing panel --help 2>&1")
    assert_path_exists prefix/"LICENSE"
    assert_path_exists prefix/"LICENSING.md"
    assert_path_exists prefix/"THIRD_PARTY_NOTICES"
    assert_path_exists prefix/"LICENSES/Apache-2.0.txt"
  end
end
