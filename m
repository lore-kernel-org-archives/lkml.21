Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547416;
	b=CMuufbslW1j+rI3jT9pzpxOctfe5x11LlXgl9I5QvQVlsWuK0l8RO2C3hM0dyo8Qbpyf
	 hlhZwb67Yito+wnluqrTQMACSzo7G9L3JbWecHD5JvUCK3Y2Ed58Ep8JaWH/VWHZ5mWeP
	 jMGvIQKbFNvR+FM5ElbdWSgjAdiBxK6qJiIAWjqNPqT06dW45wDPp6m7Hz22jLRRDYVS/
	 K+rbMRR9coLI/lrC9bZDIPK8hNF0H6uIwh4/iyTsYVTpwfAvtoquB+bG7VL9YntGyhdwW
	 JVTHXIV0uYJL6pR6vz8A8lQL37z8RU1gLSEK0U1wE3HqjMTf9UnGUL7DtfABXDLHuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=dXBWJLGyBe/mkepBh172QfNtxRWV7eQRZmbaH5HO+VQ=;
	b=oOZ86SCWSW9OYG9rlazAUbmzyGeYdY3qpJmxEzx2AuBZaLahCRoA4Cn7JCCMgxk3bMST
	 TMfC8HulpAFdZt3Id+/FNLn+azQ2o6imSt7dRBRnNs6cVFs1y1Tl/KRUBZyM+jtpugaD3
	 yqHFjr3tooOQP2+rUxpyz1mR9Lx9lOAO4N+boZ1bDONiH53etcQye2nUv8aHaXmSZx3qu
	 xeK/o7jGC+j1wVFR4sdKXav36hJLk2jHwaa4Wv07FvRjYWEwHeJXjHnnNBG8mZUUYSX4a
	 kTUylpkPoLdwz4DX20/ITKsP7Kx6xlOYWTyM/kt6tXJYXQaSD6sDpwsHG0tEPPZ/R5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Ut58NKZQ;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF20D606A68E
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF20D606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Ut58NKZQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=dXBWJLGyBe/mkepBh172QfNtxRWV7eQRZmbaH5HO+VQ=;
  b=Ut58NKZQr2Ka4VOX+txSFfXI94716whgxnwVwJZ1xOht2aLMHc2qOwWY
   qUgAa8FnC/w8dNHxDl2g4m1UqNW8kfrS8Bag3JGpGVbLwndsljo1Kx/y+
   V7YHddEt+4Cdw30TSlkGDZKy+GAT1OOx3srywRkCp++nYCIu0or12TZkz
   k=;
X-CSE-ConnectionGUID: stUQi9l2TAqLnqTtLeljdA==
X-CSE-MsgGUID: D9BIJWnQRaaTBdrPle3uZw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312175649"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:30:13 +0100
Date: Tue, 29 Dec 2026 13:30:12 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20:
 xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt)
 is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)... (fwd)
Message-ID: <407d97f6-8ee8-3dae-9084-cd93b4eb2337@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1381045184-1798547412=:4079"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1381045184-1798547412=:4079
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 13:20:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20:
    xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 9147b754f0a64bfbb468bb0f840ab11e71c42947 drm/xe/pf: Add _locked variant of the contexts bulk config function
date:   5 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 5 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229131545.LU2TlcuN-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9147b754f0a6 ("drm/xe/pf: Add _locked variant of the contexts bulk config function")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229131545.LU2TlcuN-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:254:1-20: pf_pick_vf_config() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:427:1-20: pf_push_vf_cfg() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:462:1-20: pf_get_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:474:1-20: pf_set_spare_ggtt() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:689:1-20: xe_gt_sriov_pf_config_bulk_set_ggtt_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:879:1-20: pf_get_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:890:1-20: pf_set_spare_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:922:1-20: pf_release_config_ctxs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1136:1-20: xe_gt_sriov_pf_config_bulk_set_ctxs_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1244:1-20: pf_get_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1255:1-20: pf_set_spare_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1286:1-20: pf_release_config_dbs() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1515:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1526:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1657:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1800:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1850:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1869:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2170:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2209:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2236:1-20: pf_bulk_set_exec_quantum() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2403:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2441:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2468:1-20: pf_bulk_set_preempt_timeout() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2668:1-20: xe_gt_sriov_pf_config_force_sched_priority_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2684:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2869:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1136 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1117
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1118  /**
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1119   * xe_gt_sriov_pf_config_bulk_set_ctxs_locked() - Provision many VFs with GuC context IDs.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1120   * @gt: the &xe_gt
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1121   * @vfid: starting VF identifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1122   * @num_vfs: number of VFs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1123   * @num_ctxs: requested number of GuC contexts IDs (0 to release)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1124   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1125   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1126   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1127   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1128   */
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1129  int xe_gt_sriov_pf_config_bulk_set_ctxs_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1130  					       unsigned int num_vfs, u32 num_ctxs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1131  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1132  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1133  	int err = 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1134
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1135  	xe_gt_assert(gt, vfid);
9147b754f0a64bf Michal Wajdeczko 2026-08-05 @1136  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1137
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1138  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1139  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1140
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1141  	for (n = vfid; n < vfid + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1142  		err = pf_provision_vf_ctxs(gt, n, num_ctxs);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1143  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1144  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1145  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1146
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1147  	return pf_config_bulk_set_u32_done(gt, vfid, num_vfs, num_ctxs,
9147b754f0a64bf Michal Wajdeczko 2026-08-05  1148  					   pf_get_vf_config_ctxs,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1149  					   "GuC context IDs", no_unit, n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1150  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1151

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1381045184-1798547412=:4079--
