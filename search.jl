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
    depth::Int
    var_len::Int
    var_loc::Vector{CellLocation}
    n::Int
    A::Matrix{Int}
    P::Matrix{Int}
    valid_loc::Set{CellLocation}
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

function valid_partial(dd::APDFSData,cell_loc::CellLocation)::Bool
    # 公理1,2,4,5はOKなので残るは3,6,7,8
    # どうしよう
end

function dfs!(dd::APDFSData)
    if dd.depth > dd.var_len
        # 全セルが確定
        if valid_all(dd)
            push!(dd.res, (deepcopy(dd.A),deepcopy(dd.P)))
        end
        return
    end

    cell_loc = dd.var_loc[dd.depth]
    pop!(dd.valid_loc, cell_loc, nothing)

    for v in 0:dd.n-1
        
        assign!(dd,cell_loc,v)

        if valid_partial(dd,cell_loc)
            dd.depth += 1
            dfs!(dd)
            dd.depth -= 1
        end
    end

    assign!(dd,cell_loc,-1)
    push!(dd.valid_loc, cell_loc)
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