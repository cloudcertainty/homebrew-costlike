cask "costlike" do
  arch arm: "arm64", intel: "x64"

  # version and both sha256 lines are rewritten by scripts/update.sh; keep each on one line.
  version "0.13.0"
  sha256 arm:   "9d9bf0a51d3d8b690ccec300e891846afc3ed1a8e832fc9033988c5676516116",
         intel: "87c956d28fa88686fa6a1c125cd813da287dbade674fd7d6eccec5d2d79a17c4"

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
