cask "hellohq" do
  version "0.6.0"
  sha256 "46ac0498a2a3ec3d0f9b878b62600779eac472994867adc0a73c0949715de0b3"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.0.dmg"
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
