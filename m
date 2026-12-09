Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826741;
	b=ujw2j0CjLovOX0Om5LXQqzmsZ4AbYi7bOLuYWjcxdOKKLth5YVlQvxDpfda/i0s8tSri
	 MhzlVNO4cDNeVtE2goEhgV4ctHg5eztHxg8CfzsqvMrp1wOfsRmn/oeNi2hich84NicI8
	 gK+T9McfaE7gc+XnAhE0dD82DK/kgTagPlzUYlt7UsFQNmhpkUaFXeTGs+R6ipqBPnE1+
	 9CHvb/AZ+ec++0u2/yZl4QZjQXhnecS3znRzPrwcgXuiXm1vyDG0OUGIh0S8tulW6W/us
	 SWAKXOadB0EDL1/YRu8DFuHPFwm4+MxxZjzeYzkiiJjRALHLKNhE1efsGLKSkyKthrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826741;
	h=DMARC-Filter:DKIM-Signature:Subject:X-Original-From:
	 Content-Transfer-Encoding:References:From:Mime-Version:X-Mailer:
	 In-Reply-To:X-Lms-Return-Path:Content-Type:To:Cc:Date:Message-Id;
	bh=8GYpfiPSXAfzW0gOig7PY3RreonWC2ZfdJvk8MP+6Vw=;
	b=SCqumv6eVpTHZKsbGm4DRy9moazWIHN1xYQ0clWqrmq1wOCWvrC5nEtK/8WdW9lr5ypJ
	 4WOfJQo0zkgRq+yT39xX4xdchxKualKVliQqhSzkEQAzSSW6QbOVb3wcCfjtsFqqun8nQ
	 hQGXKvk1R0xKNhAQ0soZJXdxmmQnCszfkp/nR51VdJyiPZAiO+9XPc2UMRIRFLRgrQfl+
	 lgvSbGKVBPYz63mmV06nirB+lB10AgWzwQO+8MMnwMp/rFgygTktPVRD6CCzoZon6Y25J
	 ailaAFBpPt1j5nYhWxb8kdsmRmV7/HZbieJf4tSBK2Vy4PRWRCgQbnHC6wsVv3bG98Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b4NCpSfM;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382B8606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=b4NCpSfM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826729; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=8GYpfiPSXAfzW0gOig7PY3RreonWC2ZfdJvk8MP+6Vw=;
 b=b4NCpSfMb8JAF5WjNAIGGhbABgKvCxyXCj98CalV0EJ1gt1dNoUEN7JV1rGMeXHkVI8o2u
 SfJ0SBkQHgvDxD1rkHYcROmbM35mlN+BSUfsgdHYivhA53Uq8/056FFzt0ir+D1pwwqgZv
 7gGJhyEFgOIbNv7bY4TbS53985ygxBH81INQQAvsQTHCb4Tgy/cbv8rqkOhdPx/6pWBxtB
 Lz5nojh3+kFhprKEfjE1yVMiCBam9rjMtd61cAwtuiybiatSmuTyNFz/IK+vXsIubf/7lJ
 flC0CAb6bhVhdXEoPt0GZihxK2XxB4Aw0CHjeCessEb+eRkv608SrwP4duUzxw==
Subject: [PATCH 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.20.1
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Lms-Return-Path: <lba+26b196667+1e3508+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
Date: Wed,  9 Dec 2026 22:31:31 +0800
Message-Id: <20261209143133.4163015-2-liuxiang.277@bytedance.com>

Before commit 30d77b7eef01 ("mm/mglru: fix ineffective protection
calculation"), lru_gen_age_node() returned early when
sc->priority == DEF_PRIORITY.  Because boosted reclaim exits after the
first pass (at DEF_PRIORITY) when no pages are reclaimed,
lru_gen_age_node() never ran its min_ttl OOM check during boosted
reclaim.  That commit removed the early return so that protection is
always calculated on the first pass, inadvertently exposing boosted
reclaim to the min_ttl OOM check.

In balance_pgdat(), boosted reclaim (nr_boost_reclaim > 0) stays active
only when pgdat_balanced() is already true (if the node is actually
imbalanced, balance_pgdat() clears nr_boost_reclaim and restarts normal
reclaim).  For boosted reclaim, balance_pgdat() clears both
sc->may_writepage and sc->may_swap before calling kswapd_age_node().
Immediately afterward, lru_gen_shrink_node() bails out via:

	if (!sc->may_writepage || !sc->may_unmap)
		goto done;

without scanning any memcg, and balance_pgdat() breaks out of the loop
because no pages were reclaimed for the boost.

However, because lru_gen_age_node() still runs with sc->may_swap == 0,
get_swappiness() returns 0 and all anonymous folios are ignored.  When
min_ttl_ms is enabled on an anon-heavy workload with very few evictable
file folios, kswapd can trigger a false OOM even though the node is
already above WMARK_HIGH, swap space is available, and no shrinking will
take place.  Note that decoupling the min_ttl size check to
MIN_LRU_BATCH alone does not prevent this when evictable file folios are
below MIN_LRU_BATCH.

In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
< 64 file pages, ~174 MiB free (well above the ~10 MiB high watermark),
and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
boosted reclaim even with the MIN_LRU_BATCH change applied.  With this
patch, 14 boosted rounds returned early without walking memcgs or
invoking OOM.

Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
and avoids a wasted cgroup traversal.  Skipping
mem_cgroup_calculate_protection() here is safe because
lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
shrink_one() under these flags, and non-kswapd reclaimers calculate
protection themselves in shrink_one().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Cc: <stable@vger.kernel.org>
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..fc8153cadeec 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4557,6 +4557,13 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 
 	VM_WARN_ON_ONCE(!current_is_kswapd());
 
+	/*
+	 * lru_gen_shrink_node() bails out immediately in this case, so skip
+	 * both the cgroup walk and the min_ttl OOM check.
+	 */
+	if (!sc->may_writepage || !sc->may_unmap)
+		return;
+
 	set_initial_priority(pgdat, sc);
 
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
-- 
2.20.1
