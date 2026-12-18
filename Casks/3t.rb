cask "3t" do
  version "1.5.0"
  sha256 "474c8e7a6fa5b352be5ca76b7a1cc054a8b8508f5017c87d5de35dd0cf313d6f"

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
