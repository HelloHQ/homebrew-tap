cask "hellohq" do
  version "0.5.3"
  sha256 "e93f4597b269112ec1befae5328f462865ba32c62c3498926c7fdbceec1fb3d8"

  url "https://releases.hellohq.com/releases/HelloHQ-0.5.3.dmg"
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
