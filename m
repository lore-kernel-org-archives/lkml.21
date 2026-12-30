Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666772;
	b=JXZ5rb9VifoPj+xZSPlMJFW1K7kk2rYURN7t3sn1uGRdTlRhy8MZYlXB8zWdNZ9Jn2NY
	 U2lBX4uA+UKF7Py9rmcQOTaXTz4qi/taQZuHadrTGAGTZ05bvAhFWJAzXwTngp0DsCFzM
	 ogP3jKGohd3+3mWJHXw0MzH5xXOS0cQ+KKZ/hh1vm/f4flj3jzJeMWLOgL1Am2vu25U9r
	 WM492ZbIwLbIrelju9YzEv0HGsLLbGAnmuJQ+gEXvFV+rww71qEHJoEsqTfEkYr0VREKb
	 wHsUtnl1BMYAXCZqhjrsdYHNouKz5Aa1J/Tq5eZ5ufT1r1JGVifBi9rxbOcTSzE6wTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666772;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RL07Lr+3ONRzz40u9+3ClAfWpA8+wlHjXpP0OESAtAE=;
	b=SgARaXP8VibaQXDLnK3ym0x5hrbEFlUYjgBOPAurLzhRgDejXCTHa6DGn0ggXB5miOxe
	 NXr2RWfIjJwW/3dsMSlxJefwqC6OekUv/mGdRqJDI49sYgso2ZEa18otSEIr3/bJ66gNz
	 v2WsV+KmAX87uM6WCmzEOUMEbdRPLDmvq46Bych46+2DPiOs5+uyn4/QzmLaNdKh352Oj
	 UgwmxT2u+n9/vRbvMM7iHJejvFrTGwdqwQ2uQ1O4ZarMH77+uuQpQd+ZizcdaycUWLME3
	 KINuhYQFrZ4aUQHXxupabCRHNbqtrc+n/seIJS+dS5G3cwF6O8nyOT7Oc6mXVPvs1eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUMkU75o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3892F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUMkU75o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10FF11F00934
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 21:39:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798666772;
	bh=RL07Lr+3ONRzz40u9+3ClAfWpA8+wlHjXpP0OESAtAE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GUMkU75obgQDDm5JicfU0iRvlv7Dq33AOVtvzLf9P0aTAxHmrX+i6g27OUjG1FOFf
	 VbMSh2vVomMvqCT+Ye3ElX8oa+EX/oMVvK/5kohR97Cyri+owbMg/GEImfitu8Hdlt
	 ra3Uccc4CIBZVelRuCLkLBY81gSlf2nYEz8g64kMw6qBhGq5Z3RCBpTvvSzFaRsjhY
	 UUZfVUDBt55Z0+CIxH8Ueu74qagsaG+3/5YtZxW1QPZ91TMr3zQNFR25QOKOuncRiq
	 19eL50K7rJfO5gGSO+q1csRMJgjxAirDd6lsdXnueL2hiTNt9u/Tum7vyHzNHzcXNl
	 lzWbWx3sdl9hA==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-96409406075so438611085a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:39:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEyxV+bj2G084vRFCh77iXMdBa3/TeRfthQ7EQpoSsFOmZkJswUOxA+UYWnO4lccaXTm6SLuRf4CQZNyps=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP/W3PADABH1hxqrTziVD/bDJSmwbiRV7e2J2a+HAkGgcmsUO+
	JDYzWlQIBYUhw1MxMFvmgPOJFG2P8i9MoBzit1LwcbHlhqqAUZFHn7OIwHOR02l+qe8Lw2VLgCC
	CIkEm8lP/S53x1j1TGvHBhIVt0fwOHjI=
X-Received: by 2002:a05:620a:460b:b0:955:7e23:ca14 with SMTP id
 af79cd13be357-9562ad9215fmr5387033985a.41.1798666771347; Wed, 30 Dec 2026
 13:39:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
 <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
 <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com>
 <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com>
 <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com>
 <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
 <20261229114348.262919-1-matthias.goergens@gmail.com> <20261229141539.721826-1-matthias.goergens@gmail.com>
In-Reply-To: <20261229141539.721826-1-matthias.goergens@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 31 Dec 2026 05:39:20 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
X-Gm-Features: Aa3M54owR2uS26Q7O4CsImJducyVQugpI2DWvxZUZNjtwkp9B9CSGlPCtpBo4uQ
Message-ID: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: riel@surriel.com, akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, david@kernel.org, ljs@kernel.org, 
	liam@infradead.org, vbabka@kernel.org, harry@kernel.org, lance.yang@linux.dev, 
	hannes@cmpxchg.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, kasong@tencent.com, axelrasmussen@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, minchan@kernel.org, 
	oleksandr@natalenko.name, bgeffon@google.com, steven@liquorix.net, 
	suleiman@google.com, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 10:15=E2=80=AFPM Matthias Goergens
