Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723103;
	b=ZcXiBTmu83YT2ldf4Fs80L15bmPGJal35Xu28LEA1ZVvHaxHd+h6o/O2c0Uvtp1bVmZ4
	 BaMHs1DDjXKnW2mOAZONkGV3c+oasnnxGq4XDG9sULGMfowkdlVUi1UgKtgyP160yuskw
	 HymqRJ7YbQeBDPcHzDISbfYShdEuAOukxE48bYZu1IitVB0PEcOKgWAWAebUbyPs6NAvu
	 zNW4tQOzO89JI7PQS5hizK0qhN0Y4WgYO4qkZ30SyP99WHPsGNlDvGlNQdtaAxiDb3Fsc
	 giA8b45OJYUGxJkQetUhCOK6fhhHljKddLz6nY4dJL7PF3H1LBie/G6XA1e0B4YwTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723103;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z8tL7ae5GkUiAEEeF6GOpTXNz0lPVoa+3vzf0QJeKLI=;
	b=Y6oPYG1nCpiE9ccVTFD2W+UlgIE2GXSDhAQ7oPuPpF4RjtQS4IKCyZ6O6En/rZs65geo
	 JJNIfc8u6LbK+pVJcGamSgbTuuWbfEo5w9feNGra1zVeOVztDFjUg4Phms9rv6TRy4lio
	 yyHSHQJX3WZKu/dSS9xn78M3ZRy/nsoP2Cazv+Jq+ZHRV5ied9LSxoq+DTCZ39lJFrNMO
	 /PFnqTykvJ3R2krybXPFFgowgVECaUFmliFCGvcOvn28D4I3+Aprh1YX4IQwtVsXf4/kQ
	 cFXkAA3eKmgS19rApM6JcyVzZNGx1YALvz6G7AyzIG+ZW+ojVOy7I6oMiiYoTN+efPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=NiZFSTNb;
	arc=none smtp.remote-ip=115.124.28.85
