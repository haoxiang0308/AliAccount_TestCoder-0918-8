-module(e678e76d3e4450c5_server).
-behaviour(gen_server).

%% API
-export([start_link/0, stop/0, increment/0, decrement/0, get_count/0, reset/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

%% State record
-record(state, {count = 0}).

%%%===================================================================
%%% API
%%%===================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

stop() ->
    gen_server:call(?MODULE, stop).

increment() ->
    gen_server:call(?MODULE, increment).

decrement() ->
    gen_server:call(?MODULE, decrement).

get_count() ->
    gen_server:call(?MODULE, get_count).

reset() ->
    gen_server:call(?MODULE, reset).

%%%===================================================================
%%% gen_server callbacks
%%%===================================================================

init([]) ->
    {ok, #state{}}.

handle_call(get_count, _From, State) ->
    {reply, {ok, State#state.count}, State};

handle_call(increment, _From, State) ->
    NewCount = State#state.count + 1,
    NewState = State#state{count = NewCount},
    {reply, ok, NewState};

handle_call(decrement, _From, State) ->
    NewCount = State#state.count - 1,
    NewState = State#state{count = NewCount},
    {reply, ok, NewState};

handle_call(reset, _From, State) ->
    NewState = State#state{count = 0},
    {reply, ok, NewState};

handle_call(stop, _From, State) ->
    {stop, normal, ok, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.