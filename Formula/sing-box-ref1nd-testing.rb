class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.2-reF1nd/sing-box-1.15.0-beta.2-reF1nd-darwin-arm64.tar.gz"
      sha256 "25782defe1f78792305ba911d7056c1738d96727f073ccbcce00f945a7ab94e9"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.2-reF1nd/sing-box-1.15.0-beta.2-reF1nd-darwin-amd64.tar.gz"
      sha256 "92bc7c412790daa7ab3ccba2d850edef1dfa178f20640658938757889295618d"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.2-reF1nd/sing-box-1.15.0-beta.2-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "9ea0af74a48ca57d9180d124fe3ac41d843bca4b5626813dc083a8d76638e733"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.2-reF1nd/sing-box-1.15.0-beta.2-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "72ae0d896885d603ed2b4e13b3fd7e09e2b27ee2e350128673419f473f15273f"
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
