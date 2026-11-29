class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.31.2"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.31.2/cecil.phar"
  sha256 "0dfbfd8df7a1f9439f1ef0a86fd2e0c56516e04f566ff13f51ed89c2b8a384ba"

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
