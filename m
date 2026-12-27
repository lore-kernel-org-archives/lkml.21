Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366473;
	b=PEtOovU1i8HZYzudYo/uk6xha31mOdRjNnkbUm+4pmqZ9KySgSni6tWLqGWCIYmpYOj5
	 Ac/Gty2deVpJ9lVI/xkmIGBGAM73Dga08ysXvQ3pszwrDl6N1XNa2lQtfOxGqtnQEqG1t
	 uNvTGNio0ZTjGYQt3dLlLa6266zuLAfbO1u2ezQzjffFDmHACZSQNvB1pGGGOP2nSfidc
	 arBnaQg1HgPdSsHBc/qpvf/AeGkCsNXuHVRJhNmcuUVofDqK31CizQGsvQbgHgR/VDGsG
	 hXRpTSYwWMjCZDUUo7ouyfBQlO3NHbMo26vGlUw5e0YOL5hyEJ/DeH/++vSBG6qXXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366473;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:Content-Type:Cc:Subject:
	 Message-Id:Date:X-Mailer:To:From:Mime-Version:
	 Content-Transfer-Encoding:X-Lms-Return-Path;
	bh=Z5AK10ukoG3Eo51/DV1M19NBmGFrmdF06Pw4z/RvsFk=;
	b=FKwbqNrEEdqio7iSPr1AAjzHsKb6NP4oQ1fNszmPCU3HK6MFgnsryEqd9reJkVV6Wly4
	 CMRFgFsP3p6iSX9aR+b6vBFlATRfXiysSGP52XauPPOsL5TdUMgtqT2/0yRMIl4o2P0sj
	 C7i3RfPVcK2+se3QZpboGtzZ/+cgu2y8vUg+tbRKF+q4apn7WfCXc7YkFjbzW8PDnodP+
	 rdBbN+lmvBseJzwdOnjSYo7DluyiSsZCCZAkwFzO+wxLAxc3eQcDHTd7wdpB5k+zwHKme
	 CHvv0dQFdaJCxAIf2Y0g+tr1/ZM/Z2D08NPK0Z6PfAcfKKS002NoGWdi0RIN5YQ/giA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DswdWNaU;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F41606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5F41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=DswdWNaU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798366466; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Z5AK10ukoG3Eo51/DV1M19NBmGFrmdF06Pw4z/RvsFk=;
 b=DswdWNaU3Txcx4Zma3GBWafvqFAUC3WUCD81E5tY5MIFx5xGc/84+VZFDYusdNNvRVewbz
 kEe8tkJDvnTEhieO/hylKdRLEqWUeIlveP7PGSw/qb55BF3I2Dvm+AONX2CeDE3ApMCuzx
 wXySu455ANt4EbzRRzv/sIBpu3hHSbSos/sny+YXpleOWyPP22FZKxKmJdWnqYvpeuyAH0
 EA+j1tDqqFMDVoGkKnB4ez6UDRuUJTsJdw6jWLioNFffOe7Xd9pZIUP6gk+p42X1c7A7oU
 wluWwETb5NHtJxsq99V3Us/5MqIFQBuW0pVU2CIdcr7rf0wnBVzrmkZO1HL7EA==
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>, "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Message-Id: <20261227101357.990838-1-liuxiang.277@bytedance.com>
Date: Sun, 27 Dec 2026 18:13:57 +0800
X-Mailer: git-send-email 2.20.1
To: "Andrew Morton" <akpm@linux-foundation.org>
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
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b30e500+806427+vger.kernel.org+liuxiang.277@bytedance.com>

Commit 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU
tail") restores tail placement for folios that may have missed
folio_rotate_reclaimable() while isolated: when do_rotate is set,
move_folios_to_lru() adds a folio to the LRU tail if it is inactive,
unmapped, clean, not under writeback, unreferenced, and has no
unexpected extra references.

