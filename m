Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732090;
	b=5q3ZuNH/TIqahqX2adhFIRswqBHJJNKFKs1QGNX3a7+S90XEpS3EW6BKQ+8jpHAf9XQh
	 NPdiO7dZvdSU80XUk6UJVJRtGtKyrsCE0RU1y9I5XCgYyk0/Y/F954AE1F58S99YNvXBL
	 IGsCIO+ZH9q621anthXRTRkQzHZ7fU5d1OcV2ziKGfpdE0ZDH0u3L3AKcaA6/U3hmx8wH
	 vc+uY5eFPbqViE3SoBhFSS6d1VnUKNqWYHjIgkwfHW9aV/8eRWpy375GQ9/eYlcpOFFti
	 ouMf2ihpRK4hdlIHWwRWivYrZWRvJR1uaZnF8OnpSTifsZ0Cha/3ZlNHoeio83Sw/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732090;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NAj1g5O5JWkit8GzTYMeKSwnzgLcxAoBLvQVYEdozYE=;
	b=xyTpvuqVwcDNrJeTPsx+55DpcAFb/VJGh2LGj9OhDwhA+CKEGQkLWt413ELGighnmNfA
	 yixIHbBB+CkZQGXlbOqt1uctSz6zVZPb4Yig1sYN0eLPBPZOC99Wy46VNsosZoTvpi90y
	 VOL1ilq6XcRWnU5oecc26JoCSxdP0mLjiE8qWDcayuglFu+9dZbiWah7QHHfId65XnmCR
	 T/3IixcE4ktYVo2+6nB/DIMzE+53A19PDF3s6IC6noZg1i6GWxhR7iQSOoXy14P75c/6+
	 n+isMOgDAmAhvZNCP0dZBVGULCMard1WFCiiwNSd56A1udhMqjodoISD8z1xQVGF/3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="f32/bZzp";
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C73F606A68F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 12:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C73F606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f32/bZzp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796732090; x=1828268090;
  h=date:from:to:cc:subject:message-id;
  bh=NAj1g5O5JWkit8GzTYMeKSwnzgLcxAoBLvQVYEdozYE=;
  b=f32/bZzpgXymntMQOiZaKiLi/x+CpecsPI9g5kznGJ04JiWcQASyV2Yp
   2GCHyHIFT8NGKr+cA8W+n7IUsgRgQvkGIsUZyNGQBFeRGUAFYQjGiSD5U
   oatbx2L8+mTzzdQMgEORvwQU6nM8OST6fieJLPvYHH6w/prNa7taM+z+O
   9GTt4C2VpUMZXowwI38ZCJPt4hGHcj+snKl7vVO/8z0XzMtGyY5g0AzDe
   c+oq8ysHNLCvSy6bdh6cLC+iQumRaNJxj4gPVmKxuDIhd5tbjj/ub2BSa
   G4siHgLV8+71KHr7xjwvgKeJ/hqPBxnxAR4EnMW4WJ6/rQWnevM4BmAkr
   A==;
X-CSE-ConnectionGUID: Oru4cQ5wRmals9u7mDUXhg==
X-CSE-MsgGUID: KpniC3asRPKbmFLeBKxKKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5655257"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5655257"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 04:14:49 -0800
X-CSE-ConnectionGUID: 5TbfWlM8R8S6J1uVZDQqvg==
X-CSE-MsgGUID: 9oTjioIyTR2b80SRPmMp6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16927438"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 08 Dec 2026 04:14:48 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xau5l-0000000007p-291P;
	Tue, 08 Dec 2026 12:14:45 +0000
Date: Tue, 08 Dec 2026 20:14:32 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 d40169131a939bd22f44888ff15c5ba96d59cdd6
Message-ID: <20261208201432.UC2rFpxk-lkp@intel.com>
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
branch HEAD: d40169131a939bd22f44888ff15c5ba96d59cdd6  Merge branch into tip/master: 'x86/sev'

elapsed time: 1491m

