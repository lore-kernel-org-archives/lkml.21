Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828796;
	b=KS/9nRHydVt20ifEo47UOIXGmLQgr7lpgCEmG4jhWtjAwvxMbusjGFFB3M+RVZ4TAulD
	 EFrOMp08MxFqhDvqE9Q/rvhDgTvUBeMh5Sn1EFmKhQUJWXAK+lLWP82wMki6ebRcKLvzm
	 7KKcgUcwkrPkuDpzNwTVj5s7Hw9wscZo05ISPtYI5e1G4Zk1r58BdJtEZxATmj3f6A9xw
	 u9vXD2kPsoEDkr9S1Oomw9kOnNDfiDKzcO5MrSDmc+a1IoqAWYvKiWEURX8djeCOu7QtX
	 fzLs9PxXdUbPiQy1BoMlcQYLb2H7UpRsUzCRZfVPLs79E2Gbp/JIQGcgA1PK8mpNv9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828796;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=svGT3+pU19AD2+XpDOyXwvEJ6HqwMyHVuRlu7HLVJes=;
	b=cvwgE2T6r/Tz9J7M/+yXUPSms9F2SlvbmJFKbWIwOTI7kYxUTnC3U/sgV/vh2v5GcQyb
	 SwigSChj/Yi6Z+C/4ihApEqa8zVcSsdtaegGzRZk5GkeFJLvrVv9lLjJiJb/BqUbhMl1H
	 ic4ZTnIrioqS20M6b9qq/tTiPXvQYmWXwpbOjm6keoTKTby7bWnkGG+sx4O8kNQxt0faL
	 1M8pI2c+GAxBANNohI9YwM9M7kNY927T2ugy7lu8eaXTgNU3Z+K+z1HNeA9iS3J0C9rfe
	 cjvfXrPXqg4cuJzdaWclUTHonVLNh7PX+lxZaYi9mMCdbeQE1OGnISgq0CntQYRihig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KDua1wCx;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09B4606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:39:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09B4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KDua1wCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798828794; x=1830364794;
  h=date:from:to:cc:subject:message-id;
  bh=svGT3+pU19AD2+XpDOyXwvEJ6HqwMyHVuRlu7HLVJes=;
  b=KDua1wCx/5FckTVGNPmDPU60JuRibUhy6wFuoIYepe8woGsR9QXHXDFz
   hWGJafbTU8yovPLQ6+t2UK+UNUzkOwAH8vzAEEG9RNyFrlYs10/boUewv
   24hGV4syfkO7omJgfzM28fgKMcNncMthyhqnqjPlfCnbtLdGapik6Z1PV
   KV08VvVVDsmTtz3Yv1dBmeKXXVOuJbxYd7JHVKYRkCcNbNAW8tYmUYiY1
   krIEEx0+qhFBHyBQRtiayOdYEtgoq3f1Wk9+3pl8KNPNiScq/kgFJYou8
   AFxKodhcObdGG/sSBbrhoop7WSZAG5ioZU34bQXFXZyHeJTTcFlDm6dK0
   Q==;
X-CSE-ConnectionGUID: TcuPDE5DTzadvwluURFzgQ==
X-CSE-MsgGUID: GahNGriHTPWSSISRejRU7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7543146"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7543146"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 10:39:54 -0800
X-CSE-ConnectionGUID: oEXFjPHmRlyKT7xgU9s6lQ==
X-CSE-MsgGUID: jFA9pdqVRGuVYi2tRm1nyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12659993"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 10:39:52 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjhXZ-0000000010F-30zO;
	Fri, 01 Jan 2027 18:39:49 +0000
Date: Fri, 01 Jan 2027 19:38:58 +0100
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@fnnas.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Nilay Shroff <nilay@linux.ibm.com>,
 Ming Lei <ming.lei@redhat.com>, Hannes Reinecke <hare@suse.de>
Subject: block/blk-mq-debugfs.c:615:1-20: debugfs_create_files()
 asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or
 __must_hold_shared(&q->debugfs_mutex)
Message-ID: <20270101193816.EGfgiQFd-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 65d466b6298470ce21ab21ebfdb51309d515737d blk-mq-debugfs: warn about possible deadlock
date:   11 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101193816.EGfgiQFd-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 65d466b62984 ("blk-mq-debugfs: warn about possible deadlock")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101193816.EGfgiQFd-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> block/blk-mq-debugfs.c:615:1-20: debugfs_create_files() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex)
   block/blk-mq-debugfs.c:717:1-20: blk_mq_debugfs_register_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:736:1-20: blk_mq_debugfs_unregister_sched() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:776:1-20: blk_mq_debugfs_register_rq_qos() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:793:1-20: blk_mq_debugfs_register_sched_hctx() asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or __must_hold_shared(&q->debugfs_mutex); check prototype
   block/blk-mq-debugfs.c:814:1-20: blk_mq_debugfs_unregister_sched_hctx() asserts &hctx->queue->debugfs_mutex is held but lacks __must_hold(&hctx->queue->debugfs_mutex) or __must_hold_shared(&hctx->queue->debugfs_mutex); check prototype

vim +615 block/blk-mq-debugfs.c

   610	
   611	static void debugfs_create_files(struct request_queue *q, struct dentry *parent,
   612					 void *data,
   613					 const struct blk_mq_debugfs_attr *attr)
   614	{
 > 615		lockdep_assert_held(&q->debugfs_mutex);
   616		/*
   617		 * Creating new debugfs entries with queue freezed has the risk of
   618		 * deadlock.
   619		 */
   620		WARN_ON_ONCE(q->mq_freeze_depth != 0);
   621		/*
   622		 * debugfs_mutex should not be nested under other locks that can be
   623		 * grabbed while queue is frozen.
   624		 */
   625		lockdep_assert_not_held(&q->elevator_lock);
   626		lockdep_assert_not_held(&q->rq_qos_mutex);
   627	
   628		if (IS_ERR_OR_NULL(parent))
   629			return;
   630	
   631		for (; attr->name; attr++)
   632			debugfs_create_file_aux(attr->name, attr->mode, parent,
   633					    (void *)attr, data, &blk_mq_debugfs_fops);
   634	}
   635	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
