Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648262;
	b=SZE+oUkhr8UatAF8Z9/OipuAqgPwv5Zt+7nbat+lh3QvG6Y7GQANBf3iHFJ5+5QZcWCc
	 n+J15i71mcuE64YbmgcscoPyDBHfY9ExuQ7m8nidbN4zDwV1ECOTBGrlNhuFafkkOeoMc
	 zQTdiEco4BEdB+d5T3fhF9/2QrO/n2z5NtvwaKK1eeaBbvMav25hI44MyckXxn58eVCIk
	 d4GBjVDAXzfFyzTs8vQ8qhIeQ2gFUfvg20BaZNifhBNEjOmgikwsUsrmCTb7Ha0aHgg8K
	 xPXxxlwk5INA4RcpX2SOXIh27RVFJeJyi/UuxvJn/6kZsERMGW3ZuvscuNNM62GQ2Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648262;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:Cc:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=NDw1e6jmXZRiMHraCxFG31gxzVf9HJ1BBrCPKC85GWo=;
	b=EGNLtlgLg1ikzmr12IzQEREMacvD57lxe+VmIcai/jIOzAF2V5NlZRBHgm+B8A82yUaZ
	 77hcu6iJ8Z/UsIHQLmE3dGVBKxIiNqa73WVTNvB2ugRmhvMigNn2Rx/vNXYztyCgCQ/AS
	 Tl38ZRZdU+0fYCHKsVHQiatZ5MVRoYGR2cwUJeYc0ab56oz9XYQWZ8AMy/CGAsGvFAaQu
	 kr0nOXWvpsvkoXKrUjK52H+h024eTyknglzMLIi1609qIoHS0IjMWVNyXgJj75XzPyyO6
	 V7lz4YRFVc7ncTcWwc88f8bNc8OQBC2V1No2V2XskQnL97M59viNUJgqaUhAqbiolyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mqIx3EE1;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F084606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F084606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mqIx3EE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798648262; x=1830184262;
  h=date:from:cc:subject:message-id:mime-version;
  bh=NDw1e6jmXZRiMHraCxFG31gxzVf9HJ1BBrCPKC85GWo=;
  b=mqIx3EE1jLVhbi0zM6fSWIkmNuEo0nENuR59Sk5IBV6nEl018AKh12/+
   +l+VOQnIwB/FfVCCFO3MXsBmM6zSbAT97O9x9E9A3nsJleplTB56HIUzY
   0WGYjeIhZ8GMN/Obx+ROK1A5z9Mw0UIDqXg/HMsDM0QU15JiGpZV7SBSM
   Bkf8MD9BU8IbwjMGAvNMrTK1rPv1T6/I9C4Vpfwf1Qd+1BSdDYH8tBQQO
   2eLBCKR5gPkSEkTR/2/Wp5/mTAGpoTrvSTPLun9+ff8pJDbgXCD5LD3a/
   rZs8gFY85rJ5DRK/cesQTE2keUa5FxNWLfJdFdFyYywc7yek4cCi8+6QE
   w==;
X-CSE-ConnectionGUID: F+b7SftuR5OHWFbMTJ3isg==
X-CSE-MsgGUID: YrUN4b/aT/ex5hQvEP5QWA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7487954"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7487954"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 08:31:01 -0800
X-CSE-ConnectionGUID: jUlqfaeqQsSEQNxPl3wzyA==
X-CSE-MsgGUID: //LB9IF2TaW/PXNyFtu7Wg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21418760"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 30 Dec 2026 08:31:00 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiwZk-000000004fp-3KV2;
	Wed, 30 Dec 2026 16:30:56 +0000
Date: Wed, 30 Dec 2026 17:30:40 +0100
From: kernel test robot <lkp@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Piotr =?utf-8?Q?Pi=C3=B3rkowski"?= <piotr.piorkowski@intel.com>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20:
 pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
Message-ID: <20261230172414.COBr3sfH-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 4f91e3a5b79f3962acff8038dfb89394496faa7d drm/xe/pf: Extract helpers for bulk EQ/PT provisioning
date:   9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230172414.COBr3sfH-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4f91e3a5b79f ("drm/xe/pf: Extract helpers for bulk EQ/PT provisioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230172414.COBr3sfH-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:862:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:873:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:905:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1210:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1221:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1252:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1481:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1492:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1623:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1766:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1816:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1835:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2136:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2175:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2369:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2407:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2434:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2634:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2650:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2744:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +2202 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  2195  
4f91e3a5b79f396 Michal Wajdeczko 2026-04-02  2196  static int pf_bulk_set_exec_quantum(struct xe_gt *gt, u32 exec_quantum,
4f91e3a5b79f396 Michal Wajdeczko 2026-04-02  2197  				    unsigned int first_vf, unsigned int num_vfs)
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2198  {
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2199  	unsigned int n;
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2200  	int err = 0;
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2201  
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30 @2202  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2203  
4f91e3a5b79f396 Michal Wajdeczko 2026-04-02  2204  	for (n = first_vf; n < first_vf + num_vfs; n++) {
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2205  		err = pf_provision_exec_quantum(gt, VFID(n), exec_quantum);
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2206  		if (err)
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2207  			break;
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2208  	}
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2209  
4f91e3a5b79f396 Michal Wajdeczko 2026-04-02  2210  	return pf_config_bulk_set_u32_done(gt, first_vf, num_vfs, exec_quantum,
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2211  					   pf_get_exec_quantum, "execution quantum",
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2212  					   exec_quantum_unit, n, err);
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2213  }
4610da71fc3e3f3 Michal Wajdeczko 2025-10-30  2214  

:::::: The code at line 2202 was first introduced by commit
:::::: 4610da71fc3e3f3726dc19c9acaa054b003113d6 drm/xe/pf: Add functions to bulk configure EQ/PT on GT

:::::: TO: Michal Wajdeczko <michal.wajdeczko@intel.com>
:::::: CC: Michal Wajdeczko <michal.wajdeczko@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
