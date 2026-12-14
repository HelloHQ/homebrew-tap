cask "hellohq" do
  version "0.5.4"
  sha256 "5ef9b47ffb93930c8ac7d34daf8c192c209e33b37da668b3f3b23be09c6df274"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.4.dmg"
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
