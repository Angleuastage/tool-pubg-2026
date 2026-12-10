# frozen_string_literal: true

module Tool
  BUILD = '6xp3-35ef58'
  SCORES = { "core" => 7, "utils" => 5, "misc" => 3 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 4 }.keys.sort
  end
end

puts Tool::BUILD if $PROGRAM_NAME == __FILE__
# 4yzq-e7ee
