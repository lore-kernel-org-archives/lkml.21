Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707246;
	b=m+2lOPGXU6Aw7M3+jtglV2x/T8izIUsFoXph01D1V5kOyAA7KsxykFQU/glC5U6iP+JU
	 msIEBXzw9kEpfrBtWRK59vGp7IV0wptfLI8IPS7lKfzrw7NjqwIBQ5W9vRdYSI+Z1eCIp
	 Z1cNo/AQ8swuPj10w5Y6ZqtoC1ZP+5BRKBOxf4Iwe7WmLJjsqtaCNpa6ZAS7w+8vZ7bZy
	 3zPliIQOu22gFXJcy8jwE0AuYOIlpIDn1yxVh+6BWJGS9qQSdJgY3VgEJUKIz8tTG0Hd9
	 WImHepvdojbOI/SyHrRNilCyr6TYtOQaaditLT4NP18Ph6V1J0pmuJk8Kz3dkEaj8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
	b=2PBal7m3l8VphWMNUD6KQ0kOcVjveATM+x50V+RsJTS6CQ78RsuzOdqkRPC6QsxJZCuZ
	 mtnmKjNTzhisJLzH+MUVpjQeptrreXqSuy7U9yEmgcuJxIWQ1VTxtRPNPS0nNY9eUxuSG
	 iIjRpPBvYJlYlzR3ZigbPO+OtbsazMmPtFHMITPSPhKodsJ2o6pLVHWQx5QUgOyrnUuyd
	 ycWJMEN0w0WgRmHXOQ8E3+fTPO3OOr6Y76eZKcuCqol8U7aMbCeOXB78RhQ7I2W43wD7X
	 hO4jCErtUiGWIvrC1diRuDT5IZWnExhhcy3NiXkxMYLJ+2U+wS+EpW7LUrjTOS7cEAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dq8X3St3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE87606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AE87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Dq8X3St3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso56300155e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798707244; x=1799312044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=Dq8X3St3shIFJMRNHLDD1sIFmaQ0bWBfn1QUXGADxlOpNwh9Q5xAhhL54MV80N4gPu
         YliOy3Y1+/z1x7I4o3D0SaDQEOmMd+1jZFZJORe9nroMw7U8d3Zf7lMgmXw9SSgGxMrZ
         +p9NoMS1lnE1TZ1nrWfh9YRdLTLMzAo7ZstqSgb7UWV3QCZ/IKJsxKjk42p0IByC/Ntq
         rPILyXwTibUW0QebfVTAIGgMSfLMFQWIP4nsZUDppb2cNp4HM+eljG4WATXVhsSfIqNa
         nQd2c8RZXLciPBjiSkLUIPGMKY+h+cmb4oy2ULJJ3o4sZK1lPSlfVo8BDQEsM+Yw4upu
         vN2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707244; x=1799312044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSSgvyXdrQU13P3S96PyeD6w/xtFi+By8vDd+sS4Abw=;
        b=xrCQ7YuaiWAs2QKZayVvjDeXD+/DOOPIJXr7PonX7N8JPNr1tHPuMXoM1IEobjOPBI
         C2MIRKMrkeDq3/+dmXLETjZqmF11P70sVmiFPeaChI+qGW3pEuepwOnJ2YMF+0hMDcTN
         5PYDwIQOl0/d9cUQCMN5ZEMoyTy+NBVQqtbOS+T4H5i6jkw7j6lozDgqRPaRKA3E442M
         ZtC8PNs7aSzMNbrUw/sh1Xz0gdOKMI5aisHNSuhSW1O5Nv3wqaXI4qDzsVWnnx9deXiZ
         Kmie+f5fNXPznAj0xZ/2dtPjpYsHdhAhYwc79IqFC+8B3tm9g8nQI69cjuc6WYmRuSdj
         y4Eg==
