# frozen_string_literal: true

module Dhis2
  module Api
    module Shared
      module CategoryOptionCombo
        def self.included(base)
          base.extend(ClassMethods)
        end

        def default
          self.class.default(client)
        end

        module ClassMethods
          def default(client)
            find_by(client, { name: "default" }) # braces: a hash, not keywords (ruby 3)
          end
        end
      end
    end
  end
end
