Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388326;
	b=SyEZePmbHLzuph6ljFqs2ztQXd+Em4zmze6lBg0kbUombSDTRDdqmrbMiPznyeOsMj9S
	 vI848huioc5ax9HAN6QGXS6466ZTyrVKD8kFgsZRlNqjQxLybpP9mg1hZ8uLWVlgNd+KN
	 MmKVk7PchxrKeZvQd4UxJYwKicT+VWFEiDG0+VxPcgKtNcRVLc5ABmWkeZBbDi8pnHp74
	 SQM2TI+kW3zjZEyX4a5g09uLgb+Q5Uu5Yy7w1qKFP2Vi4yVObzq6AAjCBaNJ2QT+hdLZ2
	 sM3/brmxKiO6p1q5FZ7WrnYJ6Kf9mZJKeEy1LqGMH7jpEcYXIZwREN4vRmBuE8QuRhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=TRt4oHwRHR/mz/6+iT21OVL4YOKrz3rCqi1Ko7iHr/I=;
	b=VF4WVZjSGe9R7MJdzXY0ezv6YTUGhWZD5qqFWD548UuzwfHkkBMmpEzDad765qs5MoTO
	 uE4rZLozKhm/zujlW9+AGbpincdjzt2rjP/MObATbezJN98hlinVC2XDTH3IYOzahs/AF
	 NYh1eeaMNJDlf44l2mBxQGH1FcmEorciAkgj3u8xIK498Tg1lB/3HqhulBo3SWdDjZiEI
	 AhWMYBALMiKv4CfziANJX04Luy7IGnhnNkXGd56S99y1TfZh7wR/SGEMI9M5QS91HtLqr
	 XBmBryYuItMFXSpVeyBwKbPEX3Gk/+6+pFYXS7A9EfIRflb/KVSXWN4RdN2GFHfRkcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VJV3Kb8S;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B907606A6A3
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B907606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VJV3Kb8S
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so9862325e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797388324; x=1797993124; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRt4oHwRHR/mz/6+iT21OVL4YOKrz3rCqi1Ko7iHr/I=;
        b=VJV3Kb8SjoH8K7AEXKsSDlp8SJYbiFp6USO1yvnHce1wBVoAKqd9aRniSjQJccNE33
         CgQ4Neonc7+wDitLNi553ZCAbEcm7iGou30MZ9e8kEKEcFVo1QeStLDWmF4NTPWyRd5c
         aim0NilCM+XYh/zTPG6bVrKE+LLyXNxtcP/d/zN/yC1iryTYb1cdvzJUkF7Ffvb1Zw+t
         FMsRGnuV+EHnrivx64j5VSjNPAbKoIHg1Xk7ROQuo0PlQ2rjj3O7oiLabZuwcR4GexNr
         TDCUV0LUsWU1KbRA85hHXFx48ObmdZ3EG8mSEtqzk0fwFYGeF5CpFbyENPmdPrXFA1p3
         HGvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388324; x=1797993124;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TRt4oHwRHR/mz/6+iT21OVL4YOKrz3rCqi1Ko7iHr/I=;
        b=IH0/4LvJwAzX1CwFT+Jm3O60LQ6Wx05KDkxLY+ti3fkpMwDrCb3tg40hgbBCBDgQXh
         GQ19aSO3Jdg8G1S+qhF7KYMC7VjeeNC7i023zhrTKv7eCQ9DYWqNldSkEzfv1psJUwPB
         6EPWrOi9bR7PxRAhxxVQ369ykEfuLiah0yNnlSV2rCe0uvRulXC26PHhFD7eF5XeDb2I
         b5GU/TlmBQu9K+U6yfGMxx+CSBkr63hlNxNkEaxef2zuWtd+kZPvfP1Ux/TWjtNbUzcx
         6+TVfQgBSuEUJ8q/qHyCtgELSyyFJtl7htzRHxGwfLBxscyBU8CRK9auisoVmShhalXa
         0bmg==
X-Forwarded-Encrypted: i=1; AL+hErEP0mU3zwoMpXT+xDUPR3LDVABlBXvgtcbRq8eoqNZJBYVPXCAE7w00vSQKYyks6ovlAINXYSLZMtH9bSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDSuGP+ni69A2W2gNeGrFb4N+k2PLV/ikXl+CgKfHDUqyfsPwz
	K3yzjMHamg1zpyt43yPT75W19gJ0UbPqiSZ38Db1H/Kqz/437K8fNukweGV7P8GXFac=
