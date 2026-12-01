import SiteKit

@main struct Site {
   static func main() throws {
      try SiteBuilder.portfolio(configPath: "SiteConfig.yaml")
         .replacing(HomePageRenderer.self, with: LandingPageRenderer())
         .processor(IndexesKeepExistingPages(baseURL: "https://kitwayapp.github.io"))
         .processor(SocialCardTags(baseURL: "https://kitwayapp.github.io", locales: [
            "en": "en_US", "uk": "uk_UA", "de": "de_DE", "fr": "fr_FR",
            "es": "es_ES", "it": "it_IT", "pl": "pl_PL", "pt-BR": "pt_BR",
         ]))
         .run()
   }
}
