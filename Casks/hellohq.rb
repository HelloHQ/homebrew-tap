cask "hellohq" do
  version "0.6.10"
  sha256 "8b57726bfcac40828aecd832c8133fcc71cb252d3feaa83842cab12974725958"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.10.dmg"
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