X-Forwarded-Encrypted: i=1; AL+hErF48dbn+2YxE4/npq6Xe93RjndfXoaiAts6yP8rbQ4YXI5BLBpfLjUoI0Xu/ZTByAlUlr+g9md6Yjl19Hw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHy07Fsl17WGRnQDvfrmRLd5H26lGxF6sWLvjyPisVKl2CGkQFr
	8CMmC1jnX/gId+PbEpboUQ10O6GE7Oq0qZumPzj2SdOSo0kabnyKlhcjBGpW4pF19Oo=
X-Gm-Gg: AZFdTZcUlCqRQDbZZkgHfQ05nsm0s7tYNmbP34432f4d0nUKb/1ilyKCaR2WAe8qrNT
	qtaAXVY77whZbpLHPTVKQdblBqE26HHA060HSaBJ5a8fCP57ryxeoRt+00nDM4jZ2zusLF2f2n/
	1Oh98JMKUgDXAOWkejOcJxf3SLS1AJTahqzYAyUkspTnpbKWd/x+i4XRnXPIkpfLRR7xJMM0qJb
	cYgzw30uZxuHAyMyMTELq7vxBupCyEjCXT07YQ05Zz6ZHpAgFH6rL4aS+oZXWykBOFZz253gnNz
	sR6IAj9vYd1l/KUi0r/8F3H3hWpmRAt4tz+Q/xFOjfrgBff2lHyX8qFRype1shLCLqSGj8KqGXu
	a51hZMU4QUTiFbttiOiOED4qJkS/qXkPSI/LPRd/99Cg6buo+9srIIeWWaMZqIMAwuHgrP33Ln5
	Dtqn2A2BSe/FTVkkAUcT4ptSTggeRWQf/vcbhjrIvX4So0exhS+p1Ad3DjdbkpLMnz3J+GRdQjG
	yYuF0QRE5TmaM1ggZNvQKxIMzy5TBAsCk5w2QO5ugSVqwne2d+EwdA5j4HmseQete0URltuSZnI
	buUAE0Y4Wece/viub2DZ0eTelG5SPCzNVkADWfyIGpSfHdKwwgRe7xWhRE864g==
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr459495305e9.28.1798707243949;
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm76461369f8f.59.2026.12.31.00.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:54:03 -0800 (PST)
Date: Thu, 31 Dec 2026 09:54:02 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] memcg: make the per-CPU charge stock page size aware
Message-ID: <azYYKnry0tz980Hc@tiehlicka>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>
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
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.1@linux-foundation.org>

On Wed 30-12-26 17:38:23, Andrew Morton wrote:
> From: Michal Hocko <mhocko@suse.com>

Andrew please send this as your own patch. I am not convinced that we
should be separating MEMCG_CHARGE_BATCH from the actual charing
(MEMCG_STOCK*). This just adds a hidden complexity.

I am not going to nack this approach and will let other memcg
maintainers to decide whether we want this or 
https://lore.kernel.org/all/20261230095927.237372-1-mhocko@kernel.org/T/#u
(with updated changelog sent as a reply) merged.

