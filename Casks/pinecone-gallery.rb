cask "pinecone-gallery" do
  version "1.0.0"
  sha256 "d308508df933e57fd934ab5e90f3ea75a8ba9d7613d00e407ecedf08967b21bb"

  url "https://github.com/hemkum/pinecone-gallery/releases/download/v#{version}/PineconeGallery-#{version}.zip"
  name "Pinecone Gallery"
  desc "Fast, minimal photo viewer that opens any folder without importing"
  homepage "https://github.com/hemkum/pinecone-gallery"

  depends_on macos: ">= :ventura"

  app "Pinecone Gallery.app"

  zap trash: [
    "~/Library/Preferences/io.github.hemkum.pinecone-gallery.plist",
    "~/Library/Saved Application State/io.github.hemkum.pinecone-gallery.savedState",
  ]
end
