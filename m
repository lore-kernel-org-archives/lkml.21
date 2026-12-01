Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.204.27.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132496;
	b=Ltw2R/ExcOcyjcO+/ksUvSohzu8N0TQ00yqHd876JmVNcou1+9jPRDn+ufD497VO5WxX
	 xcsp9AQZK77tsyXtJcp4Xs0RpFVpMN8fPMZKDgthNtyTPCThe3QlhJd84O+P3E0fGNE9z
	 Yr12o/5xuykJvghSvAf3SjzfyLlUMHSR7mX7Jfpv3UgO5mJgpK5HVz9n5BuF8hIEqV8mf
	 W2hsSGaOJH020PJXPsfRl9n3xnA1viFVU/Aa2D1HLpJgtDHiEhEa3Xoh3Q/uOpMjG0YUZ
	 08PvVxgHBsAKdIfVGhK0wzhqvRaWyC8UNlLD8/OqQnB1HUzeW1cMhTIn7ZUV4KgKyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132496;
	h=DMARC-Filter:Received:Received:Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=h9I0SGLtgjC5CvMeVF+jV9xmlUzZXzEfFOp5keVUbQk=;
	b=BQla69LSKbHYsk+zVicn+76A7iS8u3cAXZ3GVP1J9hA9kvPB6Q3Q5fABJl36f/lqssxD
	 24LhRi6LnZ2bA6ssuM8vQJN/V7B/Hl7QvsH312L/OF1aKhEWATXc2n73CJpuwpgudzgrN
	 ne/HVcSoWrODR1EbLgVYEz3sfkJTuXFbB4IZrT3o1hHvi9caya2U9wA7TikjSz4sLqF5f
	 rFS+DHC048gp8t4gJltqjI4mJG23UVM0Z8ywJFdnoZdFgnQD3K/WtpdxBj/yJjS5cIusc
	 W1kk7ssNffv/yY8s3UAg5XcgUGx1Enc4vzeLkg4KPVFzSx3NBYu9hQ6QCAizoOGX/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hygon.cn;
	spf=pass smtp.mailfrom=hygon.cn;
	arc=none smtp.remote-ip=101.204.27.37
Received: from spam01.hygon.cn (unknown [101.204.27.37])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 93F6F606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F6F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hygon.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hygon.cn
Received: from maildlp1.hygon.cn (unknown [127.0.0.1])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jf29F1cKgzVhfS;
	Tue,  1 Dec 2026 21:41:21 +0800 (CST)
Received: from maildlp1.hygon.cn (unknown [172.23.18.60])
	by spam01.hygon.cn (Postfix) with ESMTP id 4jf29B6MqgzVhfS;
	Tue,  1 Dec 2026 21:41:18 +0800 (CST)
Received: from cncheex06.Hygon.cn (unknown [172.23.18.116])
	by maildlp1.hygon.cn (Postfix) with ESMTPS id 55CD11663;
	Tue,  1 Dec 2026 21:41:13 +0800 (CST)
Received: from cncheex04.Hygon.cn (172.23.18.114) by cncheex06.Hygon.cn
 (172.23.18.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1544.36; Tue, 1 Dec
 2026 21:41:18 +0800
Received: from cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d]) by
 cncheex04.Hygon.cn ([fe80::1b6f:6c58:58a4:430d%10]) with mapi id
 15.02.1544.036; Tue, 1 Dec 2026 21:41:18 +0800
From: Jianyong Wu <wujianyong@hygon.cn>
To: Chen Yu <chen.yu@linux.dev>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Chen Yu <yu.c.chen@intel.com>, Tim Chen
	<tim.c.chen@linux.intel.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Shrikanth Hegde
	<sshegde@linux.ibm.com>, "Phil Auld" <pauld@redhat.com>, Andrew Morton
	<akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>,
	"maddy@linux.ibm.com" <maddy@linux.ibm.com>, Michael Ellerman
	<mpe@ellerman.id.au>, "ljs@kernel.org" <ljs@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-mm@kvack.org" <linux-mm@kvack.org>, "jianyong.wu@outlook.com"
	<jianyong.wu@outlook.com>, Yuan Zhong <zhongyuan@hygon.cn>, Huangsj
	<huangsj@hygon.cn>, Fengyu Wang <wangfengyu@hygon.cn>, Zhiwei Ying
	<yingzhiwei@hygon.cn>
