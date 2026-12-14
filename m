Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275785;
	b=cj+mSl+2i5frdTPgPAisU1K3PQvUtCRTslxY5CwmuUfFEfplCWKeuT8X7fyLiFh/NUl8
	 uhSAwVXE++YHcb0iySTbPXHroKqmTeOK0C+88I1CGWO3W4vNS6A6Q7mA9NCplKMM45t6g
	 Ov1IDFhHrSM4s96Z4jsFa3YKyBo05LPOQVZhqXtULAZVzGO0mUYFFtnfZm9VAb9jYPlWv
	 k/sCNuX4RSvgS/c/wAebGulKKPeSumg1G4CKWwZi3xvh2mybMW49p8uCxyu7uSxxVYw7G
	 05pnbrgbVzx/tPpzEjN6d1U/a4NEctLjOuqTz+xxX2lfzE286qs8OyGHbqJgxMLyePw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275785;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=n0bzZ6+SaIRacGdCtQiJWfbhjVY+oqjeAGoCG9IHV0HAF+JCVJ9OS1cv0BGbCIcJoyzU
	 LApspT7d7Eb0YPt0Ibzf4+xLbRDBsOtFdIv3ayfvLnG6MtmhCElJ9mM9eVb72ByKhZadR
	 22yfUYLXVyToWRyPt9pxD1XJPM5oR2iSTYm6SE/CR+TFKRBGFbyD1WI8rJ9oJ2DsQVOsj
	 phJkGWt5hqYztHXL0rYoc//EKWsqacJMFFEy58PVJ2oRSyN8G7zgMJrDt8pQ7GtuP6n9J
	 eP6+g4xUnyiWgaL4S8e1qjG6ZHgNX13Pu9bV2N7tOgbeaIgSZNWtCdkIf/eQtZgBdjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="NI/Om2M8";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ccpCJUtH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94384606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94384606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NI/Om2M8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ccpCJUtH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275783;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
	b=NI/Om2M8HEXIG9QKquLvS3ydTlpOv2bF/LsHSRFdY8EmstBGe9YeFJR2oKX2DK1VyhQ5H9
	920aLGwHEw0+6O7CUDAau8HyvH+v0R1VuTfMYH6elbm4yRvHhKkXHC1ezHzodCitJTgUDS
	SNBTJj/kVOza0n5H+tfZKHh21Wxates=
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-61-6XZZLJCxOIaJCfwS9NDTpA-1; Mon, 14 Dec 2026 19:16:21 +0000
X-MC-Unique: 6XZZLJCxOIaJCfwS9NDTpA-1
X-Mimecast-MFC-AGG-ID: 6XZZLJCxOIaJCfwS9NDTpA_1797275781
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a129f08557so2827216241.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:16:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275780; cv=none;
        d=google.com; s=arc-20260327;
        b=phZP9mQ5EmbOr0wnIY3eeIeZAHAyNKcxkkVqY1tSOq3WEBV6Z6RpU+/95Fy/rkTsG4
         Is1rhITM543K8RylmSeKEZUeelltIIFc9cEv23whaL4NKuFb1lxnaZ3GDPn+dEE3/8E3
         fr2PP0ghidtl4KsH61hZbVDbW1eQyhDLYNwJHhi2Pqmp8mll3WzzfX0MQDxJf8HsA/82
         A7b6pYinuP8+kOKD9l/dvg6AIgomTii+j2nQ7lr86rpSteHNoRLaWna+f1PDD5akczky
         cFutnG7poKllMEsbb/ltyO+6orCitu3E5u2JD/u5i4T7sTNobdxOlfBq13OaB6tMJegs
         svyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        fh=fTOIZv2hOpsjUaZVY3zS++C7BIfT4sj69IHBuFIjMOY=;
        b=TKSRrNpWH4OKTXh93eBLwsdTRevozo4s6v2LijScZ8OHGl2Pb3TBV9NtV4jbtz0Rxq
         yvsnKhNvw/FBsFSJM8RAKBELlBJLrEEAEkkL14RhSDsznmUnacACYc+hs7a9v9AFzqXL
         L2vhHVJanne/o4UAk6Vp4lG+HPBexBzXC1LHCcjgLwHbiQXh1ghwkcwqwnuF52jVP98l
         SX53ydNjMMdrhnpSLPJYxBBVS9F60Gk/7wJtj7NmqTJGlS2GCcJhIIIaA5rwEFu13gKw
         1KqfBaE/SyW8SNLrKV56rUlXWfObrluHFpKLoxBagTflMOC2zXfkr6HFL0phHGkuzjB3
         xBuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797275780; x=1797880580; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=ccpCJUtHEnjw7LXMYc3hqaGKLEinCtZE4fsKL5I/If7meFZN8byT6j3tAEQ2dQtjan
         pNnWtll1mYA9jVpt9dmUnLPkz9TsaEvIBa47eSMGujmaizm5+7tVwsKPEV7BsVzfVXYC
         WGxpf1DyShCSHCJAUbZh73zjn5xytL9dtllLHHoO6QHN+6BMAT582CGHIWf4/U+i205k
         xKOiulblrpbv2f5+096OZeYkBPMAHopVRVzjJCpczrtHgdr6uhbF2Qnt9zaAgNjy9mHK
         bd+cqaJnydZ/4RohRBN6C4VPcKd7Qep4hegb4bAYvcUCa+Izpo1tQ6IxKk8khKdw/6uu
         43vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275780; x=1797880580;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Se2QRWCHcISEYGxtpKYZoNfHdgZGxnoUK9S5Tonkfmg=;
        b=tdVUqCLY+s+YtjaIiD/OjupwrOpcT/ZROuVaG4lDT9Ujo3nUCAqTeeaXy3J4XkngHj
         Ju/yqKDOCc2kIaQIHk05ShEJ9sC6oozh6fZ1JOiva20MemVM7KhHigHhDXW+5IDj3thj
         fmwDop97PvJ/JviUqZixj8bBBkku9mkvPys4eRgY0S2Vmg7r3gzCKDQLLhzgCSjlA5UD
         Iw99OLi06YQUt1YJsSivx9zEfVwp4j78swM8kUIFmeFK75/RvS5tr9emc+eptcYC2HjA
         /AMCh6+mjDNmHXwvKsnZi1249UM4JjCA9Jjr3aOyUoWdiWRxy7Y6mx6bRlTudS923sBu
         xf7Q==
