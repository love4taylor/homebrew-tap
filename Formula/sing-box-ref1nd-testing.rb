class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd.1/sing-box-1.15.0-alpha.16-reF1nd.1-darwin-arm64.tar.gz"
      sha256 "855ae90ea38e9b08631c916e84fc00a42164778fd26d1d9a1edf7a6c95714f42"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd.1/sing-box-1.15.0-alpha.16-reF1nd.1-darwin-amd64.tar.gz"
      sha256 "d5aec0c2bd0938c9456587b30aafda9be3f4c7af33b55aa22f938d1038641757"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd.1/sing-box-1.15.0-alpha.16-reF1nd.1-linux-arm64-musl.tar.gz"
      sha256 "0604af9b4db3572ce43e8cfbf5c9b9f2257ca13328c58c69af4f1e6cb92f2dc5"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.16-reF1nd.1/sing-box-1.15.0-alpha.16-reF1nd.1-linux-amd64-musl.tar.gz"
      sha256 "3ece9b19df17076a58c820067b2f60c7995e82a94be46720222aa63d09e4758c"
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
