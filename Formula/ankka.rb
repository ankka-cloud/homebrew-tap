# The ankka CLI, for `brew install ankka-cloud/tap/ankka`.
#
# Generated. In the ankka repository the version and the checksums are placeholders; the release
# workflow's `homebrew` job reads the checksum published beside each native build on the tag's GitHub
# release, writes the tag's version and those checksums in here — each checksum by the platform named
# in the comment on its line — and pushes homebrew/ to ankka-cloud/homebrew-tap. Changes go to
# the ankka repository, not to the tap.
class Ankka < Formula
  desc "Command-line client for ankka, a serverless platform for agentic AI"
  homepage "https://docs.ankka.cloud/"
  version "0.23.0"
  license "Apache-2.0"

  # One native executable per platform, needing no JVM.
  on_macos do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-arm64.tar.gz"
      sha256 "66efbe7c2ac7165b587ffa7b4049180c2daebbf5f714fda8b66930ba43168080" # macos-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-macos-x64.tar.gz"
      sha256 "839f5fc25a81480b85f3fb4c51fe93d300bbc19eaac9ffb55a229ef12a1f0d1d" # macos-x64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-arm64.tar.gz"
      sha256 "728aa37ec242a5ae50f918b8c9e3f9f31fbe0315006191af1b94eb874e5374c2" # linux-arm64
    end
    on_intel do
      url "https://github.com/ankka-cloud/ankka/releases/download/v#{version}/ankka-cli-#{version}-linux-x64.tar.gz"
      sha256 "7d199de16ca53cc44a4af45e80f2d99ae2b55c6310824508fdbff577ecfb4697" # linux-x64
    end
  end

  def install
    bin.install "ankka"
  end

  def caveats
    <<~EOS
      `ankka init` creates a Scala service from the template by running `sbt new`, so it needs sbt:
        brew install sbt
      Every other command works without it.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ankka version").strip
  end
end
