class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.14-reF1nd/sing-box-1.15.0-alpha.14-reF1nd-darwin-arm64.tar.gz"
      sha256 "5e16320171aee9baa631c9c91498b2a9880800761e6843c5f94c2a424a042b69"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.14-reF1nd/sing-box-1.15.0-alpha.14-reF1nd-darwin-amd64.tar.gz"
      sha256 "06448e5d97c430dbddba1779ebcfb1ab330b490ee1dc2a18cba7f7a43f257c5e"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.14-reF1nd/sing-box-1.15.0-alpha.14-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "6daaf6c09d143cddbd9c10eebe151b8182fe9ef74d4fab91475069eff064db76"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.14-reF1nd/sing-box-1.15.0-alpha.14-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "91203bbc0dc107cc0f96a87386e679b69fa5efb09559ce7c355a576d024ad51c"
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
