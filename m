Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633678;
	b=Ao00IcUVAUpYHvVmiHl6hggsDStTPx66ibk5VWoFtDO0xT4PlkR5B+m3ScEPihdV81BP
	 NYu3jol0NKsaxlmmI0AZ6aGBwpJndyHW4D465N+GEJCbNLVXxsh+nm6Oy4EmCV21xYfmu
	 SPSVPFYUZvmSywiSo2iS1WSwY5yjPYsyYEZWZa1XdZU5eJ+Jlb9wmFMh3jkq8bw0uiOg5
	 FalXHrZTvt7FnLy/fXEh3RMU1CSyBmmCeqvho2x6bfg53efErMQGZ9+a3BUSFw5HQguEB
	 S/trW94BCnM8pQBwRqKdQWnqPTBIzJd7Pv30SIdLryPTyCwvVjA01IH/h1YiMw76GCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
	b=z36elBg+n96+iXeU98WgEkwjO6iI7uW+pbMXz354BZPYX0VXrBCkhJumrNcetIRc54hU
	 3d518Vx7sTn6BJbPftDFkNP/zCDkFayzsJaEg0VO7vCfPP+crgN6kfRE3Ib2Q9Gyn65t1
	 3+rXaXw8Ludc5Nzzd9cHGMb6oIP0IwVzCUD4k/6275D2epJwzsMUM5tAiGxbtSE0Jvuj6
	 UEZ7H1b+yXt8sVgP7Nbhp63+hJCHdUEvbGbNqCXHpgdcoNyUPReglejYdjTZuorva9U4U
	 finBFl/k5qkfOpJDCFpe1X7XxYZtyMASYt/O2iXGtdl24AbvKcl54h+Hs1Q7cDmdxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh6NIXhf;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF37606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF37606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hh6NIXhf
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4a76f63b243so3393394fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633677; x=1797238477; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
        b=hh6NIXhf2HlQ+XajmEhvVFJ99WTm/tolBUDiCIr94osOyp0O7Yu+0hlLGJtPMsITjN
         rCBW6JVVJwD9uSO5vCmJUTfByA5CragH8I8usr3iiFcjZ4zVAmo2ORndVTY24DI9LzxB
         TjpDey84un9lakIoxVttU1mVm0PHgFoevfPuRMhQOsA93CI2wmciBK6EEJ4Urg+I8Z3q
         jspZocMgdw/z2CjfXtRnTdpuGiehcL+a6quNIFpL808dmACmlHovVtScQiX0wydFA2H1
         gxR/nsWwzZhCX92AYaCKzjOtJQotdcf66vt191PUuDSxEECB7KvzV1QKw6pVn5lUqw+u
         yMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633677; x=1797238477;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GATTp5DoO9pFbQ0zq0+I64oQtfJcwJ+WDtkaefC1SVw=;
        b=bVBgBg25Tad8N1rYU63nW5VctTsk1NxNMdXxHcxVp5Lh22K5vo1aYs9KOevDw4UaFY
         +TnVdyY7SCVElhg5fHsqwiWOogRVw6YJTyjWiAuuc2OUbwcy/NriLzenOCm9tg0ZN5RO
         1zJmITGq5AjDSUfxNCjzXb7OmlIEr128XUl907+dqMxkv0X6FPg4MHjbvYaf050GAtHu
         GtxykLD8ddM8trUL+9d0uoCZXfbxrH8EIuOMpzy1dyh4c8fBgmy20fSd01IejADgIL8d
         aml6JygYfUnPu8oSzIyf0kQD0lj2sGVHsWEyQ421aTiHYexNpzzVbb0+am7i/P3jMlmz
         iJfw==
X-Forwarded-Encrypted: i=1; AL+hErFB78N0tyB3ekeruMZ65eyU1XBj2aopJjMpWBJetAAcHw5UFHnKhQW3tTIU0pDWxjkFG6PjDv8wbTpdk0I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8e7mJZYtTNDBDfsjOv3oMmaPwFEbjl0gzmNMPyq984FRpKHqxC
	ZWBKfvmYHFji8f3lKdRWUlWrwYKDdMlVd6BitMkOhmDbcozhx5dIiKsW
X-Gm-Gg: AZFdTZftcwTPnxQOZpJ+ReDle9IeW3L/mHW0f30MskcKEmk3PWFnWXVWVrsiTSVUTV3
	EgaYlJmlmvYeVUXev1qziVjdhJ7J8yMZaoHaQQNJWmIbWmQ3KWdEK1gbp227h+AQG51zQ/3WEQS
	+XaaKRQ0Vcx9UmWrHikY01uVc5Oy9X8/or6siGesCzpcMFrQHm1m0lCHKKuVZSdN9fOx5HqlaJ4
	hvMAQfc8oR2xTLu/XXKgVi2KlukxBEZVP5Ve1YVnlX0hI/dNaS+Mi8mq7vEckyHLFy1zcb+tTOH
	3QBU5lVa4NRmFJi2C3C5WeACBV20/mOyF4ITzDChs3XWeC000eihY5GkZOQiO2/BW4Onhvk98Rh
	ECy0IjD/hxRfpWhYSwuDud6Tw6RMF+oUtTKX58bYDElomULVn2DNyHHlW0iLFItZE73mdM4oS4s
	uN8DlmFCQN05KVb0itsd4uex25dr508ftX2WrpSQ98lRee4wDWxd1J97CxQXw5RFy/jTzi8gesd
	UL9/bRYexzIcWB8EQqc+uFTd8YvQbrFFBuyZxLbjN5aI2VVyldRdYEnA7dwJ8ct6CwWytLn70Vr
	3w7Kjw7lSeTAIyhGFFHo+rwcr7J2n6nGB4aiHBZNXnqIyzQj0t/4yYWbdcEY
