cask "costlike" do
  arch arm: "arm64", intel: "x64"

  # version and both sha256 lines are rewritten by scripts/update.sh; keep each on one line.
  version "0.12.0"
  sha256 arm:   "6f364969f19edb9f66a26705d01b4378d7b101d01ca86e9aab240d4d0e2638fc",
         intel: "40e1b79386911ba8a59e3f151f4c4c69cbd5a6427d2519716be2c957acd27952"

  url "https://github.com/cloudcertainty/costlike-app-download/releases/download/v#{version}/CostLike-#{version}-#{arch}.dmg",
      verified: "github.com/cloudcertainty/costlike-app-download/"
  name "CostLike"
  desc "Cloud cost management for AWS, Azure, Google Cloud, Hetzner and GitHub"
  homepage "https://costlike.com/"

  # The site's update manifest: the release marked latest, never a draft or a pre-release.
  livecheck do
    url "https://costlike.com/api/updates.json"
    strategy :json do |json|
      json.dig("latest", "version")
    end
  end

  # Must match the app's own LSMinimumSystemVersion (Electron's floor), or brew audit fails.
  depends_on macos: :monterey

  app "CostLike.app"

  # The database lives in "costlike" (older versions: "cloud-cost"); Electron keeps its own
  # state under the product name, "CostLike". The glob covers both on a case-sensitive
  # volume; brew style sorts case-insensitively, so two entries differing only in case
  # would tie and flip between runs.
  zap trash: [
    "~/Library/Application Support/[Cc]ost[Ll]ike",
    "~/Library/Application Support/cloud-cost",
    "~/Library/Caches/com.costlike.app",
    "~/Library/Caches/com.costlike.app.ShipIt",
    "~/Library/HTTPStorages/com.costlike.app",
    "~/Library/Logs/CostLike",
    "~/Library/Preferences/com.costlike.app.plist",
    "~/Library/Saved Application State/com.costlike.app.savedState",
  ]
end
