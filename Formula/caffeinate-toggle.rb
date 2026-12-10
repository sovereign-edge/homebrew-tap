class CaffeinateToggle < Formula
  desc "Menu bar switch for the macOS caffeinate command"
  homepage "https://github.com/sovereign-edge/caffeinate-toggle"
  url "https://github.com/sovereign-edge/caffeinate-toggle/archive/82f42fb4b0637b0ee83a3f2d8ad49344f51fd6c3.tar.gz"
  version "1.0"
  sha256 "03a7efd67dcbb4962e0e68fd8309ac1419e7c619165c082ecc4a74401e631f38"
  license "MIT"
  head "https://github.com/sovereign-edge/caffeinate-toggle.git", branch: "main"

  depends_on macos: :ventura

  def install
    app = prefix/"Caffeinate Toggle.app"
    (app/"Contents/MacOS").mkpath
    cp "Info.plist", app/"Contents/Info.plist"
    system "swiftc", "-O", "-target", "#{Hardware::CPU.arch}-apple-macosx13.0",
           "main.swift", "-o", app/"Contents/MacOS/CaffeinateToggle"
    system "codesign", "--force", "--sign", "-", app
    (bin/"caffeinate-toggle").write <<~SH
      #!/bin/sh
      # With arguments (for example --login-item status) run the app's own binary; without, open the menu bar app.
      if [ "$#" -gt 0 ]; then
        exec "#{opt_prefix}/Caffeinate Toggle.app/Contents/MacOS/CaffeinateToggle" "$@"
      fi
      exec /usr/bin/open "#{opt_prefix}/Caffeinate Toggle.app"
    SH
  end

  def caveats
    <<~EOS
      Start the menu bar app with:
        caffeinate-toggle
      The app is built on your Mac and ad-hoc signed, so macOS does not ask about it.
      It lives at:
        #{opt_prefix}/Caffeinate Toggle.app
      If you use Launch at Login, turn it off and on again after an upgrade.
    EOS
  end

  test do
    assert_path_exists prefix/"Caffeinate Toggle.app/Contents/MacOS/CaffeinateToggle"
    system "codesign", "--verify", prefix/"Caffeinate Toggle.app"
    assert_match "launch at login:", shell_output("#{bin}/caffeinate-toggle --login-item status")
  end
end
