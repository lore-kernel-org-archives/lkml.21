Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544638;
	b=jCm6EdbXd3SssACIUb/e0EjzaIONJpszr1xjbZ2e0P5pZt3PTVugd1hIgaCueWRIPHRW
	 YXclN69UQAT7apo4mnjF8pdK6I9M6yvLqrgZt2foXu4i6aIvTVsRPeHt88EJlzPI7qBoc
	 AEB80tiHKrDT40D+vZqJnAzq6bfNx4vwffprCAcZYwiT+Hagx0f5cgRS6N02u92Q1xtmg
	 r1UVliSPtfI7hTIfY+5Gcqp+a5JWKbghBCMcj6J44bPa28vP7jS0skyczVkhBoV50boih
	 Dl4WSyvuJtVWApgard+SC/ksQFlAPGVjHDNjbO2ziHE+VVtdd5lh4nHycVLSU7jgNew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
	b=ZIiF9Jv8wp/5j7pE4FY95ZNCSmwN78py8oFN0D5cdGqnUhCszqhSPPndrGjeRrP4TzGB
	 C/Xdfz7TuTSy8oa/HpwTIgWpTC+h22g54/5KocBqxyCSdi6dQxliAZPjFQ+F2CwAcOFfG
	 N8GG2RUTrZ9cWEfrHYVAHr10ZWtNZ2KVImdk1/Vvy0erQW+e4qBN0es+hQKFLa774h9gY
	 9logAVK67pJmyNlNgB9bLU+rE+FmpCodPgNkW45ZRpgzLyEzhWXGOwkSYFV50eWHEFsjd
	 cTgDdEYTbYMy2wIc3k8s8Qc8iSpHwUL0wahU0nzCb/15k0n4nz+7K/pZoZRuWh9eGBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpWa53Q6;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91AAF606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91AAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hpWa53Q6
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2468a852dso2628173b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798544638; x=1799149438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
        b=hpWa53Q6J8ulB6/c9mdn57TDLM+6UfPitLDAwhDjifPb/o5Z01bB22dNDPYyZNeuCH
         g5HjQufjblJCCExfh4rUglr8jFJJ5g1XXW29ulw5TTKgpKALIavFt3+AeaCfvzmHlcyV
         Nx5rDpQasW98DVvkmKDqA35ljMYp4bk0u9CfBxhC5ioxZwusuhXqpr1je+97lB7Liuxt
         JeqAeOJ2kK49Io+VZIDXmKwHgPZxDzDen9WDCKRihKDMc61mbJtdZ/VD0mFVWmUebim2
         UTJjIv5IwNgdomwOk2Vy5t1LtQi7ubmWFeVadgwlCLyvpEN0+fjs97Df3TjvjqJpN5Hv
         it9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544638; x=1799149438;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yGTFIDt3eak78oDWNAMvbqsAIQkkUq0GvFbFGoD3n9w=;
        b=1BkuU9mSY21vDKEbhe94Ri8nFqEZb0sgLZVLvgZJb5/Iv1aT8sBLZYeZ34xek3WYer
         sz6aRQ9e2fK8X+QBYz21if1fkAmYZJxKvLBdfy1NcVqtRZOtJWyH/PVeQN+F+3qzhspQ
         noE9NGgw/KJuUkqjmJptDzuxze3BnlUsnyrtMCtAzjExJlLsDcoFLeGHPYJqb6CoN+dP
         98dQTxvSMR13vVeHojlr0oSPDkV5BMC4VreH0F5VGTOvlG2WpRFAgtQIprOFWMPvdo5b
         kI9Vs02cw06K+/fHfmk+P4d/dCl1B+KFWs51ivS2FDd4IEbBtPjCP1ow8C+GQfUFAasA
         7DLg==
X-Forwarded-Encrypted: i=1; AL+hErHk0hwku83fiVPdjbOWjQoFrZgvyWPYyRvcP5e50UAcPnlD7RLggfwylt8QE7vgueAFSlTYZomc+ZNyBvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbAICwgtMUXz5ERf2CDDRLdBisiqS3TqS+yyV2wwtpHF2HESeD
	YExrdOLooBxmaz457azbPs+nCzYcPfm/5mw1691nniNC1sEoZdYmPCI6
X-Gm-Gg: AZFdTZck6Me+Al7wyOCtADe0flnIgoEqVXkST7h6Hnht+yQIyGaCJpsTYvrDja0Qsf5
	lFlubmKP0z+IPTKBbE3GfM99Jl1cracikIDNNmwQGY6fpcINj0FVfSMij1/39PZ+eLzw7nr3wL0
	XZGmVz0SRUnSDv38IN/M6wagqIedFFNP8EIfIYqPQ8THQkaXbA8a5GYfsQMmNS/PzmJ/x4FNwq2
	K6MkWSb4ik9jMBUI51JQg6Qr89LAkw9qUNZYPbKyXaPqK3/eUVsvEG/acyh+rVEkRxKruZ+U2om
	C8Z3VhhuxXGE7NIWvxqYU3UoTYdSxJwdGkjqMci50ePsOcACzdKds3tzbxsgESiiEjfFiZOBjYI
	rYkZyRum0ndBQIiKO7k+6ZVuFD+8OQJ5dFQQvA2z3b00L62GHMm20OMNXZzIN5hoEnejRAr/56/
	2MrP59GE94zWKnNEqvccm+BzGpERuW++jVBrEJ7X5E2EVokY5fel+eN+gRniyc527sqHy8GIFUu
	kf1h6dU6ujrdaf225d+k70PR3D3bvBWBQC/A6Fp6z3L+FYpzpkZvvwJmG+sh14rt0NUBiRmVc7a
	Ey2QMXC+TmA3a/lgcmMVsXuTZugevLBr2z61SjI+E1h8pqQUmNI0RX1w4HKEZpFNXpVuvnDoVP+
	Wn0UH/lpPx7Fk0yO3CAhbiaFuaGqSAWIbrg9XWOiEXEcx8KoqtABksTU1yzjxywyiXxjfbE8Lb7
	WBs394FBsvDkqSwcpTRHFT7jFyNNQP4btFbdkyh7TGhwWrq5I/R7Jkyznt
