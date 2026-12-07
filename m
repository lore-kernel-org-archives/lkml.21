Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.162
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627626;
	b=aiq33TrNPEqry3bMOZ24POurWLl6JYsmSYGIn9SnMmn/u+IWkgAhGJRWrgwTS8duzMFm
	 SEhxMElXqd1osjQ4jnh4VKTT7seex/fDrQUOtF78KeBlMwMbeqU0Bz5zEXbR9vv5MsaGY
	 4eexFfsOHDb8r1USxB+Z74YXZytZ3B9Q30j6Jea5Xu+/CXoC0b21SoAJwIqwa7Zr/zYhJ
	 y/u6L3Phh8E3d4X8R9CeDijXgclSeyLpEjXVPY+Q9Ewm3+BnxchvMD6evCIQ/Vc6dvaoS
	 hXrA+5nbeH0buQNlt8P/FcbnayKs7OImtDBn97/N+uQv8hSpiXnZ+fhZGNDQ7p0FaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627626;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zc4qZFUfKtVmOLM+mCn1M0esvXs7n7OV1zNiohbaKWE=;
	b=1yXc03uRBe0nOMdPcaqOgckOLNWzaMNcEZWlI1AVlCNKBHOKMTv0lzTB0RCYkR8eHc5o
	 WqExUvGAJ+O61owznCUdzVonT5Yp+Z9F1O7iO465Sd1hVZIwHKuT+hS6EjDcq+nuArM3c
	 R9h6/jRr8AnkfW1FUlYNSDu7OM3LRYwK+BnRz1azysbClFAzh4K+NqKl6aG2s287jDI0i
	 3bdfezYra8akb1JdRA3bVVoa9Cn0dMKcXd/x6wbKpvdwMLuUjNMvxA0gpPZ7408pdSC71
	 Y9B0fFHlLJVGXup4Ucn84l3Z1LP2YNvUpQbWJmMs1Pv3YzOnqKVRwtDBr2/Y4GsDnFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Psy9Rmkn;
	arc=none smtp.remote-ip=95.215.58.162
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CBB606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5CBB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Psy9Rmkn
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=azbUfNUaP16/Q30y4q5WLfh9bui8spff1/fRnVsLROY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796627624; v=1; x=1797232424;
 b=Psy9RmknZuiwVb42bXUx8yufiONvk4taWH9Rvkf1GfR/ajq4M+owAV0zfassB3WW5/31Vwt6
 ShH/dP1VFL90vdOYkLIaVyvgZtVJDNJYVndbBJVRCkgQJWV7pO07GYzkpyToQ2rSp4RPwmX1+/L
 3WReCJkzt2XojNvNLY9ELSw4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 316164481207ab14;
	Mon, 07 Dec 2026 07:13:43 +0000
X-Mizu-Trace-ID: 316164481207ab14
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
Date: Mon,  7 Dec 2026 15:13:21 +0800
Message-Id: <20261207071321.3788560-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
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

From: Ridong Chen <chenridong@xiaomi.com>

isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
list while walking it, but scan_folios() does not. scan_folios() runs
under the lruvec lock, so the cache miss on each folio's flags and lru
fields is paid while the lock is held.

Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
takes folios from the tail, so the next one is the previous entry on
the list.

When many tasks reclaim from the same memcg, they serialize on the
lruvec lock, so shortening the critical section also shortens the wait
of the other reclaimers. That is why the gain grows with the number of
threads.

Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
all threads in one memcg, base and patched interleaved in one boot.

On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):

  threads    base     prefetch
     1     180688      +1.5%
     2     189663      +2.0%
     4     181787      +3.2%
     6     168018      +3.8%
     8     146523      +6.1%

On x86 (i7-13700HX), 3 rounds:

1. Single thread, toplev:

                  base    prefetch
  Memory_Bound    37.0%   35.8%
    DRAM_Bound    14.1%   13.6%

The difference is within noise. perf stat shows the prefetch does cut
misses, per 1000 reads:

                      base      prefetch
  L2 miss loads        9621       9151    -4.9%
  L3 miss loads        3512       3201    -8.8%
  stalls_l2_miss    1005849     949796    -5.6%
  stalls_l3_miss     721517     671991    -6.9%
  cycles            5171345    5155932    -0.3%

The saved cycles are only about 1% of the total, so single-thread
throughput doesn't change.

2. Multiple threads, perf lock contention on the lruvec lock:

  threads   avg wait            max wait
     8      17.7 -> 15.7us      76 ->  68us
    16      52.0 -> 39.5us     200 -> 163us
    24     116.4 -> 87.9us     332 -> 252us

The number of contentions stays about the same, but each wait gets
shorter, so the gain comes from the lock being held for less time.

3. Throughput:

  threads     1      8      16      24
            +0.6%  +1.9%  +8.4%  +15.5%

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
This was patch 2/2 of the RFC series "mm/mglru: shorten the lru_lock
hold time in scan_folios()" [1]. As Barry suggested, it is now sent on
its own, with the topdown and lock contention data added.

[1] https://lore.kernel.org/linux-mm/ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev/

 mm/vmscan.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..9ab20368df2d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5146,6 +5146,8 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			struct folio *folio = lru_to_folio(head);
 			int delta = folio_nr_pages(folio);
 
+			prefetchw_prev_lru_folio(folio, head);
+
 			VM_WARN_ON_ONCE_FOLIO(folio_test_unevictable(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_test_active(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_is_file_lru(folio) != type, folio);

base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.34.1

