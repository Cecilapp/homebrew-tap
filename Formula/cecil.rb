class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.35.1"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.35.1/cecil.phar"
  sha256 "366efb6a35173ed5edbb3086bf49cae75704342f9e7c3ab89e201a96e7f43c32"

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
