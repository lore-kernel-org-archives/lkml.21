Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626850;
	b=IQpYnp8WAEXzlt3ZUKxhIdCqh5NRlfSTiqipYgEClPxrVstRr2AgiXw4X6FzuUg16W03
	 +FKo5/dFQDun8qR5UjDYI6L44cfYvAbxl8XifTJl1V8/bFdocJi/0xukPOcGDA8hlEd6N
	 RPsOJXwB6PpfHPKqcJmB8DmayCJfEDJkWxFjyw+rbjOy5aXhODePxgJFXyRsEBydYbYRX
	 sEC2ltGZIR01D4aQG93KCsyqiX46olbPf1WlevUTLWkV70cYVejyftzzvYsZjvN9MxZcl
	 KlmBqYFzU+UgTpwCDmBXkQPNgYehkFrSgCV/1euYC9dAGIEAWYiofMEc24x5lhSwVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626850;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=RxiVm7EkfABVKbFYMwOw7EBy+FXUWh6tBf8iO6RrPF8=;
	b=K/tJ21YR20sOOF6o7o9wSNsW8VEFEdsB9U55fiQV2n6uZYOuMskyjltZliBZTHL8ifeq
	 0tXob0LYwfOZXKPHGUwmBQmuYnBYqhjDM2PzpXY0w8VtFgvIJMdRRfgIxS15dornwoUZP
	 KUuV/oMsUGA460zDzEzO71Dos7WNMTusfsP8ZVlLIUwukTWTgG/TxPXenHdiOiXzctr9u
	 YRO11WCvoZ8/vZAZiTqLgEqdYJHl6MfqustrqgIHq9AOw/cC8tARqLCusy2BXLfnNvFMS
	 B8HHJ0VTgViqbDw6JFa0qCc+2Bp7FxeIwjNGukQPwWVHQ/Kj9pTBHqRMXXtOFeFA3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IbBLuFJg;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F64606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F64606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=IbBLuFJg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=RxiVm7EkfABVKbFYMwOw7EBy+FXUWh6tBf8iO6RrPF8=;
  b=IbBLuFJgP0deJnQFs1H9gEWhC6jy5fh4wo3EzpYMULjJHHpm7VgDaNCn
   WxxN7+FXLewDBrqXHn8WzefGC1uCPDFpGnXFMsIYFX/9ugiSUi6qxIlDi
   dxrATD1WWcl51vZykWHwLYV9Hjo5Sgjly2oXEcetmcP2ETQsRgf+s/TP2
   E=;
X-CSE-ConnectionGUID: WsLN10w/QcarXZLPDUeJzw==
X-CSE-MsgGUID: DHs/URQqSQ6th9cR40PRrA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="166725727"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 11:34:07 +0100
Date: Wed, 30 Dec 2026 11:34:06 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
 xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt))
 or __must_hold_shared(xe_gt_sriov_pf_master_mut... (fwd)
Message-ID: <d938d33c-762d-1385-e1cc-7c6523fe55da@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-294449046-1798626846=:14284"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-294449046-1798626846=:14284
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check the callsites.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 11:11:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20:
    xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mut...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 83c02a7f4eca41d577ee547bef4245c19a766f7a drm/xe/pf: Add _locked variants of the VF PT config functions
date:   1 year, 2 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 1 year, 2 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230110146.u05ogPG3-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 83c02a7f4eca ("drm/xe/pf: Add _locked variants of the VF PT config functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230110146.u05ogPG3-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:236:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:367:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:402:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:414:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:741:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:752:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:784:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1043:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1054:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1085:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1297:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1308:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1442:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1789:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1853:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1891:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1985:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2070:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1853 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1836
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1837  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1838   * xe_gt_sriov_pf_config_set_preempt_timeout_locked() - Configure PF/VF preemption timeout.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1839   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1840   * @vfid: the PF or VF identifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1841   * @preempt_timeout: requested preemption timeout in microseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1842   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1843   * This function can only be called on PF with the master mutex hold.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1844   * It will log the provisioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1845   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1846   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1847   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1848  int xe_gt_sriov_pf_config_set_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1849  						     u32 preempt_timeout)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1850  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1851  	int err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1852
83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1853  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1854
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1855  	err = pf_provision_preempt_timeout(gt, vfid, preempt_timeout);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1856
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1857  	return pf_config_set_u32_done(gt, vfid, preempt_timeout,
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1858  				      pf_get_preempt_timeout(gt, vfid),
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1859  				      "preemption timeout", preempt_timeout_unit, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1860  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1861
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1862  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1863   * xe_gt_sriov_pf_config_set_preempt_timeout() - Configure PF/VF preemption timeout.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1864   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1865   * @vfid: the PF or VF identifier
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1866   * @preempt_timeout: requested preemption timeout in microseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1867   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1868   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1869   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1870   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1871   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1872  int xe_gt_sriov_pf_config_set_preempt_timeout(struct xe_gt *gt, unsigned int vfid,
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1873  					      u32 preempt_timeout)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1874  {
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1875  	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1876
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1877  	return xe_gt_sriov_pf_config_set_preempt_timeout_locked(gt, vfid, preempt_timeout);
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1878  }
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1879
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1880  /**
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1881   * xe_gt_sriov_pf_config_get_preempt_timeout_locked() - Get PF/VF preemption timeout.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1882   * @gt: the &xe_gt
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1883   * @vfid: the PF or VF identifier
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1884   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1885   * This function can only be called on PF with the master mutex hold.
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1886   *
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1887   * Return: preemption timeout in microseconds (or 0 if infinity).
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1888   */
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1889  u32 xe_gt_sriov_pf_config_get_preempt_timeout_locked(struct xe_gt *gt, unsigned int vfid)
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1890  {
83c02a7f4eca41d Michal Wajdeczko 2025-10-30 @1891  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1892
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1893  	return pf_get_preempt_timeout(gt, vfid);
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1894  }
83c02a7f4eca41d Michal Wajdeczko 2025-10-30  1895

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-294449046-1798626846=:14284--