Received: from out28-85.mail.aliyun.com (out28-85.mail.aliyun.com [115.124.28.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A02606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A02606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=NiZFSTNb
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798723093; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Z8tL7ae5GkUiAEEeF6GOpTXNz0lPVoa+3vzf0QJeKLI=;
	b=NiZFSTNb0YqKPcWD2so3cejKnrMHYFN1c8mZtnNHYfB2umyoZzIG3dt7C2MJIdjvUr7hCMwTAB6VFkM0o7Nk8uc/gH0CD1tv5dWv+GWuM2h5QNLojXbfkvYrKww3/h65pXEt49JNM0+0dBMmNMau8ufdyJnxmCQaPOslF8bEixxPD3xIUUyAy3fI2ajOZGXUK5pvubHsHGuAQSUw6ClD9DeaK2AjosUKf/xkiu1qa1uKQQK6oZWsAu3T3BY+jMTtmi+GNUYtVh2y3pxa3QvlK/ANQyJmQHq9eQULrGbibf9geC1dTh2kBiuFafO5Tp1wyhoUFcVhzs5skM2ObJfoYw==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436279|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.189221-0.00784485-0.802934;FP=11090596102804549358|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=ck@hitmux.com;NM=1;PH=DS;RN=14;RT=14;SR=0;TI=SMTPD_---.kaRzqDJ_1798723087;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kaRzqDJ_1798723087 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 21:18:12 +0800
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
Subject: [PATCH v2 0/2] mm/compaction: optimize fast search freelist handling
Date: Thu, 31 Dec 2026 21:18:00 +0800
Message-ID: <20261231131803.567383-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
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

This two-patch series improves the list-reordering and lockless freelist
pre-check paths in fast_isolate_freepages() and fast_find_migrateblock():

  1. Check !list_entry_is_head() inside move_freelist_head() before
     reordering the freelist. When fast_isolate_freepages() exhausts a
     non-empty MIGRATE_MOVABLE freelist without finding a candidate,
     this avoids redundant list_cut_before() + list_splice_tail() writes
     under zone->lock and closes the transient false-empty window on
     the freelist head visible to lockless free_area_empty() readers.

  2. Replace the lockless !data_race(area->nr_free) pre-check in both
     fast_isolate_freepages() and fast_find_migrateblock() with
     data_race(free_area_empty(area, MIGRATE_MOVABLE)), preserving the
     KCSAN annotation while skipping orders whose MIGRATE_MOVABLE
     freelist is empty even when other migrate types hold free pages.

Changes since v1 (https://lore.kernel.org/r/20261230123826.288731-1-ck@hitmux.com):
- Patch 1: Moved the !list_entry_is_head() check into
  move_freelist_head() itself per Dev Jain's review (audited callers:
  move_freelist_head() is static with a single caller in
  fast_isolate_freepages(); move_freelist_tail() is only called inside
  list_for_each_entry() in fast_find_migrateblock() where freepage is
  always a valid entry).
- Patch 1 & 2: Replaced shorthand benchmark labels ("720 MB frag",
  "5x 1T", etc.) with explicit workload setups and lock-avoidance
  ratio definitions per Dev Jain's review.
- Cover letter: Added 16-vCPU single-zone interleaved A/B throughput,
  per-2MiB fault P50/P95/P99 latency, and CONFIG_LOCK_STAT=y zone->lock
  contention results per Hui Zhu's request.

16-vCPU Evaluation (Intel Xeon Gold 6230, 16 vCPUs, 3 GiB RAM KVM VM,
single ZONE_DMA32 so all 16 CPUs contend on one zone->lock, linux-next
next-20261221):

Workload setup:
  Each run pre-allocates 48,000 tmpfs files and 1,024 pipes, drains
  high-order MIGRATE_MOVABLE blocks by touching 2,500 MiB of
  MADV_NOHUGEPAGE anonymous memory and punching alternating 4 KiB
  MADV_DONTNEED holes, then unlinks half the tmpfs files and closes the
  pipes to leave MIGRATE_UNMOVABLE/MIGRATE_RECLAIMABLE freelists
  populated while higher-order MIGRATE_MOVABLE freelists are mostly
  empty. Two concurrent order-9 THP direct compaction workloads
  (thp=madvise, defrag=always, 768 MiB = 384 2-MiB chunks per run) were
  measured:
  - W1 (12 THP + 4 churn): 12 threads allocating 64 MiB each + 4
    threads continuously creating/unlinking tmpfs files and pipes.
  - W2 (16 THP): 16 threads allocating 48 MiB each, no background churn.

1) Instrumentation (5 runs per workload, patched diagnostic kernel):
  Patch 1 ratio = (avoided non-empty head-sentinel reorders) /
    (locked order scans in fast_isolate_freepages()).
  Patch 2 ratio = (lockless pre-checks where area->nr_free != 0 and
    MIGRATE_MOVABLE is empty) / (all pre-checks where area->nr_free != 0),
    i.e., the percentage of baseline zone->lock acquisitions skipped.

  W1 (12 THP + 4 churn):
    Patch 1 no-op head reorders skipped:   4,054 / 51,342 ( 7.9%)
    Patch 2 fast_find_migrateblock() skip: 1,297 /  4,678 (27.7%)
    Patch 2 fast_isolate_freepages() skip: 2,611 / 53,953 ( 4.8%)
  W2 (16 THP):
    Patch 1 no-op head reorders skipped:   6,464 / 41,900 (15.4%)
    Patch 2 fast_find_migrateblock() skip: 2,552 /  6,846 (37.3%)
    Patch 2 fast_isolate_freepages() skip: 6,122 / 48,022 (12.7%)

2) zone->lock contention (CONFIG_LOCK_STAT=y, 2 interleaved AB/BA
   boots x 5 runs = N=10 per kernel):
  On 16 vCPUs, fast_isolate_freepages() (inlined into
  compaction_alloc()) and fast_find_migrateblock() (inlined into
  compact_zone()) are the dominant &zone->lock contenders.

  W1 (12 THP + 4 churn)           base (mean / med)    patched (mean / med)   delta (mean / med)
    &zone->lock acquisitions      35,331 / 24,861      30,953 / 22,291        -12.4% / -10.3%
    &zone->lock contentions       12,848 /  6,853      15,034 /  5,777        +17.0% / -15.7%
    compaction_alloc contentions  10,970 /  4,924       4,457 /  2,125        -59.4% / -56.9%
    wait_total (us)              201,138 / 178,809    224,658 / 76,400        +11.7% / -57.3%
    hold_total (us)              143,896 / 123,625    113,907 / 83,730        -20.8% / -32.3%

  W2 (16 THP)                     base (mean / med)    patched (mean / med)   delta (mean / med)
    &zone->lock acquisitions      23,869 / 21,786      20,145 / 17,408        -15.6% / -20.1%
    &zone->lock contentions        6,946 /  5,930       7,253 /  5,001         +4.4% / -15.7%
    compaction_alloc contentions   2,155 /  1,712       3,931 /  1,000        +82.4% / -41.6%
    wait_total (us)              176,876 / 153,089    249,352 / 253,470       +41.0% / +65.6%
    hold_total (us)              145,781 / 140,212    150,340 / 132,441        +3.1% /  -5.5%

  Total &zone->lock acquisitions decrease in both mean and median across
  both workloads, while wait_total and contention counts show wide
  run-to-run variance across N=10 due to stochastic compaction deferral.

