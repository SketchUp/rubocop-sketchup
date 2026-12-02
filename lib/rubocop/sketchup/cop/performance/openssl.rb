# frozen_string_literal: true

module RuboCop
  module Cop
    module SketchupPerformance
      # There are performance issue with the OpenSSL library that Ruby ship. In
      # a clean SU session, default model there is a small delay observed in the
      # Windows version of SU.
      #
      # But with a larger model loaded, or session that have had larger files
      # loaded the lag will be minutes.
      #
      # `SecureRandom` is  also affected by this, as it uses OpenSSL to seed.
      #
      # It also affects `Net::HTTP` if making HTTPS connections.
      #
      # This only affected the Ruby versions shipped with SketchUp 2016 and
      # older, so the cop only applies when targeting those versions.
      class OpenSSL < SketchUp::Cop

        include SketchUp::SketchUpTargetRange

        define_sketchup_target_max_version 'SketchUp 2016 M1'

        MSG = 'Avoid use of OpenSSL within SketchUp due to severe ' \
              'performance issues.'

        # http://www.rubydoc.info/gems/rubocop/RuboCop/NodePattern
        # https://rubocop.readthedocs.io/en/latest/node_pattern/
        def_node_matcher :require, <<-PATTERN
          (send nil? :require
            (str $_)
          )
        PATTERN

        OPEN_SSL_USAGE = %w[openssl securerandom net/https net/http].freeze

        def on_send(node)
          return unless valid_for_target_sketchup_version?

          filename = require(node)
          return if filename.nil?
          return unless OPEN_SSL_USAGE.include?(filename.downcase)

          add_offense(node.loc.expression)
        end
      end
    end
  end
end
