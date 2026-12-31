Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723107;
	b=rKB1JdiT9llEKIp69GdyML7KSJg8TLtHd+ESJcYPqkBzIOlDJgKqfRrbkaqIfP3Gp7LZ
	 m7+8Jx1RikPJPNyhvyE9/ja7vAWHo74XpoDgL7RqkEB58pWmxfELnE/B/B2rpT0ewiU1W
	 P/O3IWGJDHrE1e5HEoeuW6/EglPGhvExKqvyi1guYNVkDjhTu9ujxU4kUteEDaO6qnCP6
	 eHkwwPyVz5QCv8n1R27ZRqIZYlXuLc15WtBTHRoEfkzNEHct8jD2BlpOh33+mifOjE8eZ
	 KgA7BWxwTliuj+m9wdJQ+LKkW9LjFES++sTHS4uljfXJSwFsZKzjXVVJlpN1a5lME2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723107;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZP0sVCq+g6x4sLtxk6rAprPLjUxoW99A+G1pFdS989A=;
	b=Fp9gnkElVGSta03pMIljt1IZ/tMWObaD8zheMqV3UuUcNHfrJHELAOimUyM6zBbVFnOz
	 0MOlcBLF3tBk5926J6ZC6d72dMvtOw2c4JvcuqT3yJzkkz9RfcxviESwO16cN4AWnlheM
	 tU9rLtpmfkPqPg0sOuoRuptEOC7EpW8oCH4mk+q9j/zJZuV7MrL6aKIacFe4LW0kCkOGT
	 uyFIPL2SnxjG9RoAoS9S1KTs6u3po4DfrH0uV5fB2ICLxsHnyHzM6Uo/MOWixA3oRZi5d
	 wNpqwso3qRIzAcwj2fb5W2+Gke04niZGMPwfzs5QvDw5/UBNc20YZRtNaLdMjUz+HMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=h0l9Ts3K;
	arc=none smtp.remote-ip=115.124.28.63
Received: from out28-63.mail.aliyun.com (out28-63.mail.aliyun.com [115.124.28.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7050F606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7050F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=h0l9Ts3K
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723098; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ZP0sVCq+g6x4sLtxk6rAprPLjUxoW99A+G1pFdS989A=;
	b=h0l9Ts3K0fGEuogPY81lsgU9/L8A2Gag9KQuz6Twh42cX2ef6Q8KU2e2+9q1pDtMmMviv2epBCERiXuuHSCmxmYR/oQYjjfH5D6Q51V4xoc08JNaFfyMP0nh/EpYuQMTqaTrjf+0NjPG0N6bdGTzLK4CPe+E0piCqIYYjWHyVv+YGdURrpOJ16slx3PwTrZ//2E8e9Tx98c2kSEXZaGdhUVg4cCSblKqVX3srtYOa5Yd6/11xR8vtOorrNqbB5XyMzSPwhiAlF5+wO+oSpyOk/mDuLIbzjYD2LM+AAhT1hJMPjdSRqKDJ42u20Nhx76D8wjXwatV39MshabA42bUTA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1278297|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0860147-0.00560132-0.908384;FP=13680202191651481830|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033024148021;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaRzqIG_1798723092;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaRzqIG_1798723092 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:18:17 +0800
From: Cao Kai <ck@hitmux.com>
To: Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Dev Jain <dev.jain@arm.com>,
	Hui Zhu <hui.zhu@linux.dev>,
	Hui Zhu <zhuhui@kylinos.cn>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Harry Yoo <harry@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH v2 1/2] mm/compaction: skip no-op list reorder in move_freelist_head()
Date: Thu, 31 Dec 2026 21:18:01 +0800
Message-ID: <20261231131803.567383-2-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231131803.567383-1-ck@hitmux.com>
References: <20261231131803.567383-1-ck@hitmux.com>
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

In fast_isolate_freepages(), when the reverse scan over the
MIGRATE_MOVABLE freelist exhausts the list without breaking and no
fallback high_pfn candidate was found, freepage points to the list head
sentinel. Passing that sentinel to move_freelist_head() on a non-empty
freelist fails the list_is_first() check, so list_cut_before() cuts the
entire freelist into a local sublist (transiently leaving
freelist->next == freelist) and list_splice_tail() immediately restores
the exact same order.

Check !list_entry_is_head(freepage, freelist, buddy_list) inside
move_freelist_head() before calling list_is_first() and reordering the
list. This avoids redundant pointer writes under zone->lock and closes
the transient false-empty window on the freelist head visible to
lockless free_area_empty() readers such as __compact_finished() and
__zone_watermark_ok_mt().

Instrumented on linux-next (next-20261221) under fragmented order-9 THP
direct compaction (2500 MiB of MADV_NOHUGEPAGE anonymous memory with
alternating 4 KiB MADV_DONTNEED holes to drain high-order
MIGRATE_MOVABLE blocks, plus pre-seeded tmpfs/pipe allocations to
populate non-movable/reclaimable freelists) in a 16-vCPU 3 GiB KVM VM
(5 runs per workload), the non-empty head-sentinel path triggered as
follows (avoided no-op reorders / locked order scans in
fast_isolate_freepages()):

  12 THP threads (64 MiB each) + 4 slab/pipe churn threads:
    4,054 / 51,342 locked scans (7.9%, across 43,866 calls)
  16 THP threads (48 MiB each, no background churn):
    6,464 / 41,900 locked scans (15.4%, across 32,468 calls)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
Changes since v1:
- Move !list_entry_is_head() check into move_freelist_head() itself per
  Dev Jain's review. Audited all callers: move_freelist_head() is static
  with a single caller (fast_isolate_freepages()); move_freelist_tail()
  is only called from inside list_for_each_entry() in
  fast_find_migrateblock(), where freepage cannot be the list head.
- Replace shorthand benchmark labels with self-contained 16-vCPU
  workload descriptions and explicit ratio definitions.

 mm/compaction.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index b4031348a..6cfc3e063 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1482,7 +1482,8 @@ move_freelist_head(struct list_head *freelist, struct page *freepage)
 {
 	LIST_HEAD(sublist);
 
-	if (!list_is_first(&freepage->buddy_list, freelist)) {
+	if (!list_entry_is_head(freepage, freelist, buddy_list) &&
+	    !list_is_first(&freepage->buddy_list, freelist)) {
 		list_cut_before(&sublist, freelist, &freepage->buddy_list);
 		list_splice_tail(&sublist, freelist);
 	}
-- 
2.47.3

