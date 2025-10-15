-module(simple_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    ChildSpec = {
        simple_worker,  % ID
        {simple_worker, start_link, []},  % Start function
        permanent,      % Restart strategy
        5000,          % Shutdown time
        worker,        % Type
        [simple_worker]  % Modules
    },
    
    {ok, {{one_for_one, 5, 10}, [ChildSpec]}}.