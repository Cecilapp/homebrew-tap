class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.32.0"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.32.0/cecil.phar"
  sha256 "72783a57cf489655e908823810272f8733a776f0eb63d5e4f7bf3786fb64e533"

  #depends_on "php"
  uses_from_macos "php", since: :monterey

  def install
    bin.install "cecil.phar" => "cecil"
    ohai "Run `cecil` to get started"
  end

  test do
    shell_output("#{bin}/cecil --version").include?(version)
  end
end
