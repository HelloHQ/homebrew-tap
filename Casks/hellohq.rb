cask "hellohq" do
  version "0.6.1"
  sha256 "8fe9003dc7fa62cfcec34b69e6d0ae1007fe00de1f3d52cd74a3459563f6d0d8"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.1.dmg"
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