X-Gm-Gg: AZFdTZe+8TlgaYTh3d2hAVlZpGixoTv6mdf7HhAwWRriluRQHTYD4GUsUgR3ENqFaOk
	oxNO+kxlcjdofCoIxvCKiv+5broB/Ji8BJXCDfzKd1jlz6bzw+cb+wbLskYC8s+0OI+GXyPv5hZ
	FLCosfcJTQeuYabPBx4M0qABZkTQZNl7s8cuPT2HGnA93UV4jfJhDJvliHAOHemQsxfTLdkUxEC
	ksu7RhmDQPSkjItmvWsIG4gzAr20WC2Grw0YTh5JnYbZ+llWxK0I1g+qMqTI2jmdqZKqrT+9V64
	chCYAYgaBP+fIJvIqiuiIGCy1S8y3wyqcLj/nuCCZ03dL6D5bc7awRIJ89hUEtB1v0WwdEEgHcc
	aMnIgjKbYuU+yIypvdA/Qc1jhSbtGXFr1mOHEkNqQXsdIZCXVPBgHZVrj4cWkjdOKNldnH5bnfN
	sIfSfNbLmUqdlnRFWGBiu/tBZaXla/+hHFRV2hPlGLp7Juc5fYAwBr49GyB1x9ydB0a6lRNWQpt
	MwhjJKbq0rzbgP9Rrln/bWmFQ+u4ERWlcCCuFKHCdLjEKpZ9TrlSMY5PbE4rBFKC0ZPKc0w7VW3
	gy+paVgYYRFMOWr7wfsa6b5/twPzrpRmsblKvL8ZgkpZlVhk7O+zuDDvmj5G5v37u8Ot7kuZ0dp
	Wr8juFX6Vzbmu86EkvvlghofECQ==
X-Received: by 2002:a05:600c:a01:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bd934882a5mr16057825e9.4.1797388323693;
        Tue, 15 Dec 2026 18:32:03 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd928a0136sm21297675e9.3.2026.12.15.18.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:32:02 -0800 (PST)
Date: Wed, 16 Dec 2026 02:31:54 +0000
From: Qais Yousef <qyousef@layalina.io>
To: Jirka Hladky <jhladky@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>, 
	"Chen, Yu C" <yu.c.chen@intel.com>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Ingo Molnar <mingo@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	"Gautham R . Shenoy" <gautham.shenoy@amd.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, Madadi Vineeth Reddy <vineethr@linux.ibm.com>, 
	Hillf Danton <hdanton@sina.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jianyong Wu <jianyong.wu@outlook.com>, Yangyu Chen <cyy@cyyself.name>, 
	Tingyin Duan <tingyin.duan@gmail.com>, Vern Hao <vernhao@tencent.com>, Vern Hao <haoxing990@gmail.com>, 
	Len Brown <len.brown@intel.com>, Aubrey Li <aubrey.li@intel.com>, Zhao Liu <zhao1.liu@intel.com>, 
	Chen Yu <yu.chen.surf@gmail.com>, Adam Li <adamli@os.amperecomputing.com>, 
	Aaron Lu <ziqianlu@bytedance.com>, Tim Chen <tim.c.chen@intel.com>, Josh Don <joshdon@google.com>, 
	Gavin Guo <gavinguo@igalia.com>, Libo Chen <libchen@purestorage.com>, 
	linux-kernel@vger.kernel.org, "Luck, Tony" <tony.luck@intel.com>, 
	Reinette Chatre <reinette.chatre@intel.com>, Philip Auld <pauld@redhat.com>, Joe Mario <jmario@redhat.com>
Subject: Re: [Patch v4 17/22] sched/cache: Avoid cache-aware scheduling for
 memory-heavy processes
Message-ID: <ayHxcSaHvbidlrj8@aerith>
References: <cover.1775065312.git.tim.c.chen@linux.intel.com>
 <339bb2636c7306e17540268a9295a8e673b92804.1775065312.git.tim.c.chen@linux.intel.com>
 <20260409124642.GC3126523@noisy.programming.kicks-ass.net>
 <a2d7e7b2-5a4c-48bc-b567-61e3cbd17786@intel.com>
 <20260410092057.GG3126523@noisy.programming.kicks-ass.net>
 <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com>

