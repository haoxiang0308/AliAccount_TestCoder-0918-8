%% @doc OTP Application entry point
%% This module implements the application behavior for the supervision tree
-module(random_app_9876).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    sup_tree_random_4321:start_link().

stop(_State) ->
    ok.