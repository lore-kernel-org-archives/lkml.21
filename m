Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285094;
	b=P4pF3VnFReb6vQQf9l68DYAKF5WymxVYWxEqstgW8oD1I602iXW7DJzJgq2c23SwjJD7
	 nGBUfzX8kO8b3+OeKM5EyC0P9h1kldlYMhBVogycNwr2dqMiE8JlCilHZI46N0WspiwE4
	 dYibK37EYWoM/mjcyxzq3KEql3QWOBejEguXLDfnyL96X7ciMVoM3HDLch3y5Q8lxTSfP
	 fHdzxbarPGJKAhCb8UIGMxWeWJMLwHd6QtYMWArBszPiAfvnjXfx7dUIKKxSNzYJVcGLH
	 3OLXFpxAZxBEey0vewP1U7nAX9x7IK0uEXopYpK2tJMGq9ZtN7bebzkmU10aJwkXM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285094;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NBzEx98HX1kUp1rYFj7WO2g2/vwZv3TLdrFE04Fm5jI=;
	b=k5NfkOJ5ch10Eay6jMdYMnyfZ1TYXgUl3M+ofBk9OamrockjV3EPsmc9PI6BRycDLcFq
	 VkdX9juVMhi8viuCbtVJP84WiFRtQND/dcYTELAY+YvTSCj29XDFb3OhKx95TnACTs3vi
	 6L0mVQHZGOfnqVoQ6HtFT07Ga9LwKzb3MDx87eqG1CPqOO+tlS1UQG4AfNCD32hHjcw2p
	 6z/thU5kMF0oi/+aLaUt4ScdD3rs0CViO/A/OoG/OiO3lwdJWsAtz4UUnzSEcLqKh+N28
	 7UrDFA6nPCvR2VsKl32MAMbhDVyI0T372e43GiGj/2YUt9IRs56mTMsc2PH6t1J33WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="DBi9L6/D";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CC8606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CC8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBi9L6/D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796285094; x=1827821094;
  h=date:from:to:cc:subject:message-id;
  bh=NBzEx98HX1kUp1rYFj7WO2g2/vwZv3TLdrFE04Fm5jI=;
  b=DBi9L6/DTX62wCiHb1Y8cRidJPwvgD+jZSN80JY7zjyO2Woz8MaaVWTA
   8R/TnGdYwQLMzvX8VZw7JbDwdlexZ1wwqDwgA0NvVKe5Cudt851mDkgCi
   eCMajZIcGaoDSHKLeYiinZW4CfF/LbRpO24R1vtwr5Zs1i8vZ7AmC1+9R
   to1g2/AlUKoMt2t1tqztCp/GPY3QgnxDvTbYAOMyV5ii1Kh80Hg80x3t2
   bWhBlL1tc/Fe170Rey9Gg+t4qNCv/DFgJ5gDPYxTdfLeFZTx1Eb58QzEJ
   0kyAuSpwXwDP49XlJyuRUDfOYx+KssQMPpN/Fkr9tQCDiMRL9HrNgGjPY
   g==;
X-CSE-ConnectionGUID: RVM+WbX7SN61fiU/JsWthA==
X-CSE-MsgGUID: tsXaRl1HQjq5XtoD1BxCrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5120917"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5120917"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:04:54 -0800
X-CSE-ConnectionGUID: B9KY449NT26l1u7Sll78PQ==
X-CSE-MsgGUID: ZzANWcEjQ0mSLJBbLd53sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14307744"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 00:04:52 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1o9-000000003d2-3czk;
	Thu, 03 Dec 2026 08:04:49 +0000
Date: Thu, 03 Dec 2026 09:04:30 +0100
From: kernel test robot <lkp@intel.com>
To: Marco Elver <elver@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>
Subject: lib/test_context-analysis.c:470:17: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203085455.zwCr6oYf-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: d3febf16dee28a74b01ba43195ee4965edb6208f locking/local_lock: Support Clang's context analysis
date:   11 months ago
config: x86_64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203085455.zwCr6oYf-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203085455.zwCr6oYf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d3febf16dee2 ("locking/local_lock: Support Clang's context analysis")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203085455.zwCr6oYf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/test_context-analysis.c:148:1: sparse: sparse: undefined identifier '__cond_acquire'
   lib/test_context-analysis.c:83:1: sparse: sparse: context imbalance in 'test_raw_spinlock_trylock' - wrong count at exit
   lib/test_context-analysis.c:83:1: sparse: sparse: context imbalance in 'test_raw_spinlock_guard' - wrong count at exit
   lib/test_context-analysis.c:90:20: sparse: sparse: context imbalance in 'test_raw_spinlock_trylock_extra' - wrong count at exit
   lib/test_context-analysis.c:107:1: sparse: sparse: context imbalance in 'test_spinlock_trylock' - wrong count at exit
   lib/test_context-analysis.c:107:1: sparse: sparse: context imbalance in 'test_spinlock_guard' - wrong count at exit
   lib/test_context-analysis.c:114:20: sparse: sparse: context imbalance in 'test_spinlock_trylock_extra' - wrong count at exit
   lib/test_context-analysis.c:131:1: sparse: sparse: context imbalance in 'test_write_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:148:1: sparse: sparse: context imbalance in 'test_read_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:191:9: sparse: sparse: context imbalance in 'test_mutex_trylock' - wrong count at exit
   lib/test_context-analysis.c:203:20: sparse: sparse: context imbalance in 'test_mutex_guard' - wrong count at exit
   lib/test_context-analysis.c:209:20: sparse: sparse: context imbalance in 'test_mutex_cond_guard' - wrong count at exit
   lib/test_context-analysis.c: note: in included file:
   include/linux/seqlock.h:1255:28: sparse: sparse: context imbalance in 'test_seqlock_scoped' - unexpected unlock
   lib/test_context-analysis.c:315:20: sparse: sparse: context imbalance in 'test_rwsem_guard' - wrong count at exit
   lib/test_context-analysis.c:321:20: sparse: sparse: context imbalance in 'test_rwsem_cond_guard' - wrong count at exit
   lib/test_context-analysis.c: note: in included file:
   include/linux/rcupdate.h:908:9: sparse: sparse: context imbalance in 'test_rcu_guard' - unexpected unlock
   lib/test_context-analysis.c:457:20: sparse: sparse: context imbalance in 'test_srcu_guard' - wrong count at exit
>> lib/test_context-analysis.c:470:17: sparse: sparse: Initializer entry defined twice
   lib/test_context-analysis.c:470:17: sparse:   also defined here
   lib/test_context-analysis.c:500:20: sparse: sparse: context imbalance in 'test_local_lock_guard' - wrong count at exit
   lib/test_context-analysis.c:514:17: sparse: sparse: Initializer entry defined twice
   lib/test_context-analysis.c:514:17: sparse:   also defined here
   lib/test_context-analysis.c:530:17: sparse: sparse: context imbalance in 'test_local_trylock' - unexpected unlock

vim +470 lib/test_context-analysis.c

   468	
   469	static DEFINE_PER_CPU(struct test_local_lock_data, test_local_lock_data) = {
 > 470		.lock = INIT_LOCAL_LOCK(lock),
   471	};
   472	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
