"""
公理1
a+0 = 0+a = a
公理2
a+b = b+a
公理3
(a+b)+c = a+(b+c)

公理4
1*a = a*1 = a
公理5
0*a = a*0 = 0
公理6
(a*b)*c = a*(b*c)

公理7
a*(b+c) = (a*b) + (a*c)
公理8
(a+b)*c = (a*c) + (b*c)

表の順は、A[a+1,b+1] = a+b, P[a+1,b+1] = a*b として持つ。
"""

function adapt_axiom1(A::Matrix{Int},n::Int)
    for i in 0:n-1
        # i+0 = i
        A[i+1,0+1] = i
        # 0+i = i
        A[0+1,i+1] = i
    end
end

function adapt_axiom4(P::Matrix{Int},n::Int)
    for i in 0:n-1
        # i*1 = i
        P[i+1,1+1] = i
        # 1*i = i
        P[1+1,i+1] = i
    end
end

function adapt_axiom5(P::Matrix{Int},n::Int)
    for i in 0:n-1
        # i*0 = 0
        P[i+1,0+1] = 0
        # 0*i = 0
        P[0+1,i+1] = 0
    end
end

struct CellLocation
    AorP::Bool  # trueなら、cell_locはAの位置を指している。falseならPの位置を指している。
    cell_loc::Tuple{Int,Int}
end

struct APDFSData
    var_len::Int
    var_loc::Vector{CellLocation}
    n::Int
    A::Matrix{Int}
    P::Matrix{Int}
    #valid_loc::Set{CellLocation}
    res::Tuple{Matrix{Int}, Matrix{Int}}
end

function assign!(dd::APDFSData,cell_loc::CellLocation,v::Int)
    if cell_loc.AorP
        # trueなのでAの位置
        dd.A[cell_loc.cell_loc...] = v
        dd.A[reverse(cell_loc.cell_loc)...] = v
    else
        dd.P[cell_loc.cell_loc...] = v
    end
end

function valid_partial(dd::APDFSData)::Bool
    # 公理1,2,4,5はOKなので残るは3,6,7,8
    for a in 0:dd.n-1, b in 0:dd.n-1, c in 0:dd.n-1
        # 公理3
        apb    =  dd.A[a+1,b+1]
        apb    == -1 && continue
        apb_pc =  dd.A[apb+1,c+1]
        apb_pc == -1 && continue
        bpc    =  dd.A[b+1,c+1]
        bpc    == -1 && continue
        ap_bpc =  dd.A[a+1,bpc+1]
        ap_bpc == -1 && continue
        apb_pc != ap_bpc && return false
    end

    for a in 0:dd.n-1, b in 0:dd.n-1, c in 0:dd.n-1
        # 公理6
        atb    =  dd.P[a+1,b+1]
        atb    == -1 && continue
        atb_tc =  dd.P[atb+1,c+1]
        atb_tc == -1 && continue
        btc    =  dd.P[b+1,c+1]
        btc    == -1 && continue
        at_btc =  dd.P[a+1,btc+1]
        at_btc == -1 && continue
        atb_tc != at_btc && return false
    end
    
    for a in 0:dd.n-1, b in 0:dd.n-1, c in 0:dd.n-1
        # 公理7
        bpc     =  dd.A[b+1,c+1]
        bpc     == -1 && continue
        at_bpc  =  dd.P[a+1,bpc+1]
        at_bpc  == -1 && continue
        atb     =  dd.P[a+1,b+1]
        atb     == -1 && continue
        atc     =  dd.P[a+1,c+1]
        atc     == -1 && continue
        atbpatc =  dd.A[atb+1,atc+1]
        atbpatc == -1 && continue
        at_bpc  != atbpatc && return false
    end
    
    for a in 0:dd.n-1, b in 0:dd.n-1, c in 0:dd.n-1
        # 公理8
        apb     =  dd.A[a+1,b+1]
        apb     == -1 && continue
        apb_tc  =  dd.P[apb+1,c+1]
        apb_tc  == -1 && continue
        atc     =  dd.P[a+1,c+1]
        atc     == -1 && continue
        btc     =  dd.P[b+1,c+1]
        btc     == -1 && continue
        atcpbtc =  dd.A[atc+1,btc+1]
        atcpbtc == -1 && continue
        apb_tc  != atcpbtc && return false
    end

    return true
end

function dfs!(depth::Int, dd::APDFSData)
    if depth > dd.var_len
        # 全セルが確定
        if valid_partial(dd)
            push!(dd.res, (deepcopy(dd.A),deepcopy(dd.P)))
        end
        return
    end

    cell_loc = dd.var_loc[depth]
    #pop!(dd.valid_loc, cell_loc, nothing)

    for v in 0:dd.n-1
        
        assign!(dd,cell_loc,v)

        if valid_partial(dd)
            depth += 1
            dfs!(depth, dd)
            depth -= 1
        end
    end

    assign!(dd,cell_loc,-1)
    #push!(dd.valid_loc, cell_loc)
end

function search(n::Int)
    # nは有限半環の元の数。元は 0~n-1として扱う
    
    # 未確定部分には-1を入れる
    Atable = fill(-1, (n,n)) #加算表
    Ptable = fill(-1, (n,n)) #乗算表

    adapt_axiom1(Atable,n)
    adapt_axiom4(Ptable,n)
    adapt_axiom5(Ptable,n)

    return Atable, Ptable
end