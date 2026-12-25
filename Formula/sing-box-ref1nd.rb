class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.11"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.11-reF1nd/sing-box-1.14.11-reF1nd-darwin-arm64.tar.gz"
      sha256 "6bc990a7146ac9570d0f271650b101ce802a9e023547fb5da45730e07aa97c0e"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.11-reF1nd/sing-box-1.14.11-reF1nd-darwin-amd64.tar.gz"
      sha256 "40d546acf6756f906b2c6cc96def265aec6299baae5199ed14e88768c8ddf5bc"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.11-reF1nd/sing-box-1.14.11-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "608f68880c4fc1d9b7b8a3616ddc851aba3b26c6f707f5a6831ae208768a4ba7"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.11-reF1nd/sing-box-1.14.11-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "89db1947f2471b506af5cb240e11b02616c88369d0b6e23b7036a8302ba216fa"
    end
  end

  conflicts_with "sing-box-ref1nd-testing", because: "both install sing-box-ref1nd binary"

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
