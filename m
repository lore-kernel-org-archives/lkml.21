Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907597;
	b=fMt3r16HMvwdESp5kJXJKHPrxoGa8XzWsY/4A7gWGegH4xuJTday+9H7s8AXibBbhkzs
	 kt/QWq+Ff1vtrA2X2u93TS2i8S3QHruWraclGsIIsM271gMr5roo0A0NHoi6CFbfTtTSV
	 YAJlMy51MT0Lugxfq76iAw9vGSqNNWzdjw9vrjoAGi3QXYCJEHQ+/WnV3OVXlGiLY0F1q
	 s1c8ThS8mWZzf5CY3DgzAtFzgdrr4Knfbx/+n5oAUrUmw+OaYVKdodUBQmWAIh03wSeIU
	 BDVWrlG1JeKEzZCgIcrDzijV+HMunf3LL9oBGJIGurSBIP+qth5xQ1AwLCyCn9Bct+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907597;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mJzf1k/Sfn0yswrpI5eAbt0J7KQEZsJ0ypYNrkknzMM=;
	b=KB6fsc99n0yjK1YTxIpz5QvU0pedKIcCqBecL8gGbUIutqmzfppLUM7HvU+ePDI4VbJ8
	 4E4AJOvDaJ72JxqXaLXZ0HxQwnuCHmKu9SptVfL+vq2stsepFS1eFk5EXPp3SVGlY9hrk
	 n51Kg3aygeK2x0umg5lLn3Xl/lYUvfvy1a8tWzMA4AVAbHOIJfDNIJ6pMgVZBxj/m0eNt
	 vMvc8RWjM+1zlzegmfLi1JwN2WrmPmF/anh3NWVpRgc1s1xwQlofxzrQRVhYwSZ8s+b8U
	 0Bbwqg2cWEPDbVG6dLVumERi0bSCOG+S11SJmmiNiWUerr/hziFm7BFXuhgNFeQtajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLL4nU6+;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D27606A689;
	Tue, 22 Dec 2026 02:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72D27606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SLL4nU6+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907598; x=1829443598;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mJzf1k/Sfn0yswrpI5eAbt0J7KQEZsJ0ypYNrkknzMM=;
  b=SLL4nU6+1Wx2vkjQZ0rtr6u4jjwtc0aBcnWNBQqsitL1rCp0cZoYGW4s
   iznA98WUydCqgSyKfoUliM38T3pqD7sZQX8egIDY4Q8aXwq2mInUWyypI
   48ZvlMww1rxwCS805G2e/LFkQz4zOcwFitAxazYRRNChKbHE7V66l0/YR
   o3WXrAh6dPkgJzthkvf0Xd1/wZ4A2x2cj85l+lnXJit7Vb2MsytKD7DjQ
   xDJkR89GZ3lJss/0opCOqMWj+UkBGEhnWNlgZCJmPW+wQwF1zZAkDTTbm
   f2uT0tcG1W8//Zr9/mx1tl8sowUvMJk5mdvp88Unno2JFps1YShsOzHA3
   g==;
X-CSE-ConnectionGUID: hpNqI4hkTKWUyuBeBX48xQ==
X-CSE-MsgGUID: DC/AssCiTbGHp27/Kt0HAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981055"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981055"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:37 -0800
X-CSE-ConnectionGUID: vj58NrDATu6o6QTkzXVn3g==
X-CSE-MsgGUID: r6LjiGQTT9KO+ppxaQgHMQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816337"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:33 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH 2/2] mm: move zone->contiguous out of compaction cacheline
Date: Tue, 22 Dec 2026 10:39:32 +0800
Message-ID: <20261222023932.2685672-3-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222023932.2685672-1-wangyang.guo@intel.com>
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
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

zone->contiguous is read-mostly, but it currently shares a cacheline with
frequently updated compaction fields such as compact_cached_migrate_pfn[].
During concurrent compaction, isolate_migratepages() reads zone->contiguous
on every pageblock via pageblock_pfn_to_page(), hitting false sharing.

Move contiguous after pageset_batch into a read-mostly cacheline.  This
fills an existing 4-byte hole on 64-bit, keeping sizeof(struct zone)
unchanged.  Update Documentation/mm/physical_memory.rst to match.

On the same 2-socket Intel Xeon 6767P workload (mean of 3 cold boots)
compared against the previous patch:

  fault-huge Amean:  -6.9%
  System CPU:        -7.9%
  Elapsed time:      -6.6%

In perf cycles profile, isolate_migratepages() takes 21.1% of total cycles
before this patch.  This change cuts its cycle count by 16.2%.

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 Documentation/mm/physical_memory.rst | 6 +++---
 include/linux/mmzone.h               | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/Documentation/mm/physical_memory.rst b/Documentation/mm/physical_memory.rst
index 2e67e8b23a99..bf2d15fce89a 100644
--- a/Documentation/mm/physical_memory.rst
+++ b/Documentation/mm/physical_memory.rst
@@ -445,6 +445,9 @@ General
   to decide if the Per-CPU Pagesets return pages to the buddy allocator in page
   free process.
 
+``contiguous``
+  Set to true when the zone is contiguous (in other words, no hole).
+
 ``pageblock_flags``
   The pointer to the flags for the pageblocks in the zone (see
   ``include/linux/pageblock-flags.h`` for flags list). The memory is allocated
@@ -591,9 +594,6 @@ Compaction control
   Set to true when compaction migration scanner and free scanner meet, which
   means the ``PB_compact_skip`` bits should be cleared.
 
-``contiguous``
-  Set to true when the zone is contiguous (in other words, no hole).
-
 Statistics
 ~~~~~~~~~~
 
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..93b17948dd84 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -987,6 +987,8 @@ struct zone {
 	int pageset_high_max;
 	int pageset_batch;
 
+	bool contiguous;
+
 #ifndef CONFIG_SPARSEMEM
 	/*
 	 * Flags for a pageblock_nr_pages block. See pageblock-flags.h.
@@ -1161,8 +1163,6 @@ struct zone {
 	bool			compact_blockskip_flush;
 #endif
 
-	bool			contiguous;
-
 	CACHELINE_PADDING(_pad3_);
 	/* Zone statistics */
 	atomic_long_t		vm_stat[NR_VM_ZONE_STAT_ITEMS];
-- 
2.52.0

