# frozen_string_literal: true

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
        end
      end
    end
  end
end
