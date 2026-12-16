Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453608;
	b=Un5JUaXureyXXR9/whs9zuU63Hoxs7EqB+7LHAzbg1lhyOFN9CXwUeSGn8obJ52lBdGJ
	 tuDkLnUzRU6dQDDc7EbmS32P1Kd+Rf1x5hWaMjTQaExiwDL/BBSnNWEbwO2okWtioQlFB
	 re7d2FR0yK23K3oFEH1hVRk0y0/FLGTk08pplYuwh5jFi8BO9FerNJO+yJyKt7mo5xw8R
	 2mV40SJFaU4Icde5SaAI+1sZc1wFIRZEEMgSYUJvb9xhZOIFNuMNnL/uCjxSq/hXNY7+o
	 HIARvYCb1C3HCHYcGIDSYEdpFXvPpS6QWnsQ8G+XbO7kVzWKmhiXe74zjdeb9GwGtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453608;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qUt9nY06QEODixesoq4/CwCXyGTdzWP5QODoevArzhQ=;
	b=hqg+Az5T2c8tH4GUXcZSJNGdCVLq3dhQkhV3ZvSuRjjcwrNKd+dQj3L7tyVwBxESQ8IT
	 DxB/ENTcPSj9hPIgE7rjXgHbfO4+3ENQ1swZQvQEv+C7OwfbCF/HjSq2ak4Pz9tNi47oa
	 fTWq6PDcIt1dwiTAqK+3+dOThGRLBiSuCdemZbArUEbD2y44kBEr981sM8ymmGoPnXzzg
	 1pGt9qffhFWq0I5RyqkoZinO6lzH0bOv9spfbrMLLeo7TjjOTReGNh+qP0rRAyHy6y/Se
	 Dn1HoPfgZFl8LbA2TAmbvLbvfPDLSdm/G0Ji7Ex5rQ3yESasGkfHFZYmvx0XuwJevxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y2NOVfSk;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9143360A262B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9143360A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Y2NOVfSk
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PZPi9CipSbOiOHDU/+MBXr8Ov7VYatNdKs5wmLpU+Sc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797453605; v=1; x=1798058405;
 b=Y2NOVfSkZuRW12N4EceQaomxKHutSpsC6i0h/3sjfhLsoXgtn5NaDBwhgkEYopty3CCI/6de
 b67xNCHOm1LEXCyqNdSXeh91WQI0YAWEWrjUCPxbP9TfA9oiMNOBCxM6WzhxhIdijgKqQPyTWUM
 wvakaiZ2RODcsM/UDX8VtRZU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ed872929bfb79ba5;
	Wed, 16 Dec 2026 20:40:04 +0000
X-Mizu-Trace-ID: ed872929bfb79ba5
X-Migadu-Flow: FLOW_OUT
Message-ID: <41b0d98e-c972-42ba-9b94-cc177be1d6b7@linux.dev>
Date: Wed, 16 Dec 2026 20:40:02 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/fair: Use the idle hint to bypass SIS_UTIL on !SMT
 asym systems
To: Andrea Righi <arighi@nvidia.com>
Cc: peterz@infradead.org, mingo@redhat.com, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, linux-kernel@vger.kernel.org,
 dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com,
 mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com,
 yu.c.chen@intel.com, Arnav Aghav <aghav@meta.com>,
 James Buck <jbuck2005.linux@outlook.com>
References: <20261216141724.1653121-1-usama.arif@linux.dev>
 <ayLPWU6u75qIfimV@gpd4>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <ayLPWU6u75qIfimV@gpd4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 16/12/2026 09:50, Andrea Righi wrote:
> Hi Usama,
> 
> On Wed, Dec 16, 2026 at 06:17:24AM -0800, Usama Arif wrote:
>> Since commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support to
>> select_idle_capacity()"), select_idle_capacity() returns without
>> scanning when sd->shared->nr_idle_scan is 0. SIS_UTIL sets it to 0 once
>> the average utilization of the domain reaches ~85%, whatever the size
>> of the domain.
>>
>> NVIDIA Grace (72 Neoverse V2 cores, one LLC, no SMT) takes this path:
>> its CPUs do not all report the same capacity, so the MC domain is
>> flagged SD_ASYM_CPUCAPACITY_FULL. A production workload runs
>> these machines at a per-CPU utilization of ~870 (~930 with util_est),
>> so nr_idle_scan stays at 0. Only 7% of wakeups land on an idle CPU
>> (69% on 6.16) and p50 request latency nearly doubles. Disabling
>> SIS_UTIL at runtime brings most of it back within minutes.
> 
> I think there's another factor contributing to this. With a utilization
> of ~870-930, the tasks don't pass util_fits_cpu() on any CPU (the ~20%
> fits_capacity() margin fails even at 1024), so asym_fits_cpu() is false
> for target, prev and recent_used_cpu, even when they're idle. Every
> wakeup then falls through to select_idle_capacity(), where the SIS_UTIL
> cutoff returns -1 and the task ends up on target, which is likely busy.
> 
> I found this issue on Vera, where the CPPC capacities differ by less
> than 3%. I just posted a patch that treats a CPU as a fit for idle
> selection when no CPU the task is allowed to run on is
> capacity_greater() than it:
> 
> https://lore.kernel.org/r/20261216174419.2427463-1-arighi@nvidia.com
> 
> It doesn't help when target, prev and recent_used_cpu are all busy,
> which is what your patch addresses, so the two look complementary.
> 
> Could you give it a try on Grace, both alone and on top of your patch
> (I'll do the same on my side as well)? It'd be interesting to see how
> much of the idle-hit rate it brings back.
> 


I tested hackbench and schbench on Grace right now (72 cores, no SMT,
CPPC capacities 1004-1024). Arnav (in CC) can help in testing in
production.

Idle-hit is the share of wakeups switched in from the idle task (one
extra round with bpftrace attached):

  idle-hit %             base  yours  mine  both  NO_SIS_UTIL
  hackbench thread -g 8    15     16    41    42     42
  hackbench thread -g 16    4      4    22    22     23
  hackbench pipe -g 8       7      7    15    12     12
  schbench -m 2 -t 36      89     89    93    93     92
  schbench -t 36 -n 40     50     49    55    54     53

With schbench defaults, task_util_est() at wakeup is ~700-770, so
asym_fits_cpu() already passes. With -n 40, ~35% of wakeups are by
tasks above the fits_capacity() threshold, but at 98% busy target and
prev are rarely idle, and the wakeups that reach select_idle_capacity()
return at nr == 1 before any fit check. At ~50% busy (-t 18 -n 40) the
fast path already finds an idle CPU 99.9% of the time.

                                 base  yours   mine   both  NO_SIS_UTIL
  schbench -m 2 -t 36  (rps)    21052  21023  21960  21986  21987
                 wake p99 (us)    715    707    563    559    559
              request p99 (us)   4600   4584   3724   3692   3692
  schbench -t 36 -n 40
                 wake p99 (us)    729    731    563    569    559
  schbench -m 2 -t 18
                 wake p99 (us)     10     10     29     26     26
  schbench -R 22000    (rps)    19547  19524  18734  18695  18745
  hackbench pipe   -g 8   (s)    1.76   1.77   1.68   1.72   1.74
  hackbench thread -g 8   (s)    5.00   4.98   5.13   5.13   5.15
  hackbench thread -g 16  (s)    9.48   9.48   9.57   9.55   9.58