X-Received: by 2002:a05:6808:6789:b0:57e:812d:612e with SMTP id 5614622812f47-57f07b7b346mr8875823b6e.10.1796633676669;
        Mon, 07 Dec 2026 00:54:36 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4336a5sm6697092b6e.1.2026.12.07.00.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:54:36 -0800 (PST)
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Ying Huang <ying.huang@linux.alibaba.com>
Cc: Dave Hansen <dave.hansen@linux.intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Gregory Price <gourry@gourry.net>,
	Zi Yan <ziy@nvidia.com>,
	Rakie Kim <rakie.kim@sk.com>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2] mm/vmscan: don't demote in memcg limit reclaim while the node has room
Date: Mon,  7 Dec 2026 00:54:32 -0800
Message-ID: <20261207085435.4189472-1-joshua.hahnjy@gmail.com>
X-Mailer: git-send-email 2.53.1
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

v2 --> v1:
==========
- Use a new iterator to check the limit against WMARK_PROMO + step,
  rather than using pgdat_free_space_enough directly. Thank you 
  Ying for the suggestion!
- Factored out the check into "prefer_swap_to_demotion()" to make it
  easier to read.

When a memcg hits a memory limit, reclaim demotes folios from toptier
nodes and only swaps out the ones it fails to demote. This is so that
limit reclaim participates in the cross-node LRU aging process.

But demoted folios still stay charged, so it does not bring the memcg
closer to the limit. It still counts towards reclaim progress though:
- try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
  the pages are not swapped out.
- try_charge_memcg(): Demoted pages count towards progress, so retries
  are not used up.

When toptier nodes have room, this is the undercommit case that commit
3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
describes at the end. A memcg at its limit keeps demoting its own memory
to the lower tier with no bound, as long as demotion target nodes have
capacity to take the demotions. This leads to memcg-limit bound
workloads on otherwise empty machines to run mostly out of the lower
tier. If NUMA balancing tiering mode is on, the demotions constantly
churn against promotion that then brings those pages back to DRAM.

This has been observed in Meta production workloads, where we see
pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
continuously being hammered while DRAM still has 60% of its memory free.

In can_demote(), for non-proactive cgroup reclaim, don't demote from a
node whose free pages are above WMARK_PROMO plus a watermark step, as
long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
tiering mode. The extra step keeps a node that kswapd has just balanced
from immediately counting as having room.

This still leaves 3 participants in the cross-node aging process:
proactive reclaim, kswapd / global direct reclaim, and memcgs that
cannot swap out.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
 mm/vmscan.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b8628..9644f89d6ea44 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -235,6 +235,35 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
+/*
+ * Demoted folios stay charged, so demotion for a memcg at its memory limit does
+ * not reduce the memcg's usage. Prefer swap over demotions when the node has
+ * more free pages than the promotion watermark, plus one extra step. The extra
+ * extra step keeps a node that kswapd just balanced from counting as having
+ * room. Proactive reclaim and memcgs that cannot swap still demote.
+ */
+static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
+				    struct mem_cgroup *memcg)
+{
+	struct zone *zone;
+	int z;
+
+	if (!sc || !cgroup_reclaim(sc) || sc->proactive || !memcg)
+		return false;
+	if (mem_cgroup_get_nr_swap_pages(memcg) <= 0)
+		return false;
+
+	for_each_managed_zone_pgdat(zone, pgdat, z, ZONE_MOVABLE) {
+		unsigned long promo = promo_wmark_pages(zone);
+		unsigned long mark = promo + (promo - high_wmark_pages(zone));
+
+		if (zone_watermark_ok(zone, 0, mark, ZONE_MOVABLE, 0))
+			return true;
+	}
+
+	return false;
+}
+
 static bool can_demote(int nid, struct scan_control *sc,
 		       struct mem_cgroup *memcg)
 {
@@ -250,6 +279,9 @@ static bool can_demote(int nid, struct scan_control *sc,
 	if (nodes_empty(allowed_mask))
 		return false;
 
+	if (prefer_swap_to_demotion(pgdat, sc, memcg))
+		return false;
+
 	/* Filter out nodes that are not in cgroup's mems_allowed. */
 	mem_cgroup_node_filter_allowed(memcg, &allowed_mask);
 	return !nodes_empty(allowed_mask);
-- 
2.53.1-Meta

