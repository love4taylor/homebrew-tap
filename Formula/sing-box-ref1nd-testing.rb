class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-darwin-arm64.tar.gz"
      sha256 "718e5a6447b2a1765ee7dc39275a4bf2bd03e90f307489350a9aedd45faa8e74"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-darwin-amd64.tar.gz"
      sha256 "c4d885e028c50bc65eb3b11602170b92421856dcfd72fa838592b392add66a8a"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "9ba0949be8da7f92d0b7c16b621f8553f96b0b34b4006335e942d9f8c41efffe"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd/sing-box-1.15.0-alpha.16-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "8de9a75ca9f45bf0bf66e616c7528e0e453c9c5a7747ad047166c42dc9882374"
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
