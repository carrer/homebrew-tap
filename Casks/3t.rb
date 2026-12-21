cask "3t" do
  version "1.6.0"
  sha256 "b67a75b26f129d68d97fc7581e40e8869d597c8ce7d98d1ed374e83489d97002"

  url "https://get3t.app/downloads/3t-#{version}-macos.dmg"
  name "3T"
  name "Tiny Time Tracker"
  desc "Automatic time tracker that keeps your data on your computer"
  homepage "https://get3t.app/"

  livecheck do
    url "https://get3t.app/version.json"
    strategy :json do |json|
      json["version"]&.delete_prefix("v")
    end
  end

  depends_on macos: :ventura

  app "3T.app"

  zap trash: "~/Library/Application Support/3t"
end
