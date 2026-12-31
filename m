Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718103;
	b=q4pRj9LrcjMFNPTduNK71RHfxvT9Kn9KIk1GzzcQ6Mgl6HLLWvfRXxcS3/sMxlvP7l2i
	 /0QoR0GKXWCNMGn07+K60Cq+njF9wWtQNhEz3rQXZpjmOb5X4ta5UBS3KmvMCHKDcBKix
	 ZA+pbMu7UeLSs8PjUftxkrYdmJvWMrdeNIikmCCtDjCnHHktg7qxlElX4+2UOcrykjP1Z
	 d+C3FD16pdcAnM5zpz4gxlNJ7aFijkcOgCEd8QMP15ffrH61WWAS4P2umrOeS+HKaopqR
	 fAKPqO5xtWnynUDCTl65hiBvfLj/lkyAAJDAX1Z1S07pyfj9bq6/QsJTgPokoMk5ucQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718103;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=/K2YlwmLEsT7c8JCnwARLFSHKGCJ2YJIe4jrs3aEyg8=;
	b=ZcpeYYz0faPxiVu4yCfUz7AwjdzY8e/pToXCBRrT8wgnXxb7LFzIGWJgR6y31AR+tcTX
	 zowaU0yaLuQdx/H+y7Ohr3x8BNRdz35j24koHrFXbqy0eGzP2JsDJRJE1piLqrK8beYZU
	 IfkEP4n+vCwHUF06ZTmmufdXtM4XwpAgraMrEoULtq+T+EIhEpOj9ALfJ0pe2v/GmVgM+
	 rf7LGQ8EwMHhKHqRMDBMca8l8Be4PRGxGzcl/cvOq2dDXSKXUVhE3l2UTo2h8NGI63OiT
	 KhhTCDuE4tRdAO6Dsad+fnwx2lVmUMddtojjvdu3rC1Kft4noUJ0jWGkK/1dREn8azg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=rKHkp4Sa;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4369C606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 11:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4369C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=rKHkp4Sa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=/K2YlwmLEsT7c8JCnwARLFSHKGCJ2YJIe4jrs3aEyg8=;
  b=rKHkp4SafH5D4cG/30QjphbYsLE7hlT8caOZsvr1L1Ya9FLU+EkqRsUl
   Ipjilm58S2WzmHL+B8URkuoVW/f08LfYIibWQ0y3NxVdRZvTc5g/S04dh
   lOkdGC6wVqw9fQw4pQDiudU0g7y9wrMbD6jMCioAqMTrjrsTD8bp2JY6c
   c=;
X-CSE-ConnectionGUID: OGWL0DIZSUKdzmRBN7pKZg==
X-CSE-MsgGUID: No8ldafcS4KaWj7Fs8ilJw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,138,1794870000"; 
   d="scan'208";a="312356841"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 12:54:53 +0100
Date: Thu, 31 Dec 2026 12:54:53 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20:
 xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt)
 is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))... (fwd)
Message-ID: <9e98c480-92d-637-f52c-74f0676c390@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Thu, 31 Dec 2026 11:31:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20:
    xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 267deefc46c0fdd7f1931012e2c325955be3eb97 drm/xe/pf: Add _locked variant of the doorbells bulk config function
date:   5 months ago
:::::: branch date: 33 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261231/20261231112915.VRfs804b-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 267deefc46c0 ("drm/xe/pf: Add _locked variant of the doorbells bulk config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261231112915.VRfs804b-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:879:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:890:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:922:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1244:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1255:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1286:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1417:1-20: xe_gt_sriov_pf_config_bulk_set_dbs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1532:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1543:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1674:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1817:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1867:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1886:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2187:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2226:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2253:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2420:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2458:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2485:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2685:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2701:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2886:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1417 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1398
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1399  /**
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1400   * xe_gt_sriov_pf_config_bulk_set_dbs_locked() - Provision many VFs with GuC doorbells.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1401   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1402   * @vfid: starting VF identifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1403   * @num_vfs: number of VFs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1404   * @num_dbs: requested number of GuC doorbell IDs (0 to release)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1405   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1406   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1407   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1408   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1409   */
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1410  int xe_gt_sriov_pf_config_bulk_set_dbs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1411  					      unsigned int num_vfs, u32 num_dbs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1412  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1413  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1414  	int err = 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1415
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1416  	xe_gt_assert(gt, vfid);
267deefc46c0fdd Michal Wajdeczko 2026-08-07 @1417  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1418
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1419  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1420  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1421
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1422  	for (n = vfid; n < vfid + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1423  		err = pf_provision_vf_dbs(gt, n, num_dbs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1424  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1425  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1426  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1427
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1428  	return pf_config_bulk_set_u32_done(gt, vfid, num_vfs, num_dbs,
267deefc46c0fdd Michal Wajdeczko 2026-08-07  1429  					   pf_get_vf_config_dbs,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1430  					   "GuC doorbell IDs", no_unit, n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1431  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1432

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
