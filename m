Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562826;
	b=Aovgd9EDEvIal3vfbRI4wsIcxcWCUzVYnJguRcPVm6T3e/LWzI2yOARybVtSd+m9g1th
	 HYSqMyOcfUZp9ZK1jHcyn7m+qZ+/5lIt5urkZmwTfc/9DS+yczpPwRC0HGx9jAp5zXVfv
	 GAZuAnT1zNPiYqyXmAMWjMkA/PoKrvM9VP1KTzmBuAUSpM+LG0sMZbgOCpAq6JI/HkXzz
	 ecJERNi1tUiliyjVxV9TDNKcuONbIb9hetJQv1KlBOX8UQ4H89BQsX/kRTNFC1Gj1bMPj
	 PexXamJU3DljRqhBDRugcdtu+U5VHGW/oGV73JC7LO0OlGaRS66YTggsIzfW/DH1HmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562826;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=yJyLPmhLQhxvIUwP+10qF4RkgBKwdv7Va/aG/tpvuG4=;
	b=iL6FUJuETuX0jleKiG7DAFyFTijZRjk51tGukfyxencFTuYgLmIIvqU0LNheHrGy2Dop
	 g6JaJrCr2S3nkUozy6jV12IyoQazOFg0F7rjfZRQm6JxSMwHrZGERYK6sSXKc2Eo6oCQy
	 ToEop83OrBg6t/u0uEcim05tPnl6rp7lxOlPosqidk4t5dge9MQj/sgUakG7LAfIq+m8j
	 Oxwzl8/yE+kTRVsPG6i5mb7s3MKZg5MtfkTp7f4CMaxxkiVAjZf6iyvei2LgO/hT15uQU
	 WFU3QvMYjDA/l/oFi8JrbUYv9LX0kcZAcItdlDTCTMp/0yehQkLo4WlzMD0V06uxB7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2DgeAAz;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MreXvdtK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70C3606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q2DgeAAz;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MreXvdtK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797562824;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yJyLPmhLQhxvIUwP+10qF4RkgBKwdv7Va/aG/tpvuG4=;
	b=Q2DgeAAz665jbyfPofi1+sgIka8/D6kwsNvQQFY16A2WZHOyEqvwUVfyAXuI3japE8dLPf
	THKEPvIfUQJDLcHb1Y50gA3ZAwF6vAPv/6OmNqkc0O6msJv6dHChGVt5XzLMIhDQVc47AP
	u0zrJSSLsfms3pLbvTeMeavs1sXXO4w=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-155-PeUbZEJ5Mh6OQ_qPMeNxjA-1; Fri, 18 Dec 2026 03:00:22 +0000