On 11/13/26 17:29, Jirka Hladky wrote:
> Hi Peter, Chen Yu, Tim,
> 
> We have a workload where cache-aware scheduling (CAS) causes a
> large regression: NAS MG class D [3] - a memory-bandwidth-bound
> multigrid, 112 OpenMP threads, 26.4 GiB working set - runs 65%
> slower with the llc_balancing switch on (25.5s -> 42.2s median,
> n=5), because CAS aggregates all 112 threads onto one LLC. On
> this system each LLC is a whole socket, so the process is left
> with one socket's memory bandwidth for a working set 250x the
> LLC size.
> 
> The check that should keep such a process out of aggregation is
> this patch, merged as 808915f982c2 via the May enhancements series,
> with the RSS comparison replaced by a footprint estimate from NUMA
> balancing fault statistics following the discussion here. On this
> Sierra Forest system that estimate stays at 0 for MG even with
> NUMA balancing active, and the NUMA balancing off case Chen Yu
> left open here costs the same.
> 
> On this platform the footprint check is the only safeguard that can
> catch such a process. Of the safety valves listed in the new
> sched-cache.rst [1], the thread limit is ~115 threads (80% of 144
> CPUs) and the busy threshold is 75% utilization (no SMT): the
> 112-thread run above sits just under the limit and passes both,
> and so does the 64-thread one (44% utilization). And unlike
> platforms with several LLCs per node, where aggregation trades a
> node's bandwidth for one LLC's, here it simply halves the
> bandwidth available to the process.
> 
> PLATFORM
>   2x Intel Xeon 6780E (Sierra Forest), 144 cores each, SMT off,
>   288 CPUs. One 108 MiB LLC per socket; each LLC coincides with one
>   NUMA node. Kernel: v7.4-rc2-based, kernel.numa_balancing=1,
>   aggr_tolerance=1. n=5 independent runs per configuration, CAS
>   master switch off (baseline) vs on.
> 
> RESULTS (runtime, lower is better)
>   workload						  CAS OFF	  CAS ON	  delta
>   NAS MG class D, 1 proc x 112thr  25.53s med   42.23s med  +65%
>   NAS MG class D, 1 proc x 64thr   26.45s med   41.78s med  +58%
>   NAS MG class D, 1 proc x 32thr   35.06s med   51.04s med  +46%
>   NAS MG class C, 1 proc x 4thr	 9.34s med   11.99s med  +28%
> 
> THE FOOTPRINT ESTIMATE NEVER LEAVES ZERO (MG class D, 64 threads)
>   Traced live on the stock kernel with bpftrace (comm-filtered),
>   across three CAS-on runs:
> 
>	 - grp->footprint: 0 in 44,670 and 40,638 task_cache_work()
>	   samples over two full runs (min = max = 0), while ~7M pages
>	   (26.4 GiB) were resident. NUMA balancing was active: 8k-20k
>	   hint faults and up to 3.3M pages migrated per run.
>	 - In those two runs the footprint write never executed: all
>	   ~8k-13k task_numa_placement() calls per run (one per hint
>	   fault, via task_numa_fault()) returned at the scan_seq gate.
> 
>   WHY THE SIGNAL NEVER ACCUMULATES
>   1. grp->footprint is only written in task_numa_placement(),
>	  which runs only when mm->numa_scan_seq changes. That counter
>	  increments only in reset_ptenuma_scan(): when the NUMA scanner
>	  has wrapped the whole address space.
>   2. The scanner walks the 26.4 GiB of mappings at ~0.3-1 GiB/s
>	  (traced via mm->numa_scan_offset and change_prot_numa()
>	  return values), so one sweep takes 30-40s or more. The 43s
>	  benchmark completed 0 sweeps in two runs, 1 sweep (at t=33s)
>	  in a third. The accounting runs at most once per task per
>	  run.
>   3. The signal is also small: a run accumulates only 8k-20k
>	  hint-fault events, 0.1-0.3% of the working set, below the
>	  108 MiB threshold even when a sweep does complete.
>   4. And it is a rate signal, not a size: the increment is
>	  diff = numa_faults[MEMBUF] - numa_faults[MEM] / 2, which is
>	  zero at any steady fault rate.
> 
>   Cadence, coverage and formula each independently hold the
>   footprint orders of magnitude below the resident set.
> 
>   exceed_llc_capacity() is evaluated on every tick and every scan
>   epoch, but with footprint at 0 the comparison
> 
>	   llc_bytes * scale  <  footprint * PAGE_SIZE
> 
>   is never true, so grp->cpu is never reset. After a 1.8s warm-up it
>   pointed at the same LLC for all 44,661 remaining samples.
> 
>   Without NUMA balancing the check never triggers, as sched-cache.rst
>   documents. With CAS on and numa_balancing=0 the same run takes
>   42.2s, the same as with NUMA balancing on (42.0s).
> 
> WHAT THE AGGREGATION COSTS (MG class D, 64 threads)
>   - With CAS on, 97% of thread-samples are on one node. The 26.4 GiB
>	 working set starts ~50/50 across the nodes and NUMA balancing
>	 then pulls it to the busy node (numa_maps 3.3M/2.7M pages ->
>	 6.7M/0.2M; 1.42M pages migrated during the run).
>   - The cost is not on the CPU side: average CPU utilization is
>	 essentially unchanged (6164% vs 6029% - about 61 of the 64
>	 threads on-CPU in both configurations), and wakeup latency is
>	 49us on average, 0.73ms max (perf sched). What grows is
>	 UserTime, +48%: the threads keep running, each operation just
>	 stalls longer on memory.
>   - The cost is the placement itself, not migration or remote
>	 accesses:
>	   a) 32 threads: memory fully converges to the busy node well
>		  before the run ends, and the run is still 46% slower;
>	   b) CAS on with numa_balancing=0: no migrations, pages stay
>		  65/35, and the runtime is unchanged (42.2s);
>	   c) CAS off with the process simply taskset-pinned to one
>		  socket (memory 100% local from first touch, no
>		  migrations): 40.3s, within the CAS-on range (40.6-42.9s).
>	 64 memory-streaming threads on one socket get about two thirds
>	 of the throughput they get spread across both sockets (Mop/s
>	 -34%), wherever the pages live. So the only effective fix is to
>	 not aggregate such a process in the first place.
> 
> QUESTIONS
>   1. Was the sweep-boundary gating of this accounting known or
>	  intended? For a workload with a large address space it means
>	  the footprint sees at most one update per run; for a shorter
>	  one, none at all.
>   2. Could the check fail closed when there is no usable estimate
>	  (warm-up, footprint still 0, NUMA balancing off)? RSS is a poor
>	  estimate of the working set, as Peter said, but it is an upper
>	  bound: if RSS fits in the LLC, so does the working set. Using it
>	  only on the permit side - aggregate without a footprint estimate
>	  only if RSS fits - would keep the gains for small processes and
>	  not aggregate the ones we cannot judge. The costs are
>	  asymmetric: a missed aggregation forfeits a gain, a wrong one
>	  cost 65% here.
>   3. Our data supports Peter's point that LLC hit/miss information
>	  would be the better signal: the damage is purely memory-side
>	  (UserTime +59% at flat CPU% in the 112-thread run), and a
>	  memory-streaming process would show a low hit rate regardless
>	  of how well its footprint is estimated. Is anyone looking at
>	  that?
>   4. Chen Yu mentioned that you are reworking the footprint
>	  accounting for the prctl v2 series [2]. Could the detection fix
>	  be part of that rework?
> 
> [1] <50a8055e38958cdc39e07435aaad56e4719b2bd3.1794507151.git.tim.c.chen@linux.intel.com>
> [2] <5c912bd3-8701-4395-a118-4ee6e09233e2@intel.com>
> [3] NAS Parallel Benchmarks: https://www.nas.nasa.gov/software/npb.html
>	 MG is the multigrid kernel: four V-cycles of 27-point stencil
>	 sweeps over a 3D grid hierarchy (finest grid 512^3 for class C,
>	 1024^3 for class D) solving a Poisson equation. Each sweep
>	 streams through a few double-precision arrays - a 3.3 GiB working
>	 set for class C, 26.4 GiB for class D - far beyond any LLC, with
>	 little reuse between sweeps: the kernel is memory-bandwidth-bound
>	 by construction.
> 
> The per-run logs, the placement/migration/sweep traces, and the
> bpftrace scripts behind them are available if useful.
> 
> Regards,
> Jirka Hladky
> Red Hat
> 
> 
> On Fri, Apr 10, 2026 at 11:30 AM Peter Zijlstra <peterz@infradead.org> wrote:
> >
> > On Fri, Apr 10, 2026 at 04:59:19PM +0800, Chen, Yu C wrote:
> >
> > > > This is pretty terrible. If you want LLC size, add it to the topology
> > > > information (and ideally integrate with RDT) and make proportional to
> > > > cpumask size, such that if someone cuts the domain in pieces, they get
> > > > proportional size etc.
> > > >
> > >
> > > If I understand correctly, do you mean the following:
> > >
> > > 1.Introduce a generic arch_get_llc_size() as a wrapper
> > >   around the existing get_cpu_cacheinfo_level(), which
> > >   returns the llc_size. Both the scheduler and RDT can
> > >   use arch_get_llc_size().
> >
> > The tie in with RDT was more to affect the return of
> > arch_get_llc_size(). Eg. when RDT takes away some ways for specific
> > tasks, then the total effective size gets reduced for generic use.
> >
> >
> > > 2. The sched domain stores llc_size in
> > >	sd->res_size = llc_size * sd_span / arch_llc_span,
> > >	and the cache_aware_scheduler uses sd->res_size for
> > >	the comparison.
> >
> > Just so.
> >
> > > We will adjust the code accordingly.
> >
> > Thanks.
> >
> > > > Also, if we have NUMA_BALANCING on, that can provide a much better
> > > > estimate for the actual size.
> > > >
> > > > Just using RSS seems like a very bad metric here.
> > > >
> > >
> > > Got it. Currently we lack accurate memory footprint metrics in
> > > the kernel. If we support user-provided hints in the future, we
> > > can leverage RDT llc_occupancy metrics(Is it legal to use
> > > RDT's metrics directly in the kernel? It would switch from
> > > MSR-read to MMIO read thus less overhead). For now, let me have
> > > a try how to leverage NUMA fault-in stats. If NUMA balancing
> > > is off, I need to think more on how to avoid over-aggregation for
> > > memory-intensive workloads.
> >
> > There is also things like this:
> >
> >   https://lkml.kernel.org/r/20260323095104.238982-1-bharata@amd.com
> >
> > But yeah, in an ideal world we could be looking at LLC cache hit/miss
> > information... streaming workloads would have very low hit rate.
> >
> > But yes, possible prctl() controls could help, create tools to disable
> > things per program etc.

