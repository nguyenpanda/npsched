// SPDX-FileCopyrightText: 2026 Tuong Nguyen Ha <nguyenpanda.com>
// SPDX-License-Identifier: MIT

/**
 * @file    bm_simple.cpp
 * @author  Tuong Nguyen Ha (nguyenpanda)
 * @brief   NPScheduler Benchmarking Main Entry
 * @date    2026-03-13
 * @version 0.0.0
 * 
 * @copyright Copyright (c) 2026 Tuong Nguyen Ha (nguyenpanda)
 */

#include <benchmark/benchmark.h>
#include <vector>
#include <numeric>

static void BM_VectorAccumulate(benchmark::State& state) {
	for (auto _ : state) {
		std::vector<int> v(state.range(0), 1);
		benchmark::DoNotOptimize(std::accumulate(v.begin(), v.end(), 0));
	}
}
BENCHMARK(BM_VectorAccumulate)->Arg(1024)->Arg(4096)->Arg(8192);

BENCHMARK_MAIN();
