defmodule SaunaCost do
  @moduledoc """
  Sauna running-cost math for the home-sauna-vs-gym-lounge decision.

  Model: a home session costs heater draw (kW) x hours x rate ($/kWh) plus
  a fixed per-session add (lighting, laundry, ventilation). Break-even is
  how many home sessions buy one gym sauna day-pass.
  """

  @doc """
  Cost of one home sauna session in dollars.

      iex> rate = SaunaCost.session_cost(kw: 6.0, hours: 1.0, rate: 0.17, fixed: 0.10)
      iex> Float.round(rate, 2)
      1.12

  A 6 kW heater for one hour at $0.17/kWh plus $0.10 fixed overhead.
  """
  @spec session_cost(keyword | map) :: float
  def session_cost(opts \\ []) do
    m = Map.new(opts)
    kw = fetch_positive!(m, :kw)
    hours = fetch_positive!(m, :hours)
    rate = fetch_nonneg!(m, :rate)
    fixed = Map.get(m, :fixed, 0.0)
    ensure_number!(fixed, :fixed)
    kw * hours * rate + fixed
  end

  @doc """
  Sessions needed for home costs to equal one gym day-pass price.

      iex> SaunaCost.break_even_sessions(session: 1.12, pass: 35.0)
      32

  Break-even counts whole sessions: home beats the pass on session 32.
  """
  @spec break_even_sessions(keyword | map) :: pos_integer
  def break_even_sessions(opts \\ []) do
    m = Map.new(opts)
    session = fetch_positive!(m, :session)
    pass = fetch_positive!(m, :pass)
    Float.ceil(pass / session) |> trunc()
  end

  @doc """
  Per-session cost under an electricity rate change.

      iex> rate = SaunaCost.session_cost(kw: 6.0, hours: 1.0, rate: 0.17, fixed: 0.10)
      iex> new = SaunaCost.rate_shift(rate, from: 0.17, to: 0.22)
      iex> Float.round(new, 2)
      1.45

  Only the energy term scales; fixed overhead stays.
  """
  @spec rate_shift(number, keyword | map) :: float
  def rate_shift(session_cost, opts \\ []) do
    m = Map.new(opts)
    from = fetch_positive!(m, :from)
    to = fetch_nonneg!(m, :to)
    energy = max(session_cost - Map.get(m, :fixed, 0.0), 0.0)
    energy * (to / from) + Map.get(m, :fixed, 0.0)
  end

  defp fetch_positive!(m, key) do
    v = Map.get(m, key)
    ensure_number!(v, key)
    if v > 0, do: v * 1.0, else: raise(ArgumentError, "expected positive #{key}")
  end

  defp fetch_nonneg!(m, key) do
    v = Map.get(m, key)
    ensure_number!(v, key)
    if v >= 0, do: v * 1.0, else: raise(ArgumentError, "expected non-negative #{key}")
  end

  defp ensure_number!(v, key) do
    unless is_number(v), do: raise(ArgumentError, "expected number for #{key}, got: #{inspect(v)}")
    v
  end
end
