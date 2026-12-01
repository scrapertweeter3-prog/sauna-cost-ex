defmodule SaunaCostTest do
  use ExUnit.Case, async: true
  doctest SaunaCost

  alias SaunaCost

  test "session cost adds energy and fixed" do
    c = SaunaCost.session_cost(kw: 6.0, hours: 1.0, rate: 0.17, fixed: 0.10)
    assert_in_delta c, 1.12, 1.0e-9
  end

  test "break even counts whole sessions upward" do
    assert SaunaCost.break_even_sessions(session: 1.12, pass: 35.0) == 32
    assert SaunaCost.break_even_sessions(session: 1.0, pass: 10.0) == 10
  end

  test "rate shift scales only the energy term" do
    base = SaunaCost.session_cost(kw: 6.0, hours: 1.0, rate: 0.17, fixed: 0.10)
    shifted = SaunaCost.rate_shift(base, from: 0.17, to: 0.22, fixed: 0.10)
    assert_in_delta shifted, 6.0 * 1.0 * 0.22 + 0.10, 1.0e-9
  end

  test "guards" do
    assert_raise ArgumentError, fn -> SaunaCost.session_cost(kw: 0, hours: 1, rate: 0.1) end
    assert_raise ArgumentError, fn -> SaunaCost.session_cost(kw: 6, hours: 0, rate: 0.1) end
    assert_raise ArgumentError, fn -> SaunaCost.session_cost(kw: 6, hours: 1, rate: -1) end
    assert_raise ArgumentError, fn -> SaunaCost.break_even_sessions(session: 1, pass: 0) end
    assert_raise ArgumentError, fn -> SaunaCost.rate_shift(1.0, from: 0, to: 1) end
  end
end