Subject: RE: [RFC PATCH v3 01/17] sched/topology: Add llc_to_node() to
 translate LLC ID to NUMA node
Thread-Topic: [RFC PATCH v3 01/17] sched/topology: Add llc_to_node() to
 translate LLC ID to NUMA node
Thread-Index: AQHdZ0z3MZcbWGq90k6DQlvNOuR0ybdE1zSAgAODEFA=
Date: Tue, 1 Dec 2026 13:41:18 +0000
Message-ID: <0a4881a717524940bdabcadb95c05924@hygon.cn>
References: <20261029022036.4002331-1-wujianyong@hygon.cn>
 <20261029022036.4002331-2-wujianyong@hygon.cn> <awxEEYOuwrX-3FQf@three-body>
In-Reply-To: <awxEEYOuwrX-3FQf@three-body>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Chenyu,

Thanks for the review.

> -----Original Message-----
> From: Chen Yu <chen.yu@linux.dev>
> Sent: Sunday, November 29, 2026 11:26 PM
> To: Jianyong Wu <wujianyong@hygon.cn>
> Cc: Ingo Molnar <mingo@redhat.com>; Peter Zijlstra
> <peterz@infradead.org>; Juri Lelli <juri.lelli@redhat.com>; Vincent Guitt=
ot
> <vincent.guittot@linaro.org>; Chen Yu <yu.c.chen@intel.com>; Tim Chen
> <tim.c.chen@linux.intel.com>; Dietmar Eggemann
> <dietmar.eggemann@arm.com>; Steven Rostedt <rostedt@goodmis.org>;
> Ben Segall <bsegall@google.com>; Mel Gorman <mgorman@suse.de>;
> Valentin Schneider <vschneid@redhat.com>; K Prateek Nayak
> <kprateek.nayak@amd.com>; Shrikanth Hegde <sshegde@linux.ibm.com>;
> Phil Auld <pauld@redhat.com>; Andrew Morton
> <akpm@linux-foundation.org>; David Hildenbrand <david@kernel.org>;
> maddy@linux.ibm.com; Michael Ellerman <mpe@ellerman.id.au>;
> ljs@kernel.org; linux-kernel@vger.kernel.org; linux-mm@kvack.org;
> jianyong.wu@outlook.com; Yuan Zhong <zhongyuan@hygon.cn>; Huangsj
> <huangsj@hygon.cn>; Fengyu Wang <wangfengyu@hygon.cn>; Zhiwei Ying
> <yingzhiwei@hygon.cn>
> Subject: Re: [RFC PATCH v3 01/17] sched/topology: Add llc_to_node() to
> translate LLC ID to NUMA node
>=20
> On Thu, Oct 29, 2026 at 10:20:19AM +0800, Jianyong Wu wrote:
> >
> > Building LLC affinity sequences requires knowing which NUMA node each
> > LLC belongs to. Add a per-LLC-ID NUMA-node map derived from possible
> > CPUs that currently hold an LLC ID, and expose it to the scheduler
> > through llc_to_node(). Unassigned IDs return NUMA_NO_NODE.
> >
> > Signed-off-by: Jianyong Wu <wujianyong@hygon.cn>
> > ---
> >  kernel/sched/sched.h    |  1 +
> >  kernel/sched/topology.c | 93
> +++++++++++++++++++++++++++++++++++++++--
> >  2 files changed, 91 insertions(+), 3 deletions(-)
> >
> > diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> > index 56acf502ba26..4ee223416012 100644
> > --- a/kernel/sched/sched.h
> > +++ b/kernel/sched/sched.h
> > @@ -4107,6 +4107,7 @@ static inline bool sched_cache_enabled(void)
> >  }
> >
> >  extern void sched_cache_active_set(void);
> > +extern int llc_to_node(int llc);
> >
> >  #endif
> >
> > diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> > index 622e2e01974c..18171d2338fe 100644
> > --- a/kernel/sched/topology.c
> > +++ b/kernel/sched/topology.c
> > @@ -685,6 +685,24 @@ DEFINE_PER_CPU(struct sched_domain __rcu *,
> sd_asym_cpucapacity);
> >  DEFINE_STATIC_KEY_FALSE(sched_asym_cpucapacity);
> >  DEFINE_STATIC_KEY_FALSE(sched_cluster_active);
> >
> > +#ifdef CONFIG_SCHED_CACHE
> > +/*
> > + * LLC id to NUMA node map. The number of entries lives inside the
> > + * RCU-protected allocation so that a reader bound-checks against the
> > + * length of the very map it dereferenced. max_lid is updated by
> > + * __sched_domains_alloc_llc_id() well before rebuild_llc_node_map()
> > + * installs the matching map, so it must not be used as the bound.
> > + */
> > +struct llc_node_map {
> > +	int nr_llc;
> > +	int node[];
> > +};
> > +
> > +static struct llc_node_map __rcu *llc_to_node_map;
> > +static void rebuild_llc_node_map(int size);
> > +
> > +#endif
> > +
> >  static void update_top_cache_domain(int cpu)
> >  {
> >  	struct sched_domain_shared *sds =3D NULL;
> > @@ -856,6 +874,64 @@ DEFINE_STATIC_KEY_FALSE(sched_cache_active);
> >  /* user wants cache aware scheduling [0 or 1] */
> >  int sysctl_sched_cache_user =3D 1;
> >
> > +int llc_to_node(int llc)
> > +{
> > +	struct llc_node_map *map;
> > +	int node =3D -1;
> > +
> > +	rcu_read_lock();
> > +	map =3D rcu_dereference(llc_to_node_map);
> > +	if (map && llc >=3D 0 && llc < map->nr_llc)
> > +		node =3D map->node[llc];
> > +	rcu_read_unlock();
> > +
> > +	return node;
> > +}
> > +
>=20
> How about allocate llc_node =3D kmalloc_array(n, sizeof(*llc_node),
> GFP_KERNEL); near
> sched_domains_llc_id_allocmask() in sched_init_domains()? In this way,
> we don't need
> to reallocate the map array. We just update the llc_to_node_map[] values
> (either NUMA_NO_NODE
> or the new llc_id) of the CPUs when the llc_id changes for that LLC domai=
n,
> and we don't have
> to update all the values in llc_to_node_map[]?
>

Agreed. Preallocating the map is better. Since later patches extend
this rebuild helper to maintain other information, I'll separate
the LLC-to-node mapping from that logic.
=20
> > +static void rebuild_llc_node_map(int size)
> > +{
> > +	struct llc_node_map *new_map, *old_map;
> > +	int cpu, llc, node;
> > +
> > +	lockdep_assert_held(&sched_domains_mutex);
> > +	if (size <=3D 0)
> > +		goto fail;
> > +
> > +	new_map =3D kzalloc(struct_size(new_map, node, size), GFP_KERNEL);
> > +	if (!new_map)
> > +		goto fail;
> > +
> > +	new_map->nr_llc =3D size;
> > +	for (llc =3D 0; llc < size; llc++)
> > +		new_map->node[llc] =3D NUMA_NO_NODE;
> > +
> > +	/*
> > +	 * for_each_possible_cpu() revisits the same LLC non-consecutively
> > +	 * under SMT (each node's LLCs are walked once per thread), so
> > +	 * dedup by populated node entries, not by comparing against the
> > +	 * immediately preceding CPU's llc.
> > +	 */
> > +	for_each_possible_cpu(cpu) {
> > +		llc =3D per_cpu(sd_llc_id, cpu);
> > +		if (llc < 0 || llc >=3D size || new_map->node[llc] >=3D 0)
>=20
> new_map->node[llc] !=3D NUMA_NO_NODE ?
>=20

Agreed, though this check will no longer be needed with the
preallocation approach.

> > +			continue;
> > +		node =3D cpu_to_node(cpu);
> > +		if (node >=3D 0 && node < nr_node_ids && node_possible(node))
>=20
> I thought node !=3D NUMA_NO_NODE should be enough, why check node <
> nr_node_ids and
> node_possible(node)?
>

Agreed. The additional checks are unnecessary here.
I'll simplify this to node !=3D NUMA_NO_NODE.
=20
> > +			new_map->node[llc] =3D node;
> > +	}
> > +
> > +publish:
> > +	old_map =3D rcu_dereference_protected(llc_to_node_map,
> > +					    lockdep_is_held(&sched_domains_mutex));
> > +	rcu_assign_pointer(llc_to_node_map, new_map);
> > +	kfree_rcu_mightsleep(old_map);
> > +	return;
> > +
> > +fail:
> > +	new_map =3D NULL;
> > +	goto publish;
>=20
> If new_map allocation failed, can we still use the old llc_to_node_map?
>=20

With the preallocation approach, this runtime allocation failure
path will go away.

> > +}
> > +
> >  /*
> >   * Get the effective LLC size in bytes that @cpu's bottom
> sched_domain
> >   * can use. A CPU within a cpuset partition can only use a proportion
> > @@ -3040,7 +3116,8 @@ static int __sched_domains_alloc_llc_id(void)
> >  	return lid;
> >  }
> >
> > -static void __sched_domains_free_llc_id(int cpu)
> > +/* Return true only when the last CPU releases the LLC ID. */
> > +static bool __sched_domains_free_llc_id(int cpu)
> >  {
> >  	int i, lid, max;
> >
> > @@ -3048,14 +3125,14 @@ static void __sched_domains_free_llc_id(int
> cpu)
> >
> >  	lid =3D per_cpu(sd_llc_id, cpu);
> >  	if (lid =3D=3D -1 || lid >=3D nr_cpu_ids)
> > -		return;
> > +		return false;
> >
> >  	per_cpu(sd_llc_id, cpu) =3D -1;
> >
> >  	for_each_cpu(i, llc_mask(cpu)) {
> >  		/* An online CPU owns the llc_id. */
> >  		if (per_cpu(sd_llc_id, i) =3D=3D lid)
> > -			return;
> > +			return false;
> >  	}
> >
> >  	__cpumask_clear_cpu(lid, sched_domains_llc_id_allocmask);
> > @@ -3064,12 +3141,18 @@ static void __sched_domains_free_llc_id(int
> cpu)
> >  	/* shrink max lid to save memory */
> >  	if (max < max_lid)
> >  		max_lid =3D max;
> > +	return true;
> >  }
> >
> >  void sched_domains_free_llc_id(int cpu)
> >  {
> >  	sched_domains_mutex_lock();
> > +#ifdef CONFIG_SCHED_CACHE
> > +	if (__sched_domains_free_llc_id(cpu))
> > +		rebuild_llc_node_map(max_lid + 1);
> > +#else
>=20
> May I know why llc_to_node depends on CONFIG_SCHED_CACHE? Since
> llc_id is already
> independent of cache-aware scheduling, shouldn't llc_to_node be as well?
>

I put it under CONFIG_SCHED_CACHE because its current users are part of
cache-aware scheduling. But I agree that the mapping belongs with the
LLC ID infrastructure. I'll remove this dependency in the next version.

Thanks
Jianyong
=20
> thanks,
> Chenyu
>=20
> >  	__sched_domains_free_llc_id(cpu);
> > +#endif
> >  	sched_domains_mutex_unlock();
> >  }
> >
> > @@ -3139,6 +3222,10 @@ build_sched_domains(const struct cpumask
> *cpu_map, struct sched_domain_attr *att
> >  		}
> >  	}
> >
> > +#ifdef CONFIG_SCHED_CACHE
> > +	/* The map depends on assigned LLC IDs, not on sd_llc allocations. */
> > +	rebuild_llc_node_map(max_lid + 1);
> > +#endif
> >  	if (WARN_ON(!topology_span_sane(cpu_map)))
> >  		goto error;
> >
> > --
> > 2.34.1
> >
> >


