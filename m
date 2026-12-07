Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687572;
	b=AqzH9zvFJuR8cJrGGwLXEnIoZVY5tRvjqJTHiXincS+6LjAMP7liCNFy+802+5Fq30IX
	 mEXUzWnh31zKDtM+LgXzRpxzI/h6n/YbAUD5+o69K+ghSmdPlQYNVY9DSmTNwyt/TT40z
	 huA3aWXdVJktuUAr52C7UEL1HSuSjyb3BzZUadND3IPr13O5/1BWEfAiZWKqZmTGchkiE
	 tEvWAgp8mxyELyx4pRRru4ZI6Hh4gEb4C9rKo57PH3wiCdvXgq/ORVpyw5t0u8NH6zPoU
	 4D/m4SPODnPJNWzkYfbpZnNlvRhBhjKdT8mVSsNLjGZNEVfHhUPTJ13zMHrxGHRDtZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687572;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=IeouH2iG0y4LfZrkbii0qYjbNWqdK0+8Krl3RG+LvMs=;
	b=VQFDc0ZcC+y5NPJvy7UYloV+53ZIa9nMufFN22gOXzn/u7LvU0sotX8mnrL/42pLIb8E
	 JFZWES/Mu2K252yEGAnVwYn9XivMF9MCkbW6s+5S0P8HfMluSx4i99hzP1HHmn8rQzOJd
	 01qy3A2RQJ3carI5rs3nwP0vMes/FQxpJMauQFMf8MgX6E1cNJOJNM8vLEX+3Jz1K5N3i
	 d09dvJ1XcnK+8JKO3tdWiBYxIIasYFRVJGPsn7Ln8QIE0XxkVDkIqp4EL1eCjCXrgigWs
	 n1Br3igkg7ICTfVxUSEmPZr/ibFgA96XDvHlCgdf8ANJx44MuueKmNyJD+2QqU4kYsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2ANWA43;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A99606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:52:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A99606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=D2ANWA43
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796687571; x=1828223571;
  h=message-id:subject:from:to:cc:date:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=IeouH2iG0y4LfZrkbii0qYjbNWqdK0+8Krl3RG+LvMs=;
  b=D2ANWA43Pqp9GXmgGnadLjIcFqx4/S8bToSUZZTUUS9R1NmUxiwEQGn2
   3UAcFGBOqYuw48yfp/FtdaC+/P+Ji6/LprSyNQkhHoqpXsMKFgmlY203O
   aspQmG5MMvqMy6kbmzQjhZpmC4LmD/rXTdv0kQu4Bar0Hod+K3LrjVY7H
   recUGaNKhUXlc0QaPVFIwOyrJD7Er8aKbiUKRBTj2yKiQuwyv7zdYWjDz
   Sz8VXiUu9e4gQGLUblZzDpYNr3+IEkqgY+RWfOd1PHMnqmg2F5pgNC7sM
   G78N8YZk0+WaSQQQSH5iF+EvfTKhlguWTOg4DiT+eLpSev2zGGy5ZJlzK
   g==;
X-CSE-ConnectionGUID: DkJjTCUZQ+2ZmOcthwjB4A==
X-CSE-MsgGUID: M7ggycc/QOam2ghSpItPMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5508107"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5508107"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:52:50 -0800
X-CSE-ConnectionGUID: dCN93O8bQ2CoWFhCpxIj1Q==
X-CSE-MsgGUID: c4W/YqD5S/mO89GwyeGKxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15215217"
Received: from unknown (HELO [10.241.243.28]) ([10.241.243.28])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 15:52:51 -0800
Message-ID: <49399d692c29849e7ebbd6f7ad62b2998a3d1ce1.camel@linux.intel.com>
Subject: Re: [PATCH] sched/cache: Update nr_running_avg before testing it in
 task_cache_work()
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>, Peter Zijlstra
	 <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Juri Lelli
	 <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt	
 <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman	
 <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, K Prateek
 Nayak	 <kprateek.nayak@amd.com>, Chen Yu <yu.c.chen@intel.com>, Chen Yu	
 <chen.yu@linux.dev>, Luo Gengkun <luogengkun2@huawei.com>, 
	linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:52:49 -0800
In-Reply-To: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
References: <20261203073737.2470074-1-hang.zhengyang1010@gmail.com>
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

On Thu, 2026-12-03 at 15:37 +0800, Hang Zhengyang wrote:
> task_cache_work() returns early when invalid_llc_nr() is true, and it
> updates grp->nr_running_avg only at its end. invalid_llc_nr() also tests
> that average, so once a burst of threads pushes it over the LLC limit,
> it is never updated again. The process then loses cache-aware
> scheduling until it execs or llc_aggr_tolerance is raised, even after
> it goes back to a few threads.
>=20
> The early return is meant for single-threaded processes. Split
> invalid_llc_nr() into llc_single_threaded() and exceed_llc_nr(). Return
> early only for a single thread, a zero llc_aggr_tolerance or
> exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
> updated the average.
>=20
> Processes over the limit now scan every epoch, and the limit is tested
> with the current epoch included.

I have also noticed this bug earlier, haven't sent out the patch to fix it.
Thanks for the reminder. This is my version that's a bit simpler.

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 5770ae37d1dc..6fcf2ebfbb51 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -2018,8 +2018,8 @@ static void task_cache_work(struct callback_head *wor=
k)
                return;
=20
        curr_cpu =3D task_cpu(p);
-       if (invalid_llc_nr(grp, p, curr_cpu) ||
-           exceed_llc_capacity(grp, curr_cpu)) {
+       /* Nothing to aggregate for a single thread, and no scan to pay for=
. */
+       if (get_nr_threads(p) <=3D 1) {
                if (READ_ONCE(grp->cpu) !=3D -1)
                        WRITE_ONCE(grp->cpu, -1);
=20
@@ -2089,6 +2089,20 @@ static void task_cache_work(struct callback_head *wo=
rk)
                }
        }
