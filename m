Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683054;
	b=ZkMD54CT5dse7yVeTjukiWNpcRjqBVL2IW2iMD2lUKWyCFkmpTjehzPjDwfbWfKL18/p
	 k/MPR0EIROBJzkrCnig+KxfM59wpEjq1ZtC3S0vX61ArV2L92m2jiJns7JEgtyyaL7vzR
	 DJn/jsAIIe7+GLYkqx0+BF76jEk/Vok5iJZs0zARxsKdH2BSfkyNvIa6rGyudqF0X6n60
	 q0TLF8j05DBATVAfQfS24qVVXPXq/gBO9nvrb6coWd6Iu1bwmUe4FsOb+lWXUeObrgQ4d
	 bcHCRL9M0c11WiPAHXCrovMwPyfaaW21grnfFQOTcJmbmSd6xd05iCHig0y7EalSx2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
	b=Tc0mNZOiMF7y/Lr048xkeoAVtQMZUXx66iz4Ds3FD7e/qnwy9pdhhU0eg6+lt9h0h9ZI
	 CnvP7H8//wHZx3H/ndYMDhpjMcAs03b33mvSlkr8DAOTfb140izTLZIKS6nZ/CtVkoOb4
	 dzFCBBAq8ixUQfJ8SZjJGd/1QaOHwhySGtViDaWgnCiwYEdwWFIb2Nw3GogQoasOdmJw4
	 7DSXW58Q0VNE9Bm3cghhVAYC/0Ik7scnbUCsOBCu2Nx1iFlp6MozIWbpcbCPkGMZ2Svit
	 1T0q896U6GJ23g5NRYsuvt64ML8q/iWoJ6wW/g+0HwyVbpiKt590gQguLvmSYzGPtpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDLb5Gmd;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BD3606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iDLb5Gmd
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f2a3f8942aso1974223b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683053; x=1799287853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
        b=iDLb5GmdnKxaqEUElLdym0mn68bhu0KYO91+EN2ctEifKp9I/4+tH8L5W0EmY2zQuo
         QtFw3N58jRbIDzBx3KesTZabxnl0zy3W9+ShnONWeaOKI5i014wk0L0hIaft20KqC7o6
         XEQOJXqRCzeGtKY8e1CSUvP5Unm9/iQUc+4rZ7L9wDfQkGGumi6ScwV0UO1qefLsHHdo
         VjsgYcAAma1B3l9d1uArdXau3nvza1aSGoEFzNEmBP9kytZ5wN0NzhEiNTjIZtAALIMB
         hKtw/P7EWN3B/atbPSpYhKRFyc4zy81Iy45OJYqHfjanK6axI525HY2+8vieK33edpjQ
         sNtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683053; x=1799287853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4tQJiE66L99OKb++ZCPhrLSJzKXvsZmomhaR76/3rSI=;
        b=WlknZRg/ToOuPjAGD2EnZr8X1NHog24oPaUAqHuymayVDy4wmOz+pj17BHpywq6krV
         LXR6ngnU/kxSOp8A4usArcSyqRheKx8STIPLgI1L+ZuqkQkeixcSS5TSvCYo5XCJGDXz
         Pj8Y8SULGCb30lNMVzmR+iWaxduu/d2pZEJLeYFMPa5NZOvCc+VO1Boua2/a0LBFAkdK
         Ybo2Fi9tv5lLD7u6cWf/z4OxZA9qu1diMcamUGlKa6+Zv2FHNSCcnndcyt5GEAhlJU2t
         EnLQXvziJEfOMjo13sRX1n4uUni/K9r8l9YzRTzq1G9tPP1S3U32eRrLcHY6Ja0NPIzv
         w8Xw==
X-Forwarded-Encrypted: i=1; AL+hErEdQI//2vM6lJElnKKDXc37yDTmFwaT5JxaXtyvtDAJEnD+wkl72BmAD1To3yqjnaev4QprybZxe8N2fgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmojMsVSiABSYCIRAG1UnwrX3v0SD3CRJb3SmnIFZ9wBtxfAL1
	9iVVLPZ2uHL/EUVeAL+NstL3E0o6AHxOHlmqJWxfuBlxdB0oqkKrfV0C
