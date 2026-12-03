class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.7"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.7-reF1nd/sing-box-1.14.7-reF1nd-darwin-arm64.tar.gz"
      sha256 "254fba4bb0a1265268ae3be8f0b0d914532be0f8a34932c1e715d98b17fb9c4b"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.7-reF1nd/sing-box-1.14.7-reF1nd-darwin-amd64.tar.gz"
      sha256 "b34a12233338b0eba2220dfb03704f62fe2e27105e93d9a3fe810b0beca9d084"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.7-reF1nd/sing-box-1.14.7-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "2d3f4ad756e9f54e8b0868bd4360494875bb3599728f59230571fdf88236e3a5"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.7-reF1nd/sing-box-1.14.7-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "4f01fd3db92ec8df644bf87ba0582c55342b881709567c3f0c8ee246763b4ecf"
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
