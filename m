Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797867249;
	b=hLO93AYcvyKqrRKJzaXeczyJeEjiXqgglr9+yFlvWLqTppRC39xONbqQPjf5OiAEhe9V
	 Ti9u6uqKXc4afxPxinnb4c+Qctenld4SSlC18uTuWMyxePpkSWP9VvOQGaT9qN/j/qXZ+
	 djygXPO18JFcL9wigF0AdCaX44r5NwWunnIVnPRnPHaHOZ3luZk9Av9PE4DbuJaxexCug
	 nH7NUER7on16QkIUSeue5nnG20vQ+/dxQRDyO3OYSbV5udTiPkmjKizwohenPzp9Rc6zp
	 VWecjQFKVfiJ35q/eY315ZhviD05/loeKYJkA5dhKzxVglMGy52umY/fiyY01JnYNtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867249;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qmt6G/nH7QmKiD148goD9JRRzCE9j+SY5OQ8oqXbAYY=;
	b=Qm4ikLoGIOq4fMLTJu6s+BCfz9wuD6ForgZBSJGo5BlZwSnK2m588IlNtDHuLRuoLCPS
	 /UhzZ/hXGB9D0RcujuZUdkoimGIqKtZt/gFP4LpQn7BJEjslsmxcJdNAZ0UCnT9iXHH9G
	 1Fm5sroY/f20ItxvspugZspnxzAssntqLyjMbLiR24CEdNRrUvq1Jpa3JGC+6IpY4eoGK
	 h8S4AuLildt8PSZN7fzikXp6LF8W8NUGP5RBB1oxVszr/8WDwqguYI1kWw5wxNdREdbWz
	 5N9UA9e+r2ZdLEZQMoCqh0OfR2sYh9Mxhb2uAzWiwHASATqDyIRjEIbpYvEyRsx/0uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fte7mR27;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kXML9UcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE105606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE105606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fte7mR27;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kXML9UcL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797867247;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qmt6G/nH7QmKiD148goD9JRRzCE9j+SY5OQ8oqXbAYY=;
	b=fte7mR27pNS/HnpXGQymulfWuFgJ6HQJ90iB197JNa5Dwje8cHP0evti3BF2HVRowa0RNk
	7nfUODR+wgrA/2tfnaSb+YSqHK1DBQDT+V+t827swYsbdkcG22GPdix3iAFnV83MK9MYCw
	ebn/cO2dwq+e0ERQKDBH5IVavIIqRyo=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-447-IWY2IKtxNMi9tT7fKKu8-Q-1; Mon, 21 Dec 2026 15:34:05 +0000
X-MC-Unique: IWY2IKtxNMi9tT7fKKu8-Q-1
X-Mimecast-MFC-AGG-ID: IWY2IKtxNMi9tT7fKKu8-Q_1797867245
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1dbee1f1cso759065e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:34:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797867245; cv=none;
        d=google.com; s=arc-20260327;
        b=WjwPzscvoTd2UM9kNFdmG7TSPoROkVXF9ZRFsu4tQQDajVwTZqtxHi5Xj14BaVlr6a
         gysm8DVBnXi5OaiVS8XueY2fLO/OHJX+hcLtfVjycbTKV92izIdS3GNICtgm77M2SV3s
         gg0xzX8tFACuCRKhU+Na/bnWyOITEL/xDXzkHL4rO5vInPInx8f2iBp0YyZCLxh+Koa2
         a4G5PFYROQ+bSzZnq61QKtP3Izr435hHLkTRTy0/0AlwZBDgV6mG/YJlx8hEDnM8QvLN
         7dbnJBnUawY6jrLGUzdcfXdy1QQhZvF0fG6BIcziBdgeqlW8gE5TCCSS0MDPDf7P5Yh2
         bDPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qmt6G/nH7QmKiD148goD9JRRzCE9j+SY5OQ8oqXbAYY=;
        fh=ml7y+1CKmTzmK/jcciBfCEL2y4q/O92DPOaoqks5og8=;
        b=gxZuLGYY9pqsYLLuA3Ylc8CrzR8SHplx6d7W1lqRC6lfTYbdnkAHShZElCAYQk1S9q
         O/9md8H78PRNZCBmfYn9D/vt0Q+wXksQ/vzqtvK/aYN7tMzMtemogrdSWk3vPL7TcT53
         tZ88fF6DsFYrZODxZydcco6OTrJlTP4QLyJXOUW7akwCoqsBftQIfzw5ycTnF+m2ClXg
         aTSDcs1Oj6kHDU28di6VFMZXcxqdwx4gzvBkk2yOksP82idOltFm4mfm6nfEs8HP5wSL
         NYOu8KKis6fS5bxrpfTt2MdFtiKQXWHLgEIq5DK7UOyPl52qSyvAfzGBfHlJ4C9NTOYT
         p4+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797867245; x=1798472045; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qmt6G/nH7QmKiD148goD9JRRzCE9j+SY5OQ8oqXbAYY=;
        b=kXML9UcLul41ywI65jfVubJtrYfZOf9Dciezd5F7qPSxKej+WmHs6RMgrqt/gDOSuA
         Cm1w4uS7YNjTFRMp9Duj7mcUjywN5cgFazbZwA2+/DzACxJIvgVfn4WoKAvDn35DhIq8
         6+Nt3TYCpoy6pxOeYaWjLddFyiaCIouis81tuVocC3bw7MX33lkwbrEMy5mXfkgxoIIn
         IMW/C7ERleNRUafK2bBaGfEBcfdw1EnIz9WyW3yPaq8Kzfnga0QQM0xJ8QiSFYtdnyOr
         bC137i7zCdwldqFYvB++Ki9bD30/Px1E74JARTpHlSQys0a5aVo/MEX8TVUdwPY0KV76
         g6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867245; x=1798472045;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qmt6G/nH7QmKiD148goD9JRRzCE9j+SY5OQ8oqXbAYY=;
        b=ajJc4z9IxbQWJ/UOgEFhPuUT/tU3pnUisNtVuHM5uMJQ8nvqXgDwi191LdMzKGeO56
         hiJLvjBLdfUfTH9aaHwQ7bU+ceoa7oexlARCcJ29gvSoiHMBUE1D38QsBly2/pENeefR
         CnsrCV6IOC/0yLRt0DCip+jWZTfJSq38hthLVBuYRL3M4hpJj3jWe0CYmekFprYyRYiN
         3qHcIikuwytgN+M09KSFr9zT9N4zH4IfRk8JAWKwxyrGAmyn6yYEVlmw+66mwhKmQ8nM
         0kZdo9nBHY1coM8zwM5fJ1Ln8qEq+m4oppMuNPIrr5ET9diJdhok05aQcripME7Jcd8V
         kTCw==
