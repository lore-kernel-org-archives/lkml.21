Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757827;
	b=DySZ1LtSZUKHviA1kwuPAId3olNMbhmCOOxqlPLKDXuRot0M7rZaPfXsxAqa6K2TEAs7
	 6VOIrqLB/OR2x4p33rEe+duVjKJrT6fFim/i9TDE/3m8gj6/+za6Bu2X2aZsE8WOm/PeR
	 vrIMOnk/QRB6pUkFhiQ8DSTxnVNEpQ9QS8KkTtq4EWrrRYnWTz8nlilHD3mzkNRqWYSb0
	 YBaOPEUEYxfuo5U4hkdm/0Oy1+w9f2AlkKVZUrO342Z0K4XvZAJG7lq3RA0DGTLaQJ+Ot
	 8iQeKeOGfA/x4SZfIkQtRcjnu7J8l6zWpucM357gx0tph8KbwbCMkLXv9bLI0NEXFxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757827;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=7UNXMZ6BEsIAuo05TJCiEqTym8g6yGbJO+pXs7t0o7M=;
	b=NtBBAQ1/ZlmKZIyqqtklmfuB2pR15ndhVfT5HEtBFCT3ylVWtBqqV3kaRzVkTUF4gj7r
	 WmnjKHwEjDL1GTQ0eUwCnPlk/0CCXv80C+6P7BIQyvsV/D5lNqKDSb3eUeaKXRL4amqmm
	 WTIi+YXfK53q1+KZQkF5HYnBhYYEXYSC3Y54v0vr1VIGtwz6KyB7pwh68AhcysUpL5UDx
	 lh2lPQGUpQFIK4H73l/aS1aI3qMY0TU7hAoU5yatfk5yzhORQXlo3uvhvNqP8iyS6wc3X
	 O4wLjrZgwWvLE1R2At+FDZdbVZLO9QL5ZGCRegQ3upgYElRJdM7Gal7Z7AbYC/95K6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mkEgNAvR;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1147606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1147606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mkEgNAvR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796757827; x=1828293827;
  h=message-id:subject:from:to:date:in-reply-to:references:
   content-transfer-encoding:mime-version;
  bh=QRTVYBgBZOKTzOrfdErv5MxaLuymqDb2xhgp+PIPcHk=;
  b=mkEgNAvRWgfm6Nhy4EkNuqM/+qG+8o8toeMUJouuCe/306bihhoQcXtV
   vkWhqKI0uE1BY8L+aj81GPw9ieaow1LaIYeGn1CMk58z4k8txXTnR8xiQ
   QgCA74jOyebaE+Ir7rZ/0cJymcedaQ/kSknW3SPdPhyNxx8HgvqhuYdEa
   obvnLxC1qawsvSILAPqcXtSq5jZJY/A92Df60ZH9orrlwRGNxCBFoUC5N
   DXIXo+pNpBPhI8b+MavSNJZDhIhwHvvoo5UJzxp+tjfDWh3r7Yr68O0Oa
   pRtBQqOESIq1I1XkSxKPMNitRipzLJ8ZCGE5DoVoeBxTVL2KDZjV/wiC6
   Q==;
X-CSE-ConnectionGUID: UPvp0WFpTdKuusw1tfIQkg==
X-CSE-MsgGUID: eSUGctvjS8ieC4YFyDm9kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="69047"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="69047"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:23:46 -0800
X-CSE-ConnectionGUID: UAnd4/bzTVG7yzvFeOVOAg==
X-CSE-MsgGUID: fatjvAr4R+yJf5imyPcTRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14866721"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:23:46 -0800
Message-ID: <f2978e76686ecb9921ede10e42ce439348480711.camel@linux.intel.com>
Subject: Re: [PATCH v2] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar	
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli	
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,  Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Barry Song <baohua@kernel.org>, Yicong
 Yang	 <yangyicong@hisilicon.com>, "Gautham R. Shenoy"
 <gautham.shenoy@amd.com>, 	linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 11:23:45 -0800
In-Reply-To: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
References: <20261208172817.272007-1-keisuke.nishimura@inria.fr>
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

