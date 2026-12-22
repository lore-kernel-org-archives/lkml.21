Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797977351;
	b=KJXGnc10SsSD7Qkvfz7NvdZPQf6F6EO7I5BOkrusQXPyAM/WXNqiZoonuqRiBJcycloS
	 tfBVjH8hCjXLHnOcGPQYkHT66IYSsOgV0elsII8ZQQEccNNU5jckdwfywepNaSrfWctOw
	 jud+cVWhp4vfo+/WocetS6ZbgPgwWMujg8gqt7vf5uHdEPOvPvLUSgj9Btw8OQS0OZ+rB
	 mXJUTGzMCgqIqotd337QcrqWMdo7sLuEeDq/vOTyRNR1/DUW4O5mMbhSQCa/T7asvYkFL
	 zngGuj4NBxlh8pH+VMQ6DRxui4XfG7Y0qek0I2H9paPMumpY9+Z9GlNnqMZxr7F8ZMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977351;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Msmzc0StjL41e6GGOJzfFha0nlj+W2I0ne2X8NLXu7A=;
	b=teLUiaAlEDyu+PPnY+kWvk/vISeOOvBoUbjhx0FdG+icGmTIrhzTAhZzrwAKv7bHtyPz
	 VGcqxnWRdbcsOIHgtpTBeL/aPcjqcK+IFZuQL+9xg86AP37Ui47vhNOowJALBUSUpie0U
	 Kk2+cS9dN4bWJJzEiE5Mpbj3wtk/ah3jZ6DaesIdEyyx2TKRoqEs76HxpE+7uE24Ehhxr
	 JCQIEB3onTPT0AkEpvyyFgbljm6dpRi6NK4yfyCBeCJqwOz04DbsYu7DMWjWBaM2hd6+w
	 D82PRHGSVbzs0xAGflBBAiv56e+rPsvFMdnLEYvMK9vNvikMgYn+GnaemLF+VW7FCDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=da1vvGXN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TH6b3mav;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46331606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46331606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=da1vvGXN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TH6b3mav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797977349;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Msmzc0StjL41e6GGOJzfFha0nlj+W2I0ne2X8NLXu7A=;
	b=da1vvGXN3TqilKAvADXwo6zkQIZkyM92X0ptktSd0c9LwGrcDVzygRmlAKDwCX9KKKPNbH
	MuTgIAVFRPiVW4IiFO4Ln1gAznsA6aR96tDxJkLMs6dv0BYtjuQ9GdyzW0OK5fw2LGD9nl
	k2WakUk0AEMMCDCsgh1V7T/cEojPNxE=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-224-Vd-uQvNENZC1-GzIpzJN6w-1; Tue, 22 Dec 2026 22:09:07 +0000
