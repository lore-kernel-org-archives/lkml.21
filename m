Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275862;
	b=WMDZPGW6F2rUBfr4Y/6dW8SYrCh2ItWB1anpsaXHZoH3O4pZSmXFsYS1A8iX+APJPjR0
	 wsZSZYwmFOm6XWDgggmA6nW2+upxw9ZWMxc81NcAlp+GiFd0LAXoyF505yEAZTO6YryZo
	 7d+17naMQxyeB1qk3XSnlycNq+0xHjmzeIuwD2FuwcQMrV2TPPu5EvL+dpLvHfvBt4zF2
	 rwo4ZEQb9FeZAGiwLc5xSgqDZ25htzo3PjijPJ6MmMvahqAtSL6IJYjCkFcakmt7yFK9u
	 6BYu+4Fwcg/Kb5GU9W1s4a0lH5/JeDm1zB1DR8Q3mwo0xpGF+ENpDiSwAhKjLzIPPhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275862;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=ctIt15oHn5Uc5vy3Km+/v/x6zu4qSy5ZwsJQb2zQi/9qs01rxpQ6OfWmOVWqSdUmXUUt
	 w4lCqct4ydue3ar5QcAzksprDkO0Y5pKAAvqnNHJjUYfc8UtR2h0s7ktaElUY2FzJ8rl5
	 bf0WhbsGGA8Jiokg+2koPMUx8whJG/QkcrY1wZPHtB8/koHm2ntaLxs/d2ajO9pve09II
	 +znILmaro6WjjfTtTgGHNLr4E5D7046WRH1EVvuG0YaRc7+P51mXzX3YlCIDuRGwJ9p5M
	 djqsAvw7E+IEghUijHQSsiqBciu0NURasdeSP6N4WjDXhm9onfOY/G0chIqqArKeqPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Aq/EGbY9";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OPD6rdDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0EA606A326
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0EA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aq/EGbY9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OPD6rdDE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275861;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=Aq/EGbY9pox7qpnVncneHTj/0k008nU3hxe11MZ8QNMTMDOjt7d4RdG1+OQprW2JcsRc3S
	GHWHrKDsCI/rWMk2Hy5C7lNOkRZrCosbk3aHQc8uUgCLJOvusB1ViHplEPhHo1xsrv2rXF
	6WZFh7uOq5kcZl1FbJG6j/LqBzM5ak8=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-533-FBD5R1VsMzmXsSqS7WDdRg-1; Mon, 14 Dec 2026 19:17:39 +0000
