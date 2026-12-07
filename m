Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667898;
	b=XbEA457V4u7vWlUEaJmqVbaDdePBEUW1QtQxsIiqDmzzOydE+XMcKxem5/ksmuk6TWIt
	 00qPSPaZ2m1tQPJp1nOzkt795vdmhUaent2Nd56ECmYIVH05NiRfgirHK0abHuipZgIZ2
	 u9dM6T/5j9uhmo1O8GKLGPP/oFxSbMfIwYVUQAHQapbAeHgS99w/0ZNpJiWToyDLw1Oz4
	 kj7dYpxoV7Jp39XeO85j7FIs+9iqx6r1siSIp3WIXXuEr2qX8QKyuWH3WPaN0MLSQu7Il
	 R6FlOz/5+NuHOLRCh2qYCTkuRiSAId3Xda3hRENJXUpRkRF5e+iTkNdG8KWqdNcV2Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667898;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WaL7LYv9srak05Jhk/UOeqqySj8AzdVgpUYhtZ+UCOs=;
	b=k3F9MQvxpmhiedWuB8pOJOcfv6jG7BH8O/LbUbgjQtv0NmW/aDobw8plaWuoiijoaQRB
	 QRT74EYfJm1kXlmAgBc1FvF2hx3qWfzgh3LbGgOrfRe2QeGk0foXLC4Lh/CqBT1S7u9Ek
	 5OL1PvZkx5WdFd1FY6v5JIbQ9KJQL5gBI8BzOV4TGvHlxPTX8HgBBnx16gZRnHPhFe8R9
	 Opbly2L5B+zDXh//Z740H3/SWtn18x9tpPouzzmtNuW8G3WHCRXUnZ1P7aF4QN0OXk90P
	 n4T1Aianc2pjaUhl8OgHwva8a9E+3iDu562MuGW/eRLAGQ290Z/oJfpr3m1ogbukktw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUd3ZGZp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C285D606A689
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUd3ZGZp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9741C1F00936;
	Mon,  7 Dec 2026 18:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796667898;
	bh=WaL7LYv9srak05Jhk/UOeqqySj8AzdVgpUYhtZ+UCOs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fUd3ZGZpA16k4ViVkaT9FLnbr/EaJAL8ZLTcv8lHc+aULWZ+lXQPI5mPaRn0Wqml2
	 C9ujd4td+ho5vZMatfUn5gtVkG8fwKHLgmeVt7rv7GkFDn1h9Ilwe2fQEmGh8xZEwZ
	 UUasrQWX6XN0wkDb77LJMwkOQFICcnu1y6V/AJcMgOSq0G0cq2qj86gGTaJX8n1hQQ
	 vxVPd2FgD1HknYZOGd3EsPVFw8m4pqqzGJA0L/2vJkJK9Dy5v3bq9kKkDrJ8WPttHC
	 h2GWCzkX71q/TSmhKmbN95nMDY4bGDBnObE+L/26+rLOKi5qosVG0PSuHX/5fLtWTc
	 gtKEt2I1w9nUw==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id 933D7198004A;
	Mon,  7 Dec 2026 13:24:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:24:55 -0500
X-ME-Sender: <xms:9fkWa2Xbefkwk1FZlGOUBRKUdtfn4aINoixqTpSjyFgynqUimnIX5A>
    <xme:9fkWax1g0a9Tb1Rv1s_BL33BcGlQN0yaIKiziYzDPJUoDtlrV9sBT1t0Yjlmvksu5
    CV7WfW6msCkReGRtTgU6D_DH2HnfE6_LY7FGlM2ddkfbXR_TlbLRhHw>
X-ME-Received: <xmr:9fkWa9PumtN77aFD0T6Vkr067mDv6wa6RPUV2iOl-YhvSWQiQQchotc5-Ac>
X-ME-Proxy-Cause: dmFkZTE2QLxZ/PufktRNZNWZD78ifO/yCn+N4nTiY3QkGp6NrSl/gu+7Djg26GF5dn/6XB
    szOVD+vRKodxOL7hfNv/S9/rLJv/kBNIiNpfilAWoSv0U3lFIdLjFafZgl+S+U8JAKusHE
    GP4CuIg2o85KFVIzyW8c5nQRfe754Npvb4ISIQLbApPvhW4xnqBCy+H7EBG+vhvepzNKLu
    Iw7eml6YgngdK6qenxKV0fSd/iARrEfkkcbpnxws93pJWOhdB03+9DBV+As+PWqSEkTsa1
    y0HdHHKdAT4GiJbNkxC3dZgMDAPpGkoMZypjObpO1Vk/zMBdl1SaxOz4bSTnOchZjEkOTt
    hpxsYwnSN61cNwEJ9T4wKPx0AkTPK0Fm5BejVwVhEjtqQCgFSDsELB1WfU76rU1b2O+S6n
    ZRJR8oRaDChWjUVJYs9+05CBqMrB2DjMM8kDj51TbnNcuhXwrkfGV71KpnbEnR+1lKmk/o
    6XCV2TsQAJpjlBq4QEHfZPKPxeBuc3tFHnJQ3kmcnVf/WvgZaAC/NJuJdHETxhGx4J3gUK
    dbLmoE22uHeDW3UuaxqElUzXD/1/BxU/AgGK1SfkJNkH9f2Jy7e03FkgfkVG327u8j4o+B
    RPkQhPW4RpCMvwmgNs5zC1J/kkZSIjs/ALKZdYuPo1PDe3X6kyMTpGkXQhPg
