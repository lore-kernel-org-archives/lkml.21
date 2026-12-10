Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924266;
	b=depZTRshOXBLirPOm8FKuysaGYBM9o9SUlx3Rxbwgv24mOWq+DrcmXAFH+fE86yiXqdO
	 EWm52srXZj+KRx9IwV09FwYGiEv/54nx28ujTlI80B6ir6KNUYYaehnos2A/z2vmyNnGg
	 Mi7fxjtfnYbjiF6Wv2enTcPEUrCO5+xFf1g5dwYfXK0rp82eXETNe5wSDWRIyJpkqjVhq
	 p8cRvJzG2E5WXjlOjSHdC08UEDCEqHMPMaxGAQIL2TLq+WMVzqqAsIYVmZXcaI+QHMXvv
	 JGxrj8gl7yp6idRmOwZfw1qBxWlrMP/LiwI6BE9KhN64wTtVzzbKCjIXjC7XRD+5pSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924266;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+JQOYBxdSDHBd9qbuhiP5Eej4DBJ8hVf0dRxRlEwSJ8=;
	b=3w4yFbD4ACaA8twDTjm1789XsmGyzy6Yn+hu2nGtRYXr31y8fNFgddRrar1uBdaC5Buz
	 65F0bNpqEe9DcQNNB5HZIjJ+G9dbZoyV6nYNyjOlYbApy8T8NCgflxMUsg+6HFSq4LfU1
	 IMXF71u00wyZ0bhupUgoTwf6fS/5EmNzyEo5w2VOjb4lB7gmFFKssupIDkctcLk1SUsJ4
	 ovsdgT9lZ5C1PTu78P58lOQxEPbq4cWrFtmUyRY3vPQf6npZD40KXX463w25Jb05JNawq
	 9gRfN3Eftr9PDG2yg1nfH9CyR+iDKq8pez+rJmNRoFij+6T4IMR4XBS6AQSKwpWLxxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aktPnIio;
	arc=none smtp.remote-ip=91.218.175.2
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAA1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAAA1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aktPnIio
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zYQKAEWArvZlE1Un88ZzPYF8XwKX1qn2TsbXAXpBMms=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796924262; v=1; x=1797529062;
 b=aktPnIio87yJbBQ64tRhTVROELeHKp9HTUpPVqmeDLUln88AVqLPCIhwlTVMBEXic2jvWTix
 L95stiA/B6RUsqUOUc2rQGKqZvhBTyVoFhXReXSt1M7bEWtIpv/EWgoL47sBxHlr5p/ejDrgiIe
 p0OP0J6OW9qe126B5i1nKtUE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 19b5d703af50108b;
	Thu, 10 Dec 2026 17:37:42 +0000
X-Mizu-Trace-ID: 19b5d703af50108b
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 09:37:40 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <axrhndQ0Jy7qB0qj@linux.dev>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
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
In-Reply-To: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>

On Tue, Dec 08, 2026 at 04:14:45AM -0800, Joshua Hahn wrote:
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

Hi Joshua,

I think this patch is just papering over the corner cases of the
existing reclaim code, which is itself very confused about aging now
that we have tiering and demotion.

Before tiering, each NUMA node aged its memory independently (whether
that makes sense or not is a separate discussion). Once we define NUMA
nodes as tiers, aging spans nodes/tiers, and demotion is part of the
aging process, similar to deactivation from the active to the inactive
list. Johannes made the same point in 3f1509c57b1b. In that world,
avoiding demotion messes up the aging, and the tradeoff paragraph above
is exactly that. That said, activation and deactivation within a node
are much cheaper than promotion and demotion across nodes.

However the reclaim code is still structured around aging within a
node, and demotion is patched on top of it as a hack. For example,
get_scan_count() computes the scan targets of a node only from that
node's LRUs, and shrink_folio_list() treats demotion as one more way
to evict a folio and counts it as reclaimed. That is why demotion
counts as progress for a memcg at its limit even though nothing gets
uncharged. This patch adds one more hack on top, which decides who
takes part in the cross-node aging and who does not.

We need to take a step back and restructure the reclaim code so that
demotion is part of the aging process from the start, for example in
how we compute the scan count. I think aging needs to be done across
tiers/nodes, not within each node. I don't know yet what that will
look like concretely, but I think we should invest in that instead of
adding more hacks to reclaim.

Shakeel
