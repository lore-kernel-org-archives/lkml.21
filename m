Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826880;
	b=2yjSdgrWIcM6h461Pkav/ZGyYV12bFjj8tDfHUkCQjxYaZOpiKpFQG7V1TqSEy4I2Wdd
	 svpObQzy1p9cFO+N+1hqje4x3cgfCEjAmH/oGYOL8VBCPcRNzxY09y+BsMrU4YpJsjIcu
	 ObOpbAY7BP/MtfszeMVGJuCQ6jWcmi9N9NSBW8rjkVnVIwYKkHKvsWKmnvX8kFmc9V0CD
	 yxu2uBKEPacjz4rVU4vut9MgtRb3BJ0Ktlg5tyvJqgeASpALLK4Z9aIS49HXbJr63Rukk
	 x1MSnsH+2CigEzuY2Dws63H5/OifPn5WP9zeb87jCFOKEeH3eBBx4i/4e9BjF+p9lMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826880;
	h=DMARC-Filter:DKIM-Signature:From:References:X-Original-From:
	 Content-Type:Message-Id:Date:Content-Transfer-Encoding:
	 X-Lms-Return-Path:X-Mailer:To:Cc:Subject:Mime-Version:In-Reply-To;
	bh=nls59bcTUOl6VjdXvqQ9wUdBdUPNeqcWN3IZiu5tIjs=;
	b=cfAUsHs7+1J6CvD8RxaODOfydwPt8H84po6qg5EL191s+2ql7i1Tv2XVbmePSG35CLI+
	 HVpxEF4Gfg0RClsvcmTKQNbozkH3H2imkXEedOHrSjmttp30kNlK8CpI8I+o+MgRbpWMy
	 Jcow9d9LmbsPEhy/YkUzSMfikxPB0jwql9QJZBBJ4I54gtQ7QKE2AWLVODKirJ8uj2eKZ
	 0BgCbes86Jl3fWEcejN0WUQ+1xqzpai9l5aXu+Mx0Si4VPnm/dUXIIVDx3tv+I0QTc7PH
	 fXHKIO37fOf49qlVzVyxBWZH9FbCYwBlXyUd91r6BEGYeId/GItRc6sTAnZiLLtrZzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwhf1jTr;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30241606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30241606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=fwhf1jTr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796826874; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=nls59bcTUOl6VjdXvqQ9wUdBdUPNeqcWN3IZiu5tIjs=;
 b=fwhf1jTruEDfSEoVS7HID9G8x3RUkcK2Y+xCnLxhBX7p0wBwaUkk+ch1s4ZJuW4nurZlVq
 KmECDsmGdHmO/qFqrIo4d2jO76KIyKdnV83sYWda57zZE8fiQWvJG2DjOcXZzmHS8qimhO
 9P0AUm2YH4jt++U6SrTalvD/WMVAQJfGpaWMtMwOYh0gJp+5gOXfyRzfofvkN6KHONIfpv
 4FKMq+WbMIfPvXqvKe7/7FWF1FQTSYIaxu0okRuOFzP9TxPUgyYgvqnTPcnrYNSRFuS5z5
 nb8Mg/bU/725lBXXn7CVcxqpQOrLl9I6wo84MVM81HiBO8+diprVwIAyeTQPRg==
From: "Xiang Liu" <liuxiang.277@bytedance.com>
References: <20261209143133.4163015-1-liuxiang.277@bytedance.com>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261209143356.4174114-1-liuxiang.277@bytedance.com>
Date: Wed,  9 Dec 2026 22:33:56 +0800
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b1966f8+9d59ed+vger.kernel.org+liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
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
Subject: [PATCH 3/3] mm/mglru: clean up redundant set_initial_priority() and max_zone
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261209143133.4163015-1-liuxiang.277@bytedance.com>

Now that lru_gen_age_node() checks the summed expired evictable size
against the priority-independent MIN_LRU_BATCH threshold instead of
calling lruvec_is_sizable(), two pieces of code are no longer needed:

1. set_initial_priority(pgdat, sc) in lru_gen_age_node(): commit
   30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
   added this call so that lruvec_is_sizable() would see an adjusted
   sc->priority on the first pass.  In practice it was already a no-op
   on the first pass because balance_pgdat() calls kswapd_age_node()
   before kswapd_shrink_node() initializes sc->nr_to_reclaim (leaving
   sc->nr_to_reclaim < MIN_LRU_BATCH).  With lru_gen_age_node() no
   longer reading sc->priority, drop the redundant call;
   lru_gen_shrink_node() still calls set_initial_priority() before
   shrinking.

2. The max_zone parameter of lruvec_is_sizable(): shrink_one() is now
   its sole caller and always passes sc->reclaim_idx + 1.  Drop the
   parameter and pass sc->reclaim_idx + 1 directly inside
   lruvec_is_sizable().

No functional change intended.

Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 35fc2d5e0593..c4c7c55aba61 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4511,13 +4511,12 @@ static void lruvec_evictable_size(struct lruvec *lruvec, struct scan_control *sc
 	}
 }
 
-static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc,
-		int max_zone)
+static bool lruvec_is_sizable(struct lruvec *lruvec, struct scan_control *sc)
 {
 	unsigned long total, sizes[ANON_AND_FILE];
 	int swappiness = get_swappiness(lruvec, sc);
 
-	lruvec_evictable_size(lruvec, sc, swappiness, sizes, max_zone);
+	lruvec_evictable_size(lruvec, sc, swappiness, sizes, sc->reclaim_idx + 1);
 	total = sizes[LRU_GEN_ANON] + sizes[LRU_GEN_FILE];
 
 	/* whether the size is big enough to be helpful */
@@ -4566,8 +4565,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
@@ -5678,7 +5675,7 @@ static int shrink_one(struct lruvec *lruvec, struct scan_control *sc)
 	if (need_rotate)
 		return MEMCG_LRU_YOUNG;
 
-	if (lruvec_is_sizable(lruvec, sc, sc->reclaim_idx + 1))
+	if (lruvec_is_sizable(lruvec, sc))
 		return 0;
 
 	/* one retry if too small */
-- 
2.20.1
