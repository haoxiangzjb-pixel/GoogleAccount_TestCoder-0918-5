%% OTP Application Supervisor Tree Documentation
%% This file documents the complete structure of an OTP application with supervisor tree
%% File name: otp_supervisor_tree_doc_54321.erl

%% An OTP application typically consists of:
%% 1. Application callback module
%% 2. Supervisor module(s)
%% 3. Worker modules (gen_server, gen_fsm, etc.)

%% The supervisor tree hierarchy is:
%%
%% Application (application behaviour)
%%   |
%%   +-- Top-level Supervisor (supervisor behaviour)
%%        |
%%        +-- Worker 1 (gen_server, gen_fsm, etc.)
%%        +-- Worker 2 (gen_server, gen_fsm, etc.)
%%        +-- Sub-supervisor
%%             |
%%             +-- Worker 3
%%             +-- Worker 4
%%        +-- ... and so on

%% Example 1: Application Callback Module
%% --------------------------------------
%% -module(my_app).
%% -behaviour(application).
%% 
%% -export([start/2, stop/1]).
%% 
%% start(_StartType, _StartArgs) ->
%%     my_sup:start_link().
%% 
%% stop(_State) ->
%%     ok.

%% Example 2: Supervisor Module
%% ----------------------------
%% -module(my_sup).
%% -behaviour(supervisor).
%% 
%% -export([start_link/0]).
%% -export([init/1]).
%% 
%% start_link() ->
%%     supervisor:start_link({local, ?MODULE}, ?MODULE, []).
%% 
%% init([]) ->
%%     ChildSpecs = [
%%         {
%%             my_worker,  % ID
%%             {my_worker, start_link, []},  % Start function
%%             permanent,  % Restart strategy
%%             5000,       % Shutdown time
%%             worker,     % Type
%%             [my_worker] % Modules
%%         }
%%     ],
%%     
%%     SupFlags = #{strategy => one_for_one,
%%                  intensity => 5,
%%                  period => 10},
%%     
%%     {ok, {SupFlags, ChildSpecs}}.

%% Example 3: Worker Module (gen_server)
%% -------------------------------------
%% -module(my_worker).
%% -behaviour(gen_server).
%% 
%% -export([start_link/0]).
%% -export([init/1, handle_call/3, handle_cast/2, handle_info/2,
%%          terminate/2, code_change/3]).
%% 
%% start_link() ->
%%     gen_server:start_link({local, ?MODULE}, ?MODULE, [], []).
%% 
%% init([]) ->
%%     {ok, #{}}.
%% 
%% handle_call(_Request, _From, State) ->
%%     {reply, ok, State}.
%% 
%% handle_cast(_Msg, State) ->
%%     {noreply, State}.
%% 
%% handle_info(_Info, State) ->
%%     {noreply, State}.
%% 
%% terminate(_Reason, _State) ->
%%     ok.
%% 
%% code_change(_OldVsn, State, _Extra) ->
%%     {ok, State}.

%% Supervisor Strategies:
%% - one_for_one: If a child process terminates, only that process is restarted
%% - one_for_all: If a child process terminates, all other child processes are terminated and then all child processes are restarted
%% - rest_for_one: If a child process terminates, the terminated child process and the rest of the children started after it are terminated and restarted
%% - simple_one_for_one: A simplified one_for_one supervisor for managing dynamic numbers of identical worker processes

%% Restart Values:
%% - permanent: Child process is always restarted
%% - temporary: Child process is never restarted
%% - transient: Child process is restarted only if it terminates abnormally

%% The .app file for the application would look like:
%% {application, my_app,
%%  [{description, "My OTP Application"},
%%   {vsn, "1.0.0"},
%%   {registered, [my_sup, my_worker]},
%%   {applications, [kernel, stdlib]},
%%   {mod, {my_app, []}},
%%   {env, []}
%%  ]}.

%% To start the application:
%% 1> application:start(my_app).

%% To stop the application:
%% 1> application:stop(my_app).

%% The supervisor tree ensures fault tolerance by:
%% 1. Isolating failures to specific processes
%% 2. Automatically restarting failed processes according to defined strategies
%% 3. Preventing cascading failures through proper supervision design

-export([]).