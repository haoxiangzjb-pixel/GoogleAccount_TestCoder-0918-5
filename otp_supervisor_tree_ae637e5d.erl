%% OTP Application with Supervisor Tree
%% This module demonstrates a basic OTP application structure with a supervisor and worker

-module(otp_supervisor_tree_ae637e5d).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_worker/0, get_worker_pid/0]).

%% Internal modules
-module(otp_supervisor_tree_ae637e5d_sup).
-behaviour(supervisor).

%% Supervisor callbacks
-export([start_link/0, init/1]).

-module(otp_supervisor_tree_ae637e5d_worker).
-behaviour(gen_server).

%% Worker API
-export([start_link/0]).

%% gen_server callbacks
-export([init/1, handle_call/3, handle_cast/2, handle_info/2,
         terminate/2, code_change/3]).

%%%===================================================================
%%% Application callbacks
%%%===================================================================

start(_StartType, _StartArgs) ->
    otp_supervisor_tree_ae637e5d_sup:start_link().

stop(_State) ->
    ok.

%%%===================================================================
%%% API functions
%%%===================================================================

start_worker() ->
    supervisor:start_child(otp_supervisor_tree_ae637e5d_sup, worker_spec()).

get_worker_pid() ->
    case whereis(otp_supervisor_tree_ae637e5d_worker) of
        undefined -> 
            {error, not_found};
        Pid -> 
            {ok, Pid}
    end.

%%%===================================================================
%%% Supervisor callbacks
%%%===================================================================

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    Worker = worker_spec(),
    {ok, {{one_for_one, 5, 10}, [Worker]}}.

%%%===================================================================
%%% Internal functions
%%%===================================================================

worker_spec() ->
    {otp_supervisor_tree_ae637e5d_worker, {otp_supervisor_tree_ae637e5d_worker, start_link, []},
     permanent, 5000, worker, [otp_supervisor_tree_ae637e5d_worker]}.

%%%===================================================================
%%% Worker (gen_server) implementation
%%%===================================================================

start_link() ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).

init([]) ->
    {ok, #{}}.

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