Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763330;
	b=0wTYsOaRZ+bao9BpmizQqCgO5AyC5KkokpB154P1Xv0dq/oUQyTnZZtcgCrW6mnCPaNE
	 USjerASTBhxzNMCMN8ZcVcpcyvgwqWAiDiHa2M2JnVrjhen1BBborSwvgrAiPGbOLuwyj
	 wIybLoM2w3njLmZvY4aYsKSjVy54oz/9w7SAX2y2ErEFnfjfKsnrM4zC7bnR3El8fOAsT
	 x+fRSsxQbo13eL2/GAEEQB5ZvSr6efHe6R+C2kZmK8BB5BDRyb+wPhpT8wMMvTkADEcPY
	 tVNlAnPfebmrN13rI3c7orDXoQ75chLwseUyiIvxBiQjjolbGsq7LZhTHgJU9KCm2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763330;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=nAf5ozirVeyk5YgzhMEBC8ZgpX9/lCDYyfe15J9BEB8=;
	b=JEXp824RFV4lYJZroICc+M/NHJm9wdnRmzttHpquVV5f+k9BRv0u4z2kjRmMDeh0q3JP
	 UlslowXn1ye3PKyyt+LnW+DkoFl4Hj88NkZFn7B0oqFsl4pqhsm6vVIhpkygt3+Gd0RNG
	 nVRJYfDbeosysNZnkHXeK7HyqGaplZuqcJ7uaVd+7odZ0sowJgNK9sIih7emWegEOSmRh
	 rfNtrFlvt/acq6lS5EGYlX1soRbKB7hO8FDpGvspxRAkwBeuZnbL6CC4tGmANZ3SoqLBY
	 cZ2kKiH4fgOkWVHyyxUIKLOzubYVY9L54JJYXSMTktpcQJwmAHwZZDTQ2KKND0Ea9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+YCk0Iq;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C90606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C90606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c+YCk0Iq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796763329; x=1828299329;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=hltfq1G0qG/V5barrTBkXnmwdBsuypXIubhgZ2NrfDY=;
  b=c+YCk0IqugozYAtgTG3Ff0pnnmVg9ZYXeMis4sV+dbBKX91AJCE+NKwv
   +9ib2xAKHfMul1Cjl4FQHxXil4QJwfqLKyyqVOjU3ZoFlZu3cp1pkef8e
   hzWukXlJFXCWTtNXQ5OhBuTCBSddagMGsZEVUTvd3RWV60YlKUTbBfMub
   Uvb7yHzYXmWHDQM3w36k7tXNEsLAJmqeBZ0ki8l+TJbHb2/DXpuuPW/XJ
   iUF7YeHjmtzd1bcqquFAjzY2uy/ALGKgQ4svmRsG0zXc+e8cm5s8YklCH
   dQTHyyS25wPvDBuI18HAG13qsetktdI8LZWm88q3XG82ODWnLghCcbMC6
   w==;
X-CSE-ConnectionGUID: Gfut0rZETjmavnSetHc1zg==
X-CSE-MsgGUID: rOXJGQ04Tw+wD9KiubW7/w==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="270926"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="270926"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:55:25 -0800
X-CSE-ConnectionGUID: 2SSkd9PsRD+x+zFuE1AnAw==
X-CSE-MsgGUID: bGmovtVHQe+AbDgTwt2JaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16706803"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 12:55:24 -0800
Message-ID: <f7fd7b71bb878963fb69438ca40c581ed5ad37a2.camel@linux.intel.com>
Subject: Re: [PATCH] sched/cache: Update nr_running_avg before testing it in
 task_cache_work()
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Chen Yu <yu.c.chen@intel.com>
Cc: Hang Zhengyang <hang.zhengyang1010@gmail.com>, Peter Zijlstra	
 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Juri Lelli	
 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,  Mel Gorman
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Chen Yu <chen.yu@linux.dev>, Luo Gengkun	
 <luogengkun2@huawei.com>, linux-kernel@vger.kernel.org
Date: Tue, 08 Dec 2026 12:55:23 -0800
In-Reply-To: <axfzEOxnMAQkTdNs@chenyu-dev>
References: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
	 <49399d692c29849e7ebbd6f7ad62b2998a3d1ce1.camel@linux.intel.com>
	 <axfzEOxnMAQkTdNs@chenyu-dev>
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

