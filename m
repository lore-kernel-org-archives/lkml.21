Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540920;
	b=3a96N3MLHp9uOOj3/fIuFrShp6GfG7Pkcpiid/0p2i0uW5jiP8HCI7xmiYbosccNVz2d
	 dva9larLjUzqZZFG2S40AuHdgqWMgbGeBAwwPkTOODdJY4ZUMnONZ536CBw3p/nQG8jUF
	 o0bbAxV0insioy+fYDcaN8z6DeTnoiMJPJlC5KDUfGIZ9RswIpLWMXECwD9n/0h/4flsI
	 61JdD0G+YPwly/CAatQdvnu7E2riVeh19L259IjUjrkfFEoyta2eyO3bFfqr8RvelLjh+
	 ky9WzDvpyWbN4+0oh6cTyvNQM2NMGFF3bSmVZz4PLCQzgMgOmy7yPLuJ73NB7WD1X8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540920;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=KHMs+tC89DAJRg8KtLPdIIRr8DCHusMElaDgu1lPzSU=;
	b=stUM+YOU6SLewO8fMU1w/H7DP5qrbpYTsmxfaeBvSgdj89JcUf4XGR711YSRW/Kr6qES
	 c8YygAjVj25iUWPbEhehkCbjrr7CtY7zPdUG3DuclcTRW3wrh7G6Oeb2d3TjSI+roT9fX
	 ixEnWuKYroISkA/YdcTeLRdBFQDpfzR7xoDuNn66moEvGVaDPtI4z8JomYGMUCTv0zMOz
	 2TEgpdlQbHJ/B90qNTB88MOjFiyV6scspJFL1SLnQWkYIcOjdtByth+Vuka0d40jP0tg9
	 Dg+EgpDBAg+MtifJwA4EPsXEoDlLLmN/o1fR75Pm3+fyLMFsiHLZU7NZwI4wbJAgdow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PzHMcEGk;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CE03606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CE03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=PzHMcEGk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=KHMs+tC89DAJRg8KtLPdIIRr8DCHusMElaDgu1lPzSU=;
  b=PzHMcEGkPNdybb7HehmDKQDTTCOLgEpbsOGhapJRX+pdAsJYxISgI950
   pKZLPDM+Zmema6bzu9AnXScqHnnKwY8w0dKFscqlL9gGqtZV96VDQRtn1
   CR2gQbDTHTqKxIp7pzCW9V+E4yGPDygeJOhuRLDLPx8YnQBCT/y8NOmdU
   4=;
X-CSE-ConnectionGUID: GpzQEClQQ8yFjEpSD5KlDQ==
X-CSE-MsgGUID: HkUVP7SbSxyEJYncKr8jDA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166670081"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 11:41:56 +0100
Date: Tue, 29 Dec 2026 11:41:55 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20:
 pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held
 but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)) (fwd)
Message-ID: <477a4311-8b11-c212-7cc0-be86da92fe95@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1144099211-1798540916=:4079"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1144099211-1798540916=:4079
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 10:46:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2202:1-20:
    pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held
    but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 4f91e3a5b79f3962acff8038dfb89394496faa7d drm/xe/pf: Extract helpers for bulk EQ/PT provisioning
date:   9 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 9 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229104154.vl369Liz-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4f91e3a5b79f ("drm/xe/pf: Extract helpers for bulk EQ/PT provisioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229104154.vl369Liz-lkp@intel.com/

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
--8323329-1144099211-1798540916=:4079--
