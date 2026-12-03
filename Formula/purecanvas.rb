class Purecanvas < Formula
  desc "Capture, frame, localize and verify App Store / Play Store screenshots"
  homepage "https://github.com/sunshineabcd/purecanvas-cli"
  url "https://github.com/sunshineabcd/purecanvas-cli/raw/v1.3.0/purecanvas-cli-1.3.0.zip"
  sha256 "41a968eb0acb6c4a30bddc8c078fe4298d21887055c4ef52141039ddf43f51f5"
  license :cannot_represent

  # 发布包为 Apple Silicon 二进制，且流程采集依赖完整 Xcode（不作依赖声明）
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"purecanvas"
  end

  def caveats
    <<~EOS
      流程驱动采集与全工程代码快拍需要完整 Xcode（xcodebuild / xcrun）。首次使用建议运行：
        purecanvas capture doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purecanvas --version")
  end
end
