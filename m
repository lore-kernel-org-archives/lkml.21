Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876673;
	b=OtdeOvPuc79BdIZGdJyW0I0HsFHcQgXIsMwkYEVzXJzAvUScBOi5IM3URaH9qtz4Lm8L
	 LsMmUvTfu6V2j9aPU7z48Ff3THktUVfKxCmkop1Nk4IaTR3ZZHes8XmsCSGw7OPpfjFm1
	 OhFxLh/aQ5bfNa+jdGZMtKoC+ZgLDpWWxmVyrfkXgDxdCcLFy7DX4lsGDmoFCpl9ywxiZ
	 qo2qXWnRbkbs1jRJXjeGq9iwOVkcuTRdZsaJwJeSfSIZo1ncdyz6LpyYzB+40Yxt/+dqD
	 4eaDlaIMPSjUT59wpXE77/iDk5GOYpTMm4XsNeafvfOfy3uF8IGQDZIvv4vXrVFF4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876673;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wq3cFQaDVoQEglBi1mj0REna9Ceo/1xPUQDL1+rZAcQ=;
	b=SLK97D5mPn9fXqe1X0Oc+7S8473QKbzbJtrgTIQm69Hli2hlGM2/ErEwbjjg0S7gyNgg
	 4fS74uTvZvvqh2er+snSkwEKslfSjf/tcD8W5DvrWo9X1xaC764YTLy9QqREo2HLSqMS+
	 MB09N79Cb9TbavEVRkAfGUYQPG7Oemorc+3PbHcTk7l6j7ctYdWEwT0lc7B/e/2EzywaC
	 UVaCCyFmm1M29Fu8bqUv+2X4dVU+e5egL9OuiwZpqvMd7Pek4jMt5P19fa/VJgpTPcjXW
	 Bwpqxuxc284DaTLewvn8CPkjEqYY81TSfmMySMcXdcgeHGH165lQJ2tbnY7tInStRoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOYWoI1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 980DD606A330;
	Mon, 21 Dec 2026 18:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOYWoI1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 132DE1F000D9;
	Mon, 21 Dec 2026 18:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876673;
	bh=wq3cFQaDVoQEglBi1mj0REna9Ceo/1xPUQDL1+rZAcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mOYWoI1kpJCJHyy11fCmEjkfBXDJf8mV+aB9BgTsOWkHauWBhNSupKWj0TIXpeHXF
	 iyzgowMDaX0ptMwMGv6eYBGpWWn7KaJMbwW8u69HB8pBo4LNGOaw1/v7AmNetoRHFK
	 JocHGRsx1yFEge7qXx/SDZN4PnvqVfxjCsaMmLO0Vdfr+VmjWqV1IOLB8juXkL7v/f
	 k5KUi1+qxCftntC8APTlYVhqnNLCzCg7p+NBEWRjHEcmCt5ECjO+0MgItKsuX6Ya9d
	 jNC3zh77LE01pjRJ6LY0i7C1jE+PpQHrJ4XiHQQOCYnzRlHS/rxbSUjilDp/PHVs+k
	 hxkqTUl7bgsTA==
Date: Mon, 21 Dec 2026 10:11:11 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tip tree
Message-ID: <aylrv5RZe-IFmGG0@google.com>
References: <aylCkn1X_T8YKDMU@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <aylCkn1X_T8YKDMU@sirena.org.uk>

Hello,

