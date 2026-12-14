Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244716;
	b=0sbCmI/TvyN6u7VeFPFmAKd0RISYufA75/Q4+MnU+C1P9fSer1FMTANO92fiZjIRBz6F
	 IMborRF/EwXv7x3LKzPh4bwJWfWUlfDYazyi2CirLrEdmwkJoSq5RDuusr4O68KL9rGJ4
	 o2peTL0kRg+QvmSodGT4XlJA7Gi5NyvMnHu3+ERw4hnTS+EakOQUJHCOH6YY7xarnsydt
	 4hvL/6+S5eYBBFfv6FCj/Z6lhSfHjYpHXwQRm4jap9ICnsuCSMCXdJ4uh6tx9DCJ4EUDD
	 HJzoFnbN67TgX2cRj8zkZmXigSK39QdiE3AgAM1LJ0A1FdwrPK9Uz3RQLYFOlF5ryoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244716;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=blhDM11OgguDJbWz5CEHt9D6Gyj1A3JiV4OThJWz/DU=;
	b=LeF8xNMxkqWYhrx0vTFW8SpgjFATKPis58xghpnFC97Y99kVcpBBythWSlfmx7/8hJ6c
	 vNefHUGGlfYzvo9wytSh4SNFauwH83sIQh+wfsKV7dsSuun8IJqaCuHCq9bc6kSBH91f6
	 HRJjmNKDu4fCr/pGqDGk4L1x58pVkfresnWAzsbHEf9t0AujassKGsns6Ov3iDzBNZ8wG
	 iXxHB4TmI58V+hzYA2SS1p3zuCLISAiMr0cZVjJ1ZAPkafU6aGv6cj5JAmdzLORM/G0Cv
	 y1dEkgprOrRUZQDQg14PdRcxMuCULr3U4kgzIm5uySzvDfggtb6QO+taPKypwTMVoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="m/UIwbMv";
	arc=none smtp.remote-ip=91.218.175.27
Received: from mta0.migadu.com (out-27.mta0.migadu.com [91.218.175.27])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A0D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:38:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m/UIwbMv
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=kgxphSL2XpD/k6v2/UjZ+kwBqNUrSx0ArXajyEuAjQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797244713; v=1; x=1797849513;
 b=m/UIwbMvFkGX0rWoMa7Q73QAAemi2LyeCLIxl0Qqsvq7LeotRATBLSs8dGTFj4MgToZKOSE6
 q8F3tY+L/p1UjHcaxRRZYd+f9lXXje7SCZ5or6KRskJc3PMByjjyOBg9U9jiDTXC3EIQB/9vxZK
 RH9nmD63T1WiDD+IfAtbfxGw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id a5383349cc3b7834;
	Mon, 14 Dec 2026 10:38:33 +0000
X-Mizu-Trace-ID: a5383349cc3b7834
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Xu Xin (vivo)" <xu.xin@linux.dev>
Subject: [PATCH v3 0/6] ksm: add only_merge_zero_pages
Date: Mon, 14 Dec 2026 18:38:17 +0800
Message-Id: <20261214103817.402352-1-xu.xin@linux.dev>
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

This series adds a new KSM sysfs attribute, only_merge_zero_pages, which
makes ksmd merge only empty (zeroed) anonymous pages with the kernel
zero page and skip the stable/unstable trees entirely for pages that
carry data.

Patches 1-3 are pure preparations with no functional change: they
factor the page-table walk, the mm-slot advance/cleanup and the
scan-cycle check out of scan_get_next_rmap_item(), so that the new scan
path added by patch 4 can reuse them and both scan paths stay
structurally identical.

Patch 4 adds the attribute. In this mode ksmd follows a dedicated scan
path (scan_get_next_page()) that returns candidate pages without ever
allocating an rmap_item: zero pages are merged directly with the kernel
zero page, data pages are only inspected and skipped, and the
stable/unstable trees are never touched.  Every inspected page counts
towards pages_to_scan, so the scan budget keeps bounding ksmd in this
mode as well.  The mode is latched at the start of each scan cycle, so
a mid-cycle write to the attribute never hands the shared ksm_scan
cursor between the two scan paths; the resulting cycle-boundary
semantics are documented in the only_merge_zero_pages sysfs entry.

