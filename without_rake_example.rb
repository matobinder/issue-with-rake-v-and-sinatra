#!/usr/bin/env ruby

# This will reproduce it without rake
ARGV.replace(['-v'])

begin
  require 'sinatra'
  puts 'loaded sinatra successfully'
rescue Exception => e
  puts "Caught #{e.class}: #{e.message.inspect}"
  puts e.backtrace.join("\n")
end
