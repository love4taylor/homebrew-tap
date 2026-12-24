class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd/sing-box-1.15.0-beta.6-reF1nd-darwin-arm64.tar.gz"
      sha256 "5db00d8db4b07e36915781183ff2300c118b4c27360941cc11b29f4109391af6"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd/sing-box-1.15.0-beta.6-reF1nd-darwin-amd64.tar.gz"
      sha256 "81e78366100084fc0b8d0e2da64b19c57c0088653537d93bab2604c9608f90f6"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd/sing-box-1.15.0-beta.6-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "dba197857f3595f60e6008d9cdb6e95a16072ac22d8978879a21180775fd4833"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd/sing-box-1.15.0-beta.6-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "2bdafbef5b268791cfb41fa20c24eeed1016977b632dd841cb71b4d44f74d318"
    end
  end

  conflicts_with "sing-box-ref1nd", because: "both install sing-box-ref1nd binary"

  def install
    # The tarball extracts directly into buildpath.
    # The binary is named `sing-box` — rename to avoid conflict with original sing-box.
    bin.install "sing-box" => "sing-box-ref1nd"
  end

  post_install_steps do
    mkdir_p "sing-box-ref1nd", base: :etc
  end

  def caveats
    <<~EOS
      No default configuration is provided. Place your JSON config files under:
        #{etc}/sing-box-ref1nd/
    EOS
  end

  service do
    run [opt_bin/"sing-box-ref1nd", "run",
         "--config-directory", etc/"sing-box-ref1nd",
         "--directory", var/"lib/sing-box-ref1nd"]
    run_type :immediate
    keep_alive true
    require_root true
    process_type :background
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sing-box-ref1nd version")
  end
end