X-MC-Unique: FBD5R1VsMzmXsSqS7WDdRg-1
X-Mimecast-MFC-AGG-ID: FBD5R1VsMzmXsSqS7WDdRg_1797275858
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f040f23f98so1105274e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:17:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275858; cv=none;
        d=google.com; s=arc-20260327;
        b=lMx9yJGi5xT2ZN4qI2/80A7OHa1srbuHLhxcuj1o1uotMvcXHk5assVLqihnV25iPK
         lmh4g/32rjmxgPTBlPcby8XEsp/zLFEKmTJouOkySnyJ9ij5/FYdyom7yxDFdEMYTUdh
         x2+DDQdyZVe6YGS91FtEDvt9FQ6Jsu6FNGW6FnNu6zT63yuTWFhVYpWaOCx/4MAd9AZS
         S4PvHaY3Z4yj6Oli8uRh51Pf2Q8Z4mroCnNuTQX2sh7RgUA7NfujM8bOgyNRIoqoXwxK
         eLQSxYyiFk6at8fl6adVWMSfzKQs1t5KvUPumUkaZyqSVtECWi//cn43Dxs2y2zTdfRt
         JNBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        fh=oouKQL/Vybh8UnxG5jE7RrTQqOa7SiElz/fx83uEvHs=;
        b=Hm9bAq4KFPJYSK+6jbQNHe4lcj7gkB9cP3WBFhDywOdof9sNiFu98M+mmJM0EwcSN7
         xDv1m4CFzHmJrVhN5VYW2zk5X70UkzMfiNTqj70p6ukSV8Mocjy58uThqzz5ZPvdO3cA
         rNAl2Cq8lkQ+SrhkYA/CHNYBT3zckveJgPBtz6SntyVw0hB8c72zrlyube6kAPx5tkn1
         u0XvCQh3PJwRo35e9ClBhYN9nBqQlgsHPIwXgNnj22LIf+87B/oFQYlV9ssEkdnfZhA9
         SrIxrQhFuG50sSCQoE8mqQ3G6J107TvccIS9xhl8XpdLqfMB825PZqOq7fyugbQiSTrb
         Tngg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275858; x=1797880658; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=OPD6rdDEX+P/F1Ht2RTnnWn/1mhTJ23LkP1dJ7HldVwpkEYXUDxzAjkhgo+U9KZHqF
         U5zZCVac8bmdQAWyR6gbjWXd3flUGmWgzJ8hsgK6SwEaaOOw8znpC4QQ9i3UGH3GkgnM
         rZOG/MaImr8Vy3ntZY4BmLfFs4e7lppmoc1aO+E9VADexcBB6oO9NqwRxIhoVwO8ucTf
         dDPLAfeSKudVD/yhinbwAduJkL6Nde3e8buqzEl6Kr04ygs3byq47RIlRsoXvXO0kcHA
         k4kfac/g4m09qRtjLnoocNSb4/ZMAF/gFIkZx+uBdATrTeds71KtUCBtfXgbs5shl00j
         7ERw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275858; x=1797880658;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=cf034or5i/9hCOq88+dtkOeJrp8GGbHiDAJe5FIz7+k2w6IjLqe8qOoLitwNgy9YUF
         FaE7MO1daz/gaLKp5lAC+9k6WIPNy3ooxKDh/iznbMy434aYAT6h/ou/QmM7zht6gbkx
         QQ1/xbifajuiKYAZNzpSJvKK/C2BUdPW/AppWUsNW6IkaxL/HavdMSzxYiXLwuubq4kZ
         zFIcXQcBv9X7Vvp6bEWSgxw9E6ODxoKREABIKwOAzaZDwuqvKbEgUo/6ipKHrikQrPkY
         Ai3OlZB0zNTFNLS2LBjmua3stdHYqwHLrpFSU6kFmQbGh0SyvWEPR2kh3ni5UhBawx1P
         mQWw==
X-Forwarded-Encrypted: i=1; AL+hErF0lnTXbJaPOgP4vxzCT+Ro+Wb23pOjKdktDkWopl3BZxBVK3kVf4njorme0WbKppF372yDk3P3ZCYVAl0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9UseyLAKdAdkU3nWQ+1ZflYB/5Fp6Q+bpKXE3JyuU+Tne/loo
	0TIHtTaqCq2+gYf0/4BmesoIPfOvxCQVRotnlhGlhiK/DiPtSFYj/f2rzIqucXda0vwJCt+K9KS
	ziOmbj4WSj2gtEJ3181f8RwhdW8RPxG1a00kJYXYwa0z1BVgzKnBX9KTVSP9HP42IW/QU315M/G
	L5sJ4fjntOrvtDKC4UNT1tbYPPNoVr7ipqIuYhaL3l
X-Gm-Gg: AZFdTZcoPn3o9IX5TkgpQl9yMVYUlelDFetdyt0bMhtgBfjCZSzWRoluRzBboKiyLHq
	B08h3L/8MHgMabIRzpXmkUnf29U0dTQKMBcz4dQyluBquIj0k+ZN8JgTNmGUNS/UYVGycmgp2vD
	NUwIy2mW31AuxZrAoYkKamu51wdTa42ziOTlq5kOHBFgva3H6GlayvrtCDPvqf+QnqHQo=
X-Received: by 2002:a05:6122:8b14:b0:5f0:452a:7a1d with SMTP id 71dfb90a1353d-5f180228eccmr3407337e0c.14.1797275858357;
        Mon, 14 Dec 2026 11:17:38 -0800 (PST)
X-Received: by 2002:a05:6122:8b14:b0:5f0:452a:7a1d with SMTP id
 71dfb90a1353d-5f180228eccmr3407326e0c.14.1797275857865; Mon, 14 Dec 2026
 11:17:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796981894.git.yu.c.chen@intel.com> <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com> <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
In-Reply-To: <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:17:26 +0100
X-Gm-Features: Aa3M54o1QXnDJzuliOoZmoTYWhLSYSbO5WFqkPsYiMoXWUESn6VBEeybem2mDb0
Message-ID: <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Tim Chen <tim.c.chen@linux.intel.com>, Chen Yu <yu.c.chen@intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, 
	Phil Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Shrikanth,

Thanks for looking into this.

On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> Are you on powernv or powervm?

PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
and the run's test properties record CPU_SCALING_DRIVER=powernv-cpufreq.

