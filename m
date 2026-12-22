Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907590;
	b=H8gzIaGFcjSgeS8kKIdhBzHFe7cO1A1mxx0hRwNxshqipa7U58mBWPswlyR/o0yionOT
	 jykv4UYD81HMWq8iN+1J381KVayjqRXldW8PhmfXA8oVUXafyz+0x3XtfCOqtIXJRvRk1
	 2rrGNusKMRwoiZ1gT9jYbbeOnRdkWLXWGruZ0nneKJ41MV+RnwaIovpdjk/au2SMG8m9v
	 x2w4CgEOkJ9rTCUlgS+C3DNTZsFs3dVz4F+UkfNKx0F4b0Kh6csdBi10S2ZLNNwg44P2Y
	 3bnw2sALmc2daadLr2ClW82b892U6sJ0VtxYsSvQgM+F+FM/PjPFMuseOir/goEagTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907590;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Roz4mljNDReKrKpifRgSgspBP3QQjTwtlMTxee+1PZQ=;
	b=lhwsezZaviExaEM8NHaRrxVLw5RK7MiwjtRWLGgWnW23qcRr5DrWyVy1XfbLI8DwutIx
	 hg/eI0xd1/2iwHZO8TViFx2ibFc7e6Eqp/PPUNFxWlsR4EkfIBAfod2ZF+INPBpGDYs1S
	 Foce4ZBDlZS+sKBEpb1cZQkcmXEUTIeR4YVAJg0AEfuWL6eHhRLzwosYKngzTgG3lG+OC
	 /hyPk5/BywB2kx2Pe25x+52DgV5yNcErm08R1dx1FUQ/dYrIc/m/U2bXubqN144slQk29
	 KcMWRl+lpxaY1JVFx08Mt2NaLPyk35oJ6wwyka8RRwiPPAEnWHgEn/DvXeQheh23GIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fkfn0K2k;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369FC606A333;
	Tue, 22 Dec 2026 02:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 369FC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Fkfn0K2k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907591; x=1829443591;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Roz4mljNDReKrKpifRgSgspBP3QQjTwtlMTxee+1PZQ=;
  b=Fkfn0K2kaaxcBCG6Snz5LTpgTnvYTgu0e1WTVt8EGBfdNj3AWolNKKAI
   V5bOxgIUacLfeIsIjOeCWc6Qg2ARI5zs1O3oWD6w6FPPRqeMeIqz4Moqw
   QN9WNk3yXnkwg2gUhFES5Cf9HXgULyl0J6R1AagQKqngTFM85YViYcgqt
   mU/nz+ZbKhAqoGCyipqz25Ah2RItadglijSBdkqQUoQOCIX2FdbJc1Us0
   nM/ocYELOw8dhtR41O/yVSD3kWIDRQrtSttgpcutMkP9nMXYKV31YPAb/
   qHfyj+NcYEgUWeAa1SkcH5jcbkjamzn4n5jDV+AeXrHrE67AvcR+cEVrI
   A==;
X-CSE-ConnectionGUID: o1JzjDBjS1eoLcQuGzVMuw==
X-CSE-MsgGUID: m70+ymuMTF+pMPPLTDYY+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981015"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981015"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:29 -0800
X-CSE-ConnectionGUID: fqAYafWmSx+TkkBHYftBfg==
X-CSE-MsgGUID: jnJ8I8axQt25C0VoTvcV/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816329"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:25 -0800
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
Subject: [PATCH 0/2] mm/compaction: reduce zone cacheline contention
Date: Tue, 22 Dec 2026 10:39:30 +0800
Message-ID: <20261222023932.2685672-1-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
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

Under concurrent direct compaction, isolate_migratepages() triggers heavy
cacheline contention on struct zone's compaction cacheline.  Threads
scanning runs of unsuitable pageblocks repeatedly write to
zone->compact_cached_migrate_pfn[], bouncing that cacheline across CPUs,
and also read read-mostly zone->contiguous from the same cacheline on
every pageblock.

This series addresses both issues:

1. Defer update_cached_migrate() in isolate_migratepages() using a local
   variable, flushing before cond_resched(), before isolating a block, or
   on loop exit.
2. Move zone->contiguous into a read-mostly cacheline, filling an existing
   4-byte hole on 64-bit without changing sizeof(struct zone).

Tested on a 2-socket Intel Xeon 6767P (128 CPUs/node, ~125 GiB/node),
mean of 3 cold boots running 64-thread MMTests thpchallenge after
fragmenting Node 1 (details in patch 1).  Combined results vs v7.4-rc5:

  fault-huge Amean:  -81.0%
  System CPU:        -83.8%
  Elapsed time:      -76.5%

In perf cycles profile, isolate_migratepages() takes 88.1% of total cycles
before this series.  Together, these patches cut its cycle count by 96.5%.

Wangyang Guo (2):
  mm/compaction: defer update_cached_migrate() in isolate_migratepages()
  mm: move zone->contiguous out of compaction cacheline

 Documentation/mm/physical_memory.rst |  6 +++---
 include/linux/mmzone.h               |  4 ++--
 mm/compaction.c                      | 18 ++++++++++++++++--
 3 files changed, 21 insertions(+), 7 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.1