X-MC-Unique: PeUbZEJ5Mh6OQ_qPMeNxjA-1
X-Mimecast-MFC-AGG-ID: PeUbZEJ5Mh6OQ_qPMeNxjA_1797562822
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f19a992652so1153233e0c.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:00:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797562822; cv=none;
        d=google.com; s=arc-20260327;
        b=S52vJNHx8ohiy7IZGWW+q1ZRyDSYbZ93lt49cqU+1PFxt1UyPwgpQVaDFyqv7ok7e4
         h5E+QgOS/EqYNH4u/RXX55haTnO8E5aYwMNloBf79wk3q+nEQECfIXFuaM9S0mVJ9L2z
         laeaTYoU+ayavjYKntB6Ts/2gMKwlONXvMV9VJqsKnpbGBe2soXtlA25fXaHfiFeTlo6
         JQCyXirl4n+KK3cMFibh4YGfZE7qW9XVqM877zcVIKyNVuUurTJxslVKk9zAGxDcWm+V
         taNdrlxs0OnD3TSlfzs7G133Ex0LUrutVApIK+6qRIghjftH7eQftCf22vVWFpUqQlUp
         XJYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yJyLPmhLQhxvIUwP+10qF4RkgBKwdv7Va/aG/tpvuG4=;
        fh=jHtLF70il1o4oda+iD8+KKM2UdVtnUDii70AE1BU2EA=;
        b=iuEZa0TNBGiEw0uYF6LQGcZV79l4QYHcM759WmTBC1sYTKclLA/tV+5nuIhFASmxOd
         bRsL6m/HClT0lty4pvWI8gU7RXc95eNGhnzpxTyG3x7LWBlsAOFr4SpQG3yVJj9TRw3J
         pIMW82mQ22J/C0JNGJgvVwIwTJ/8+Urn4dCnnKsSGDmkV8sMl/AyyLgzrbNHlN2kpcUR
         6oZfI1+7wE2kMu/9KWnklZHl9cPaFZ2TwVe8kNsiztaGko10nw1g12JseeL8ZzmPRtud
         7/WJ6nSpKQxJ+D5MqOk6IzNIqgs39p7rJCkVejHlBdyEf8JULlAcDM54G2BSVdie+Wdm
         Y+nA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797562822; x=1798167622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yJyLPmhLQhxvIUwP+10qF4RkgBKwdv7Va/aG/tpvuG4=;
        b=MreXvdtKQRGjm7bCIviWxD2rzA148iBDj5IlG/6DOnOMY3+evXWW7yZlIIotIJlW9X
         Yme2yL7rul8Y8D4xQB0+VCwrgHit0IVrPSwb5wRlp5QDH8CRERtVaOJgpTpZJhWFaZ1e
         EzqFZeFnljffZ+ERxpDbpPHKeeFK5chbTdHw7Nc90p6Ndv7QFNLwxIdHIyjK48XJoMUN
         6Si2W2ODHOwyDwJ7stoANtBVG+Fi7R3PKTC8ap1IYDCNuEXuCdfg/COm6TMG8H3vzdBV
         MLvWiAlM4E1r7rApOld7NxUZblDemVq2LDmgbxYl68rsOuyFYCbODXZBpjVIbkGvWsHW
         EtfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562822; x=1798167622;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yJyLPmhLQhxvIUwP+10qF4RkgBKwdv7Va/aG/tpvuG4=;
        b=pFQpM+03Np0YlGnJJKUWrGCYbcuAbtADj2E3R+wFai4eZm477wXdMhd2P8FHY7oaDL
         EAFFbrA8W3LrnCMu4QsOy1AAYI9nNgN33jP6vXIt3xA9OiocM5rMlemDsZmPYDHgjnMJ
         yrWQ6I1HSySYtX/n0+YIFsO5kEqzWsImekWD9d2OZ8KukWk73HGzjI0X0joYv6UmqOTv
         8a6HijHec8oaCpv4uBZ3RcDM2cSmfLOULx3S6iqgD77QwADEJrReTuaQBCwWYf/DzG94
         nwRl9zZPgkHZytoiLrPK4O0yMu0OmBo/f6BCzkr5gjkUnUYqZTM3j6ufbH48E+lpSIqW
         Pr1A==
X-Forwarded-Encrypted: i=1; AL+hErHRFeRKTC31dp6aogQA2Iict03PWnZLIryTAh4wHNMjBut2Ep3UMWXLqwnxSPdZBnHTN5qRbmS3J3yFtvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZjC5ASRo7TV6E/c46MJ31+nHXp7YNOcWblv1ydgUEbC+qtTVr
	BBo0ezYA3xUa0L90nbDpQCzObttP7iztl2xUG3HLVwI8060Qr/Mk2R4TCbJeHeWEhNV45oGEecF
	E7hOZjcYIU1ske9kLc+Cdc9ibgKdWY2dtNQD/fORiOM8z7l2GKCaaIW/qOj7Hv3rhxtBStZBUEW
	Y4qPMmEObmUOzjq8hyH1DM5mrJliSv1UecJiiQ02vE
