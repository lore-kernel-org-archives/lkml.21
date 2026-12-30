Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618800;
	b=pRpxLlmrnJ/slojItIDEd68vT8nAgDhezbhSbMQpamNg0oy3vSgHrnDv2ggMpNciTwP1
	 B/yLD7GPGIBCjnFvnU+OjQrvisR689A4qerC/aMNYUnSa2f94xI6J//ejTRH0slFY0dsg
	 Z6I+B3dCOashomJT62iqCW28cS0CumehVYjhYivgKCjC8pKQ2DPUlzOceL2i9XwCINerf
	 CUXi2y6Nk6h+7T+2lcM6z6wxYk39yx2ERbit6Tffue3jWp8H2OPPypfNNAexHLpDqxUbM
	 C3v4nXf4Em3iy5pe71mrbd9TnLaxLhwoEJoWnY4c1VS7qzKSJ8UWxGGDlXkfJ7NIoIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618800;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=391Ped4vEXrkYkrT9KXwk15+ioOdsAVOOvVf0JyKlYA=;
	b=BgcojjU1Wh9JdpAN0iKUH3O8o1evuyRKyn+iHae63ysPB9bFp/mFtMa7IMk90bzGU1CG
	 zCfkpKQSqmhCgYC5n2Q6hcp4urwBXwAMglBuYi5q5BXJ0uFPkrxtTCFb1WHAm2CfyXMBt
	 6IYlG8lOHP8uA65ue+w1P86++gSPcTzsT070hjGT3fCs+3M5YWX+W/JuUUvNRrnARgNPV
	 0a4pW60EfVygbxKCOYrG4w/I+C2/pTxKWyCMmikEsZuLoqtgfIMlFeTIsf6IxHRWVKram
	 rNs+JPa1ALTpI+rUl5J5sqQU+toDQ5nRbhFQ03SFa73SdeUG7ZWyIMpQQ56O/1pCXxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=jitUdNZw;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC74606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC74606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=jitUdNZw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=391Ped4vEXrkYkrT9KXwk15+ioOdsAVOOvVf0JyKlYA=;
  b=jitUdNZwx+ixS8bzfUX0Z7jM5yNNHYL7XdRQiOGphOlvRA5Bzdz78gm0
   1NHUJg2DLOIcWGKpeMGUsnS9eRSKuIvPYqscahIZKQ8MAsA0AX0E54DJi
   oUv3xXPvNCkOKKkDpQfsSOzxdztNwzNpbRcnEdNOO6eIMzZdedDKoWGy2
   A=;
X-CSE-ConnectionGUID: +BGkep/gTXCo5cPJJ0lyPA==
X-CSE-MsgGUID: SKTVlzp3TOyK6J94R1fn+w==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="166719679"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 09:19:57 +0100
Date: Wed, 30 Dec 2026 09:19:56 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20:
 xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt)
 is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
 __must_hold_shared(xe_gt_sriov_pf_master_mutex(... (fwd)
Message-ID: <7364a65-17d1-869a-15bb-a170a354d5b0@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1209153842-1798618797=:4147"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1209153842-1798618797=:4147
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 02:37:15 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20:
    xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts
    xe_gt_sriov_pf_master_mutex(gt) is held but lacks
    __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or
    __must_hold_shared(xe_gt_sriov_pf_master_mutex(...

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 5186df42bd5c483f4762d3be22c85759e9ba4836 drm/xe/pf: Add _locked variants of the VF EQ config functions
date:   1 year, 2 months ago
:::::: branch date: 8 hours ago
:::::: commit date: 1 year, 2 months ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261229/20261229022950.bfmdJPJJ-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5186df42bd5c ("drm/xe/pf: Add _locked variants of the VF EQ config functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229022950.bfmdJPJJ-lkp@intel.com/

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
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1750:1-20: xe_gt_sriov_pf_config_set_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
>> drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1789:1-20: xe_gt_sriov_pf_config_get_exec_quantum_locked() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt)); check prototype
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:1954:1-20: pf_reset_config_sched() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))
   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c:2039:1-20: pf_reset_config_thresholds() asserts xe_gt_sriov_pf_master_mutex(gt) is held but lacks __must_hold(xe_gt_sriov_pf_master_mutex(gt)) or __must_hold_shared(xe_gt_sriov_pf_master_mutex(gt))

vim +1750 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c

ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1733
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1734  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1735   * xe_gt_sriov_pf_config_set_exec_quantum_locked() - Configure PF/VF execution quantum.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1736   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1737   * @vfid: the PF or VF identifier
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1738   * @exec_quantum: requested execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1739   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1740   * This function can only be called on PF with the master mutex hold.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1741   * It will log the provisioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1742   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1743   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1744   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1745  int xe_gt_sriov_pf_config_set_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid,
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1746  						  u32 exec_quantum)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1747  {
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1748  	int err;
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1749
5186df42bd5c483 Michal Wajdeczko 2025-10-30 @1750  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1751
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1752  	err = pf_provision_exec_quantum(gt, vfid, exec_quantum);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1753
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1754  	return pf_config_set_u32_done(gt, vfid, exec_quantum,
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1755  				      pf_get_exec_quantum(gt, vfid),
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1756  				      "execution quantum", exec_quantum_unit, err);
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1757  }
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1758
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1759  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1760   * xe_gt_sriov_pf_config_set_exec_quantum() - Configure PF/VF execution quantum.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1761   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1762   * @vfid: the PF or VF identifier
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1763   * @exec_quantum: requested execution quantum in milliseconds (0 is infinity)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1764   *
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1765   * This function can only be called on PF.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1766   * It will log the provisioned value or an error in case of the failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1767   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1768   * Return: 0 on success or a negative error code on failure.
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1769   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1770  int xe_gt_sriov_pf_config_set_exec_quantum(struct xe_gt *gt, unsigned int vfid,
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1771  					   u32 exec_quantum)
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1772  {
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1773  	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
ac6598aed1b36d0 Michal Wajdeczko 2024-04-15  1774
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1775  	return xe_gt_sriov_pf_config_set_exec_quantum_locked(gt, vfid, exec_quantum);
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1776  }
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1777
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1778  /**
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1779   * xe_gt_sriov_pf_config_get_exec_quantum_locked() - Get PF/VF execution quantum.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1780   * @gt: the &xe_gt
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1781   * @vfid: the PF or VF identifier
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1782   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1783   * This function can only be called on PF with the master mutex hold.
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1784   *
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1785   * Return: execution quantum in milliseconds (or 0 if infinity).
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1786   */
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1787  u32 xe_gt_sriov_pf_config_get_exec_quantum_locked(struct xe_gt *gt, unsigned int vfid)
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1788  {
5186df42bd5c483 Michal Wajdeczko 2025-10-30 @1789  	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1790
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1791  	return pf_get_exec_quantum(gt, vfid);
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1792  }
5186df42bd5c483 Michal Wajdeczko 2025-10-30  1793

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1209153842-1798618797=:4147--
