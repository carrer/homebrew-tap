cask "3t" do
  version "1.4.0"
  sha256 "d313e52202167c94b846a08ac0c363d24cc9df0fd0264e9167fe536c86c4212b"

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
