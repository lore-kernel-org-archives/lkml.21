Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610340;
	b=VqCZFsGxmVAaI2BYqe2Ixpt0vyzOBY9JYNzEmrXhbLZ4VVXahmhDiXdm4p1P4wZAIzCQ
	 ZBIOConx+Gqck47z+iEoqfeKHLrrrxj2hjLf6AJNJoy1BcJHGNInZem/o8N5ho2SoxJcS
	 UAmiBsyTCv1kHHKjH+U4/tCe8GfOc5CcCbu4xhYDXZTvwSqFi3qMASDp7tmxXWrvthI+P
	 pnUbD5iTG5Nx3GFpiCQl82ntuyxt2wf2PE/On6iLLhWEGhSuI7N2sq9e/XSNzl02VnXHO
	 lJHwZM62MevUUeUKc+RhBOssc6tv1/1DEwKWIDhhFTJUElHeLZRe2rKF6HDDdLiUhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610340;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=Tb4/36K/qkTHaFDPJpx8+3o/+Mx6Kr/n+gEYweNU4EM=;
	b=mdI18snyyzq6WWU1JqfalPHvwrsYpLo7V8fm+OYs4/AsncMMHKLZCAg37ZVXw6Jrq0Jl
	 yc9jL00WfY3uh0ERFYoiUlJJtcka4DZtb2UioOFRipPJkte0tmnhdoToMv6b+KWPLNVjt
	 bHLnmd8b1EDE9gqY0PGJ/2jiJ7zWQ8O5Tc4q+uJbC+8GM2VQO+mnSx6HeBJzRp+lvZZgL
	 hdhCs1teY4MEFaPShjo0gZCGted9l3YKbdRASoqCztFL+A1SgDwoXvNNeQ0yXjfSKf3We
	 yYQjpgTxrhf9cvBHLjFOtgFtY65udBOdoQ09Cs9BCHDCgBlq5oGXc6dhyEFV2xM3uOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Y5aXrodu;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C6E606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Y5aXrodu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Tb4/36K/qkTHaFDPJpx8+3o/+Mx6Kr/n+gEYweNU4EM=;
  b=Y5aXrodu1E3PmlyZijbM+IJlpTFkl6ZTLvq9biHHzcqH2/DD7Q1GOwSi
   hISJChOFcWR2qsdk5ZIdKHz1aW8bVzVs+Ctyr3Rai4W5yzOQtiiR1ztAd
   rkn27nmjxMb0Q2shJ+WOSUqmG7vzJ4oofQIbyYhtAJ30JiV0q15NPzm1v
   Y=;
X-CSE-ConnectionGUID: ax6tZv45SbyE6Owl5uF6pA==
X-CSE-MsgGUID: bMXKGPplSSalpGoi4FTTeg==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="312235358"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:58:58 +0100
Date: Wed, 30 Dec 2026 06:58:57 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Ashutosh Dixit <ashutosh.dixit@intel.com>, 
    =?ISO-8859-15?Q?Thomas_Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, 
    Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_reg_whitelist.c:258:1-20: xe_reg_whitelist_oa_regs()
 asserts &gt->oa.gt_lock is held but lacks __must_hold(&gt->oa.gt_lock) or
 __must_hold_shared(&gt->oa.gt_lock); check prototype (fwd)
Message-ID: <fb749485-43b2-423-733a-a584e17c92cb@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-980684706-1798610338=:4147"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-980684706-1798610338=:4147
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 04:21:52 +0100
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
:::::: branch date: 2 hours ago
:::::: commit date: 6 months ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230041132.9wYk29yS-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ef78e2a22f72 ("drm/xe/rtp: Ensure locking/ref counting for OA whitelists")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230041132.9wYk29yS-lkp@intel.com/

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
--8323329-980684706-1798610338=:4147--
