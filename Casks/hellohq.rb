cask "hellohq" do
  version "0.5.1"
  sha256 "ec306e15edb99d54979137ee50c0034159f49bffbf3dd58c8d44b19e61c60ee7"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.1.dmg"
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
