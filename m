Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935905;
	b=p0OdUFijl0/OrsZM8ygLZO4P5brImnfKugM17eZQE6D7HezwH6zNio8R7EwMnS4gyTuo
	 wjT6Q0daD+3yScrAxzPZbmOZq4GSPKrVRNvFO8DD6Eu7/4bf6ZAulqW3uCZvcv2QJ+VDq
	 +jbI49QwEEcWC9RZ8GnOZkTWj/wDKo7xQzDHViITYbgIw6a/yL1EK3Fxs1J7qZVwxm9+r
	 0Y8jXBtzHK+SlMV7SKxXSsy8ko+gsL7E17WBlQcuL/O9iaBdoOnuakvIsmbfNDPqIGo1i
	 r+0EBadMh12jDDFUify5hXEpH9YyZU20+l8vX0eHuOGPFGFdUVdBxEedWZesWQ3FwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=9JYcwM08nrYFpvPZB2oQpHxg59hBxOg+Q/3ZYS3ufn4=;
	b=L1xp6Rv3DkhJzjT4hUahPHj8zVailgy+8UtXBl/l+hdPu9nJMHOKXnBIKfzUDra6x71H
	 KugYUXMqC390fbXvCi0aABafgZOQELI0tm1769eCSeNWdVzTzRFhO+Jx3MgS9LBLuSfp1
	 CfGvxxs8f6Iheymuve5Xa151OezwHnH1U3UM92cUK5gf3vcsXEJo+6ig3HPQe/NnossqG
	 Yma6flP9M49edSVwWatpwNDYFE7tTo/mAINWWni8Lj3Sjc68IOqmdo3WjpPa3NvrqdyaV
	 gTeAsPe5MGHINSnH/DAV5eN7mbaXYq78arkOh8+b7L2d/FDQZ5BmNFCBN5xBrnl5g0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJkta2KX;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0F0606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OJkta2KX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796935905; x=1828471905;
  h=message-id:subject:from:to:date:in-reply-to:references:
   content-transfer-encoding:mime-version;
  bh=+VaoJ/WCyIezlRSTGerOm1H5f2gqwpzIdUGF76vd27k=;
  b=OJkta2KXGihfSb3UYO2rHQXa4N20bsH2DGiV7FJRDh90TWcgVturWCm2
   VPAv1HTPs9neytP0HiUi8t0GroeM+B7lDWcOqhBq0m7R8JqHZ6lSLTFSF
   qUY+8YTnOqTQepUafBfI1Ye9YOgjeqUzvWXPU4Kv+goU+UcApz25KU31H
   pgFe+szqvLvn0vI2Awc6np3LbS4QgvZ+jYVDXtvC5EYCwo1GqCGgwlw8s
   MDOBlrK8X/QyxkZKFR3Cn+sFlf6s/HM8WoB6zfrW7JiVnKw9yRUoqeDVb
   /7Sf8UCByrOfTIg29Lo3K+d3UHe2ov8JtwVG2NvHK3+hdVt4ZEjNUdcw1
   Q==;
X-CSE-ConnectionGUID: W0Gag7A6RAenh8AoMLz5Ww==
X-CSE-MsgGUID: NIply/YkQXGlmwyoFCy/SA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="98485"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="98485"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:51:44 -0800
X-CSE-ConnectionGUID: 8vcJ9fL1RKew8Dmg7/Ly6g==
X-CSE-MsgGUID: yZcwQ13USsSKevnu6sUn9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15799642"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:51:43 -0800
Message-ID: <18ae59995c5c22b1751c639401ad3d19bdc5b682.camel@linux.intel.com>
Subject: Re: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Valentin Schneider <vschneid@redhat.com>, Keisuke Nishimura	
 <keisuke.nishimura@inria.fr>, Ingo Molnar <mingo@redhat.com>, Peter
 Zijlstra	 <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot	 <vincent.guittot@linaro.org>, Dietmar Eggemann
 <dietmar.eggemann@arm.com>,  Steven Rostedt <rostedt@goodmis.org>, Ben
 Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, K Prateek Nayak
 <kprateek.nayak@amd.com>, Barry Song <baohua@kernel.org>, Yicong Yang	
 <yangyicong@hisilicon.com>, "Gautham R. Shenoy" <gautham.shenoy@amd.com>, 
	linux-kernel@vger.kernel.org
Date: Thu, 10 Dec 2026 12:51:42 -0800
In-Reply-To: <xhsmhik12nm2l.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
References: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
	 <xhsmhik12nm2l.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.1 (3.58.1-1.fc43) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-09 at 23:09 +0100, Valentin Schneider wrote:
