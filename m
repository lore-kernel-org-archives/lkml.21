Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793563;
	b=2MEUgq0ue/brysKSGj8RR9Ii6sivIfKbY2z8AI1JHBzi7H84hwcO+cQR05I3BneKicY8
	 H5VPKsblMNTyTJitonk8sH9yVsHcEVB3JQGEqbqIlRt+D8XvoaH2gjiNoR1m56vQlebfd
	 eq7uiBFxTcGTmihZfo/WPDONco3Y1R1zbnpeoS9ianO70pc8dWq0Rb8145+egZ4wIy5ZA
	 DfHyvV/EYskq9HbTQ2BAuEpbWptFkUpPGgpp3eyQz8qm1RBl5ulU8RzfZESPvl+JydRoG
	 +3TDLbkUJ51JXsIskXcoQggzfhmKMj1oUk7YTn1p4w3kXJYNhDyo26egZMPKkZ9SQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793563;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=X2ZCPT7hGV59t0TEMhyHXeqN28QSEnNop/sX0N4gimg=;
	b=ngEJHpFptpGbWOpEmWofZ0638LN5iTdW0VEOBr0GWRF5yWTu3XcAjZ0q1mdr683DtMMx
	 7E3OXOWgzcStujCy5+k36pq3b3sS9NTWpviQHRemnrLLyjGAKTBJFjZljk6lxw3Ot3muh
	 mOuYTMrgF7iyplxyjDEUwqjX3ig2/DCDrm35NqfDctXOXSke2B+Dg4awWWrH5ghTV/7kY
	 dlARC+nP2rWcTpvYJ3MIAXIVky7ztgT/cGXxd67E5kvR0RPvAs+Jg4GuEEk4Ooo90usjy
	 yLc8bGFoyz+iCRdkb1/V7J9kbKiaWvMmYm1DmYrD538s4pXCCkxgd9QYtvzTcN09VVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gAT/MHA0";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1DE4606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1DE4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gAT/MHA0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798793562; x=1830329562;
  h=date:from:to:cc:subject:message-id;
  bh=X2ZCPT7hGV59t0TEMhyHXeqN28QSEnNop/sX0N4gimg=;
  b=gAT/MHA0XnxpR0z88IP2go+kzpDkvb/ULaaLujvl/gtUo0Ph7ADZIarx
   9hA9sTFw/jojvgiGDKElHO6SsVVNBMowkNiU5EVWa+NcEoRChZUIp7ctq
   d2eoJyMJ4zOi+w07eee7qAzyRb4BnZKzRjpkSyWDx+RMH4tvfgBKX8Eab
   Kn3+i8EnGeBcGUaWUqmCScbcnqoNE+H2ucfDFxelng9HwcUM+etiny+e/
   vVz3+R2C9kxkKWJmDRMns58GZTwvcxdZvVSIIBMaeCMaviEJ4JV4etAmB
   Fhv6z5P59GDlrdluOjbCsxUi3fjj8lFdPoN4kfKwHOFaBV+jXKPkudjMP
   Q==;
X-CSE-ConnectionGUID: nMXLcsKQTyStoNoTbNaynw==
X-CSE-MsgGUID: +JX2TpH/R0y5Cuq5ZhhKfA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7639168"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7639168"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:52:41 -0800
X-CSE-ConnectionGUID: BBXtjtOeSJqlsrN4IAu2KA==
X-CSE-MsgGUID: n5kVK14fSPWhxw+pgEbfiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="18891787"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 01 Jan 2027 00:52:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYNI-000000000sT-0eNx;
	Fri, 01 Jan 2027 08:52:36 +0000
Date: Fri, 01 Jan 2027 09:51:48 +0100
From: kernel test robot <lkp@intel.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 James Morse <james.morse@arm.com>, Zeng Heng <zengheng4@huawei.com>,
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Gavin Shan <gshan@redhat.com>
Subject: drivers/resctrl/mpam_devices.c:294:1-20: mpam_class_alloc()
 asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or
 __must_hold_shared(&mpam_list_lock)
