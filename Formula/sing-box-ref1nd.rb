class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.9"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.9-reF1nd/sing-box-1.14.9-reF1nd-darwin-arm64.tar.gz"
      sha256 "fd0dbe6808d889b603091161047a2e9ca52af560b9bdc52c1b21ecda2c54a6d4"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.9-reF1nd/sing-box-1.14.9-reF1nd-darwin-amd64.tar.gz"
      sha256 "31ea31c42cd9aaa52a8b2f45800327c48c8ea846b84eb55d8deb4e04dd22260f"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.9-reF1nd/sing-box-1.14.9-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "b5cbcedabbe0aff62aba0bfda674bd45fcf5cca79ba3869204c8100df5934cd3"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.9-reF1nd/sing-box-1.14.9-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "6507f8807ee355e4ac4ea34935c03e35fd1ba3015622fb841a9d0f0bc66bb27e"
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
