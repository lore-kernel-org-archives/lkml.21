Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453659;
	b=4kJJgjoKTLhzDUmF6LjhGxfNrQy8oJIHHe+/suB9tIKfb1GovAkTt3sbD5gAnIX9gObu
	 BDk9MpMBTE+ytRncC9ubqKMy+mlJYOymePgEZhxMBwyKh4cxU/Om7aOvJECTnDDPgIAY4
	 EbXEfL3XkdDjyOfdINm8xrSEpX9XWQdQHSv6vlyOALn9F7RUwwZJhPFc6BMPq+b/6JhQg
	 lToLkIs26Cf1S64Si1L54qC5dgP1uipCy9B00vY7T5OWFztal14GcLLa8fPV5dcJaE0wx
	 UzZrU5Wyr/W5qbi6vjq7DLJGzSHnMPkCxYw90aChbfQyaWOyk4WaVb4TQzzlFxtZW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453659;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=kmkEBM625SmNQom0vijJijh2xv1pg0F7cJxIdID377g=;
	b=wH2nT4TjWX0+28N4VezOM1utGnLkz6Gm4sR134nDSuMlCU1DnM2EXmImDqA1Ew0hhuxW
	 KvGprOP4Z9ezGfBl6apK9yAud0lMnMwM86dGhbwFTId6ZRKGI0CHDkdcqcT7LPGbzvmyh
	 C1/eOF/RwdL+X8kDOE9ARODVmVUuCCbg23eybc+ZjNyseqqRh7YnEJ6TYkoFVm9nu1xy4
	 plXw2lP1BFsd0jVnkrNx8uZZxiYADNUlkraARqS17Vs3WwHy0wxWAg7SVw7OfDtcpR2YY
	 MyRD2k7mE/BOJu7PwDBWx2aSQf4+JdJnkbE6ILfF56mikMtnoXEvkDORb076LIVIEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VQefr9Ph;
	arc=none smtp.remote-ip=91.218.175.46
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD75606A684
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD75606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VQefr9Ph
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XF615EsEEJn0lJuq+8odfCvxPbQg4zcECIjofS3XatY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797453655; v=1; x=1798058455;
 b=VQefr9Ph2q1BvLbwt4jvXNqskcIvSnKSRg8n7wcNRqG42jtBDiVa3oK64sDrUkYgf1x3pMjL
 4612xLmHTPL02iaj3RZRwcbsPZ5/07Xx+LMgLzObj1Z/+2xxKHUK5p+3Ah98lWf3j6GcIRp1NI7
 xxtqlVMfX30LTGCiuhshxdEo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fc7e7da34de9970b;
	Wed, 16 Dec 2026 20:40:54 +0000
X-Mizu-Trace-ID: fc7e7da34de9970b
X-Migadu-Flow: FLOW_OUT
Message-ID: <fd7d58e2-83bb-461d-9bb9-73de94a2864e@linux.dev>
Date: Wed, 16 Dec 2026 20:40:54 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/fair: Ignore marginal capacity gaps in asym idle
 selection
To: Andrea Righi <arighi@nvidia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Chen Yu <yu.c.chen@intel.com>,
 Arnav Aghav <aghav@meta.com>, James Buck <jbuck2005.linux@outlook.com>,
 linux-kernel@vger.kernel.org
References: <20261216174419.2427463-1-arighi@nvidia.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <20261216174419.2427463-1-arighi@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 16/12/2026 09:44, Andrea Righi wrote:
> On asym CPU capacity systems, util_fits_cpu() requires a ~20% margin
> between the task utilization and the CPU capacity. When CPU capacities
> differ by only a few percent, tasks with utilization above ~80% can't
> fit on any CPU.
> 
> Such a task never passes asym_fits_cpu(), so select_idle_sibling() skips
> all its fast paths (target, prev, recent_used_cpu) and every wakeup
> falls back to select_idle_capacity(), which scans the whole
> sd_asym_cpucapacity domain looking for the idle CPU with the largest
> capacity. That costs scan time and drags the task to whichever CPU
> happens to have a slightly higher capacity, regardless of cache
> locality, while the load balancer would never move the task for such a
> small difference (capacity_greater() requires a ~5% margin to migrate a
> misfit task).
> 
> Treat a CPU as a fit for the idle selection when no CPU the task is
> allowed to run on is capacity_greater() than it. Use capacity_of(), so a
> CPU under significant RT/IRQ/thermal pressure is still not considered a
> fit. On systems with clearly distinct capacities (e.g., big.LITTLE)
> smaller CPUs are not affected, a heavy task simply stops the scan at the
> first idle big CPU instead of scanning the whole domain for an equally
> big one.
> 
> Tested on an NVIDIA Vera system (2 sockets x 88 cores x SMT2, CPPC
> capacities between 999 and 1024), 10 rounds:
> 
>                                         before     after
>   schbench -m 4 -t 22           (rps)     6862      7134
>                        wake p99 (us)       910        31
>   schbench -m 4 -t 44           (rps)    12799     13853
>                        wake p99 (us)      2209        69
>   schbench -m 4 -t 88           (rps)    12299     12321
>                        wake p99 (us)       802       628
>   hackbench pipe   -g 8         (s)       7.21      5.12
>   hackbench thread -g 8         (s)       8.43      7.73
>   hackbench thread -g 16        (s)      15.75     15.31
> 
> Signed-off-by: Andrea Righi <arighi@nvidia.com>
> ---
>  kernel/sched/fair.c | 46 +++++++++++++++++++++++++++++++++++++--------
>  1 file changed, 38 insertions(+), 8 deletions(-)
> 


