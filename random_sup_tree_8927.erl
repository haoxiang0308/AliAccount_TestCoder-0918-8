%% @doc OTP Application with Supervisor Tree
%% This module demonstrates a complete OTP application structure with a supervisor and worker processes.
-module(random_sup_tree_8927).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% Supervisor specification
-export([supervisor_spec/0]).

%% Internal modules for the supervision tree
-module(random_sup_tree_8927_sup).
-behaviour(supervisor).
-export([start_link/0, init/1]).

-module(random_sup_tree_8927_worker).
-behaviour(gen_server).
-export([start_link/1, init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).
-record(state, {id}).

%%% Application callbacks

start(_StartType, _StartArgs) ->
    random_sup_tree_8927_sup:start_link().

stop(_State) ->
    ok.

%%% Supervisor specification

supervisor_spec() ->
    {ok, {{one_for_one, 5, 10}, []}}.

%%% Supervisor implementation

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications for the supervision tree
    ChildSpecs = [
        {worker_1,
         {random_sup_tree_8927_worker, start_link, [1]},
         permanent,
         5000,
         worker,
         [random_sup_tree_8927_worker]},
        {worker_2,
         {random_sup_tree_8927_worker, start_link, [2]},
         permanent,
         5000,
         worker,
         [random_sup_tree_8927_worker]},
        {worker_3,
         {random_sup_tree_8927_worker, start_link, [3]},
         permanent,
         5000,
         worker,
         [random_sup_tree_8927_worker]}
    ],
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.

%%% Worker implementation

start_link(Id) ->
    gen_server:start_link(?MODULE, [Id], []).

init([Id]) ->
    {ok, #state{id=Id}}.

handle_call(_Request, _From, State) ->
    {reply, ok, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.