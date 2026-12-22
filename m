Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902461;
	b=il3w40yJQcdJIm4tEH+s5B5M5Bs20ZpqfraDP6khGXGTVAqfrhJ0nhKBaDTZFSR8X8pi
	 LzZVufKCGbst0S1YW16N0A4c3eIl9SN0XRM21YetbGWsXyTpE9cIEeafdd0yOg3ZEUaA1
	 xXi2hpAGgh529bE4w0MVlX6W1qKpCHB+JrpDFGM4xtEuMf3uVT3Sc0f4wCgYegch6zD3s
	 1RKKO/FyeW+QuB/qpXNcuOhi8WbW7gh3OoL6KtaM+2sTd3fPBkOmtzFgTA9kGhCmOvzy4
	 64snr3RKbTquhLTwXiOjwO7h73j70A2I929QEZiyz2YLcFFHJr1mD94PtDVc3baJPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902461;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=AadvBnvqmT5CDlw2CkQhqq5mNRH2xM5h/lvZVpL/QGU=;
	b=piHuzSaBT1qV2kAyZIjtQUBH3gBkUIuF/3lCPa6C3613oaK4YJ93TF7tcAnCaKhI6HgT
	 ajOufZTxSKDK8/aEo76LUSLT/HwK4DTCW5/xNWgGHOPwX/4MoW3m0ljgNHdcKc8kS/sTQ
	 z5XYT+N4SRDNKQhS6QgZgA6lsW9j56IejgA8WnafdhRvQs8t9lR/iaanJxhcWZHu8f1Vw
	 PzyE4na9G99i2UD6ryuZKMstIZpCXYGK5t4hKoUGfP4TOp1eEcGBSh648J3kAUGETrs/P
	 Ty6/dR2GyaT8CQENLJQ4CS0EeEjNwOeIfQ9ZTKPoU+Xz1AGyaqQdyD1Y9J0ksYN2nfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dbbeVkXD;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2870606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2870606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dbbeVkXD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797902461; x=1829438461;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AadvBnvqmT5CDlw2CkQhqq5mNRH2xM5h/lvZVpL/QGU=;
  b=dbbeVkXDNrylO2t8PvNOwgn0PjEx48buYLuSasin6HqZW4zP/BgVj5+N
   TXbxKargkNTaT4TvtJHbP/hX4wulSGGpoxZycatkgQMByXyb+b1CdEWfy
   0ik+iX+oCSn9DbByl1oBakeqFs9z10Gh7PgU6IA4lwkwu3mO7pBtn/5cz
   9S+bpYQ8ROB+aCfEDvNe6TdRmGtlE5SgMk0GaA55hRl3npaIq6Ud/lUyB
   x72S7x0Qxbm2wao4nUDx03HlvupWrN/oWOJ9Vdok/DWeZpfJ57YEOd5Y1
   t4Ux/wPwVvxu77uDeR3oJEnAzWyYvKARjXKCVTbzCDjOLcx4MBKsVjXir
   A==;
X-CSE-ConnectionGUID: 8Md4AlIKSS6ziGAemF4flg==
X-CSE-MsgGUID: LRKtD4luTleEDN0RN8Lm4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6935439"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6935439"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:20:59 -0800
X-CSE-ConnectionGUID: jBUiwLU9QcaMVwTnsCWoVg==
X-CSE-MsgGUID: xpMoHtXGRMeBTj6sHmATWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10466413"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 17:20:58 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfoYh-000000000bb-0K9H;
	Tue, 22 Dec 2026 01:20:55 +0000
Date: Tue, 22 Dec 2026 02:20:46 +0100
From: kernel test robot <lkp@intel.com>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>, Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: Re: [PATCH] locking/mutex: remove unused 'pos' parameter in
 __mutex_add_waiter
Message-ID: <20261222021128.eBwLWX4u-lkp@intel.com>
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
config: nios2-defconfig (https://download.01.org/0day-ci/archive/20261222/20261222021128.eBwLWX4u-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222021128.eBwLWX4u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222021128.eBwLWX4u-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from kernel/locking/mutex.c:307:
   kernel/locking/ww_mutex.h: In function '__ww_waiter_add':
>> kernel/locking/ww_mutex.h:83:9: error: too many arguments to function '__mutex_add_waiter'
      83 |         __mutex_add_waiter(lock, waiter, pos);
         |         ^~~~~~~~~~~~~~~~~~
   kernel/locking/mutex.c:205:1: note: declared here
     205 | __mutex_add_waiter(struct mutex *lock, struct mutex_waiter *waiter)
         | ^~~~~~~~~~~~~~~~~~


vim +/__mutex_add_waiter +83 kernel/locking/ww_mutex.h

23d599eb2377404 Peter Zijlstra          2021-08-15  78  
843dac28f90ef80 Peter Zijlstra          2021-08-15  79  static inline void
843dac28f90ef80 Peter Zijlstra          2021-08-15  80  __ww_waiter_add(struct mutex *lock, struct mutex_waiter *waiter, struct mutex_waiter *pos)
5c4326231cde36f Peter Zijlstra          2026-01-20  81  	__must_hold(&lock->wait_lock)
843dac28f90ef80 Peter Zijlstra          2021-08-15  82  {
25500ba7e77ce9d Matthew Wilcox (Oracle  2026-03-05 @83) 	__mutex_add_waiter(lock, waiter, pos);
843dac28f90ef80 Peter Zijlstra          2021-08-15  84  }
843dac28f90ef80 Peter Zijlstra          2021-08-15  85  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
