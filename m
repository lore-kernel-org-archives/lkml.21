Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825675;
	b=TduvXFVvXHJS9HB1F/PC10Hc3KDM9yXoujpowkdHDRNUvI/EUzaEmeOUCFYkUIh4xhOH
	 YcHDRndrL3eFRGF+z381ikP+4iO9qB5tWrZCCIBXQJvaawn0oBIPeycDzXtBPYYlwgMq+
	 zikZN5bfVKHeltWnntpB5K8tY1COIVinH53ZSX+r2bGhtam00yozA8njGRkQOSuZyIwlG
	 Rkz3gJgMrXgaz0o/+X00pdNZednlag49B53pvGkRB2JSYuSnpt+UK7E4D4mJqFs+QhQ2n
	 cYwYm+xZnQvHwni+c7f2iRQ9Q18sJQhKBRsN08+MHbT7ECxDuf3A4nnehyBOEBmkyNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
	b=NKWln2b5/kKelr4f1pG+9fV6W8qZ+Iojd7xxAzablNatoeU9VkA+hIlhZvdfoMth5M2/
	 +vhZLydh/9OhDk/mO3v4b3jPHsU3YzNiLX3NomUcoR4Mq/fQCbt+JO/vjAWbAvEiXY/mC
	 HGyf/kr5acX/W98WcIaGtVNaB+Z3ORUya05to26PfotseZeFqjQnb53ndr0gzCSZLGarU
	 91C7DM+ZFMvCjLaFwniNgdgrYIQG11h1rSjxc0xEtQtuxTjk7Aujds2FwMgSv7n22JAWp
	 xQSjWcYE0I/WlAADouBw+a+8u84fC9EqCY1cbDvkBWbnWJalLl1qZUu5VfTSsPD+R+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="iElu/y46";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042C8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042C8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=iElu/y46
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1378384c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796825674; x=1797430474; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=iElu/y46GULqNuAeDhKfNyymQqkNS+8t0eHT5x0w3fK+S5uSE3Rd6Mzz3sjFTslwR/
         R6WhNSEa5RPzoBQjFIXVKjoDvKjNYrvbYChp2ZsQd3m0NXjcnvC7I4j48UMtI0ZitIaj
         Ahy+UDbNW2cyA6Ww0PKrkFhepaGSDFin6/t7A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825674; x=1797430474;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgDhemMPszUvwj0g6D5wttmgFtp/nj1dgosAuzBvJBA=;
        b=gl3KkszmuixXhSPAHGlABM0i2g+faCXWOVRa4COHVsnSAwo41VpFybMUa2qkp+2rhu
         xyYF8Ni1K4XzFMCClO7gBd/1Y9e1K+gV+S0IWfWYEiud+WNJ97yA6/bUnQTcR2T8Y9pM
         OxheO+mrLEiUiOacVlKZqqVrlRkD9k17A4Bg2G6zsAPCQalVs6CRGrCPrZoG9JSxcCNL
         mlQPyT/8mNgDUhFGEiWp8QnqRthLBgql/PSYpHiAY607m300OoxsHQcjrSwnTr6h8E+A
         Ukg0klUOzE6ejxAJt+q3NOm1qGkiJM9Zc+BFDuSYHIpTKfzReyDQMEdWJgxg4e7McLZR
         j3Lw==
X-Forwarded-Encrypted: i=1; AL+hErEvfBOzC8OlAStbI63zQQ946pXKj6GPwOSHutEihfLusgtyz2CVilGXCAf7pDqZ3v4GBMpli1f820EO9Pk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+s9ud+4sKUZfk2QxiLOFKrSeNIYlH2urRdjYy503yz2rQ7i4yU
	aXqrh8V1GCnnCN0lg0EeIJRS2Qy3AmVvIMF+Tt90yceSADO93Bkl6zhLvvVKtZB7Ug==
X-Gm-Gg: AZFdTZf2wyEyxw5mz+EKoQjkykKy1jymFKfQyb7L3iS7qVvbj80BhBAEuHvEB4cmiA3
	qSeJBL498wmVhmcnyns8h3xQOIcrUGBsLH8ogGFIsqztgF+aGJysx4aK9vFyaKaw6YXIVvTfs7q
	I+HF8pY+0hI8TayGD+pjsuxb0Tw3Ha3yEIwGyw9nX0l8g9/b0f64bLe+GECkx6Uz9dYEG8lAIcX
	VMepEtFtei6TFWDyKJl8jWztSyzkI0wBxFNm2dGdspEBwnfdSvox0W/HDL57+zHicAnLVpgbxQ2
	r23emxfS7KLk+9cffviPHqrB2YtoWVhHdCaGXZ6unLvd4uTsd01QXyepO2AxBCfRUkzZzUXTu67
	10ibn2ahWTZ/rIsHgr+gdAG4lJDbUxmvb+YlDtF4dC5aAqXDHdPTWhABSoELOpxsiptDFHb+aOf
	XRgz+grGGx5/+i/af59VB24SoUrUvfJuZJiZ5RvB9bzVN7GwsFjeMTNPyyW0O3JTo6a/WuKuoN6
	mvqtsfRFX/NEPy6cuL2zgcDAVDNZ1NN+XKmbFedW4KwbkTBVgMEyUyJQASt7d1V9ccupVKogw6y
	UvjKJCVgiMcJ33rV9c96qdcaBv2h4Eca59rxRa7U6QDebwFuPKnUs5mQzGuDu3g6YPQ=
X-Received: by 2002:a05:701b:4594:20b0:1b5:1a41:f3b6 with SMTP id a92af1059eb24-1b5fe715c2emr1867097c88.4.1796825673806;
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6581e9sm8007730c88.4.2026.12.09.06.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:14:33 -0800 (PST)
Date: Wed, 9 Dec 2026 23:14:23 +0900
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
Message-ID: <axlgXxHq494C22-B@google.com>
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

Hi Nanzhe,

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

Hmm.  I see.
So fixed timeout is not that bad.  We probably still can do something
with the backoff, just need to think what.

> Once we stop increasing the shift when below the threshold, the tail memory
> waste immediately drops back to the baseline range.
> 
> Here I ask the same [1]:
> 
> 1. Is increasing the delay every time the threshold is not met a bit too
> aggressive?
> 
> 2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
> how many pages compaction could free across all size classes? It would be
> updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
> check the pool-wide threshold directly, instead of looking only at the class
> being freed. One possible downside is the extra shared atomic access on the
> zs_free() path, which might cause cache-line contention. Any thoughts on this
> direction?

Since this is the first time I actually received email from you ;)
(also other 20+ emails from you that I recovered from SPAM folder),
I need to think about it for a bit before I can say anything useful.
