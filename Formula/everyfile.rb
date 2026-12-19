# Everyfile: file explorer with instant whole-disk search (Linux only for now).
class Everyfile < Formula
  desc "File explorer with instant whole-disk search"
  homepage "https://github.com/itegmark/everyfile"
  version "0.3.0"
  license "Apache-2.0"

  on_linux do
    on_intel do
      url "https://github.com/itegmark/everyfile/releases/download/v0.3.0/everyfile-0.3.0-x86_64-linux.tar.gz"
      sha256 "84486896e25c835839efa829e4c4df5ea8884c4c1df26b655e3816b85019b69e"
    end
    on_arm do
      url "https://github.com/itegmark/everyfile/releases/download/v0.3.0/everyfile-0.3.0-aarch64-linux.tar.gz"
      sha256 "076a08cf337beb76bf9539b3845622d434aefc4ec00c7a9b46ba194f28269ef9"
    end
  end

  depends_on :linux

  def install
    bin.install "bin/everyfile", "bin/ew"
    (libexec/"everyfile").install "libexec/everyfile/everyfile-watchd"
    share.install "share/applications", "share/icons", "share/metainfo"
    doc.install Dir["share/doc/everyfile/*"]
  end

  def caveats
    <<~EOS
      The app menu entry is in:
        #{opt_share}/applications
      Link it into ~/.local/share/applications to see Everyfile in your app menu.
      Everyfile uses your distribution's desktop libraries, present on any Linux desktop:
      libxkbcommon (with -x11), libwayland-client, libxcb, fontconfig and a Vulkan driver.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/everyfile --version")
    system bin/"ew", "--help"
  end
end
