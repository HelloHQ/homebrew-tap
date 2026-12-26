cask "hellohq" do
  version "0.6.7"
  sha256 "a1732e837800d73c3ef47ec82aa62723cff9f97e545b96a52c06bb84f9a8f9e6"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.7.dmg"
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
