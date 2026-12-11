require 'shellwords'
require_relative './vars'

module KiwiRun
    module_function

    def job(arg)
        splitted = Shellwords.split(arg)

        case splitted[0]
        when "msg"
            puts "#{splitted[1..].join(' ')}"
        when "prf"
            print "#{splitted[1..].join(' ')}"
        when "set"
            KiwiVars.setVar(splitted[1], splitted[2..])
        when "out"
            KiwiVars.getVar(splitted[1])
        end
    end
end

KiwiRun.job('msg "amogus sigma"')
KiwiRun.job('set sigmus amogus')
KiwiRun.job('out sigmus')