cask "hellohq" do
  version "0.5.5"
  sha256 "047c51ec88d1731ae4df88779b589f768c97ab7d9316ea4b3926e7c65fbea86c"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.5.dmg"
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
