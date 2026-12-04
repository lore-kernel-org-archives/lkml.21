Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367210;
	b=2H8QhciM/LdnVkBTlPlqUKFs3+HtQrR5HXyQBs9+TPBuNJw/pwP8NEOjeUqs4YWrhLLP
	 Wb+WBcsNAkiqTDTQd68fku2LH93nAcq4vHTRYpaLJHLUQNzCdbOtXgk6OaQrCtCy3k0W/
	 d1Skj5nAzBVM3HMOyvkmHj7HKCknDGDHJYeCFKbs0K+a8x8zegstvOlQB1KFIIg+XVJCn
	 7mqlIfd43ubDROOeDymAfaK65JPmUxRAN0EDVaE/EDkmeFS50Sq9YWIgrVSEkvHQJG9L0
	 9AWhtlsrU58aA8z4TqcRt1DR8t7CbU6edu71m1mNIOujwjXDHpJEBa/yKu3tCeLQu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vkSlctgXOXIsUzmJqJ22DIfeObQ+3yK6RQp4l1aEfhE=;
	b=cmANi7lKnoMTeYOYQ7OjR1Qha/2bHA6CNHLsRpAXQKQqFT5eaqzVKBgoS3jTXh1eILHs
	 2hOThyiko7TRQdStpTqALTFBDK9u7vhuQyccMQLuA+zwFdp0bjX4IDxGOgRTl1HjDjcD0
	 vQko/mUOcjNvINliky1xk0sO8lWe3Y0cM88fIz9nvV4PCesetj43qnnPPpOFRcJLswNPv
	 WXa0vp+qM9hObIencuDV6OBE6GJNtg6d5bcerTUCMP/h9b5vouAlRSBOhk+IZatftXQJs
	 beobDV5dbjrlguLVllMEPEv6GmIu+xfczirkij28WnBVxKZY4ZH6GKr1gF7bsSvYcXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsjNUvZk;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB5A606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFB5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hsjNUvZk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796367210; x=1827903210;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vkSlctgXOXIsUzmJqJ22DIfeObQ+3yK6RQp4l1aEfhE=;
  b=hsjNUvZkCn/82vKDQrKp/GQkFSOiQXDO5cAbLl50mcybZQsoyUnRE+fL
   844qwD3VPiOm7unex2VR2J5CtGYhCWiPCGD/gXXE4e9a8OGF7NUzNBhet
   LtuMrx6/yXndHHRX2Q7n71dRRx/lexWjBadX6P6A3AwM1k/pqmKB2j2hi
   Ta5g7AIC/ZfXaVJjW/P/fvxdJRWxhV+O5dJVhMJKiglfBGIyxLo4ctdvy
   uTg4mrJLJuwXHWVRPZwg4t8v9GSd0Dc2eI9CVjh2ZTblk2RaJTRuBrEt1
   G0JcHAKsefiFDDCMS7TCkNcBk8PZd1BKo7v6PFs5yTET1eRb8DyC3FOn4
   w==;
X-CSE-ConnectionGUID: KMfAjXC7RFOqpBFF3DBgsQ==
X-CSE-MsgGUID: /F99XNjdTfaB/BSJkjFDng==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5341203"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5341203"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:53:29 -0800
X-CSE-ConnectionGUID: eMdcY8HbQoSlj5prx5n59A==
X-CSE-MsgGUID: +uUZ4ABfTA6s27+YuyVdfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13917081"
Received: from varungup-desk.iind.intel.com ([10.190.238.71])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:53:27 -0800
From: Arvind Yadav <arvind.yadav@intel.com>
To: dri-devel@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Cc: matthew.brost@intel.com,
	thomas.hellstrom@linux.intel.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	himal.prasad.ghimiray@intel.com
Subject: [PATCH v2 0/2] Fix invalidated inline DMA mappings in GPUSVM
Date: Fri,  4 Dec 2026 12:23:16 +0530
Message-ID: <20261204065318.1785149-1-arvind.yadav@intel.com>
X-Mailer: git-send-email 2.43.0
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

Invalidation during HMM can leave stale inline DMA state. This skips
DMA array allocation and makes the mapper use a DMA address as an
array pointer, causing a KASAN report in the Xe prefetch worker.

  ===================================================================
  BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
  Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
  Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]


Following Matt's suggestion, clear inline DMA state during unmap
instead of adding another retry after HMM.

Prepare Xe first by copying inline entries under notifier_lock for
page-table staging. When an invalidated userptr stages cleared PTEs,
preserve that state in tile_invalidated at commit.

Changes in v2:
- Clear inline DMA state during unmap instead of retrying after HMM
  (Matthew Brost).
- Add the Xe snapshot patch and track cleared PTEs through commit.
- Update the inline DMA helper's lifetime documentation.

Arvind Yadav (2):
  drm/xe: Snapshot inline DMA addresses before staging page tables
  drm/gpusvm: Clear inline DMA mapping state on unmap

 drivers/gpu/drm/drm_gpusvm.c     |  5 ++
 drivers/gpu/drm/xe/xe_pt.c       | 82 ++++++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_pt_types.h |  2 +
 include/drm/drm_gpusvm.h         | 14 +++---
 4 files changed, 89 insertions(+), 14 deletions(-)

-- 
2.43.0

