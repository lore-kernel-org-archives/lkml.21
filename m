Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723573;
	b=HpF7bu23JN9rfQcH0aD+8gEhv6n74LU53YyMEh+imsXP3dSOsFQ70t0yuxOGj7kPS56E
	 D3SIgO0lZQm+Hqodo3i4JaLXQoemR77/EBdU4s6Y8rLt1GY2fXhv8hNyGi0FAARbJQQAk
	 PPPnsSrpO+LiewDueoBmWgmQnf3xUaKCotxq2ayOMgvHj9eU7hAwNY+p8rl+HcG4YOmZl
	 W4vvykGybxu7MVNLiBi/EP/5UcvVO9L2R4gX6iVhNsN9973WbjXTnVa9KmWvQtU97akCY
	 mqvU87O2R5Jwfz9fLSCb1B4mQ4Ly0x35QbhVWGpwtkfmQTneZVm/066Mtm1fgsBn5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723573;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=dxmwkhZ7SkGJhmnaDPLHkchCaVLyLOnRyq+VmwfbTyA=;
	b=ocTSWDNXa2f2UER4AIEbN48WPH2pJiJzrp0+Jxfsr5K3soEbrXzdHxc0kxTvtvptNnkS
	 4nshNDmEu6hUKpRACIuheXsqohr+OVIXVkPLAaad26/CRTiAyffntdqjybc3lvDV8Obn3
	 vXihgZQDE94akS1Fi2vIxC0ur5pbZtjXSgMeKqLOCl5xLK15h2gK+/6O3D4K7A3YLijJf
	 PyqRE//Ohw4pn+uioLKBMuv3kOy7B5hHBBrFjBvVpP66Ov46EGgh/5zAuwhry6hRG2mXD
	 O21XUufO+ylb8xVJkhmjVBS+x/lpegYlH8aKy09IUHjQjeps/J2OQwbiHkTbAH6SeRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=StOL49tB;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB77606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB77606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=StOL49tB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798723572; x=1830259572;
  h=date:from:cc:subject:message-id;
  bh=dxmwkhZ7SkGJhmnaDPLHkchCaVLyLOnRyq+VmwfbTyA=;
  b=StOL49tBddH13Rt/tmowbsemj6GZxcQN26deUQh39ewHiQvclvMfKVrL
   AEwqnVLU1/1j/KIZsDkrvgczKGK7ZvJlJBTswZlHeJWEuo8PT9oNHLfpm
   eWbDZkwpJ7flyLZIr3beSU2OjHyeFX6pZcwC/Bsw77XjA6mqKJ+/+qQIL
   YFFPfuQsgYXRcawnHXXbmdtn2b6Y0HKnpbchp7zSP1vCZ2PADEfouzaxp
   6Z3BUpmwiTLeLkKd6zI+FsrPSc7sqd0WMJacYLM8UQzlNrhJ3Ixiy3fvT
   RW5dpxzZlPbpEVW69oIpbXV1P7nIlw0gsNmxQY4QcxlsyetBtJvgmjJ9I
   w==;
X-CSE-ConnectionGUID: umGazdTWRWqXxQ5JN3dlEQ==
X-CSE-MsgGUID: /5UUw7S9Ry6kizLk8qam7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7545901"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7545901"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 05:26:11 -0800
X-CSE-ConnectionGUID: Diox4kUQS9GYljjHEf9fSw==
X-CSE-MsgGUID: VRbZ8sQZQeGJHJ2QMWNnfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21240561"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 31 Dec 2026 05:26:09 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjGAR-000000000SJ-1GdC;
	Thu, 31 Dec 2026 13:26:07 +0000
Date: Thu, 31 Dec 2026 14:25:44 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Alexey Kardashevskiy <aik@amd.com>, Xu Yilun <yilun.xu@linux.intel.com>
Subject: drivers/pci/tsm.c:173:1-26: pci_tsm_connect() asserts
 &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
Message-ID: <20261231141902.Nv9unNbG-lkp@intel.com>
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
commit: 3225f52cde56f46789a4972d3c54df8a4d75f022 PCI/TSM: Establish Secure Sessions and Link Encryption
date:   1 year, 2 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231141902.Nv9unNbG-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3225f52cde56 ("PCI/TSM: Establish Secure Sessions and Link Encryption")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231141902.Nv9unNbG-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/pci/tsm.c:173:1-26: pci_tsm_connect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
>> drivers/pci/tsm.c:279:1-26: __pci_tsm_disconnect() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
>> drivers/pci/tsm.c:552:1-26: __pci_tsm_destroy() asserts &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)

