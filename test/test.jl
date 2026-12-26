using Test

include("../src/search.jl")

@testset begin
    @test_throws ArgumentError search(0)
    @test_throws ArgumentError search(1)
    @test length(search(2)) == 2
    @test length(search(3)) == 6
end