X-MC-Unique: Vd-uQvNENZC1-GzIpzJN6w-1
X-Mimecast-MFC-AGG-ID: Vd-uQvNENZC1-GzIpzJN6w_1797977347
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f030d05640so783014e0c.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:09:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797977347; cv=none;
        d=google.com; s=arc-20260327;
        b=qoySqQlsQrQO6KFPSuiC3gIZyMdupwHGW/w+O9V4Eg6xgisIbALNlAKlE8YPPpdM+u
         2qZpvXVWGaj+r7T0pXYhBtDFLVVtQTBG30ps+dKaRNmrKyeTxH0u5i+U35G8PKua38dq
         a8mHQ42JsUA4sXvpSF4kGxGcrNHg+v4OsjRk5w5/Zd6DTyYdczbX0P55hr0MTRA2b6Nu
         NuCipSm5eIVTLF28up6dUxYYvkLP0d/J7f+wiv7RhVsFLM10JQiZuZGvv1tI4KRw8Z4B
         ZfE2CgBljMoVT3DFfdVhoaQPK4ubv0GSDvmFuZkRkwW0uVKxIpj1kThdtdzetVXfslfT
         0XwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Msmzc0StjL41e6GGOJzfFha0nlj+W2I0ne2X8NLXu7A=;
        fh=BbqMsVdEtNH2iz/7GJ6SHJLM3Ui4ieMZUY2KO17odzU=;
        b=WRieHsmg3tast+zeZl3NLvbPzMUhSmIndgPzCNv/cHTH2ygTiZ/vED88jfb3p+p/gg
         q53rLcXoplPwN3O6aF57xQWj2Fsc06MseWj7K98HvjpJqh+fbW2HkvejqMmVYcqqWwPr
         wZLPPilurEfVRg9jp5RnmcgaAWXkV75/8KlRWJyQeTuevQK3tUyuxfkUlbT0qOmLovGJ
         SVoVdLGdDZT9Aj2e6ocjmfn0+Rq0Wnhuhh5HTp+rfXtX2mkhsW/7v7YewbSRcTVnG8AB
         LSlKOilqMeOMQwqsWc/2S+valiHGw/XlGt9iU3Gazsz2v+NKcytl2jAlmYryNhDiI/tI
         Ntnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797977347; x=1798582147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Msmzc0StjL41e6GGOJzfFha0nlj+W2I0ne2X8NLXu7A=;
        b=TH6b3mavHD+90nJCF3QDu0aWiZ1xzLqq0o1PQXbQK9SbtEbIqd1cEYPagcVGg5CSaF
         kLVSVQQFhmxBqhk4n6DdF2ChsBGHrEyl6ofcxy0QOVjHROjlMD5N6r07YjGE5IQ7A/W7
         PCLdJKfODIgHArTEgriBHi4A7N2Ws6prV8ed56g3eQbqUdkdQT5sdnAbP+4zZ+lvccgy
         Nq7K2BLEzA/ZPSPVsaRH9l/O90SAuQBg8IH1iA8AcsyD6p2VVOjr2s6huyhA+uo8dYiw
         OomRPKPVq9pxV32jXZ3lxLVVA7FmdI/8TWh2rcWUafWNlTYte+zofJJEO0Syc3BjLjGW
         OrZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977347; x=1798582147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Msmzc0StjL41e6GGOJzfFha0nlj+W2I0ne2X8NLXu7A=;
        b=lVYN1QvLg/18cbQ9LcjzFsODGuOpT5eDoxVH6abRGiX/96x2GcoT4cJrMX1GIHEevv
         uNTf446QdJ0m9+TpxgXvVqVHMUylZuIFNgjhtnwIp/4uVCsbEIU0AWBx3X0CqJcBcdys
         nCgAhTRneMMgfShEY+T1tuZMVVCq9TKkYZX5vpr2I0kltyxn7BL4NCy2QJWHt43EVeGI
         6ITptOCg9MeTwShktn383JRMoD2hV5L5hUV+aIina/N7LVs1Qfirwb3cxgsuwjr73p6W
         SWfgB9XYT5ZNVkXERZB4w3pKUGEUlXlJi0CEw7erhssIsSmYq+g0saXKS7ieQdTQWC0b
         S0qw==
X-Forwarded-Encrypted: i=1; AL+hErGAMc2YBxcnb9bQfXEoS69wcwV/A1AE4PA/yFyNU6Kfh9mRonkSz5+Q+Va8b/8IWb4wwoJaO0maUchF3wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH707KrZi604AhUo0sxIi56le50fPYz8v0HnkKbki39tmWVJlO/
	p27JPG8bwWXpacZ+TrhF5cXwoWPZz1Gs7Juk7I1TFWc06ycbXvn8wi1Hm0ovTRRAw/glNtIh130
	zwnLcELwnrUOssp+4EuhfjXIB9AeY76dAuX4MaO8GFLueJFBKy1uHnQ8ep8qP3A41i7kxSQMk5b
	UQTlGVKBsNduBM9WjknPpxft7e/UXCES926O9UzCl1
X-Gm-Gg: AZFdTZc5hXdngi9GyX6XDuRX5YElA21K8XW6x3yTzimQvGuvowmK+jR8SerOS6kowfo
	01xKGulc4Kj32TH3sjOciv3rWvkIXfnewpUgQTlwrQZLDC5qZ20rbD21UKKBRdXrDmKi2uCzdQv
	wZBxyd+VXzHJBQE+JxZo4jzTAAZthf+Uiuh2qaMU5d1ly0XAI3g34giiPvSX4KzewBkOY=
X-Received: by 2002:a05:6122:3d10:b0:5f1:c7d9:b2ed with SMTP id 71dfb90a1353d-5f1f23968f3mr1279137e0c.2.1797977347019;
        Tue, 22 Dec 2026 14:09:07 -0800 (PST)
