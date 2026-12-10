Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868952;
	b=TBbMF8n+TXHUh7CpGQ8WQYMBtLopFtZY0PwgqzXP1yM31BuyiIHouB4hd/tnjrhegPNM
	 clXu5J153FCChWFhYq4bM6q387tMDimVpXwk/kKXWZvKdee+PqXF8pty0rABYhPhHriUG
	 wGCoJwrFGnvJzxUos3mMNQrQr8cGiIeaY6+e9FfeYMpxS/PqBaI9FII8c7ZoKahaEIKE1
	 eVVt2DVUDUAWUuk57hXFaSsjGE1hjrQxxpgMWTPS5Ubx2yRcAeCGbcWFvG9E4UhvJNM6B
	 xUoohaQMZOBUlAcGdYZd25TX6mK3hSzBPKUaR6bxxJfFNL3DE/324Fvvw4PHBS88qug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
	b=qpT8fupkS+00MhG6uH7Mo5KS/aMn3Ka0Hk8IVe9jVEBKMCEmWFBqHjeTYwThk+4jNTWe
	 1ho2q+wFle/29xGAmXLYPpdd8xSMEnqAXsD/EO/EvjzMoP5N9AiEfrIME8SQ7CAtMcexj
	 W+io1jYeUu9CqdNNhujuwz5/1R+CXV+jlYujY7ZZ0GOwAdZOqCfWnkQnHadReT6VAfNO+
	 1vAPSp7dKAVghWek592VatAsIM/mwNn3yXeZSy7VndG5SJYfBoFw+82wA1ZHQcJoqexTE
	 bJaR9pdhgsXXZCag1BbhwjdKR6kKLJs8OparlRxNm5the8Z3eYuLUB0NILqgtXoA5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C2itGj3Q;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A12606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=C2itGj3Q
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so11815265ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796868951; x=1797473751; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=C2itGj3QFQslpTuk951Cm06WGn/RcBpUa8XSJNJLbd/MpEccy6bRj6VEKWT5zD+I8N
         assnYkSt2gwo2qtwPNCBeQawdeImGnWxbKWh/Ug7ndpXNXwR+JOm/Liveq6WPQ4gKEs6
         MsnO8TRK2Fr1yjhd1UsQ0oEmTKmHlwQ6vNm1I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796868951; x=1797473751;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hh4qHvqExYGPgeGJ/7atbt5a3FN6+emwTB9bgrT6AxY=;
        b=QBIKjP2jyUxHTlBvlIvXfX3oor5ycXuf6IDnL26myeGAGfZAMoHU5LclfcPHQEkkc4
         c8O/0UNe1y+H+YzM4d6ESSaUvJNDuHB6LQ5sS5dVKdCQGa1HU9w6A/JfUs5xH9vjVUb4
         12R/KVE/JRk54sjCvo3yW8aejSsYajwjfgSl340XvFsQscQlhfyOSZijADobwIctvukD
         ihzuHEsxCYAA4+5tM4ECuPSZxI1V+d4x3hrtC7fEq05t+yqjqyxlqqGV5R+I1N2kX4Fj
         w30w/E3S+9yaUSz02EwRq63qWvHnIzAviyJf3GxrHWhNNXAFXgG0VhgCDUXKwmMWl8KR
         KNAQ==
X-Forwarded-Encrypted: i=1; AL+hErF2uNMuGrScblLc2JN/Z80oi50H9l9CGpkVlrys8WmGzE5vxuO4kcS6b01+xHffQ0b4MTORbX10775GrT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uENF4z6QuA71TlSqbnkWHRDR2pqLPIso2I9kkiJpybl9uTJ+G58
	b2rvKVtF4PoVxvROwj8V0Rl3QYAky3uYpgQ0Xj8wwYrYiJeicRZk8cJHrOu26/UjzQ==
X-Gm-Gg: AZFdTZd1bBAAWDvjoqZ7tjf905OeaHM975wxyrmXOiE25RAuH4+bP17YCtabs6rto25
	xNi4Hn26ouyMQd4DKuqAwW1/REZ9gUgQyn5L7jJmpBGCgQUerWaGNX+lE8EX4nUEOAXxSw/1CPA
	z/srwRLL/RyYgi5YWny4otTGl3RWgqMhmmggJNShxRYA1s08n993o+RyDcAa20LWYcsgRfFOOgG
	wFT9jp8x7JMn1WYQCrk5NsODceAto/EvGTBoS7mLlD24ZmwcgLl9E3pZfrfLAZfj2pZ65dvC5uM
	qsAmJJbhEjjJRGycx2O27l0WDANtqGWuN8r0QWKHBQjwtFF/XjToRVoSale30ot9FnEOwqdFeu8
	pTw0FGVkpgujNpTu3IMYCRr92CWvu0aAScBpvgglFmwrgb17nhZIt+pIb7w+D0kWc7ppR7Xhtho
	R/oLlCnpirX5cGxUN8WFuKokr2GPsBRbKiwHpVC70iVeJeyAHktO6thszrbeWVuml8Xr6m9DMcG
	2ZhHKxi+sAwvvmforzuU9+VMxf3406fw/QbgopKr3mGFBDrZAONeJr8CoVtKdW8JEq9zIwaVJaY
	uVmwRC1+vmLXcTxJF2OvG/gVMTyf/aggp7ACW7L2NeAxHAeoa4SYwvhFLPRwZbixOsCpBA==
X-Received: by 2002:a17:903:388d:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f42c549fa1mr41775025ad.39.1796868951327;
        Wed, 09 Dec 2026 18:15:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm27614435ad.55.2026.12.09.18.15.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:15:50 -0800 (PST)
Date: Thu, 10 Dec 2026 11:15:45 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Chris Wiseman <chriswiseman@google.com>, linux-kernel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-mm@kvack.org, Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on
 no-op runs
Message-ID: <axoJq9JDtTD0GraY@google.com>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
 <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>

On (26/12/09 21:24), Nanzhe Zhao wrote:
> Hi Sergey,
> 
> > 	pages_to_free = zs_pool_can_compact(pool);
> > 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> > 		goto out;
> 
> I retested this on Pixel 6 with a shorter workload than our initial test
> on Chris's standalone shrinker removal patch [2] (using the same workload
> as in my previous v1 email [1]).
> 
> The delay here still quickly climbs to the 80s ceiling. I compared three
> setups across 5 runs each (zram 8G, threshold 5%):
> 1. Baseline without this series applied (shrinker intact)
> 2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
> 3. v4 default (dynamic delay, 5s-80s)
> 
> Wasted memory (mem_used_total - compr_data_size) across 5 runs
> (values are mean with min - max in parentheses):
> 
> Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
> ---------------------------------------------------------------------------------------------------------
> Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
> Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
> Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
> Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
> Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)
> 
> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?

Will tweak this in the next code drop.  I probably will just dump a big diff,
as a reply, don't want it to become a v5 before we get some confirmation that
we are on the right track.

There are a few other things to consider.  The queuing happens based on
current's class compaction status, while the compaction work attempts
to compact all classes.  There are trade-offs, we cannot check the
entire pool's compaction status on every free.  Need to find the right
balance between the two.

> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

I'd very much prefer to avoid a global atomic counter.  We just landed a
ptach to zram that did exactly opposite - moved global atomics to pCPU
[1].  As soon as we land pool global atomic Barry and Hongfeng will
start knocking on our doors ;)

[1] https://lore.kernel.org/linux-kernel/20261206052927.2499698-1-senozhatsky@chromium.org
