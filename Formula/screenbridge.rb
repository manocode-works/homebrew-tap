class Screenbridge < Formula
  desc "Share and control a Mac display over a local network"
  homepage "https://github.com/manocode-works/ScreenBridge"
  url "https://github.com/manocode-works/ScreenBridge/releases/download/v0.2.12/screenbridge-0.2.12.tar.gz"
  sha256 "4d07f18d0b4813535153ba975ab428d1d992e1215043b959a25a9c1b697cf352"
  license :cannot_represent

  depends_on :macos
  depends_on xcode: ["26.0", :build]

  def install
    # Homebrew already sandboxes the build. SwiftUI's built-in @State macro
    # cannot start a nested sandbox on macOS with Xcode 27.
    config = buildpath/"Homebrew.xcconfig"
    config.write "OTHER_SWIFT_FLAGS = $(inherited) -Xfrontend -disable-sandbox\n"
    ENV["XCODE_XCCONFIG_FILE"] = config.to_s
    system "./build-app.sh"
    libexec.install ".build/DerivedData/Build/Products/Release/ScreenBridge.app"
    (bin/"screenbridge").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/ScreenBridge.app"
    SH
  end

  def caveats
    <<~EOS
      Run screenbridge to open the app. Use the same version on both Macs.
      To add an optional Finder shortcut if the destination is unused:
        mkdir -p ~/Applications
        ln -s "#{opt_libexec}/ScreenBridge.app" ~/Applications/ScreenBridge.app
    EOS
  end

  test do
    app = libexec/"ScreenBridge.app"
    assert_predicate bin/"screenbridge", :executable?
    assert_predicate app/"Contents/MacOS/ScreenBridge", :executable?
    assert_predicate app/"Contents/Resources/LICENSE", :file?
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw '#{app}/Contents/Info.plist'").strip
    archs = shell_output("/usr/bin/lipo -archs '#{app}/Contents/MacOS/ScreenBridge'").split
    assert_includes archs, "arm64"
    assert_includes archs, "x86_64"
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
