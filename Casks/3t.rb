cask "3t" do
  version "1.6.1"
  sha256 "4feed2ba8053da854f2e26a94beeb47e2a5904ba67ba5849396ae967c92a2169"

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