X-Received: by 2002:a05:6122:3d10:b0:5f1:c7d9:b2ed with SMTP id
 71dfb90a1353d-5f1f23968f3mr1279133e0c.2.1797977346565; Tue, 22 Dec 2026
 14:09:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev> <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev> <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev> <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
 <ayZgw5nw2kDLoYW0@chenyu-dev> <CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=P8X1R4r7i1ExYFh8tk19Tg@mail.gmail.com>
 <aypnVpzrHOQdIQ3A@chenyu-dev>
In-Reply-To: <aypnVpzrHOQdIQ3A@chenyu-dev>
From: Jirka Hladky <jhladky@redhat.com>
Date: Tue, 22 Dec 2026 23:08:53 +0100
X-Gm-Features: Aa3M54rK_NCoSi98FxT-DTMQuKavIyi2YlAUvL4ODP7fwZX4kMgwJyiqJt8PTcg
Message-ID: <CAE4VaGDAinKqSm-nzd2vG8MZ-5s464=UBQygyjmL_cXR9y9y+g@mail.gmail.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
To: Chen Yu <yu.c.chen@intel.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Jianyong Wu <wujianyong@hygon.cn>, 
	Jemmy Wong <jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen Yu,

On Tue, Dec 22, 2026 at 1:15=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
> Does your kernel have 953f9fc86e54 ("sched/cache: Reduce the overhead of
> task_cache_work by only scan the visisted cpus")? Or maybe we can have a
> try on cpumask_weight(visited_cpus) to get accurate active threads.

No, our backport did not have it. Nice catch! It explains why you
could not reproduce the N=3D40 case. We have backported and tested it
now (on top of the kernel from Monday: your series, the SMT
threshold, the asymmetric step, the seeding), and the results are
good: the N=3D40 loss is halved and the placement now matches CAS off.
What remains is a small startup window, which no running-thread
count can close: at the first scan, the process has one worker on a
CPU and the other still queued, so the count legitimately reads 1.

stress-ng sem, CAS on vs off, median of 3 (differences of a point or
two are run-to-run noise):

   N  threads  without visited_cpus  with visited_cpus
   4      8           -3%                  -3%
   8     16           -1%                  -1%
  10     20           -5%                  -4%
  16     32           -4%                  -5%
  20     40           -7%                  -6%
  40     80          -15%                  -7%

At N=3D40 the CAS-on placement now matches CAS off at every N (66/14
vs 65/15 threads on node0/node8; before, CAS on drifted to 72/8), and
the raw runs move from 38-39M to 42-43M ops/s with non-overlapping
ranges. So restricting the LLC choice to CPUs the group actually runs
on removes the node 0 bias, as your guest result suggested.

The remaining ~2% over the aggr_tolerance=3D0 floor is the startup
window, unchanged: 5% of the first-second samples show
nr_running_avg at 1, then 0 from second 1 on. The commit does not
change the thread count: it is still a snapshot of rq->curr, just
over the visited CPUs. At the first scan the process's threads all
exist, but only one of the two workers is on a CPU (the other is
still queued), so the average starts at 1. A cpumask_weight of
visited_cpus would still count only CPUs where a thread has already
run, so it may not see that worker either. I don't think this one
needs fixing, though. At that point the process really does have one
running thread, so aggregating it is the documented behavior, and
delaying the first decision would also delay the gain for short-lived
processes that benefit from being grouped right after fork or exec.
It also looks specific to this startup pattern, so I would rather not
tune the policy for it. We will keep the data point in case it shows
up elsewhere.

> Ah, thanks for the profiling, I think we can avoid the lock on the local
> path. account_mm_sched() is already serialized by the rq lock, so
> cpu_epoch_lock is only needed because fraction_mm_sched() also advances
> the epoch and decays the runtime of a remote CPU. If fraction_mm_sched()
> becomes a pure reader, which takes a snapshot under a seqcount and
> calculates the decay and the occupancy in local variables, the
> cpu_epoch_lock can be removed IMO. As the overhead is around 5% in this
> case, let's do this as an incremental optimization after the main issues
> are fixed.

Sounds right to me too. Happy to test a patch when you post it, and
let's pick this up again in 2027. Until then, enjoy the holidays!

Jirka
