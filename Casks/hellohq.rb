cask "hellohq" do
  version "0.5.8"
  sha256 "ae5ec8478fbd4497b2c94b9cdddbdd856f2e664ea3e0242bac0c5dda7f4065c6"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.8.dmg"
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