Message-ID: <20270101094704.kbSNX4MF-lkp@intel.com>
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
commit: c544f00a473239835d22e7109b403314d8b85974 arm64: mpam: Drop the CONFIG_EXPERT restriction
date:   9 months ago
config: arm64-randconfig-r2105-20261230 (https://download.01.org/0day-ci/archive/20270101/20270101094704.kbSNX4MF-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c544f00a4732 ("arm64: mpam: Drop the CONFIG_EXPERT restriction")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101094704.kbSNX4MF-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/resctrl/mpam_devices.c:294:1-20: mpam_class_alloc() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:316:1-20: mpam_class_destroy() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:327:1-20: mpam_class_find() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:342:1-20: mpam_component_alloc() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:366:1-20: mpam_component_destroy() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:382:1-20: mpam_component_find() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:397:1-20: mpam_vmsc_alloc() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:418:1-20: mpam_vmsc_destroy() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:432:1-20: mpam_vmsc_find() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:511:1-20: mpam_ris_create_locked() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:570:1-20: mpam_ris_destroy() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:608:1-20: mpam_get_or_create_ris() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:1776:1-20: mpam_msc_destroy() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:1806:1-20: do_mpam_msc_drv_probe() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:2081:1-20: __class_props_mismatch() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:2097:1-20: __vmsc_props_mismatch() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:2170:1-20: mpam_enable_merge_features() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:2360:1-20: __destroy_component_cfg() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:2453:1-20: mpam_allocate_config() asserts &mpam_list_lock is held but lacks __must_hold(&mpam_list_lock) or __must_hold_shared(&mpam_list_lock)
>> drivers/resctrl/mpam_devices.c:165:1-25: _mpam_read_partsel_reg() asserts &msc->part_sel_lock is held but lacks __must_hold(&msc->part_sel_lock)
>> drivers/resctrl/mpam_devices.c:181:1-25: _mpam_write_partsel_reg() asserts &msc->part_sel_lock is held but lacks __must_hold(&msc->part_sel_lock)
>> drivers/resctrl/mpam_devices.c:207:1-20: mpam_msc_read_idr() asserts &msc->part_sel_lock is held but lacks __must_hold(&msc->part_sel_lock) or __must_hold_shared(&msc->part_sel_lock)
>> drivers/resctrl/mpam_devices.c:247:1-20: __mpam_part_sel_raw() asserts &msc->part_sel_lock is held but lacks __must_hold(&msc->part_sel_lock) or __must_hold_shared(&msc->part_sel_lock)
>> drivers/resctrl/mpam_devices.c:1317:1-20: mpam_reset_msc_bitmap() asserts &msc->part_sel_lock is held but lacks __must_hold(&msc->part_sel_lock) or __must_hold_shared(&msc->part_sel_lock)
   drivers/resctrl/mpam_devices.c:841:1-20: mpam_msc_hw_probe() asserts &msc->probe_lock is held but lacks __must_hold(&msc->probe_lock) or __must_hold_shared(&msc->probe_lock)

vim +294 drivers/resctrl/mpam_devices.c

8f8d0ac1da7885 James Morse    2025-11-19  162  
8f8d0ac1da7885 James Morse    2025-11-19  163  static inline u32 _mpam_read_partsel_reg(struct mpam_msc *msc, u16 reg)
8f8d0ac1da7885 James Morse    2025-11-19  164  {
8f8d0ac1da7885 James Morse    2025-11-19 @165  	lockdep_assert_held_once(&msc->part_sel_lock);
8f8d0ac1da7885 James Morse    2025-11-19  166  	return __mpam_read_reg(msc, reg);
8f8d0ac1da7885 James Morse    2025-11-19  167  }
8f8d0ac1da7885 James Morse    2025-11-19  168  
8f8d0ac1da7885 James Morse    2025-11-19  169  #define mpam_read_partsel_reg(msc, reg) _mpam_read_partsel_reg(msc, MPAMF_##reg)
8f8d0ac1da7885 James Morse    2025-11-19  170  
bd221f9f82afb6 James Morse    2025-11-19  171  static void __mpam_write_reg(struct mpam_msc *msc, u16 reg, u32 val)
bd221f9f82afb6 James Morse    2025-11-19  172  {
bd221f9f82afb6 James Morse    2025-11-19  173  	WARN_ON_ONCE(reg + sizeof(u32) > msc->mapped_hwpage_sz);
bd221f9f82afb6 James Morse    2025-11-19  174  	WARN_ON_ONCE(!cpumask_test_cpu(smp_processor_id(), &msc->accessibility));
bd221f9f82afb6 James Morse    2025-11-19  175  
bd221f9f82afb6 James Morse    2025-11-19  176  	writel_relaxed(val, msc->mapped_hwpage + reg);
bd221f9f82afb6 James Morse    2025-11-19  177  }
bd221f9f82afb6 James Morse    2025-11-19  178  
bd221f9f82afb6 James Morse    2025-11-19  179  static inline void _mpam_write_partsel_reg(struct mpam_msc *msc, u16 reg, u32 val)
bd221f9f82afb6 James Morse    2025-11-19  180  {
bd221f9f82afb6 James Morse    2025-11-19 @181  	lockdep_assert_held_once(&msc->part_sel_lock);
bd221f9f82afb6 James Morse    2025-11-19  182  	__mpam_write_reg(msc, reg, val);
bd221f9f82afb6 James Morse    2025-11-19  183  }
bd221f9f82afb6 James Morse    2025-11-19  184  
bd221f9f82afb6 James Morse    2025-11-19  185  #define mpam_write_partsel_reg(msc, reg, val)  _mpam_write_partsel_reg(msc, MPAMCFG_##reg, val)
bd221f9f82afb6 James Morse    2025-11-19  186  
8c90dc68a5de43 James Morse    2025-11-19  187  static inline u32 _mpam_read_monsel_reg(struct mpam_msc *msc, u16 reg)
8c90dc68a5de43 James Morse    2025-11-19  188  {
8c90dc68a5de43 James Morse    2025-11-19  189  	mpam_mon_sel_lock_held(msc);
8c90dc68a5de43 James Morse    2025-11-19  190  	return __mpam_read_reg(msc, reg);
8c90dc68a5de43 James Morse    2025-11-19  191  }
8c90dc68a5de43 James Morse    2025-11-19  192  
8c90dc68a5de43 James Morse    2025-11-19  193  #define mpam_read_monsel_reg(msc, reg) _mpam_read_monsel_reg(msc, MSMON_##reg)
8c90dc68a5de43 James Morse    2025-11-19  194  
8c90dc68a5de43 James Morse    2025-11-19  195  static inline void _mpam_write_monsel_reg(struct mpam_msc *msc, u16 reg, u32 val)
8c90dc68a5de43 James Morse    2025-11-19  196  {
8c90dc68a5de43 James Morse    2025-11-19  197  	mpam_mon_sel_lock_held(msc);
8c90dc68a5de43 James Morse    2025-11-19  198  	__mpam_write_reg(msc, reg, val);
8c90dc68a5de43 James Morse    2025-11-19  199  }
8c90dc68a5de43 James Morse    2025-11-19  200  
8c90dc68a5de43 James Morse    2025-11-19  201  #define mpam_write_monsel_reg(msc, reg, val)   _mpam_write_monsel_reg(msc, MSMON_##reg, val)
8c90dc68a5de43 James Morse    2025-11-19  202  
bd221f9f82afb6 James Morse    2025-11-19  203  static u64 mpam_msc_read_idr(struct mpam_msc *msc)
bd221f9f82afb6 James Morse    2025-11-19  204  {
bd221f9f82afb6 James Morse    2025-11-19  205  	u64 idr_high = 0, idr_low;
bd221f9f82afb6 James Morse    2025-11-19  206  
bd221f9f82afb6 James Morse    2025-11-19 @207  	lockdep_assert_held(&msc->part_sel_lock);
bd221f9f82afb6 James Morse    2025-11-19  208  
bd221f9f82afb6 James Morse    2025-11-19  209  	idr_low = mpam_read_partsel_reg(msc, IDR);
bd221f9f82afb6 James Morse    2025-11-19  210  	if (FIELD_GET(MPAMF_IDR_EXT, idr_low))
bd221f9f82afb6 James Morse    2025-11-19  211  		idr_high = mpam_read_partsel_reg(msc, IDR + 4);
bd221f9f82afb6 James Morse    2025-11-19  212  
bd221f9f82afb6 James Morse    2025-11-19  213  	return (idr_high << 32) | idr_low;
bd221f9f82afb6 James Morse    2025-11-19  214  }
bd221f9f82afb6 James Morse    2025-11-19  215  
49aa621c4dcaf8 James Morse    2025-11-19  216  static void mpam_msc_clear_esr(struct mpam_msc *msc)
49aa621c4dcaf8 James Morse    2025-11-19  217  {
49aa621c4dcaf8 James Morse    2025-11-19  218  	u64 esr_low = __mpam_read_reg(msc, MPAMF_ESR);
49aa621c4dcaf8 James Morse    2025-11-19  219  
49aa621c4dcaf8 James Morse    2025-11-19  220  	if (!esr_low)
49aa621c4dcaf8 James Morse    2025-11-19  221  		return;
49aa621c4dcaf8 James Morse    2025-11-19  222  
49aa621c4dcaf8 James Morse    2025-11-19  223  	/*
49aa621c4dcaf8 James Morse    2025-11-19  224  	 * Clearing the high/low bits of MPAMF_ESR can not be atomic.
49aa621c4dcaf8 James Morse    2025-11-19  225  	 * Clear the top half first, so that the pending error bits in the
49aa621c4dcaf8 James Morse    2025-11-19  226  	 * lower half prevent hardware from updating either half of the
49aa621c4dcaf8 James Morse    2025-11-19  227  	 * register.
49aa621c4dcaf8 James Morse    2025-11-19  228  	 */
49aa621c4dcaf8 James Morse    2025-11-19  229  	if (msc->has_extd_esr)
49aa621c4dcaf8 James Morse    2025-11-19  230  		__mpam_write_reg(msc, MPAMF_ESR + 4, 0);
49aa621c4dcaf8 James Morse    2025-11-19  231  	__mpam_write_reg(msc, MPAMF_ESR, 0);
49aa621c4dcaf8 James Morse    2025-11-19  232  }
49aa621c4dcaf8 James Morse    2025-11-19  233  
49aa621c4dcaf8 James Morse    2025-11-19  234  static u64 mpam_msc_read_esr(struct mpam_msc *msc)
49aa621c4dcaf8 James Morse    2025-11-19  235  {
49aa621c4dcaf8 James Morse    2025-11-19  236  	u64 esr_high = 0, esr_low;
49aa621c4dcaf8 James Morse    2025-11-19  237  
49aa621c4dcaf8 James Morse    2025-11-19  238  	esr_low = __mpam_read_reg(msc, MPAMF_ESR);
49aa621c4dcaf8 James Morse    2025-11-19  239  	if (msc->has_extd_esr)
49aa621c4dcaf8 James Morse    2025-11-19  240  		esr_high = __mpam_read_reg(msc, MPAMF_ESR + 4);
49aa621c4dcaf8 James Morse    2025-11-19  241  
49aa621c4dcaf8 James Morse    2025-11-19  242  	return (esr_high << 32) | esr_low;
49aa621c4dcaf8 James Morse    2025-11-19  243  }
49aa621c4dcaf8 James Morse    2025-11-19  244  
bd221f9f82afb6 James Morse    2025-11-19  245  static void __mpam_part_sel_raw(u32 partsel, struct mpam_msc *msc)
bd221f9f82afb6 James Morse    2025-11-19  246  {
bd221f9f82afb6 James Morse    2025-11-19 @247  	lockdep_assert_held(&msc->part_sel_lock);
bd221f9f82afb6 James Morse    2025-11-19  248  
bd221f9f82afb6 James Morse    2025-11-19  249  	mpam_write_partsel_reg(msc, PART_SEL, partsel);
bd221f9f82afb6 James Morse    2025-11-19  250  }
bd221f9f82afb6 James Morse    2025-11-19  251  
bd221f9f82afb6 James Morse    2025-11-19  252  static void __mpam_part_sel(u8 ris_idx, u16 partid, struct mpam_msc *msc)
bd221f9f82afb6 James Morse    2025-11-19  253  {
bd221f9f82afb6 James Morse    2025-11-19  254  	u32 partsel = FIELD_PREP(MPAMCFG_PART_SEL_RIS, ris_idx) |
bd221f9f82afb6 James Morse    2025-11-19  255  		      FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, partid);
bd221f9f82afb6 James Morse    2025-11-19  256  
bd221f9f82afb6 James Morse    2025-11-19  257  	__mpam_part_sel_raw(partsel, msc);
bd221f9f82afb6 James Morse    2025-11-19  258  }
bd221f9f82afb6 James Morse    2025-11-19  259  
880df85d8673f8 James Morse    2025-11-19  260  static void __mpam_intpart_sel(u8 ris_idx, u16 intpartid, struct mpam_msc *msc)
880df85d8673f8 James Morse    2025-11-19  261  {
880df85d8673f8 James Morse    2025-11-19  262  	u32 partsel = FIELD_PREP(MPAMCFG_PART_SEL_RIS, ris_idx) |
880df85d8673f8 James Morse    2025-11-19  263  		      FIELD_PREP(MPAMCFG_PART_SEL_PARTID_SEL, intpartid) |
880df85d8673f8 James Morse    2025-11-19  264  		      MPAMCFG_PART_SEL_INTERNAL;
880df85d8673f8 James Morse    2025-11-19  265  
880df85d8673f8 James Morse    2025-11-19  266  	__mpam_part_sel_raw(partsel, msc);
880df85d8673f8 James Morse    2025-11-19  267  }
880df85d8673f8 James Morse    2025-11-19  268  
bd221f9f82afb6 James Morse    2025-11-19  269  int mpam_register_requestor(u16 partid_max, u8 pmg_max)
bd221f9f82afb6 James Morse    2025-11-19  270  {
bd221f9f82afb6 James Morse    2025-11-19  271  	guard(spinlock)(&partid_max_lock);
bd221f9f82afb6 James Morse    2025-11-19  272  	if (!partid_max_init) {
bd221f9f82afb6 James Morse    2025-11-19  273  		mpam_partid_max = partid_max;
bd221f9f82afb6 James Morse    2025-11-19  274  		mpam_pmg_max = pmg_max;
bd221f9f82afb6 James Morse    2025-11-19  275  		partid_max_init = true;
bd221f9f82afb6 James Morse    2025-11-19  276  	} else if (!partid_max_published) {
bd221f9f82afb6 James Morse    2025-11-19  277  		mpam_partid_max = min(mpam_partid_max, partid_max);
bd221f9f82afb6 James Morse    2025-11-19  278  		mpam_pmg_max = min(mpam_pmg_max, pmg_max);
bd221f9f82afb6 James Morse    2025-11-19  279  	} else {
bd221f9f82afb6 James Morse    2025-11-19  280  		/* New requestors can't lower the values */
bd221f9f82afb6 James Morse    2025-11-19  281  		if (partid_max < mpam_partid_max || pmg_max < mpam_pmg_max)
bd221f9f82afb6 James Morse    2025-11-19  282  			return -EBUSY;
bd221f9f82afb6 James Morse    2025-11-19  283  	}
bd221f9f82afb6 James Morse    2025-11-19  284  
bd221f9f82afb6 James Morse    2025-11-19  285  	return 0;
bd221f9f82afb6 James Morse    2025-11-19  286  }
bd221f9f82afb6 James Morse    2025-11-19  287  EXPORT_SYMBOL(mpam_register_requestor);
bd221f9f82afb6 James Morse    2025-11-19  288  
01fb4b8224726a James Morse    2025-11-19  289  static struct mpam_class *
01fb4b8224726a James Morse    2025-11-19  290  mpam_class_alloc(u8 level_idx, enum mpam_class_types type)
01fb4b8224726a James Morse    2025-11-19  291  {
01fb4b8224726a James Morse    2025-11-19  292  	struct mpam_class *class;
01fb4b8224726a James Morse    2025-11-19  293  
01fb4b8224726a James Morse    2025-11-19 @294  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  295  
bf4afc53b77aea Linus Torvalds 2026-02-21  296  	class = kzalloc_obj(*class);
01fb4b8224726a James Morse    2025-11-19  297  	if (!class)
01fb4b8224726a James Morse    2025-11-19  298  		return ERR_PTR(-ENOMEM);
01fb4b8224726a James Morse    2025-11-19  299  	init_garbage(&class->garbage);
01fb4b8224726a James Morse    2025-11-19  300  
01fb4b8224726a James Morse    2025-11-19  301  	INIT_LIST_HEAD_RCU(&class->components);
01fb4b8224726a James Morse    2025-11-19  302  	/* Affinity is updated when ris are added */
01fb4b8224726a James Morse    2025-11-19  303  	class->level = level_idx;
01fb4b8224726a James Morse    2025-11-19  304  	class->type = type;
01fb4b8224726a James Morse    2025-11-19  305  	INIT_LIST_HEAD_RCU(&class->classes_list);
c891bae66423bc James Morse    2025-11-19  306  	ida_init(&class->ida_csu_mon);
c891bae66423bc James Morse    2025-11-19  307  	ida_init(&class->ida_mbwu_mon);
01fb4b8224726a James Morse    2025-11-19  308  
01fb4b8224726a James Morse    2025-11-19  309  	list_add_rcu(&class->classes_list, &mpam_classes);
01fb4b8224726a James Morse    2025-11-19  310  
01fb4b8224726a James Morse    2025-11-19  311  	return class;
01fb4b8224726a James Morse    2025-11-19  312  }
01fb4b8224726a James Morse    2025-11-19  313  
01fb4b8224726a James Morse    2025-11-19  314  static void mpam_class_destroy(struct mpam_class *class)
01fb4b8224726a James Morse    2025-11-19  315  {
01fb4b8224726a James Morse    2025-11-19 @316  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  317  
01fb4b8224726a James Morse    2025-11-19  318  	list_del_rcu(&class->classes_list);
01fb4b8224726a James Morse    2025-11-19  319  	add_to_garbage(class);
01fb4b8224726a James Morse    2025-11-19  320  }
01fb4b8224726a James Morse    2025-11-19  321  
01fb4b8224726a James Morse    2025-11-19  322  static struct mpam_class *
01fb4b8224726a James Morse    2025-11-19  323  mpam_class_find(u8 level_idx, enum mpam_class_types type)
01fb4b8224726a James Morse    2025-11-19  324  {
01fb4b8224726a James Morse    2025-11-19  325  	struct mpam_class *class;
01fb4b8224726a James Morse    2025-11-19  326  
01fb4b8224726a James Morse    2025-11-19 @327  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  328  
01fb4b8224726a James Morse    2025-11-19  329  	list_for_each_entry(class, &mpam_classes, classes_list) {
01fb4b8224726a James Morse    2025-11-19  330  		if (class->type == type && class->level == level_idx)
01fb4b8224726a James Morse    2025-11-19  331  			return class;
01fb4b8224726a James Morse    2025-11-19  332  	}
01fb4b8224726a James Morse    2025-11-19  333  
01fb4b8224726a James Morse    2025-11-19  334  	return mpam_class_alloc(level_idx, type);
01fb4b8224726a James Morse    2025-11-19  335  }
01fb4b8224726a James Morse    2025-11-19  336  
01fb4b8224726a James Morse    2025-11-19  337  static struct mpam_component *
01fb4b8224726a James Morse    2025-11-19  338  mpam_component_alloc(struct mpam_class *class, int id)
01fb4b8224726a James Morse    2025-11-19  339  {
01fb4b8224726a James Morse    2025-11-19  340  	struct mpam_component *comp;
01fb4b8224726a James Morse    2025-11-19  341  
01fb4b8224726a James Morse    2025-11-19 @342  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  343  
bf4afc53b77aea Linus Torvalds 2026-02-21  344  	comp = kzalloc_obj(*comp);
01fb4b8224726a James Morse    2025-11-19  345  	if (!comp)
01fb4b8224726a James Morse    2025-11-19  346  		return ERR_PTR(-ENOMEM);
01fb4b8224726a James Morse    2025-11-19  347  	init_garbage(&comp->garbage);
01fb4b8224726a James Morse    2025-11-19  348  
01fb4b8224726a James Morse    2025-11-19  349  	comp->comp_id = id;
01fb4b8224726a James Morse    2025-11-19  350  	INIT_LIST_HEAD_RCU(&comp->vmsc);
01fb4b8224726a James Morse    2025-11-19  351  	/* Affinity is updated when RIS are added */
01fb4b8224726a James Morse    2025-11-19  352  	INIT_LIST_HEAD_RCU(&comp->class_list);
01fb4b8224726a James Morse    2025-11-19  353  	comp->class = class;
01fb4b8224726a James Morse    2025-11-19  354  
01fb4b8224726a James Morse    2025-11-19  355  	list_add_rcu(&comp->class_list, &class->components);
01fb4b8224726a James Morse    2025-11-19  356  
01fb4b8224726a James Morse    2025-11-19  357  	return comp;
01fb4b8224726a James Morse    2025-11-19  358  }
01fb4b8224726a James Morse    2025-11-19  359  
09b89d2a72f37b James Morse    2025-11-19  360  static void __destroy_component_cfg(struct mpam_component *comp);
09b89d2a72f37b James Morse    2025-11-19  361  
01fb4b8224726a James Morse    2025-11-19  362  static void mpam_component_destroy(struct mpam_component *comp)
01fb4b8224726a James Morse    2025-11-19  363  {
01fb4b8224726a James Morse    2025-11-19  364  	struct mpam_class *class = comp->class;
01fb4b8224726a James Morse    2025-11-19  365  
01fb4b8224726a James Morse    2025-11-19 @366  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  367  
09b89d2a72f37b James Morse    2025-11-19  368  	__destroy_component_cfg(comp);
09b89d2a72f37b James Morse    2025-11-19  369  
01fb4b8224726a James Morse    2025-11-19  370  	list_del_rcu(&comp->class_list);
01fb4b8224726a James Morse    2025-11-19  371  	add_to_garbage(comp);
01fb4b8224726a James Morse    2025-11-19  372  
01fb4b8224726a James Morse    2025-11-19  373  	if (list_empty(&class->components))
01fb4b8224726a James Morse    2025-11-19  374  		mpam_class_destroy(class);
01fb4b8224726a James Morse    2025-11-19  375  }
01fb4b8224726a James Morse    2025-11-19  376  
01fb4b8224726a James Morse    2025-11-19  377  static struct mpam_component *
01fb4b8224726a James Morse    2025-11-19  378  mpam_component_find(struct mpam_class *class, int id)
01fb4b8224726a James Morse    2025-11-19  379  {
01fb4b8224726a James Morse    2025-11-19  380  	struct mpam_component *comp;
01fb4b8224726a James Morse    2025-11-19  381  
01fb4b8224726a James Morse    2025-11-19 @382  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  383  
01fb4b8224726a James Morse    2025-11-19  384  	list_for_each_entry(comp, &class->components, class_list) {
01fb4b8224726a James Morse    2025-11-19  385  		if (comp->comp_id == id)
01fb4b8224726a James Morse    2025-11-19  386  			return comp;
01fb4b8224726a James Morse    2025-11-19  387  	}
01fb4b8224726a James Morse    2025-11-19  388  
01fb4b8224726a James Morse    2025-11-19  389  	return mpam_component_alloc(class, id);
01fb4b8224726a James Morse    2025-11-19  390  }
01fb4b8224726a James Morse    2025-11-19  391  
01fb4b8224726a James Morse    2025-11-19  392  static struct mpam_vmsc *
01fb4b8224726a James Morse    2025-11-19  393  mpam_vmsc_alloc(struct mpam_component *comp, struct mpam_msc *msc)
01fb4b8224726a James Morse    2025-11-19  394  {
01fb4b8224726a James Morse    2025-11-19  395  	struct mpam_vmsc *vmsc;
01fb4b8224726a James Morse    2025-11-19  396  
01fb4b8224726a James Morse    2025-11-19 @397  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  398  
bf4afc53b77aea Linus Torvalds 2026-02-21  399  	vmsc = kzalloc_obj(*vmsc);
01fb4b8224726a James Morse    2025-11-19  400  	if (!vmsc)
01fb4b8224726a James Morse    2025-11-19  401  		return ERR_PTR(-ENOMEM);
01fb4b8224726a James Morse    2025-11-19  402  	init_garbage(&vmsc->garbage);
01fb4b8224726a James Morse    2025-11-19  403  
01fb4b8224726a James Morse    2025-11-19  404  	INIT_LIST_HEAD_RCU(&vmsc->ris);
01fb4b8224726a James Morse    2025-11-19  405  	INIT_LIST_HEAD_RCU(&vmsc->comp_list);
01fb4b8224726a James Morse    2025-11-19  406  	vmsc->comp = comp;
01fb4b8224726a James Morse    2025-11-19  407  	vmsc->msc = msc;
01fb4b8224726a James Morse    2025-11-19  408  
01fb4b8224726a James Morse    2025-11-19  409  	list_add_rcu(&vmsc->comp_list, &comp->vmsc);
01fb4b8224726a James Morse    2025-11-19  410  
01fb4b8224726a James Morse    2025-11-19  411  	return vmsc;
01fb4b8224726a James Morse    2025-11-19  412  }
01fb4b8224726a James Morse    2025-11-19  413  
01fb4b8224726a James Morse    2025-11-19  414  static void mpam_vmsc_destroy(struct mpam_vmsc *vmsc)
01fb4b8224726a James Morse    2025-11-19  415  {
01fb4b8224726a James Morse    2025-11-19  416  	struct mpam_component *comp = vmsc->comp;
01fb4b8224726a James Morse    2025-11-19  417  
01fb4b8224726a James Morse    2025-11-19 @418  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  419  
01fb4b8224726a James Morse    2025-11-19  420  	list_del_rcu(&vmsc->comp_list);
01fb4b8224726a James Morse    2025-11-19  421  	add_to_garbage(vmsc);
01fb4b8224726a James Morse    2025-11-19  422  
01fb4b8224726a James Morse    2025-11-19  423  	if (list_empty(&comp->vmsc))
01fb4b8224726a James Morse    2025-11-19  424  		mpam_component_destroy(comp);
01fb4b8224726a James Morse    2025-11-19  425  }
01fb4b8224726a James Morse    2025-11-19  426  
01fb4b8224726a James Morse    2025-11-19  427  static struct mpam_vmsc *
01fb4b8224726a James Morse    2025-11-19  428  mpam_vmsc_find(struct mpam_component *comp, struct mpam_msc *msc)
01fb4b8224726a James Morse    2025-11-19  429  {
01fb4b8224726a James Morse    2025-11-19  430  	struct mpam_vmsc *vmsc;
01fb4b8224726a James Morse    2025-11-19  431  
01fb4b8224726a James Morse    2025-11-19 @432  	lockdep_assert_held(&mpam_list_lock);
01fb4b8224726a James Morse    2025-11-19  433  
01fb4b8224726a James Morse    2025-11-19  434  	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
01fb4b8224726a James Morse    2025-11-19  435  		if (vmsc->msc->id == msc->id)
01fb4b8224726a James Morse    2025-11-19  436  			return vmsc;
01fb4b8224726a James Morse    2025-11-19  437  	}
01fb4b8224726a James Morse    2025-11-19  438  
01fb4b8224726a James Morse    2025-11-19  439  	return mpam_vmsc_alloc(comp, msc);
01fb4b8224726a James Morse    2025-11-19  440  }
01fb4b8224726a James Morse    2025-11-19  441  

:::::: The code at line 294 was first introduced by commit
:::::: 01fb4b8224726aa0f2170b63e4685cf0eec85d8d arm_mpam: Add the class and component structures for firmware described ris

:::::: TO: James Morse <james.morse@arm.com>
:::::: CC: Catalin Marinas <catalin.marinas@arm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