> Size the per-CPU charge stock at 256 KiB rather than 64 pages, as
> proposed by Michal Hocko [1].  On 64K-page kernels, this reduces
> the stock high watermark from four MiB to four pages.  Keep at
> least two pages per slot so the low watermark cannot be zero.
> 
> Leave MEMCG_CHARGE_BATCH at 64 pages.  Reducing it globally caused a
> busy memory.stat reader to flush statistics more frequently.  It also
> reduced the amount of work done by one BPF proactive reclaim call.
> The stock-only change preserves those other uses of
> MEMCG_CHARGE_BATCH.  Measurements are below the cut.
> 
> Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [1]
> Suggested-by: Robert Kolchmeyer <rkolchmeyer@google.com>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Roman Gushchin <roman@kernel.org>
> Cc: <stable@vger.kernel.org>
> ---
> Testing on 72-CPU emulated arm64 with 64K pages:
> In an earlier three-way test, an unpatched kernel and this stock-only
> change had 113 reclaimed pages in the same focused BPF test, while
> Michal's global batch change had 57.  A separate powerpc64 test
> measured about 10 versus 160 statistics flushes per second with the
> global change; stock-only retained about ten.  On the four-change
> stack, 72 sparse page faults succeeded; peak memory.current fell
> from 52,428,800 to 18,219,008 bytes compared with the unpatched
> kernel.  Neither endpoint OOM-killed the workers, so avoidance of
> Robert's production OOM was not established.
> 
> The tested source is identical after folding the two diffs.  The
> effects of "memcg: make MEMCG_CHARGE_BATCH page size aware" and
> "mm/memcontrol: limit page size scaling to the per-CPU charge stock"
> were not separately isolated in the latest run.
> 
>  mm/memcontrol.c |   17 +++++++++++------
>  1 file changed, 11 insertions(+), 6 deletions(-)
> 
> --- a/mm/memcontrol.c~memcg-make-memcg_charge_batch-page-size-aware
> +++ a/mm/memcontrol.c
> @@ -2104,9 +2104,14 @@ void mem_cgroup_print_oom_group(struct m
>   * Watermarks for a charge stock slot, in the spirit of pcp->high and
>   * pcp->batch: MEMCG_STOCK_HIGH is the high watermark at which a slot is
>   * trimmed, and it is trimmed down to MEMCG_STOCK_LOW rather than emptied.
> + *
> + * A slot's charge is in memory.current but is not in use, and every CPU can
> + * hold one for the same memcg. So size the slot in bytes: 256KB, which is
> + * MEMCG_CHARGE_BATCH pages when pages are 4K. MEMCG_STOCK_LOW must not be
> + * zero.
>   */
> -#define MEMCG_STOCK_LOW		(MEMCG_CHARGE_BATCH / 2)
> -#define MEMCG_STOCK_HIGH	(MEMCG_CHARGE_BATCH)
> +#define MEMCG_STOCK_HIGH	MAX(SZ_256K >> PAGE_SHIFT, 2U)
> +#define MEMCG_STOCK_LOW		(MEMCG_STOCK_HIGH / 2)
>  
>  #define FLUSHING_CACHED_CHARGE	0
>  struct memcg_stock_pcp {
> @@ -2177,7 +2182,7 @@ static bool obj_stock_flush_required(str
>   *
>   * Consume the cached charge if enough nr_pages are present otherwise return
>   * failure. Also return failure for charge request larger than
> - * MEMCG_CHARGE_BATCH or if the local lock is already taken.
> + * MEMCG_STOCK_HIGH or if the local lock is already taken.
>   *
>   * returns true if successful, false otherwise.
>   */
> @@ -2188,7 +2193,7 @@ static bool consume_stock(struct mem_cgr
>  	bool ret = false;
>  	int i;
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock)))
>  		return ret;
>  
> @@ -2304,7 +2309,7 @@ static void refill_stock(struct mem_cgro
>  
>  	VM_WARN_ON_ONCE(mem_cgroup_is_root(memcg));
>  
> -	if (unlikely(nr_pages > MEMCG_CHARGE_BATCH ||
> +	if (unlikely(nr_pages > MEMCG_STOCK_HIGH ||
>  		     !local_trylock(&memcg_stock.lock))) {
>  		/*
>  		 * In case of larger than batch refill or unlikely failure to
> @@ -2822,7 +2827,7 @@ static void memcg_enforce_high(struct me
>  static int try_charge_memcg(struct mem_cgroup *memcg, gfp_t gfp_mask,
>  			    unsigned int nr_pages)
>  {
> -	unsigned int batch = max(MEMCG_CHARGE_BATCH, nr_pages);
> +	unsigned int batch = max(MEMCG_STOCK_HIGH, nr_pages);
>  	int nr_retries = MAX_RECLAIM_RETRIES;
>  	struct mem_cgroup *mem_over_limit;
>  	struct page_counter *counter;
> _

-- 
Michal Hocko
SUSE Labs
