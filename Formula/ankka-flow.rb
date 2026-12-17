# The flow CLI, for `brew install ankka-cloud/tap/ankka-flow`.
#
# Canonical here, with the version and checksums as placeholders. The release workflow's `homebrew`
# job writes the tag's version into each url (0.0.0 nowhere else: Homebrew reads the version from
# the url, and `brew audit --strict` refuses a `version` line that repeats it) and the checksum
# published beside each native build on the tag's GitHub release — the zero line for each platform
# is found by the comment on it — and commits the result as Formula/ankka-flow.rb in
# ankka-cloud/homebrew-tap, beside ankka's own formula. Changes go here; the tap is written
# only by that job.
class AnkkaFlow < Formula
  desc "Command-line client for ankka-flow, streaming pipelines beside ankka"
  homepage "https://flow.ankka.cloud/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ankka-cloud/ankka-flow/releases/download/v0.7.0/ankka-flow-cli-0.7.0-macos-arm64.tar.gz"
      sha256 "1ddf9fca76b640ea46434bb1a102fa821a4fc0182062210f79d0beb428dca1b6" # macos-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka-flow/releases/download/v0.7.0/ankka-flow-cli-0.7.0-macos-x64.tar.gz"
      sha256 "283a73b0a7f408fd785c924b8b1932a89bf585f760116cfeac7c7808b49f4308" # macos-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ankka-cloud/ankka-flow/releases/download/v0.7.0/ankka-flow-cli-0.7.0-linux-arm64.tar.gz"
      sha256 "5605ceb5657303b4b69422685033921e1a255942a0b01d04ff1494e114834c01" # linux-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka-flow/releases/download/v0.7.0/ankka-flow-cli-0.7.0-linux-x64.tar.gz"
      sha256 "383e70449eca4016657b35c491074d2ed5921c64f08974982694251122dc7708" # linux-x64
    end
  end

  def install
    bin.install "flow"
  end

  test do
    assert_match "flow #{version}, protocol", shell_output("#{bin}/flow version")
  end
end
