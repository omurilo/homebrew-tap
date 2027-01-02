class Murilinho < Formula
  desc "Personal Slack assistant with local AI agents"
  homepage "https://github.com/omurilo/murilinho"
  url "https://github.com/omurilo/murilinho/releases/download/v1.5.0/murilinho-darwin-arm64.zip"
  version "1.5.0"
  sha256 "a49502a206f5b2db6193055fc2c531b1b7382c59f37b8686f818153d57bf21f5"
  license "MPL-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "murilinho"
    doc.install "NOTICE", "LICENSE"
  end

  def caveats
    <<~EOS
      Create a private profile before running setup:
        mkdir -p "$HOME/Library/Application Support/Murilinho"
        cd "$HOME/Library/Application Support/Murilinho"
        chmod 700 .
        murilinho setup
      Edit PERSONA.md, then run murilinho start from the profile.
      Before upgrading, run murilinho drain and wait until murilinho status reports stopped.
    EOS
  end

  test do
    assert_match "Murilinho", shell_output("#{bin}/murilinho --help")
  end
end
