Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795965889;
	b=fICB4WcwhpuXbq6ydAOlbbDc3bRw8Vw4nNgFj1KLyAyDo7vpAYMKNu20ZcxPpdhXo4IV
	 LoROs/xmRH9E+BCFoSYOVpsGPkXh7hG/qrXJ3wI44Xbxf7EfXNozo5JzAXT8FOyH6yibW
	 KMy5PRuoKip9N7mi49kYG63G80+AgCP2bSVALGycpjDE2mPJFyC82/poEFJ9mBCS5TZxM
	 xXbsJKr++V3AHl4/q/SK31cCSA4ek/vcT8RtdAtBYoZCCaSh0W8Ma3Z4vgya7XZvydTh/
	 9jEbNwX73ucQucPG8/RZDaRlTyCUGBoqksAbvzua9+URmbZ1kEGgUMbCUQkQfGukLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795965889;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eGu7JidkR7Aqpa9A93v7X7zvoRXzuYqxdN1/dDnuUwg=;
	b=bFITUsIWjAa2T76NpV5tC5gayaiWt7eLm0XfS4kL4qvqBtdFNXHc9x4Vvw2TJigsE6kL
	 JJYd8XxeyMKFFI/I1z/KGIdpWE2fKojHepJ9j9kGE5h1CvdbdAtmoFLM2M1U0Da93Oe9p
	 rxUY0Zgjlm8OAgNjHOXAKwOup9pNkRRldM2fqV+0W0cOuE/qFocGU8ORDhIOflJ9Fi8wb
	 orWM/Nqrwb9cysZ1U01YukBIGi7bG3G2ZsMmvRWGimrUXbF7gALtd0UPz+NXbH0syrtKL
	 7b3c0mMsuuwYVKWO806/ntdqSBQcJlhjbHDhKt6OKZ80iIAcV67NGoqXEMme8vY+Q7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="JUy8W/Pt";
	arc=none smtp.remote-ip=91.218.175.48
