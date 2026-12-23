Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067505;
	b=pgg9fwuif3hg6dl77DV1x0qF5GsZklT9Kl0syawmUZxWf5nLnM4z3Sjmp4HBC9JljXed
	 7Rr2X57HJSag+V2ZkSbhulcTN5DYRoinHDWFMPi0wmU2+xrdueMEimgUhHWkIhOgzJkTa
	 mcbI3PmxSegfVvZ+FJt76c+80tD1dUfMwSSGFIJ+Quoi0P9h+HyjHIguZRNHKy2gR/qSS
	 QMT5SVM5xlwwCuRTwmYy1Fy0d/R4rCk6lzkQ+4XbyA0T4lWIXBwPMpF8/CuG3BCHceNZY
	 kUOyuXMLvXl1Xv6w66QF3/MFH+C0Zd0dza7dhAo6IKjdxhBg4KZ6UuJ/CqCSITVlA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067505;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=N4C9C311F48+Etz4fvUULVLzpeQ7srKf2fM2aqqanZM=;
	b=FmpT4O9mboibjdZVokQq30j1UZ0JEAroZNaLdVkQ9SXhgNKNsPtLQlBAp0bh7rW6B3at
	 GmLZ4cSPJ45tk1Th4kUyzr5lKopUghPSSlKhNtXZFPf7jXDmHwzB/TLqpuY2N424ZmuW6
	 LV5BflLN9enkF1B7Lhfdf+yLWx46FLa1ym9VmsA+eWg2rAU0sl7tXdwaXQ4l90JQLiOkB
	 nxji4e45sQwXtuJP+yOxe1Zp9AoFC3s2SYKV+looLTBVswPODZEnSUUofx/e+DruBMqDe
	 Lp2Zq0JJwLKz+nUCOAR+k/DRe0DmfgaJ0iFG4ax/VLfnlNFusvkuuEy7z2SobxU59rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cz0Z8MG3;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9562A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:11:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9562A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cz0Z8MG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798067505; x=1829603505;
  h=date:from:to:cc:subject:message-id;
  bh=N4C9C311F48+Etz4fvUULVLzpeQ7srKf2fM2aqqanZM=;
  b=cz0Z8MG3AMhmLm1BbmqN1pHhMDo7ldkjU6WOrTuJAP/5Bq9zOR/TuK4n
   7rY3Wm9QZqiPifijIUVRm8gSXskUk5A7COsT/RZqS9LfqzVDBVbboQlvo
   GF9wICdoiDWdPkqdJftF/pdEIN0yLXGe9iD2Z1qy0XvQgf7boz20xG5LE
   Wl5m8ckqaAIWJub+aZLkCmTY5JoMij+X4VKjevnGk3g57k09mBfr/Y+q2
   wacuuBNzRVeqp9ASvXZ1Eh6+7RuHAqDA390St16IS6O+Agr0fsCKli3Ec
   sxRQl7QZhbCXQegFZF43pe17Aag7v/AA4V8Z3QZz3NytAGxQGDP2CKBop
   g==;
X-CSE-ConnectionGUID: WYS6ZbYtRsiLOLyaNXYYFQ==
X-CSE-MsgGUID: MXiYEGriQvCnG6UK6558IQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7203987"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7203987"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:11:44 -0800
X-CSE-ConnectionGUID: uNqasd+mT4iKJKdhiTzVPA==
X-CSE-MsgGUID: lx6qMVDPRMa4Fmxr1tBaNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19702667"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 23 Dec 2026 15:11:43 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgVUi-000000001Xd-2UZp;
	Wed, 23 Dec 2026 23:11:40 +0000
Date: Thu, 24 Dec 2026 00:11:19 +0100
From: kernel test robot <lkp@intel.com>
To: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/bluetooth/btintel_pcie.h:569:2: warning: field 
 within 'struct btintel_pcie_dump_range' is less aligned than 'union
 btintel_pcie_dump_range::(anonymous at
 drivers/bluetooth/btintel_pcie.h:569:2)' and is usually due to 'struct
 btintel_pcie_dump_ran...
Message-ID: <20261224000640.mq6M4TKq-lkp@intel.com>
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
head:   86d355d34e65da9a2d131bbebaa247b6b049823a
commit: 65248e97c8b4afe8640a0563149f96f94a17bbe1 Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI
date:   2 weeks ago
config: arm-randconfig-r2303-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224000640.mq6M4TKq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224000640.mq6M4TKq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 65248e97c8b4 ("Bluetooth: btintel_pcie: Allow COMPILE_TEST without ACPI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224000640.mq6M4TKq-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from drivers/bluetooth/btintel_pcie.c:30:
>> drivers/bluetooth/btintel_pcie.h:569:2: warning: field  within 'struct btintel_pcie_dump_range' is less aligned than 'union btintel_pcie_dump_range::(anonymous at drivers/bluetooth/btintel_pcie.h:569:2)' and is usually due to 'struct btintel_pcie_dump_range' being packed, which can lead to unaligned accesses [-Wunaligned-access]
     569 |         union {
         |         ^
   1 warning generated.


vim +569 drivers/bluetooth/btintel_pcie.h

07e6bddb54b48e Kiran K                 2025-03-03  563  
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  564  /* Per-fragment range descriptor for dump regions.
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  565   * Binary-compatible with iwl_fw_ini_error_dump_range.
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  566   */
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  567  struct btintel_pcie_dump_range {
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  568  	__le32	range_data_size;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04 @569  	union {
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  570  		__le32	internal_base_addr;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  571  		__le64	dram_base_addr;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  572  		__le32	page_num;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  573  	};
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  574  	__le32	data[];
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  575  } __packed;
9ea41cd5a63975 Chandrashekar Devegowda 2026-09-04  576  

:::::: The code at line 569 was first introduced by commit
:::::: 9ea41cd5a6397544620c185d52d23ec556e37d02 Bluetooth: btintel_pcie: unified decoder coredump format

:::::: TO: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
:::::: CC: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
