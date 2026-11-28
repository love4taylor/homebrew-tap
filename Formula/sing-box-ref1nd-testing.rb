class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-darwin-arm64.tar.gz"
      sha256 "a3474dffa7eaeef5f12264f49cf1cc9692c0564ec5a6e48ca2dacd6cf996bb8b"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-darwin-amd64.tar.gz"
      sha256 "41784f20edb84881ec35e92eaced39fb2b882d3c874b2f05f6f1480586fbcb7a"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "65c615ed112caa957c57101901e7f0dea52fb85d7c513142ad512024c20689c3"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.15-reF1nd/sing-box-1.15.0-alpha.15-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "967b313a5626b01a1b1869d136c4db17c616d2ead63dbda4a9d766f1d826294d"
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
