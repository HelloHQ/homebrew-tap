cask "hellohq" do
  version "0.6.3"
  sha256 "3c948e48dd3876dd8287681c5ac72ed7aeb65e1565513f7e619a80c1f3263f0a"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.3.dmg"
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
