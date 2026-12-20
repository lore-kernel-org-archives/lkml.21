Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760603;
	b=AY8z5iBq5KglGpxytpvuvFWPjkxpIT3WW9Kb+Y/ynV8gng297oaEdgp34yL1FoOVxfbH
	 LiW5NkH1EeSv58xAW59Eo1TcZjMKkZcgCGahI/aSXIXtrClcmpheNZCR4sSO2Tnl5Codx
	 xOIVV0SBeX+62QdIAbfuNKqsoC4CK/wxNHmprvaxslVjTQe+d0j4fwj7oyd1L2iF9Hg+0
	 +VKaPNBxxyj5Dh8AZq4USYXlYW4Y4EPoEcgkM+XXmOkY8pkyxgsFTE+jx6lBmZKCyW3U8
	 VSfDDwica/dEk/Bew9HFjttmd+Nl5EbYfNA5IsUuV0XcGT8E0sAshvwHUMlGXjkPBzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760603;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tTSVYIws8w7/Cgyv/XyBkcnwKn89oIXwlzMAYKpxdEo=;
	b=J880QmlrIduKP8L5WYq3H6mMNGBOFXGZQ0vMMjUnFC/phwnUpozriYzCgQf1v8Vcluwr
	 ZQv4iUOFHCboYPPX3nVuyWAF/zRtNUeKr1/IkO3qG0voZcDEsjSiNCGKQlIDEDtATMJpF
	 +NDQD1EBycLFgUT0sJvGG3fUgsFeKnhmVp+lO5karyHFiJyJ0ehhQZWuGap3kNsASnGR2
	 5YPKqZwID4q2VDoekm603N+yNtXXcA6FTiCqGPj0iOo0d8IDXEKx5isyFbNw9dffL0N3I
	 M6SDTuaQ3oklMhZxcTjhsS4E2kvgn95vbv7XD/XNfF7mJZ9bZjrkWkRu+71upX00/Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+F84yWs;
	arc=none smtp.remote-ip=95.215.58.114
Received: from mta1.migadu.com (out-114.mta1.migadu.com [95.215.58.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1DE606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A1DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+F84yWs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=n4tqUo2SPf+uKpqHLPfe2stEQPNRWU3ln+w/SGVQXfY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797760599; v=1; x=1798365399;
 b=L+F84yWsUHkDNtyJugidrndJ0FROBcHi3n80SUO4rrLlbtm2gKeC2kn9qixklGhyTL/ft9CH
 Ivn9CwdEzbOun/aaWvzOeSC/qRHpTrbXwZc2B5el8cM/SGGfrMB8OFHRTtX01JzCvJyUkL6ew7Z
 GW6+7O3fMkSZHIFk4KM4OhC0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 17dff9c0370018cf;
	Sun, 20 Dec 2026 09:56:39 +0000
X-Mizu-Trace-ID: 17dff9c0370018cf
X-Migadu-Flow: FLOW_OUT
Message-ID: <632a7a60-930c-44e3-8571-67c0092d3eeb@linux.dev>
Date: Sun, 20 Dec 2026 17:56:33 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
To: Xiang Liu <liuxiang.277@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>,
 Barry Song <baohua@kernel.org>, Bo Zhang <zhangbo56@xiaomi.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Yu Zhao <yuzhao@google.com>,
 wang lian <lianux.mm@gmail.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 4:47 PM, Xiang Liu wrote:
> This series fixes premature OOM kills in lru_gen_age_node() when
> min_ttl_ms is enabled, following the discussion with Barry Song and
> Bo Zhang [1] and review feedback on v1 [2] and v2 [3].
> 
> Overview:
> 
> - Patch 1 skips lru_gen_age_node() during boosted reclaim
>    (!sc->may_writepage || !sc->may_unmap), mirroring
>    lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
>    during boosted reclaim, anon-heavy workloads with few file folios can
>    hit a false OOM even while the node is balanced above WMARK_HIGH.
> - Patch 2 caps the priority passed to lruvec_is_sizable() inside
>    lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2) and
>    drops the now-redundant set_initial_priority() call from
>    lru_gen_age_node().  This lowers the first-pass per-memcg floor from
>    16 MiB (1 << 12) to 256 KiB (1 << 6) to avoid premature OOM across
>    many small memcgs, while naturally avoiding Sashiko's 1-page residual
>    issue and preventing tiny idle cgroups from aggregating to suppress
>    min_ttl OOM.

Both patches look good to me.

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>

A side note, not for this series. Since commit 7348cc91821b ("mm:
multi-gen LRU: remove aging fairness safeguard"), lru_gen_age_node()
doesn't age anything. It only does two things for kswapd:

- computes the memcg protection in a top-down walk (added by commit
   30d77b7eef01 ("mm/mglru: fix ineffective protection calculation"))
- does the min_ttl OOM check

Both belong to reclaim, so I think they fit better in
lru_gen_shrink_node(), right after the may_writepage/may_unmap check
and before shrink_many(), limited to kswapd. This would:

- keep the boosted reclaim check in one place. Today it is in
   lru_gen_shrink_node(), and this patch has to copy it into
   lru_gen_age_node().
- compute the protection right before shrink_many() uses it, and
   skip it whenever reclaim is skipped.
- drop the ordering dependency on kswapd_shrink_node().
   sc->nr_to_reclaim is already set by then, so things like
   set_initial_priority() don't silently become no-ops, as described
   in patch 2.
- let lru_gen_age_node() go away. kswapd_age_node() would then only
   handle the classic LRU.

With patch 2, the min_ttl check doesn't depend on
set_initial_priority() anymore, as the priority is capped at
DEF_PRIORITY / 2, so moving it after set_initial_priority() wouldn't
change the result.

-- 
Best regards
Ridong

