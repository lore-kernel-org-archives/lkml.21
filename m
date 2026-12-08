Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732089;
	b=5n1K5aXA/+7QBuZzo+j5mmczqds3NhA2BVmJCO/WU+E4Ovu2rH5M/2d5vJOIRHMJAng8
	 p653t/oPy9DgOZlgp9V8dMiUthdodQk5oYTkXpVLVWrCXrngdtuZMsuKy+T3m/zrrowwC
	 i1o3vjqCA1GBOEk49ohpZdTCiQT6tb37sd8KGtLDOI2AF9io/Z3KrD8riMMAsHD/R54cL
	 xX3vDpBxEC3A8nFtCAxg0iE1/MARmWbFHdmzZmH4WfBRX/4P3uOmjafLtLVIjfZNwRVqq
	 UseFtAWecTAkK0y4x7jH8wgEl8XNDcuQ+u21GC6OnTSKJZv/QLl8Sa/j5l15XnLnI6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
	b=yLGrAQmrzjha9Mdd202wtbDkUiuEkyrrIeZnZtRBL8k2gXDqpeQhfpebWtleQHskqAj2
	 dkJL/Nn9WTj53vY/3wvKcEc2aI6/032gepMwe4WPGLVfIYfxgbddBrWaWa3d5awqznLye
	 z5PLXZsIC4IKa/rck8uiYUC8y36C8x5XrM7ixNY34+3Bwnp+fqj/XASrwggfeBe3N4rdK
	 Zby96FVkInLyOBIryeFgB+KGStzGKaJJE6FMAtK/cjxu+N7gMVET0vXUlTY5+EfBxKzOX
	 MIUNpVkX5uY59Z1G3tm4eF6czkiFQq7yQ8YtDwJ5GECZhl2vJKSLOAc7GHIPW7/zREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGQDrm4F;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8B63606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:14:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8B63606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGQDrm4F
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-71ad1db7e31so562332eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 04:14:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796732087; x=1797336887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
        b=IGQDrm4FldqxNAtG+fvwVfm4XmQeqcagDyffDP6IYUTI0UY+9rqj5IvbLpD8aumvab
         JfvgjzneFRQnFB5QmHty/o2mnoJMWiQqGYhBfavffueSGXSv1LUHXB5OLFwW98RZrTTB
         2OCQuWaT1Ez1vU1n30iRpWoaGHrqLkDzc7q+2inU+g+cXSLg1J+eZLpTvMRy5zRVJZWc
         P6qfDDZpiP80Mh3QuL7kHXk68Z+3FArtVQedXSZRTgs+nyUULh1NVRdq7E/GaJjcXCPb
         U1TPAsHcIfWVXuedGwyOXKP9qNze8abhN+84AdSjXpDM+H1ZyCUYJRTMgc2+sxf7ufso
         gMrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796732087; x=1797336887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YRXerg3g5O6qIDKV+/tfFFtJyAgeHG8WZDOpRn4Nvd0=;
        b=RWQBK2Ia96G2J5APiwIEGEFmh0IcN3FhE8MWmUQ6c1Cd1+L3Xd/u9wbMi+owF2P+k5
         R+2jQ4+2FHY6mztMYIfnJU9lo7symepsMBho+5XCUqrIuNLhOGWbawZr3CCF9OsaDFja
         Hxp9GLHRtOyEuwiKAayWD2zUW0shwIl9vslgH0mayOXAfgBzB3H8SG3cURIDi+WlYFtW
         l+OVuAkuWs2O0VO1QTznXQx59HwvaoFrF7vIsaDCKNx42RfYUsR58sVoSMTHSHfuFic8
         AuWX7OqP0dXdBqAiSFlM+1zt7Lu2rSGAQ/G58kGlNhDM5sSCNRNmQHtBDdbpICBL5k1o
         SlBA==