X-Gm-Gg: AZFdTZfX/7wv4k90dFQsqyjX1TiJOAFaB2rgfvAfuzZGnrN+haARDTj1WDL5l66uT7d
	NDf7c5SSd2jFGXff202ye/M/m7Syrdl/aO93g6+dktsHkHUfnH9olYbpSddF+XD5HxHa4aTsy4Z
	YzBmU6OxlLEEV5kibvxe81kP1MPiLGdpB3REWDEmto5RleFbKDSjtm633Lfo9FcvI5xt0o/T3p5
	3ePkZ4oYU3zzWMHBGzCLQybsUgQEoxBxZE38BcBjSRWLYIrb9qrQG4wBZggJ+TKsBBsaotTNcBQ
	rcw6h7JZXP3NJN8wf0HfKDug8S4YZJoblN+A2Kbpbrwe8Uoz4alVUNWmGMiq9wH5K5pLRQHr4iy
	1e+CbQZXmAGAS3iHsFrwQd2uaRj8YI4K7H+XsPdYTZSJ/W0MoWqj06qz7KcpKmKS1DWfp6QoJE7
	rAawEz2bBlWPDOw46sbCGmrHHwuiKHjrd6mFRXEGZJROOtGBbMp1u44YWB7qRpGaBqUBOHwiu3h
	n9xf+yoe8OFNpYV0uaWxsdfrMK53lUGT1WyhBY+FFYv8bjI0P4W8ITvl/BLUJEnGapV4ph2fk49
	R2r6Imiqkvqk+MWMTS+o8+cMm/zfUNayNWIQNTK1X3A29RO9OpAQXkJW1mDt+PvzVOocBCnPBxz
	RW4ydHuRoAOcop8WEEx7dUD2VeseGlm64seZMP8h7nHNEVQztxWwqAIfIipwqiQPS+q5XvyX5Bh
	Pph84weoDlhb5nNYqkpq3yTe3gMShI9xAweXY=
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id d2e1a72fcca58-8f274c0a284mr22149071b3a.4.1798683052741;
        Wed, 30 Dec 2026 18:10:52 -0800 (PST)
Received: from spider.bream-herring.ts.net ([103.6.151.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3casm25619034b3a.16.2026.12.30.18.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:10:52 -0800 (PST)
From: Matthias Goergens <matthias.goergens@gmail.com>
To: baohua@kernel.org
Cc: riel@surriel.com,
	akpm@linux-foundation.org,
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
Date: Thu, 31 Dec 2026 10:10:44 +0800
Message-ID: <20261231021044.3705056-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com> <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com> <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com> <cd126f77379fc97ee1c340c1cc40181202505e89.camel@surriel.com> <CAGsJ_4yRBfKiiRc=pXswLukDi2yqteCks6cB+yMije=ANFtk_g@mail.gmail.com> <2b677de36830a90ad41bd9b105f9c38c0703d939.camel@surriel.com> <CAGsJ_4xHMBc1MWgCu9_zNB-Fxsu09bGsJm9Xc4AGxyv=hiOfqQ@mail.gmail.com> <20261229114348.262919-1-matthias.goergens@gmail.com> <20261229141539.721826-1-matthias.goergens@gmail.com> <CAGsJ_4y=-yAX-uNpw5GHO-CV5X89tUEQUi5vo35Kg+K_Z4rW5w@mail.gmail.com>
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

Hi Barry,

On Thu, 31 Dec 2026, Barry Song wrote:
> I'm not quite sure which Android version you're
> testing, but Android is moving towards a per-PID memcg model.

It's Android 17, the Cuttlefish build from aosp-android-latest-release. I
didn't check how it sets up its memcgs. If it isn't per PID yet, my numbers
for the classic LRU are probably too low for what's coming.

> So rmap lock contention doesn't seem to be much of an issue in
> real-world workloads like Android, where we have a large number
> of both file-backed and anonymous VMAs?

I agree, for this workload. MGLRU hardly ever got to the low priorities there,
so it had no chance to wait.

It takes one lock that covers most of the memory, and a holder that gets
delayed, for example a VM with one big process on a busy host. It does happen
with MGLRU there.

My changelog is wrong about swap partitions. Reclaim splits huge pages for
them, too, if no 2 MB cluster is completely free. I tried that in KVM guests
with MGLRU, with one 4 KB page left in every 2 MB of swap. Guests that
panicked, with 4 vCPUs on one host CPU and patches 2 and 3 in all of them:

                          without patch 1   with patch 1
  100 ms time slices         31 of 32         0 of 32
  3 ms time slices           32 of 224        0 of 224

Some other partition setups hit a different panic, with nearly all memory
under writeback, with or without patch 1. In emulation the cause is separate
from this series. Direct reclaim gives up before a slow swap device has
finished a write. I have a fix for that, but want to test it under KVM first.

> It could simply be run-to-run variation?

Yes, it could. I wouldn't read anything into those two numbers.

> For simplicity, I still think waiting only at sc->priority == 0
> is a good choice.

Agreed, v2 will do that. I'm only waiting for your and Chris's view on patch 3
before I send it. My mail from yesterday describes two versions.

Cheers,
Matthias