X-Gm-Gg: AZFdTZdKFuUV5JYKfpfeVMHjlz7Zmr02AlUBnA3DZi4YhvT2VsdXKpCsL4hRtAF3GZx
	vcr+t076gqY6LrIILg/oCmovA4nPfFoUqDw/ovrqsed91yTP8m3WUzjwZV2uEOvVEeVjEyWzxBY
	/Vo6e0AXLug02Qe1caVbjno1xKQoSVWb4t66KliTjgVBoH+23h29qzWTsWKc8liCcku4A=
X-Received: by 2002:a05:6122:178f:b0:5f1:aa36:bde1 with SMTP id 71dfb90a1353d-5f1bfb551c9mr2282408e0c.13.1797562821951;
        Thu, 17 Dec 2026 19:00:21 -0800 (PST)
X-Received: by 2002:a05:6122:178f:b0:5f1:aa36:bde1 with SMTP id
 71dfb90a1353d-5f1bfb551c9mr2282390e0c.13.1797562821435; Thu, 17 Dec 2026
 19:00:21 -0800 (PST)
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
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com> <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev> <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
 <ayPS74A51duCV52t@chenyu-dev>
In-Reply-To: <ayPS74A51duCV52t@chenyu-dev>
From: Jirka Hladky <jhladky@redhat.com>
Date: Fri, 18 Dec 2026 04:00:08 +0100
X-Gm-Features: Aa3M54oM6R8iUQMVSgyypvrlq0-OUMsti_ea7f5uLP-VQLxkR1519AUH3xr6y5A
Message-ID: <CAE4VaGBNw4ZzGGbOv6BXJSRxwqMenh0U4hJWjsbCANJ6E5dMGw@mail.gmail.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until
 the second NUMA sweep
To: Chen Yu <yu.c.chen@intel.com>
Cc: Shrikanth Hegde <sshegde@linux.ibm.com>, Tim Chen <tim.c.chen@linux.intel.com>, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org, 
	Hang Zhengyang <hang.zhengyang1010@gmail.com>, Jemmy Wong <jemmywong512@gmail.com>, 
	Phil Auld <pauld@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chen Yu, Shrikanth,

On Thu, Dec 17, 2026 at 1:29=E2=80=AFPM Chen Yu <yu.c.chen@intel.com> wrote=
:
> I did a similar test on Intel Xeon with current series applied on top of =
sched/core,
> but can not reproduce the large regression. Might need Jirka's environmen=
t for
> investigating why it failed.

Thanks for trying it. The short version first: both series work as
intended on our machines.

  - Your footprint series removes the NAS MG regressions we reported.
  - Shrikanth's cacheinfo series gives POWER9 a correct LLC size, and
    cache-aware scheduling then behaves as designed there.

The sem loss on POWER9 is a separate issue that neither series
causes. Your box lacks the two ingredients that matter: a second
NUMA node and SMT4. Details below.

Setup: one IC922 (2x POWER9, PowerNV, SMT4, 160 CPUs, 2 nodes), RHEL 9
kernel with the CAS series backported, plus your six patches,
Shrikanth's v4 cacheinfo series and your Dec 16 p->preferred_llc
change.

A correction to my Dec 14 mail: lscpu prints totals, so "L2 cache:
10 MiB (20 instances)" means 20 x 512 KiB. The kernel builds SMT
(4 CPUs), CACHE (8 CPUs: a core pair sharing a 512 KiB L2 and a
10 MiB L3), PKG (80 CPUs, one node) and NUMA, so there are 10 LLCs
per node. With the cacheinfo series llc_bytes is 10 MiB, as expected,
so the !llc check plays no role below.

Footprint series: we compared 7.4-rc6 based kernels with and without
it on four x86 hosts (Xeon 8558 2S, Xeon 6740P 2S, Xeon 6960E+ 2S,
EPYC 9754 1S), CAS on vs off on the same boot, 8 runs each. Without
the series, CAS on slows MG class C (3.3 GiB) by up to 67% (EPYC,
8 threads) and by about 20% on two of the Xeons. With the series,
class C is neutral at 4 and 8 threads on all four hosts, and at 8
and 16 threads on the IC922. MG class D (26.4 GiB) with 16 threads
improves on the Xeon 8558 and 6740P from +20%/+28% to +8%/+16%, but
its run-to-run spread is large, so we cannot tell yet whether a
residual remains. My Tested-by for the series is in a reply to your
cover letter.

