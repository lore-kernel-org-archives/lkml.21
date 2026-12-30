Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638478;
	b=XtXANZ1/nCoz3ri775OrLozRDAuIOmBTyrpuqyeUbKS+npa8dOT78q/8hpuDTmpW1dlF
	 BZqfC++BVsiDtJJ4vq+j5+v452q/OEWjONCTu+tvIUyPYGg0Fp0/fsvK2sWedyG8h302t
	 pyrNtEW2X2lXyq0lbymgrtyYcAmj1Jc/UAJvdSHUzOChLp/YkQIH8aFVAOELIDAVLMN7X
	 VVsO7lcxr4HJ3VZBCk046m0J+dmQUUpvBaR0n7t+DFKMkcuX6k2i5K9xZ+BnUCmXmb371
	 uoBIXJh8GiuFkJ4ZMpbNln5LZBKP3PZHYe5XyGnVPeWvwurQ1KWiM16gRkJRyQaJ3ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ChYowFvVF6806IeuMqqVZopNILU9bVfX5GmhU7Od5XY=;
	b=M6aR+JvA+N7wf9UAxt2cyIaD7GhGZ51RBec6joL14vWsImXop8/mQHBQZ8k42mEgeluS
	 pWws+wwJwosQ2PrEcNc7axUK2ks7cOZudOd2Q0rtDzpcaUnhOeyfDeMojUjMveOfwgG48
	 MtZCZ9NnSQDWKYpTBxJd/HV0DQhmLm7rjCx9KWSsXy2qWkZWhnKcQ2AcvH9lRowvkwUJM
	 7XEsckPvIP53JgGtQn1Po/b65irNDmbPg+FdDn8ohypRnXd4ArOHkQ/9eJbwDRF79ey7l
	 mrUBLP2ZjA4SiDvj9TrvWoAufWAE+bHjLldnqUumVirOBerzEj8wnWRrABYZtLD7ZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNTjGFIr;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4523D606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:47:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4523D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNTjGFIr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798638477; x=1830174477;
  h=date:from:to:cc:subject:message-id;
  bh=ChYowFvVF6806IeuMqqVZopNILU9bVfX5GmhU7Od5XY=;
  b=KNTjGFIrl+d6zrt3EC9qs7urVg7KnofgxiktxXI5409p4tjFrnMOhmnM
   qqDHoZsZ2c0vP7ogxygfrCqogQXZuInnyf1dU9WnMqtMCcsg+nOJU06fg
   hw5P+h/rZ4mj4C6HsG7qnsYVYoeo+Bp7+ffbhM/VeFaRqAyw+pJwFVUuE
   usPw9OmiucKtYucED8RsuXIyc3qIuSA0Yp1lhheaWBpAN21KbnQwfBLdt
   V7BJ7YOiIZ6diSQDC8PTogfomwagv/eixSk2kYIa84CL6HPwH+rWnVsu5
   wo8AHTFueJsLJPtlmmSiQOG8/foLDWidxA11ADTo5B2rUNLdDpDyZlP9B
   w==;
X-CSE-ConnectionGUID: n38T4PeeStayar+PUOHJ2A==
X-CSE-MsgGUID: zBnNH8nwTWSQiuHLh3FaDg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7605208"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7605208"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 05:47:57 -0800
X-CSE-ConnectionGUID: 7IcNOMa3RwGdxTy6EsfVFQ==
X-CSE-MsgGUID: VEFyW4wFS3GWo3DF8EYyNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20988339"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 05:47:55 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiu1w-000000004cD-4A9e;
	Wed, 30 Dec 2026 13:47:52 +0000
Date: Wed, 30 Dec 2026 14:46:55 +0100
From: kernel test robot <lkp@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Soham Purkait <soham.purkait@intel.com>
Subject: drivers/gpu/drm/xe/xe_hwmon.c:2091:1-20:
 xe_hwmon_get_pwm_from_pmt() asserts &hwmon->hwmon_lock is held but lacks
 __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)
Message-ID: <20261230144538.ksbzzCeQ-lkp@intel.com>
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
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 2e62fd3fa53bc3e17faef3dae41eaf99a046226a drm/xe/hwmon: Expose pwm[1-3]
date:   4 weeks ago
config: parisc-randconfig-r2108-20261229 (https://download.01.org/0day-ci/archive/20261230/20261230144538.ksbzzCeQ-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2e62fd3fa53b ("drm/xe/hwmon: Expose pwm[1-3]")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261230144538.ksbzzCeQ-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_hwmon.c:2044:1-20: xe_hwmon_get_stock_table_pwm() asserts &hwmon->hwmon_lock is held but lacks __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)
>> drivers/gpu/drm/xe/xe_hwmon.c:2091:1-20: xe_hwmon_get_pwm_from_pmt() asserts &hwmon->hwmon_lock is held but lacks __must_hold(&hwmon->hwmon_lock) or __must_hold_shared(&hwmon->hwmon_lock)

vim +2091 drivers/gpu/drm/xe/xe_hwmon.c

  2076	
  2077	/**
  2078	 * xe_hwmon_get_pwm_from_pmt - Read active fan PWM from PMT telemetry
  2079	 * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
  2080	 * @channel: fan channel
  2081	 * @val: raw PWM percentage returned by PMT
  2082	 *
  2083	 * Return: 0 on success, or a negative error code.
  2084	 */
  2085	static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
  2086	{
  2087		u64 pmt_val;
  2088		u32 guid, pwm;
  2089		int ret;
  2090	
> 2091		lockdep_assert_held(&hwmon->hwmon_lock);
  2092	
  2093		if (hwmon->xe->info.platform != XE_BATTLEMAGE)
  2094			return -EOPNOTSUPP;
  2095	
  2096		ret = xe_vsec_get_guid(hwmon->xe, &guid);
  2097		if (ret) {
  2098			xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
  2099			return ret;
  2100		}
  2101	
  2102		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
  2103					BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
  2104		if (ret != sizeof(pmt_val)) {
  2105			xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
  2106			return ret < 0 ? ret : -EIO;
  2107		}
  2108	
  2109		switch (channel) {
  2110		case FAN_1:
  2111			pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
  2112			break;
  2113		case FAN_2:
  2114			pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
  2115			break;
  2116		case FAN_3:
  2117			pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
  2118			break;
  2119		default:
  2120			return -EOPNOTSUPP;
  2121		}
  2122	
  2123		xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
  2124	
  2125		*val = pwm;
  2126		return 0;
  2127	}
  2128	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
