class Looptender < Formula
  desc "Keep long-running coding-agent loops going"
  homepage "https://github.com/looptender/looptender"
  license :cannot_represent

  on_macos do
    depends_on macos: :ventura

    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.6.0/keepgoing_0.6.0_darwin_arm64.tar.gz"
      sha256 "0d9a699ec5e7475c6457ebb14dd9ca3f619e5a542365ccbffd7c769634f6f1b5"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.6.0/keepgoing_0.6.0_darwin_amd64.tar.gz"
      sha256 "aa78992557b66d3af26b323e280a87e75eaf78648cd49519e9d830c06322f3ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/looptender/looptender/releases/download/v0.6.0/keepgoing_0.6.0_linux_arm64.tar.gz"
      sha256 "46554a9aabc135339fa8bb23ab4817d0e274ac0bead2c2421ebceadb6874cb26"
    end
    on_intel do
      url "https://github.com/looptender/looptender/releases/download/v0.6.0/keepgoing_0.6.0_linux_amd64.tar.gz"
      sha256 "f973429749a631ad73093fa53f6aeb37e1259e2e30d40b0f557c9730079b9728"
    end
  end

  def install
    bin.install "keepgoing"
    bin.install_symlink "keepgoing" => "looptender"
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
