cask "aiusage" do
  version "0.1.0"
  sha256 "aa797c0367d78b41087b2cb4241a52cda9851b66f10a11349b26b86bbe6d9f5f"

  url "https://github.com/euzin/aiusage/releases/download/v#{version}/AIUsage.zip"
  name "AIUsage"
  desc "Menu bar app showing token usage and estimated cost of local AI coding tools"
  homepage "https://github.com/euzin/aiusage"

  depends_on macos: ">= :sonoma"

  app "AIUsage.app"

  zap trash: [
    "~/Library/Application Support/AIUsage",
    "~/Library/Caches/AIUsage",
    "~/Library/Preferences/dev.aiusage.AIUsage.plist",
  ]

  caveats <<~EOS
    This build is ad-hoc signed and not notarized. If macOS refuses to open it, run:
      xattr -d com.apple.quarantine /Applications/AIUsage.app
  EOS
end
