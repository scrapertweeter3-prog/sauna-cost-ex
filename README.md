# sauna_cost

Sauna running-cost math in plain Elixir, no deps. One function gives the
cost of a home sauna session from heater draw, session length and your
electricity rate; another tells you how many home sessions buy one gym
sauna day-pass; a third shows what a rate change does per session.

Written for the home-sauna-vs-gym-lounge breakdown on
[hackedself.com](https://hackedself.com): a 6 kW heater run one hour at
$0.17/kWh is about $1.12 a session with overhead, so a $35 gym pass
breaks even around 32 sessions.

## Install

```elixir
{:sauna_cost, "~> 1.0"}
```

## Usage

```elixir
session = SaunaCost.session_cost(kw: 6.0, hours: 1.0, rate: 0.17, fixed: 0.10)
#=> 1.12

SaunaCost.break_even_sessions(session: session, pass: 35.0)
#=> 32

SaunaCost.rate_shift(session, from: 0.17, to: 0.22, fixed: 0.10)
#=> 1.42
```

`session_cost/1` takes `:kw`, `:hours`, `:rate`, optional `:fixed`
overhead per session. `break_even_sessions/1` rounds up to whole
sessions. `rate_shift/2` scales only the energy term. Zero or negative
inputs raise `ArgumentError`.

## License

MIT
