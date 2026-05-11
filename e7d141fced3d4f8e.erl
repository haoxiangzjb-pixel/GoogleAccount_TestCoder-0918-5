-module(e7d141fced3d4f8e).
-behaviour(gen_server).

%% API
-export([start_link/0, get_state/0, update_state/1, stop/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2, terminate/2, code_change/3]).

-record(state, {
    data = #{} :: map(),
    created_at = undefined :: erlang:timestamp() | undefined
}).

%%====================================================================
%% API functions
%%====================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

get_state() ->
    gen_server:call(?MODULE, get_state).

update_state(Data) ->
    gen_server:cast(?MODULE, {update, Data}).

stop() ->
    gen_server:stop(?MODULE).

%%====================================================================
%% gen_server callbacks
%%====================================================================

init([]) ->
    State = #state{
        data = #{},
        created_at = erlang:timestamp()
    },
    {ok, State}.

handle_call(get_state, _From, State) ->
    {reply, {ok, State#state.data}, State};

handle_call(_Request, _From, State) ->
    {reply, {error, unknown_request}, State}.

handle_cast({update, Data}, State) ->
    NewData = maps:merge(State#state.data, Data),
    NewState = State#state{data = NewData},
    {noreply, NewState};

handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.

terminate(_Reason, _State) ->
    ok.

code_change(_OldVsn, State, _Extra) ->
    {ok, State}.
