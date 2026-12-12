class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.38.0"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.38.0/cecil.phar"
  sha256 "6d05e10768acbdc50e01a75147b24d18e3dc2e8b5df174501f0836bf3ee2863b"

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