X-ME-Proxy: <xmx:9fkWa00Z3-wfYZ8U_Etru2O2v4dX2XSJz5zgCPMCR86gbH7FYbhYHA>
    <xmx:9fkWa008AZgdJPjXhc1BichICBXq5uxowhVYGA5p_Wz_SAwbpDie-A>
    <xmx:9fkWa68psw2zF-uy-f223YdyJiVYypNdEp-CasmFFpik6Nk95iBgEA>
    <xmx:9fkWa4bgIwVNBlUFHQre3Bg3V_uVOc2n6f7Da45hgDI0VGI798VToA>
    <xmx:9fkWaxzn-e5V9ALB4VW7VMPJCvn1axD8p_X2TAiFENKH3FpOdYvCPEkF>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:24:52 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	Dev Jain <dev.jain@arm.com>,
	Rik van Riel <riel@surriel.com>,
	Qi Wu <shijing.wuqi@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Mel Gorman <mgorman@techsingularity.net>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 2/4] mm: page_alloc: make compaction_capture() honour ALLOC_NOFRAGMENT
Date: Mon,  7 Dec 2026 10:24:37 -0800
Message-ID: <20261207182441.2810512-3-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207182441.2810512-1-kas@kernel.org>
References: <20261207182441.2810512-1-kas@kernel.org>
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

With defrag_mode, slowpath allocations carry ALLOC_NOFRAGMENT until
reclaim and compaction have failed.  A request below pageblock_order may
take a page of its own migratetype or claim a whole free block, but not
steal from another migratetype's block.

compaction_capture() ignores the flag.  Below pageblock_order it refuses
only movable blocks to non-movable requests, so an unmovable request can
capture a page from a reclaimable block and the other way around.

Under defrag_mode, order-0 unmovable and reclaimable requests compact at
pageblock_order but capture at order 0.  They take the first page of the
other type that compaction frees, mostly pages it flushes from the
per-cpu lists.

This is the mixing defrag_mode is meant to prevent.  An unmovable page
in a reclaimable block keeps the block from ever being freed whole.
With slab churn on a full 16G VM, 9 to 58 pages a minute are captured
from a block of the other non-movable type.

Pass alloc_flags in capture_control and apply the rule of the freelists:
under ALLOC_NOFRAGMENT, refuse a page below pageblock_order from a block
of another migratetype.  A whole block is still captured, since the
freelists would claim it too.

With the check, no such page is captured in the same test.
compact_stall, compaction failures and throughput stay within run-to-run
noise.

Fixes: e3aa7df331bc ("mm: page_alloc: defrag_mode")
Reported-by: Dev Jain <dev.jain@arm.com>
Closes: https://lore.kernel.org/all/2ec15e68-5993-4186-bf0a-198a5630cfe9@arm.com/
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 mm/internal.h   |  1 +
 mm/page_alloc.c | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/mm/internal.h b/mm/internal.h
index 887412565150..b8b16ec8fa0a 100644
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -903,6 +903,7 @@ struct capture_control {
 	 * original allocation order so prep_new_page() is consistent.
 	 */
 	int order;
+	unsigned int alloc_flags;
 	struct page *page;
 };
 
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 0d637b993df0..0bc2c81fe8f8 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -739,6 +739,15 @@ compaction_capture(struct capture_control *capc, struct page *page,
 	if (migratetype == MIGRATE_HIGHATOMIC)
 		return false;
 
+	/*
+	 * Under ALLOC_NOFRAGMENT the freelists give a request below
+	 * pageblock_order only its own migratetype, or a whole block to
+	 * claim. Do not hand out what they would refuse.
+	 */
+	if ((capc->alloc_flags & ALLOC_NOFRAGMENT) &&
+	    order < pageblock_order && migratetype != capc->migratetype)
+		return false;
+
 	/*
 	 * Do not let lower order allocations pollute a movable pageblock
 	 * unless compaction is also requesting movable pages.
@@ -4224,6 +4233,7 @@ __alloc_pages_direct_compact(gfp_t gfp_mask, unsigned int order,
 		.zone = NULL,
 		.migratetype = ac->migratetype,
 		.order = order,
+		.alloc_flags = alloc_flags,
 		.page = NULL,
 	};
 	int compact_order = ac->reclaim_compact_order;
-- 
2.54.0

