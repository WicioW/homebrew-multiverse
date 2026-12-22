cask "multiverse" do
  version "0.1.21"
  sha256 "af7c542809bb4d8f8dca3d03b7b474e6fc3e2024398ee2c7e93dd39ae2e19b75"

  url "https://github.com/WicioW/multiverse/releases/download/v#{version}/Multiverse-#{version}.dmg"
  name "Multiverse"
  desc "Hold three fingers, then swipe through a row of all your Spaces"
  homepage "https://wiciow.github.io/multiverse/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Multiverse.app"

  zap trash: "~/Library/Preferences/io.github.wiciow.multiverse.plist"
end
