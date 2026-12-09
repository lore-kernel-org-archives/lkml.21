Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.192
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822680;
	b=EVw36JmP2VuQsj5dtAWlue40elsJ4P2vcGS4qt7L4o4zrrP12xw+oRxToKFzSkqFvQiT
	 IbyIBZilDKMer5sZ1I/hylM/1+jq39BmI7xay5PFp31Zx1EkDT00LJOol2Pgps5KIn6hM
	 Grg2R/Bits90AZGe4H8DJYZQLrS85BpMdrHpZfWPoYOmmhPmsgsBa6ncbcJOXeiFjuabS
	 ejamL5/iABycNrItt5l/b69v3xznNBbBCO3hnu6Z7uS82tgibNgHfk/dbwMFLTHEY58uf
	 Xjew7qqYEgC0HBDnm3ojlhVVIWzK7wI6Au+P375IS2TNTTm1ctMJ6IgafhADFdWmg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
	b=C7jYhucps6tSSyWTCy8LRaJ/SN8weiEMkKJ6/CtrV/NLMYl7ZwApMZ2wdly3DwcED7/2
	 /+4aE4nQTGFOZUpkiHIR4dmmkVTf6fQfYcqCUoRQo8TFZRQ59/07VjoADYUQMuLDh8xnK
	 zZeB/WeL6rZG0cCS822GcKgPFwh4JEC2JhoUDlSdKe6RpG66N8NXsw2aTE9U33amtHHpA
	 QeXHuLPy6aduGRHyM+BjdJ1Oic5SLgYlX5gXMNOLun+/zUTiTpOE6fTi+UpDB5ZAcJdMs
	 xt47gWC74i0oEC/soZgAGAb9HghYU9LbeBtdtrSY19FcEJ1hme3WgKgDBlvRWtuqsxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzjli7Ez;
	arc=none smtp.remote-ip=74.125.227.192
Received: from mail-pi2-f0.google.com (mail-pi2-f0.google.com [74.125.227.192])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4527606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:24:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4527606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzjli7Ez
Received: by mail-pi2-f0.google.com with SMTP id 41be03b00d2f7-ce135061a3cso39045a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796822679; x=1797427479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=Fzjli7Ez6sI4LDd2rnqKlaywOlUiMfz7VtjS7WgUhVEkW7VQz5f1zPaG6sP/Vv82Fb
         4+FTr+aBFEWxkPczbzSpGklvAZbH9JRKPYHEfFZ9cNz1LlCypeXu0LykMEqzqjTIowsT
         c9jI+2fHZ2t8Ws4CG73GdI1km16g6xBB4LbZ/44EUoEvXqwZmIDxqTgcIsmBLWcjcJ1R
         9NDmq4ZoSWNHCswyT9ITIYAZOxFfoAExhTVODGENU+g43tcyopQuTmygqIoCZM0hha18
         aXCb+/ZogD4vC9cbAuo8eO6ToMweOW+qo/slaiDhajQqQoG1OC4zIAc6bklyjUaBl9Sm
         ujjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822679; x=1797427479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=POjPtsg51dCI4aD2GzSW5cChZNhQSi2zh6/jWGmrbPI=;
        b=SvadAxirVpWctuP2sNrwDGK+ycDEOysBH4JRf80JVYwcOeO59dM4Mz7Tq3UuXfCcyK
         9LargHMQiZX4LXoL7/RKp47A44udhGNDrXLzLU4eTHeJRFGdXWmTWZioq1oREK/pekc3
         aPgTfstalVqObkh49qEaBSriXXA4PDJZ7CLSqP1pTjuh6ClMBqO8uvYCH6BZHk+xwQt7
         pyuP8gzXVMSgP+N0/p6AdFynX14iwwHceETRGCoTDBPnsMoz/jSqWBOOUwopLTr2HHPW
         gbDtZl0+r7OuOk9FFwpQQoHJr7N7JtgvnLpiLhctbuNrVv3hVOPzdWlZZwZfknyQnS8e
         COtw==
X-Forwarded-Encrypted: i=1; AL+hErG/5EThBR1xhL4oPnGs33tbTx+9M5rQ3ON+hZ/pTMaY+d/pF+KXiMic7PuhPMfaCJWpabhwTP07Y37STNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhnOOJ907fbxbhHhMZJmisfnF3bu1L81utkRQAZaeX20wu54Ki
	4lQWThdtK1bCKyTYPUNpuK4od2CvgBCvnwgXw6Z8kIh8M7OFMZRyZJZw
