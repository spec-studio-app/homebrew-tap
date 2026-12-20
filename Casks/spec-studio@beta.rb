cask "spec-studio@beta" do
  version "0.17.0-beta.1"
  sha256 "dc7e5ae435d51fec5cf7e7e33ca8cbd65eb994b86f34fd9d4a2acb4ab2bee3e7"

  url "https://github.com/spec-studio-app/site/releases/download/v#{version}/Spec-Studio-Beta-#{version}.dmg"
  name "Spec Studio Beta"
  desc "Beta of Spec Studio, installed beside the final app with its own data"
  homepage "https://spec-studio-app.github.io/site/"

  livecheck do
    url "https://github.com/spec-studio-app/site"
    regex(/^v?(\d+(?:\.\d+)+-beta\.\d+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["tag_name"]&.match(regex)&.[](1)
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Spec Studio Beta.app"

  zap launchctl: "com.specstudio.agent.beta",
      script:    {
        executable:   "/usr/bin/security",
        args:         ["delete-generic-password", "-s", "Spec Studio Beta relay"],
        must_succeed: false,
      },
      trash:     [
        "~/Library/Application Support/Spec Studio Beta",
        "~/Library/Caches/dev.local.spec-studio.beta",
        "~/Library/Caches/Spec Studio Beta",
        "~/Library/HTTPStorages/dev.local.spec-studio.beta",
        "~/Library/LaunchAgents/com.specstudio.agent.beta.plist",
        "~/Library/Logs/Spec Studio Beta",
        "~/Library/Preferences/dev.local.spec-studio.beta.plist",
        "~/Library/WebKit/dev.local.spec-studio.beta",
      ]
end