vim +173 drivers/pci/tsm.c

   164	
   165	static int pci_tsm_connect(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
   166	{
   167		int rc;
   168		struct pci_tsm_pf0 *tsm_pf0;
   169		const struct pci_tsm_ops *ops = tsm_dev->pci_ops;
   170		struct pci_tsm *pci_tsm __free(tsm_remove) = ops->probe(tsm_dev, pdev);
   171	
   172		/* connect() mutually exclusive with subfunction pci_tsm_init() */
 > 173		lockdep_assert_held_write(&pci_tsm_rwsem);
   174	
   175		if (!pci_tsm)
   176			return -ENXIO;
   177	
   178		pdev->tsm = pci_tsm;
   179		tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
   180	
   181		/* mutex_intr assumes connect() is always sysfs/user driven */
   182		ACQUIRE(mutex_intr, lock)(&tsm_pf0->lock);
   183		if ((rc = ACQUIRE_ERR(mutex_intr, &lock)))
   184			return rc;
   185	
   186		rc = ops->connect(pdev);
   187		if (rc)
   188			return rc;
   189	
   190		pdev->tsm = no_free_ptr(pci_tsm);
   191	
   192		/*
   193		 * Now that the DSM is established, probe() all the potential
   194		 * dependent functions. Failure to probe a function is not fatal
   195		 * to connect(), it just disables subsequent security operations
   196		 * for that function.
   197		 *
   198		 * Note this is done unconditionally, without regard to finding
   199		 * PCI_EXP_DEVCAP_TEE on the dependent function, for robustness. The DSM
   200		 * is the ultimate arbiter of security state relative to a given
   201		 * interface id, and if it says it can manage TDISP state of a function,
   202		 * let it.
   203		 */
   204		if (has_tee(pdev))
   205			pci_tsm_walk_fns(pdev, probe_fn, pdev);
   206		return 0;
   207	}
   208	
   209	static ssize_t connect_show(struct device *dev, struct device_attribute *attr,
   210				    char *buf)
   211	{
   212		struct pci_dev *pdev = to_pci_dev(dev);
   213		struct tsm_dev *tsm_dev;
   214		int rc;
   215	
   216		ACQUIRE(rwsem_read_intr, lock)(&pci_tsm_rwsem);
   217		if ((rc = ACQUIRE_ERR(rwsem_read_intr, &lock)))
   218			return rc;
   219	
   220		if (!pdev->tsm)
   221			return sysfs_emit(buf, "\n");
   222	
   223		tsm_dev = pdev->tsm->tsm_dev;
   224		return sysfs_emit(buf, "%s\n", dev_name(&tsm_dev->dev));
   225	}
   226	
   227	/* Is @tsm_dev managing physical link / session properties... */
   228	static bool is_link_tsm(struct tsm_dev *tsm_dev)
   229	{
   230		return tsm_dev && tsm_dev->pci_ops && tsm_dev->pci_ops->link_ops.probe;
   231	}
   232	
   233	/* ...or is @tsm_dev managing device security state ? */
   234	static bool is_devsec_tsm(struct tsm_dev *tsm_dev)
   235	{
   236		return tsm_dev && tsm_dev->pci_ops && tsm_dev->pci_ops->devsec_ops.lock;
   237	}
   238	
   239	static ssize_t connect_store(struct device *dev, struct device_attribute *attr,
   240				     const char *buf, size_t len)
   241	{
   242		struct pci_dev *pdev = to_pci_dev(dev);
   243		int rc, id;
   244	
   245		rc = sscanf(buf, "tsm%d\n", &id);
   246		if (rc != 1)
   247			return -EINVAL;
   248	
   249		ACQUIRE(rwsem_write_kill, lock)(&pci_tsm_rwsem);
   250		if ((rc = ACQUIRE_ERR(rwsem_write_kill, &lock)))
   251			return rc;
   252	
   253		if (pdev->tsm)
   254			return -EBUSY;
   255	
   256		struct tsm_dev *tsm_dev __free(put_tsm_dev) = find_tsm_dev(id);
   257		if (!is_link_tsm(tsm_dev))
   258			return -ENXIO;
   259	
   260		rc = pci_tsm_connect(pdev, tsm_dev);
   261		if (rc)
   262			return rc;
   263		return len;
   264	}
   265	static DEVICE_ATTR_RW(connect);
   266	
   267	static int remove_fn(struct pci_dev *pdev, void *data)
   268	{
   269		tsm_remove(pdev->tsm);
   270		return 0;
   271	}
   272	
   273	static void __pci_tsm_disconnect(struct pci_dev *pdev)
   274	{
   275		struct pci_tsm_pf0 *tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
   276		const struct pci_tsm_ops *ops = to_pci_tsm_ops(pdev->tsm);
   277	
   278		/* disconnect() mutually exclusive with subfunction pci_tsm_init() */
 > 279		lockdep_assert_held_write(&pci_tsm_rwsem);
   280	
   281		/*
   282		 * disconnect() is uninterruptible as it may be called for device
   283		 * teardown
   284		 */
   285		guard(mutex)(&tsm_pf0->lock);
   286		pci_tsm_walk_fns_reverse(pdev, remove_fn, NULL);
   287		ops->disconnect(pdev);
   288	}
   289	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
