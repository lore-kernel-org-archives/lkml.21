Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725433;
	b=4ZU04bC8IrIqw5t5zJY/EJXXMkilfn47XaPGLcKe12slD4H2IkCo9EMGx1u+PQoL40mD
	 nCB846OGGM8Kckd7J//s/QmGmmPROpyeBTfSZFGtj1e5S8iLwGq+2qyUqFShtFlSSH8ba
	 tlzUzcyYENbON6eWRdczdv74mZjN8CJ10txx5g2xQgdIpsTDrzjxoEcVhln1UeI/OhKB8
	 0dvodl/Ytn4NuHDaAIpgUFEhCkUMi3DQ5Lhnx47adyPVBP/UyeQPo6SziKd3Ri+3xhzYG
	 yiowwVXmsgH/xfRbo88P1OHIcrOx7wRpGPzf1HB/+wuC5nVLepd4ZRTkCgWQVFfJlIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725433;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6PaWQxysyt//i7tx2GI5JFKq/wJZRixCK0suz0ARWqQ=;
	b=qb1SfcdJG9Q/gzEDsnoqi164t6XkKI36+Y/SiGb2AWgW0SlyIhxBxbyueBz5g+KaAXlr
	 N1gxaUHdzgTcub3ziPlJT3PMtoabXtFMNw2zv4P5d7pAhjKHs2rlluVt7RkYmSbzHkmUN
	 1DaxjV3ZHKx2afq7z2Ff5VSzZFEgxH6rPaWX9BIVgnOCXv2s1+fr/3jhJmvZKh2lSmEJB
	 aWBpCBd+esTbDs9HEYMVMi5xH5dRMOMvHvhXIAb5Z1Ssjy6w1UXGi2yW2zMTVtV7olr6+
	 yj1A9LjJPsaFh3COuDONK4poFVV1teawCV+Wm/BzNTqe3zlxCbp18GlYScqAVfgVC0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9gpx5fa;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8B9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y9gpx5fa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798725433; x=1830261433;
  h=date:from:to:cc:subject:message-id;
  bh=EzRQUyzfXXoDJIql22GUredfQKr2YYf8DBkHvcFP76k=;
  b=Y9gpx5faoZQhOHZesBabwLNtBwTrjJgMbl/sCxU+B1EtzCjjBRao5jOl
   EIKkE++v92Sy7YHd+yBtkYO3ixuvBMuxYZ6dc9a4p/VsArZbDZ+hAv9o5
   IssnXAHUyt6GjA66bwTOUJm3WJAbpwmfpFq0RkomILPQBSnvfjQZjo+oR
   MNLnuOzpsQBZIvcnRZ1aQ/AeQgi2ucwvZNaw9dsR7Cj0HZDjCxt8qPYkE
   NYi5k709WfPUSavT9fzv9nUBqTvfP6GR/gUcjOkRubOeu6DB9TzNKB8kN
   Pv4SZ4VibAWubG0JFbVYTGnjgPig30dOpL2Yuyutsjv0fNpQyuHVIRpX6
   w==;
X-CSE-ConnectionGUID: QEL0JalTTGmKRawBBD01XQ==
X-CSE-MsgGUID: z8GXfN1RSIWZ7mtpB/LkVA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="1279200"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="1279200"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 05:57:13 -0800
X-CSE-ConnectionGUID: 1DWQMHgHQZCCT7teggpDcg==
X-CSE-MsgGUID: waxIg8XmQ+O57XVXvwbcJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="22648651"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 31 Dec 2026 05:57:11 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjGeS-000000000Sv-1fxB;
	Thu, 31 Dec 2026 13:57:08 +0000
Date: Thu, 31 Dec 2026 14:57:03 +0100
From: kernel test robot <lkp@intel.com>
To: Yu Kuai <yukuai@fnnas.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>, Nilay Shroff <nilay@linux.ibm.com>,
 Ming Lei <ming.lei@redhat.com>, Hannes Reinecke <hare@suse.de>
Subject: block/blk-mq-debugfs.c:615:1-20: debugfs_create_files()
 asserts &q->debugfs_mutex is held but lacks __must_hold(&q->debugfs_mutex) or
 __must_hold_shared(&q->debugfs_mutex)
Message-ID: <20261231145431.aQf1qg6G-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 65d466b6298470ce21ab21ebfdb51309d515737d blk-mq-debugfs: warn about possible deadlock
date:   11 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231145431.aQf1qg6G-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 65d466b62984 ("blk-mq-debugfs: warn about possible deadlock")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231145431.aQf1qg6G-lkp@intel.com/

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
