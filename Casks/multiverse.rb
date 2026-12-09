cask "multiverse" do
  version "0.1.13"
  sha256 "406d734fe3c243dcf476027e8de68a8ed14deca59f35ee205f8e5910764e6308"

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

  caveats <<~EOS
    Multiverse is not notarized by Apple. On first launch macOS says it can't verify the app:
    click Done, then System Settings → Privacy & Security → Open Anyway.
  EOS
end
