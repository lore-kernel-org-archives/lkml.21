Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790960;
	b=TamiWJTWZm1IYwpwRLuo/RcKz6vpZwmYlZ9d/NMrMTGLpi29S65KWjiHErGEEAR6JzxM
	 kG85CXqm1ti5AtaI1FCDFbbBu36Ettj4x+kaPRbsgoQt4rMiBInkv7hII4ARWOCUahk5A
	 4VwIo+y9+AbtPwU99FQopGsHAEqJPxejDabwIkk4BCNx8uKhYafBxEkLNe+iV8/TfzAu0
	 qWJL/iNh3/cTKn9Pu2vppzhhKNHn3+Hky+4h+Um4ykCbZQuxR0pm+yHi87uuSL/L5an7a
	 i2pRerL0bMqf4rYMB2lbJ7SGpTTqwcQCvRQI9U+86L45V/aRivctBaAlTngGWvqg6Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=kap+SS1gtpIJjngyRs7H9ckrcc77cD3Mtxbs9ReAwuw=;
	b=rotVKzCdBXeu7Hf2lPXZJYTYr5IqxzVJJLRl/hP2uh71dDJO0jK9YQuFb6E7asEAyLb1
	 gRAxSmwMVSASQ1zWpqREk4EUq09EVPkxqgXDpmO0VlfgGtweOm3lpIkzeo3uOb8k1r/At
	 Bd2x6At4vDCGW4R/6UrgPvRv30CQM1U3iWgcGPaM7TtYd/wx8L0E4LRyWls5bir8vTU8o
	 Q371uAl2DsJIhPfPkEfBxyvB/lcNg1wBbc97TE2bGSdKwpEyKW0xXUZvgpBQkpd3O/76C
	 Ls4SXqS2ZiB9Ir/ktWP1hG+MlB2kpmdy3UA9q8zkLtoHCQrpCTb+B8qSz9/VzC6hEKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBmgButQ;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7796B606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:35:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7796B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OBmgButQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796790960; x=1828326960;
  h=date:from:to:cc:subject:message-id;
  bh=kap+SS1gtpIJjngyRs7H9ckrcc77cD3Mtxbs9ReAwuw=;
  b=OBmgButQss9lmXvphTngBfMg5L4hORGsueM9Mf6VU18DOQtF9aK9QiSs
   2DRCtBrdkJB40DBCXuIZy7xFfS4BksS/EIMridLQpvjIEtBmI7Q+K1a7y
   Zn+653em+DLbmyIDiRd51XHP4Cn1hLTaPHieDQloXhXV485SwPtVZF5BW
   5RCHsbKV9gI6f0vec2WLOwYQIzgifhntoYnLKdJ2px5PRPxzqEqL8hQrF
   hGKJ5Sb+5rdgr2+jqmiI2aaMrB9psEoEpNFzm0fEYGgWthd54seUn+A7Y
   J302/weRklXxd29oGWxKMojpr9XgochhiPB0ozxb0DxxIR89mIAOa7yhY
   g==;
X-CSE-ConnectionGUID: BEWQJ31OSiWEEPUfKF7bOA==
X-CSE-MsgGUID: S3CfdYtfSVyzRwznbUooIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5733267"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5733267"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 20:35:58 -0800
X-CSE-ConnectionGUID: q1b9xnN8TzyF/jpJnAk55Q==
X-CSE-MsgGUID: xbZ6Hx6AR3GVkFgpBaac1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15310018"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa009.fm.intel.com with ESMTP; 08 Dec 2026 20:35:57 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb9PF-000000001lf-3n98;
	Wed, 09 Dec 2026 04:35:53 +0000
Date: Wed, 09 Dec 2026 12:35:18 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:sched:urgent] BUILD SUCCESS
 ff8007b7c4a1c44253b9768ad665192e34254a63
Message-ID: <20261209123518.xEcTu20O-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git sched/urgent
branch HEAD: ff8007b7c4a1c44253b9768ad665192e34254a63  sched/core: Use root cfs_rq to track zero_vruntime_fi for core-wide pick