Tested on NVIDIA Grace (72 cores, no SMT, CPPC capacities 1004-1024).
No regressions in schbench or hackbench. In these runs it rarely
triggers, because task util stays below the fits_capacity() threshold,
so it doesn't change Grace's idle-hit rate.

Tested-by: Usama Arif <usama.arif@linux.dev>


> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 96e6a3b1b38ca..e0de112008a2c 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -8998,6 +8998,33 @@ enum asym_fits_state {
>  	ASYM_IDLE_CORE_BIAS = -3,
>  };
>  
> +/*
> + * util_fits_cpu() for idle CPU selection on asymmetric CPU capacity systems.
> + *
> + * A task that does not fit @cpu is still considered a fit when no CPU it is
> + * allowed to run on is meaningfully bigger, by the same margin the load
> + * balancer requires to move a misfit task (see capacity_greater()): looking
> + * further cannot give the task more capacity, it only costs scan time and
> + * cache locality.
> + *
> + * Without this, when CPU capacities differ only by a few percent, a task with
> + * a utilization above ~80% fits no CPU at all: it never takes the fast paths
> + * of select_idle_sibling() and every wakeup scans the whole asym domain to
> + * chase the biggest idle CPU.
> + */
> +static inline int asym_idle_fits_cpu(struct task_struct *p, unsigned long util,
> +				     unsigned long util_min,
> +				     unsigned long util_max, int cpu)
> +{
> +	int fits = util_fits_cpu(util, util_min, util_max, cpu);
> +
> +	if (fits <= 0 && p->max_allowed_capacity &&
> +	    !capacity_greater(p->max_allowed_capacity, capacity_of(cpu)))
> +		fits = 1;
> +
> +	return fits;
> +}
> +
>  /*
>   * Scan the asym_capacity domain for idle CPUs; pick the first idle one on which
>   * the task fits. If no CPU is big enough, but there are idle ones, try to
> @@ -9050,7 +9077,7 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  		if (!choose_idle_cpu(cpu, p))
>  			continue;
>  
> -		fits = util_fits_cpu(task_util, util_min, util_max, cpu);
> +		fits = asym_idle_fits_cpu(p, task_util, util_min, util_max, cpu);
>  
>  		/*
>  		 * Perfect fit: capacity satisfies util + uclamp and the CPU
> @@ -9120,7 +9147,8 @@ select_idle_capacity(struct task_struct *p, struct sched_domain *sd, int target)
>  	return best_cpu;
>  }
>  
> -static inline bool asym_fits_cpu(unsigned long util,
> +static inline bool asym_fits_cpu(struct task_struct *p,
> +				 unsigned long util,
>  				 unsigned long util_min,
>  				 unsigned long util_max,
>  				 int cpu)
> @@ -9128,7 +9156,9 @@ static inline bool asym_fits_cpu(unsigned long util,
>  	if (sched_asym_cpucap_active()) {
>  		/*
>  		 * Return true only if the cpu fully fits the task requirements
> -		 * which include the utilization and the performance hints.
> +		 * which include the utilization and the performance hints, or
> +		 * if no CPU the task can run on is meaningfully bigger (see
> +		 * asym_idle_fits_cpu()).
>  		 *
>  		 * When SMT is active, also require that the core has no busy
>  		 * siblings.
> @@ -9139,7 +9169,7 @@ static inline bool asym_fits_cpu(unsigned long util,
>  		 * NO_ASYM path does not do.
>  		 */
>  		return (!sched_smt_active() || is_core_idle(cpu)) &&
> -		       (util_fits_cpu(util, util_min, util_max, cpu) > 0);
> +		       (asym_idle_fits_cpu(p, util, util_min, util_max, cpu) > 0);
>  	}
>  
>  	return true;
> @@ -9172,7 +9202,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	lockdep_assert_irqs_disabled();
>  
>  	if (choose_idle_cpu(target, p) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, target))
> +	    asym_fits_cpu(p, task_util, util_min, util_max, target))
>  		goto select_smt_priority;
>  
>  	/*
> @@ -9180,7 +9210,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	 */
>  	if (prev != target && cpus_share_cache(prev, target) &&
>  	    choose_idle_cpu(prev, p) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
>  
>  		if (!static_branch_unlikely(&sched_cluster_active) ||
>  		    cpus_share_resources(prev, target)) {
> @@ -9203,7 +9233,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	    in_task() &&
>  	    prev == smp_processor_id() &&
>  	    this_rq()->nr_running <= 1 &&
> -	    asym_fits_cpu(task_util, util_min, util_max, prev)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, prev)) {
>  		target = prev;
>  		goto select_smt_priority;
>  	}
> @@ -9216,7 +9246,7 @@ static int select_idle_sibling(struct task_struct *p, int prev, int target)
>  	    cpus_share_cache(recent_used_cpu, target) &&
>  	    choose_idle_cpu(recent_used_cpu, p) &&
>  	    cpumask_test_cpu(recent_used_cpu, p->cpus_ptr) &&
> -	    asym_fits_cpu(task_util, util_min, util_max, recent_used_cpu)) {
> +	    asym_fits_cpu(p, task_util, util_min, util_max, recent_used_cpu)) {
>  
>  		if (!static_branch_unlikely(&sched_cluster_active) ||
>  		    cpus_share_resources(recent_used_cpu, target)) {