On Tue, 2026-12-08 at 20:07 +0800, Chen Yu wrote:
> Hi Tim, Zhengyang,
>=20
> On Mon, Dec 07, 2026 at 03:52:49PM -0800, Tim Chen wrote:
> > On Thu, 2026-12-03 at 15:37 +0800, Hang Zhengyang wrote:
> > > task_cache_work() returns early when invalid_llc_nr() is true, and it
> > > updates grp->nr_running_avg only at its end. invalid_llc_nr() also te=
sts
> > > that average, so once a burst of threads pushes it over the LLC limit=
,
> > > it is never updated again. The process then loses cache-aware
> > > scheduling until it execs or llc_aggr_tolerance is raised, even after
> > > it goes back to a few threads.
> > >=20
> > > The early return is meant for single-threaded processes. Split
> > > invalid_llc_nr() into llc_single_threaded() and exceed_llc_nr(). Retu=
rn
> > > early only for a single thread, a zero llc_aggr_tolerance or
> > > exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
> > > updated the average.
> > >=20
> > > Processes over the limit now scan every epoch, and the limit is teste=
d
> > > with the current epoch included.
> >=20
> > I have also noticed this bug earlier, haven't sent out the patch to fix=
 it.
> > Thanks for the reminder. This is my version that's a bit simpler.
> >=20
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 5770ae37d1dc..6fcf2ebfbb51 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -2018,8 +2018,8 @@ static void task_cache_work(struct callback_head =
*work)
> >                 return;
> > =20
> >         curr_cpu =3D task_cpu(p);
> > -       if (invalid_llc_nr(grp, p, curr_cpu) ||
> > -           exceed_llc_capacity(grp, curr_cpu)) {
>=20
> I wonder if we should keep exceed_llc_capacity() as a fast path here?
> If the footprint exceeds the limit, we don't need to scan the CPUs for
> active threads.
>=20
> > +       /* Nothing to aggregate for a single thread, and no scan to pay=
 for. */
> > +       if (get_nr_threads(p) <=3D 1) {
> >                 if (READ_ONCE(grp->cpu) !=3D -1)
> >                         WRITE_ONCE(grp->cpu, -1);
> > =20
> > @@ -2089,6 +2089,20 @@ static void task_cache_work(struct callback_head=
 *work)
> >                 }
> >         }
> > =20
> > +       /*
> > +        * Update nr_running_avg before invalid_llc_nr() reads it, so a=
 group
> > +        * that was once too wide can regain its preferred LLC when it =
shrinks.
> > +        */
> > +       update_avg_scale(&grp->nr_running_avg, nr_running);
> > +
> > +       if (invalid_llc_nr(grp, p, curr_cpu) ||
>=20
> invalid_llc_nr() has a get_nr_threads() check, and that check has already=
 been done
> before. Maybe avoid the duplicate check like Zhengyang did?
>=20


After putting this back, probably will end up with similar form
as Zhengyang's patch. I'll just add some minor comments to
Zhengyang's pach and proceed from there.

Tim



> This change looks good to me, especially after Gengkun's visit_cpu
> optimization was merged into tip. I can do some testing on this
> to see if this has any impact.
>=20
> thanks,
> Chenyu=20
>=20
>=20
> > +           exceed_llc_capacity(grp, curr_cpu)) {
> > +               if (READ_ONCE(grp->cpu) !=3D -1)
> > +                       WRITE_ONCE(grp->cpu, -1);
> > +
> > +               return;
> > +       }
> > +
> >         if (m_a_occ > (2 * curr_m_a_occ)) {
> >                 /*
> >                  * Avoid switching sched_cache_grp->cpu too fast.
> > @@ -2102,8 +2116,6 @@ static void task_cache_work(struct callback_head =
*work)
> >                  */
> >                 WRITE_ONCE(grp->cpu, m_a_cpu);
> >         }
> > -
> > -       update_avg_scale(&grp->nr_running_avg, nr_running);
> >  }
> >=20
> > Tim
> >=20
> >=20
> > >=20
> > > Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for si=
ngle-threaded processes")
> > > Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > > ---
> > >=20
> > > Notes:
> > >     Tested on tip/sched/core 74ce3843347b in KVM guests with debug ke=
rnels.
> > >     A process runs 16 busy threads for 1.5 s, then keeps 2 busy. I re=
ad
> > >     nr_running_avg and grp->cpu with gdb, two runs each:
> > >    =20
> > >       guest                   before                after
> > >       2 x 8 cores, no SMT     avg 8, cpu -1         avg 2-3, LLC set
> > >       2 x 8 cores, SMT2       avg 7, cpu -1         avg 4-5, LLC set
> > >    =20
> > >     Cost: on a 32-CPU guest, four hackbench -T processes over the lim=
it
> > >     take 0.665 s before and 0.663 s after (15 runs each), and
> > >     task_cache_work() is below 0.01% in perf. I could not test a larg=
e
> > >     machine.
> > >    =20
> > >     Not changed here: update_avg_scale() rounds each step toward zero=
, so
> > >     near the limit the average stays on the side it came from (with S=
MT2,
> > >     5 threads after a burst stay excluded). Rounding to the nearest v=
alue
> > >     makes the decision flip often around the limit instead, so that n=
eeds
> > >     hysteresis and a separate patch.
> > >    =20
> > >     I used Claude Code to find the issue, write the patch and run the
> > >     tests. I reviewed the patch.
> > >=20
> > >  kernel/sched/fair.c | 36 ++++++++++++++++++++++++++++--------
> > >  1 file changed, 28 insertions(+), 8 deletions(-)
> > >=20
> > > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > > index 2d9d3d686261..24cd99ed54aa 100644
> > > --- a/kernel/sched/fair.c
> > > +++ b/kernel/sched/fair.c
> > > @@ -1492,13 +1492,14 @@ static inline bool fits_llc_nr(u64 nr_threads=
, unsigned int nr_cpus)
> > >  	return nr_threads * 5 < (u64)nr_cpus * 4;
> > >  }
> > > =20
> > > -static bool invalid_llc_nr(struct sched_cache_group *grp, struct tas=
k_struct *p,
> > > -			   int cpu)
> > > +static inline bool llc_single_threaded(struct task_struct *p)
> > >  {
> > > -	int scale;
> > > +	return get_nr_threads(p) <=3D 1;
> > > +}
> > > =20
> > > -	if (get_nr_threads(p) <=3D 1)
> > > -		return true;
> > > +static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
> > > +{
> > > +	int scale;
> > > =20
> > >  	/*
> > >  	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
> > > @@ -1512,6 +1513,15 @@ static bool invalid_llc_nr(struct sched_cache_=
group *grp, struct task_struct *p,
> > >  			    scale * per_cpu(sd_llc_size, cpu));
> > >  }
> > > =20
> > > +static bool invalid_llc_nr(struct sched_cache_group *grp, struct tas=
k_struct *p,
> > > +			   int cpu)
> > > +{
> > > +	if (llc_single_threaded(p))
> > > +		return true;
> > > +
> > > +	return exceed_llc_nr(grp, cpu);
> > > +}
> > > +
> > >  /*
> > >   * A task counts in nr_pref_llc_running while it is queued on its pr=
eferred
> > >   * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the =
counter in
> > > @@ -2018,8 +2028,12 @@ static void task_cache_work(struct callback_he=
ad *work)
> > >  				     READ_ONCE(llc_epoch_period), 1)))
> > >  		return;
> > > =20
> > > +	/*
> > > +	 * Don't scan for what can't be aggregated anyway. The number of
> > > +	 * active threads is only known after the scan, see below.
> > > +	 */
> > >  	curr_cpu =3D task_cpu(p);
> > > -	if (invalid_llc_nr(grp, p, curr_cpu) ||
> > > +	if (llc_single_threaded(p) || !get_sched_cache_scale(1) ||
> > >  	    exceed_llc_capacity(grp, curr_cpu)) {
> > >  		if (READ_ONCE(grp->cpu) !=3D -1)
> > >  			WRITE_ONCE(grp->cpu, -1);
> > > @@ -2095,6 +2109,14 @@ static void task_cache_work(struct callback_he=
ad *work)
> > >  		}
> > >  	}
> > > =20
> > > +	update_avg_scale(&grp->nr_running_avg, nr_running);
> > > +	if (exceed_llc_nr(grp, curr_cpu)) {
> > > +		if (READ_ONCE(grp->cpu) !=3D -1)
> > > +			WRITE_ONCE(grp->cpu, -1);
> > > +
> > > +		return;
> > > +	}
> > > +
> > >  	if (m_a_occ > (2 * curr_m_a_occ)) {
> > >  		/*
> > >  		 * Avoid switching sched_cache_grp->cpu too fast.
> > > @@ -2108,8 +2130,6 @@ static void task_cache_work(struct callback_hea=
d *work)
> > >  		 */
> > >  		WRITE_ONCE(grp->cpu, m_a_cpu);
> > >  	}
> > > -
> > > -	update_avg_scale(&grp->nr_running_avg, nr_running);
> > >  }
> > > =20
> > >  void init_sched_mm(struct task_struct *p)
> > >=20
> > > base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
