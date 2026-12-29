Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530520;
	b=rNQZXt2t3fMOK2BTTQgsa5ZTvu0xvDhBINYfyVzp8forbW5qRCTPBafake6ya15EYXYR
	 SRwRFKz7tBK2skx0A5D0GCnoK4q7pcVxdqYseyYALhXV5GS7sX1UxuwzDvYIlphKuETqJ
	 Q5Vu0Wpy63wGCgk+2vIBe/CQBzKlwQ928jolsq7ut8EJAgrxtj2qhZ/QquOgo1e79Ax/W
	 +hOCHecyGd7zNHhDKoToUo6o3H3W4G8VnQ4Liinl6PWRo0SaTdESwf+KkacR0DzcklcRh
	 DQedIsNnZbyhNS87PnmSY3edvzuymffH6ycBwt0p7WUC5mh/oM+JY+G5Bv8G8SK8kDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530520;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=P5bpJB8K4P0ePavzs8h5t+cSc2IE1K8c8yo61JqYbp0=;
	b=bdzTFyPGT905QhnjxQEZxjYHKlx2nuZzjx+G9gjJHNRzxki1onhi2Pz3+NkDJhjJvHKO
	 57yzJeVXWEImjqGKl+H5FkX2N1WLJFMUHZiV2H32qamlx7f59DW5L45tBl3/QjWOmQLLB
	 fEyApvMqNFWWpbt/mf6PCtVWZklsFakK5DqykKhqG66Ezqk2ymmqQfsTbbXk2N/UlBMxn
	 PBI3rcXlvjxTYJe97TaDs/sNpvZMYbqQ3ZAWe9Tlq5LnUHGVrIu/Nj5vmsRZfb9BByEXx
	 q3vni3FY2Vj/j8xgWqbURFEtwj4lqgwSLcmi2oSuxVTSs/UJnirGfyKbitlmNtw/MSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=A90gmYbt;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDCE606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDCE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=A90gmYbt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=P5bpJB8K4P0ePavzs8h5t+cSc2IE1K8c8yo61JqYbp0=;
  b=A90gmYbt+EwGtxT5/OuBj9KjTeX/f7hol5WfKl65dCt7Ct9ApLDfvAj/
   ACeecRdfR2VNQOeQ2EKGWTH9K9SqAiSrmMhzYM/1EL3F3JMmD133/Otet
   oduIjVqnTBd3kZrps63sR+nRhfTXGnMF5E8SU/kNvxpLo/KRK6ZsULPqu
   4=;
X-CSE-ConnectionGUID: Trol8vJHS/OZX2jbFUMTuA==
X-CSE-MsgGUID: 9xjhgtRyQCOLeMKOkWx5lQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166661494"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:48:37 +0100
Date: Tue, 29 Dec 2026 08:48:36 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20:
 xe_gt_sriov_pf_config_force_sched_priority_locked() asserts
 xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt))
 or __must_hold_shared(xe_gt_sriov_pf_master_mu... (fwd)
Message-ID: <9777cb9-4cdb-3981-e892-f6206758ceb5@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1081061271-1798530517=:4079"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1081061271-1798530517=:4079
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT



---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 08:43:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20:
    xe_gt_sriov_pf_config_force_sched_priority_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mu...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: fbbf73a81b845ea6fd40688a63570298298d03c1 drm/xe/pf: Force new VFs prorities only once
date:   9 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229083832.YbIMY6NR-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fbbf73a81b84 ("drm/xe/pf: Force new VFs prorities only once")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229083832.YbIMY6NR-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:415:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:450:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:850:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:861:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:893:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1198:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1209:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1240:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1469:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1480:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1611:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1804:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1823:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2097:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2136:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2172:1-20: xe_gt_sriov_pf_config_bulk_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2312:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2350:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2386:1-20: xe_gt_sriov_pf_config_bulk_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2570:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2586:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2673:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +2570 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

7dbed0fdb18ca10 Michal Wajdeczko 2024-11-06  2552
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2553  /**
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2554   * xe_gt_sriov_pf_config_force_sched_priority_locked() - Force update scheduling priority.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2555   * @gt: the &xe_gt
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2556   * @priority: new scheduling priority to set
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2557   *
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2558   * This function allows to update cached values of the scheduling priorities of all
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2559   * VFs (and PF) as result of applying the `GUC_KLV_VGT_POLICY_SCHED_IF_IDLE`_ policy.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2560   *
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2561   * This function can only be called on PF.
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2562   */
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2563  void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority)
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2564  {
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2565  	unsigned int total_vfs = 1 + xe_gt_sriov_pf_get_totalvfs(gt);
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2566  	struct xe_gt_sriov_config *config;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2567  	unsigned int n;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2568
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2569  	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02 @2570  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2571
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2572  	for (n = 0; n < total_vfs; n++) {
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2573  		config = pf_pick_vf_config(gt, VFID(n));
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2574  		config->sched_priority = priority;
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2575  	}
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2576
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2577  	pf_config_bulk_set_u32_done(gt, PFID, 1 + total_vfs, priority,
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2578  				    pf_get_sched_priority, "scheduling priority",
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2579  				    sched_priority_unit, n, 0);
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2580  }
fbbf73a81b845ea Michal Wajdeczko 2026-04-02  2581

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1081061271-1798530517=:4079--
