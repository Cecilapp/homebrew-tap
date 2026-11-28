class Cecil < Formula
  desc "A simple and powerful content-driven static site generator."
  homepage "https://cecil.app"
  license "MIT"

  version "9.31.1"
  url "https://github.com/Cecilapp/Cecil/releases/download/9.31.1/cecil.phar"
  sha256 "8253e7eb5f32e96252f8b914320094dbe91537a397ac463b6019c4db36cbf9b6"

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