elapsed time: 772m

configs tested: 723
configs skipped: 10

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261208    gcc-8.5.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261208    gcc-8.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2200-20261208    gcc-9.5.0  smatch
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261208    gcc-10.5.0 cocci
alpha                randconfig-r2104-20261208    gcc-14     cocci
alpha                randconfig-r2107-20261208    clang-24   cocci
alpha                randconfig-r2108-20261209    gcc-14     cocci
alpha                randconfig-r2110-20261209    gcc-14     cocci
alpha                randconfig-r2301-20261208    gcc-12.5.0 sparse
alpha                randconfig-r2306-20261208    gcc-14.4.0 sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                             hsdk_defconfig    gcc-16.2.0
arc                         nsim_700_defconfig    gcc-16.2.0
arc                   randconfig-2000-20261208    gcc-8.5.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261208    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261208    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261208    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261208    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261208    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261208    gcc-15.3.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261208    gcc-15.3.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261208    gcc-9.5.0  smatch
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2100-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2105-20261208    gcc-8.5.0  cocci
arc                  randconfig-r2106-20261209    clang-17   cocci
arc                  randconfig-r2109-20261208    clang-24   cocci
arc                  randconfig-r2110-20261208    gcc-16.2.0 cocci
arc                  randconfig-r2303-20261209    gcc-11.5.0 sparse
arc                  randconfig-r2304-20261208    clang-24   sparse
arc                  randconfig-r2310-20261208    clang-24   sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                      am200epdkit_defconfig    gcc-16.2.0
arm                          axm55xx_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                           moxart_defconfig    clang-24
arm                           moxart_defconfig    gcc-16.2.0
arm                         multi_v5_defconfig    gcc-16.2.0
arm                         mvebu_v5_defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                          orion5x_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                   randconfig-2000-20261208    gcc-15.3.0
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261208    gcc-15.3.0
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261208    gcc-15.3.0
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261208    gcc-15.3.0
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261208    gcc-15.3.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261208    gcc-15.3.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261208    gcc-15.3.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261208    gcc-8.5.0  smatch
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261208    gcc-8.5.0  cocci
arm                  randconfig-r2106-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2107-20261208    clang-24   cocci
arm                  randconfig-r2107-20261208    gcc-9.5.0  cocci
arm                  randconfig-r2108-20261209    clang-17   cocci
arm                  randconfig-r2110-20261208    gcc-9.5.0  cocci
arm                         realview_defconfig    clang-17
arm                         spear3xx_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261208    gcc-15.3.0
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261208    gcc-15.3.0
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261208    gcc-15.3.0
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261208    gcc-10.5.0
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261208    gcc-10.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261208    gcc-10.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261208    gcc-10.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261208    gcc-10.5.0 smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2101-20261208    gcc-8.5.0  cocci
arm64                randconfig-r2102-20261208    gcc-14     cocci
arm64                randconfig-r2106-20261208    gcc-14     cocci
arm64                randconfig-r2107-20261208    clang-24   cocci
arm64                randconfig-r2109-20261208    clang-24   cocci
arm64                randconfig-r2110-20261208    clang-24   cocci
arm64                randconfig-r2110-20261209    clang-17   cocci
arm64                randconfig-r2300-20261209    gcc-11.5.0 sparse
arm64                randconfig-r2301-20261208    clang-24   sparse
arm64                randconfig-r2311-20261208    clang-24   sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261208    clang-24
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261208    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261208    gcc-10.5.0
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261208    gcc-10.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261208    gcc-13.5.0 smatch
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2100-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2103-20261208    clang-24   cocci
csky                 randconfig-r2104-20261208    gcc-8.5.0  cocci
csky                 randconfig-r2106-20261208    gcc-10.5.0 cocci
csky                 randconfig-r2107-20261209    clang-17   cocci
csky                 randconfig-r2109-20261208    gcc-16.2.0 cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261208    clang-24
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261208    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261208    gcc-9.5.0
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261208    gcc-9.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261208    clang-24   smatch
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2105-20261208    gcc-8.5.0  cocci
hexagon              randconfig-r2110-20261208    clang-24   cocci
hexagon              randconfig-r2110-20261208    gcc-14     cocci
hexagon              randconfig-r2111-20261209    gcc-14     cocci
hexagon              randconfig-r2300-20261208    clang-24   sparse
hexagon              randconfig-r2307-20261208    gcc-14.4.0 sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261209    clang-22
i386        buildonly-randconfig-1001-20261209    clang-22
i386        buildonly-randconfig-1002-20261209    clang-22
i386        buildonly-randconfig-1003-20261209    clang-22
i386        buildonly-randconfig-1004-20261209    clang-22
i386        buildonly-randconfig-1005-20261209    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261208    gcc-14
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261208    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261208    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261208    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261208    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261208    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261208    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261208    clang-22   cocci
i386                  randconfig-2100-20261208    clang-23   cocci
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2101-20261208    clang-22   cocci
i386                  randconfig-2101-20261208    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2102-20261208    clang-22   cocci
i386                  randconfig-2102-20261208    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2103-20261208    clang-22   cocci
i386                  randconfig-2103-20261208    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2104-20261208    clang-22   cocci
i386                  randconfig-2104-20261208    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2105-20261208    clang-22   cocci
i386                  randconfig-2105-20261208    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2200-20261208    clang-22   smatch
i386                  randconfig-2200-20261208    clang-23   smatch
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261208    clang-22   sparse
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2301-20261208    clang-22   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2302-20261208    clang-22   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                 randconfig-r2111-20261208    clang-24   cocci
i386                 randconfig-r2304-20261208    gcc-12.5.0 sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch                 loongson32_defconfig    gcc-16.2.0
loongarch             randconfig-2000-20261208    gcc-16.2.0
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261208    gcc-16.2.0
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261208    gcc-9.5.0
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261208    gcc-9.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261208    clang-18   smatch
loongarch             randconfig-2200-20261208    clang-21   smatch
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2102-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2103-20261208    gcc-13.5.0 cocci
loongarch            randconfig-r2108-20261208    gcc-14     cocci
loongarch            randconfig-r2301-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2303-20261208    clang-24   sparse
loongarch            randconfig-r2305-20261209    gcc-11.5.0 sparse
loongarch            randconfig-r2307-20261208    clang-24   sparse
loongarch            randconfig-r2308-20261208    gcc-13.5.0 sparse
loongarch            randconfig-r2310-20261208    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                         m5272c3_defconfig    clang-24
m68k                         m5272c3_defconfig    gcc-16.2.0
m68k                        m5282evb_defconfig    clang-24
m68k                        m5329evb_defconfig    gcc-16.2.0
m68k                         mvme147_defconfig    gcc-16.2.0
m68k                             q40_defconfig    clang-24
m68k                  randconfig-2000-20261208    gcc-8.5.0
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261208    gcc-8.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2200-20261208    gcc-8.5.0  smatch
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2109-20261208    gcc-9.5.0  cocci
m68k                 randconfig-r2309-20261208    gcc-13.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze                       mmu_defconfig    gcc-16.2.0
microblaze            randconfig-2000-20261208    gcc-8.5.0
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261208    gcc-8.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2200-20261208    gcc-9.5.0  smatch
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2102-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2103-20261208    gcc-8.5.0  cocci
microblaze           randconfig-r2303-20261208    gcc-12.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                           ath25_defconfig    gcc-16.2.0
mips                         bcm47xx_defconfig    gcc-16.2.0
mips                         bcm63xx_defconfig    gcc-16.2.0
mips                          bigsur_defconfig    gcc-16.2.0
mips                       bmips_stb_defconfig    clang-17
mips                          cobalt_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-16.2.0
mips                       fuloong2e_defconfig    gcc-16.2.0
mips                            ip28_defconfig    gcc-16.2.0
mips                            jazz_defconfig    gcc-16.2.0
mips                      loongson2k_defconfig    gcc-16.2.0
mips                         maltaup_defconfig    gcc-16.2.0
mips                     maltaup_xpa_defconfig    gcc-16.2.0
mips                       pic32mzda_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261208    gcc-15.3.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261208    gcc-15.3.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261208    gcc-15.3.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261208    clang-17   smatch
mips                  randconfig-2200-20261208    clang-24   smatch
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2101-20261208    gcc-13.5.0 cocci
mips                 randconfig-r2102-20261209    clang-22   cocci
mips                 randconfig-r2104-20261208    clang-24   cocci
mips                 randconfig-r2308-20261208    clang-24   sparse
mips                 randconfig-r2309-20261208    clang-24   sparse
nios2                             alldefconfig    gcc-16.2.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261208    gcc-16.2.0
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261208    gcc-16.2.0
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261208    gcc-9.5.0
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261208    gcc-9.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261208    gcc-11.5.0 smatch
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261208    clang-24   cocci
nios2                randconfig-r2105-20261208    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2108-20261208    gcc-16.2.0 cocci
nios2                randconfig-r2109-20261208    gcc-14     cocci
nios2                randconfig-r2111-20261208    gcc-9.5.0  cocci
nios2                randconfig-r2311-20261208    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc          de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261208    gcc-15.3.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261208    gcc-15.3.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261208    gcc-15.3.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2103-20261208    gcc-10.5.0 cocci
openrisc             randconfig-r2104-20261209    clang-22   cocci
openrisc             randconfig-r2305-20261208    gcc-12.5.0 sparse
openrisc             randconfig-r2306-20261208    gcc-13.5.0 sparse
openrisc             randconfig-r2309-20261208    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-2000-20261208    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261208    gcc-16.2.0
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261208    gcc-13.5.0
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261208    gcc-13.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261208    gcc-8.5.0  smatch
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2105-20261208    clang-24   cocci
parisc               randconfig-r2106-20261208    gcc-16.2.0 cocci
parisc               randconfig-r2304-20261209    gcc-11.5.0 sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      asp8347_defconfig    clang-24
powerpc                       bamboo_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    clang-24
powerpc                    currituck_defconfig    gcc-16.2.0
powerpc                         fsp2_defconfig    gcc-16.2.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                    microwatt_defconfig    gcc-16.2.0
powerpc                      mpc512x_defconfig    clang-24
powerpc                  mpc837x_rdb_defconfig    gcc-16.2.0
powerpc                   mpc885_ads_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261208    clang-24
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261208    clang-24
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261208    clang-24
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261208    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261208    gcc-13.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261208    gcc-12.5.0 smatch
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2101-20261208    gcc-8.5.0  cocci
powerpc              randconfig-r2102-20261208    clang-24   cocci
powerpc              randconfig-r2108-20261208    clang-24   cocci
powerpc              randconfig-r2109-20261209    clang-17   cocci
powerpc              randconfig-r2111-20261208    clang-24   cocci
powerpc              randconfig-r2303-20261208    gcc-14.4.0 sparse
powerpc              randconfig-r2307-20261208    gcc-13.5.0 sparse
powerpc              randconfig-r2311-20261208    gcc-13.5.0 sparse
powerpc                      redwood_defconfig    gcc-16.2.0
powerpc                      tqm8540_defconfig    gcc-16.2.0
powerpc                      tqm8555_defconfig    gcc-16.2.0
powerpc                       tqm8xx_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261208    clang-24
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261208    clang-24
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261208    clang-24
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261208    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261208    gcc-13.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261208    gcc-10.5.0 smatch
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64            randconfig-r2100-20261208    gcc-8.5.0  cocci
powerpc64            randconfig-r2101-20261208    gcc-14     cocci
powerpc64            randconfig-r2301-20261208    gcc-14.4.0 sparse
powerpc64            randconfig-r2310-20261208    gcc-14.4.0 sparse
riscv                             alldefconfig    gcc-16.2.0
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261208    clang-17
riscv                 randconfig-2000-20261208    clang-24
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261208    clang-17
riscv                 randconfig-2001-20261208    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261208    clang-17
riscv                 randconfig-2002-20261208    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261208    clang-17
riscv                 randconfig-2003-20261208    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261208    clang-17
riscv                 randconfig-2004-20261208    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261208    clang-17
riscv                 randconfig-2005-20261208    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261208    gcc-12.5.0 smatch
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2107-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2108-20261208    clang-24   cocci
riscv                randconfig-r2110-20261208    clang-24   cocci
riscv                randconfig-r2111-20261208    gcc-10.5.0 cocci
riscv                randconfig-r2300-20261208    gcc-12.5.0 sparse
riscv                randconfig-r2302-20261208    clang-24   sparse
riscv                randconfig-r2304-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2308-20261208    gcc-14.4.0 sparse
riscv                randconfig-r2310-20261208    gcc-13.5.0 sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261208    clang-17
s390                  randconfig-2000-20261208    clang-24
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261208    clang-17
s390                  randconfig-2001-20261208    clang-24
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261208    clang-17
s390                  randconfig-2002-20261208    clang-24
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261208    clang-17
s390                  randconfig-2003-20261208    clang-24
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261208    clang-17
s390                  randconfig-2004-20261208    clang-24
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261208    clang-17
s390                  randconfig-2005-20261208    clang-24
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261208    clang-17   smatch
s390                  randconfig-2200-20261208    clang-24   smatch
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2103-20261208    gcc-14     cocci
s390                 randconfig-r2103-20261209    clang-22   cocci
s390                 randconfig-r2104-20261208    gcc-13.5.0 cocci
s390                 randconfig-r2105-20261209    clang-22   cocci
s390                 randconfig-r2106-20261208    clang-24   cocci
s390                 randconfig-r2106-20261209    gcc-14     cocci
s390                 randconfig-r2108-20261208    gcc-10.5.0 cocci
s390                 randconfig-r2302-20261208    gcc-12.5.0 sparse
s390                 randconfig-r2309-20261208    gcc-14.4.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                                j2_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                             migor_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261208    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261208    gcc-11.5.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261208    gcc-11.5.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261208    gcc-11.5.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261208    gcc-11.5.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261208    gcc-11.5.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261208    gcc-13.5.0 smatch
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2100-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2101-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2104-20261208    gcc-10.5.0 cocci
sh                   randconfig-r2105-20261208    gcc-13.5.0 cocci
sh                   randconfig-r2107-20261208    gcc-14     cocci
sh                   randconfig-r2111-20261208    clang-24   cocci
sh                   randconfig-r2111-20261208    gcc-16.2.0 cocci
sh                   randconfig-r2305-20261208    gcc-14.4.0 sparse
sh                           sdk7780_defconfig    clang-24
sh                           sdk7786_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-16.2.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7722_defconfig    gcc-16.2.0
sh                            se7751_defconfig    gcc-16.2.0
sh                      sh7710voipgw_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261208    clang-17
sparc                 randconfig-2000-20261208    clang-20
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261208    clang-17
sparc                 randconfig-2001-20261208    clang-20
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261208    gcc-11.5.0
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261208    gcc-11.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261208    gcc-16.2.0 smatch
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2110-20261208    gcc-10.5.0 cocci
sparc                randconfig-r2300-20261208    gcc-14.4.0 sparse
sparc                randconfig-r2307-20261208    gcc-11.5.0 sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261208    clang-17
sparc64               randconfig-2000-20261208    clang-20
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261208    clang-17
sparc64               randconfig-2001-20261208    clang-20
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261208    gcc-11.5.0
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261208    gcc-11.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261208    clang-24   smatch
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2102-20261208    gcc-8.5.0  cocci
sparc64              randconfig-r2108-20261208    gcc-9.5.0  cocci
sparc64              randconfig-r2109-20261208    gcc-10.5.0 cocci
sparc64              randconfig-r2305-20261208    clang-24   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261208    clang-17
um                    randconfig-2000-20261208    clang-20
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261208    clang-17
um                    randconfig-2001-20261208    clang-20
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261208    gcc-11.5.0
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261208    gcc-11.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261208    gcc-14     smatch
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2100-20261208    gcc-14     cocci
um                   randconfig-r2101-20261208    gcc-8.5.0  cocci
um                   randconfig-r2102-20261208    gcc-8.5.0  cocci
um                   randconfig-r2104-20261208    gcc-8.5.0  cocci
um                   randconfig-r2105-20261208    gcc-10.5.0 cocci
um                   randconfig-r2107-20261208    gcc-16.2.0 cocci
um                   randconfig-r2108-20261208    clang-24   cocci
um                   randconfig-r2111-20261208    gcc-14     cocci
um                   randconfig-r2306-20261208    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261209    clang-22
x86_64      buildonly-randconfig-1001-20261209    clang-22
x86_64      buildonly-randconfig-1002-20261209    clang-22
x86_64      buildonly-randconfig-1003-20261209    clang-22
x86_64      buildonly-randconfig-1004-20261209    clang-22
x86_64      buildonly-randconfig-1005-20261209    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261208    clang-22
x86_64                randconfig-2000-20261208    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261208    clang-22
x86_64                randconfig-2001-20261208    clang-23
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261208    clang-22
x86_64                randconfig-2002-20261208    clang-23
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261208    clang-22
x86_64                randconfig-2003-20261208    clang-23
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261208    clang-22
x86_64                randconfig-2004-20261208    clang-23
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261208    clang-22
x86_64                randconfig-2005-20261208    clang-23
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261208    clang-22
x86_64                randconfig-2006-20261208    clang-23
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261208    clang-22
x86_64                randconfig-2007-20261208    clang-23
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261208    clang-22
x86_64                randconfig-2008-20261208    clang-23
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261208    clang-22
x86_64                randconfig-2009-20261208    clang-23
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261208    clang-22
x86_64                randconfig-2010-20261208    clang-23
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261208    clang-22
x86_64                randconfig-2011-20261208    clang-23
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261208    gcc-14     cocci
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261208    gcc-14     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261208    gcc-14     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261208    gcc-14     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261208    gcc-14     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261208    gcc-14     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261208    gcc-14     smatch
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261208    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2301-20261208    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2302-20261208    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64               randconfig-r2101-20261209    clang-22   cocci
x86_64               randconfig-r2105-20261208    gcc-14     cocci
x86_64               randconfig-r2106-20261208    clang-24   cocci
x86_64               randconfig-r2109-20261209    gcc-14     cocci
x86_64               randconfig-r2111-20261209    clang-17   cocci
x86_64               randconfig-r2311-20261208    gcc-14.4.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                                rhel-9.4    clang-23
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    clang-23
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                           rhel-9.4-func    clang-23
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                     rhel-9.4-kselftests    clang-23
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    clang-23
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    clang-23
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-23
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                   nommu_kc705_defconfig    clang-17
xtensa                randconfig-2000-20261208    clang-24
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261208    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261208    gcc-11.5.0
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261208    gcc-11.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261208    gcc-11.5.0 smatch
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2100-20261209    clang-22   cocci
xtensa               randconfig-r2101-20261208    clang-24   cocci
xtensa               randconfig-r2103-20261208    gcc-8.5.0  cocci
xtensa               randconfig-r2106-20261208    clang-24   cocci
xtensa               randconfig-r2107-20261209    gcc-14     cocci
xtensa               randconfig-r2109-20261208    clang-24   cocci
xtensa               randconfig-r2302-20261208    gcc-14.4.0 sparse
xtensa               randconfig-r2302-20261209    gcc-11.5.0 sparse
xtensa               randconfig-r2306-20261208    gcc-11.5.0 sparse
xtensa               randconfig-r2308-20261208    gcc-11.5.0 sparse
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
