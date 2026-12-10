Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912655;
	b=f0B36sEFmvJtJOg8rKV+J9IWuvA6Rh7igZLKodGEm6PrxAoM7Bv2mp+1H9FAHe9Tt3/a
	 mjOvXhE8JTKbFx+craxaUUPezmtOpnz3EHVrMYC+yjuYmpOHGSY60bDy/f+Xz1D7jJWMs
	 /FOJVKCAYjhfxkfVRlK+5SIq2lvL32kndkiabNSxzf+tCK0V5Vu4o10VubDIhMvV2bcks
	 nP7/hdWcPeVluqkZE1tfo5wwfVGgV+4QCaTMiXCYpJOiBuN5lXGQMEHZTNUS1X+1u21Fz
	 tTqYaIvqnExETniFQ9F3pC9fDjyvh5+wnH0pBYeFUNpHh3ll1yKU0HTZi5TIeEdzfsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912655;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=wq1wfZA7vxrzu8U/ZG370n6tY9nnRkxajrMOgFuXKuw=;
	b=N6nbauq6o+pXapxgEsllp5I4+py5w52awhP3xl+IIzcTQCpz1ngn32/Llt5RsosqEGVy
	 HEiV6uh+SYABYVGU8oAaXHAjLgB+4UtHbEA+8CFzZ+0Hp3M0kxriEswo9+46t/Ky/XxHV
	 cPYeODpFYxw8CFn0eYFC6yLPsZztqBek+UvsNUbizB8kcIWhIyZ39r1XuIJGk+DTnbqyN
	 T5uiJTSG2R9vGE5TuKDho1jH7406dB6l/nEhL55RlmONtYGLo61SgtFNl4Jb9rhZWTWtw
	 l/EuUR28CBttjTUhYzgdtwt4vekaGZREmHJixhJnadYKHQ7ZOq5KyVv2X1sTJdShbbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="aDV8Ap/i";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B5D606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B5D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aDV8Ap/i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912654; x=1828448654;
  h=date:from:to:cc:subject:message-id;
  bh=wq1wfZA7vxrzu8U/ZG370n6tY9nnRkxajrMOgFuXKuw=;
  b=aDV8Ap/imBm2Z0WtkuFIjsOoshP9T8IHpB2UYrO2+w5L7G1pTFln3uC/
   dLEr/UmmQ7ug0Yy59k5AVPs0feDRtmBcHodh+m43v1KnVpo9tQSnhqaBH
   ffh8tQFGweQ3BxVBf8QyvatWc2SFMI1YUt7KKAKc1/eYU844AehpxyTDG
   mMpjSZwJ8VWHYLsz5TMopArX3WiLPMk+jLKg/TALyrdEpA2WSyEtPPKZC
   52cQ071MO75UOVxA9mDD+6q4b0eMz1z5+Z9MfjyXIezwowCQKvTsOVSwk
   84NdvJuaGV9s9dnRlyU0TyLZB0Bm616Vd8HeUczBYfFPO+Rz1rF3Kx0h5
   g==;
X-CSE-ConnectionGUID: f7+fz7LUSM2fAz8z7ctjmA==
X-CSE-MsgGUID: 0uqE+h21TvKNbkJsw89VzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5833096"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5833096"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:24:13 -0800
X-CSE-ConnectionGUID: tA5fl+QZSVemR0b/NbDwyg==
X-CSE-MsgGUID: OfWiLx+SQISMD/7FZ3/AEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15486078"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 10 Dec 2026 06:24:12 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbf45-000000006IS-10gO;
	Thu, 10 Dec 2026 14:24:09 +0000
Date: Thu, 10 Dec 2026 22:23:19 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 55db4eee52f2c360c7f74fea85e7f558061fc597
Message-ID: <20261210222319.PFTeF1zE-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git master
branch HEAD: 55db4eee52f2c360c7f74fea85e7f558061fc597  Merge branch into tip/master: 'x86/sev'

elapsed time: 1471m

