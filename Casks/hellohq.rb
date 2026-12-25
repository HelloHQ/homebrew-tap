cask "hellohq" do
  version "0.6.5"
  sha256 "b582378eff66ee4663b81b468da574274d200a3c896840c8e7c90f8e50a3da90"

  url "https://releases.hellohq.com/releases/HelloHQ-0.6.5.dmg"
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
