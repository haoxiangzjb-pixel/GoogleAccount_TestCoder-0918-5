%% Randomly named file containing OTP application callback
-module(otp_app_random).
-behaviour(application).

-export([start/2, stop/1]).

start(_StartType, _StartArgs) ->
    otp_supervisor_random:start_link().

stop(_State) ->
    ok.