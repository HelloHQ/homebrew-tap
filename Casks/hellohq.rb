cask "hellohq" do
  version "0.6.2"
  sha256 "ed18892f91c285daf2f2d998bf4851c7fed859c85f598b46e3411eea7e00fe8f"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.2.dmg"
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
