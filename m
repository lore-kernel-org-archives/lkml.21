Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890493;
	b=BL69RV5Fd+RSBDAGgXNSEb3++BkkvfeT2RFvIiUFa9AbRBR4xIMdulL7WYMaoaKdBDWR
	 pOoD4l6TkJpCQd63Mhtsrg2P0UCYh2CHInIsDjL1a9lppE4OCbSCGBbn0g7xxi92EBOiG
	 QZxbKfNKXUnx+48qwoqiZfwyir4Rrwpc9XvKqadXIhjdSaNwKmZO4f0VwwaVNlGuCXTOq
	 I8heKjpxMaMtXGG0gcPK85jzS+cFr6GjqPKSOEfB7naiOyVEst7U8HiD3ev9p1Qj8o2C4
	 RNGevlrol+804BH1bZVmLVoaNKSiuUQ6EkYYGzcF9qO7bbl/tFZm60Ung8z7ryL31lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890493;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zS2WbanSxlVh578q5NUeeoPFTKmfoIuf5RMrtie+3pQ=;
	b=Nzm3b7fgnsHpbTkS8y7n9rLbbH0SFP0CQJ2tBj+Y+XvNwYrJ0h6LQpKDanRdrCGL2mrz
	 L1SzgKNfo0u6M6eMOb6Q9fFrEjZt2JSDc2NEi/O5//5Azbi/l0pi5uD4oltffJcHzETga
	 x34dxfmfsACo/yahiq5Iqkqvr9ACHRDwaasZ3hzO7j1LmRQ2HMxSQ3MC0I9McVm3kmDEO
	 7huUJnTgU1pFufxpAqJQD5YTTjWDReMzBzBu0mJyzUbJogfMSntK5GUtPijChhUxqyBul
	 i7S0p+gALMu0t31inOvR4mobvPRWf0DpNX5AtqXTig38/y2aEOwA/UnvRdKCSIFDXVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaoFIufS;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CDF3606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CDF3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaoFIufS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798890492; x=1830426492;
  h=date:from:to:cc:subject:message-id;
  bh=J+ihzzJZN/RMN5EgyCSs+hiNNCjx8G6WYCnG/Tjej/w=;
  b=UaoFIufSDrLnCLx7unGM50/iANH5HEAdg8gaed7akypEFUtwMcBjX067
   gyWz+X1HsXXu68b7VkmQre9ytI77CI+xPR052Djyej7DsFeINJi/4abdg
   Ouk4XGlTzLL3wL55bmvrLVVbsAzqjFAdsn41hpj3YMzIynz4K/EETYB3P
   eyFkWvXN5Q7q9GLMjvGFgXYT8x8FFTodD32PKfe3J9BLYfCUVSgIZrFHn
   xxyY7tysRD+j/N/z4rgDh1Q5EqmgaC0CwcNZLiKpFBa5sJwsRApcQ8CGS
   sbX053P6o26vqLz0n5/Fbd/e/lkS8RFpkAj4wK5jETyJ6F1ybFxK4q74f
   g==;
X-CSE-ConnectionGUID: OmLRqAH1Q4+/QjRyqpLKHQ==
X-CSE-MsgGUID: mKwVl3e8TVm3LKOq4DI78g==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2453420"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="2453420"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 03:48:11 -0800
X-CSE-ConnectionGUID: Oeb1NgX3SkuwRp/hXWWvxw==
X-CSE-MsgGUID: trMkEfH6R8K+iRenfIt6cA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21257782"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 02 Jan 2027 03:48:10 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjxah-000000001G7-2TDs;
	Sat, 02 Jan 2027 11:48:07 +0000
Date: Sat, 02 Jan 2027 12:47:36 +0100
From: kernel test robot <lkp@intel.com>
To: Marco Elver <elver@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>
Subject: lib/test_context-analysis.c:192:1-20: test_mutex_assert()
 asserts &d->mtx is held but lacks __must_hold(&d->mtx) or
 __must_hold_shared(&d->mtx)
Message-ID: <20270102124103.3OVSnYoB-lkp@intel.com>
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
commit: 370f0a345a70fe36d0185abf87c7ee8e70572e06 locking/mutex: Support Clang's context analysis
date:   12 months ago
config: s390-randconfig-r2101-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102124103.3OVSnYoB-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 370f0a345a70 ("locking/mutex: Support Clang's context analysis")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102124103.3OVSnYoB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> lib/test_context-analysis.c:192:1-20: test_mutex_assert() asserts &d->mtx is held but lacks __must_hold(&d->mtx) or __must_hold_shared(&d->mtx)

vim +192 lib/test_context-analysis.c

   189	
   190	static void __used test_mutex_assert(struct test_mutex_data *d)
   191	{
 > 192		lockdep_assert_held(&d->mtx);
   193		d->counter++;
   194	}
   195	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
