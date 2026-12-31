Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798733485;
	b=r0sLysIOUxz59ZlpKZDLRiVH33OzbBloWsX8XWsubw6XThF/uZ97hPauMfs/LcfwktxG
	 HY0nm1sGMAPwWkZ043s7bPwPlS2jxi3PZ5r2AMfdR11OEJooyz0M74k7w6V5mn+g6/xVb
	 b93UHmhSisjjBJSNn2FHO0073IV8PWs0Km2WJ/M143NPsUwFa1BNdjdCkx3hkS5/ZK7a+
	 lzZqVsKmdme+REFD7fniTp6yk9bMgUazNJg6Y1cf0/GCwcBaU2RbRvC2m8iccVmAs5yzZ
	 LVlOui6/DUrNygLCSLS0/s2twrACPbuEFNi9QOLXKNjTakF6A2XdmSz0NSRsUuX5q/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798733485;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=xSis+1PT/RyOYLs5lxw01mKMrGdI217kpnXv8a2IAWY=;
	b=uA4kWFrQCgd5dYLTf5Cpfi8AnB4VaYYvrkS+sU6MS7vjEaQp/in0rvJafpBbrpT6i/gc
	 KYpTiTrqNfnJTEMYSkNSFCneIF1txDWrzW4i3A8fxqfLXZfh/RLFPToWX5FwltjSXE5c2
	 eOUp/j0sHbyO5SMfabVAXl3CKrs+MQtl4Wr4njWxbzHlOrgCtxw4mviTUYWbNsBMg0O3v
	 gH+lxrEKdB/07j8QRuio1cLvmfwUfeOxe2H5EPr9aUnD8qkRsOcHZhDq4iInOqyObR1iG
	 eYArzPJEMMUcvkXjD9lrLjHFuwGB65FIshLTb+H9NC6/LqTSRsTNrRO1MWqmKF3WPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJzamjG4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A740606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A740606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJzamjG4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798733485; x=1830269485;
  h=date:from:cc:subject:message-id;
  bh=xSis+1PT/RyOYLs5lxw01mKMrGdI217kpnXv8a2IAWY=;
  b=WJzamjG4vryzqWH0cDpSdV9Xm4CngZ1LldbqPibFOTIs5ipS0cfaCxCr
   2ho66NFxU/VMoCcUpZRyHZZelWxT8LVRrL3I+Lw2h04mE3L+z+0NVVyhJ
   OrBNI2UC9QglBCNVQ8QFr1p0F3MV1IYkkK+6TXmRCHFTO+pyISKy6OrRC
   h0UArvZxM+Emr0bUaaHvhKIoebucLLZSoWNpqWKDm4FCFRy3P+GiMIrKq
   ijmvvMICebuxVSkuJbBASnoEOnlHggI5ijAYSjPeJZbFgFLvdfX6+41jZ
   8KYWku3UxU+/um1M+HmK1SqvWUX9nvV0NXgHB63HIqSG41WKpjAsqNUYf
   Q==;
X-CSE-ConnectionGUID: wWAgj90rSOSEXsIVNSQPMg==
X-CSE-MsgGUID: GT01l1p5QDOlUimGiulJHg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7660369"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7660369"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 08:11:24 -0800
X-CSE-ConnectionGUID: yJv5YxNoRKSF7E1YGYNTnA==
X-CSE-MsgGUID: a3sLTSRaRmSUx/hthxVP2Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20774899"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 31 Dec 2026 08:11:15 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjIkB-000000000VD-3zeB;
	Thu, 31 Dec 2026 16:11:11 +0000
Date: Thu, 31 Dec 2026 17:10:48 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Xu Yilun <yilun.xu@linux.intel.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>
Subject: drivers/pci/tsm.c:283:1-20: __pci_tsm_unbind() asserts
 &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem) or
 __must_hold_shared(&pci_tsm_rwsem)
Message-ID: <20261231170616.C3VxWWty-lkp@intel.com>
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
commit: 50cbec192f5317e29be993e2a634bbbdfcf0230e PCI/TSM: Add pci_tsm_bind() helper for instantiating TDIs
date:   1 year, 2 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231170616.C3VxWWty-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 50cbec192f53 ("PCI/TSM: Add pci_tsm_bind() helper for instantiating TDIs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231170616.C3VxWWty-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/pci/tsm.c:173:1-26: pci_tsm_connect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
>> drivers/pci/tsm.c:283:1-20: __pci_tsm_unbind() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem) or __must_hold_shared(&pci_tsm_rwsem)
   drivers/pci/tsm.c:368:1-26: __pci_tsm_disconnect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
   drivers/pci/tsm.c:659:1-26: __pci_tsm_destroy() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)

vim +283 drivers/pci/tsm.c

   272	
   273	/*
   274	 * Note, this helper only returns an error code and takes an argument for
   275	 * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
   276	 * always succeeds.
   277	 */
   278	static int __pci_tsm_unbind(struct pci_dev *pdev, void *data)
   279	{
   280		struct pci_tdi *tdi;
   281		struct pci_tsm_pf0 *tsm_pf0;
   282	
 > 283		lockdep_assert_held(&pci_tsm_rwsem);
   284	
   285		if (!pdev->tsm)
   286			return 0;
   287	
   288		tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
   289		guard(mutex)(&tsm_pf0->lock);
   290	
   291		tdi = pdev->tsm->tdi;
   292		if (!tdi)
   293			return 0;
   294	
   295		to_pci_tsm_ops(pdev->tsm)->unbind(tdi);
   296		pdev->tsm->tdi = NULL;
   297	
   298		return 0;
   299	}
   300	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
