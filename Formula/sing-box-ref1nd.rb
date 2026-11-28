class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.6"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.6-reF1nd/sing-box-1.14.6-reF1nd-darwin-arm64.tar.gz"
      sha256 "4e178e7b97b9120635c44ffc5729ee74e4bf8649bd797f4bd43c7043a5b585ff"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.6-reF1nd/sing-box-1.14.6-reF1nd-darwin-amd64.tar.gz"
      sha256 "b3c1d34ad9dd8b5c55acad16c64025d16d6822acfdc65e3ae29a49795f8b6f16"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.6-reF1nd/sing-box-1.14.6-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "adb2bba70b9aed6050d4bb3c4f3852c65e551c81f225af1a58f88b180b366fda"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.6-reF1nd/sing-box-1.14.6-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "ce4c39d48ae7780dab57891847e2a07f6a19d369fc35867f48d172c7755f08d8"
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
