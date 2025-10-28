%% OTP Application with Supervisor Tree
%% This file demonstrates a complete OTP application structure with a supervisor and worker

-module(otp_supervisor_tree_abc123).
-behaviour(application).

%% Application callbacks
-export([start/2, stop/1]).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

-define(SERVER, ?MODULE).

%% Application callbacks
start(_StartType, _StartArgs) ->
    start_link().

start_link() ->
    supervisor:start_link({local, ?SERVER}, ?MODULE, []).

stop(_State) ->
    ok.

%% Supervisor initialization
init([]) ->
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    ChildSpecs = [
        #{id => worker1,
          start => {gen_server, start_link, [simple_worker_impl, [], []]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker_impl]}
    ],
    
    {ok, {SupFlags, ChildSpecs}}.

%% Internal gen_server implementation
-module(simple_worker_impl).
-behaviour(gen_server).

%% API
-export([start_link/0]).

%% Gen Server callbacks
-export([init/1,
         handle_call/3,
         handle_cast/2,
         handle_info/2,
         terminate/2,
         code_change/3]).

start_link() ->
    gen_server:start_link(?MODULE, [], []).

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