3) End-to-end throughput & per-2MiB fault latency (clean non-debug SMP
   kernel, 6 interleaved AB/BA boots x 5 runs = N=30 per kernel):

  W1 (12 THP + 4 churn)           base (mean / med)    patched (mean / med)   delta (mean / med)
    Wall time (ms)                 957.1 /   843.3      901.5 /   752.0        -5.8% / -10.8%
    Pop throughput (MiB/s)         902.0 /   910.7      991.0 / 1,021.4        +9.9% / +12.2%
    THP alloc rate (THPs/s)        365.0 /   376.3      384.4 /   346.6        +5.3% /  -7.9%
    THP success rate (%)           84.25 /   94.92      78.36 /   84.25        -7.0% / -11.3%
    Fault latency P50 (ms)          5.27 /    3.92       4.51 /    3.54       -14.4% /  -9.7%
    Fault latency P95 (ms)          79.7 /    71.0       72.0 /    57.1        -9.6% / -19.6%
    Fault latency P99 (ms)         146.3 /   127.7      124.8 /    92.3       -14.7% / -27.7%
    Churn throughput (ops/s)       262.5 /   257.1      283.4 /   296.1        +8.0% / +15.2%

  W2 (16 THP)                     base (mean / med)    patched (mean / med)   delta (mean / med)
    Wall time (ms)                 738.0 /   677.2      720.7 /   605.5        -2.3% / -10.6%
    Pop throughput (MiB/s)       1,120.0 / 1,134.1    1,240.6 / 1,268.6       +10.8% / +11.9%
    THP alloc rate (THPs/s)        441.0 /   434.1      463.2 /   470.7        +5.0% /  +8.4%
    THP success rate (%)           80.76 /   88.67      74.97 /   79.95        -7.2% /  -9.8%
    Fault latency P50 (ms)          5.32 /    3.97       4.62 /    3.34       -13.1% / -15.7%
    Fault latency P95 (ms)          65.5 /    59.9       72.2 /    61.3       +10.3% /  +2.4%
    Fault latency P99 (ms)         105.3 /   100.9      124.7 /    99.2       +18.5% /  -1.7%

  Because fragmented order-9 direct compaction wall time and tail
  latency are dominated by page migration/copying, TLB shootdowns, and
  stochastic compaction deferral (THP success varies ~44-100% across
  runs even on the same kernel), the end-to-end differences above remain
  within run-to-run variance (all Mann-Whitney U p > 0.05 across N=30;
  the closest signal is concurrent slab/pipe churn throughput in W1 at
  p = 0.079). Note also that lower THP allocation success rates in the
  patched sample change the mix of 2 MiB THP vs 4 KiB fallback faults
  and therefore confound wall-time and population-throughput
  comparisons.

  Overall, end-to-end results remain inconclusive, with reduced
  zone->lock acquisitions but mixed latency, contention, and THP
  allocation success rates. Rather than claiming an end-to-end speedup,
  the justification for this 8-line series is eliminating provably
  unnecessary zone->lock acquisitions, redundant list writes, and the
  transient false-empty freelist window.

Verification:
  - W=1 builds on linux-next (next-20261221), including
    CONFIG_KCSAN=y + CONFIG_KCSAN_STRICT=y W=1 on mm/compaction.o
    (0 warnings).
  - pahole struct free_area layout check on x86_64.
  - 0 kernel warnings/BUGs/OOMs in dmesg across all 4-vCPU and 16-vCPU
    runs.

Cao Kai (2):
  mm/compaction: skip no-op list reorder in move_freelist_head()
  mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock

 mm/compaction.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.47.3