configs tested: 403
configs skipped: 7

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                             alldefconfig    gcc-16.2.0
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261207    gcc-10.5.0
alpha                 randconfig-2001-20261207    gcc-10.5.0
alpha                 randconfig-2200-20261207    gcc-10.5.0 smatch
alpha                randconfig-r2105-20261207    gcc-10.5.0 cocci
alpha                randconfig-r2110-20261207    gcc-11.5.0 cocci
alpha                randconfig-r2304-20261207    gcc-11.5.0 sparse
arc                               allmodconfig    clang-24
arc                               allmodconfig    gcc-16.2.0
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-2000-20261207    gcc-12.5.0
arc                   randconfig-2001-20261207    gcc-12.5.0
arc                   randconfig-2002-20261207    gcc-12.5.0
arc                   randconfig-2003-20261207    gcc-12.5.0
arc                   randconfig-2004-20261207    gcc-12.5.0
arc                   randconfig-2005-20261207    gcc-12.5.0
arc                   randconfig-2006-20261207    gcc-16.2.0
arc                   randconfig-2007-20261207    gcc-16.2.0
arc                   randconfig-2200-20261207    gcc-8.5.0  smatch
arc                  randconfig-r2105-20261207    clang-17   cocci
arc                  randconfig-r2111-20261207    gcc-11.5.0 cocci
arc                            tb10x_defconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                               allyesconfig    gcc-16.2.0
arm                         clps711x_defconfig    gcc-16.2.0
arm                                  defconfig    gcc-16.2.0
arm                          nhk8815_defconfig    clang-24
arm                   randconfig-2000-20261207    clang-24
arm                   randconfig-2001-20261207    clang-24
arm                   randconfig-2002-20261207    clang-24
arm                   randconfig-2003-20261207    gcc-16.2.0
arm                   randconfig-2004-20261207    gcc-16.2.0
arm                   randconfig-2005-20261207    gcc-16.2.0
arm                   randconfig-2006-20261207    gcc-16.2.0
arm                   randconfig-2200-20261207    clang-24   smatch
arm                  randconfig-r2101-20261207    clang-17   cocci
arm                  randconfig-r2102-20261207    gcc-16.2.0 cocci
arm                  randconfig-r2104-20261207    clang-17   cocci
arm                  randconfig-r2306-20261207    clang-17   sparse
arm                         realview_defconfig    gcc-16.2.0
arm                              rpc_defconfig    gcc-16.2.0
arm                            tegra_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-2000-20261207    clang-24
arm64                 randconfig-2001-20261207    clang-24
arm64                 randconfig-2002-20261207    clang-24
arm64                 randconfig-2003-20261207    gcc-8.5.0
arm64                 randconfig-2004-20261207    gcc-8.5.0
arm64                 randconfig-2005-20261207    gcc-8.5.0
arm64                 randconfig-2006-20261207    gcc-8.5.0
arm64                 randconfig-2200-20261207    gcc-8.5.0  smatch
arm64                randconfig-r2106-20261207    gcc-15.3.0 cocci
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-2000-20261207    clang-17
csky                  randconfig-2001-20261207    clang-17
csky                  randconfig-2002-20261207    gcc-8.5.0
csky                  randconfig-2003-20261207    gcc-8.5.0
csky                  randconfig-2200-20261207    gcc-14.4.0 smatch
csky                 randconfig-r2100-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2104-20261207    gcc-13.5.0 cocci
csky                 randconfig-r2109-20261207    clang-24   cocci
csky                 randconfig-r2109-20261207    gcc-15.3.0 cocci
csky                 randconfig-r2301-20261207    gcc-14     sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-2000-20261207    clang-17
hexagon               randconfig-2001-20261207    clang-17
hexagon               randconfig-2002-20261207    gcc-8.5.0
hexagon               randconfig-2003-20261207    gcc-8.5.0
hexagon               randconfig-2200-20261207    clang-17   smatch
hexagon              randconfig-r2103-20261207    clang-24   cocci
hexagon              randconfig-r2103-20261207    gcc-13.5.0 cocci
hexagon              randconfig-r2105-20261207    clang-24   cocci
hexagon              randconfig-r2310-20261207    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261208    clang-22
i386        buildonly-randconfig-1001-20261208    clang-22
i386        buildonly-randconfig-1002-20261208    clang-22
i386        buildonly-randconfig-1003-20261208    clang-22
i386        buildonly-randconfig-1004-20261208    clang-22
i386        buildonly-randconfig-1005-20261208    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-2000-20261207    gcc-14
i386                  randconfig-2000-20261208    gcc-14
i386                  randconfig-2001-20261207    gcc-14
i386                  randconfig-2001-20261208    gcc-14
i386                  randconfig-2002-20261207    gcc-14
i386                  randconfig-2002-20261208    gcc-14
i386                  randconfig-2003-20261207    gcc-14
i386                  randconfig-2003-20261208    gcc-14
i386                  randconfig-2004-20261207    gcc-14
i386                  randconfig-2004-20261208    gcc-14
i386                  randconfig-2005-20261207    gcc-14
i386                  randconfig-2005-20261208    gcc-14
i386                  randconfig-2006-20261207    gcc-14
i386                  randconfig-2007-20261207    gcc-14
i386                  randconfig-2008-20261207    gcc-14
i386                  randconfig-2009-20261207    gcc-14
i386                  randconfig-2010-20261207    gcc-14
i386                  randconfig-2011-20261207    gcc-14
i386                  randconfig-2012-20261207    gcc-14
i386                  randconfig-2100-20261207    clang-22   cocci
i386                  randconfig-2101-20261207    clang-22   cocci
i386                  randconfig-2102-20261207    clang-22   cocci
i386                  randconfig-2103-20261207    clang-22   cocci
i386                  randconfig-2104-20261207    clang-22   cocci
i386                  randconfig-2105-20261207    clang-22   cocci
i386                  randconfig-2200-20261207    clang-22   smatch
i386                  randconfig-2300-20261207    clang-22   sparse
i386                  randconfig-2301-20261207    clang-22   sparse
i386                  randconfig-2302-20261207    clang-22   sparse
i386                 randconfig-r2104-20261207    gcc-16.2.0 cocci
i386                 randconfig-r2107-20261207    clang-24   cocci
i386                 randconfig-r2107-20261207    gcc-15.3.0 cocci
i386                 randconfig-r2109-20261207    clang-22   cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-2000-20261207    gcc-16.2.0
loongarch             randconfig-2001-20261207    gcc-16.2.0
loongarch             randconfig-2002-20261207    gcc-8.5.0
loongarch             randconfig-2003-20261207    gcc-8.5.0
loongarch             randconfig-2200-20261207    clang-24   smatch
loongarch            randconfig-r2101-20261207    gcc-16.2.0 cocci
loongarch            randconfig-r2300-20261207    gcc-14     sparse
loongarch            randconfig-r2302-20261207    gcc-14     sparse
loongarch            randconfig-r2303-20261207    gcc-11.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                              allyesconfig    gcc-16.2.0
m68k                                 defconfig    clang-24
m68k                  randconfig-2000-20261207    gcc-10.5.0
m68k                  randconfig-2001-20261207    gcc-10.5.0
m68k                  randconfig-2200-20261207    gcc-11.5.0 smatch
m68k                 randconfig-r2102-20261207    gcc-10.5.0 cocci
m68k                 randconfig-r2103-20261207    gcc-10.5.0 cocci
m68k                 randconfig-r2103-20261207    gcc-16.2.0 cocci
m68k                            sun3_defconfig    gcc-16.2.0
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261207    gcc-10.5.0
microblaze            randconfig-2001-20261207    gcc-10.5.0
microblaze            randconfig-2200-20261207    gcc-14.4.0 smatch
microblaze           randconfig-r2101-20261207    gcc-8.5.0  cocci
microblaze           randconfig-r2106-20261207    clang-22   cocci
microblaze           randconfig-r2110-20261207    gcc-16.2.0 cocci
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                            ci20_defconfig    clang-24
mips                          cobalt_defconfig    clang-24
mips                  randconfig-2000-20261207    gcc-16.2.0
mips                  randconfig-2001-20261207    gcc-16.2.0
mips                  randconfig-2002-20261207    gcc-16.2.0
mips                  randconfig-2200-20261207    gcc-8.5.0  smatch
mips                 randconfig-r2101-20261207    gcc-10.5.0 cocci
mips                 randconfig-r2105-20261207    gcc-16.2.0 cocci
mips                 randconfig-r2106-20261207    gcc-11.5.0 cocci
mips                 randconfig-r2108-20261207    gcc-15.3.0 cocci
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-2000-20261207    gcc-16.2.0
nios2                 randconfig-2001-20261207    gcc-16.2.0
nios2                 randconfig-2002-20261207    gcc-8.5.0
nios2                 randconfig-2003-20261207    gcc-8.5.0
nios2                 randconfig-2200-20261207    gcc-8.5.0  smatch
nios2                randconfig-r2100-20261207    clang-24   cocci
nios2                randconfig-r2101-20261207    gcc-13.5.0 cocci
nios2                randconfig-r2107-20261207    clang-22   cocci
nios2                randconfig-r2302-20261207    gcc-11.5.0 sparse
nios2                randconfig-r2303-20261207    gcc-14     sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261207    gcc-16.2.0
openrisc              randconfig-2001-20261207    gcc-16.2.0
openrisc              randconfig-2002-20261207    gcc-16.2.0
openrisc              randconfig-2200-20261207    gcc-16.2.0 smatch
openrisc              randconfig-2200-20261208    gcc-13.5.0 smatch
openrisc             randconfig-r2100-20261207    gcc-16.2.0 cocci
openrisc             randconfig-r2102-20261207    gcc-8.5.0  cocci
openrisc                        virt_defconfig    clang-24
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-2000-20261207    gcc-16.2.0
parisc                randconfig-2001-20261207    gcc-16.2.0
parisc                randconfig-2002-20261207    gcc-14.4.0
parisc                randconfig-2003-20261207    gcc-14.4.0
parisc                randconfig-2200-20261207    gcc-16.2.0 smatch
parisc               randconfig-r2108-20261207    gcc-16.2.0 cocci
parisc               randconfig-r2300-20261207    gcc-11.5.0 sparse
parisc               randconfig-r2305-20261207    gcc-11.5.0 sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                    bluestone_defconfig    clang-24
powerpc                       chrp32_defconfig    gcc-16.2.0
powerpc                       ep88xc_defconfig    gcc-16.2.0
powerpc                   iss476-smp_defconfig    gcc-16.2.0
powerpc                      ksi8560_defconfig    gcc-16.2.0
powerpc                  mpc836x_rdk_defconfig    gcc-16.2.0
powerpc               randconfig-2000-20261207    gcc-8.5.0
powerpc               randconfig-2001-20261207    gcc-8.5.0
powerpc               randconfig-2002-20261207    gcc-8.5.0
powerpc               randconfig-2003-20261207    gcc-14.4.0
powerpc               randconfig-2004-20261207    gcc-14.4.0
powerpc               randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc              randconfig-r2106-20261207    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261207    clang-22   cocci
powerpc              randconfig-r2109-20261207    gcc-16.2.0 cocci
powerpc                      tqm8541_defconfig    gcc-16.2.0
powerpc                      tqm8548_defconfig    gcc-16.2.0
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-2000-20261207    gcc-8.5.0
powerpc64             randconfig-2001-20261207    gcc-8.5.0
powerpc64             randconfig-2002-20261207    gcc-8.5.0
powerpc64             randconfig-2003-20261207    gcc-14.4.0
powerpc64             randconfig-2004-20261207    gcc-14.4.0
powerpc64             randconfig-2200-20261207    gcc-8.5.0  smatch
powerpc64            randconfig-r2102-20261207    clang-24   cocci
powerpc64            randconfig-r2102-20261207    gcc-13.5.0 cocci
powerpc64            randconfig-r2107-20261207    gcc-11.5.0 cocci
powerpc64            randconfig-r2111-20261207    clang-24   cocci
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-2000-20261207    gcc-13.5.0
riscv                 randconfig-2001-20261207    gcc-13.5.0
riscv                 randconfig-2002-20261207    gcc-13.5.0
riscv                 randconfig-2003-20261207    gcc-13.5.0
riscv                 randconfig-2004-20261207    gcc-13.5.0
riscv                 randconfig-2005-20261207    gcc-13.5.0
riscv                 randconfig-2006-20261207    gcc-16.2.0
riscv                 randconfig-2006-20261208    gcc-11.5.0
riscv                 randconfig-2007-20261207    gcc-16.2.0
riscv                 randconfig-2007-20261208    gcc-11.5.0
riscv                 randconfig-2200-20261207    gcc-8.5.0  smatch
riscv                randconfig-r2107-20261207    gcc-16.2.0 cocci
riscv                         rzfive_defconfig    gcc-16.2.0
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-2000-20261207    gcc-8.5.0
s390                  randconfig-2001-20261207    gcc-8.5.0
s390                  randconfig-2002-20261207    gcc-8.5.0
s390                  randconfig-2003-20261207    gcc-8.5.0
s390                  randconfig-2004-20261207    gcc-8.5.0
s390                  randconfig-2005-20261207    gcc-8.5.0
s390                  randconfig-2006-20261207    gcc-16.2.0
s390                  randconfig-2006-20261208    gcc-11.5.0
s390                  randconfig-2007-20261207    gcc-16.2.0
s390                  randconfig-2007-20261208    gcc-11.5.0
s390                  randconfig-2200-20261207    gcc-11.5.0 smatch
s390                 randconfig-r2104-20261207    clang-24   cocci
s390                 randconfig-r2108-20261207    clang-24   cocci
s390                 randconfig-r2109-20261207    gcc-11.5.0 cocci
s390                 randconfig-r2307-20261207    clang-17   sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                         dreamcast_defconfig    gcc-16.2.0
sh                  kfr2r09-romimage_defconfig    gcc-16.2.0
sh                           kfr2r09_defconfig    gcc-16.2.0
sh                    randconfig-2000-20261207    gcc-16.2.0
sh                    randconfig-2001-20261207    gcc-16.2.0
sh                    randconfig-2002-20261207    gcc-16.2.0
sh                    randconfig-2003-20261207    gcc-16.2.0
sh                    randconfig-2004-20261207    gcc-16.2.0
sh                    randconfig-2005-20261207    gcc-16.2.0
sh                    randconfig-2006-20261207    gcc-16.2.0
sh                    randconfig-2006-20261208    gcc-11.5.0
sh                    randconfig-2007-20261207    gcc-16.2.0
sh                    randconfig-2007-20261208    gcc-11.5.0
sh                    randconfig-2200-20261207    gcc-10.5.0 smatch
sh                   randconfig-r2100-20261207    clang-17   cocci
sh                   randconfig-r2100-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2104-20261207    gcc-8.5.0  cocci
sh                   randconfig-r2108-20261207    gcc-11.5.0 cocci
sh                   randconfig-r2111-20261207    clang-22   cocci
sh                   randconfig-r2111-20261207    gcc-15.3.0 cocci
sh                   randconfig-r2305-20261207    gcc-14     sparse
sh                   randconfig-r2308-20261207    clang-17   sparse
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                    secureedge5410_defconfig    gcc-16.2.0
sh                   sh7785lcr_32bit_defconfig    clang-24
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-2000-20261207    gcc-14
sparc                 randconfig-2001-20261207    gcc-14
sparc                 randconfig-2002-20261207    gcc-16.2.0
sparc                 randconfig-2003-20261207    gcc-16.2.0
sparc                 randconfig-2200-20261207    gcc-14.4.0 smatch
sparc                randconfig-r2103-20261207    gcc-8.5.0  cocci
sparc                randconfig-r2105-20261207    gcc-13.5.0 cocci
sparc                randconfig-r2106-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2110-20261207    clang-24   cocci
sparc                randconfig-r2110-20261207    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261207    gcc-16.2.0 cocci
sparc64                           alldefconfig    clang-24
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-2000-20261207    gcc-14
sparc64               randconfig-2001-20261207    gcc-14
sparc64               randconfig-2002-20261207    gcc-16.2.0
sparc64               randconfig-2003-20261207    gcc-16.2.0
sparc64               randconfig-2200-20261207    gcc-15.3.0 smatch
sparc64              randconfig-r2102-20261207    clang-17   cocci
sparc64              randconfig-r2106-20261207    clang-24   cocci
sparc64              randconfig-r2110-20261207    gcc-15.3.0 cocci
sparc64              randconfig-r2311-20261207    clang-17   sparse
um                                alldefconfig    gcc-16.2.0
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-2000-20261207    gcc-14
um                    randconfig-2001-20261207    gcc-14
um                    randconfig-2002-20261207    gcc-16.2.0
um                    randconfig-2003-20261207    gcc-16.2.0
um                    randconfig-2200-20261207    clang-24   smatch
um                   randconfig-r2100-20261207    gcc-10.5.0 cocci
um                   randconfig-r2103-20261207    clang-17   cocci
um                   randconfig-r2304-20261207    gcc-14     sparse
um                   randconfig-r2309-20261207    clang-17   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-2000-20261207    gcc-14
x86_64                randconfig-2001-20261207    gcc-14
x86_64                randconfig-2002-20261207    gcc-14
x86_64                randconfig-2003-20261207    gcc-14
x86_64                randconfig-2004-20261207    gcc-14
x86_64                randconfig-2005-20261207    gcc-14
x86_64                randconfig-2006-20261207    gcc-12
x86_64                randconfig-2007-20261207    gcc-12
x86_64                randconfig-2008-20261207    gcc-12
x86_64                randconfig-2009-20261207    gcc-12
x86_64                randconfig-2010-20261207    gcc-12
x86_64                randconfig-2011-20261207    gcc-12
x86_64                randconfig-2100-20261207    gcc-13     cocci
x86_64                randconfig-2101-20261207    gcc-13     cocci
x86_64                randconfig-2102-20261207    gcc-13     cocci
x86_64                randconfig-2103-20261207    gcc-13     cocci
x86_64                randconfig-2104-20261207    gcc-13     cocci
x86_64                randconfig-2105-20261207    gcc-13     cocci
x86_64                randconfig-2200-20261207    gcc-14     smatch
x86_64                randconfig-2300-20261207    clang-22   sparse
x86_64                randconfig-2301-20261207    clang-22   sparse
x86_64                randconfig-2302-20261207    clang-22   sparse
x86_64               randconfig-r2104-20261207    gcc-10.5.0 cocci
x86_64               randconfig-r2105-20261207    gcc-8.5.0  cocci
x86_64               randconfig-r2107-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2109-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2110-20261207    clang-22   cocci
x86_64               randconfig-r2111-20261207    gcc-16.2.0 cocci
x86_64               randconfig-r2301-20261207    gcc-11.5.0 sparse
x86_64                                rhel-9.4    clang-22
x86_64                            rhel-9.4-bpf    clang-22
x86_64                            rhel-9.4-bpf    gcc-14
x86_64                           rhel-9.4-func    clang-22
x86_64                     rhel-9.4-kselftests    clang-22
x86_64                          rhel-9.4-kunit    clang-22
x86_64                          rhel-9.4-kunit    gcc-14
x86_64                            rhel-9.4-ltp    clang-22
x86_64                            rhel-9.4-ltp    gcc-14
x86_64                           rhel-9.4-rust    clang-22
x86_64                           rhel-9.4-rust    clang-22
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                           iss_defconfig    gcc-16.2.0
xtensa                randconfig-2000-20261207    clang-17
xtensa                randconfig-2001-20261207    clang-17
xtensa                randconfig-2002-20261207    gcc-16.2.0
xtensa                randconfig-2003-20261207    gcc-16.2.0
xtensa                randconfig-2200-20261207    gcc-16.2.0 smatch
xtensa               randconfig-r2101-20261207    clang-24   cocci
xtensa               randconfig-r2108-20261207    gcc-16.2.0 cocci
xtensa                     xip_kc705_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
