Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340583;
	b=BlAqTSQu5ET8KUuhwdVk4R3Rs6mTMLQzYe3KmDAw3Pk3l9XE+UeGjH4CRum/nmIU/hXO
	 eksFRKwsnF6mSMvxX3ARDay2T3gj+mwljVaXIx3ptj6oBwjMnYAsRAbbXGwyoriIs0kH5
	 htBBza/fQgJ1qWf8/xXnJjL3N2cgJpdowpNPQwgZ4DaOe7EBsfG3eUac4EztUgZ7cC35N
	 QZFX9SoCNWw05C3mk9e2mpf6Y6A3UQpN01XxYdrbSr+x9TvcV8uqU9kWnPGQG2ylomftC
	 rAusgfWGv2NGtaXoMUBm9rzuCkluj2D1exWNC7LSKB7T4p9C6OQ10+GsaCJmmGx2Mcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340583;
	h=DMARC-Filter:DKIM-Signature:Message-Id:X-Mailer:From:Subject:
	 Mime-Version:Content-Type:To:Cc:Date:X-Original-From:
	 Content-Transfer-Encoding:X-Lms-Return-Path;
	bh=oax0ltW+gIxHnLvW6CMUNEv4aohrxyCB7poiE4wbUt8=;
	b=z6nq0lN6vyGIDtnXWGj/83oJdpHXaa3a5VaLAdVphXt7NVaRQxYZXx+dUAivQObDg8gM
	 wG1cI409UKRx3t5K6v8T6afoQ3evGt8DBfbUPMnxlCp2OAW4UGRPcYyWLO2hkhTsX80yE
	 knLci9yw01GhFJF/FWTCLRaouOej5Bj8W7vgBRI2sXwAs62b/ckDgaBiE7r2vItd7YeN0
	 xsQpMbXvAQlQ2AQ9rk9O5dzghp21292WLESJdeyZAXNxZaSN8c933YpBgcQlDqETOsFoi
	 UY7yVzlH60BlzesLkV9QvoIkZ05jeVQupzsw+SntXPEcr5YZOOZipgBC4ACatd5X84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=be0alBAN;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA07D606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:16:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA07D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=be0alBAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797340576; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=oax0ltW+gIxHnLvW6CMUNEv4aohrxyCB7poiE4wbUt8=;
 b=be0alBANSWJxJmNTS7T/Sni37vGKu0nfHR0vFBwXRnQZ4cBUnY2RpNxqWebxCRr4OMJxEN
 6H8nLzFQczFHvLAFQZ1ZxEqp8S+ByB9JUe0TRhHW4P+Lew4hDMzjJC5gA0ubdRcIM7WiCB
 q903fL6GsrPS5R7GGxdElYxihNZSTelq58rPefPM5kqMUeqUfrmFzde5S3YiUCs147SlFZ
 qctT4Gm7m8UP+RWzq9MPqJgLiWqt/s6ToXtLEKunZKhSKZ6Ur8+GvOgOcBuqDBr0o3ndCd
 FqVO8QCuqJWOjikg/4bh66ImOsJO0yVIcA0LuzDf6o2EX4BN1oQPl2d1rbk0dA==
Message-Id: <20261215131554.799168-1-liuxiang.277@bytedance.com>
X-Mailer: git-send-email 2.20.1
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: [PATCH v2 0/3] mm/mglru: fix premature OOM under min_ttl_ms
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
Date: Tue, 15 Dec 2026 21:15:51 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b213d9e+9d380c+vger.kernel.org+liuxiang.277@bytedance.com>

This series fixes premature OOM kills in lru_gen_age_node() when
min_ttl_ms is enabled, following the discussion with Barry Song and
Bo Zhang [1] and review feedback on v1 [2].

Overview:

- Patch 1 skips lru_gen_age_node() during boosted reclaim
  (!sc->may_writepage || !sc->may_unmap), mirroring
  lru_gen_shrink_node().  Otherwise, because sc->may_swap is cleared
  during boosted reclaim, anon-heavy workloads with few file folios can
  hit a false OOM even while the node is balanced above WMARK_HIGH.
