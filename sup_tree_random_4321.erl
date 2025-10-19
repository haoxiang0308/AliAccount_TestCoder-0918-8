%% @doc OTP Supervisor Tree
%% This module implements a supervisor with child processes as part of an OTP application
-module(sup_tree_random_4321).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        {worker_1,
         {random_worker, start_link, [1]},
         permanent,
         5000,
         worker,
         [random_worker]},
        {worker_2,
         {random_worker, start_link, [2]},
         permanent,
         5000,
         worker,
         [random_worker]},
        {worker_3,
         {random_worker, start_link, [3]},
         permanent,
         5000,
         worker,
         [random_worker]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.