Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340597;
	b=CWo9C2NYbcrvPrkEM4b2YDlGvcCgfNj+VtJFhQweYyjRuC9mlwfCQnQI0NcT4LkKKhMa
	 ockrFopwpzLIYVT+KnF0pDnRWXl5jZNIVhyslK6fF1GW2PWvzH8PXv695V3swAeHoQEZI
	 bT/acumUJM858+A7oum3hnFKPQ20hdnuEEFT/luOXx2aSZzd8LupbPAC5TgN+2Zv/gg3o
	 zE0V5/cNgd23cU/jxZt4FMpLyiqXjxzS1sTHMFg7eV0dgl5RFx/DgJTTnTsTboG4oTqOb
	 rTn9eBD+6GtKGpDTTJEnMXkM0+rnO+vjwPxE4147sTjgXJPEA/c6WoL2X1Xzl4lHxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340597;
	h=DMARC-Filter:DKIM-Signature:Cc:Date:Content-Type:To:From:Subject:
	 X-Lms-Return-Path:References:X-Mailer:X-Original-From:Message-Id:
	 Mime-Version:Content-Transfer-Encoding:In-Reply-To;
	bh=VjSIkb4YswM3QxsXzpgSxbHXIuIOv6o2GIaqshJkncY=;
	b=Fdcs++PNBCBpcgCs0YCTAhTLatFFBEgGgKbuMW6JkoNZNMKoVPaqcImmXT0GWs5K4u2B
	 BTtTVlm2LDRb7baVky5i4amINQ4rpTu6uAjaLmfiWYM9y/PmImLhSv+7O0J0Bb/cAPP4C
	 wqsdjH4SFBLzV7OY4MnsPLJ7iFVriOlJ9c9z9OO3i/FqFGTjfelxpLPKcTdzHkTx8bCIU
	 cihmz1DBu9iU/RMo5t8NO7mtC2T+ZrJv8J7M50pRqS0iQMI6hjHoElQo+bPweVcrUuXCZ
	 W8514Djudz5QXWkDUJN81lOXEC9LF9FbFsPlcqvakzCw+ulwfwQnBQeUybMzuwJPypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mDjJTI3v;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1101606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1101606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=mDjJTI3v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340591; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=VjSIkb4YswM3QxsXzpgSxbHXIuIOv6o2GIaqshJkncY=;
 b=mDjJTI3vCO+WSq22/CjRHOk9OmlGtQAFy65daIYPFVVF3PoXwZFR19XJZFkER1oWE9y2ac
 +diS+lCp7F0QWBnfM3SblIFUVZzmdqOR34UT4hyPF03Y99gAsxxtDna9iZH7igoqI4xCzx
 wP3nMxqfDmDMmhl7I/l9wrO0HmPVbTI8ZOZpKa+Y3xC62bWbwguzyGxT6JkKzjD5a4iBfm
 TKanS7KHSA0qKA6+3F+KF4q8BcVXYCJvaZny1pN9BlNHt0aJxS62mdaKt1WxqdqcRhnk3p
 xX6KMFTehDpEUlHAIdtUIdv775HolTdhtO6oylN9uyywlqX12+tWF3vnIpluvQ==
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
Date: Tue, 15 Dec 2026 21:15:52 +0800
Content-Type: text/plain; charset=UTF-8
To: "Andrew Morton" <akpm@linux-foundation.org>, 
	"Kairui Song" <kasong@tencent.com>, "Barry Song" <baohua@kernel.org>, 
	"Bo Zhang" <zhangbo56@xiaomi.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 1/3] mm/mglru: skip lru_gen_age_node() during boosted reclaim
X-Lms-Return-Path: <lba+26b213dae+a3d0f8+vger.kernel.org+liuxiang.277@bytedance.com>
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Message-Id: <20261215131554.799168-2-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>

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
boosted reclaim even with patches 2 and 3 applied.  With this patch,
11 boosted rounds returned early without walking memcgs or invoking OOM.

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
