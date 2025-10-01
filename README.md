# Coords

This is a tool I wrote to help my project navigation

I often need a list of pojects I have to jump between them using tools like telescope.

Previously this was solved by `fd`, but I wanted to write my own tooling

## Why?

As usual:
- For the joy of learning;
- For the benefit of getting sharp with my tools;
- For fun;
- For performance.

## Performance?

`fd` was eventually slow because of multiple files and a poorly crafted command. I optimized with `-d4` but writing my own stuff is very fun.
```
  poop 'fd .git$ /home/hkupty/code/ -td -H -x echo {//}' 'fd .git$ /home/hkupty/code/ -td -d4 -H -x echo {//}' coords
Benchmark 1 (7 runs): fd .git$ /home/hkupty/code/ -td -H -x echo {//}
  measurement          mean ± σ            min … max           outliers         delta
  wall_time           751ms ± 30.0ms     701ms …  781ms          0 ( 0%)        0%
  peak_rss            157MB ± 1.96MB     153MB …  159MB          0 ( 0%)        0%
  cpu_cycles         3.81G  ±  466M     3.57G  … 4.86G           0 ( 0%)        0%
  instructions       4.62G  ± 40.0M     4.58G  … 4.69G           0 ( 0%)        0%
  cache_references    253M  ± 3.52M      248M  …  258M           0 ( 0%)        0%
  cache_misses       9.40M  ±  467K     8.91M  … 10.1M           0 ( 0%)        0%
  branch_misses      10.4M  ±  379K     10.1M  … 11.2M           0 ( 0%)        0%
Benchmark 2 (72 runs): fd .git$ /home/hkupty/code/ -td -d4 -H -x echo {//}
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          69.8ms ± 4.53ms    59.5ms … 89.7ms          5 ( 7%)        ⚡- 90.7% ±  1.0%
  peak_rss            152MB ± 5.31MB     130MB …  157MB          5 ( 7%)        ⚡-  3.6% ±  2.6%
  cpu_cycles          158M  ± 8.72M      139M  …  173M           0 ( 0%)        ⚡- 95.9% ±  2.7%
  instructions        133M  ±  940K      131M  …  135M           0 ( 0%)        ⚡- 97.1% ±  0.2%
  cache_references   8.26M  ±  161K     7.91M  … 8.65M           0 ( 0%)        ⚡- 96.7% ±  0.3%
  cache_misses       1.43M  ± 62.3K     1.25M  … 1.56M           1 ( 1%)        ⚡- 84.8% ±  1.2%
  branch_misses       881K  ± 19.9K      822K  …  922K           1 ( 1%)        ⚡- 91.5% ±  0.8%
Benchmark 3 (4486 runs): coords
  measurement          mean ± σ            min … max           outliers         delta
  wall_time          1.07ms ± 1.44ms     433us … 15.5ms        179 ( 4%)        ⚡- 99.9% ±  0.2%
  peak_rss            802KB ± 11.9KB     647KB …  803KB         31 ( 1%)        ⚡- 99.5% ±  0.0%
  cpu_cycles         79.2K  ± 14.3K     72.1K  …  268K         204 ( 5%)        ⚡-100.0% ±  0.3%
  instructions       54.0K  ±  150      54.0K  … 54.9K         625 (14%)        ⚡-100.0% ±  0.0%
  cache_references   18.3K  ± 1.13K     17.3K  … 27.7K         321 ( 7%)        ⚡-100.0% ±  0.0%
  cache_misses        182   ± 83.0        65   … 1.16K         605 (13%)        ⚡-100.0% ±  0.1%
  branch_misses       661   ± 42.3       573   …  953           58 ( 1%)        ⚡-100.0% ±  0.1%
```
