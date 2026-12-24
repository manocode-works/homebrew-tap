class Gitang < Formula
  desc "Native macOS Git client with a live command log"
  homepage "https://github.com/manocode-works/Gitang"
  url "https://github.com/manocode-works/Gitang/releases/download/v0.1.3/gitang-0.1.3.tar.gz"
  sha256 "9b224421496014b37fcba1f2e792b162388bc6e3bdd71d70315ef982afef4005"
  license :cannot_represent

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
    arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
    system "/usr/bin/lipo", app/"Contents/MacOS/Gitang", "-verify_arch", arch
    system "/usr/bin/codesign", "--verify", "--strict", app
  end
end
