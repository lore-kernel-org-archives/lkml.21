Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907593;
	b=eF01ZEdXNhuH5UdrfcC1u6iWJ3xN7naKfSQqgIzZPJ4kr/Bhw7548OFenU0+aD0PRKLj
	 64/5i8tWC+HxKPPcTLwk85JYBVTWaf8B56KAD6VZ6qqUuqPxaN1lxTtw2Hlk0OG0D5BdU
	 G5/J5M957WvYEMW6hDdGVQIyVbKKlkg++t635AgNj97MVjqtykBWZy5Kvt/1MfTaNAddd
	 VldJBSvAC6PF4X8s+DfTgkGhpLT+RMfzQYGFZbtD0skZzWDQgSMPt6GtiJyCK3OFnP8RK
	 MynoRuiQMr9r1HY3myFLGKd2nlfgvcQDsdGpL3itiuft8v7EJiZVvIbwk4MJg1ec1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907593;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0qsk/6V44MdxwUJzhCKv2s3bXSmRgbcY6B3mjXnVWjY=;
	b=aD7nhBqZD7Zh5WwDra8KOYDpLoC6/cJPm3Oo5ZP4MMJq9hJMPfz++8x8eceDE1rUKqZs
	 7efD0gFegOetngRI7G9UW99KL4O8S6jJgKvZs/Wpl0aGmIg0+K25XGPDQT8AZ0aYdMzmJ
	 F6FiQJ53ZgIjJLa/1oGsH6Xyja8yIYQUuh7wQU4ybMNNNyGJuyKKn9K/gIpNm96+zxbaS
	 kMVv/OKRzmOuWwRalpTyg78vCNlK8dcPQN0OE1Oif+FAJ8WnvzpBXKGVGI/bp8sZP4X7H
	 CF+mmCh9Zi/H9yMGqUfQGfvaoZCQx4wLFLBSBrVp2e9n1+Jn9Q8HxYchuRN2ArvUm6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OOxfLwfI;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D071606A337;
	Tue, 22 Dec 2026 02:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D071606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OOxfLwfI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907594; x=1829443594;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0qsk/6V44MdxwUJzhCKv2s3bXSmRgbcY6B3mjXnVWjY=;
  b=OOxfLwfIMKCJ/Un4X/8Thz153EgOCSIWaaFb/Un6ULgB93FKbqC4HvHF
   f33u0Lv5NqH2FbEv3CB7OeIIabLdkdXeCHtZvs57nmC/pIoNhqqcxt/Og
   odOvQEs2Y+Xr/WWWhktXSI4+ji9oibnUfm50wpOC+AemjCRkUkY3Aayt8
   nM4Bsckcmr1H600dE5O7NYfUld2BtGAe5Njk0L7xfoCPEHGB0Z3JKM5lL
   l2fdkBOhlYWbO11pxQmhfu1rc5Anff8CeMly6xuLikDxznE0jbL7or1om
   +i+1ByzrVtAnX9cO6yFcjBYaTg+lwGRolKJTJu5noUaygAoTouyHHUhVw
   A==;
X-CSE-ConnectionGUID: mQ4UPUcvS+iAMNNV0texnA==
X-CSE-MsgGUID: 7Mw3TFacTom5BhWn9K1fCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981028"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981028"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:33 -0800
X-CSE-ConnectionGUID: lS4DgzDUROKH5WrWDXCpGQ==
X-CSE-MsgGUID: vhlENOkAQmGBbXKc37iZCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816334"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:29 -0800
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
Subject: [PATCH 1/2] mm/compaction: defer update_cached_migrate() in isolate_migratepages()
Date: Tue, 22 Dec 2026 10:39:31 +0800
Message-ID: <20261222023932.2685672-2-wangyang.guo@intel.com>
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

During concurrent direct compaction, isolate_migratepages() scans runs of
unsuitable pageblocks and calls update_cached_migrate() on every
iteration.  Repeatedly updating zone->compact_cached_migrate_pfn[] across
concurrent threads bounces its cacheline across CPUs.

Because block_end_pfn advances monotonically and update_cached_migrate()
only moves the cached pfn forward, defer the update in a local variable
and flush it before cond_resched(), before isolating a block, or when
exiting the loop.

Tested on a 2-socket Intel Xeon 6767P (128 CPUs/node, ~125 GiB/node),
mean of 3 cold boots.  Each boot fragments Node 1 with fio (32 threads,
numactl --cpunodebind=1 --membind=1, ~934k 128 KiB files) +
drop_caches=1, then runs 64-thread MMTests thpchallenge (numactl
--cpunodebind=1, defrag=always, 150 GiB THPs):

  fault-huge Amean:  -79.6%
  System CPU:        -82.4%
  Elapsed time:      -74.9%

In perf cycles profile, isolate_migratepages() takes 88.1% of total cycles
before this patch.  This change cuts its cycle count by 95.8%.

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 mm/compaction.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..64edaf34ba4c 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2093,6 +2093,7 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 	unsigned long block_start_pfn;
 	unsigned long block_end_pfn;
 	unsigned long low_pfn;
+	unsigned long cached_pfn = 0;
 	struct page *page;
 	const isolate_mode_t isolate_mode =
 		(sysctl_compact_unevictable_allowed ? ISOLATE_UNEVICTABLE : 0) |
@@ -2134,8 +2135,13 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		 * many pageblocks unsuitable, so periodically check if we
 		 * need to schedule.
 		 */
-		if (!(low_pfn % (COMPACT_CLUSTER_MAX * pageblock_nr_pages)))
+		if (!(low_pfn % (COMPACT_CLUSTER_MAX * pageblock_nr_pages))) {
+			if (cached_pfn) {
+				update_cached_migrate(cc, cached_pfn);
+				cached_pfn = 0;
+			}
 			cond_resched();
+		}
 
 		page = pageblock_pfn_to_page(block_start_pfn,
 						block_end_pfn, cc->zone);
@@ -2169,10 +2175,15 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		 * unsuitable and the compaction scanners fail to meet.
 		 */
 		if (!suitable_migration_source(cc, page)) {
-			update_cached_migrate(cc, block_end_pfn);
+			cached_pfn = block_end_pfn;
 			continue;
 		}
 
+		if (cached_pfn) {
+			update_cached_migrate(cc, cached_pfn);
+			cached_pfn = 0;
+		}
+
 		/* Perform the isolation */
 		if (isolate_migratepages_block(cc, low_pfn, block_end_pfn,
 						isolate_mode))
@@ -2186,6 +2197,9 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		break;
 	}
 
+	if (cached_pfn)
+		update_cached_migrate(cc, cached_pfn);
+
 	return cc->nr_migratepages ? ISOLATE_SUCCESS : ISOLATE_NONE;
 }
 
-- 
2.52.0