(focusing on Peter's last reply here)

So I really don't like the heuristic based approach and think that userspace
must opt-in if they care; and they can already use perf to figure out what
tasks they care about can benefit from tagging to let us know we should keep
them within the same LLC (or whatever cache level).

I got some LLM help to get me through the cookie management in schedqos [1].
Paired with my proposal on generic schedqos interface [2] it should be possible
now to do something like below to write a simple config file to describe what
tasks within a process (or across processes) should be grouped together to stay
within the same LLC. I just didn't do the kernel part which needs a patch on
top of [2]; I gave some ideas in LPC talk on possible methods to describe this
[3].

Tim, Chen, interested in doing the kernel plumbing to see how we can delegate
the annotation (hopfully fully) to userspace and relief the kernel from
heuristics management that will ping-pong and defer to userspace to pick their
trade-offs with clear mechanisms? Nothing prevents us from writing a daemon on
top of that to auto create configs; I think it should be a simple run perf;
run workload during activity of interest, and figure out which tasks are
working on the same data set and can benefit from cache awareness and tag them.

The top patch in schedqos has a hacky example using my rampup multiplier
proposal for easy testing the cookie is passed correctly. But a realistic one
might be something below (note you must define the global cookie in
configs/global_cookies/$file.json)

	{
		"nginx": {
			"qos": "QOS_USER_INTERACTIVE",
			"local_cookies": [
				{
					"qos": "SCHED_QOS_DATA_DEP",
					"name": "nginx_workers"
				}
			],
			"cookie": {
				"scope": "local",
				"qos": "SCHED_QOS_DATA_DEP",
				"name": "nginx_workers"
			},
			"thread_qos": {
				"nginx-db*": {
					"cookie": {
						"scope": "global",
						"qos": "SCHED_QOS_DATA_DEP",
						"name": "nginx_postgres_cache"
					}
				}
			}
		},
		"postgres": {
			"qos": "QOS_USER_INTERACTIVE",
			"cookie": {
				"scope": "global",
				"qos": "SCHED_QOS_DATA_DEP",
				"name": "nginx_postgres_cache"
			}
		}
	}

Note that after `sudo make install` and `sudo schedqos restart --daemon` the
new settings will apply. So you can iterate and test without having to restart
any workload. Simply update the configs and restart.

Also note that the description supports doing something similar to what you do
now which tag all tasks in a process with a cookie (which is what the example
above does by setting cookie in the "process" scope); but the smart way is to
use "thread_qos" to tag specific tasks that really benefit from locality and
avoid over committing. But the description is flexible so that the policy is
left to the users reaping the benefit or the broken pieces if they did it
wrong.

Would something like this help give the users what they need to solve their
problems? Once I have vetted this better (hopefully with your help to confirm
it works well) - I will add group support so that we can mirror cgroup and
allow custom policy based on groups which you mentioned in the past might be
important.

I am in the process of cleaning things up, updating docs and creating new alpha
release with the cookie support. Sharing this earlier to get the ball rolling
hopefully.

[1] https://github.com/qais-yousef/schedqos/commit/55a2242bafda019d3044eb1d50f5d745ff3f616d
[2] https://github.com/qais-yousef/linux/commit/078718223735abe7902435d5952f756c89462141
[3] https://lpc.events/event/20/contributions/2571/
