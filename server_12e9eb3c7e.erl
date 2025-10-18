-module(server_12e9eb3c7e).
-behaviour(gen_server).

%% API
-export([start_link/0, increment/0, decrement/0, get_value/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {value = 0}).

%%% API Functions
start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

increment() ->
    gen_server:call(?MODULE, increment).

decrement() ->
    gen_server:call(?MODULE, decrement).

get_value() ->
    gen_server:call(?MODULE, get_value).

%%% gen_server Callbacks
init([]) ->
    {ok, #state{}}.

handle_call(increment, _From, State) ->
    NewValue = State#state.value + 1,
    {reply, NewValue, State#state{value = NewValue}};
    
handle_call(decrement, _From, State) ->
    NewValue = State#state.value - 1,
    {reply, NewValue, State#state{value = NewValue}};
    
handle_call(get_value, _From, State) ->
    {reply, State#state.value, State};
    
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