Received: from mta0.migadu.com (out-48.mta0.migadu.com [91.218.175.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544E7606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 544E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JUy8W/Pt
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cO54ISLqXigegMnIf5b8jWbNBbm6KLMJBeD1npmguLM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795965886; v=1; x=1796570686;
 b=JUy8W/PtA8SsPVgWdCT6hUDjajL0ufk5b31vtvop1rGKnWMDP6ko1e3LajZtuDJP+L+9NSCZ
 szyImkWEC2SlX5Xg7sYW6bEwmMEInSr6JcGfesLT7IVFYAeBqI9w5v1iDH9vNvhQbuPbmzxsZWB
 2SYPUdGvEmpt1GGBl908Y10I=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1ffea6eff2225565;
	Sun, 29 Nov 2026 15:24:46 +0000
X-Mizu-Trace-ID: 1ffea6eff2225565
X-Migadu-Flow: FLOW_OUT
Date: Sun, 29 Nov 2026 23:26:09 +0800
From: Chen Yu <chen.yu@linux.dev>
To: Jianyong Wu <wujianyong@hygon.cn>
Cc: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Chen Yu <yu.c.chen@intel.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Phil Auld <pauld@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>, maddy@linux.ibm.com,
	Michael Ellerman <mpe@ellerman.id.au>, ljs@kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	jianyong.wu@outlook.com, zhongyuan@hygon.cn, huangsj@hygon.cn,
	wangfengyu@hygon.cn, yingzhiwei@hygon.cn
Subject: Re: [RFC PATCH v3 01/17] sched/topology: Add llc_to_node() to
 translate LLC ID to NUMA node
Message-ID: <awxEEYOuwrX-3FQf@three-body>
References: <20261029022036.4002331-1-wujianyong@hygon.cn>
 <20261029022036.4002331-2-wujianyong@hygon.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261029022036.4002331-2-wujianyong@hygon.cn>

On Thu, Oct 29, 2026 at 10:20:19AM +0800, Jianyong Wu wrote:
> 
> Building LLC affinity sequences requires knowing which NUMA node each
> LLC belongs to. Add a per-LLC-ID NUMA-node map derived from possible
> CPUs that currently hold an LLC ID, and expose it to the scheduler
> through llc_to_node(). Unassigned IDs return NUMA_NO_NODE.
> 
> Signed-off-by: Jianyong Wu <wujianyong@hygon.cn>
> ---
>  kernel/sched/sched.h    |  1 +
>  kernel/sched/topology.c | 93 +++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 91 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index 56acf502ba26..4ee223416012 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -4107,6 +4107,7 @@ static inline bool sched_cache_enabled(void)
>  }
>  
>  extern void sched_cache_active_set(void);
> +extern int llc_to_node(int llc);
>  
>  #endif
>  
> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> index 622e2e01974c..18171d2338fe 100644
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -685,6 +685,24 @@ DEFINE_PER_CPU(struct sched_domain __rcu *, sd_asym_cpucapacity);
>  DEFINE_STATIC_KEY_FALSE(sched_asym_cpucapacity);
>  DEFINE_STATIC_KEY_FALSE(sched_cluster_active);
>  
> +#ifdef CONFIG_SCHED_CACHE
> +/*
> + * LLC id to NUMA node map. The number of entries lives inside the
> + * RCU-protected allocation so that a reader bound-checks against the
> + * length of the very map it dereferenced. max_lid is updated by
> + * __sched_domains_alloc_llc_id() well before rebuild_llc_node_map()
> + * installs the matching map, so it must not be used as the bound.
> + */
> +struct llc_node_map {
> +	int nr_llc;
> +	int node[];
> +};
> +
> +static struct llc_node_map __rcu *llc_to_node_map;
> +static void rebuild_llc_node_map(int size);
> +
> +#endif
> +
>  static void update_top_cache_domain(int cpu)
>  {
>  	struct sched_domain_shared *sds = NULL;
> @@ -856,6 +874,64 @@ DEFINE_STATIC_KEY_FALSE(sched_cache_active);
>  /* user wants cache aware scheduling [0 or 1] */
>  int sysctl_sched_cache_user = 1;
>  
> +int llc_to_node(int llc)
> +{
> +	struct llc_node_map *map;
> +	int node = -1;
> +
> +	rcu_read_lock();
> +	map = rcu_dereference(llc_to_node_map);
> +	if (map && llc >= 0 && llc < map->nr_llc)
> +		node = map->node[llc];
> +	rcu_read_unlock();
> +
> +	return node;
> +}
> +

How about allocate llc_node = kmalloc_array(n, sizeof(*llc_node), GFP_KERNEL); near
sched_domains_llc_id_allocmask() in sched_init_domains()? In this way, we don't need
to reallocate the map array. We just update the llc_to_node_map[] values (either NUMA_NO_NODE
or the new llc_id) of the CPUs when the llc_id changes for that LLC domain, and we don't have
to update all the values in llc_to_node_map[]?

> +static void rebuild_llc_node_map(int size)
> +{
> +	struct llc_node_map *new_map, *old_map;
> +	int cpu, llc, node;
> +
> +	lockdep_assert_held(&sched_domains_mutex);
> +	if (size <= 0)
> +		goto fail;
> +
> +	new_map = kzalloc(struct_size(new_map, node, size), GFP_KERNEL);
> +	if (!new_map)
> +		goto fail;
> +
> +	new_map->nr_llc = size;
> +	for (llc = 0; llc < size; llc++)
> +		new_map->node[llc] = NUMA_NO_NODE;
> +
> +	/*
> +	 * for_each_possible_cpu() revisits the same LLC non-consecutively
> +	 * under SMT (each node's LLCs are walked once per thread), so
> +	 * dedup by populated node entries, not by comparing against the
> +	 * immediately preceding CPU's llc.
> +	 */
> +	for_each_possible_cpu(cpu) {
> +		llc = per_cpu(sd_llc_id, cpu);
> +		if (llc < 0 || llc >= size || new_map->node[llc] >= 0)

new_map->node[llc] != NUMA_NO_NODE ?

> +			continue;
> +		node = cpu_to_node(cpu);
> +		if (node >= 0 && node < nr_node_ids && node_possible(node))

I thought node != NUMA_NO_NODE should be enough, why check node < nr_node_ids and
node_possible(node)?

> +			new_map->node[llc] = node;
> +	}
> +
> +publish:
> +	old_map = rcu_dereference_protected(llc_to_node_map,
> +					    lockdep_is_held(&sched_domains_mutex));
> +	rcu_assign_pointer(llc_to_node_map, new_map);
> +	kfree_rcu_mightsleep(old_map);
> +	return;
> +
> +fail:
> +	new_map = NULL;
> +	goto publish;

If new_map allocation failed, can we still use the old llc_to_node_map?

> +}
> +
>  /*
>   * Get the effective LLC size in bytes that @cpu's bottom sched_domain
>   * can use. A CPU within a cpuset partition can only use a proportion
> @@ -3040,7 +3116,8 @@ static int __sched_domains_alloc_llc_id(void)
>  	return lid;
>  }
>  
> -static void __sched_domains_free_llc_id(int cpu)
> +/* Return true only when the last CPU releases the LLC ID. */
> +static bool __sched_domains_free_llc_id(int cpu)
>  {
>  	int i, lid, max;
>  
> @@ -3048,14 +3125,14 @@ static void __sched_domains_free_llc_id(int cpu)
>  
>  	lid = per_cpu(sd_llc_id, cpu);
>  	if (lid == -1 || lid >= nr_cpu_ids)
> -		return;
> +		return false;
>  
>  	per_cpu(sd_llc_id, cpu) = -1;
>  
>  	for_each_cpu(i, llc_mask(cpu)) {
>  		/* An online CPU owns the llc_id. */
>  		if (per_cpu(sd_llc_id, i) == lid)
> -			return;
> +			return false;
>  	}
>  
>  	__cpumask_clear_cpu(lid, sched_domains_llc_id_allocmask);
> @@ -3064,12 +3141,18 @@ static void __sched_domains_free_llc_id(int cpu)
>  	/* shrink max lid to save memory */
>  	if (max < max_lid)
>  		max_lid = max;
> +	return true;
>  }
>  
>  void sched_domains_free_llc_id(int cpu)
>  {
>  	sched_domains_mutex_lock();
> +#ifdef CONFIG_SCHED_CACHE
> +	if (__sched_domains_free_llc_id(cpu))
> +		rebuild_llc_node_map(max_lid + 1);
> +#else

May I know why llc_to_node depends on CONFIG_SCHED_CACHE? Since llc_id is already
independent of cache-aware scheduling, shouldn't llc_to_node be as well?

thanks,
Chenyu

>  	__sched_domains_free_llc_id(cpu);
> +#endif
>  	sched_domains_mutex_unlock();
>  }
>  
> @@ -3139,6 +3222,10 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
>  		}
>  	}
>  
> +#ifdef CONFIG_SCHED_CACHE
> +	/* The map depends on assigned LLC IDs, not on sd_llc allocations. */
> +	rebuild_llc_node_map(max_lid + 1);
> +#endif
>  	if (WARN_ON(!topology_span_sane(cpu_map)))
>  		goto error;
>  
> -- 
> 2.34.1
> 
> 
