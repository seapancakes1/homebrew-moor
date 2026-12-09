cask "moor" do
  version "1.0.0"
  sha256 "4027690c6ab0110c706cb8e3e73cdab668419c1624c0c7628f969c6326e4bf53"

  url "https://github.com/seapancakes1/sftp-finder/releases/download/v#{version}/Moor.dmg",
      verified: "github.com/seapancakes1/sftp-finder/"
  name "Moor"
  desc "SFTP and FTP servers as folders in Finder"
  homepage "https://github.com/seapancakes1/sftp-finder"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Moor.app"

  zap trash: [
    "~/Library/Application Support/Moor",
    "~/Library/Caches/io.moor.Moor",
    "~/Library/Containers/io.moor.Moor",
    "~/Library/Containers/io.moor.Moor.FileProvider",
    "~/Library/Group Containers/3VB6MP29FK.io.moor.Moor",
    "~/Library/Preferences/io.moor.Moor.plist",
    "~/Library/Preferences/io.moor.Moor.FileProvider.plist",
  ]
end
