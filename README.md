# Rake --trace causing Sinatra issue

This reproduces a crash that recently was introduced with the new version for Rake (13.4.x) when used with the --trace argument

When I was trying to run my unit tests, I started to get a crash after upgrading Rake.
I've boiled it down to how Sinatra is handling ARGV (I think). So I'm not entirely sure if this is really a Rake issue or a Sinatra issue. But it sort of seems bad that the -v that "rake --trace" is adding is causing this.

To reproduce:

This works fine
```bash
rake test
```

This crashes
```bash
rake test --trace
```

To see this same thing without Rake. run
```bash
ruby without_rake_example.rb
```
