require "test_helper"

class SteamRequirementsParserTest < ActiveSupport::TestCase
  test "normaliza html de requisitos de Steam" do
    app_details = {
      "12345" => {
        "success" => true,
        "data" => {
          "pc_requirements" => {
            "minimum" => "<strong>Minimum:</strong><br>8 GB RAM<br>GTX 1060",
            "recommended" => "<strong>Recommended:</strong><br>16 GB RAM<br>RTX 3070"
          }
        }
      }
    }

    requirements = Steam::RequirementsParser.call(app_details)

    assert_equal "Minimum: 8 GB RAM GTX 1060", requirements[:minimum]
    assert_equal "Recommended: 16 GB RAM RTX 3070", requirements[:recommended]
  end
end