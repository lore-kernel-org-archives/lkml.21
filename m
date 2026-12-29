Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553749;
	b=tClq/fLck7lUYP9vdoKWZJUNv3LkNRFuRqHFQvkIp1rC2QUP7omh5K6sDj9Zfjy06L8k
	 l8LeDGI3RjVvnh1Q6dgrd2zJOfWygJ/OdG88nf+fXHWOXMfe7cxjT4zX1ewkRP7w85p5e
	 UnRF06/+SLBC11B0assJfX8sc+kcDlueZaMnRNhcRi2WMLx65VAefUln9D26sjyg6M/9u
	 uDsCmdzB2JOKoUGfwMUtWBWmy5geU5eJUbOIqkirX1l+s2QHLjx74xgJFj4jtLBEWRbRC
	 S6dbL/6D5+e3SmqCzvAv0z3zHpWfswRTKUE3xRqUFQvkn8t2pLOAIAptZk8rVRge5pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
	b=Ypgf8zMWC+CzxpJnGEc5V1VjLD5uHQyl+w4a9Iu9Au2TAEqLwrhG8TqRTsIWxotHkWd9
	 Cca1N39o4d2EW/YhqPujG2qv7h8rr+ATTHvssh0pLG+6N8rCtOmROv9S+6+8PsDoKA+9z
	 XEoKpmZZqDnUTY/nb4UWMcZneAjGEXHLoEXpiDYIqbu9XHdweC421/1OmNIMPHZr1RSO/
	 NzeCWkXihqqSvLck95WKIW3pErzq3jkwMOKe25hDO6RMN6jlOGBiRCVjyQITs+ZnGA0bC
	 J/bTvIIcM602yOBYDZJsmhGTBLNlExKq9an9CdgBWjR7CmWbfYxMypDJVsX7IKNrJmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzRzPJWg;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5CC2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5CC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzRzPJWg
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce4b5e2cbadso7548a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553748; x=1799158548; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
        b=EzRzPJWgXPyE0bl3cLc/aBX+ASFxDUQx0gH6tKfJ+y/HZvYiRHRODbpQjoX9yvzSB9
         jvaPrGYyPDfskCqCSIVdNUSFx3kBpg4aX6brlMBqIIt59oEd5+azIfsoki7H/wRTTo0x
         Onmy+YdpJAxcLHUt/JDXaBXHCUzay9e8syg8d8/IkaAXePaCUURXSiYttPS9jTEjLPV/
         UR1iLiXUFzkYao10oJJxRGDqvRP2BAOdutUE870oq/wTVVLmipQtkH0m5VOjR8AuDrFr
         eznRBXM/fUMWTBxbyC9HFulyKRLThMcm2sjQvId+gwgENXHHEigloo6lJuyjUBLEzn08
         n4hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553748; x=1799158548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zg62xBa8nFc7Unb1hRSTYQRqCibYa2ePQcPG4apCzcg=;
        b=A8nhoVkMyvePQuKx/bKzwfoYPNclvn2GMYybVrunwTsF9pKzhDPpuIzuNcgYkgxtru
         w6dWF45gdG5yE+/sTrZq+0L11xNC8tfJkat0NqheYMe+jjANqbjxLoriUs9kFPlN1ABG
         avQ+OUAaynNQ7H7Gxx3ZdjWgPNUbwcXt+IZr+mbVEPzRb8ET8OUUJ92ccWuBgIH6vVWj
         ml5xJYPkMOgwfG4mrBj19V1K4UOjpJn7z7kKTqpViDPxBj4eS3RCVib3BvdglsIGa/nn
         fpES+yp9q5J9uyp8ImDU/V32saaP9Bu1dPR1hcxuxQqiQFTxNpMPLE98pCCrrp5dZti8
         KRWA==
X-Forwarded-Encrypted: i=1; AL+hErEVEeUTNZBsMvvemczrU/jAczFP3sduTxn5zcFh4AeQG2dS4Q1MEvZp2iNCyf5vpLcHhEF5qehWhGV1cIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHe80358gAVFTj3Osqw7O3+0i4sw+ipvmpExCaECZdvLwuCqAAy
	ahXoKmrGRPq2coyAJ4XdStLZJu+sIrBrUeZx6gdH7cQ3k49ANIab5sjF
