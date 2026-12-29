Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529735;
	b=fXj0zT6VphQmxIoKOoedxu9dQdB5Jn97xYKukwwhavSkPq/mdZp9kvbjkKx941uww5sG
	 zc35mDNARMEgfeAy2upjgjyA+/LgpQqU8Ci/9WvjR/X+h2Ivurok8cnsdP29r6aOxxnFj
	 JwdA0upqELPY/NnWqHt4ngcKyC9U4/EEqlGUVMUmp5teVhZj7EspPGPCuP5suj5P7PsXr
	 bP6uuJeYQusAxjkX2AZ4w4uwPW1fwfdqBxg2PG/jawz0BylmH/Ky5S+4y0cisOXCvgBlZ
	 4hB/cl4LKdlj0CkmyjRt8IPM6ORBN8stG46wiFkmrAJ9n2DvRV8Lu/T7hgeXgEbiLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type;
	bh=f+KiIVVgnTYo3RVWzorq+xgRjU/0Gfqu7885Iu5xo0g=;
	b=1aZ6RkFVej30nzTuBUKQej3Ue8TFkC3csudbc5FLDWLl4tp0E35PnFHOc+BVnxs+/6IB
	 CVsn3SwK+XPcPAP6Zlbm8MFWkffEjuCQonKG8bKuScMmN132xcqxoW16Glp+/xSDlz67W
	 ZsPOiG+/sPy4JpmuRgi0Y5x7+T+YK3afoxQgI9PcNqM+vqP5+JqPRM7l5V1lF5HMCyVIE
	 v7qxZDOiTIi+e2sgQIR2MHZd0wG3sdSJ5NhlAGGoLs2iOCnOygsvPCRbH/ig3ExdDex54
	 KjrcZES8RidFa08qqeiIplR7Dn1qgFeN2TPnk8M3chxPOgcKamKFNHXtlHRRQKL50Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="eHK3rt4/";
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF87606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF87606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=eHK3rt4/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:subject:message-id:mime-version;
  bh=f+KiIVVgnTYo3RVWzorq+xgRjU/0Gfqu7885Iu5xo0g=;
  b=eHK3rt4/x0IYtDs91RH0GXpM5XklddxtKbPireWYbCAojMXl1R5Xoisr
   G2jhNW0aRXy3dJG4DrF7fpzKm8ghZ4pSy5mrzb4ZxwcSzH5m6lkdklRYr
   l50E493Zqn0mNwvv22D7iH9EqejIKPQTLbUyPHi19lorl26cZ4l8Bw0D5
   4=;
X-CSE-ConnectionGUID: Dx+z9fCqRnm1o0EXg+feWQ==
X-CSE-MsgGUID: aBkmumM6Q2uxACPhSQxLFQ==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="312149297"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:35:33 +0100
Date: Tue, 29 Dec 2026 08:35:32 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20:
 xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt)
 is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)... (fwd)
Message-ID: <2275c815-f63e-c8c0-923c-fa68f66d59bf@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1261662228-1798529733=:4079"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1261662228-1798529733=:4079
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold lets clang check the callsites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 06:39:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20:
    xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 146f25b40ce4b97b193ec19ae747629e44dfdce9 drm/xe/pf: Add locked variants of VRAM configuration functions
