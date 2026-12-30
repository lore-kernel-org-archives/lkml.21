Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637683;
	b=ymclpuLmTy8dRVglwZ7Bp6WbJbsF1Sh8B0brTVuXR04cYcsOJzVl8c3GqV88hYF1YvIe
	 eDUwfRvFC/B6k+MigaNX+ngUIbWuMEh3AAnKHI/uyzAkqpSaT2csiGVWNHrfLCon5YsaD
	 B4NfYE8DseZiijUAjAW6VxrSm5PFOd4fBvmkdkV+IPd7T/6mlaLCorF9vfRXIQ8LRYdKE
	 +MomlntZh2W49mAIhYZTZBEfs0KhElORH5emk6tFLkHLcrcD0nLxjHQmeTyrq3qGzCrYm
	 79p+Bevoc8udbnr9ST5uLpj/M+kl7x5WIPDhfGKFEUyTx9BIbRY8DediRGDVSVr4KjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=Bv4KNRwbBLgoJOKmwCSXMBdAOZtD76jJF3+NfzbxHwA=;
	b=WKnYdZOqKvJsBG+5RVEIEqRyoyq4W+c7fiK5xuJ9txYV/ApxLDnBbc+cbSqvfFV6S/mK
	 QQfoPNJeLaSaJRuCKLirM8tIUYcaERNaizyPM01B+IA2tex5lgNAF6R8MhECEYE+KNMsm
	 3H+WNV+ZcNIfYjLXfCWiFvaHLJUMeknyeneAjqi2D+wrynPPY3dqkAHKq3GJETNorPuRa
	 Y6mrpkVci2xoJRtyM0bRrq8fy12XeANUGyLij5wx0L3BDGAi2iebcKBQrq1TrVlvb/vGS
	 duMaMoGAKYsoBMmBQKWY1qA/eQVwBBMhKYMza3JtyJtfcBeu7lX33wT6IoqCna7+8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=shVjNRpr;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF84606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=shVjNRpr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Bv4KNRwbBLgoJOKmwCSXMBdAOZtD76jJF3+NfzbxHwA=;
  b=shVjNRprLEmjFWH/6AZmcsCKOrSeQEsymrA0uqUIkBVAwfNgert826JV
   rzhSr0iIX7d1zNa3S+RwW5eI33qLKB2MkrHFP+yQEZPdxNZd/w9mk8wKV
   VouyKEWSs3qUbxPSMJtS8H1l3tkVYNFVpxIz6HneMWHMFiytzHL/NkbEg
   0=;
X-CSE-ConnectionGUID: 0xyiPRx6QECVcnxpRLcxqg==
X-CSE-MsgGUID: WofUp6/IQQaazV6/ELlwbA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,136,1794870000"; 
   d="scan'208";a="312270688"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 14:34:39 +0100
Date: Wed, 30 Dec 2026 14:34:38 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ashutosh Dixit <ashutosh.dixit@intel.com>
cc: =?ISO-8859-15?Q?Thomas_Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, 
    Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20: xe_reg_whitelist_oa_regs()
 asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock) or
 __must_hold_shared(&gt->oa.gt_lock); check prototype (fwd)
Message-ID: <8c9d8f8e-f1a5-7291-b55f-257b72c6f448@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1452460911-1798637679=:5684"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1452460911-1798637679=:5684
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 13:45:59 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20:
    xe_reg_whitelist_oa_regs() asserts &gt->oa.gt_lock is held but lacks
    __must_hold(&gt->oa.gt_lock) or __must_hold_shared(&gt->oa.gt_lock); check
    prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Ashutosh Dixit <ashutosh.dixit@intel.com>
CC: "Thomas Hellström" <thomas.hellstrom@linux.intel.com>
CC: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: ef78e2a22f72c892fd6663f0760abd208d49a3e2 drm/xe/rtp: Ensure locking/ref counting for OA whitelists
date:   6 months ago
:::::: branch date: 11 hours ago
:::::: commit date: 6 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230133832.yOEzMqMC-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ef78e2a22f72 ("drm/xe/rtp: Ensure locking/ref counting for OA whitelists")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230133832.yOEzMqMC-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20: xe_reg_whitelist_oa_regs() asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock) or __must_hold_shared(&gt->oa.gt_lock); check prototype
>> drivers/gpu/drm/xe/xe_reg_whitelist.c:277:1-20: xe_reg_dewhitelist_oa_regs() asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock) or __must_hold_shared(&gt->oa.gt_lock); check prototype

vim +258 drivers/gpu/drm/xe/xe_reg_whitelist.c

b422babd77fac2c Ashutosh Dixit 2026-06-15  246
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  247  /**
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  248   * xe_reg_whitelist_oa_regs - whitelist oa registers for gt
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  249   * @gt: gt to whitelist oa registers for
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  250   *
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  251   * Whitelist OA registers by resetting RING_FORCE_TO_NONPRIV_DENY
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  252   */
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  253  void xe_reg_whitelist_oa_regs(struct xe_gt *gt)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  254  {
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  255  	struct xe_hw_engine *hwe;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  256  	enum xe_hw_engine_id id;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  257
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15 @258  	lockdep_assert_held(&gt->oa.gt_lock);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  259  	if (gt->oa.whitelist_count++)
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  260  		return;
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  261
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  262  	for_each_hw_engine(hwe, gt, id)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  263  		__whitelist_oa_regs(hwe, true);
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  264  }
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  265
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  266  /**
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  267   * xe_reg_dewhitelist_oa_regs - dewhitelist oa registers for gt
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  268   * @gt: gt to dewhitelist oa registers for
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  269   *
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  270   * Dewhitelist OA registers by setting RING_FORCE_TO_NONPRIV_DENY
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  271   */
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  272  void xe_reg_dewhitelist_oa_regs(struct xe_gt *gt)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  273  {
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  274  	struct xe_hw_engine *hwe;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  275  	enum xe_hw_engine_id id;
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  276
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15 @277  	lockdep_assert_held(&gt->oa.gt_lock);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  278  	xe_assert(gt_to_xe(gt), gt->oa.whitelist_count);
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  279  	if (--gt->oa.whitelist_count)
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  280  		return;
ef78e2a22f72c89 Ashutosh Dixit 2026-06-15  281
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  282  	for_each_hw_engine(hwe, gt, id)
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  283  		__whitelist_oa_regs(hwe, false);
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  284  }
ebba7ce65252a4a Ashutosh Dixit 2026-06-15  285

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-1452460911-1798637679=:5684--