X-Gm-Gg: AZFdTZezg79KSjEsGchwtuUayT234ygqDvUuaBFrR9GPU3zZxNrT83UDXXQGsgcHOUJ
	flay9WIQSKYHSe51Z+UwcUdrTgCi5cK+xf5ERTuhOc2VvFAUp0/Y2x0F+/9rkBBk56Ogklrp03d
	H4taLiM9JNfjOlRmO3ybw/7IKYG0M220iA2SbPQ4izbKQLfPXdeiOS/qn/gcWsc/RwdgFGOKEwv
	e2sHkJZmGFRqDJg1XL6+V+pDVPkpGeIrVaG3igYazAAiPcaQx41vj9AtvbXCPsWe1oNzJ1TLM7B
	IW0PnaHZEFdnF9yZgzQysYouDrvbO56noBMYqkmRTYFvFquMii2cG9FdYmMbzo8dpBJYf6hF7Lc
	R8Spx8xDn69dQToQZKW6mSjwZcKNgEGycpqKoHmYzTRnJwfgWu+SNfRysEIlFQmzjs4BksS6vpo
	0zKHAYuDZoFvDvm2uWjxt3oYO4P+LKkcvPoLYMi1VYCbGhlEdgPapsVrCF/6XQMkvVLn8ckybZM
	2pOTWW/bapk/nusnhluoEK3oVoCfsuGPJcvIk8z1iH6QUKFRSNyMipeD+Fvy8So8+aXzT1UHc1/
	Q9avC7vBjVsS1BlVk9itVjP+XhEYD5TGb4KygQXluBftMvcKBLmu0nazY19cgA2xcmS0
X-Received: by 2002:a05:6a00:1d0f:b0:883:7868:94d7 with SMTP id d2e1a72fcca58-8e4fdf406bfmr2225517b3a.10.1796822678943;
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e624514612sm119038b3a.31.2026.12.09.05.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:24:38 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Nanzhe Zhao <nzzhao@126.com>
Subject: Re: [RFC PATCH v4 5/5] zsmalloc: back off deferred compaction on no-op runs
Date: Wed,  9 Dec 2026 21:24:32 +0800
Message-ID: <20261209132432.2367261-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209064551.1637354-6-senozhatsky@chromium.org>
References: <20261209064551.1637354-6-senozhatsky@chromium.org>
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

Hi Sergey,

> 	pages_to_free = zs_pool_can_compact(pool);
> 	if ((u64)pages_to_free * 100 < (u64)total_pages * threshold)
> 		goto out;

I retested this on Pixel 6 with a shorter workload than our initial test
on Chris's standalone shrinker removal patch [2] (using the same workload
as in my previous v1 email [1]).

The delay here still quickly climbs to the 80s ceiling. I compared three
setups across 5 runs each (zram 8G, threshold 5%):
1. Baseline without this series applied (shrinker intact)
2. v4 without backoff when below threshold (forcing next_shift = 0, fixed 5s)
3. v4 default (dynamic delay, 5s-80s)

Wasted memory (mem_used_total - compr_data_size) across 5 runs
(values are mean with min - max in parentheses):

Metric                                Baseline (shrinker)     v4 (fixed 5s)           v4 default (5s-80s)
---------------------------------------------------------------------------------------------------------
Wasted mean (MiB)                     33.1 (28.6 - 39.5)      40.4 (35.9 - 45.7)      72.7 (61.0 - 80.7)
Wasted P90 (MiB)                      53.0 (44.7 - 59.3)      73.6 (65.1 - 84.1)      195.1 (138.0 - 268.5)
Wasted P99 (MiB)                      182.7 (104.4 - 259.6)   179.7 (169.6 - 200.6)   339.0 (272.5 - 382.8)
Time waste > 100 MiB (% of run time)  1.9% (0.1% - 3.7%)      2.9% (2.3% - 4.5%)      19.5% (15.9% - 21.3%)
Time waste > 100 MiB (seconds)        13.5s (1.1s - 25.7s)    20.7s (16.6s - 31.4s)   139.0s (114.4s - 155.2s)

Once we stop increasing the shift when below the threshold, the tail memory
waste immediately drops back to the baseline range.

Here I ask the same [1]:

1. Is increasing the delay every time the threshold is not met a bit too
aggressive?

2. Is it possible to keep a pool-wide atomic_long_t pages_wasted, which tracks
how many pages compaction could free across all size classes? It would be
updated in zs_malloc(), zs_free() and zspage free, and zs_free() could then
check the pool-wide threshold directly, instead of looking only at the class
being freed. One possible downside is the extra shared atomic access on the
zs_free() path, which might cause cache-line contention. Any thoughts on this
direction?

[1] https://lore.kernel.org/linux-mm/20261205085745.12736-1-zhaonanzhe@xiaomi.com/
[2] https://lore.kernel.org/linux-mm/CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com/

Thanks,
Nanzhe