X-Forwarded-Encrypted: i=1; AL+hErGrKv0vIuYaa5dhdCbZNO1IpnxJ/NQn1bI0/S1mOPHZWwG4AM9dR2XLL6IpPQsFGDm80mRikG6r9ahW9ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDquan/0MJnAZQzWY1AHLE7oUlMx0DQSu83zBsB4bhEr7/Zik6
	o2+uGrj52MmKUHEsoLLqHmAlHD5k1QxTFKoihhbQQWKxk5Lz8mjb0fmtYrayxtKmFwr3UjmKreA
	o9rJYVPidHHOSR+xm7E8AOGn5alWE1e1LZ0SK/AFkcUqvwNehw7Mznj2/R3loEBnZpMcRrRPiQh
	2xECe/JZ/KQV7/0hXJjSplchwCX26L3D9vX0VK2+TO
X-Gm-Gg: AZFdTZfbDInVRJccDGHWQpfNXvbriQpE+sYNiLSuxJfjXfkuq6zOyhtk/rxnZkE8UUF
	Vl/4tlmQbQYVJwSQ5T2fcQfOo9J8SbkIAzvTEWj6/YeXy4PW1JG8V0Oo0Grera4B0PYMg5/h3DZ
	NtAN/X3eIEO7k65LK/mbjN00an4RV0R22yoO4dbnbmqBi+pUy18V2zBDKeDoh4IXlf35s=
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id 71dfb90a1353d-5f17ea207eemr3986183e0c.1.1797275780417;
        Mon, 14 Dec 2026 11:16:20 -0800 (PST)
X-Received: by 2002:a05:6123:2eb:b0:5d0:1207:b693 with SMTP id
 71dfb90a1353d-5f17ea207eemr3986167e0c.1.1797275779926; Mon, 14 Dec 2026
 11:16:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com> <20261214104354.200832-2-sshegde@linux.ibm.com>
In-Reply-To: <20261214104354.200832-2-sshegde@linux.ibm.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:16:08 +0100
X-Gm-Features: Aa3M54pbuAj1v1D7WEuM3eLT-s0OqkuRoujqaXWWrrDDXzSp6wABmuPeVOnaMGg
Message-ID: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
Subject: Re: [PATCH v4 1/9] cacheinfo: Allow architectures to provide custom
 cache IDs
To: Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: maddy@linux.ibm.com, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, gregkh@linuxfoundation.org, rafael@kernel.org, 
	dakr@kernel.org, johan@kernel.org, driver-core@lists.linux.dev, 
	mingo@kernel.org, peterz@infradead.org, tglx@kernel.org, 
	sudeep.holla@kernel.org, christophe.leroy@csgroup.eu, kprateek.nayak@amd.com, 
	srikar@linux.ibm.com, tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	ritesh.list@gmail.com, blum@kernel.org, mattst88@gmail.com, 
	venkat88@linux.ibm.com, samir@linux.ibm.com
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
