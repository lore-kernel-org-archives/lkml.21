Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798881009;
	b=RYmScze6jUDiwHxgfP22CbXlmlObFD5tmbfEm0guMdP1byclB+hUmd6tsvbkbG87jMaE
	 Rfr7/jcCsfxkP1a/gZe/KtOax8NvhX1l70fdIdMswrFfuBm+LIyoU5kfL60GOa+0QKmwD
	 H5PcRj6jlABIWCK3pkKmeaEHo9pI5aVPyHedvSX6lExqI3W2kntTjxnQm3Hv600xeNQrg
	 QbqNINBb3SmuKos9OLIqNaFXYkJqF1KydCueoIWRvzdFXkz+hdnHTZPEtqcCBtPHZzEgy
	 Kwsb5UKsPIbXJkiI2qDvGHrkTpTvf19zcPcC1T3oatLLcvAk7oRwoxXhiyerpg+Zpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798881009;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Her9Xs4QyxB0bAmCsMvitrnEyGObNQU6KhOl9Uowx1w=;
	b=q5xAVmejewmP+4+uoGb3Vc8+zVWtunZ3idjcb2BdBxmuhNoFiiYjL6F+5me4cjIju8ey
	 mkLq5Qp1jutEfTvGXy2EnWtHwQGrtc/J7quTn0OvDO/Ghf+nbB4riU8Pmpu4TvDjVbDfz
	 FdTuKibtaWHWF6EX2z+czVzMCxl2+n8A7hRsgIexttQZTIbORAq+FpbJGUsbbJwjKxD+2
	 cuwKTWNLNbwUanI6UzTO6LqQwqkOgzlACZIzwv/R6aVC+VV7Mo6gllzir9kpy4rpVJs8v
	 iK6iRd91iyi8MvEwsEwMigTgvzHrRTsVYoA8VYKyEbn6cNx8cfx0xxHEgEGOtJKYDAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBaS3rAg;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68FB8606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 09:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68FB8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fBaS3rAg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798881009; x=1830417009;
  h=date:from:to:cc:subject:message-id;
  bh=DNJuGxVoKCmEjWmVEcLwgtQK3Rwq3d+9kB0B632JBRs=;
  b=fBaS3rAgALttglT7Y2qv+dc6fW83v8W8HmOdye9GDRMQIGg96I8uZ8Zz
   XvdqH90A19H1NjRHr7OC/x1/20BAeqmJ7hEq7k1bYz+ap/xf+TpxSJRz1
   qnbFfn0VD1hAjAP5K5ri4TGuW3rkrT890m1AO67Obdknb2+PP9nTm4Vgx
   seMJboahHkZCCDpq5JeRoI01olMnlqOdq0WIcAYtTCeJGzeg2DWdcJh4w
   5uYylxtNzzU0ySGbv09p4ueJNUhfjdO5DofUU9x4G2Xk3FbmOkMq5AX5y
   OFob+mYn1M+hKF6i216TgmkSgmhw9nGauQHJacnTrl3c+VTO43qSIVxVr
   g==;
X-CSE-ConnectionGUID: MNjhWr67S3ap1+SHWCYkBA==
X-CSE-MsgGUID: M2KJlW2vTWyuxkFoN5ZK0w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2450279"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="2450279"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 01:10:09 -0800
X-CSE-ConnectionGUID: 7cdvtWhCSdaEkYVFjHdS3g==
X-CSE-MsgGUID: fRQZ/Y0KTjC5pLf3ndZQEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21690475"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 02 Jan 2027 01:10:08 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjv7l-000000001DH-0ack;
	Sat, 02 Jan 2027 09:10:05 +0000
Date: Sat, 02 Jan 2027 10:09:43 +0100
From: kernel test robot <lkp@intel.com>
To: Matt DeVillier <matt.devillier@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 "Tzung-Bi Shih" <tzungbi@kernel.org>
Subject: drivers/power/supply/cros_charge-control.c:129:1-20:
 cros_chctl_set_default_state() asserts &priv->lock is held but lacks
 __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
Message-ID: <20270102100424.VmiyeuBb-lkp@intel.com>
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
commit: 4fc88ba435dadbc05990951e3f3fbd8ccd2df140 power: supply: cros_charge-control: adopt EC charge state on probe
date:   4 months ago
config: arm64-randconfig-r2102-20261230 (https://download.01.org/0day-ci/archive/20270102/20270102100424.VmiyeuBb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4fc88ba435da ("power: supply: cros_charge-control: adopt EC charge state on probe")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102100424.VmiyeuBb-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/power/supply/cros_charge-control.c:84:1-20: cros_chctl_configure_ec() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/power/supply/cros_charge-control.c:129:1-20: cros_chctl_set_default_state() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)
>> drivers/power/supply/cros_charge-control.c:143:1-20: cros_chctl_adopt_ec_mode() asserts &priv->lock is held but lacks __must_hold(&priv->lock) or __must_hold_shared(&priv->lock)

vim +129 drivers/power/supply/cros_charge-control.c

   126	
   127	static void cros_chctl_set_default_state(struct cros_chctl_priv *priv)
   128	{
 > 129		lockdep_assert_held(&priv->lock);
   130	
   131		priv->current_behaviour = POWER_SUPPLY_CHARGE_BEHAVIOUR_AUTO;
   132		priv->current_start_threshold = 0;
   133		priv->current_end_threshold = 100;
   134	}
   135	
   136	static bool cros_chctl_sustainer_limits_valid(s8 lower, s8 upper)
   137	{
   138		return lower >= 0 && upper >= 0 && lower <= 100 && upper <= 100 && lower <= upper;
   139	}
   140	
   141	static int cros_chctl_adopt_ec_mode(struct cros_chctl_priv *priv, u32 mode)
   142	{
 > 143		lockdep_assert_held(&priv->lock);
   144	
   145		switch (mode) {
   146		case CHARGE_CONTROL_NORMAL:
   147			priv->current_behaviour = POWER_SUPPLY_CHARGE_BEHAVIOUR_AUTO;
   148			return 0;
   149		case CHARGE_CONTROL_IDLE:
   150			priv->current_behaviour = POWER_SUPPLY_CHARGE_BEHAVIOUR_INHIBIT_CHARGE;
   151			return 0;
   152		case CHARGE_CONTROL_DISCHARGE:
   153			priv->current_behaviour = POWER_SUPPLY_CHARGE_BEHAVIOUR_FORCE_DISCHARGE;
   154			return 0;
   155		default:
   156			dev_warn(priv->dev, "unknown charge control mode %u\n", mode);
   157			return -EINVAL;
   158		}
   159	}
   160	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
