-module(otp_supervisor_qhaXKs).
-behaviour(supervisor).

-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % Define child specifications
    ChildSpecs = [
        {example_worker,
         {example_worker, start_link, []},
         permanent,
         5000,
         worker,
         [example_worker]}
    ],
    % Return supervisor flags and child specifications
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.