date:   10 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 10 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229063442.1aLxApbS-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 146f25b40ce4 ("drm/xe/pf: Add locked variants of VRAM configuration functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229063442.1aLxApbS-lkp@intel.com/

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
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1468:1-20: pf_get_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1479:1-20: pf_set_spare_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1613:1-20: pf_release_vf_config_lmem() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1754:1-20: xe_gt_sriov_pf_config_bulk_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1804:1-20: xe_gt_sriov_pf_config_get_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1823:1-20: xe_gt_sriov_pf_config_set_lmem_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2013:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2052:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2088:1-20: xe_gt_sriov_pf_config_bulk_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2228:1-20: xe_gt_sriov_pf_config_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2266:1-20: xe_gt_sriov_pf_config_get_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2302:1-20: xe_gt_sriov_pf_config_bulk_set_preempt_timeout_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2473:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2560:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1754 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1736
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1737  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1738   * xe_gt_sriov_pf_config_bulk_set_lmem_locked() - Provision many VFs with LMEM.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1739   * @gt: the &xe_gt (can't be media)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1740   * @vfid: starting VF identifier (can't be 0)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1741   * @num_vfs: number of VFs to provision
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1742   * @size: requested LMEM size
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1743   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1744   * This function can only be called on PF.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1745   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1746   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1747   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1748  int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1749  					       unsigned int num_vfs, u64 size)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1750  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1751  	unsigned int n;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1752  	int err = 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1753
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1754  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1755  	xe_gt_assert(gt, xe_device_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1756  	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
ffab82b062a8e75 Michal Wajdeczko 2025-07-13  1757  	xe_gt_assert(gt, xe_gt_is_main_type(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1758  	xe_gt_assert(gt, vfid);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1759
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1760  	if (!num_vfs)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1761  		return 0;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1762
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1763  	for (n = vfid; n < vfid + num_vfs; n++) {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1764  		err = pf_provision_vf_lmem(gt, n, size);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1765  		if (err)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1766  			break;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1767  	}
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1768
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1769  	return pf_config_bulk_set_u64_done(gt, vfid, num_vfs, size,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1770  					   pf_get_vf_config_lmem,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1771  					   "LMEM", n, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1772  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1773
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1774  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1775   * xe_gt_sriov_pf_config_bulk_set_lmem() - Provision many VFs with LMEM.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1776   * @gt: the &xe_gt (can't be media)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1777   * @vfid: starting VF identifier (can't be 0)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1778   * @num_vfs: number of VFs to provision
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1779   * @size: requested LMEM size
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1780   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1781   * This function can only be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1782   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1783   * Return: 0 on success or a negative error code on failure.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1784   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1785  int xe_gt_sriov_pf_config_bulk_set_lmem(struct xe_gt *gt, unsigned int vfid,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1786  					unsigned int num_vfs, u64 size)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1787  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1788  	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1789
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1790  	return xe_gt_sriov_pf_config_bulk_set_lmem_locked(gt, vfid, num_vfs, size);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1791  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1792
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1793  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1794   * xe_gt_sriov_pf_config_get_lmem_locked() - Get VF's LMEM quota.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1795   * @gt: the &xe_gt
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1796   * @vfid: the VF identifier (can't be 0 == PFID)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1797   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1798   * This function can only be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1799   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1800   * Return: VF's LMEM quota.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1801   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1802  u64 xe_gt_sriov_pf_config_get_lmem_locked(struct xe_gt *gt, unsigned int vfid)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1803  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1804  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1805  	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1806  	xe_gt_assert(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1807
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1808  	return pf_get_vf_config_lmem(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1809  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1810
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1811  /**
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1812   * xe_gt_sriov_pf_config_set_lmem_locked() - Provision VF with LMEM.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1813   * @gt: the &xe_gt (can't be media)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1814   * @vfid: the VF identifier (can't be 0 == PFID)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1815   * @size: requested LMEM size
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1816   *
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1817   * This function can only be called on PF.
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1818   */
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1819  int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u64 size)
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1820  {
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1821  	int err;
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1822
146f25b40ce4b97 Michal Wajdeczko 2026-02-18 @1823  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1824  	xe_gt_assert(gt, xe_device_has_lmtt(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1825  	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1826  	xe_gt_assert(gt, xe_gt_is_main_type(gt));
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1827  	xe_gt_assert(gt, vfid);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1828
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1829  	err = pf_provision_vf_lmem(gt, vfid, size);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1830
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1831  	return pf_config_set_u64_done(gt, vfid, size,
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1832  				      pf_get_vf_config_lmem(gt, vfid),
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1833  				      "LMEM", err);
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1834  }
146f25b40ce4b97 Michal Wajdeczko 2026-02-18  1835

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1261662228-1798529733=:4079--
