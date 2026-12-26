cask "hellohq" do
  version "0.6.6"
  sha256 "30a0c1e95b558e354254dd1a529b598feb416242d35885c3f117d46c5f9e9da5"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.6.dmg"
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
