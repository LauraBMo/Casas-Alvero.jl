using CasasAlvero
using Test

@testset "hasse ladder" begin
    # f = (x-1)^2 = x^2 - 2x + 1
    a = [1, -2, 1]
    H = hasse_derivatives(a)
    @test length(H) == 3
    @test H[1] == a                      # H_0
    @test H[2] == [-2, 2, 0]             # H_1 = f' = -2 + 2x   (ascending)
    @test H[3] == [1, 0, 0]              # H_2 = f''/2 = 1
    @test hasse_derivative(a, 1) == [-2, 2, 0]
    @test_throws ArgumentError hasse_derivative(a, 4)

    # H_k (x^n) = C(n,k) x^(n-k)
    n = 7
    b = zeros(Int, n + 1); b[end] = 1          # b = x^n, ascending
    h3 = hasse_derivative(b, 3)                # H_3 = C(7,3) x^4
    @test h3[5] == binomial(n, 3)              # index 5 is the x^4 coefficient
    @test count(!iszero, h3) == 1

    # exact with rationals
    r = [1//1, 0, 1//1]                        # x^2 + 1
    @test hasse_derivative(r, 1) == [0, 2//1, 0]
end

@testset "pure power test" begin
    @test is_pure_power([1])                    # constant
    @test !is_pure_power([0, 0])                # zero polynomial
    @test is_pure_power([-8, 12, -6, 1])        # (x-2)^3
    @test pure_power_centre([-8, 12, -6, 1]) == 2
    @test is_pure_power([1, -4, 6, -4, 1])      # (x-1)^4
    @test !is_pure_power([1, 0, 0, 1])          # x^3 + 1
    @test is_pure_power([4, -4, 1])             # (x-2)^2
    @test pure_power_centre([4, -4, 1]) == 2
    @test !is_pure_power([0, 0, -1, 1])         # x^3 - x^2, the x^m(x^N-1) shape
end

@testset "database" begin
    root = db_root()
    @test isdir(joinpath(root, "db"))
    @test isfile(joinpath(root, "data", "reports.tsv"))
    d = families()
    @test length(d.cards) >= 150
    s = families_summary()
    @test s.cards == length(d.cards)
    @test s.family + s.result + s.method + s.reference + s.question + s.stratum + s.plan == s.cards
    @test all(c -> startswith(c.id, "fam/"), [c for c in d.cards if c.kind == "family"])
end

@testset "optional extension contract" begin
    # The generic functions exist in the core; methods live in ext/ and appear only when
    # Nemo / HomotopyContinuation are loaded. This keeps Pkg.test() dependency-free.
    @test grad isa Function
    @test grad! isa Function
    @test to_hc isa Function
    @test max_coeff isa Function
    @test isempty(methods(grad))            # no Nemo in the test environment
end
