class Winks < Formula
  desc "Command-line client for the Winks link shortener"
  homepage "https://github.com/WillCraig/winks-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WillCraig/winks-cli/releases/download/v0.1.0/winks-aarch64-apple-darwin.tar.gz"
      sha256 "d032e5c9bf7685253e9901122a9184173deaea66154ddc6e6ab0bd81ed5a4a75"
    end
    on_intel do
      url "https://github.com/WillCraig/winks-cli/releases/download/v0.1.0/winks-x86_64-apple-darwin.tar.gz"
      sha256 "c16e0ea8bac8cf019a246b48dbb404aa85ecda8e55ca1a308077e4d7f3d6bb72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WillCraig/winks-cli/releases/download/v0.1.0/winks-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adca92ae2cb1b275a1fd62a08fa3914fb4ae462ecc7308bfc66339ed81064105"
    end
    on_intel do
      url "https://github.com/WillCraig/winks-cli/releases/download/v0.1.0/winks-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64047fdcddac1a2f3e218e2f36b3f3dbc188539a17971e52f0e72fe454c2d122"
    end
  end

  def install
    bin.install "winks"
    generate_completions_from_executable(bin/"winks", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/winks --version")
  end
end
