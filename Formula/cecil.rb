class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.36.2"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.36.2/cecil.phar"
  sha256 "826ef8e1db9de57abb94c9e007cb0f5ca0dc30999d348a9cc1ae6d33450e4e29"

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
