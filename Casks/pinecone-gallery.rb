cask "pinecone-gallery" do
  version "1.0.1"
  sha256 "ec1ff2d5dc1e61648ef557906c54a7302adf808b1b4c0c7ac2b4e7063d913c07"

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