>> stress-ng sem regresses 29% on this machine, starting at the build
>> whose only kernel change is CONFIG_SCHED_CACHE=y.
>>
>>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)

> What's your scale value?

The knob is left at the default, aggr_tolerance=1, so
get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
and the thread-count check (mul 1).

> With default, sd_llc_size = 4 since LLC is at SMT4 core.
> So effectively,
>         !(grp->nr_running_avg * 5 < scale * 4)
> So if the scale is 1, then almost always invalid_llc_nr == true.
> So it shouldn't aggregate.

The LLC spans more than one core on this machine, so the check
passes after all: the cache domain is a core pair, 8 CPUs.
lscpu (from the run's raw data):

  POWER9, altivec supported
  CPU(s):                160
  Thread(s) per core:    4
  Core(s) per socket:    20
  Socket(s):             2
  L2 cache:              10 MiB (20 instances)
  L3 cache:              200 MiB (20 instances)
  NUMA node(s):          2
  NUMA node0 CPU(s):     0-79
  NUMA node8 CPU(s):     80-159

and the first cache domain from lstopo --of console (trimmed; there
are 10 such domains per node, 20 in total):

  Machine (1019GB total)
    Package L#0
      NUMANode L#0 (P#0 507GB)
      L3 L#0 (10MB) + L2 L#0 (512KB)
        L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
          PU L#0 (P#0)
          PU L#1 (P#1)
          PU L#2 (P#2)
          PU L#3 (P#3)
        L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
          PU L#4 (P#4)
          PU L#5 (P#5)
          PU L#6 (P#6)
          PU L#7 (P#7)
      ...

Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
naming quirk you may find relevant for the cacheinfo work: hwloc
reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
MiB (20 instances)", so the 10 MB slice appears under both names
depending on the reporting path.
With a stress-ng sem process keeping both its threads busy,
nr_running_avg settles at 1 (the integer average with divisor 2 never
reaches 2), so:

  !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
   = !(1 * 4 * 5 < 1 * 8 * 4)
   = !(20 < 32) = false, valid

so invalid_llc_nr() lets these processes through, and the capacity
check lets them through too: with llc_bytes == 0 a zero-footprint
process compares 0 < 0. Both gates pass, and the processes stay
aggregated.

> with scale == 1, one shouldn't see all threads on 1 SMT4 core,
> while other cores are completely idle. That is expected behaviour
> irrespective of SMT value.

To be precise, the packing is node-level, not within one core: the 32
busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
empty (32.0 / 0.0 placement samples). Without CAS the same run
spreads to 21.2 / 10.8. The cost is staying confined to half the
machine with SMT4 sharing.

One more data point that may help: we ran the RSS-floor version of
these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
CAS series) through CI on both IC922s, and it does not recover the
sem loss: the patched kernel is -20..-23% vs the same backport built
without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
unpatched CAS level, while the same kernel recovers the analogous x86
case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
zero-estimate window on x86 but does not restore the spread on
Power9.

A same-boot A/B on the unpatched backport (CAS as in v7.2, before
these fixes) points at where to look: with aggr_tolerance=0, where
both gates refuse every process (scale == 0 makes invalid_llc_nr()
refuse all), the threads still stay packed, while enabled=0 spreads
them. So a CAS path steers refused processes. From reading the code,
two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
and migrate_degrades_llc() in fair.c, and the fact that the refused
branch of task_cache_work() resets grp->cpu but never
p->preferred_llc.

I saw your "Move powerpc to generic cacheinfo" series today. If I read
the cover letter right, it is the missing data layer for exactly this:
with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
"disabled on PowerPC for now" state can retire. Two things our IC922
data suggests it does not cover by itself: the zero-footprint window
(a process that never takes NUMA faults still fails the capacity check
open even with a real llc_bytes, which is what the RSS-floor patch in
Chen Yu's series addresses), and the residual steering above, which
lives on the scheduler side. One thing worth testing once both series
meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
would pass the capacity check legitimately, so the packing outcome
will be decided by the balancer side rather than the capacity check.
We can apply both series as posted, without waiting for them to
merge, and run the combination on the IC922s: your cacheinfo series
first, then Chen Yu's footprint series on top, and the same-boot sem
A/B above (enabled 1 vs 0, and aggr_tolerance=0 for the refused-
process case).

Happy to share the placement and per-task NUMA-fault snapshots, and to
run any experiment you want on the IC922s.

Jirka
