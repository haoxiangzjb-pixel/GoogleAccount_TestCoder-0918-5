%% OTP监督树定义 - 随机命名文件
-module(supervisor_tree_1760967627).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

%% 启动监督者
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% 监督者初始化回调
init([]) ->
    %% 定义子进程规格
    ChildSpecs = [
        {
            simple_worker,
            {simple_server, start_link, []},  % 启动函数
            permanent,                        % 重启策略
            5000,                            % 关闭时间
            worker,                          % 进程类型
            [simple_server]                  % 模块列表
        }
    ],
    
    %% 监督策略
    SupFlags = {
        one_for_one,  % 重启策略：一个失败只重启一个
        5,            % 最大重启次数
        60            % 时间窗口（秒）
    },
    
    {ok, {SupFlags, ChildSpecs}}.

%% 使用说明:
%% 1. 启动应用: application:start(simple).
%% 2. 或直接启动监督者: supervisor_tree_1760967627:start_link().