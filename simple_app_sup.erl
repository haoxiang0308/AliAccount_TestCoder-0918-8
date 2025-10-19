-module(simple_app_sup).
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
        %% Example worker process
        {example_worker, 
         {example_worker, start_link, []},
         permanent, 5000, worker, [example_worker]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.