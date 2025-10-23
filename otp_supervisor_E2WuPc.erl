-module(otp_supervisor_E2WuPc).
-behaviour(supervisor).

-export([start_link/0]).
-export([init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    % 定义子进程规格
    ChildSpecs = [
        % 示例：添加一个gen_server工作进程
        #{id => worker1,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]},
        % 示例：添加另一个相同类型的工作进程
        #{id => worker2,
          start => {simple_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [simple_worker]}
    ],
    
    % 监督策略
    SupFlags = #{strategy => one_for_one,
                 intensity => 10,
                 period => 10},
    
    {ok, {SupFlags, ChildSpecs}}.