cask "multiverse" do
  version "0.1.15"
  sha256 "e7ef8cb4e5bae4981561bf599b0541b64da61cbd83154a7a5bdd316965a66bbc"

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
