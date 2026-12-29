class Murilinho < Formula
  desc "Personal Slack assistant with local AI agents"
  homepage "https://github.com/omurilo/murilinho"
  url "https://github.com/omurilo/murilinho/releases/download/v1.0.3/murilinho-darwin-arm64.zip"
  version "1.0.3"
  sha256 "2f32c84aeb3cf1399e136ff2dbf735f7b9da59259d968ff4e7a6e668bbee75db"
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
