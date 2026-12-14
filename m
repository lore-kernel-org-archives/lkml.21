Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274779;
	b=TCVQPJB8ElMUWUslh6bghVmZcQVxcO40e1LMJYeNl5uf5tjKboIY8DgWV03oP2GZJaw4
	 gMFi/C2C7iBNKA8ttFLwYBrVUVUuGXCeIXTb3Uto1CSXLrKFCO35tfNuACO5XHxsviprg
	 x9bqyyhod1B7MxYV5QH/QrywRhNYb9sPg0dACNEyyzfttRGVN8BxDgYUdulD5rtbyUMcd
	 FN0hl51UxnfMjtC/8gjaOUZy2xKQqBgbTjvAdMfH6Y0aIUPtwrPLiqiVX8UOlIrP0DBY5
	 qSUNOq11J/uwK9QzJnIripEs89hEmTz1DmOoA3EteMmbdviL1+DGNSX72yLnfPvBPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=/0EiXUQGcDJmcPdg2FCjwHn8yLNscbRqjGTdsIODzo4=;
	b=QTZqktqwBgMXX10VRTF0szzow8QTOaoOu8LpMd2TsOnWlFddH4RwmLC0TR3r7SRG6IZw
	 cmmq73GSN+Q3Ac4flnQIPm33Q7LEpExR29pA6qkzWxFyP5JRP576XvGsrLmZszNutebaK
	 aDF5gNqT8aazAzP6dlnYjWfTNwcFbWrmpLkKyB1wQdPa2Mi5+corrCu+bc/eZRZ3txYoZ
	 xpOVIJS+fSM+mPGsQUsT3TX0lsAN64BtnOxLmss+syzyERDcvpwV9ZLuCGpJqO7AMw5tM
	 bV45KzN9KZgy3T/1hSTJHtK/GI/cCDOwTYqrbgMrHtifmQjwfoNrkymRgB7NCNbFtKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmNVkCn2;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4F2606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hmNVkCn2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797274779; x=1828810779;
  h=message-id:subject:from:to:date:in-reply-to:references:
   content-transfer-encoding:mime-version;
  bh=/0EiXUQGcDJmcPdg2FCjwHn8yLNscbRqjGTdsIODzo4=;
  b=hmNVkCn2KjwzwKPpSzRBKUL2hbs4KQHunGH5lVjaxYXHU2GWACTwqQXv
   K3BdqPJWJteQCKG1Duf+RshNmL/bqeia40YREeT0vhCkRB4BPwITXxhjl
   aiZN1jsIn7Q7fdU160az/Z46uJKsBaCplVmKNcCeAEbHhxs9rIjIRhpYO
   UGN4jEJCBLOjmrxycFNcXyFS2VT7AVN35sg8BPDpnUhlhHHdClZ2a/FSz
   JStNQ8TPI1LxSiyvI/kZH9FdfLeRDVFnzRvzK60emX0ae8stPR1IL60O3
   LXW/ThMjmejOG7RqkmV8adOV+bE2NNdj2kGJinFJeQKs4JG5tr7AqUqgd
   Q==;
X-CSE-ConnectionGUID: WNGG70s/R6u+7jWRQhlnLA==
X-CSE-MsgGUID: UwW3e4gySGWrOy/y+fxVKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6326423"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6326423"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:59:38 -0800
X-CSE-ConnectionGUID: 7TFx1FFLSSSY/cdlbSnZ2A==
X-CSE-MsgGUID: 3/7upxRZSs6QBHiC06umfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16920277"
Received: from schen9-mobl4.amr.corp.intel.com (HELO [10.125.109.245]) ([10.125.109.245])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 10:59:37 -0800
Message-ID: <cbc1c5a4ffeda24d007d2af2b5c7761bd6a7c86f.camel@linux.intel.com>
Subject: Re: [PATCH v3] sched/topology: Fix sd_share_id of CPUs without a
 cluster domain
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>, Ingo Molnar	
 <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli	
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,  Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, "Gautham R. Shenoy"
 <gautham.shenoy@amd.com>,  Yicong Yang <yangyicong@hisilicon.com>, Barry
 Song <baohua@kernel.org>, linux-kernel@vger.kernel.org
Date: Mon, 14 Dec 2026 10:59:37 -0800
In-Reply-To: <20261214164220.533352-1-keisuke.nishimura@inria.fr>
References: <20261214164220.533352-1-keisuke.nishimura@inria.fr>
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

On Mon, 2026-12-14 at 17:42 +0100, Keisuke Nishimura wrote:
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


Reviewed-by: Tim Chen <tim.c.chen@linux.intel.com>

Thanks.

Tim

> ---
> For the second issue, this change may affect performance because the
> result of select_idle_sibling() changes. However, I don't have access to
> high-performance machines such as Alder Lake, so I have not tested the
> performance on them.
>=20
> v2:
> - Use the SMT sibling mask for the fallback, as suggested by Tim.
>=20
> v3:
> - Document why the SMT fallback is limited to the base domain's span.
> ---
>  kernel/sched/core.c     |  4 ++--
>  kernel/sched/topology.c | 20 +++++++++++++-------
>  2 files changed, 15 insertions(+), 9 deletions(-)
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
> index 528897a58aff..7f5f2fdd392f 100644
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
> @@ -720,13 +719,20 @@ static void update_top_cache_domain(int cpu)
>  	rcu_assign_pointer(per_cpu(sd_llc_shared, cpu), sds);
> =20
>  	sd =3D lowest_flag_domain(cpu, SD_CLUSTER);
> -	if (sd)
> +	if (sd) {
>  		id =3D cpumask_first(sched_domain_span(sd));
> -
> +	} else {
> +		sd =3D rcu_dereference_sched_domain(cpu_rq(cpu)->sd);
> +		/*
> +		 * Use the span of the base domain (rq->sd) to keep the
> +		 * fallback ID within this CPU's sched domain partition
> +		 * when SMT siblings are split across partitions.
> +		 */
> +		id =3D sd ? cpumask_first_and(cpu_smt_mask(cpu), sched_domain_span(sd)=
) : cpu;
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
