cask "hellohq" do
  version "0.6.12"
  sha256 "56cd5f38ff61d6e3a2137db01d85f98e987ab7797d99195c8e55b9b7627add4a"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.12.dmg"
  name "HelloHQ"
  desc "Grow and protect your wealth — local-first, plugin-extensible"
  homepage "https://hellohq.com/"

  # The app updates itself with Sparkle, so `brew upgrade` leaves it alone
  # unless run with --greedy.
  auto_updates true
  depends_on macos: :sonoma

  app "HelloHQ.app"

  zap trash: [
    "~/Library/Application Support/com.hellohq.hellohq",
    "~/Library/Caches/com.hellohq.hellohq",
    "~/Library/Preferences/com.hellohq.hellohq.plist",
  ]
end
