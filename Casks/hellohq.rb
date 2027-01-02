cask "hellohq" do
  version "0.6.14"
  sha256 "6e33558312d4ee1f872646445b6a3770d907d930e3cb63687d8b7bf6aa5a423c"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.14.dmg"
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
