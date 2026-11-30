class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.33.0"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.33.0/cecil.phar"
  sha256 "eb24691a4cc0981aa91a7e17bd5f06d80793ed33a12017d151fa7876c6681ddf"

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