=20
+       /*
+        * Update nr_running_avg before invalid_llc_nr() reads it, so a gro=
up
+        * that was once too wide can regain its preferred LLC when it shri=
nks.
+        */
+       update_avg_scale(&grp->nr_running_avg, nr_running);
+
+       if (invalid_llc_nr(grp, p, curr_cpu) ||
+           exceed_llc_capacity(grp, curr_cpu)) {
+               if (READ_ONCE(grp->cpu) !=3D -1)
+                       WRITE_ONCE(grp->cpu, -1);
+
+               return;
+       }
+
        if (m_a_occ > (2 * curr_m_a_occ)) {
                /*
                 * Avoid switching sched_cache_grp->cpu too fast.
@@ -2102,8 +2116,6 @@ static void task_cache_work(struct callback_head *wor=
k)
                 */
                WRITE_ONCE(grp->cpu, m_a_cpu);
        }
-
-       update_avg_scale(&grp->nr_running_avg, nr_running);
 }

Tim


>=20
> Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for single=
-threaded processes")
> Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
> ---
>=20
> Notes:
>     Tested on tip/sched/core 74ce3843347b in KVM guests with debug kernel=
s.
>     A process runs 16 busy threads for 1.5 s, then keeps 2 busy. I read
>     nr_running_avg and grp->cpu with gdb, two runs each:
>    =20
>       guest                   before                after
>       2 x 8 cores, no SMT     avg 8, cpu -1         avg 2-3, LLC set
>       2 x 8 cores, SMT2       avg 7, cpu -1         avg 4-5, LLC set
>    =20
>     Cost: on a 32-CPU guest, four hackbench -T processes over the limit
>     take 0.665 s before and 0.663 s after (15 runs each), and
>     task_cache_work() is below 0.01% in perf. I could not test a large
>     machine.
>    =20
>     Not changed here: update_avg_scale() rounds each step toward zero, so
>     near the limit the average stays on the side it came from (with SMT2,
>     5 threads after a burst stay excluded). Rounding to the nearest value
>     makes the decision flip often around the limit instead, so that needs
>     hysteresis and a separate patch.
>    =20
>     I used Claude Code to find the issue, write the patch and run the
>     tests. I reviewed the patch.
>=20
>  kernel/sched/fair.c | 36 ++++++++++++++++++++++++++++--------
>  1 file changed, 28 insertions(+), 8 deletions(-)
>=20
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 2d9d3d686261..24cd99ed54aa 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -1492,13 +1492,14 @@ static inline bool fits_llc_nr(u64 nr_threads, un=
signed int nr_cpus)
>  	return nr_threads * 5 < (u64)nr_cpus * 4;
>  }
> =20
> -static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_st=
ruct *p,
> -			   int cpu)
> +static inline bool llc_single_threaded(struct task_struct *p)
>  {
> -	int scale;
> +	return get_nr_threads(p) <=3D 1;
> +}
> =20
> -	if (get_nr_threads(p) <=3D 1)
> -		return true;
> +static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
> +{
> +	int scale;
> =20
>  	/*
>  	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
> @@ -1512,6 +1513,15 @@ static bool invalid_llc_nr(struct sched_cache_grou=
p *grp, struct task_struct *p,
>  			    scale * per_cpu(sd_llc_size, cpu));
>  }
> =20
> +static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_st=
ruct *p,
> +			   int cpu)
> +{
> +	if (llc_single_threaded(p))
> +		return true;
> +
> +	return exceed_llc_nr(grp, cpu);
> +}
> +
>  /*
>   * A task counts in nr_pref_llc_running while it is queued on its prefer=
red
>   * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the coun=
ter in
> @@ -2018,8 +2028,12 @@ static void task_cache_work(struct callback_head *=
work)
>  				     READ_ONCE(llc_epoch_period), 1)))
>  		return;
> =20
> +	/*
> +	 * Don't scan for what can't be aggregated anyway. The number of
> +	 * active threads is only known after the scan, see below.
> +	 */
>  	curr_cpu =3D task_cpu(p);
> -	if (invalid_llc_nr(grp, p, curr_cpu) ||
> +	if (llc_single_threaded(p) || !get_sched_cache_scale(1) ||
>  	    exceed_llc_capacity(grp, curr_cpu)) {
>  		if (READ_ONCE(grp->cpu) !=3D -1)
>  			WRITE_ONCE(grp->cpu, -1);
> @@ -2095,6 +2109,14 @@ static void task_cache_work(struct callback_head *=
work)
>  		}
>  	}
> =20
> +	update_avg_scale(&grp->nr_running_avg, nr_running);
> +	if (exceed_llc_nr(grp, curr_cpu)) {
> +		if (READ_ONCE(grp->cpu) !=3D -1)
> +			WRITE_ONCE(grp->cpu, -1);
> +
> +		return;
> +	}
> +
>  	if (m_a_occ > (2 * curr_m_a_occ)) {
>  		/*
>  		 * Avoid switching sched_cache_grp->cpu too fast.
> @@ -2108,8 +2130,6 @@ static void task_cache_work(struct callback_head *w=
ork)
>  		 */
>  		WRITE_ONCE(grp->cpu, m_a_cpu);
>  	}
> -
> -	update_avg_scale(&grp->nr_running_avg, nr_running);
>  }
> =20
>  void init_sched_mm(struct task_struct *p)
>=20
> base-commit: 74ce3843347b0fe192e9bf29f46e1a266515defa
