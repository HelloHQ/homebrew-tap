cask "hellohq" do
  version "0.6.9"
  sha256 "37f9c7b5b58c893dba481258f172176ec864b2bc73803de4111c7cf46ef7b366"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.9.dmg"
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