sem is a different case: its processes are small, pass the capacity
check legitimately, and the RSS floor has nothing to act on. That is
also why the floor recovered lulesh on x86 but not sem on POWER9.

> > I am wondering that too. Maybe different number of --sem based on the c=
ore
> > count and numa count might help.

stress-ng sem, real-time bogo ops/s, median of 3, CAS off vs on on the
same boot, placement of the busy threads sampled mid-run:

                                       CAS on placement
   N  threads  CAS off  CAS on   diff   node0/node8  cores w/ 2+ thr
   4      8      9.4M    9.6M     +2%       8/0           1
   8     16     18.5M   15.7M    -15%      16/0           3
  10     20     21.9M   20.1M     -8%      20/0           5
  16     32     31.4M   25.2M    -20%      32/0           9
  20     40     34.9M   26.6M    -24%      40/0          13
  40     80     44.8M   35.9M    -20%      78/2          20

With CAS off, by mid-run the threads spread over both nodes (17/15 at
N=3D16) and do not share cores below N=3D20. With CAS on, both threads of
an instance share an LLC as intended, but node 8 stays empty and two
instances often land in one LLC, i.e. two busy threads per core.

Pinning (CAS off) shows why the trade-off differs from your Xeon:

  one instance, threads on the two cores of one LLC     2.55M
  one instance, threads in two LLCs of the same node    2.42M  (-5%)
  one instance, threads on one core (SMT siblings)      1.76M  (-31%)
  two instances in one LLC (4 threads on 2 cores)       3.21M
  two instances in four LLCs                            4.76M

So on POWER9 co-location gains about 5%, while sharing a core costs
about 30%. On your box only 18-24% of the pairs shared an LLC with
CAS off, co-location was worth +182%, and there are no SMT siblings
to share.

What we would propose for SMT4 and wider:

1. Count cores in the LLC busy threshold. The comment above
   can_migrate_llc() says 50% avoids saturating SMT2 "and it is also
   a safe cutoff for other SMT-n platforms". On SMT4 it is not: an
   8-CPU LLC has two cores, so 50% allows two busy threads per core,
   the placement that costs about 30% above. exceed_llc_nr() already
   counts cores, since it scales the thread count by
   cpu_smt_num_threads. Doing the same in fits_llc_capacity() keeps
   SMT2 at 50% and gives 25% on SMT4 and 12% on SMT8, for example:

if (cpu_smt_num_threads =3D=3D 1)
aggr_pct =3D aggr_pct * 3 / 2;
else
aggr_pct =3D aggr_pct * 2 / cpu_smt_num_threads;

   A per-LLC core count instead of the global cpu_smt_num_threads
   would also cover hybrid LLCs and runtime SMT changes. On the IC922
   this equals overaggr_pct=3D25, which we tried by hand: the core
   sharing disappears at N=3D4 and drops at N=3D8 (-15% -> -5%).

2. That alone does not help from N=3D10 on (N=3D10 -11%, N=3D16 -19%):
   node 0's 20 cores are full, cores stay shared, and node 8 stays
   empty. It is the LLC preference that holds them there: at N=3D16
   the threads stay 32/0 with numa_balancing=3D0 as well, while with
   aggr_tolerance=3D0 (every process refused) they spread like CAS off
   (20/12, no shared cores, -5%). The matrix in can_migrate_llc()
   should allow moving out of an over-limit preferred LLC into an
   idle one, so something else keeps the processes on node 0; we have
   not traced what. One idea: when the preferred LLC is over the
   limit and its node has no room left, drop the preference so the
   generic balancer can spread the process to the other node.

More generally, sem shows that some workloads lose even when every
gate works as designed. Longer term, a per-workload opt-out (prctl or
similar) would give users a way to handle such cases.

Thanks,
Jirka Hladky
Red Hat
