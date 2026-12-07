class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-darwin-arm64.tar.gz"
      sha256 "8da53c0bb31a028bda4804f0fccb9c4c0e8dd0ef7148e43b8dc77fc42f51f5cc"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-darwin-amd64.tar.gz"
      sha256 "dc8c28d1808532560d1e29adf33676ed798c927c30753f6282f797cf33020cb0"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "2b387214af5e575a2bd18e6887c2768a9547ae7151ed766f56d718e0aa65f5c6"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-alpha.17-reF1nd/sing-box-1.15.0-alpha.17-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "7dc326ddb4a824b17364b7e9dbe747e6743737195946459da0274cc37c156011"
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
