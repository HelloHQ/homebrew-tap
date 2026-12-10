cask "hellohq" do
  version "0.5.2"
  sha256 "e21a62c562bc004db194a3520a66098487bc6f3f0cb1a5426e43969ee694b9da"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.2.dmg"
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