On Mon, Dec 21, 2026 at 03:15:30PM +0000, Mark Brown wrote:
> Hi all,
> 
> After merging the tip tree, today's linux-next build (arm64 perf)
> failed like this:
> 
> tests/event-times.c: In function 'open_core_pmu_event_opts':
> tests/event-times.c:331:13: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   331 |         if (perf_pmus__num_core_pmus() <= 1) {
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~
> In file included from tests/event-times.c:24:
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c:335:20: error: too few arguments to function 'perf_pmus__supports_extended_type'
>   335 |         } else if (perf_pmus__supports_extended_type()) {
>       |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:228:6: note: declared here
>   228 | bool perf_pmus__supports_extended_type(struct perf_pmus *pmus);
>       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_hybrid':
> tests/event-times.c:513:24: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   513 |         int max_pmus = perf_pmus__num_core_pmus();
>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c:533:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>   533 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:533:23: error: too few arguments to function 'perf_pmus__scan_core'
>   533 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'pick_pmu_and_other_cpu':
> tests/event-times.c:639:13: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   639 |         if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_mux_migration':
> tests/event-times.c:776:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>   776 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:776:23: error: too few arguments to function 'perf_pmus__scan_core'
>   776 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_pinned_rollback':
> tests/event-times.c:1056:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>  1056 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:1056:23: error: too few arguments to function 'perf_pmus__scan_core'
>  1056 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> 
> 
> Caused by commit
> 
>    9ab83cacdf4c ("perf test: Add filtered event enabled time tests to event-times")
> 
> from the tip tree interacting with
> 
>    be5ea9aaebd2 ("perf pmus: Introduce struct perf_pmus and perf_env__pmus()")
>    467e655cf9a6 ("perf pmus: Pass struct perf_pmus to scan helpers")
> 
> from the perf tree.  I have fixed this up as below and can carry as
> needed.

Thanks for the report and the fix.  Right, the test in the tip tree was
merged separately and didn't see the change in the perf_pmus API.  Your
fix looks correct, thanks.

Namhyung

> 
> From 1a5d1d64f0805fdd8813520ced0cf64508e09f05 Mon Sep 17 00:00:00 2001
> From: Mark Brown <broonie@kernel.org>
> Date: Mon, 21 Dec 2026 15:14:02 +0000
> Subject: [PATCH] perf: Fix up interaction between perf and tip trees
> 
> tests/event-times.c: In function 'open_core_pmu_event_opts':
> tests/event-times.c:331:13: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   331 |         if (perf_pmus__num_core_pmus() <= 1) {
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~
> In file included from tests/event-times.c:24:
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c:335:20: error: too few arguments to function 'perf_pmus__supports_extended_type'
>   335 |         } else if (perf_pmus__supports_extended_type()) {
>       |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:228:6: note: declared here
>   228 | bool perf_pmus__supports_extended_type(struct perf_pmus *pmus);
>       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_hybrid':
> tests/event-times.c:513:24: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   513 |         int max_pmus = perf_pmus__num_core_pmus();
>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c:533:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>   533 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:533:23: error: too few arguments to function 'perf_pmus__scan_core'
>   533 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'pick_pmu_and_other_cpu':
> tests/event-times.c:639:13: error: too few arguments to function 'perf_pmus__num_core_pmus'
>   639 |         if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
>       |             ^~~~~~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
>   219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
>       |     ^~~~~~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_mux_migration':
> tests/event-times.c:776:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>   776 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:776:23: error: too few arguments to function 'perf_pmus__scan_core'
>   776 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> tests/event-times.c: In function 'test__event_times_pinned_rollback':
> tests/event-times.c:1056:44: error: passing argument 1 of 'perf_pmus__scan_core' from incompatible pointer type [-Wincompatible-pointer-types]
>  1056 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                                            ^~~
>       |                                            |
>       |                                            struct perf_pmu *
> /tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_pmus *' but argument is of type 'struct perf_pmu *'
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                                       ~~~~~~~~~~~~~~~~~~^~~~
> tests/event-times.c:1056:23: error: too few arguments to function 'perf_pmus__scan_core'
>  1056 |         while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
>       |                       ^~~~~~~~~~~~~~~~~~~~
> /tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
>   137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struct perf_pmu *pmu);
>       |                  ^~~~~~~~~~~~~~~~~~~~
> 
> Signed-off-by: Mark Brown <broonie@kernel.org>
> ---
>  tools/perf/tests/event-times.c | 18 +++++++++++-------
>  1 file changed, 11 insertions(+), 7 deletions(-)
> 
> diff --git a/tools/perf/tests/event-times.c b/tools/perf/tests/event-times.c
> index bb61d3ca52b3d..3498833b5354d 100644
> --- a/tools/perf/tests/event-times.c
> +++ b/tools/perf/tests/event-times.c
> @@ -325,14 +325,15 @@ static int open_core_pmu_event_opts(const struct perf_pmu *pmu, pid_t pid,
>  		__u32 type;
>  		__u64 config;
>  	} candidates[3];
> +	struct perf_pmus *pmus = host_pmus();
>  	unsigned long flags = perf_event_open_cloexec_flag();
>  	int nr_candidates = 0;
>  
> -	if (perf_pmus__num_core_pmus() <= 1) {
> +	if (perf_pmus__num_core_pmus(pmus) <= 1) {
>  		candidates[nr_candidates].type = PERF_TYPE_HARDWARE;
>  		candidates[nr_candidates].config = PERF_COUNT_HW_CPU_CYCLES;
>  		nr_candidates++;
> -	} else if (perf_pmus__supports_extended_type()) {
> +	} else if (perf_pmus__supports_extended_type(pmus)) {
>  		candidates[nr_candidates].type = PERF_TYPE_HARDWARE;
>  		candidates[nr_candidates].config =
>  			((__u64)pmu->type << PERF_PMU_TYPE_SHIFT) |
> @@ -508,9 +509,10 @@ static int test__event_times_hybrid(struct test_suite *test __maybe_unused,
>  		int fd;
>  	} *entries = NULL;
>  	struct read_times *before = NULL, *after = NULL;
> +	struct perf_pmus *pmus = host_pmus();
>  	struct perf_pmu *pmu = NULL;
>  	struct affinity aff = {};
> -	int max_pmus = perf_pmus__num_core_pmus();
> +	int max_pmus = perf_pmus__num_core_pmus(pmus);
>  	int nr_pmus = 0, checked_pairs = 0;
>  	int ret = TEST_FAIL;
>  
> @@ -530,7 +532,7 @@ static int test__event_times_hybrid(struct test_suite *test __maybe_unused,
>  	if (!entries || !before || !after)
>  		goto out;
>  
> -	while ((pmu = perf_pmus__scan_core(pmu)) != NULL && nr_pmus < max_pmus) {
> +	while ((pmu = perf_pmus__scan_core(pmus, pmu)) != NULL && nr_pmus < max_pmus) {
>  		int c;
>  
>  		if (!pmu->cpus || perf_cpu_map__is_empty(pmu->cpus))
> @@ -636,7 +638,7 @@ static int pick_pmu_and_other_cpu(const struct perf_pmu *pmu,
>  	if (*cpu0 < 0)
>  		return -1;
>  
> -	if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
> +	if (perf_pmus__num_core_pmus(host_pmus()) > 1 && pmu->cpus &&
>  	    !perf_cpu_map__is_empty(pmu->cpus)) {
>  		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
>  			struct perf_cpu pc = { .cpu = (int)c };
> @@ -765,6 +767,7 @@ static int test_one_pmu_mux_migration(const struct perf_pmu *pmu,
>  static int test__event_times_mux_migration(struct test_suite *test __maybe_unused,
>  					   int subtest __maybe_unused)
>  {
> +	struct perf_pmus *pmus = host_pmus();
>  	struct perf_pmu *pmu = NULL;
>  	struct affinity aff = {};
>  	int tested = 0;
> @@ -773,7 +776,7 @@ static int test__event_times_mux_migration(struct test_suite *test __maybe_unuse
>  	if (affinity__setup(&aff) < 0)
>  		return TEST_SKIP;
>  
> -	while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
> +	while ((pmu = perf_pmus__scan_core(pmus, pmu)) != NULL) {
>  		int err = test_one_pmu_mux_migration(pmu, &aff);
>  
>  		if (err == TEST_FAIL) {
> @@ -1045,6 +1048,7 @@ static int test_one_pmu_pinned_blocked_and_rollback(const struct perf_pmu *pmu,
>  static int test__event_times_pinned_rollback(struct test_suite *test __maybe_unused,
>  					     int subtest __maybe_unused)
>  {
> +	struct perf_pmus *pmus = host_pmus();
>  	struct perf_pmu *pmu = NULL;
>  	struct affinity aff = {};
>  	int tested = 0;
> @@ -1053,7 +1057,7 @@ static int test__event_times_pinned_rollback(struct test_suite *test __maybe_unu
>  	if (affinity__setup(&aff) < 0)
>  		return TEST_SKIP;
>  
> -	while ((pmu = perf_pmus__scan_core(pmu)) != NULL) {
> +	while ((pmu = perf_pmus__scan_core(pmus, pmu)) != NULL) {
>  		int err = test_one_pmu_pinned_blocked_and_rollback(pmu, &aff);
>  
>  		if (err == TEST_FAIL) {
> -- 
> 2.47.3
> 


