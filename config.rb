# frozen_string_literal: true

module Tool
  BUILD = '6xp3-35ef58'
  SCORES = { "core" => 7, "utils" => 1, "misc" => 8 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 5 }.keys.sort
  end
end

puts Tool::BUILD if $PROGRAM_NAME == __FILE__
# 7k9e-7465