On Tue, 2026-12-08 at 18:28 +0100, Keisuke Nishimura wrote:
> When two CPUs have the same sd_share_id, the CPUs should share their
> resources. If a CPU has no cluster domain, the id falls back to the
> first CPU in the LLC. This id is only used by cpus_share_resources(),
> whose callers check sched_cluster_active first. The current
> implementation has two issues.
>=20
> First, if a CPU has no cluster domain but there are clusters in the
> same LLC, the id may be the same as that of one of those clusters.
> Consider the situation (CPU 7 is isolated/offline):
>=20
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][------][------]
>   cluster domain        [------][------][------]
>   LLC domain            [--------------------------]
>   sd_share_id (current)  0   0   2   2   4   4   0
>   sd_share_id (patch)    0   0   2   2   4   4   6
>=20
> Second, if the L2 cache of a CPU is shared only by SMT siblings, the CPU
> uses the first CPU in the LLC as sd_share_id, because the cluster domain
> degenerates into the SMT domain. Then, cpus_share_resources() returns
> true for two CPUs that do not share an L2.
> Consider the situation (e.g., Alder Lake):
>=20
>   CPU                    0   1   2   3   4   5   6   7
>   L2 (hardware)         [------][------][--------------]
>   SMT domain            [------][------]
>   cluster domain                        [--------------]
>   LLC domain            [------------------------------]
>   sd_share_id (current)  0   0   0   0   4   4   4   4
>   sd_share_id (patch)    0   0   2   2   4   4   4   4
>=20
> Fix the two issues by using:
>  - the first CPU in the cluster, if available,
>  - the first CPU in the SMT, if available,
>  - its own CPU ID.
>=20
> The ids on non-cluster machines change too, but should not change the
> behavior. This is because cpus_share_resources() is not called there.
>=20
> This issue was found through random testing on QEMU. I used coding
> agents to help write this patch.
>=20
> Fixes: b95303e0aeaf ("sched: Add cpus_share_resources API")
> Suggested-by: Tim Chen <tim.c.chen@linux.intel.com>
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
> For the second issue, this change may affect performance because the
> result of select_idle_sibling() changes. However, I don't have access to
> high-performance machines such as Alder Lake, so I have not tested the
> performance on them.
>=20
> v2:
> - Use the SMT sibling mask for the fallback, as suggested by Tim.
> ---
>  kernel/sched/core.c     |  4 ++--
>  kernel/sched/topology.c | 15 ++++++++-------
>  2 files changed, 10 insertions(+), 9 deletions(-)
>=20
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index ea89471d4743..8eaa79ff6bda 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4098,8 +4098,8 @@ bool cpus_share_cache(int this_cpu, int that_cpu)
>  }
> =20
>  /*
> - * Whether CPUs are share cache resources, which means LLC on non-cluste=
r
> - * machines and LLC tag or L2 on machines with clusters.
> + * Whether CPUs are in the same cluster or, without a cluster domain, th=
e
> + * same SMT core.
>   */
>  bool cpus_share_resources(int this_cpu, int that_cpu)
>  {
> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> index 528897a58aff..4acb0b7a941f 100644
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -702,12 +702,11 @@ static void update_top_cache_domain(int cpu)
>  {
>  	struct sched_domain_shared *sds =3D NULL;
>  	struct sched_domain *sd;
> -	int id =3D cpu;
>  	int size =3D 1;
> +	int id;
> =20
>  	sd =3D highest_flag_domain(cpu, SD_SHARE_LLC);
>  	if (sd) {
> -		id =3D cpumask_first(sched_domain_span(sd));
>  		size =3D cpumask_weight(sched_domain_span(sd));
> =20
>  		/* If sd_llc exists, sd_llc_shared should exist too. */
> @@ -720,13 +719,15 @@ static void update_top_cache_domain(int cpu)
>  	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
> =20
>  	sd =3D lowest_flag_domain(cpu, SD_CLUSTER);
> -	if (sd)
> +	if (sd) {
>  		id =3D cpumask_first(sched_domain_span(sd));
> -
> +	} else {
> +		sd =3D rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
> +		id =3D sd ? cpumask_first_and(cpu_smt_mask(cpu), sched_domain_span(sd)=
) : cpu;

If you do the "and" to give different partitions an id that maps
to CPU only in that partition, maybe a comment to mention that.

Though I think this is not really needed.
Practically speaking, even if you put SMTs in a core into
separate partitions, you would not affect the
scheduling behavior if they use the same id.
However, it would be pretty crazy to put SMTs in a core in
separate partitions in the first place.=20

Tim

> +	}
>  	/*
> -	 * This assignment should be placed after the sd_llc_id as
> -	 * we want this id equals to cluster id on cluster machines
> -	 * but equals to LLC id on non-Cluster machines.
> +	 * The first CPU of the cluster domain, or of the SMT domain
> +	 * without one, or the CPU itself.
>  	 */
>  	per_cpu(sd_share_id, cpu) =3D id;
> =20