X-Forwarded-Encrypted: i=1; AL+hErEbJKaGsmlcT2ekKCPm7lLOQ5iboGsopMeEGOiHcXGg78hXE5k9QEJpyswuOfrgrjngOaY1QaqCI9rQeyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXOxbUhgoE9r57U9rnveAS1zN89V3cqBV13wCNZ52/Tw4BP3lE
	Q8La3hZbcNkchdyu+QPLRa6JPNmjXabG0tQmfvbuNb4YZo/bFnVVCfiH3oUJ9AuoTefem9w7hru
	27EKzDDKedhXaOH4b5W+u+Z64VBModJVwQDOHbTLb7n9fniYhVhndXMFnP9VlyTb11UCQ7xiYwY
	2wJwX6YR+MZ980tORE12XWMyiZZHOWB8DREArMyqavRzsI5+qS7u4=
X-Gm-Gg: AZFdTZd89Svzjd5Lulg9r0lZE3iN3zbQI9eM9Igwcu6O1/Dp/eab/h2GqSgxwoVvJt7
	NQfqwPIhgeFWoB2MjHWAskY4jL2sPcKQYg+pi8FaIIhVUd2TKPJvmSuVW0G9feMqxaCX9Hq8fH7
	4ukei7F4kK0UPp7/5oMIjIVF1QDY7wPOgC0WAsMTY+ZevoI93p4gS8mQPovvjzvzfVOI8=
X-Received: by 2002:a05:6122:62e8:b0:5f0:3a96:d156 with SMTP id 71dfb90a1353d-5f1d9dd465emr2235424e0c.7.1797867244861;
        Mon, 21 Dec 2026 07:34:04 -0800 (PST)
X-Received: by 2002:a05:6122:62e8:b0:5f0:3a96:d156 with SMTP id
 71dfb90a1353d-5f1d9dd465emr2235393e0c.7.1797867244288; Mon, 21 Dec 2026
 07:34:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com> <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev> <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev> <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
 <ayVEYKSx7ZYzgVNi@chenyu-dev> <CAE4VaGAW7Lu+gQHCQ4DMDUrPS4kLKeGiYmfWyQ=9HdPbFh2VJQ@mail.gmail.com>
 <ayZgw5nw2kDLoYW0@chenyu-dev>
In-Reply-To: <ayZgw5nw2kDLoYW0@chenyu-dev>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 21 Dec 2026 16:33:52 +0100
X-Gm-Features: Aa3M54qxGbbWUOxfkXQFKD_5PdZeaH1SbcWjJXpfP-CZQ2KPXDoEv9PfhCdP7xw
Message-ID: <CAE4VaGBb_T+cFEcbYWvsZhK1j8Y=P8X1R4r7i1ExYFh8tk19Tg@mail.gmail.com>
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

Thanks for the quick follow-up. The short version first:

  - Your Dec 18 changes (the SMT-scaled busy threshold and the
    nr_running_avg step) are the big win: stress-ng sem on POWER9 went
    from up to -24% to about -5% for up to 20 instances.
  - Your asymmetric step is the right design: once the processes run,
    the average never drops to 1 and no process gets a stray preferred
    LLC.
  - The remaining ~5% is not aggregation but the cost of
    account_mm_sched() on every update_curr().
  - N=3D40 still loses 15%, from a startup window that neither version
    can see; your visited_cpus idea should close it.

