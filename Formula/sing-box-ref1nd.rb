class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.12"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.12-reF1nd/sing-box-1.14.12-reF1nd-darwin-arm64.tar.gz"
      sha256 "5e38f8a536e7404721f8a01a2e68f55055e7a5adf789e2047674bd8d002b5f4a"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.12-reF1nd/sing-box-1.14.12-reF1nd-darwin-amd64.tar.gz"
      sha256 "6c82fe85812ebad21e0e4af798d111026a8cf7a6335735c784d7880d9362009b"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.12-reF1nd/sing-box-1.14.12-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "91236a8214c3c265e76d47ed1345c770e4ca786f0c9e6efd1e731d06a3579e84"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.12-reF1nd/sing-box-1.14.12-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "3d9efd4167ab1b25b67dd5808f155085b771cad7e6a02b251aaedc4496f8a704"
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
