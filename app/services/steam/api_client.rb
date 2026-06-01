require "net/http"
require "json"

module Steam
  class ApiClient
    Error = Class.new(StandardError)

    def initialize(api_key: ENV["STEAM_WEB_API_KEY"] || ENV["STEAM_API_KEY"])
      @api_key = api_key.to_s.strip.presence || ENV["STEAM_WEB_API_KEY"].to_s.strip.presence || ENV["STEAM_API_KEY"].to_s.strip.presence
    end

    def owned_games(steam_account_id)
      get_json(
        URI("https://api.steampowered.com/IPlayerService/GetOwnedGames/v1/"),
        {
          key: @api_key,
          steamid: steam_account_id,
          include_appinfo: 1,
          include_played_free_games: 1,
          format: "json"
        }
      )
    end

    def app_details(app_id)
      get_json(
        URI("https://store.steampowered.com/api/appdetails"),
        {
          appids: app_id,
          l: "es",
          cc: "cl"
        }
      )
    end

    private

    def get_json(uri, params)
      raise Error, "Falta configurar la clave de Steam API" if @api_key.blank? && params.key?(:key)

      uri.query = URI.encode_www_form(params.compact)
      response = Net::HTTP.get_response(uri)
      raise Error, "Steam respondió con #{response.code}" unless response.is_a?(Net::HTTPSuccess)

      JSON.parse(response.body)
    end
  end
end