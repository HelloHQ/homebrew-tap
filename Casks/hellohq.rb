cask "hellohq" do
  version "0.6.11"
  sha256 "718272134ed13e3cc8417049213951f097c4f9ba9cc4d2d108f77af971ffd5ee"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.11.dmg"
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
