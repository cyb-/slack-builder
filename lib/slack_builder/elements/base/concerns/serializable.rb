# frozen_string_literal: true

require 'json'

module SlackBuilder
  module Elements
    module Base
      module Concerns
        module Serializable
          def to_hash
            to_h
          end

          def as_json(*)
            to_h
          end

          def to_json(*args)
            to_h.to_json(*args)
          end
        end
      end
    end
  end
end
