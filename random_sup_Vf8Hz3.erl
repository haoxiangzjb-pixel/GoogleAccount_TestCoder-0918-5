-module(random_app_sup).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        % 一个示例工作进程
        #{id => worker1,
          start => {random_app_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [random_app_worker]},
        % 另一个示例工作进程（可选）
        #{id => worker2,
          start => {random_app_worker, start_link, [worker2]},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [random_app_worker]}
    ],
    % 监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    {ok, {SupFlags, ChildSpecs}}.