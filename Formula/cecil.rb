class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.36.1"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.36.1/cecil.phar"
  sha256 "009860518ccd1cf7f9c50282736e26afd946f2451d586a953ced911fb7cd34c6"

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
