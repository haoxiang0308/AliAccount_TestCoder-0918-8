-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpec = {
        simple_worker,
        {simple_worker, start_link, []},
        permanent,
        5000,
        worker,
        [simple_worker]
    },
    SupFlags = {
        one_for_one,
        5,
        10
    },
    {ok, {SupFlags, [ChildSpec]}}.