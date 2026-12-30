class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.7-reF1nd/sing-box-1.15.0-beta.7-reF1nd-darwin-arm64.tar.gz"
      sha256 "913f6e4257dda99b87d8a38eeb629d7d9612f889d462be7955c52e7f2a784eea"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.7-reF1nd/sing-box-1.15.0-beta.7-reF1nd-darwin-amd64.tar.gz"
      sha256 "de6d040ac8a35219699a8a990f31651e41149f92ffcdf61811889d637643ee02"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.7-reF1nd/sing-box-1.15.0-beta.7-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "b48d16477ca62f91971b1c084ef4bbbfdb22dd26784b69c8bdb23c2936bf5f53"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.7-reF1nd/sing-box-1.15.0-beta.7-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "7e2371f5508bbdfc39d7edfda0d246e5aa773d68686834766bd0dcca524498d3"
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