X-Received: by 2002:a17:90b:3b87:b0:3bb:cdfa:169d with SMTP id 98e67ed59e1d1-3bbcdfa16d1mr16915887a91.43.1798544637459;
        Tue, 29 Dec 2026 03:43:57 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm10491704a91.12.2026.12.29.03.43.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:43:56 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org,
	riel@surriel.com
Cc: akpm@linux-foundation.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	david@kernel.org,
	ljs@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	harry@kernel.org,
	lance.yang@linux.dev,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	minchan@kernel.org,
	oleksandr@natalenko.name,
	bgeffon@google.com,
	steven@liquorix.net,
	suleiman@google.com,
	yuzhao@google.com
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before giving up on reclaim
Date: Tue, 29 Dec 2026 19:43:48 +0800
Message-ID: <20261229114348.262919-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Barry, hi Rik,

On Tue, 29 Dec 2026, Barry Song wrote:
> That might be another reason why we want to use sc->priority == 0?
> as kswapd won't get to priority 0

Agreed, I'll do that in v2. It needs no check for kswapd, and it's enough:
with MGLRU, 4 vCPUs on one host CPU and 100 ms time slices, 15 of 15 KVM
guests panicked without patch 1, 0 of 15 with waiting only at priority 0,
and 0 of 15 with waiting from priority 2.

It costs a bit more than priority 2, because reclaim keeps scanning contended
folios at priorities 2 and 1. With 3 ms slices, the same test took 15% more
CPU time (95% confidence interval 13-17%, 130 pairs), which is still 13% less
than without the patch. Rik, is that OK with you?

> the fix might introduce a regression in workloads where rmap
> lock contention is rare

I couldn't find one in CPU time. With priority 0, it was 1.00 (0.98-1.03) of
the unpatched kernel without huge pages, and 1.00 (0.99-1.01) when switching
between 20 apps on zram, in 166 shuffled blocks each. The run time with the
apps was 1.10 (1.02-1.18), but that comes from a few very slow runs. The
median was 1.02, and reclaim never waited for the lock in any of them.

Rik van Riel wrote:
> The rwc->try_lock field also controls whether page
> reclaim waits on the mapping->i_mmap_rwsem(), which
> could conceivably be held by some task waiting on
> kswapd?

I looked for one, with mmap, munmap, mremap, truncate, fork and shmem huge
pages under memory pressure. The lock was taken 22 million times, and nobody
who held it waited for kswapd or entered direct reclaim. That's no proof. But
with priority 0 the patch doesn't make kswapd wait there. try_to_unmap()
already does, with or without the patch.

> Speaking of rare, how often do we reach priority 2, anyway?

Share of direct reclaims that got there, with 4 vCPUs on 4 host CPUs:

                                       MGLRU   classic LRU
  reading a disk larger than RAM        2.0%      1.5%
  a program slightly larger than RAM    2.6%      0.6%
  both at once                          0.3%     11.8%

Barry is right about the rate-limited memcg stats. In a second run of the last
test, the classic LRU got to priority 2 in 12.9% of direct reclaims, and in
1.9% when I flushed the stats every time.

Barry Song wrote:
> I suspect it would be even more problematic with CLRU?

It panics less: 2 of 15 without patch 1, and 0 of 15 with it. This is all on
mainline from 23 December (19ccdec18fd3).

> such an extreme case, where almost all reclaimable
> folios belong to a single anonymous VMA, the scheduling time
> slice is artificially extended, and all vCPUs are pinned to a
> single host CPU.

It doesn't need all of that. With 12 guests sharing 4 host CPUs and normal time
slices, 9 of 30 panicked without patch 1. With processes forked from one
parent, which share the anon_vma lock, it was 17 of 30. Waiting from priority
2, it was 0 and 1 of 30. I haven't run that with priority 0 yet. Unrelated
processes never panicked, even on one host CPU.

Negative results:

- Patch 1 doesn't stop every early OOM. The one guest above panicked with
  almost all swap free. I repeated that test and got no more, so it's 1 of 414
  waiting from priority 2, and 31 of 54 without the patch.
- With a mapped file larger than RAM and the classic LRU, guests can panic
  within seconds, with or without the patch: 10 of 100 without it, 4 of 100
  with priority 0, 6 of 100 with priority 2, and 0 of 100 with v1. That's a
  separate bug: reclaim keeps putting the same locked folio back at the tail.
  Xiang Liu's "mm: vmscan: do not rotate locked folios to the LRU tail" fixes
  it: 0 of 224 guests panicked with the same check, and 15 of 226 without. I
  don't know why v1 does better.
- A kernel build with 1 GB of RAM and the classic LRU ran out of memory in 8
  of 39 runs with patch 1 waiting from priority 2, and in 4 of 38 without
  patch 1, which may be chance. With exact instead of rate-limited memcg
  stats, it was 0 of 41, so the rate limiting is the likely cause.
- I'm setting up Android in a VM, but I have no numbers from it yet. I haven't
  tried real hardware or large machines.

Matthias
