#!/usr/bin/env ruby
require 'shellwords'

loop do
    print "kiwi >>> "
    cmd, *args = Shellwords.split(gets.chomp)

    break if cmd == "break"

    case cmd
    when "msg"
        puts args[1]
    end
end