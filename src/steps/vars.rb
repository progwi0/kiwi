Vars = {}

Regs = {
    "ax" => nil, "bx" => nil, "cx" => nil, "dx" => nil,
    "ex" => nil, "fx" => nil, "gx" => nil, "hx" => nil,
    "ix" => 0, "jx" => 0, "kx" => 0, "lx" => 0,
    "mx" => 0, "nx" => 0, "ox" => 0, "px" => 0,
    "qx" => false, "rx" => false, "sx" => false, "tx" => false,
    "ux" => false, "vx" => false, "wx" => false, "xx" => false,
    "yx" => false, "zx" => false
}

module KiwiVars
    module_function

    def setVar(var, value)
        name = var
        val = value[0..].join(' ')

        Vars[name] = val
    end

    def setReg(reg, valtype, value)
        name = reg
        
        if valtype == "int"
            val = value[0].to_i
        elsif valtype == "float"
            val = value[0].to_f
        else
            val = value[0..].join(' ')
        end

        Regs[name] = val
    end

    def getVar(var)
        puts Vars[var]
    end
end