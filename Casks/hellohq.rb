cask "hellohq" do
  version "0.6.4"
  sha256 "a3b0d6dc7904f93096dd0971cac8dcbe69c4ec22212b8fc64f9449495e22e23c"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.4.dmg"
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
