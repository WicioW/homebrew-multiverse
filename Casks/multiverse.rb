cask "multiverse" do
  version "0.1.25"
  sha256 "ad59a0957c80691287f189ac9c826c15eb915ac6f4e4779e56ad729386c14608"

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
