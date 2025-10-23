{application, simple,
 [{description, "A simple OTP application"},
  {vsn, "1.0.0"},
  {registered, [simple_sup]},
  {applications, [kernel, stdlib]},
  {mod, {simple_app, []}},
  {env, []}
 ]}.