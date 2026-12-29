class MurilinhoRc1 < Formula
  desc "Personal Slack assistant with local AI agents"
  homepage "https://github.com/omurilo/murilinho"
  url "https://github.com/omurilo/murilinho/releases/download/v1.0.0-rc.1/murilinho-darwin-arm64.zip"
  version "1.0.0-rc.1"
  sha256 "fddbc597095f6cd2af671b2733ba85b793c2d245e8797b69c034ac58f2feefef"
  license "MPL-2.0"

  keg_only "this historical preview conflicts with the default murilinho executable"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "murilinho"
    doc.install "NOTICE", "LICENSE"
  end

  test do
    assert_match "Murilinho", shell_output("#{bin}/murilinho --help")
  end
end
