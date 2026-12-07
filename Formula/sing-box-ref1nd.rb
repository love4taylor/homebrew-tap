class SingBoxRef1nd < Formula
  desc "Universal proxy platform (reF1nd fork)"
  homepage "https://github.com/reF1nd/sing-box/tree/reF1nd-testing"
  version "1.14.8"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.8-reF1nd/sing-box-1.14.8-reF1nd-darwin-arm64.tar.gz"
      sha256 "6eed40e25640de47b91ff4444c9cc669654c90f29d5f28829d673b8a104d3be0"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.8-reF1nd/sing-box-1.14.8-reF1nd-darwin-amd64.tar.gz"
      sha256 "c7da9fda588f6c1c94c55a2e20e11546df354336e967f3cb8a616538a5136525"
    end
  end
  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.8-reF1nd/sing-box-1.14.8-reF1nd-linux-arm64-musl.tar.gz"
      sha256 "adddcb74387116f15b8921dbb3d19c760f6c71bbf3f107a79d781b7b40f2183f"
    else
      url "https://github.com/reF1nd/sing-box-releases/releases/download/v1.14.8-reF1nd/sing-box-1.14.8-reF1nd-linux-amd64-musl.tar.gz"
      sha256 "d720cb05d90d55c86cbe09de05dd9799c551b1759cd7c30090588d896b3bab82"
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