The attribute requires use_zero_pages to be 1; the two are kept
consistent by symmetric constraints (-EINVAL when enabling it without
use_zero_pages, -EBUSY when turning use_zero_pages off while it is
active), with both store handlers serialized by ksm_thread_mutex.

Patch 5 consolidates the ksm_stat readers in the selftest into a single
ksm_get_self_stat() helper (pure refactor), and patch 6 adds a
functional test for the new mode to ksm_functional_tests.

The mode was functionally tested in QEMU across the full state space:
sysfs constraint semantics, zero-page merging with untouched data
pages, pages_to_scan bounding, mode switches in both directions
(previously skipped pages re-entering the normal scan, tree-merged
pages passing through a zero-mode window), and COW of merged pages
followed by re-merging, with content-integrity and pagemap checks
after each phase.  The functional test in patch 6 caught a real bug
during development: without lru_add_drain_all() at the start of each
scan cycle (which scan_get_next_rmap_item() already does), pages
lingering in the per-CPU LRU cache keep a raised refcount that makes
write_protect_page() fail on them indefinitely, so they could never be
merged in this mode.

A real-world use case from Huawei's MySQL workload (700+ GB anon memory,
~15 GB zero-heavy hashtables):
https://lore.kernel.org/all/2a642af6-b97a-4f24-9889-1844812de4cc@huawei.com/

Previous versions:
v2: https://lore.kernel.org/all/20261110074312.219847-1-xu.xin@linux.dev/
v1: https://lore.kernel.org/all/20261106034841.233085-1-xu.xin@linux.dev/

Changelog
=========

v2 -> v3:

- Restructured the core of the feature patch: instead of hooking
  should_skip_non_zero_page() into scan_get_next_rmap_item() and
  reporting skipped pages back as ERR_PTR(-EAGAIN), zero-only mode now
  uses a dedicated scan_get_next_page() path that never allocates
  rmap_items at all.  This supersedes the old patch 2 and removes the
  ERR_PTR protocol entirely.

- Fixed pages_to_scan being ineffective in zero-only mode: pages that
  carry data are now returned to ksm_do_scan() one by one and counted
  against the budget.  In v2, a process without any zero page could
  keep ksmd scanning without the budget ever being consumed.

- The mode is now latched into ksm_scan_zero_mode at the start of each
  scan cycle, and the documentation states that a change of the
  attribute only takes effect at the next full scan cycle.

- The new scan path now calls lru_add_drain_all() at the start of each
  scan cycle like the rmap path does; without it, pages hanging around
  in the per-CPU LRU cache (with a raised page count) could never be
  merged, because write_protect_page() keeps failing on them.  Found
  by the new functional selftest.

- New patches 1-3 factor ksm_scan_vma_next_page(),
  ksm_scan_to_next_mm_slot() and scan_should_start_new_cycle() out of
  scan_get_next_rmap_item() (no functional change); the new scan path
  reuses all three.

- The vm_util.c ksm_get_self_stat() consolidation and the functional
  selftest from v2 are kept in this series, updated for the new scan
  path.

Xu Xin (vivo) (6):
  mm/ksm: factor out ksm_scan_vma_next_page() from
    scan_get_next_rmap_item()
  mm/ksm: factor out ksm_scan_to_next_mm_slot() from
    scan_get_next_rmap_item()
  mm/ksm: use the helper scan_should_start_new_cycle()
  ksm: add only_merge_zero_pages to merge only empty anonymous pages
  selftests/ksm: consolidate ksm_stat readers into ksm_get_self_stat()
  selftests/ksm: add test for only_merge_zero_pages

 Documentation/admin-guide/mm/ksm.rst          |  33 +-
 mm/ksm.c                                      | 315 ++++++++++++++----
 .../selftests/mm/ksm_functional_tests.c       | 101 +++++-
 tools/testing/selftests/mm/vm_util.c          |  48 ++-
 tools/testing/selftests/mm/vm_util.h          |   3 +-
 5 files changed, 397 insertions(+), 103 deletions(-)

-- 
2.34.1

