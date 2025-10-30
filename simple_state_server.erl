-module(simple_state_server).
-behaviour(gen_server).

%% API
-export([start_link/1, stop/0, get_state/0, update_state/1, reset_state/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% Records
-record(state, {data = []}).

%%%===================================================================
%%% API
%%%===================================================================

start_link(InitialData) ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, InitialData, []).

stop() ->
    gen_server:call(?MODULE, stop).

get_state() ->
    gen_server:call(?MODULE, get_state).

update_state(NewData) ->
    gen_server:call(?MODULE, {update_state, NewData}).

reset_state() ->
    gen_server:call(?MODULE, reset_state).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init(InitialData) ->
    {ok, #state{data = InitialData}}.

handle_call(get_state, _From, State) ->
    {reply, {ok, State#state.data}, State};

handle_call({update_state, NewData}, _From, State) ->
    NewState = State#state{data = NewData},
    {reply, ok, NewState};

handle_call(reset_state, _From, State) ->
    NewState = State#state{data = []},
    {reply, ok, NewState};

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};

handle_call(_Request, _From, State) ->
    Reply = {error, unknown_call},
    {reply, Reply, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.