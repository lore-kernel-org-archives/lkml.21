Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870668;
	b=sfBD9UBTFdLqHguJfiJhtzTX0V5Q47+hh2usYpI4wgtp/a92zm56d3Ve+Gk4do/v3Uxo
	 PV2DNeAxI5/2/s9+RU46oVnKroNxqP/J2WAfbIfvSFfGeeEVBfZ4YDKjzbZR5FO0z1+tf
	 D4bHeI+GJPscKalzWyQ0SqNzkgU7NVNTSXbkddUENaEJqI4uAMsJ3eC5h9IHI9GzeVCZQ
	 83Dvj/s7uaEVHkjpKjdZMNtBFTqZ/tbLHFJ9zR13/77zCvdit38eKJECLUzEk7a1qh6hm
	 sxgiWQUtuXilNvFwB9tS/86hDgLGBqZrPioVZEx4InqtVy8M3dvZ/Xrx+jgWNP/PPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870668;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=msl/SHUTKJpWYjvadLf/jYBc0KsumjMa6B9hV1n4gYI=;
	b=5ip2o7LngD1G59gIMB8GWlRSycXMkbuzE7fRE6ysZw6P4ogiZPtVix0JCOLwNJr25PnH
	 VH20OCP5tLuMRnBNViH0x+1dXkO5vfDghtvy4OJdNrV5ZoLDPhA4RBF94JoKTLUs/w+Uj
	 QtyyqaH869h+ibRfQQeUvQqRs/yQrTlSJukDyvvhTLIY+d9t9Q9pSGlbF+JDxWcvis5Hx
	 HTnM3bi6MMMi0LMSkFF6NCNgcCWtq+D3Anrg8wW+5BUK/HooTG1+aQv3kvAVBwYQpJ6Nb
	 gy6H39QItciJWn/X0D02ZRd6nvxi0wwgHfRA/a6vbtFvIV0ugpTpY/eZ+9B13nwQ8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jP0+SocX;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197DC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 197DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=jP0+SocX
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796870664; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=msl/SHUTKJpWYjvadLf/jYBc0KsumjMa6B9hV1n4gYI=;
	b=jP0+SocXA2+0JQl4w/qqRv+j+mDs4cfBiVCzlwFkwOWAuvwrDmlOKuUj9a0GKrZMye/FgXHpTDpNCbZq1p+PHm85aGlbnANaincCdT9uC1Mu3rQQoCTB2cxiTI/4miTpo1IfUhkKDvbh5Tp6D0b54VZBz7Oe239iWcKoC37aerQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R261e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGv9fai_1796870661;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGv9fai_1796870661 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 10:44:22 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>,  Dave Hansen
 <dave.hansen@linux.intel.com>,  Andrew Morton <akpm@linux-foundation.org>,
  Michal Hocko <mhocko@kernel.org>,  Shakeel Butt <shakeel.butt@linux.dev>,
  Qi Zheng <qi.zheng@linux.dev>,  David Hildenbrand <david@kernel.org>,
  Gregory Price <gourry@gourry.net>,  Zi Yan <ziy@nvidia.com>,  Rakie Kim
 <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com> (Joshua Hahn's
	message of "Tue, 8 Dec 2026 04:14:45 -0800")
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
Date: Thu, 10 Dec 2026 10:44:20 +0800
Message-ID: <874icl97nf.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii

Joshua Hahn <joshua.hahnjy@gmail.com> writes:

> When a memcg hits a memory limit, reclaim demotes folios from toptier
> nodes and only swaps out the ones it fails to demote. This is so that
> limit reclaim participates in the cross-node LRU aging process.
>
> But demoted folios still stay charged, so it does not bring the memcg
> closer to the limit. It still counts towards reclaim progress though:
> - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
>   the pages are not swapped out.
> - try_charge_memcg(): Demoted pages count towards progress, so retries
>   are not used up.
>
> When toptier nodes have room, this is the undercommit case that commit
> 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> describes at the end. A memcg at its limit keeps demoting its own memory
> to the lower tier with no bound, as long as demotion target nodes have
> capacity to take the demotions. This leads to memcg-limit bound
> workloads on otherwise empty machines to run mostly out of the lower
> tier. If NUMA balancing tiering mode is on, the demotions constantly
> churn against promotion that then brings those pages back to DRAM.
>
> This has been observed in Meta production workloads, where we see
> pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> continuously being hammered while DRAM still has 60% of its memory free.
>
> In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> node whose free pages are above WMARK_PROMO plus a watermark step, as
> long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> tiering mode. The extra step keeps a node that kswapd has just balanced
> from immediately counting as having room.
>
> The tradeoff is that while the toptier node has room, cold pages that
> the memcg already has on the lower tier (e.g. from proactive reclaim
> or earlier pressure on the node) can stay resident while warmer toptier
> pages get swapped out first.
>
> This still leaves 3 participants in the cross-node aging process:
> proactive reclaim, kswapd / global direct reclaim, and memcgs that
> cannot swap out.
>
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> ---
> v2 --> v3:
> ==========
> - Made sure not to let the watermark underflow. I opted to leave a
>   comment there since it wasn't really obvious to me that this could
>   happen.
> - Wordsmithing
>
>  mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
>  1 file changed, 34 insertions(+)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b8628..ddaca0d4806f0 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
>  	}
>  }
>  
> +/*
> + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> + * more free pages than the promotion watermark, plus one extra step. The extra
> + * step keeps a node that kswapd just balanced from counting as having room.
> + * Proactive reclaim and memcgs that cannot swap still demote.
> + */
> +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> +				    struct mem_cgroup *memcg)

The function name feels a little too general to me.  Could we make it
more specific -- for example, demote_for_cgroup() or something similar?

> +{
> +	struct zone *zone;
> +	int z;
> +
> +	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
> +		return false;
> +	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
> +		return false;
> +
> +	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
> +		unsigned long promo = promo_wmark_pages(zone);
> +		unsigned long high = high_wmark_pages(zone);
> +		/* A concurrent watermark update can leave promo < high */
> +		unsigned long mark = promo + (promo > high ? promo - high : 0);
> +
> +		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
>  static bool can_demote(int nid, struct scan_control *sc,
>  		       struct mem_cgroup *memcg)
>  {
> @@ -250,6 +281,9 @@ static bool can_demote(int nid, struct scan_control *sc,
>  	if (nodes_empty(allowed_mask))
>  		return false;
>  
> +	if (prefer_swap_to_demotion(pgdat, sc, memcg))
> +		return false;
> +
>  	/* Filter out nodes that are not in cgroup's mems_allowed. */
>  	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
>  	return !nodes_empty(allowed_mask);

---
Best Regards,
Huang, Ying
