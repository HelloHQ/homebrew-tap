cask "hellohq" do
  version "0.6.8"
  sha256 "ea9c5b5a7e515987ccf910b21f20fc1582cb83555a7a2f00c502e84f6dac707e"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.8.dmg"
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
