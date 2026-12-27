class SingBoxRef1ndTesting < Formula
  desc "Universal proxy platform (reF1nd fork, testing releases)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd.1/sing-box-1.15.0-beta.6-reF1nd.1-darwin-arm64.tar.gz"
      sha256 "2dabafa2bc30b5e59a62c3ba5776c890841e691c54e59bda86d9d720a2f5c799"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd.1/sing-box-1.15.0-beta.6-reF1nd.1-darwin-amd64.tar.gz"
      sha256 "2f4c439e2145c4198de06fd4b232df6fe842e1c9b0864d61df27308efbed37b3"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd.1/sing-box-1.15.0-beta.6-reF1nd.1-linux-arm64-musl.tar.gz"
      sha256 "4ccb9fa18af76e50cfd1e6f576fd04e37c1c4ff3d7f8149c9e40963ab1932990"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.15.0-beta.6-reF1nd.1/sing-box-1.15.0-beta.6-reF1nd.1-linux-amd64-musl.tar.gz"
      sha256 "419fd8039031ca21a3918f3d961051e46a2f157c0eacc33ce7637022493619bd"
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
