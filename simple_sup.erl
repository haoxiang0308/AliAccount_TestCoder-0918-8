-module(simple_sup).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    %% Define child specifications
    ChildSpecs = [
        {simple_worker_1,
         {simple_worker, start_link, [1]},
         permanent,
         5000,
         worker,
         [simple_worker]},
        {simple_worker_2,
         {simple_worker, start_link, [2]},
         permanent,
         5000,
         worker,
         [simple_worker]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.