X-Gm-Gg: AZFdTZdMIxE7YvTXXBzJNbEoe3c+88ppwYh/TdNUk/ii8hRZEsoV7t7/Am9EIlxmRn9
	/lo6L/Rft+Z3mjlEvs40oj5jbHlzVyaWK77OOQcNlc0gukmFTISbiPgOru1t3ZVv6KTdIDot/Bb
	WwI5Mfez+hGF9RSuZekElCr7y7KP3+HapfDA9Wk6fGGT0qtUFN77QHIAfDeQtIlrZ0xvgZFpK+Q
	MpvOyW8mKFa9yjcqrPSkXnMMvNTOTnztIBHf+NRLwawAsK7bJHNZaMKMuMbJOs/vzb49AFvjlBJ
	Twyw1YeHgzjzL0LWvV9ZeFrS5kq/gEG0c8j6xieFf50cORWd1RPDSrNkczJK+0CsnUNwHf+askR
	IXJTlxNklO/OPk/k3fwWMR5F/CQ+QMkNEy7acwaOsUDwpVaTttrchI9T50Z1/BHunIPJn6JEHyg
	YPdk1OV6xBddbF5GzAMMlfDFBtkRDq0/rs5mIpYn/db5ftmD5jptJ4SfVpNoaRm2Y+cvhoFcYRq
	eQb8uA638z2sl8Lk0SldHn3bsRnjd4ohjbbYXCy3pl43xi0BcrDCcuwIP3hLX12JWbTmquCYTgt
	cnHHFfC3uWscpMfirFP+7q6c/GWp2G5pp6FEN06kz7Mm6k94IJUENRkY6FP/EmV8LsbULCoyCqf
	JyYlzAszmqWVIXT6TYRbV7w0YP67SpSWLfykamvhxej2g1uKw1IOziCR82rgL+dIkRffnPpCJlt
	Lg2I+bv2oSUP7fRdj0rKvd7lPDWJGD0VxeNCU=
X-Received: by 2002:a17:90b:4cc4:b0:3b9:bdb5:8984 with SMTP id 98e67ed59e1d1-3bbbb7bd731mr15384626a91.31.1798553747719;
        Tue, 29 Dec 2026 06:15:47 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm23147219b3a.35.2026.12.29.06.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:15:47 -0800 (PST)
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
Date: Tue, 29 Dec 2026 22:15:39 +0800
Message-ID: <20261229141539.721826-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229114348.262919-1-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com> <20261229114348.262919-1-matthias.goergens@gmail.com>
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

On Tue, 29 Dec 2026, Matthias Goergens wrote:
> - I'm setting up Android in a VM, but I have no numbers from it yet.

Here they are. It's a virtual Android phone (Cuttlefish, x86-64, 2 GB of RAM)
switching between 12 apps, in 10 shuffled blocks per LRU with about 8400 app
launches in total. The kernel is android-mainline at 2b61eb911346, which is 7.3
plus part of the 7.4 merge window, with my patches adapted to it. I made it
report 7.2, because Android 17's netbpfload only accepts kernels before 7.3,
and turned off PROVE_LOCKING, which would distort the timings.

Share of direct reclaims that got to each priority, and how often patch 1
waited:

                         direct     prio 2  prio 1  prio 0   waits
                         reclaims
  classic LRU
    without patch 1        17340     1.4%    1.3%    1.1%       -
    waiting at 0           17176     0.9%    0.7%    0.6%    2690
    waiting from 2         19149     0.7%    0.6%    0.6%       0
  MGLRU
    without patch 1        30305     0.04%   0%      0%         -
    waiting at 0           32038     0.04%   0.01%   0%         0
    waiting from 2         29601     0.05%   0.01%   0%         0

So Barry is right that the classic LRU gets there on Android, too. MGLRU
hardly ever does. kswapd got to priority 2 in 4-5% of its rounds, and never to
priority 0.

With waiting only at priority 0, the median launch time was 1.00 times the one
without patch 1 (95% confidence interval 0.93-1.09) with the classic LRU, and
0.97 times (0.90-1.03) with MGLRU. All but 2 of the 2690 waits were in a single
block, and each took less than 1 ms.

Negative results:

- With waiting from priority 2, launches looked slower: 1.12 (0.98-1.35) with
  the classic LRU and 1.17 (1.02-1.47) with MGLRU. The patch never waited in
  those runs, so it can't be the reason. I suspect other load on the host.
- This had no vendor kernel, no real flash and no heavy apps.

I also have to correct two counts in my last mail. The ones for Xiang Liu's
fix were from halfway through the test. In the end, 0 of 400 guests panicked
with the check, and 26 of 400 without.

His patch doesn't stop all of these panics, though. In newer, shorter runs, 2
of 100 guests panicked with it, and 2 of 100 without. The two with it came later,
after 8 and 12 s, and almost all file pages were still mapped. I think that's
the problem patch 1 is for, but with the i_mmap_rwsem: my test also maps and
unmaps the file all the time. If the vCPU that holds the lock gets preempted,
reclaim finds it contended for every mapped page of that file.

I could reproduce it in emulated guests with Xiang's check, 256 MB of RAM and
one reader, by letting munmap() sleep for 60 s with the lock held. Without
patch 1, 8 of 8 panicked, again with almost all file pages mapped. With patch 1
waiting at priority 0, 0 of 8 did. A sleep of 5 s wasn't enough in 2 of 2 runs,
but emulation is much slower than KVM. With four readers, as in the KVM guests,
10, 30 and 60 s weren't enough in one run each, and 240 s was. I haven't shown
that this is what happened in the two KVM guests: in 48 more one-minute runs
each with and without patch 1, none panicked.

Matthias
