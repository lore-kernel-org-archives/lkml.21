Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841924;
	b=Eu8S0qFJTz7P7glW72MkwODq5Eyg41QzK01+n6Qy2rDbciZ5IHqSH8dy4I9YBHMstcwv
	 C5zv3ag7UdqGL6oRuEuT19e+2r/3pYySjm7Os3TlkXZgSylkEAlnnplg4tb/hjO+4I+wX
	 RYkFPGBOWay7h8NMNdxenXnsPXUykES1VtGEL2qsbqCHDLbp4I+qtFy56Ci6rOLvFwqOI
	 h9rOrN4+r7V/2irAMgjk2aMInfn08RRTH3bQte9m7N5ivqXgBUzEdgHLtrMDf0ycBk0hN
	 cNwcEkkmZtGRk2Fc1kFuVWEEp2CYsem2xL0nkXdWFwZ783rVmX2YK/6AJ4/qoglyOXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841924;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=jGFbhYbwAg5XNFiy3l/ByQj+S0nHLltBAx04DUaQObQ=;
	b=jMa0lW6VNR1R2dsP4sMLnM4/lR5fpwjlFggkCZ9VUByb2sJRi57cawGvXL4KojM07e7u
	 XDmquzsGg/ZhWyYO5tMfT3eOt9QYVKzuE3CzbkD/sQ44hLXLKCnYjgz7+iQHvxhNmhI9b
	 RaGljD8DNQ4m+wl62TwnCg6GCMcwIfoCd9We8IZypsg3dCCMAnF7ULVkJyX0Zh1Q0A1X6
	 t8mD+8Rx5yusWwugwFpFoK6xbzG2N1BboW4q1KrTtxPSYq3UeKch+z+XRuqEKZtoz4dKz
	 Fz66n0mBr5953icuxgq8G/5pZ72ZahWggT0uuavIVRlfW0HLDakKuU7ZU1oefIIzsJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AddUstAj;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AB2606A327
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AddUstAj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796841924; x=1828377924;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=jGFbhYbwAg5XNFiy3l/ByQj+S0nHLltBAx04DUaQObQ=;
  b=AddUstAjiPh0uWXU/CYtfpY2I2tebEf+MRfoOeGlrQVeETfFO5B2MJUj
   TW8ZJMRx7lvQIdo2Qd8aMwPMGsd72CxvKyIlKz36ySKXp80+vYTZu9jfc
   gO/vuiXWNK93+Pp/PDKsdEl4KflyE10ULeIlMdAINwZs2Iy06LDK15Tw+
   C7/evSCOxrtbeuHDUCLNnmGMBluLXUhJCft40Sr9F0XNwrmqOV8Pky+KH
   AtAHKRHPdwhGiKNBW2N/CYqQ7B45RVBE2I6oAXlnpSJXwN9Vz6oIrbYWR
   UQv7CYmIbmMCqcjzzn8nxv+pjgLUkX6xCkZW8S1LxA9wmqtCj4X5FFrwP
   w==;
X-CSE-ConnectionGUID: 9XN/ZHabTgi9twsb03FWCg==
X-CSE-MsgGUID: bylfB7ujRl+c+uGEzwE8+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5754637"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5754637"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:45:23 -0800
X-CSE-ConnectionGUID: tLF11szJQFOmVULjvTHyWQ==
X-CSE-MsgGUID: c6w+X4jCR2qdNdgG9rDLog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15382120"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 10:45:23 -0800
Message-ID: <592157a0e79076f7496e699ee9c1545f24647e51.camel@linux.intel.com>
Subject: Re: [PATCH] sched/cache: Update nr_running_avg before testing it in
 task_cache_work()
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Chen Yu <yu.c.chen@intel.com>, Hang Zhengyang
 <hang.zhengyang1010@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
 <vincent.guittot@linaro.org>, Dietmar Eggemann	 <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall	 <bsegall@google.com>, Mel
 Gorman <mgorman@suse.de>, Valentin Schneider	 <vschneid@redhat.com>, K
 Prateek Nayak <kprateek.nayak@amd.com>, Chen Yu	 <chen.yu@linux.dev>, Luo
 Gengkun <luogengkun2@huawei.com>, 	linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 10:45:22 -0800
In-Reply-To: <axk0rER59QFx9XWm@chenyu-dev>
References: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
	 <axk0rER59QFx9XWm@chenyu-dev>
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

On Wed, 2026-12-09 at 18:59 +0800, Chen Yu wrote:
> On Thu, Dec 03, 2026 at 03:37:35PM +0800, Hang Zhengyang wrote:
> > task_cache_work() returns early when invalid_llc_nr() is true, and it
> > updates grp->nr_running_avg only at its end. invalid_llc_nr() also test=
s
> > that average, so once a burst of threads pushes it over the LLC limit,
> > it is never updated again. The process then loses cache-aware
> > scheduling until it execs or llc_aggr_tolerance is raised, even after
> > it goes back to a few threads.
> >=20
> > The early return is meant for single-threaded processes. Split
> > invalid_llc_nr() into llc_single_threaded() and exceed_llc_nr(). Return
> > early only for a single thread, a zero llc_aggr_tolerance or
> > exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
> > updated the average.
> >=20
> > Processes over the limit now scan every epoch, and the limit is tested
> > with the current epoch included.
> >=20
> > Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for sing=
le-threaded processes")
> > Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> > ---
>=20
> I tested this patch on an Intel server with multiple LLCs.
> It fixes a large run-to-run variance in hackbench threads/pipe with
> one group and 20 fds (hackbench -g 1 --threads --pipe -s 100 -f 20).
> Under this setting, the number of threads just equals to the number
> of CPUs in a LLC, which exposes the run-to-run variance issue.
>=20
> Without the patch, all the threads usually stay in one LLC. But in
> some runs nr_running_avg crosses the limit partway through, stops
> being updated, and grp->cpu stays at -1. The threads then spread
> across LLCs and the run becomes up to ~10x slower, so the results
> are unreliable.
>=20
> With the patch, all runs stay aggregated and the results are=20
> very stable. Run time is normalized to the mean of the patched
> runs (lower is better):
>=20
>                before                    after
>   long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
>   short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)
>=20
> The CoV is significantly improved, so with the change suggested by
> Tim applied:
>=20
> Tested-by: Chen Yu <yu.c.chen@intel.com>
> Reviewed-by: Chen Yu <yu.c.chen@intel.com>
>=20
> Hi Tim, do you think we can fold this fix together with footprint
> patches which fix the issues from Jemmy Wong and Jirka, as a series?

