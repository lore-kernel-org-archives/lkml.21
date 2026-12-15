Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331850;
	b=0YmF5Uk/rkF3fZrMCipbQJfyUwfyTrRArSXMYU9YvMO6rcBrP9DYCSFP+/pa61rvC3p+
	 R5bZNy/sSpMAv4lk3D72lPv0IYHtfZsfIfThbKPhzdEibWWOI/ZVj0wpe86Lud6zad6Pz
	 9C0FvZSXHMKpr8Z3RwtK1RHsHbn9zk9vCfbXzBX1J2uKYL/O9HtMpIYb/ytuXeuGETy9Q
	 nsd/4XNpNss0JCZLMqJHgBV8R0mJrbFY8wTOI9yxFLAdOC9Dw/m+PHflhMQnbDYxRforQ
	 J4R9509Kutl4osy8rnqOxaHIy3WixDZU8Evv45yNdNKE+xmJr0E6wLxU6EH5AsI405A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wFeDpuIuMozsNOiMzIjIm+Ckutvx3CaQf+gSpYTy3Vo=;
	b=wT+9lcYtif4TA7msTr9kBSSIXfWG2mMFiewmpIhx/SWuf3UsMH5tAt2OwVC9IMXe2gg1
	 j3StXGN6IYwO7BssvUQicIvx8daWHK6kUiA8w8epJlopJAwvee0i/+ns54WblPLLR1gss
	 48WRJO5/xe8cQ6bVz2Ao3frovThxYActHz1AxHxUtu6+FAipisHF2t7woVV/7DIJnv/1b
	 uFcH08/ad2oRnSZtf35GTxFwOQfX6QvnrCXhWL8wl+qMgdL0FBYbThETP9l3EfuWJJgaY
	 nxN1texTdEexP0Ffe+WRZoCy0oJ6G9M/BHaSu0wR2RLyZIuLxAe1FmWMTwYQnKuPjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YImXGNlt;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB83606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB83606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YImXGNlt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797331850; x=1828867850;
  h=date:from:to:cc:subject:message-id;
  bh=UJH7NlKj6zLIkh6cKE/iGhd9ZZkAnrrvFrxh82dXPe8=;
  b=YImXGNltFW1NC+hikceN4uH8PG4GM8Pqf168ICcQoxBeCwbLxEmBKvvy
   WZHPFJlevbeN5kBGnGs6e9vYAqFBMASmoW15seirS2jIBNoGIj897glEc
   kx325UqIxoz/VPM8KM4IpdA/3hDDPZBIIHKbnljmzUxLA7s4y9E8J3WhR
   O7n7CbU8v2qe9IwJM8oyeD5tHsYTwJYPNeha/e52/vui75wPUiC0TXJkc
   oyiYc6ItGwpJUUKDJdG2qBmfb1iGt5dOPMvrdYBBWxNEejqrE9X/UBGYB
   Xl3PWx7Qjqz/9haTMWXy0tpM70ycRZT9w1ffHEIxqyFWpfE5/45eyznDP
   A==;
X-CSE-ConnectionGUID: tf5YCPeCQdOKjuWYouFrJA==
X-CSE-MsgGUID: YF3qOfCTRNiAQCGjUJyMIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1142206"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1142206"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 02:50:49 -0800
X-CSE-ConnectionGUID: k7lbfZuPTEGE1/yAWMpcrQ==
X-CSE-MsgGUID: NoVcRdaPRqaob4Wuc0b/qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="18710406"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 15 Dec 2026 02:50:47 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdQ7I-000000003FB-3ltr;
	Tue, 15 Dec 2026 10:50:44 +0000
Date: Tue, 15 Dec 2026 11:49:53 +0100
From: kernel test robot <lkp@intel.com>
To: Finn Thain <fthain@linux-m68k.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jens Axboe <axboe@kernel.dk>
Subject: drivers/block/swim.c:287:9: sparse: sparse: cast truncates
 bits from constant value (1f9 becomes f9)
Message-ID: <20261215114333.vpWUOi0k-lkp@intel.com>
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
head:   741be8d29b7ed4f9410ff8e70589e93b816f150a
commit: adcc410bfb41715fef198a0975db4ed594a49bb7 swim: Assert strobe with stable outputs
date:   3 months ago
config: m68k-randconfig-r2310-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215114333.vpWUOi0k-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215114333.vpWUOi0k-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: adcc410bfb41 ("swim: Assert strobe with stable outputs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215114333.vpWUOi0k-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/block/swim.c:287:9: sparse: sparse: cast truncates bits from constant value (1f9 becomes f9)
>> drivers/block/swim.c:289:9: sparse: sparse: cast truncates bits from constant value (1f1 becomes f1)

vim +287 drivers/block/swim.c

   278	
   279	static inline void swim_action(struct swim __iomem *base, int action)
   280	{
   281		unsigned long flags;
   282	
   283		local_irq_save(flags);
   284	
   285		swim_select(base, action);
   286		udelay(1);
 > 287		swim_write(base, phase, LSTRB | action | PHASE_PIN_DIR);
   288		udelay(1);
 > 289		swim_write(base, phase, action | PHASE_PIN_DIR);
   290		udelay(1);
   291	
   292		local_irq_restore(flags);
   293	}
   294	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