X-Forwarded-Encrypted: i=1; AL+hErHd2v8Q+vpd9s0buUTS+ij5zBivFY+hcAa+Yg721uwarb+naQ9CzoYGCfwnWSnD5gHGrs3XxSQt2Ksw4J4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6iwW2Rk0IxbUXZVLwd6tQK69sQu2WiZbbb5GAyvUhH4tatdaa
	KJPA+G8UGp0vQ1h2ICFpLsANu4BWiknZLC0pRQjDNn1ynVwNShiJy0ey
X-Gm-Gg: AZFdTZcLz38IoNQ1SwxQKDs4kbBWRBcwD3jW+pOWOWnSll+sL1Ctx0Ykr0iBGOwbvZ0
	H+rQukY+cqPUFRxLEDJ0AcQtxxhBoFGBZH0iszI1hzlDH1qFpI+VPvn1NGlmGGPvkvm4ovK+4g1
	QK+k07ww9ora2FmeTB2d0K9VICSmzZacs4D5XV+W6rEheKUAJhYQra4wPMSjNc/1dsuV9ivhh0X
	g+qnAjL8ws/LwioexD9VsavEWW/NJBDCmk6GE8Kl+MJaxHOKY0GOhVrgul+Ix76Bj3u/O6mpy7p
	hwVBIlPrXcqz+PqdDWCZ1C4bXpUrX54sKjKPcsbjilipF6faOSXNcTbFn0HKjQHXxRC5QxYoyWf
	/sT6ncGHutweqHhJqSXEYxk9oTkERl6h3xbX2byZN/oMwt5Dwl4EMzrjpiqZpW1X50doFJjLVWL
	wkpPXZFuALKXFIpTLktd2QxQDtdh8Z8fNWvWRtgKbakerhFZJ/k/xjXt9O0I3fHog510kqMbsAn
	hBbnGP0QRYxAxkdLZzbqfmyL9HOyf36qS3MSeLscXeCwC/qLVsHG8+JCO1S63I9lD8lvR/870Ky
	EDiEs2OeeHUf6HqW0/zwSwhPu/UPZ9LjSNX071gfiWj5Y7rI1O7UnrLkUqdk
X-Received: by 2002:a05:6820:813:b0:71b:80a3:1048 with SMTP id 006d021491bc7-71c1ae4dc34mr1818897eaf.16.1796732087515;
        Tue, 08 Dec 2026 04:14:47 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beee02c30sm12545346eaf.0.2026.12.08.04.14.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:14:46 -0800 (PST)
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
Subject: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while the node has room
Date: Tue,  8 Dec 2026 04:14:45 -0800
Message-ID: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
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

The tradeoff is that while the toptier node has room, cold pages that
the memcg already has on the lower tier (e.g. from proactive reclaim
or earlier pressure on the node) can stay resident while warmer toptier
pages get swapped out first.

This still leaves 3 participants in the cross-node aging process:
proactive reclaim, kswapd / global direct reclaim, and memcgs that
cannot swap out.

Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
---
v2 --> v3:
==========
- Made sure not to let the watermark underflow. I opted to leave a
  comment there since it wasn't really obvious to me that this could
  happen.
- Wordsmithing

 mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b8628..ddaca0d4806f0 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
 	}
 }
 
+/*
+ * Demoted folios stay charged, so demotion for a memcg at its memory limit does
+ * not reduce the memcg's usage. Prefer swap over demotions when the node has
+ * more free pages than the promotion watermark, plus one extra step. The extra
+ * step keeps a node that kswapd just balanced from counting as having room.
+ * Proactive reclaim and memcgs that cannot swap still demote.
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
+		unsigned long high = high_wmark_pages(zone);
+		/* A concurrent watermark update can leave promo < high */
+		unsigned long mark = promo + (promo > high ? promo - high : 0);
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
@@ -250,6 +281,9 @@ static bool can_demote(int nid, struct scan_control *sc,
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

