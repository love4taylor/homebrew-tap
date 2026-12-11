class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-darwin-arm64.tar.gz"
      sha256 "94ee04b9b937259f590e5b6448390818a3a254a26efcf71d96a3cdfe8e0650bf"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-darwin-amd64.tar.gz"
      sha256 "4098c5a2679623949256a47e5758de3d1a091fae650da92d1ce93e323c4f3e34"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "9e98d5713d218b5e560898dd4ae4e29e8ce1d1917c6f17abbd4cc8f800cf1284"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.18-reF1nd/sing-box-1.15.0-alpha.18-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "06d0444b590d52d77fe9121a5b53519263159e454800497d16d1f806fd827987"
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