<matthias.goergens@gmail.com> wrote:
>
> Hi Barry, hi Rik,
>
> On Tue, 29 Dec 2026, Matthias Goergens wrote:
> > - I'm setting up Android in a VM, but I have no numbers from it yet.
>
> Here they are. It's a virtual Android phone (Cuttlefish, x86-64, 2 GB of =
RAM)
> switching between 12 apps, in 10 shuffled blocks per LRU with about 8400 =
app
> launches in total. The kernel is android-mainline at 2b61eb911346, which =
is 7.3
> plus part of the 7.4 merge window, with my patches adapted to it. I made =
it
> report 7.2, because Android 17's netbpfload only accepts kernels before 7=
.3,
> and turned off PROVE_LOCKING, which would distort the timings.
>
> Share of direct reclaims that got to each priority, and how often patch 1
> waited:
>
>                          direct     prio 2  prio 1  prio 0   waits
>                          reclaims
>   classic LRU
>     without patch 1        17340     1.4%    1.3%    1.1%       -
>     waiting at 0           17176     0.9%    0.7%    0.6%    2690
>     waiting from 2         19149     0.7%    0.6%    0.6%       0
>   MGLRU
>     without patch 1        30305     0.04%   0%      0%         -
>     waiting at 0           32038     0.04%   0.01%   0%         0
>     waiting from 2         29601     0.05%   0.01%   0%         0
>
> So Barry is right that the classic LRU gets there on Android, too. MGLRU
> hardly ever does. kswapd got to priority 2 in 4-5% of its rounds, and nev=
er to
> priority 0.

Thanks, Matthias, for setting up the environment and running
these tests. You're so productive that I'm struggling to keep
up with you. :-)

I'm not quite sure which Android version you're
testing, but Android is moving towards a per-PID memcg model. This
can result in many small memcgs, making CLRU more likely to reach
very low reclaim priorities and perform a full memcg walk, leading
to extremely high tail latency in direct reclaim.

>
> With waiting only at priority 0, the median launch time was 1.00 times th=
e one
> without patch 1 (95% confidence interval 0.93-1.09) with the classic LRU,=
 and
> 0.97 times (0.90-1.03) with MGLRU. All but 2 of the 2690 waits were in a =
single
> block, and each took less than 1 ms.

So rmap lock contention doesn't seem to be much of an issue in
real-world workloads like Android, where we have a large number
of both file-backed and anonymous VMAs?

With MGLRU, we don't put contended folios back into the oldest
generation, which may make us less likely to encounter them again
and eventually wait for their rmap locks. I noticed that MGLRU
consistently showed zero waits in your tests.

>
> Negative results:
>
> - With waiting from priority 2, launches looked slower: 1.12 (0.98-1.35) =
with
>   the classic LRU and 1.17 (1.02-1.47) with MGLRU. The patch never waited=
 in
>   those runs, so it can't be the reason. I suspect other load on the host=
.
> - This had no vendor kernel, no real flash and no heavy apps.

It could simply be run-to-run variation?

>
> I also have to correct two counts in my last mail. The ones for Xiang Liu=
's
> fix were from halfway through the test. In the end, 0 of 400 guests panic=
ked
> with the check, and 26 of 400 without.
>
> His patch doesn't stop all of these panics, though. In newer, shorter run=
s, 2
> of 100 guests panicked with it, and 2 of 100 without. The two with it cam=
e later,
> after 8 and 12 s, and almost all file pages were still mapped. I think th=
at's
> the problem patch 1 is for, but with the i_mmap_rwsem: my test also maps =
and
> unmaps the file all the time. If the vCPU that holds the lock gets preemp=
ted,
> reclaim finds it contended for every mapped page of that file.
>
> I could reproduce it in emulated guests with Xiang's check, 256 MB of RAM=
 and
> one reader, by letting munmap() sleep for 60 s with the lock held. Withou=
t
> patch 1, 8 of 8 panicked, again with almost all file pages mapped. With p=
atch 1
> waiting at priority 0, 0 of 8 did. A sleep of 5 s wasn't enough in 2 of 2=
 runs,
> but emulation is much slower than KVM. With four readers, as in the KVM g=
uests,
> 10, 30 and 60 s weren't enough in one run each, and 240 s was. I haven't =
shown
> that this is what happened in the two KVM guests: in 48 more one-minute r=
uns
> each with and without patch 1, none panicked.

Yep, i_mmap_rwsem contention could be another issue, and your
patch 1 addresses both cases.

In real-world workloads, we tend to have many file-backed and
anonymous VMAs, making it less likely that reclaim gets stuck on
a single contended rmap lock. So I suspect this is less of an issue
in practice.

For simplicity, I still think waiting only at sc->priority =3D=3D 0
is a good choice.

Thanks,
Barry
