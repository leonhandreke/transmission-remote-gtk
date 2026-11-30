class TransmissionRemoteGtk < Formula
  desc "GTK remote control for the Transmission BitTorrent client"
  homepage "https://github.com/leonhandreke/transmission-remote-gtk"
  url "https://github.com/leonhandreke/transmission-remote-gtk/archive/refs/tags/2.1.1.tar.gz"
  sha256 "0ca02fb1365850e8854fa6f3f329718b2282d73fe23f265c8e2e4f4e855d88bd"
  license "GPL-2.0-or-later"
  head "https://github.com/leonhandreke/transmission-remote-gtk.git", branch: "main"

  depends_on "blueprint-compiler" => :build # the user interface's files
  depends_on "gettext" => :build
  depends_on "librsvg" => :build # rsvg-convert renders the app icon
  depends_on "meson" => :build
  depends_on "ninja" => :build
  depends_on "pkgconf" => :build
  depends_on "rust" => :build

  depends_on "adwaita-icon-theme"
  depends_on "glib"
  depends_on "glib-networking"
  depends_on "gtk4"
  depends_on "libsoup"
  depends_on :macos

  def app_name
    "Transmission Remote.app"
  end

  def install
    # Builds the executable and an application bundle that uses the
    # libraries and data installed by Homebrew. Compiled locally, so it is
    # never quarantined and needs no Developer ID signature.
    system "meson", "setup", "build", "-Dmacos_bundle=enabled", *std_meson_args
    system "meson", "compile", "-C", "build", "--verbose"
    system "meson", "install", "-C", "build"
    prefix.install "build/#{app_name}"
  end

  def caveats
    <<~EOS
      To start it from the Finder and open .torrent files with it, link the
      application into /Applications (the link survives upgrades):
        ln -sf "#{opt_prefix}/#{app_name}" /Applications/

      Versions before 2.1.0 were called "Transmission Remote GTK.app"; remove
      an old link with:
        rm -f "/Applications/Transmission Remote GTK.app"
    EOS
  end

  test do
    assert_path_exists prefix/app_name/"Contents/MacOS/transmission-remote-gtk"
    system "codesign", "--verify", prefix/app_name/"Contents/MacOS/transmission-remote-gtk"
  end
end
