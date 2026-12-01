import Foundation
import SiteKit

/// Completes the link-preview tags that LinkedIn, Facebook, Slack, Telegram, iMessage and X read.
///
/// SiteKit 1.0.2 writes `og:locale` as the bare language code (`en`, `uk`), which Open Graph does not accept, and
/// writes no `og:locale:alternate` and no image size. Without the size LinkedIn can show a small thumbnail instead
/// of the large card. Pages that use the theme's `defaultImage` get the English card in every language.
///
/// On every HTML page this processor:
/// - writes `og:locale` as `language_TERRITORY` and adds `og:locale:alternate` for the other languages;
/// - swaps the English card for the card in the page language, when the build wrote one;
/// - adds `og:image:width`, `og:image:height` and `og:image:type` after `og:image`, when the image is a card.
struct SocialCardTags: OutputProcessor {
   let baseURL: String
   /// Site language → Open Graph locale. Add a line here when the site gets a language.
   let locales: [String: String]
   /// Site path of a card, with `{lang}` for the language. scripts/render-og-images.sh writes them.
   let cardPath = "/assets/images/og/kitway-{lang}.png"
   let defaultLanguage = "en"

   func process(outputDirectory: URL, projectDirectory: URL, themeConfig: ThemeConfig?) throws {
      let files = FileManager.default.enumerator(at: outputDirectory, includingPropertiesForKeys: nil)?
         .compactMap { $0 as? URL }
         .filter { $0.pathExtension == "html" } ?? []
      for file in files {
         let original = try String(contentsOf: file, encoding: .utf8)
         let updated = self.rewrite(original, outputDirectory: outputDirectory)
         if updated != original {
            try updated.write(to: file, atomically: true, encoding: .utf8)
         }
      }
   }

   func rewrite(_ html: String, outputDirectory: URL) -> String {
      guard let match = html.firstMatch(of: #/<meta property="og:locale" content="([^"]*)"/>/#) else { return html }
      // SiteKit writes a bare code (`de`) for most languages but `pt_BR` for a regional one (`pt-BR`).
      let written = String(match.output.1)
      let language = self.locales.keys.first { $0.replacingOccurrences(of: "-", with: "_") == written }
         ?? written.split(separator: "_").first.map(String.init) ?? ""
      guard let locale = self.locales[language] else { return html }

      let alternates = self.locales.filter { $0.key != language }.values.sorted()
         .map { "<meta property=\"og:locale:alternate\" content=\"\($0)\"/>" }
      var result = html.replacingCharacters(
         in: match.range,
         with: "<meta property=\"og:locale\" content=\"\(locale)\"/>" + alternates.joined()
      )

      let defaultCard = self.baseURL + self.card(for: self.defaultLanguage)
      let localCard = self.baseURL + self.card(for: language)
      if language != self.defaultLanguage, self.exists(self.card(for: language), in: outputDirectory) {
         result = result
            .replacing("<meta property=\"og:image\" content=\"\(defaultCard)\"/>",
                       with: "<meta property=\"og:image\" content=\"\(localCard)\"/>")
            .replacing("<meta name=\"twitter:image\" content=\"\(defaultCard)\"/>",
                       with: "<meta name=\"twitter:image\" content=\"\(localCard)\"/>")
      }

      if let image = result.firstMatch(of: #/<meta property="og:image" content="([^"]*)"/>/#),
         self.isCard(String(image.output.1)), !result.contains("og:image:width") {
         let size = "<meta property=\"og:image:width\" content=\"1200\"/>"
            + "<meta property=\"og:image:height\" content=\"630\"/>"
            + "<meta property=\"og:image:type\" content=\"image/png\"/>"
         result.insert(contentsOf: size, at: image.range.upperBound)
      }
      return result
   }

   private func card(for language: String) -> String {
      self.cardPath.replacing("{lang}", with: language)
   }

   private func isCard(_ url: String) -> Bool {
      self.locales.keys.contains { url == self.baseURL + self.card(for: $0) }
   }

   private func exists(_ path: String, in outputDirectory: URL) -> Bool {
      FileManager.default.fileExists(atPath: outputDirectory.appendingPathComponent(String(path.dropFirst())).path)
   }
}
