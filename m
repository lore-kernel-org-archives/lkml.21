Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563262;
	b=STWC+KnyPg3bFLjm8/BB6pQP7hMGv+SJnpQtNUKSxc1dK7KQF0cHT21CPIwg5gJAV4Sc
	 LlwUjCW6KKuQQoE6xY6+ylyqhVeLHiuVCBKjK2W90/ZPfy8DU+mcG9nSLeGJjGkBy455z
	 iQyeuXd/oYfBTpTJA42rz2sKfG9qrBrvG5LuFsTJEwRvgGppBZoGhjL8jL7KL1PyA/4Ve
	 C7SdXUQqqmqV0es0rE+nDxAjnNxjwVIH57LqxiC4e2puqEabIlxzWhCdfyVbKVf60v53K
	 6+S1hHEX9EwxfVcPisY0K7zCPKmPThCGJrdGhbWwwGHUoPKGBZVWsHw0Zk8b8AzMWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=QzIIHQSUwDAxK56vVCPRJaSmUl5ApAaw68r0zXxrO6c=;
	b=n5CH1oTviQg3k/g9Gag4qno563IZEvA/wXvNGqDDbiMXMTAyc/wA9cQFV0knb2PsW+h9
	 ub9JWGFEwpItC6ADQwDtqWSgWSwynqTcKBtV/TEKkcDiqTp2WhK0vHJAFr4NgEZO5v9AD
	 uBXwI11FbzOOBlqwyKPCbICPr0IUKu2a4eFt79MAjdKFVWC2oQAGaZcbgT0JzY7hnkWHj
	 1OI+VAqbYR57kKQSHFL5K69Lye83R7bgZVqNfNJsNjfl6p1bZxZ+i9V91HxNTEZoFWRX1
	 VqXK/SkcHuE6yxB7MeV0D5vc6h3pYvgyrVKbpUe2B82tg51qnMPhu02DmUhSQZsYJog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YUYaSHve;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4A0606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:54:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4A0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=YUYaSHve
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=QzIIHQSUwDAxK56vVCPRJaSmUl5ApAaw68r0zXxrO6c=;
  b=YUYaSHver3uGraAHeFN0a9mj2KbxBHPect9XBE/reIQ8cwdPJAsdG+Hl
   vo9z7txDxhT8EefW1qyx09R1/BfVSNBBlKx82PoVxyqjsI7UB9JS3Eo9q
   CbwsKSOORNDj04Eakdf60XshmBvGrZIfPz6bIiYLCjgT6mqc9c6ksh9OW
   k=;
X-CSE-ConnectionGUID: SMvss+4tQ4qqDXX6GvYf7w==
X-CSE-MsgGUID: i2NBWTAeSB+txB2JrQC/1w==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,134,1794870000"; 
   d="scan'208";a="312197622"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 17:54:13 +0100
Date: Tue, 29 Dec 2026 17:54:13 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>, 
    Matthew Brost <matthew.brost@intel.com>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20: xe_ttm_vram_retry_queued_pages()
 asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or
 __must_hold_shared(&mgr->lock) (fwd)
Message-ID: <aeed19b4-cae0-8a6b-fc3c-50541af1ea9@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 16:15:04 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20:
    xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks
    __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: Matthew Brost <matthew.brost@intel.com>
CC: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 7737f819e9f1a0cbd653e1a58bda4be18e0306b8 drm/xe/vram: Add VRAM page offline fault handler
date:   4 months ago
:::::: branch date: 21 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229160656.plK5xWXo-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7737f819e9f1 ("drm/xe/vram: Add VRAM page offline fault handler")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229160656.plK5xWXo-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:232:1-20: xe_ttm_vram_retry_queued_pages() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)
>> drivers/gpu/drm/xe/xe_ttm_vram_mgr.c:682:1-20: xe_ttm_vram_page_already_processed() asserts &mgr->lock is held but lacks __must_hold(&mgr->lock) or __must_hold_shared(&mgr->lock)

vim +232 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c

afc588a89015f55 Tejas Upadhyay 2026-09-03  216
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  217  /*
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  218   * Retry pending page-offline reservations.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  219   *
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  220   * A reservation can fail because the blocks backing the bad page are still
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  221   * allocated: either the owning BO could not be purged, or the purge was
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  222   * pipelined and TTM handed the resource to a ghost object which frees it
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  223   * only once the move fences signal. Rather than giving up, entries stay on
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  224   * @queued_pages and are retried here every time VRAM blocks come back.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  225   *
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  226   * Called with @mgr->lock held.
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  227   */
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  228  static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  229  {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  230  	struct xe_ttm_vram_offline_resource *pos, *n;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  231
7737f819e9f1a0c Tejas Upadhyay 2026-09-03 @232  	lockdep_assert_held(&mgr->lock);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  233
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  234  	list_for_each_entry_safe(pos, n, &mgr->queued_pages, queued_link) {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  235  		if (xe_ttm_vram_buddy_alloc(mgr, pos->addr, pos->addr + PAGE_SIZE,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  236  					    PAGE_SIZE, PAGE_SIZE, &pos->blocks,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  237  					    GPU_BUDDY_RANGE_ALLOCATION, NULL,
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  238  					    &pos->used_visible_size)) {
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  239  			pos->status = XE_PAGE_RESERVE_FAIL;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  240  			continue;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  241  		}
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  242  		--mgr->n_queued_pages;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  243  		list_del_rcu(&pos->queued_link);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  244  		++mgr->n_offlined_pages;
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  245  		list_add_rcu(&pos->offlined_link, &mgr->offlined_pages);
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  246  	}
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  247  }
7737f819e9f1a0c Tejas Upadhyay 2026-09-03  248

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