However, move_folios_to_lru() does not check folio_test_locked(folio),
unlike folio_rotate_reclaimable() which explicitly skips locked folios.
This was noticed while testing that commit under asynchronous I/O
workloads (concurrent async swap and file reads), where
move_folios_to_lru() placed orders of magnitude more folios at the LRU
tail than had actually missed folio_rotate_reclaimable().

Specifically, both file readahead (readahead_folio()) and swap-in
readahead (swap_cluster_readahead() and swap_vma_readahead()) drop
their temporary folio reference after queuing asynchronous read I/O
while keeping the folio locked until I/O completes.  Such an in-flight
folio is inactive, unmapped, clean, not under writeback, unreferenced,
and satisfies folio_ref_count(folio) == folio_expected_ref_count(folio).

When shrink_folio_list() encounters such a folio, folio_trylock() fails
and leaves it on the put-back list.  move_folios_to_lru() then puts the
still-locked folio back at the tail of the inactive LRU list instead of
the head, so subsequent reclaim scans immediately re-isolate the same
locked folio and repeatedly fail folio_trylock() until the read I/O
completes.  Just like a folio with an unexpected reference, a locked
folio cannot be reclaimed yet anyway.

Skip tail rotation when folio_test_locked(folio) is true in
move_folios_to_lru(), matching folio_rotate_reclaimable().

Verified in an 8-vCPU / 12 GiB KVM guest (traditional LRU, MGLRU
disabled) under cgroup v2 memory pressure:

1. Root-cause instrumentation (sampling PG_locked and PG_uptodate right
   before lruvec_add_folio_tail() in move_folios_to_lru()):

   - Mixed anonymous swap + concurrent ext4 file reads (128 MiB memcg,
     NVMe via virtio-blk): locked tail placements dropped from
     7,162,589 to 0 (100% were !uptodate file cache folios).
   - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
     null_blk 20us): locked tail placements dropped from 548,649 to 0
     (100% were !uptodate file cache folios).
   - Pure swap-in readahead (256 MiB memcg, null_blk 200us, no file
     reads): locked tail placements dropped from 108 to 0 (100% were
     !uptodate swapcache folios).

2. Uninstrumented 5-round alternating runs (before vs after):

   - Mixed anonymous swap + concurrent ext4 file reads (256 MiB memcg,
     NVMe): median pgrotate_file dropped by 21.7% (5,407,206 ->
     4,233,755).
   - Pure anonymous streaming swap-out (512 MiB memcg, NVMe, regression
     check for the original fix): median pgscan_anon (-0.002%),
     pswpout (+0.002%), and steady-state SwapUsed (-0.004%) were
     unchanged, with SwapCached staying low (~500 KiB), confirming
     that the original writeback tail rotation is preserved.

Compiled with W=1 for both CONFIG_LRU_GEN=y and CONFIG_LRU_GEN=n, and
tested under CONFIG_DEBUG_VM with zero warnings.

Fixes: 664208a30604 ("mm: vmscan: put rotation-missed folios at the LRU tail")
Signed-off-by: Xiang Liu <liuxiang.277@bytedance.com>
---
 mm/vmscan.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..63f5506d575b 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -2223,13 +2223,13 @@ static unsigned int move_folios_to_lru(struct list_head *list, unsigned long seq
 		}
 
 		/*
-		 * Put clean, unreferenced and unpinned folios that may have
-		 * missed folio_rotate_reclaimable() at the tail to avoid
-		 * cold/hot inversion.
+		 * Put clean, unlocked, unreferenced and unpinned folios that
+		 * may have missed folio_rotate_reclaimable() at the tail to
+		 * avoid cold/hot inversion.
 		 */
 		if (do_rotate && !folio_test_active(folio) && !folio_mapped(folio) &&
 		    !folio_test_dirty(folio) && !folio_test_writeback(folio) &&
-		    !folio_test_referenced(folio) &&
+		    !folio_test_locked(folio) && !folio_test_referenced(folio) &&
 		    folio_ref_count(folio) == folio_expected_ref_count(folio))
 			lruvec_add_folio_tail(lruvec, folio);
 		else if (seq == -1UL ||

base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1