> On 08/12/26 18:28, Keisuke Nishimura wrote:
> > @@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
> >       rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
> >=20
> >       sd =3D lowest_flag_domain(cpu, SD_CLUSTER);
> > -	if (sd)
> > +	if (sd) {
> >               id =3D cpumask_first(sched_domain_span(sd));
> > -
> > +	} else {
> > +		sd =3D rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
> > +		id =3D sd ? cpumask_first_and(cpu_smt_mask(cpu), sched_domain_span(s=
d)) : cpu;
> > +	}
>=20
> That works, but it really shows that we want this be a transitive-down
> property of the CLUSTER level, which I think pre-degeneration processing
> handles better - I know, I know; but I went and wrote it and I think it
> expresses the requirements of cpus_share_cache() better. What do you thin=
k?
> (blatantly untested)
>=20
> ---
>=20
> diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
> index c6337416d03d7..3dabdafe44817 100644
> --- a/kernel/sched/sched.h
> +++ b/kernel/sched/sched.h
> @@ -2247,6 +2247,9 @@ queue_balance_callback(struct rq *rq,
>  #define rcu_dereference_sched_domain(p) \
>  	rcu_dereference_all_check((p), lockdep_is_held(&sched_domains_mutex))
> =20
> +#define __for_each_domain(start_sd, tmp_sd) \
> +	for (tmp_sd =3D start_sd; tmp_sd; tmp_sd =3D tmp_sd->parent)
> +
>  /*
>   * The domain tree (rq->sd) is protected by RCU's quiescent state transi=
tion.
>   * See destroy_sched_domains: call_rcu for details.
> @@ -2254,9 +2257,8 @@ queue_balance_callback(struct rq *rq,
>   * The domain tree of any CPU may only be accessed from within
>   * preempt-disabled sections.
>   */
> -#define for_each_domain(cpu, __sd) \
> -	for (__sd =3D rcu_dereference_sched_domain(cpu_rq(cpu)->sd); \
> -			__sd; __sd =3D __sd->parent)
> +#define for_each_domain(cpu, tmp_sd) \
> +	__for_each_domain(rcu_dereference_sched_domain(cpu_rq(cpu)->sd), tmp_sd=
)
> =20
>  /* A mask of all the SD flags that have the SDF_SHARED_CHILD metaflag */
>  #define SD_FLAG(name, mflags) (name * !!((mflags) & SDF_SHARED_CHILD)) |
> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> index 6b9f8292f6418..504bb7fc569d3 100644
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -702,14 +702,11 @@ static void update_top_cache_domain(int cpu)
>  {
>  	struct sched_domain_shared *sds =3D NULL;
>  	struct sched_domain *sd;
> -	int id =3D cpu;
>  	int size =3D 1;
> =20
>  	sd =3D highest_flag_domain(cpu, SD_SHARE_LLC);
>  	if (sd) {
> -		id =3D cpumask_first(sched_domain_span(sd));
>  		size =3D cpumask_weight(sched_domain_span(sd));
> -
>  		/* If sd_llc exists, sd_llc_shared should exist too. */
>  		WARN_ON_ONCE(!sd->shared);
>  		sds =3D sd->shared;
> @@ -719,17 +716,6 @@ static void update_top_cache_domain(int cpu)
>  	per_cpu(sd_llc_size, cpu) =3D size;
>  	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
> =20
> -	sd =3D lowest_flag_domain(cpu, SD_CLUSTER);
> -	if (sd)
> -		id =3D cpumask_first(sched_domain_span(sd));
> -
> -	/*
> -	 * This assignment should be placed after the sd_llc_id as
> -	 * we want this id equals to cluster id on cluster machines
> -	 * but equals to LLC id on non-Cluster machines.
> -	 */
> -	per_cpu(sd_share_id, cpu) =3D id;
> -
>  	sd =3D lowest_flag_domain(cpu, SD_NUMA);
>  	rcu_assign_pointer(per_cpu(sd_numa, cpu), sd);
> =20
> @@ -761,6 +747,24 @@ cpu_attach_domain(struct sched_domain *sd, struct ro=
ot_domain *rd, int cpu)
>  	struct rq *rq =3D cpu_rq(cpu);
>  	struct sched_domain *tmp;
> =20
> +	/*
> +	 * SD_CLUSTER represents real underlying hardware properties, but may
> +	 * be degenerated out due to hotplug or topology layouts, e.g. SMT and
> +	 * CLUSTER spans are the same so CLUSTER gets degenerated.
> +	 *
> +	 * keeping CLUSTER domains alive in such cases doesn't make sense, but
> +	 * they still carry relevant information for cpus_share_resources(), so
> +	 * record that before degeneration.
> +	 */
> +	if (static_branch_unlikely(&sched_cluster_active)) {

Valentin,

Taking the id from CLUSTER span before degeneration is nice.

However, from my reading of the code, sched_cluster_active is not yet
set here.  build_sched_domains() increments it only after its
cpu_attach_domain() loop, and detach_destroy_domains() drops it before
a rebuild.  So with a single root domain sd_share_id is never written,
stays 0 on all CPUs, and cpus_share_resources() is true for any two
CPUs once the key is on.

> +		__for_each_domain(sd, tmp) {
> +			if (tmp->flags & SD_CLUSTER) {
> +				per_cpu(sd_share_id, cpu) =3D cpumask_first(sched_domain_span(tmp));

The id is also left stale when there is no CLUSTER level.  That happens
when the whole root domain is a single SMT core, as
build_sched_domains() stops at the first level whose span equals
cpu_map, and when sd is NULL in detach_destroy_domains().  So we may
need a default: the first CPU of the sd span, or the CPU itself when
sd is NULL.

Thanks.

Tim


> +				break;
> +			}
> +		}
> +	}
> +
>  	/* Remove the sched domains which do not contribute to scheduling. */
>  	for (tmp =3D sd; tmp; ) {
>  		struct sched_domain *parent =3D tmp->parent;
>=20
