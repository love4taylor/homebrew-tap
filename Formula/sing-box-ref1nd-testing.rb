class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.1-reF1nd/sing-box-1.15.0-beta.1-reF1nd-darwin-arm64.tar.gz"
      sha256 "e019ab780f1cef64dd3b079e85c25eaedaa7c95c3563cb60ad079ba49c43b393"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.1-reF1nd/sing-box-1.15.0-beta.1-reF1nd-darwin-amd64.tar.gz"
      sha256 "2f3982fd97cd4ba3f4151e314031f2cab53bf167dea3874a75d294d0fc2aee3b"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.1-reF1nd/sing-box-1.15.0-beta.1-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "126b8b73d05f32f47991f6d7cf154b73ba3d75196de2aa8652200f1bba7e0472"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.1-reF1nd/sing-box-1.15.0-beta.1-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "42a84e64bb05b91fa6f0e8176e8e29e5f82419e66cd1061d46f82271f06d4a0a"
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
