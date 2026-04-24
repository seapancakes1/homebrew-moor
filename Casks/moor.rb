cask "moor" do
  version "1.0.0"
  sha256 "51d42e1b712cb194f4817697052d0b2e6a70f4a9172892aab8bc5b272d49f675"

  url "https://github.com/seapancakes1/sftp-finder/releases/download/v#{version}/Moor-#{version}.dmg",
      verified: "github.com/seapancakes1/sftp-finder/"
  name "Moor"
  desc "SFTP and FTP servers as folders in Finder"
  homepage "https://github.com/seapancakes1/sftp-finder"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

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
