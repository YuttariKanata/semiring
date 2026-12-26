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