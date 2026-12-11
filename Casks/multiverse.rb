cask "multiverse" do
  version "0.1.16"
  sha256 "0ab92e47fa6b43a9e6ce2d96a8119599e0de8f4295f4812e3200305d848ce6fc"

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