Details below.

On Sat, Dec 19, 2026 at 11:58=E2=80=AFAM Chen Yu <yu.c.chen@intel.com> wrot=
e:
> I suppose this is the expected behavior or trade-off that, for a system
> where each LLC has only 2 Cores, the bar to do task aggregation is relati=
vely
> high to avoid resource contention. Not sure if other powerpc has LLCs tha=
t
> occupies more than 2 LLCs.

Agreed, and our numbers support it: on this machine co-locating the
two threads of a sem instance gains about 5%, while two busy threads
on one SMT4 core lose about 30%. As for other POWER systems: per
Srikar in the "Make LLC id continuous" thread [1], POWER7, POWER8,
POWER10 and POWER11 take the L2 as the LLC, and that L2 belongs to a
single core (an SMT4 core on POWER10 and POWER11); the arch_llc_mask()
you proposed there encodes the same split. So POWER9, with its core
pair, has the largest LLC. Elsewhere the LLC is one core, where the
thread check refuses practically every multi-threaded process anyway,
as Shrikanth worked out earlier in this thread.

> Good point. I would prefer to bias nr_running_avg toward the increasing
> direction rather than the decreasing direction. And yes, we can even use
> cpumask_weight(grp->visited_cpus) to estimate the active threads after
> "sched/cache: Reduce the overhead of task_cache_work" has landed.

We tested your asymmetric step on the IC922 (same RHEL 9 backport as
before, symmetric step replaced by yours), and on top of it also
seeding the average with the first sample (with your step the average
never returns to 0, so 0 marks a fresh group). stress-ng sem, CAS on
vs off, median of 3 runs; differences of a point or two are run-to-run
noise:

   N  threads  before  Dec 18  asymmetric  +seeding
   4      8      +2%     -3%       -5%        -3%
   8     16     -15%     -6%       -4%        -1%
  10     20      -8%     -4%       -6%        -5%
  16     32     -20%     -5%       -6%        -4%
  20     40     -24%     -5%       -6%        -7%
  40     80     -20%    -14%      -15%       -15%

("before" has neither of your Dec 18 changes, "Dec 18" has both, with
the symmetric step.) NAS MG class C stays neutral in all versions.

What the asymmetric step changes is the mechanism: from about two
seconds after start, nr_running_avg is 2 in every task_cache_work()
sample, where the Dec 18 step dropped to 1 in 4-13% of them, and in a
12-second trace at N=3D40 no sem process had a preferred LLC. The result
no longer depends on what a snapshot happens to catch, even though on
this machine those snapshots did not cost throughput. The seeding adds
placement on top: up to N=3D20 it matches CAS off (N=3D16: 19/13 threads
on node0/node8, CAS off 18/14, asymmetric step alone 26/6). Seeding
does not change throughput or the N=3D40 case below, so I would not
push for it, but here it is in case you want to try it; it replaces
the plain update_avg_scale() call in task_cache_work():

        if (!grp->nr_running_avg && nr_running)
                grp->nr_running_avg =3D nr_running;
        else
                update_avg_scale(&grp->nr_running_avg, nr_running);

The remaining ~5% up to N=3D20 is the same with aggr_tolerance=3D0, where
every process is refused, so it is not aggregation. A profile shows
what it is: sem calls sched_yield() after nearly every operation
(about 25 million calls per second across the machine at N=3D16), and
each call goes through update_curr() and account_mm_sched(), which
takes rq->cpu_epoch_lock. With CAS on, account_mm_sched() takes 1.1%
of all cycles and acquiring cpu_epoch_lock from it another 2.6%; with
CAS off neither shows up and nothing else grows. So every task in a
process with a cache group pays this on each runtime update, whether
it is ever aggregated or not. Batching the accounting, for example to
the tick, or avoiding the lock on the local path would probably
recover most of it.

N=3D40 is a startup effect. For 24 of the 40 processes the first update
finds only one of the two sem threads on a CPU, although both exist by
then, so the average starts at 1 and those 24 get a preferred LLC for
the first second or two. That is enough to slow the initial spread:
started on node 0, about 10 threads leave that node between 4 and 15
seconds with CAS off, about 6 with CAS on. Neither the asymmetric step
(the average starts low rather than falling) nor the seeding (the
first sample really is 1) can catch this. A visited_cpus based count
should, since both threads run at some point during the epoch.

> As for keeping the previous preferred LLC, once nr_running_avg is
> handled properly, the sem processes are rejected and do not reach the
> LLC selection, so it should not matter for this regression.

Agreed up to N=3D20. At N=3D40 the processes above reach it once at
startup, but with a visited_cpus based count they probably would not,
so I would leave the tie-break as it is.

[1] https://lore.kernel.org/all/ahUogeqIq5km7JSr@linux.ibm.com/

Thanks,
Jirka
