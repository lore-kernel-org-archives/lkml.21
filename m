Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963128;
	b=3Zf+eRd+ZvO08F9LmYNcVKPsPO0afNcKAVl1h+/7pOusHM6td1EU++wfCD/YUBtkQ/mZ
	 v/aFLG/c4CZT9/tF3L4d/Nvm4187/ItdjelluSXgPZFvMx1AiNKJfoNCDCdAxW8joTofK
	 sfNiSIGaa4kPVURwatBSe4Kn0MAKraP2NNQQtSaisZfiHZcCJu/K0d1mTUdWxeagkadDU
	 SOlRghw1Btka7lje9gvLmGcFoxj8gnPOmzfMn2oc0xMZasTBCe4DKtGuHqryN1ANZWpiZ
	 fIFdQ02sCFuSbegCy5mO0Zy/QRj04k5LZiQrLl58Droz8jJc00xpf+E3xRIQDW45aDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+Q3doZjgPwQWzRhv7Yu0nXjP4H51P5/WVdSZvCDASSA=;
	b=iGDtQUCODRJWnmWKD9kDO2olKC9cHOe0l4ZF6Pw9s5wc9t/lUCr2NHgIzJ51q8gLX7JW
	 Yb3BTEFbKG9J8CnybBqlIPliYBs/JMSkOn8RStkVnSMvUjc1wOS5h3/GBm4uZF06EQ0v6
	 cnfKwiCopieHpFLH6TKFfZSC9NN4uqg7z//ywZ0xFkq9xx/6G5fA96L02Xqk3fsTGI554
	 7MgnaTiM6/3WO4Lfa811ipO3juIpFJPYOS3vMhmTUeaccv5SIjSnZpkUdps20pTmqzLgc
	 umv7EzO1E6TNxxD6jQia+DfxihOqNXn9rSFvEe+kag6bYgUoFC8BI+6yO/YpTeAxY8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hY/MzHr8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B857F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hY/MzHr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C583E1F00898;
	Sun, 29 Nov 2026 14:38:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795963128;
	bh=+Q3doZjgPwQWzRhv7Yu0nXjP4H51P5/WVdSZvCDASSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hY/MzHr8TNh3bFdqqMrXqyvuMJ4DoG6fF74psqczg6YQoaK2Ag4K7s4dnwR8sENPD
	 mGihr5wg8Uad26RpPYEZlP6NDd8iPJMv8uhwRncIi0ox1Y3TzEenUgQTNIjh/7qxFH
	 cStXw8S3oCJTL0Lzs0aX06LOzyjuhNDs5JW7pn5bM3FvU6+3+xJRk4Q3t/jyDniT7F
	 vL3WuDXuyPFIHUmOt9WoyjcEQET9EyUyP7L6IZXCbMpW/sR6/Tta+oWa/AHx+WbTdA
	 aFO+pjSreV8GsuTwUXENIvSzdywsAB3W1OZP7AyhfL8wfsvZVLDC/FQd0G4K2pkwYn
	 Cc/5IVm1GBJhg==
From: "Barry Song (Xiaomi)" <baohua@kernel.org>
To: akpm@linux-foundation.org
Cc: hannes@cmpxchg.org,
	mhocko@kernel.org,
	qi.zheng@linux.dev,
	shakeel.butt@linux.dev,
	kasong@tencent.com,
	axelrasmussen@google.com,
	yuanchu@google.com,
	weixugc@google.com,
	baoquan.he@linux.dev,
	baolin.wang@linux.alibaba.com,
	mason@kernel.org,
	david@kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	ridong.chen@linux.dev,
	yuzhao@google.com,
	Barry Song <baohua@kernel.org>
Subject: [PATCH 3/3] mm/mglru: report root reclaim to memory.pressure_level
Date: Sun, 29 Nov 2026 22:37:59 +0800
Message-Id: <20261129143759.96221-4-baohua@kernel.org>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261129143759.96221-1-baohua@kernel.org>
References: <20261129143759.96221-1-baohua@kernel.org>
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

From: Chris Mason <mason@kernel.org>

With MGLRU enabled, memory.pressure_level listeners on the cgroup v1
root can miss global reclaim: kswapd sends them no events, and direct
reclaim only "critical" ones.

On v1 the eventfds are only fed by vmpressure() calls with tree=true.
shrink_node() makes that call after walking the memcgs, but it hands
root reclaim to lru_gen_shrink_node() and returns first. The MGLRU walk
only calls vmpressure() from shrink_one(), with tree=false, which has no
consumer on v1. That leaves vmpressure_prio() in direct reclaim.

The fix used here is to make the same subtree report at the end of the
MGLRU walk of a node.

Listeners for "medium" and "critical" can miss events they got before,
since a vmpressure_prio() report is now averaged with the pages that the
walk freed in the same window.

Fixes: e4dde56cd208 ("mm: multi-gen LRU: per-node lru_gen_folio lists")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
---
 mm/vmscan.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 5fb3055a4302..99cb209797b4 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5511,6 +5511,7 @@ static void lru_gen_shrink_lruvec(struct lruvec *lruvec, struct scan_control *sc
 static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *sc)
 {
 	struct blk_plug plug;
+	unsigned long scanned = sc->nr_scanned;
 	unsigned long reclaimed = sc->nr_reclaimed;
 
 	VM_WARN_ON_ONCE(!root_reclaim(sc));
@@ -5545,6 +5546,11 @@ static void lru_gen_shrink_node(struct pglist_data *pgdat, struct scan_control *
 	clear_mm_walk();
 
 	blk_finish_plug(&plug);
+
+	/* Record the subtree's reclaim efficiency */
+	if (!sc->proactive)
+		vmpressure(sc->gfp_mask, sc->order, sc->target_mem_cgroup, true,
+			   sc->nr_scanned - scanned, sc->nr_reclaimed - reclaimed);
 done:
 	if (sc->nr_reclaimed > reclaimed)
 		kswapd_try_clear_hopeless(pgdat, sc->order, sc->reclaim_idx);
-- 
2.39.3 (Apple Git-146)