Yes, I think that's a good idea.

Tim

>=20
> thanks,
> Chenyu
>=20
> >=20
> > Notes:
> >     Tested on tip/sched/core 74ce3843347b in KVM guests with debug kern=
els.
> >     A process runs 16 busy threads for 1.5 s, then keeps 2 busy. I read
> >     nr_running_avg and grp->cpu with gdb, two runs each:
> >    =20
> >       guest                   before                after
> >       2 x 8 cores, no SMT     avg 8, cpu -1         avg 2-3, LLC set
> >       2 x 8 cores, SMT2       avg 7, cpu -1         avg 4-5, LLC set
> >    =20
> >     Cost: on a 32-CPU guest, four hackbench -T processes over the limit
> >     take 0.665 s before and 0.663 s after (15 runs each), and
> >     task_cache_work() is below 0.01% in perf. I could not test a large
> >     machine.
> >    =20
> >     Not changed here: update_avg_scale() rounds each step toward zero, =
so
> >     near the limit the average stays on the side it came from (with SMT=
2,
> >     5 threads after a burst stay excluded). Rounding to the nearest val=
ue
> >     makes the decision flip often around the limit instead, so that nee=
ds
> >     hysteresis and a separate patch.
> >    =20
> >     I used Claude Code to find the issue, write the patch and run the
> >     tests. I reviewed the patch.
> >=20
> >  kernel/sched/fair.c | 36 ++++++++++++++++++++++++++++--------
> >  1 file changed, 28 insertions(+), 8 deletions(-)
> >=20
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index 2d9d3d686261..24cd99ed54aa 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -1492,13 +1492,14 @@ static inline bool fits_llc_nr(u64 nr_threads, =
unsigned int nr_cpus)
> >  	return nr_threads * 5 < (u64)nr_cpus * 4;
> >  }
> > =20
> > -static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_=
struct *p,
> > -			   int cpu)
> > +static inline bool llc_single_threaded(struct task_struct *p)
> >  {
> > -	int scale;
> > +	return get_nr_threads(p) <=3D 1;
> > +}
> > =20
> > -	if (get_nr_threads(p) <=3D 1)
> > -		return true;
> > +static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
> > +{
> > +	int scale;
> > =20
> >  	/*
> >  	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
> > @@ -1512,6 +1513,15 @@ static bool invalid_llc_nr(struct sched_cache_gr=
oup *grp, struct task_struct *p,
> >  			    scale * per_cpu(sd_llc_size, cpu));
> >  }
> > =20
> > +static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_=
struct *p,
> > +			   int cpu)
> > +{
> > +	if (llc_single_threaded(p))
> > +		return true;
> > +
> > +	return exceed_llc_nr(grp, cpu);
> > +}
> > +
> >  /*
> >   * A task counts in nr_pref_llc_running while it is queued on its pref=
erred
> >   * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the co=
unter in
> > @@ -2018,8 +2028,12 @@ static void task_cache_work(struct callback_head=
 *work)
> >  				     READ_ONCE(llc_epoch_period), 1)))
> >  		return;
> > =20
> > +	/*
> > +	 * Don't scan for what can't be aggregated anyway. The number of
> > +	 * active threads is only known after the scan, see below.
> > +	 */
> >  	curr_cpu =3D task_cpu(p);
> > -	if (invalid_llc_nr(grp, p, curr_cpu) ||
> > +	if (llc_single_threaded(p) || !get_sched_cache_scale(1) ||
> >  	    exceed_llc_capacity(grp, curr_cpu)) {
> >  		if (READ_ONCE(grp->cpu) !=3D -1)
> >  			WRITE_ONCE(grp->cpu, -1);
> > @@ -2095,6 +2109,14 @@ static void task_cache_work(struct callback_head=
 *work)
> >  		}
> >  	}
> > =20
> > +	update_avg_scale(&grp->nr_running_avg, nr_running);
> > +	if (exceed_llc_nr(grp, curr_cpu)) {
> > +		if (READ_ONCE(grp->cpu) !=3D -1)
> > +			WRITE_ONCE(grp->cpu, -1);
> > +
> > +		return;
> > +	}
> > +
> >  	if (m_a_occ > (2 * curr_m_a_occ)) {
> >  		/*
> >  		 * Avoid switching sched_cache_grp->cpu too fast.
> > @@ -2108,8 +2130,6 @@ static void task_cache_work(struct callback_head =
*work)
> >  		 */
> >  		WRITE_ONCE(grp->cpu, m_a_cpu);
> >  	}
> > -
> > -	update_avg_scale(&grp->nr_running_avg, nr_running);
> >  }
> > =20
> >  void init_sched_mm(struct task_struct *p)
> >=20
> > base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
> > --=20
> > 2.53.0
> >=20
