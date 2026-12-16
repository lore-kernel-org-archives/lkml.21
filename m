Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410873;
	b=Y6WTTJc0S89Ef2xK+lerFHXLX97RvDWOQRH2uzEzIlpuLGlhBlfWDpOKdwWXx4tDyC2s
	 TNh7jAm+ktnOjWH9rFuOOEYiIsQnyYP92LqEPqZqg7B0OFDOX9rvVgPGWIUs5lcXhf05G
	 o1vZbiJ8mAVptVx/1RXI+dYy2yAfqhm7byueJIoEoQcLncBm9PnRHaSzhT4uA89h4TRUQ
	 6mjZYz4XyHN+qzLhDQWGNeUc+8vfHqjE1fIh0nYy07iASMjx5+Ynj9s8dYJaotIMRP2zL
	 VdHAmnwbxUz5OXHv+WY63O5Imp32UjjFOWr4qH65ZcteB745K2ZtsZ+RfDTNq/Wf8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410873;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:X-Original-From:Cc:
	 From:In-Reply-To:To:Mime-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:Message-Id:References:Subject:Date;
	bh=rnI8M/ykkn2YD5oD0fGjS1dM8GWYFgJwNaXtUH0tFRs=;
	b=sHdQGdTY7tENGH4rUkrUgpfigTbb7Bpmz+v0HgSCTGg/hzIY6VPnBBy9oRLFOeu9qQsg
	 Xk5EgwJ6oF/L99W1vo4TruzZyduRzIuBGREr8ZrzX2+xvirfV36a4cqGCAS65HXGWBKA0
	 XzkuzvDU7fcdIQwhEtv+UzyRnTmZdUBs42Lznn52y5J1b+vE0gZ7AkQsgiJ4KuwbC8Sd/
	 PHpuIWuKFGb7026OqFswnbgE6BITkc9ez4Yn3y6zhYQpVj10Jcm2+VOiGQ6Y1/gWopLFJ
	 9te7+sRnEqz3vGNsa+6YYydA9soh5GxOm4x5LFzzx4xq2BHAD1PDWWtuNEAVCl7f1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=O+S6u2Dx;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEB5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EEB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=O+S6u2Dx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797410867; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=rnI8M/ykkn2YD5oD0fGjS1dM8GWYFgJwNaXtUH0tFRs=;
 b=O+S6u2DxYKy8yJjKZjXIQ6UJmSILsTG6xQQYk1KtK4KJ9XaROaQocExsME/RZ/l6cm/Wbx
 eTym1MAeuRsMRlofwfdz0WZ3d6IhTB+wUeAEOgVRV3LH0s2uRIL8h/VqfGvnw/4NJ1+TcK
 W/STXBo+TKpfy+9bkURByQJEcxa+EEDMVxUz/8VBJ9RgX5yCiohCYiLqNuIaqgpq4ynY7q
 Nk9kYYE1GRG1wAqMOTusgU1EXo3UAU3tQSUUZNuj8D8vdyOozqySUJlH6SZ9HjBzm0Gnho
 zfD+12+e2JNrTApnouHnbUjlh8uGsssz90ek2pcqcPnIr7XhPgGEJkyAjgJJmw==
X-Lms-Return-Path: <lba+26b225030+be2810+vger.kernel.org+liuxiang.277@bytedance.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Cc: "Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Qi Zheng" <qi.zheng@linux.dev>, 
	"Shakeel Butt" <shakeel.butt@linux.dev>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>, 
	"Sashiko" <sashiko-bot@kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Mailer: git-send-email 2.20.1
Content-Transfer-Encoding: 7bit
Message-Id: <20261216084713.3037720-2-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
Subject: [PATCH v3 1/2] mm/mglru: skip lru_gen_age_node() during boosted reclaim
Date: Wed, 16 Dec 2026 16:47:12 +0800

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
get_swappiness() returns 0 and all anonymous folios are ignored.  As
also described in the Sashiko bug report:

  "Furthermore, during watermark-boosted reclaim (nr_boost_reclaim > 0)
  on an already-balanced node, balance_pgdat() clears sc.may_writepage
  and sc.may_swap.  Unlike lru_gen_shrink_node(), which skips reclaim
  when !sc->may_writepage || !sc->may_unmap, lru_gen_age_node() still
  runs with sc->may_swap == 0 (forcing swappiness to 0 and ignoring
  anonymous pages) and sc->priority == DEF_PRIORITY."

When min_ttl_ms is enabled on an anon-heavy workload with very few
evictable file folios, kswapd can trigger a false OOM even though the
node is already above WMARK_HIGH, swap space is available, and no
shrinking will take place.  Note that capping priority at
DEF_PRIORITY / 2 (64 pages per memcg) alone does not prevent this when
evictable file folios are below 64 pages.

In a 512 MiB QEMU VM with 512 MiB swap, ~270 MiB of expired anon pages,
< 64 file pages, ~172 MiB free (well above the ~10 MiB high watermark),
and a ~6 MiB watermark boost, kswapd invoked the OOM killer during
boosted reclaim even with patch 2 applied.  With this patch, 11 boosted
rounds returned early without walking memcgs or invoking OOM.

Mirror lru_gen_shrink_node() by returning early from lru_gen_age_node()
when !sc->may_writepage || !sc->may_unmap.  This prevents the false OOM
and avoids a wasted cgroup traversal.  Skipping
mem_cgroup_calculate_protection() here is safe because
lru_gen_age_node() is kswapd-only, lru_gen_shrink_node() will not call
shrink_one() under these flags, and non-kswapd reclaimers calculate
protection themselves in shrink_one().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-bb7f3c07-5870-4b5b-b75a-4316b8d441a0
Cc: <stable@vger.kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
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
