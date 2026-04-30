# frozen_string_literal: true

require 'minitest/autorun'
require 'sinatra'

class SinatraLoadTest < Minitest::Test
  def test_sinatra_loaded
    assert defined?(Sinatra), 'hello world'
  end
end
