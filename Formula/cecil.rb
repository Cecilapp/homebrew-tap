class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.38.1"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.38.1/cecil.phar"
  sha256 "b9e8c1e6e9abae715f241a9fa170840cddfaa332c3cb6bfa457a0779e5a2b19b"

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