- Patch 2 removes the ineffective set_initial_priority() call from
  lru_gen_age_node(), where sc->nr_to_reclaim is still 0 on the first
  pass and where patch 3 caps priority at DEF_PRIORITY / 2 anyway.
- Patch 3 caps the priority passed to lruvec_is_sizable() inside
  lruvec_is_reclaimable() at min(sc->priority, DEF_PRIORITY / 2).  This
  lowers the first-pass per-memcg floor from 16 MiB (1 << 12) to
  256 KiB (1 << 6) to avoid premature OOM across many small memcgs,
  while naturally avoiding Sashiko's 1-page residual issue and
  preventing tiny idle cgroups from aggregating to suppress min_ttl OOM.

Changes since v1 [2]:
- Patch 1: carried Reviewed-by from Barry Song, added Sashiko
  Reported-by/Closes tags, and quoted the relevant Sashiko bug report
  description.
- Swapped patches 2 and 3 per Barry Song's suggestion: patch 2 now
  solely removes the ineffective set_initial_priority() call from
  lru_gen_age_node().
- Patch 3: switched from node-level summing (lruvec_reclaimable_size())
  to capping priority at min(sc->priority, DEF_PRIORITY / 2) in
  lruvec_is_reclaimable() as suggested by Barry Song, addressing
  Sashiko's 1-page residual finding and keeping max_zone in
  lruvec_is_sizable().  Added Sashiko Reported-by/Closes tags.

Out of scope: per-memcg min_ttl enforcement during reclaim (the first
issue noted in commit "mm/mglru: restrict eviction accounting to
eligible zones") and high-order (sc->order != 0) OOM handling.

Testing (512 MiB QEMU VM, MGLRU enabled, plus W=1 builds with
CONFIG_MEMCG=y/n and CONFIG_LRU_GEN=y/n):

- Many small memcgs (72->176 memcgs, <= 4 MiB clean ext4 file cache
  each, min_ttl_ms=1000, boost=0):
    baseline: OOM-killed reader at group 110 (oom_kill=1)
    patched:  completed all 176 groups, reclaimed 62,150 pages
              (oom_kill=0)
- Protected memcg (one memcg holding 160 MiB of expired file cache below
  memory.min=220M, alongside an unprotected young pressure memcg,
  min_ttl_ms=20000):
    patched: kswapd OOM-killed the unprotected memcg while the 160 MiB
    protected cache remained intact byte-for-byte
- Boosted reclaim (512 MiB swap, ~270 MiB of expired anon pages,
  < 64 file pages, ~172 MiB free well above the ~10 MiB high watermark,
  ~6 MiB watermark boost, min_ttl_ms=10000):
    without patch 1 (patches 2+3 only): kswapd OOM-killed the anon
    workload during boost
    with this series: 11 boosted rounds returned early without memcg
    walk or OOM
- 70 x 1-page expired memcgs (70 expired memcgs holding 1 file page
  each -- 70 pages total >= MIN_LRU_BATCH, each below 64 pages --
  alongside a young pressure memcg allocating anon memory,
  min_ttl_ms=10000):
    patched: kswapd still triggered OOM on the young pressure memcg
- Empty/tiny expired memcgs (20 expired memcgs totaling 11 file pages,
  or 20 empty expired memcgs, alongside a young pressure memcg,
  min_ttl_ms=10000):
    patched: kswapd triggered OOM as expected

[1] https://lore.kernel.org/linux-mm/20261203160122.1562883-1-liuxiang.277@bytedance.com/
[2] https://lore.kernel.org/linux-mm/20261209143133.4163015-1-liuxiang.277@bytedance.com/

Xiang Liu (3):
  mm/mglru: skip lru_gen_age_node() during boosted reclaim
  mm/mglru: drop set_initial_priority() from lru_gen_age_node()
  mm/mglru: cap priority in lruvec_is_reclaimable()

 mm/vmscan.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)


base-commit: edb1ba61d5cb8543fbb3f23d745a5a87c0530ba3
-- 
2.20.1
