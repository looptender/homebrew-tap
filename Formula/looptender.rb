class Looptender < Formula
  desc "Keep long-running coding-agent loops going"
  homepage "https://github.com/looptender/looptender"
  # The Sustainable Use License 1.0 is not on the SPDX list. v0.1.5 and every
  # earlier release are Apache-2.0.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.4.0/keepgoing_0.4.0_darwin_arm64.tar.gz"
      sha256 "82b07d69f8997a01e28211f2f072397a4a636b42c89b95861a859dc11bf7d4a7"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.4.0/keepgoing_0.4.0_darwin_amd64.tar.gz"
      sha256 "f9d7c89dc5e30fde304a6cb33b94113a04b4e187c3b1ed3f2950c5a5fe614b50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.4.0/keepgoing_0.4.0_linux_arm64.tar.gz"
      sha256 "552b0e7583097d60428cbb67d416c96e7fadd5c914c196744442852b6cfac42e"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.4.0/keepgoing_0.4.0_linux_amd64.tar.gz"
      sha256 "65303161fceda03ba7e32287c538c35e650c334c9bd10f3fdf2f12deb5674bf7"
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
