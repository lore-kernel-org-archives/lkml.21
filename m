Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276161;
	b=h+CGgowBG6apgYlbuhexYAFIbdddrFuJfyplCmPqEHl3bz1O5tTlKi9k42pHXx7FC2su
	 F5RgPypnI/NQyooaBcLo7b2rTkY0/fiM5DkhlzsfRf+bMctt1h+iObhh61o8YQGr+kMGr
	 s0yFM76HQHUve0E2xEFnZjydBwkm9EM/ziTegm8a728ycjopiTZKw5gBNH1RyNrb7WHeg
	 6ODm6mD3y4hN+VXAkpqOdOdWqI+p+MTdos4oTqOuM6ez6axAePxFuwEES7ksnyMZieDUU
	 fhQYInY/BI4N6Zk4hVcGHgBPjwYUAKWwLj1izMl12qBfLHuG+jhzA4Omr5DCOjnMQog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276161;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=lMqMTOtL0/CkcSJDG931ExM86xy9Urv2IjpDnqa0din+C2fROMlRAtJXy+9tWD9j5cga
	 Nrf6CVXNyfQipwd2z2I94EFPVX8hHFvt/xb92IgYISAW4ZXV1YVpMxasBjll4IYm9G3qj
	 KsWAm0YAx6gcC01+CstuPP79lOY89AsrbHhzoSuhQQ/0rhbEmwqzKQA2YTPZ7IIBYo0ds
	 dBCHi/eibh0l6QezqK60UoATtIDwKJEjI3KncdTkfCyrczCw1TPGvzqGb/rBOCv77tJL8
	 4efTKbDnNzBiX/piqi6upvRzRZp9kuhGFXJvZE1HDIXXa7NcoUGVoPcK2/f8Yxo2Chw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=emKpBUIp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZL22IwiH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721F2606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721F2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=emKpBUIp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZL22IwiH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797276159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
	b=emKpBUIp9KrEG1Dc8EJbMoRwwzBT5Q6R2AwyjJ1EmN/PTtvbtvOUd3nxtcxTIQv636cZ7/
	yRIvCzq7X+nkQVvYWEwhoE0CpHRp7hDcOKvwgu0WgFDNqU9zYuHZ7Qa3pDaWjoOPb/3QzQ
	1rZz1qQj4zOvGzVGOgwrOyWpJbDHsz8=
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com
 [209.85.222.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-375-T4034xX-NjWKKsYaHqxPNg-1; Mon, 14 Dec 2026 19:22:37 +0000
X-MC-Unique: T4034xX-NjWKKsYaHqxPNg-1
X-Mimecast-MFC-AGG-ID: T4034xX-NjWKKsYaHqxPNg_1797276157
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-990aa76e3daso1124963241.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276157; cv=none;
        d=google.com; s=arc-20260327;
        b=TQYVw3pS/10fI/rVFz7/+kpBEoQ0V0455QdehkzH7TqRNX3NqvnkSXvzWj+3bXkQDC
         6p2Xx4DCrdZV8hsdP25nKs2IApoH5Mr+AM004IUAH15zA5XBeQcTeHxu4cXQyzVbo7WE
         ge/PKmaGd0th978usEPPP8WM43iNybXK4u+DATiVhSI2frXg986e35YMLtoA7Db18b10
         ZsVBx69J/R+26fSEe9g0D3z5fENfxhSi1qVLP9eKje+DWTKpuAFDiLHb7CTAHyBeeIuA
         CqyDL7hoNpZKKHmXITCsdg0+IcIxdrCDARE9fmtsfk/FBlTL/cWDH6xKLRBrzXjLW/1I
         lcXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
        fh=1SUmBrXk+Qt1NkqmW7h+pqYKVbLf7vk8vCxOHKQJFgw=;
        b=VlZT586jE7C2InI1SY45Hkz1l0/U0kJrwR+U9Lvn8qtCKD8xVssZMx5DMvTYN6Gidh
         vIKYLmewcZ5ZxeAF+1QJ2PsrAxrtszrsfTgjsUasg9GZGQr4Pj165dr7nC7PFNqcTw9b
         bEtGTE0brzk4hS0ADY+BGgFezCkZAEFbeIYClU14hXPKmVbpid7DrLSn8HbmJkrPAkFP
         qthMvvVfSrhMi5PBC3jVfPRIy140qSctvPP9zznaAbKh32hEozKHqP2EbU0jmN88VDMb
         FivdaPqDcfbByytbH/EoQJdzREdadg+r3k9h6sXcA4t/07fFsdZYg+fXQVQONkN0IoYk
         wC/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797276157; x=1797880957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
        b=ZL22IwiHnJPIBSnMdxd3JerzKaYe4QOLOyZSL3z0aHZ6IS+AwR5u3yvXwVQvKcnOWs
         xzzAOLDqfBBwlsYCs4ClK+t3n6bRao0VvKmGUJyfgdf8NetzZGkAS8HLiHytgXs94T0t
         7bMhzFl8mdnyalkxaMfqzq5zpkevmaW6NxpOjJpK2Ke9r7eHNB7b+4IsglaBtKWyM5R6
         lnU0o9BwBr7v1snXaDZdCTnbbAcksztmQAPtnT1e+01dXpWvW/tVPjKkqJ1PKwS15CRg
         q/69u/WsW6WCvNT2ci00IqPlSrXakWjr9JDJg9fxLK+7EhUwRI1GumapR7XTGYSaDpZb
         jBoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276157; x=1797880957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvYa9Sc3Hc9ZC43J/pHzovFX8U3NJ7pmOP/UvblVstw=;
        b=2v2IZEjIIrfGzav1aUYTWt50kzNTvz6FG5cZag0HOlkQ+enUVQn/5rgAi9m/Q7n+0g
         Tf71ZJXFIH8H8s5oXXyurLQcOwKGEbS0mRYHXmCr/jq2cMh/stG6lT9Fjnrkv89yvNDB
         GfELIRGmyTI36OWHRc7H3hpHJnqa5XQJ91NDA6K0eKVfo39j5BuAzLCF3tNGGJCkJqkl
         FyEQzdo0veVRasgxxbsntcP/y1fuJa2q+EIMv08AqT87x2x15lroSjmcP41OJBlJCS/C
         W8Sufi0X2nH141t01SQTB9HzTXHVbjRTnKGSF/hnMiVKPtbLaLZdGOjCDCIO2cSm7BA+
         ngng==
X-Forwarded-Encrypted: i=1; AL+hErH3qGh74hAJkqj7A0wC+IgftWAhA2gZjCGeR2ye9hvk4uk0IFjAQJ8aB8ZYPx530ggbYveFRT3XgqOgpu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+dO86cFSz8sa97dda91ckgEoEjjsORGxJGvV1AjqFCgb91EOD
	9Euma877/TNfG5IYW2onPrFC0tAsduZnfCKEYrtS5A/nOPevWb6NBYVN77pRmwePTo4ONGJ8H6p
	Q/PZC1PuRZds3CySDp4G8LFi0UawgdmIm8T2oVmZtZD65GofPqrs5xBqPhv44GBfEZuiW/I9img
	tQGfKBpn8Qj5j6cJlEwzwjO0oHj4tRpslTrGBNyw0N
X-Gm-Gg: AZFdTZexmo7aNwc6RGKr3fEN6aUruSPjkybWPTBiM4oAsbKjVwE129pLguh8iqMf6xI
	u08XrOwRQXoyJW6p6BOEIxgAoXpHlRtl9T15x1A4cMtUHJBOWuIfhUTpY7twG2v7WVcPMD0OZPy
	0CAXrSvXREiYN9GVdQenyuaHP3mvhaLh5DPQghp4HZUhoKw8gk9vbiyCP1BUrASgQYL9g=
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id 71dfb90a1353d-5f17ea2b52cmr4135835e0c.3.1797276157027;
        Mon, 14 Dec 2026 11:22:37 -0800 (PST)
X-Received: by 2002:a05:6122:c81:b0:5f0:4f22:b3db with SMTP id
 71dfb90a1353d-5f17ea2b52cmr4135819e0c.3.1797276156542; Mon, 14 Dec 2026
 11:22:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214104354.200832-1-sshegde@linux.ibm.com>
 <20261214104354.200832-2-sshegde@linux.ibm.com> <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
In-Reply-To: <CAE4VaGD+jbN8YCh4mgNhEC8kbJKixFveGvYYi-OpFo9EGef9SA@mail.gmail.com>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 20:22:24 +0100
X-Gm-Features: Aa3M54rht-lZtKWzQ3a1Z_X3quDkb7bB0mdrRzB_cDPntFeoYf5xGIMNxAz8uRA
Message-ID: <CAE4VaGCHtWsxrUa9g9RM5=70Oosmw=zTGuDfMjm0FegJcXdyRg@mail.gmail.com>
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
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:16=E2=80=AFPM Jirka Hladky <jhladky@redhat.com> w=
rote:
>
> Hi Shrikanth,
>
> Thanks for looking into this.
>
> On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> > Are you on powernv or powervm?
>
> PowerNV, bare metal. The machine is an ic922 with 2x POWER9,
> and the run's test properties record CPU_SCALING_DRIVER=3Dpowernv-cpufreq=
.
>
> >> stress-ng sem regresses 29% on this machine, starting at the build
> >> whose only kernel change is CONFIG_SCHED_CACHE=3Dy.
> >>
> >>    34.1 M ops/s (CAS off) -> 26.8 M ops/s (CAS on)
>
> > What's your scale value?
>
> The knob is left at the default, aggr_tolerance=3D1, so
> get_sched_cache_scale() returns 1 for both the capacity check (mul 256)
> and the thread-count check (mul 1).
>
> > With default, sd_llc_size =3D 4 since LLC is at SMT4 core.
> > So effectively,
> >         !(grp->nr_running_avg * 5 < scale * 4)
> > So if the scale is 1, then almost always invalid_llc_nr =3D=3D true.
> > So it shouldn't aggregate.
>
> The LLC spans more than one core on this machine, so the check
> passes after all: the cache domain is a core pair, 8 CPUs.
> lscpu (from the run's raw data):
>
>   POWER9, altivec supported
>   CPU(s):                160
>   Thread(s) per core:    4
>   Core(s) per socket:    20
>   Socket(s):             2
>   L2 cache:              10 MiB (20 instances)
>   L3 cache:              200 MiB (20 instances)
>   NUMA node(s):          2
>   NUMA node0 CPU(s):     0-79
>   NUMA node8 CPU(s):     80-159
>
> and the first cache domain from lstopo --of console (trimmed; there
> are 10 such domains per node, 20 in total):
>
>   Machine (1019GB total)
>     Package L#0
>       NUMANode L#0 (P#0 507GB)
>       L3 L#0 (10MB) + L2 L#0 (512KB)
>         L1d L#0 (32KB) + L1i L#0 (32KB) + Core L#0
>           PU L#0 (P#0)
>           PU L#1 (P#1)
>           PU L#2 (P#2)
>           PU L#3 (P#3)
>         L1d L#1 (32KB) + L1i L#1 (32KB) + Core L#1
>           PU L#4 (P#4)
>           PU L#5 (P#5)
>           PU L#6 (P#6)
>           PU L#7 (P#7)
>       ...
>
> Each L3+L2 domain holds two SMT4 cores, so a cache domain is a core
> pair: 8 CPUs per LLC, 10 LLCs per node. sd_llc_size is 8, not 4. One
> naming quirk you may find relevant for the cacheinfo work: hwloc
> reports the L2 as 512KB here while lscpu/sysfs reports "L2 cache: 10
> MiB (20 instances)", so the 10 MB slice appears under both names
> depending on the reporting path.
> With a stress-ng sem process keeping both its threads busy,
> nr_running_avg settles at 1 (the integer average with divisor 2 never
> reaches 2), so:
>
>   !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
>    =3D !(1 * 4 * 5 < 1 * 8 * 4)
>    =3D !(20 < 32) =3D false, valid
>
> so invalid_llc_nr() lets these processes through, and the capacity
> check lets them through too: with llc_bytes =3D=3D 0 a zero-footprint
> process compares 0 < 0. Both gates pass, and the processes stay
> aggregated.
>
> > with scale =3D=3D 1, one shouldn't see all threads on 1 SMT4 core,
> > while other cores are completely idle. That is expected behaviour
> > irrespective of SMT value.
>
> To be precise, the packing is node-level, not within one core: the 32
> busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
> its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
> empty (32.0 / 0.0 placement samples). Without CAS the same run
> spreads to 21.2 / 10.8. The cost is staying confined to half the
> machine with SMT4 sharing.
>
> One more data point that may help: we ran the RSS-floor version of
> these fixes (the precursor of patch 6/6, on a RHEL 9 backport of the
> CAS series) through CI on both IC922s, and it does not recover the
> sem loss: the patched kernel is -20..-23% vs the same backport built
> without CONFIG_SCHED_CACHE, at both 16 and 40 instances, i.e. the
> unpatched CAS level, while the same kernel recovers the analogous x86
> case (lulesh on 2-socket EPYC 7542/7502: -0.7%/-0.6% vs the CAS-less
> baseline, from -13.5%/-12.5% with CAS). So the RSS floor closes the
> zero-estimate window on x86 but does not restore the spread on
> Power9.
>
> A same-boot A/B on the unpatched backport (CAS as in v7.2, before
> these fixes) points at where to look: with aggr_tolerance=3D0, where
> both gates refuse every process (scale =3D=3D 0 makes invalid_llc_nr()
> refuse all), the threads still stay packed, while enabled=3D0 spreads
> them. So a CAS path steers refused processes. From reading the code,
> two candidates: the balancer-side checks migrate_llc_task_wrong_dst()
> and migrate_degrades_llc() in fair.c, and the fact that the refused
> branch of task_cache_work() resets grp->cpu but never
> p->preferred_llc.
>
> I saw your "Move powerpc to generic cacheinfo" series today. If I read
> the cover letter right, it is the missing data layer for exactly this:
> with struct cpu_cacheinfo populated, llc_bytes stops being 0 and the
> "disabled on PowerPC for now" state can retire. Two things our IC922
> data suggests it does not cover by itself: the zero-footprint window
> (a process that never takes NUMA faults still fails the capacity check
> open even with a real llc_bytes, which is what the RSS-floor patch in
> Chen Yu's series addresses), and the residual steering above, which
> lives on the scheduler side. One thing worth testing once both series
> meet: with a real ~10 MiB core-pair L2, the small-RSS sem processes
> would pass the capacity check legitimately, so the packing outcome
> will be decided by the balancer side rather than the capacity check.
> We can apply both series as posted, without waiting for them to
> merge, and run the combination on the IC922s: your cacheinfo series
> first, then Chen Yu's footprint series on top, and the same-boot sem
> A/B above (enabled 1 vs 0, and aggr_tolerance=3D0 for the refused-
> process case).
>
> Happy to share the placement and per-task NUMA-fault snapshots, and to
> run any experiment you want on the IC922s.
>
> Jirka

Apologies, wrong thread - this reply belongs to the sched/cache
series discussion ([PATCH 6/6] sched/cache: Use the RSS as the
footprint floor until the second NUMA sweep). Please disregard it
here.
