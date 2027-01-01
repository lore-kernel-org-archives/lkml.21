Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805870;
	b=cnWJBYactyLXcFcZEGcBoyd5Mef53pLF0DLI+2HQkuo5Ut962oP/IXoy9LFXYJlW7SL1
	 i7iTQ5WpFdtZSnYTbl91ERwyK40Bh1bMmU31JcvGjJhYiCYzcZtEFyjEva+O5X4jyP2mu
	 OvsanF17vDrmuNFz7wwkdl1X0dsKptkEMOJ0HQx76SORgBJsvFPeIiObLbHRo5gKxrqnt
	 XyLahqGgJMq4Z5X3XeEEK/TrPK4SEcNGp+t21X15njLslqT4OaqAADLwwMY5sPVG9t/+y
	 SHX5d9V1IR0gYiv5G9TxDVcOH5UjSN0HH9ZtIVX8Akldwq7x9BMamF+WGJYy1Mrr10w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805870;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent;
	bh=mAMyBz7QosCkLMj4onZ9H+QNY5+25snEedJu0LQVAvo=;
	b=H9pLYieNn7GHTY6MDOruSxEwftmIadRqA1X0Y2K+lyLtsFbyYQd5pa73HuFAkgEp6D8x
	 F5nQ1KIx2WLa5fF+ZPV6levDovofy4P0ZMbDMP7uKFTjkIUdi7Yly/RT2QDO8bDemzRUg
	 iXhm/5tnBC2pFMGeBLcIxsp/XOL4Tg1MHiqxpf8O32Chp4BfMtDhA9m6RbKcWJI+96PgA
	 WcrzsT1ed2dUSL+yRhquA0NQLlJ0LdVP9Xnh3zEuoAMQXw5VgZRTJR1wpeVZAmeRpUNrp
	 uYawqHdCVfzwlAbb0zzeJy/o3skO5x6YO16r/rInMulcJo1oxqaVWhEgPPAgZUrHByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iI24VFgk;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B0D606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iI24VFgk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798805871; x=1830341871;
  h=date:from:cc:subject:message-id;
  bh=mAMyBz7QosCkLMj4onZ9H+QNY5+25snEedJu0LQVAvo=;
  b=iI24VFgk90Td4d7wLY4JgCrMuTuIUEbnGBFVyDiktD5w7/X8/5WIpXVZ
   JsBYlCG8MNIauwj6Szihb5zMDUyvHebMtERlqCSFW8rs3NkgOwaB6c6/q
   IkqHQ0eok6o+7sw6J0DxpzpLHY9VUy+kqdKG1LqPOjAe5oORW8SBfy4s0
   QFRlGEK2T0ZahAhB+gKpM1a/D5cdSQ1GQiOurvZ32OuQ8VoOKPrVu+7HV
   Qu6Pvo0CUUTVWu9VyBSnlijiWg8pGrH2+e+3Q8dWJ2hyni3+5FQSIZ7Lm
   KCosMJWYhsu2BAC6KeV/ekYK843D019T/oXR5oF6ZsfdzZPIPhGakIkB8
   Q==;
X-CSE-ConnectionGUID: GhE+3US/TDOIdwwwrps+6w==
X-CSE-MsgGUID: ZSi5Y1ZKQPiD/jyFrD1vJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7675585"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7675585"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 04:17:50 -0800
X-CSE-ConnectionGUID: kJGOb2uwTKCEFKV35hGALA==
X-CSE-MsgGUID: r04ImQwgSSWSEOjS3fdKgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="18252661"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Jan 2027 04:17:48 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjbZp-000000000w7-3QOv;
	Fri, 01 Jan 2027 12:17:45 +0000
Date: Fri, 01 Jan 2027 13:17:13 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Alexey Kardashevskiy <aik@amd.com>, Xu Yilun <yilun.xu@linux.intel.com>
Subject: drivers/pci/tsm.c:173:1-26: pci_tsm_connect() asserts
 &pci_tsm_rwsem is held but lacks __must_hold(&pci_tsm_rwsem)
Message-ID: <20270101131221.9QXNd1So-lkp@intel.com>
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
commit: 3225f52cde56f46789a4972d3c54df8a4d75f022 PCI/TSM: Establish Secure Sessions and Link Encryption
date:   1 year, 2 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101131221.9QXNd1So-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3225f52cde56 ("PCI/TSM: Establish Secure Sessions and Link Encryption")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101131221.9QXNd1So-lkp@intel.com/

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
