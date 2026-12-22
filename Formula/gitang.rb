class Gitang < Formula
  desc "Native macOS Git client with a live command log"
  homepage "https://github.com/manocode-works/Gitang"
  url "https://github.com/manocode-works/Gitang/releases/download/v0.1.0/gitang-0.1.0.tar.gz"
  sha256 "e1839308d6634488b6b321525aacef24be5c5957f5827b44f78478d4fc4f75cf"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    system "./build-app.sh", "--homebrew"
    libexec.install "Gitang.app"
    (bin/"gitang").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Gitang.app"
    SH
  end

  def caveats
    <<~EOS
      Run gitang to open Gitang.
      To add an optional Applications shortcut, run:
        mkdir -p ~/Applications
        ln -s "#{opt_libexec}/Gitang.app" ~/Applications/Gitang.app
    EOS
  end

  test do
    app = libexec/"Gitang.app"
    assert_predicate app/"Contents/MacOS/Gitang", :executable?
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw '#{app}/Contents/Info.plist'").strip
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
