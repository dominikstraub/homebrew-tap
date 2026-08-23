class Ipsum < Formula
  desc "Show the IPv4 addresses of the Wi-Fi and ethernet interfaces"
  homepage "https://github.com/dominikstraub/ipsum"
  url "https://github.com/dominikstraub/ipsum/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6e184a7057e9ca559a2f4813af0a90ffa3b1834c73ee04956b3d351c2b5c5384"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on :macos

  def install
    # The tag is the single source of truth; the checked-in strings only have to
    # be plausible. inreplace raises if either pattern stops matching.
    inreplace "ipsum", /^VERSION=.*/, "VERSION=#{version}"
    inreplace "ipsum.1", /^(\.TH IPSUM 1 "[^"]*" ")[^"]*(")/, "\\1ipsum #{version}\\2"

    bin.install "ipsum"
    man1.install "ipsum.1"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ipsum --version")
    assert_match "usage: #{name}", shell_output("#{bin}/ipsum --help")
    shell_output("#{bin}/ipsum --bogus 2>&1", 2)

    # Says only that the JSON path runs to completion under `set -u`: with no
    # interface to report it still prints a document and exits 0.
    assert_match "\"interfaces\"", shell_output("#{bin}/ipsum --json")
  end
end
