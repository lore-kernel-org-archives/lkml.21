Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340620;
	b=iaFuCW4d9BQnbV4gfG1808Y9wJKzIqWHWm3gMzdqeXdvESvSEscxbIXewJ+Sg8+Hw0yX
	 FpM3YjBFMiCgbhBk3P73pgDboFGeE9H2fnAAY6OnaRQXw2sIuunyC1lzkSR6epgGdmqlE
	 j4qU7cS0uSwQ1M5Yxt5mOoZZZmBs0Uq5ON/AQrlLik5DGTF4dLtTWsq1Q93UdEJ4aY8NJ
	 Kz0elpotXcqczEGyCvs4tAglAXOovX6h75TF0NgGKxUWOlwAmI9EY1bZuc5jR/pcBBLWV
	 U0eQsTbNmFptPwiNF7DEjkOPuReMOeTLP0lEYVZAfTwR60G0SV0v4kOz5SNimXJBZ8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340620;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Message-Id:Mime-Version:
	 X-Original-From:Content-Type:X-Lms-Return-Path:References:In-Reply-To:
	 From:Subject:Date:Content-Transfer-Encoding:X-Mailer;
	bh=/4yow9koYCKK14UB2iqBURzpYXcbON8vNW9Eey2xj28=;
	b=AKCGPWs99CjymBAjMUCA+0PwG+G+XBXaC3Af0rF1iXxemmH5kf6z2PUW1MwW0IHkcxCn
	 z6yVK+Af0tU85snmeM4CczjlFEktysnfCTGhgzsOAbVsLHlhODVdR3eMKc4l74xe8Yxoj
	 QpgzUoFnF108Z9X8+WjPSMFzY/v6EyNQOxtjlKGClKSVO084+LBa3aprp3n9/vmgnwg7L
	 YKeg72CqMtUTE1tPX/6JUWS6vZTd3777+H6DMYBhe+t9n3O8gFARWvLdvt7nasafU0URW
	 MDk3I+9nSojhiUtd+R+W4b9QOFDCCOK2L2Cku0grWCkksSutDPJT079bjecTlfLAt/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="g/ciwUPa";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BDD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=g/ciwUPa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340607; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/4yow9koYCKK14UB2iqBURzpYXcbON8vNW9Eey2xj28=;
 b=g/ciwUPabf9+oF0a3IQmHfzJg09nR7I4kBMguVT+pyH6ui5MSGLLiPAGhY5kJa6amyuebi
 7HcgascX+b9v1/s7TebZpydEnA8g0NrRh+692kD/nGQO4rvVm3SUcwkEqxa92rPNd6TRk3
 7AVDYg2Kul2F3+8SBeykYn1kI4qgHujjvi1dKUp9LVV+W+M9/onQkc7BAgyrWURBljZMCs
 x8atzOZpT0BshuIdxiAMaAbyqjyHS8as7dLEKmT5ZsvtuSesFGnIo6kRbSnnSyFeZLbC2Y
 XmgOuFlUANHjgZKnx507HNGx2fQwQbiB9YQx4yLVvFcU6k0wJ87G5B+7ngjZKA==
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
	"Yu Zhao" <yuzhao@google.com>, "wang lian" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Message-Id: <20261215131554.799168-3-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b213dbd+8870a7+vger.kernel.org+liuxiang.277@bytedance.com>
References: <20261215131554.799168-1-liuxiang.277@bytedance.com>
In-Reply-To: <20261215131554.799168-1-liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 2/3] mm/mglru: drop set_initial_priority() from lru_gen_age_node()
Date: Tue, 15 Dec 2026 21:15:53 +0800
Content-Transfer-Encoding: 7bit
X-Mailer: git-send-email 2.20.1

Commit 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
added set_initial_priority(pgdat, sc) to lru_gen_age_node() to lower
sc->priority on the first pass and avoid premature OOM when min_ttl_ms
is enabled.

However, balance_pgdat() calls kswapd_age_node() before
kswapd_shrink_node(), which is the only place that initializes
sc->nr_to_reclaim.  On the first pass, sc->nr_to_reclaim is still 0
(< MIN_LRU_BATCH), so set_initial_priority() in lru_gen_age_node()
always returns early as a no-op.  On subsequent passes,
lru_gen_shrink_node() already calls set_initial_priority() before
shrinking.

Furthermore, the next patch caps the priority used by
lruvec_is_reclaimable() at DEF_PRIORITY / 2, which is also the lower
bound of set_initial_priority()'s [DEF_PRIORITY / 2, DEF_PRIORITY]
clamping range, making set_initial_priority() in lru_gen_age_node()
completely redundant.

Remove the ineffective set_initial_priority() call from
lru_gen_age_node().

Fixes: 30d77b7eef01 ("mm/mglru: fix ineffective protection calculation")
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index fc8153cadeec..79cd1f5ab723 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -4564,8 +4564,6 @@ static void lru_gen_age_node(struct pglist_data *pgdat, struct scan_control *sc)
 	if (!sc->may_writepage || !sc->may_unmap)
 		return;
 
-	set_initial_priority(pgdat, sc);
-
 	memcg = mem_cgroup_iter(NULL, NULL, NULL);
 	do {
 		struct lruvec *lruvec = mem_cgroup_lruvec(memcg, pgdat);
-- 
2.20.1
