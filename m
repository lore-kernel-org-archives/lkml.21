Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902460;
	b=w8VldIfsfA34kBCIPIy8asOXioh7ANywxkjDu1HQaJsdqr13/1uMlXoZnQDb3qrad0kS
	 YxNWDZnoc90VifJmBv9n59p4VPtqbOckIrUfvk9i2+Kw9lQxOyWsiy73kucokTbDV+12j
	 Y9imk+m71lppLLrnrRCnqsp8m7BYngcHLVaNk2PJkpreJgmiMELDC7LSYQHqhkjBNatVl
	 /1VJe2BhlvrYLw8lxhlj0LUW5+CtMB2bgdOLvYDafsHzZWobylT4xFzS4ayK8HsRzvlzo
	 APfb6gYONVDCF1CdiLUUtiwNiYzdcZVsGOMoJDxlQh6Np5hgpNUlj1p+orf3EyG5PCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902460;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=y4NxwmrFSdLTxNj8RWW7YTyXCb9S8ZEgYqWl5ilzXxY=;
	b=sw2C2PKSi8u45e8ZiTR+M9y1BJC/UOCQxEVm642pLjZMyoh5JC3G0MDxNV4ZfLaAXlfo
	 +ia1DvfvITANTjPZYagLkdRBI5+YVWxIK9CULxqaNn69uU2nVC9dJ7u71OebGkQ8+ljzX
	 pM0bFn3ULfZibxLmED7alYeYCyZHITjGfV3GBjC1i3kZ04x/5BcXjg7o+WhyIPKmVt6gD
	 2C/HsiSqMxTKGWhyOKjEftE7Lc+fRPTxIXevuWrHiHxdfPY2fw1TqREEWM31+Iu9dkkap
	 IIMDwilC6Q7g7K+40m+htpdtT4EroyxNbn2bW7R2PP2m5X21xGkglITq0g+ymgL9iYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKWCw3Pu;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE257606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE257606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bKWCw3Pu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797902460; x=1829438460;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=y4NxwmrFSdLTxNj8RWW7YTyXCb9S8ZEgYqWl5ilzXxY=;
  b=bKWCw3PulBvk5AzhHsB6wt0y/Dl2NMXc8VethKNOaLTKOBbao/0e78i3
   6rzdvRxlmMLfVJESPSKfBrD4WCywhCoW72lyUOzhucYw+jV/6LnCUuqIQ
   Zllgd0ArNgdelzsAdiYiWZRzNecRYLB1TmqK5PeU8BLS1tcn1fw3dkjzZ
   FDq51YHSSV/JJTSmIi30Ht351q0/0RO/5AsNSM2DFFoFlksHW+RI/6PlW
   uRA1ZGCtpkn+y85riywCQKku7Y53i66M23vUR0S2ijJVzu0y/b0FhcASD
   I6YXVBV2HsYiON4pqikuOc9OQN2vXKmkOoEoJ0BLXriJlF7sXyT1Xn+yS
   w==;
X-CSE-ConnectionGUID: ZmTWz++CR2qgStV5xaSYXQ==
X-CSE-MsgGUID: 2lWZ/TP3Q4CDVerWJ9JIOg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6935434"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6935434"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:20:59 -0800
X-CSE-ConnectionGUID: fs0NyZ79Qrq5JSoAGwLXPg==
X-CSE-MsgGUID: 2dcWRFAYRHyCLsLv+2sWZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10466412"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 17:20:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfoYh-000000000bd-0VpG;
	Tue, 22 Dec 2026 01:20:55 +0000
Date: Tue, 22 Dec 2026 02:20:48 +0100
From: kernel test robot <lkp@intel.com>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in
 __mutex_add_waiter
Message-ID: <20261222021623.TFb33AlB-lkp@intel.com>
References: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <SN1PR12MB2528A7B7804A845EE763183CA5592@SN1PR12MB2528.namprd12.prod.outlook.com>

Hi Victor,

kernel test robot noticed the following build errors:

[auto build test ERROR on tip/locking/core]
[also build test ERROR on tip/master arm-perf/for-next/perf linus/master v7.4 next-20261221]
[cannot apply to tip/auto-latest]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Victor-Chernyakin/locking-mutex-remove-unused-pos-parameter-in-__mutex_add_waiter/20261221-122518
base:   tip/locking/core
patch link:    https://lore.kernel.org/r/SN1PR12MB2528A7B7804A845EE763183CA5592%40SN1PR12MB2528.namprd12.prod.outlook.com
patch subject: [PATCH] locking/mutex: remove unused 'pos' parameter in __mutex_add_waiter
config: m68k-m5475evb_defconfig (https://download.01.org/0day-ci/archive/20261222/20261222021623.TFb33AlB-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222021623.TFb33AlB-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222021623.TFb33AlB-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/locking/mutex.c:307:
   kernel/locking/ww_mutex.h: In function '__ww_waiter_add':
>> kernel/locking/ww_mutex.h:83:9: error: too many arguments to function '__mutex_add_waiter'; expected 2, have 3
      83 |         __mutex_add_waiter(lock, waiter, pos);
         |         ^~~~~~~~~~~~~~~~~~               ~~~
   kernel/locking/mutex.c:205:1: note: declared here
     205 | __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
         | ^~~~~~~~~~~~~~~~~~


vim +/__mutex_add_waiter +83 kernel/locking/ww_mutex.h

23d599eb237740 Peter Zijlstra          2021-08-15  78  
843dac28f90ef8 Peter Zijlstra          2021-08-15  79  static inline void
843dac28f90ef8 Peter Zijlstra          2021-08-15  80  __ww_waiter_add(struct mutex *lock, struct mutex_waiter *waiter, struct mutex_waiter *pos)
5c4326231cde36 Peter Zijlstra          2026-01-20  81  	__must_hold(&lock->wait_lock)
843dac28f90ef8 Peter Zijlstra          2021-08-15  82  {
25500ba7e77ce9 Matthew Wilcox (Oracle  2026-03-05 @83) 	__mutex_add_waiter(lock, waiter, pos);
843dac28f90ef8 Peter Zijlstra          2021-08-15  84  }
843dac28f90ef8 Peter Zijlstra          2021-08-15  85  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