configs tested: 472
configs skipped: 35

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261209    gcc-16.2.0
alpha                 randconfig-2000-20261210    gcc-12.5.0
alpha                 randconfig-2001-20261209    gcc-16.2.0
alpha                 randconfig-2001-20261210    gcc-12.5.0
alpha                 randconfig-2200-20261209    gcc-8.5.0  smatch
alpha                randconfig-r2302-20261209    gcc-15.3.0 sparse
alpha                randconfig-r2304-20261209    gcc-14     sparse
alpha                randconfig-r2310-20261209    clang-24   sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-19
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                           axs103_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261209    gcc-8.5.0
arc                   randconfig-2001-20261209    gcc-8.5.0
arc                   randconfig-2002-20261209    gcc-8.5.0
arc                   randconfig-2003-20261209    gcc-8.5.0
arc                   randconfig-2004-20261209    gcc-8.5.0
arc                   randconfig-2005-20261209    gcc-8.5.0
arc                   randconfig-2006-20261209    gcc-8.5.0
arc                   randconfig-2007-20261209    gcc-8.5.0
arc                   randconfig-2200-20261209    gcc-8.5.0  smatch
arc                  randconfig-r2103-20261209    gcc-11.5.0 cocci
arc                  randconfig-r2104-20261209    gcc-12.5.0 cocci
arc                  randconfig-r2111-20261209    gcc-14.4.0 cocci
arc                  randconfig-r2304-20261209    gcc-13.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    clang-17
arm                          axm55xx_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                         mvebu_v7_defconfig    gcc-11.5.0
arm                             qcom_defconfig    clang-17
arm                   randconfig-2000-20261209    clang-17
arm                   randconfig-2000-20261209    clang-24
arm                   randconfig-2001-20261209    clang-17
arm                   randconfig-2001-20261209    clang-24
arm                   randconfig-2002-20261209    clang-17
arm                   randconfig-2002-20261209    clang-24
arm                   randconfig-2003-20261209    gcc-8.5.0
arm                   randconfig-2004-20261209    gcc-8.5.0
arm                   randconfig-2005-20261209    gcc-8.5.0
arm                   randconfig-2006-20261209    gcc-8.5.0
arm                   randconfig-2200-20261209    gcc-10.5.0 smatch
arm                  randconfig-r2103-20261209    gcc-8.5.0  cocci
arm                  randconfig-r2104-20261209    gcc-16.2.0 cocci
arm                  randconfig-r2107-20261209    clang-18   cocci
arm                  randconfig-r2107-20261209    clang-19   cocci
arm                  randconfig-r2108-20261209    clang-19   cocci
arm                  randconfig-r2108-20261209    gcc-14.4.0 cocci
arm                  randconfig-r2109-20261209    clang-19   cocci
arm                  randconfig-r2304-20261209    gcc-16.2.0 sparse
arm                            u8500_defconfig    gcc-16.2.0
arm                         vexpress_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261209    clang-17
arm64                 randconfig-2000-20261209    clang-24
arm64                 randconfig-2001-20261209    clang-17
arm64                 randconfig-2001-20261209    clang-24
arm64                 randconfig-2002-20261209    clang-17
arm64                 randconfig-2002-20261209    clang-24
arm64                 randconfig-2003-20261209    gcc-11.5.0
arm64                 randconfig-2004-20261209    gcc-11.5.0
arm64                 randconfig-2005-20261209    gcc-11.5.0
arm64                 randconfig-2006-20261209    gcc-11.5.0
arm64                 randconfig-2200-20261209    clang-17   smatch
arm64                 randconfig-2200-20261209    clang-24   smatch
arm64                randconfig-r2104-20261209    gcc-11.5.0 cocci
arm64                randconfig-r2104-20261209    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261209    gcc-9.5.0  cocci
arm64                randconfig-r2306-20261209    gcc-14     sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261209    clang-24
csky                  randconfig-2001-20261209    clang-24
csky                  randconfig-2002-20261209    gcc-11.5.0
csky                  randconfig-2003-20261209    gcc-11.5.0
csky                  randconfig-2200-20261209    gcc-12.5.0 smatch
csky                 randconfig-r2101-20261209    gcc-16.2.0 cocci
csky                 randconfig-r2102-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2105-20261209    gcc-8.5.0  cocci
csky                 randconfig-r2108-20261209    gcc-15.3.0 cocci
csky                 randconfig-r2111-20261209    clang-19   cocci
csky                 randconfig-r2311-20261209    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261209    clang-24
hexagon               randconfig-2001-20261209    clang-24
hexagon               randconfig-2002-20261209    gcc-11.5.0
hexagon               randconfig-2003-20261209    gcc-11.5.0
hexagon               randconfig-2200-20261209    clang-24   smatch
hexagon              randconfig-r2100-20261209    gcc-16.2.0 cocci
hexagon              randconfig-r2104-20261209    clang-22   cocci
hexagon              randconfig-r2109-20261209    clang-18   cocci
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261209    clang-22
i386                  randconfig-2001-20261209    clang-22
i386                  randconfig-2002-20261209    clang-22
i386                  randconfig-2003-20261209    clang-22
i386                  randconfig-2004-20261209    clang-22
i386                  randconfig-2005-20261209    clang-22
i386                  randconfig-2006-20261209    gcc-14
i386                  randconfig-2007-20261209    gcc-14
i386                  randconfig-2008-20261209    gcc-14
i386                  randconfig-2009-20261209    gcc-14
i386                  randconfig-2010-20261209    gcc-14
i386                  randconfig-2011-20261209    gcc-14
i386                  randconfig-2012-20261209    gcc-14
i386                  randconfig-2100-20261209    clang-22   cocci
i386                  randconfig-2100-20261209    clang-23   cocci
i386                  randconfig-2101-20261209    clang-22   cocci
i386                  randconfig-2101-20261209    clang-23   cocci
i386                  randconfig-2102-20261209    clang-22   cocci
i386                  randconfig-2102-20261209    clang-23   cocci
i386                  randconfig-2103-20261209    clang-22   cocci
i386                  randconfig-2103-20261209    clang-23   cocci
i386                  randconfig-2104-20261209    clang-22   cocci
i386                  randconfig-2104-20261209    clang-23   cocci
i386                  randconfig-2105-20261209    clang-22   cocci
i386                  randconfig-2105-20261209    clang-23   cocci
i386                  randconfig-2200-20261209    gcc-14     smatch
i386                  randconfig-2300-20261209    clang-22   sparse
i386                  randconfig-2300-20261209    clang-23   sparse
i386                  randconfig-2301-20261209    clang-22   sparse
i386                  randconfig-2301-20261209    clang-23   sparse
i386                  randconfig-2302-20261209    clang-22   sparse
i386                  randconfig-2302-20261209    clang-23   sparse
i386                 randconfig-r2101-20261209    clang-22   cocci
i386                 randconfig-r2105-20261209    gcc-16.2.0 cocci
i386                 randconfig-r2108-20261209    clang-18   cocci
i386                 randconfig-r2300-20261209    gcc-14     sparse
i386                 randconfig-r2300-20261209    gcc-16.2.0 sparse
loongarch                         alldefconfig    clang-17
loongarch                         allmodconfig    clang-19
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-22
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261209    clang-19
loongarch             randconfig-2001-20261209    clang-19
loongarch             randconfig-2002-20261209    gcc-11.5.0
loongarch             randconfig-2003-20261209    gcc-11.5.0
loongarch             randconfig-2200-20261209    gcc-15.3.0 smatch
loongarch            randconfig-r2106-20261209    clang-19   cocci
loongarch            randconfig-r2111-20261209    gcc-15.3.0 cocci
loongarch            randconfig-r2111-20261209    gcc-9.5.0  cocci
loongarch            randconfig-r2302-20261209    gcc-13.5.0 sparse
loongarch            randconfig-r2306-20261209    clang-19   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-22
m68k                                 defconfig    clang-24
m68k                             q40_defconfig    clang-17
m68k                  randconfig-2000-20261209    gcc-16.2.0
m68k                  randconfig-2000-20261210    gcc-12.5.0
m68k                  randconfig-2001-20261209    gcc-16.2.0
m68k                  randconfig-2001-20261210    gcc-12.5.0
m68k                  randconfig-2200-20261209    gcc-8.5.0  smatch
m68k                 randconfig-r2101-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2103-20261209    gcc-12.5.0 cocci
m68k                 randconfig-r2107-20261209    gcc-8.5.0  cocci
m68k                 randconfig-r2110-20261209    gcc-9.5.0  cocci
m68k                 randconfig-r2301-20261209    gcc-13.5.0 sparse
m68k                 randconfig-r2305-20261209    gcc-13.5.0 sparse
m68k                         stmark2_defconfig    gcc-16.2.0
microblaze                        alldefconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-22
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261209    gcc-16.2.0
microblaze            randconfig-2000-20261210    gcc-12.5.0
microblaze            randconfig-2001-20261209    gcc-16.2.0
microblaze            randconfig-2001-20261210    gcc-12.5.0
microblaze            randconfig-2200-20261209    gcc-12.5.0 smatch
microblaze           randconfig-r2305-20261209    gcc-15.3.0 sparse
microblaze           randconfig-r2309-20261209    gcc-10.5.0 sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                        bmips_be_defconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                   decstation_64_defconfig    gcc-16.2.0
mips                           eyeq6_defconfig    gcc-11.5.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                       loongson1_defconfig    gcc-16.2.0
mips                            mtx1_defconfig    gcc-16.2.0
mips                         qi_lb60_defconfig    gcc-11.5.0
mips                  randconfig-2000-20261209    gcc-10.5.0
mips                  randconfig-2001-20261209    gcc-10.5.0
mips                  randconfig-2002-20261209    gcc-10.5.0
mips                  randconfig-2200-20261209    clang-17   smatch
mips                 randconfig-r2100-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2103-20261209    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261209    gcc-8.5.0  cocci
mips                 randconfig-r2307-20261209    clang-19   sparse
mips                 randconfig-r2307-20261209    clang-24   sparse
mips                 randconfig-r2308-20261209    gcc-14     sparse
mips                 randconfig-r2309-20261209    gcc-14     sparse
mips                 randconfig-r2310-20261209    gcc-14     sparse
mips                           rb532_defconfig    clang-17
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-22
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261209    clang-19
nios2                 randconfig-2001-20261209    clang-19
nios2                 randconfig-2002-20261209    gcc-11.5.0
nios2                 randconfig-2003-20261209    gcc-11.5.0
nios2                 randconfig-2200-20261209    gcc-8.5.0  smatch
nios2                randconfig-r2102-20261209    gcc-11.5.0 cocci
nios2                randconfig-r2105-20261209    gcc-12.5.0 cocci
nios2                randconfig-r2106-20261209    gcc-8.5.0  cocci
nios2                randconfig-r2309-20261209    clang-24   sparse
nios2                randconfig-r2311-20261209    gcc-10.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc                     or1ksim_defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261209    gcc-10.5.0
openrisc              randconfig-2001-20261209    gcc-10.5.0
openrisc              randconfig-2002-20261209    gcc-10.5.0
openrisc              randconfig-2200-20261209    gcc-12.5.0 smatch
openrisc             randconfig-r2106-20261209    gcc-9.5.0  cocci
openrisc             randconfig-r2111-20261209    clang-18   cocci
openrisc             randconfig-r2309-20261209    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                            allyesconfig    gcc-16.2.0
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261209    clang-19
parisc                randconfig-2001-20261209    clang-19
parisc                randconfig-2002-20261209    gcc-12.5.0
parisc                randconfig-2003-20261209    gcc-12.5.0
parisc                randconfig-2200-20261209    gcc-8.5.0  smatch
parisc               randconfig-r2100-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2101-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2106-20261209    clang-18   cocci
parisc               randconfig-r2110-20261209    gcc-14.4.0 cocci
parisc               randconfig-r2110-20261209    gcc-8.5.0  cocci
parisc               randconfig-r2301-20261209    gcc-15.3.0 sparse
parisc               randconfig-r2308-20261209    clang-24   sparse
parisc64                             defconfig    clang-22
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                    bluestone_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                           g5_defconfig    gcc-11.5.0
powerpc                    microwatt_defconfig    gcc-16.2.0
powerpc                  mpc834x_itx_defconfig    gcc-16.2.0
powerpc                  mpc836x_rdk_defconfig    clang-17
powerpc                   mpc866_ads_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc                       ppc6xx_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261209    gcc-13.5.0
powerpc               randconfig-2001-20261209    gcc-13.5.0
powerpc               randconfig-2002-20261209    gcc-13.5.0
powerpc               randconfig-2003-20261209    gcc-12.5.0
powerpc               randconfig-2004-20261209    gcc-12.5.0
powerpc               randconfig-2200-20261209    gcc-9.5.0  smatch
powerpc              randconfig-r2104-20261209    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261209    gcc-14.4.0 cocci
powerpc              randconfig-r2110-20261209    clang-19   cocci
powerpc              randconfig-r2110-20261209    gcc-15.3.0 cocci
powerpc              randconfig-r2303-20261209    gcc-13.5.0 sparse
powerpc              randconfig-r2304-20261209    gcc-14     sparse
powerpc              randconfig-r2305-20261209    gcc-14     sparse
powerpc              randconfig-r2311-20261209    clang-24   sparse
powerpc                      redwood_defconfig    gcc-11.5.0
powerpc64             randconfig-2000-20261209    gcc-13.5.0
powerpc64             randconfig-2001-20261209    gcc-13.5.0
powerpc64             randconfig-2002-20261209    gcc-13.5.0
powerpc64             randconfig-2003-20261209    gcc-12.5.0
powerpc64             randconfig-2004-20261209    gcc-12.5.0
powerpc64             randconfig-2200-20261209    clang-22   smatch
powerpc64             randconfig-2200-20261209    clang-24   smatch
powerpc64            randconfig-r2103-20261209    clang-22   cocci
powerpc64            randconfig-r2103-20261209    gcc-8.5.0  cocci
powerpc64            randconfig-r2305-20261209    gcc-16.2.0 sparse
powerpc64            randconfig-r2306-20261209    gcc-14     sparse
powerpc64            randconfig-r2311-20261209    gcc-14     sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261209    clang-24
riscv                 randconfig-2001-20261209    clang-24
riscv                 randconfig-2002-20261209    clang-24
riscv                 randconfig-2003-20261209    clang-24
riscv                 randconfig-2004-20261209    clang-24
riscv                 randconfig-2005-20261209    clang-24
riscv                 randconfig-2006-20261209    gcc-16.2.0
riscv                 randconfig-2007-20261209    gcc-16.2.0
riscv                 randconfig-2200-20261209    clang-17   smatch
riscv                 randconfig-2200-20261209    clang-24   smatch
riscv                randconfig-r2102-20261209    gcc-12.5.0 cocci
riscv                randconfig-r2307-20261209    gcc-14     sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261209    gcc-13.5.0
s390                  randconfig-2001-20261209    gcc-13.5.0
s390                  randconfig-2002-20261209    gcc-13.5.0
s390                  randconfig-2003-20261209    gcc-13.5.0
s390                  randconfig-2004-20261209    gcc-13.5.0
s390                  randconfig-2005-20261209    gcc-13.5.0
s390                  randconfig-2006-20261209    gcc-16.2.0
s390                  randconfig-2007-20261209    gcc-16.2.0
s390                  randconfig-2200-20261209    clang-24   smatch
s390                 randconfig-r2108-20261209    gcc-9.5.0  cocci
s390                 randconfig-r2111-20261209    gcc-8.5.0  cocci
s390                 randconfig-r2300-20261209    gcc-13.5.0 sparse
s390                 randconfig-r2301-20261209    gcc-14     sparse
s390                 randconfig-r2303-20261209    gcc-15.3.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                allyesconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                          ecovec24_defconfig    gcc-11.5.0
sh                    randconfig-2000-20261209    gcc-14.4.0
sh                    randconfig-2001-20261209    gcc-14.4.0
sh                    randconfig-2002-20261209    gcc-14.4.0
sh                    randconfig-2003-20261209    gcc-14.4.0
sh                    randconfig-2004-20261209    gcc-14.4.0
sh                    randconfig-2005-20261209    gcc-14.4.0
sh                    randconfig-2006-20261209    gcc-16.2.0
sh                    randconfig-2007-20261209    gcc-16.2.0
sh                    randconfig-2200-20261209    gcc-12.5.0 smatch
sh                   randconfig-r2102-20261209    gcc-8.5.0  cocci
sh                   randconfig-r2302-20261209    gcc-16.2.0 sparse
sh                   randconfig-r2310-20261209    gcc-14     sparse
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                           sdk7780_defconfig    clang-17
sh                            se7343_defconfig    clang-17
sh                            se7780_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-11.5.0
sh                         sh7785lcr_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261209    gcc-14
sparc                 randconfig-2001-20261209    gcc-14
sparc                 randconfig-2002-20261209    gcc-10.5.0
sparc                 randconfig-2003-20261209    gcc-10.5.0
sparc                 randconfig-2200-20261209    gcc-8.5.0  smatch
sparc                randconfig-r2100-20261209    gcc-11.5.0 cocci
sparc                randconfig-r2105-20261209    clang-22   cocci
sparc                randconfig-r2106-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2107-20261209    gcc-14.4.0 cocci
sparc                randconfig-r2300-20261209    gcc-14     sparse
sparc                randconfig-r2303-20261209    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261209    gcc-14
sparc64               randconfig-2001-20261209    gcc-14
sparc64               randconfig-2002-20261209    gcc-10.5.0
sparc64               randconfig-2003-20261209    gcc-10.5.0
sparc64               randconfig-2200-20261209    clang-20   smatch
sparc64              randconfig-r2100-20261209    gcc-12.5.0 cocci
sparc64              randconfig-r2101-20261209    gcc-8.5.0  cocci
sparc64              randconfig-r2102-20261209    clang-22   cocci
sparc64              randconfig-r2106-20261209    gcc-15.3.0 cocci
sparc64              randconfig-r2110-20261209    clang-18   cocci
sparc64              randconfig-r2302-20261209    gcc-14     sparse
sparc64              randconfig-r2303-20261209    gcc-16.2.0 sparse
sparc64              randconfig-r2306-20261209    gcc-10.5.0 sparse
sparc64              randconfig-r2307-20261209    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261209    gcc-14
um                    randconfig-2001-20261209    gcc-14
um                    randconfig-2002-20261209    gcc-10.5.0
um                    randconfig-2003-20261209    gcc-10.5.0
um                    randconfig-2200-20261209    gcc-14     smatch
um                   randconfig-r2102-20261209    gcc-16.2.0 cocci
um                   randconfig-r2105-20261209    gcc-11.5.0 cocci
um                   randconfig-r2303-20261209    gcc-14     sparse
um                   randconfig-r2308-20261209    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                             allnoconfig    clang-24
x86_64      buildonly-randconfig-1000-20261210    gcc-13
x86_64      buildonly-randconfig-1001-20261210    gcc-13
x86_64      buildonly-randconfig-1002-20261210    gcc-13
x86_64      buildonly-randconfig-1003-20261210    gcc-13
x86_64      buildonly-randconfig-1004-20261210    gcc-13
x86_64      buildonly-randconfig-1005-20261210    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                                   kexec    clang-23
x86_64                randconfig-2000-20261209    gcc-14
x86_64                randconfig-2001-20261209    gcc-14
x86_64                randconfig-2002-20261209    gcc-14
x86_64                randconfig-2003-20261209    gcc-14
x86_64                randconfig-2004-20261209    gcc-14
x86_64                randconfig-2005-20261209    gcc-14
x86_64                randconfig-2006-20261209    gcc-12
x86_64                randconfig-2007-20261209    gcc-12
x86_64                randconfig-2008-20261209    gcc-12
x86_64                randconfig-2009-20261209    gcc-12
x86_64                randconfig-2010-20261209    gcc-12
x86_64                randconfig-2011-20261209    gcc-12
x86_64                randconfig-2100-20261209    gcc-13     cocci
x86_64                randconfig-2101-20261209    gcc-13     cocci
x86_64                randconfig-2102-20261209    gcc-13     cocci
x86_64                randconfig-2103-20261209    gcc-13     cocci
x86_64                randconfig-2104-20261209    gcc-13     cocci
x86_64                randconfig-2105-20261209    gcc-13     cocci
x86_64                randconfig-2200-20261209    gcc-14     smatch
x86_64                randconfig-2300-20261209    clang-22   sparse
x86_64                randconfig-2300-20261209    clang-23   sparse
x86_64                randconfig-2301-20261209    clang-22   sparse
x86_64                randconfig-2301-20261209    clang-23   sparse
x86_64                randconfig-2302-20261209    clang-22   sparse
x86_64                randconfig-2302-20261209    clang-23   sparse
x86_64               randconfig-r2100-20261209    clang-22   cocci
x86_64               randconfig-r2107-20261209    gcc-15.3.0 cocci
x86_64               randconfig-r2109-20261209    gcc-9.5.0  cocci
x86_64               randconfig-r2307-20261209    gcc-14     sparse
x86_64               randconfig-r2310-20261209    gcc-14     sparse
x86_64               randconfig-r2311-20261209    gcc-14     sparse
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
xtensa                randconfig-2000-20261209    clang-24
xtensa                randconfig-2001-20261209    clang-24
xtensa                randconfig-2002-20261209    gcc-10.5.0
xtensa                randconfig-2003-20261209    gcc-10.5.0
xtensa                randconfig-2200-20261209    gcc-10.5.0 smatch
xtensa               randconfig-r2101-20261209    gcc-11.5.0 cocci
xtensa               randconfig-r2108-20261209    gcc-8.5.0  cocci
xtensa               randconfig-r2109-20261209    gcc-15.3.0 cocci
xtensa               randconfig-r2300-20261209    gcc-15.3.0 sparse
xtensa               randconfig-r2304-20261209    gcc-15.3.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
