cask "mdless" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.2.7"
  sha256 arm:   "0f498def7ebe1010ee1401bd9d28b5974dd874188eac35685a7a28d6ed74d05f",
         intel: "f48bd60f5fd49d765e476ffaf614373c5af4c4e8970e0d43d4af8134d82c65fa"

  url "https://github.com/raykrueger/mdless/releases/download/v#{version}/mdless-macos-#{arch}",
      using: :curl
  name "mdless"
  desc "Terminal-based markdown file viewer"
  homepage "https://github.com/raykrueger/mdless"

  depends_on :macos

  binary "mdless-macos-#{arch}", target: "mdless"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-d", "com.apple.quarantine", "#{staged_path}/mdless-macos-#{arch}"],
                   must_succeed: false
  end
end
