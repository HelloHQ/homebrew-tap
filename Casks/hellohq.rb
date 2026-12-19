cask "hellohq" do
  version "0.5.7"
  sha256 "70a0b32c9556a9ecb6f699e9b12498268b2eb7dd0705aa6c8afd7c3f17de38f4"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.7.dmg"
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
