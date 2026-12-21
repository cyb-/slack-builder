# frozen_string_literal: true

module SlackBuilder
  module DSL
    def dsl_eval(&blk)
      previous_receiver = @dsl_receiver
      @dsl_receiver = dsl_receiver_of(blk)
      instance_exec(&blk)
    ensure
      @dsl_receiver = previous_receiver
    end

    protected

    attr_reader :dsl_receiver

    private

    def dsl_receiver_of(blk)
      receiver = blk.binding.receiver
      DSL === receiver ? receiver.dsl_receiver : receiver
    end

    def method_missing(name, ...)
      return super unless dsl_receiver_responds_to?(name)

      @dsl_receiver.__send__(name, ...)
    end

    def respond_to_missing?(name, include_private = false)
      dsl_receiver_responds_to?(name) || super
    end

    def dsl_receiver_responds_to?(name)
      !@dsl_receiver.nil? && @dsl_receiver.respond_to?(name, true)
    end
  end
end
