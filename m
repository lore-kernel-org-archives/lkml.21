Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288215;
	b=FW4Qm7a1CfsvI2jw5bCNi0rgPZq2sbcxQnLhpZR09LX+KiuDV31FuqIqFytuKrl1VEG/
	 7nwyDPJjR2NvpBtEU5GEDID8hdYF+/IROHs32pyhfJwzYaelSCX2ctXvDU9J3ZmzkoXs7
	 UOIbEIRuQ67p+y0g+vIvlDgunAEjeOzqkklkAUqSlEnCbhdJBNr5An+Dv1idsfcg7ChrP
	 neCp7tQ/+lPYrKjPEfcuY9qoxzUtRYAg4aJnby2cVRKOtfppu6djIOlXeexOoEO3BfmVs
	 0vx/8vcMHJpisI7hQfj/0Vjs78qDOTmQ/poItAAxxoUTAvWvNup0n3r3HOOYtjqazSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288215;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=ZSvTkSdQ3Zx+ZrRkm/p9hw/ukHFfNesEHQvajMO8eys=;
	b=OrLtxDJLPudAOYK2yJ75cCLUULIGFMdpdt3PZvsQj7zewihKsLhZaH3e/9sqRj+/VNu1
	 zzh8zOv7g2AKS3SB+CVy02PCPZDziexeuCBpXYT1ARYMxIcHq6Vs6sViPP/k2lt53+8k2
	 ZWEGIu8CgcbQ6zQxiL/w8AwsB+PQfMudx7ip6jPVYKyMRZAhCDSyNAjfzztcd76a9QOEP
	 Rt6FbeGtByCnMzs8C3x94eq0pfjVXj0LeDfuoZIJ6B1HEzeDVBBR41cmf3FRwkslZbviq
	 6lan3N+kLGgF966bUcAfmqNqt8EaMTjwdqM3NsNAPfXZSQWjwm26ceC8kWK4nKo7NYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=diKrweCF;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2442606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2442606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=diKrweCF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796288214; x=1827824214;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=ZSvTkSdQ3Zx+ZrRkm/p9hw/ukHFfNesEHQvajMO8eys=;
  b=diKrweCFwEVVlpckX2YPH3wnMQ+/PIKvuW2dY8rreGIMn3GxTDMjSSJz
   2/2hdMpEZuzE5DcTQZL2uT6UnnLDlaEWYDspfJf/Vg2SVhO6A8t7HR9JC
   a2EAL3nHDXItu+CZ6NTuPSbRNBYsvTtgitQgZcxFQTsKNPSOa5nyoDhFk
   ju4Fpk5uUfPtyp/zR+UtraGBExS59iKTIxM8sVmxGkii0Fy2X3GBVTnTF
   KDSy2hbeu2WS72sI0M7suuM1rxJ3nGoau9iXLpopsJupTd0Esk2PYYuZx
   TPbZjxW6HgN4l19Za+LwfKJCMFZcNRo4666Am4hVp5yIY/jFDZfVmhXPv
   g==;
X-CSE-ConnectionGUID: go0aJDdbSfy4UGFTx+ReHA==
X-CSE-MsgGUID: e9pdMonuSS+CR14rwPBq5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5248636"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5248636"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:56:54 -0800
X-CSE-ConnectionGUID: jDEyLECxTC6C2C6cfSMLow==
X-CSE-MsgGUID: IAHon4kVRMan/eXYfHzqqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14315647"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 00:56:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2cU-000000003du-34Gy;
	Thu, 03 Dec 2026 08:56:50 +0000
Date: Thu, 03 Dec 2026 09:56:42 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Thi=C3=A9baud?= Weksteen" <tweek@google.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Paul Moore <paul@paul-moore.com>,
 Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: mm/memfd.c:452:26: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261203094828.YwLaEPBb-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 094e94d13b606b820e3d1383e3a361f680ff023a memfd,selinux: call security_inode_init_security_anon()
date:   1 year, 1 month ago
config: um-randconfig-r2308-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094828.YwLaEPBb-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094828.YwLaEPBb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 094e94d13b60 ("memfd,selinux: call security_inode_init_security_anon()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094828.YwLaEPBb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/memfd.c:452:26: sparse: sparse: Initializer entry defined twice
   mm/memfd.c:452:26: sparse:   also defined here

vim +452 mm/memfd.c

   431	
   432	static struct file *alloc_file(const char *name, unsigned int flags)
   433	{
   434		unsigned int *file_seals;
   435		struct file *file;
   436		struct inode *inode;
   437		int err = 0;
   438	
   439		if (flags & MFD_HUGETLB) {
   440			file = hugetlb_file_setup(name, 0, VM_NORESERVE,
   441						HUGETLB_ANONHUGE_INODE,
   442						(flags >> MFD_HUGE_SHIFT) &
   443						MFD_HUGE_MASK);
   444		} else {
   445			file = shmem_file_setup(name, 0, VM_NORESERVE);
   446		}
   447		if (IS_ERR(file))
   448			return file;
   449	
   450		inode = file_inode(file);
   451		err = security_inode_init_security_anon(inode,
 > 452				&QSTR(MEMFD_ANON_NAME), NULL);
   453		if (err) {
   454			fput(file);
   455			file = ERR_PTR(err);
   456			return file;
   457		}
   458	
   459		file->f_mode |= FMODE_LSEEK | FMODE_PREAD | FMODE_PWRITE;
   460		file->f_flags |= O_LARGEFILE;
   461	
   462		if (flags & MFD_NOEXEC_SEAL) {
   463			inode->i_mode &= ~0111;
   464			file_seals = memfd_file_seals_ptr(file);
   465			if (file_seals) {
   466				*file_seals &= ~F_SEAL_SEAL;
   467				*file_seals |= F_SEAL_EXEC;
   468			}
   469		} else if (flags & MFD_ALLOW_SEALING) {
   470			/* MFD_EXEC and MFD_ALLOW_SEALING are set */
   471			file_seals = memfd_file_seals_ptr(file);
   472			if (file_seals)
   473				*file_seals &= ~F_SEAL_SEAL;
   474		}
   475	
   476		return file;
   477	}
   478	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
