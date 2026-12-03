Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318743;
	b=JsnitFWMyr12gIgwKXetYdF3PsRqEyU2aUFSpTCAVH0o/SDaXhXEdYxWRYQUyjJlOy3b
	 W3c5g3l4fg+LojJBOV5QkyC6ur/yb+i2gWRZCeFZOfS87/zbLZGLwIkOVAVChp5kAwana
	 OY8zBBZR8FsVj+EXaSzIYHa/a3+EihjO08ijJK06khAnA9fhzmPAyQmnI5JlCmxl/zM/y
	 JTYO4gZu07AXMBouiUy7/oExigJZE65zrHZ6zQ+n58iutqmkcLVaxi1+z0SaS5LUDdXHb
	 AFYQIxRQd2oBtyq8zBaPxz5I02THMWkJI1ZpVKtSMLp4XDbMwerGC6pfVtcGM8rjZ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318743;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yzblNkVZPlf/yIBjxBznwWDIXbPI6FWP7qYx90aAJt8=;
	b=f+4pon2q03xfbxg29LKTwvguwD7B1e5bWl2gCqoIxevWMLlsUdnDtSdhot9ZXWVEQ4Pg
	 1OaVk+lF9gB8EAcR6fzkwsHTteLrnkYsrSH1olRdSnK4sjC9/t2h3Qlc8zTWzy5AST+fF
	 +kL6KTB60N4CyuImZChBLEfYfsMW3vqcArEDqRXkFf2bOJwn1ICGgsJ3L30oPx2cVFHhE
	 tVGcPvXo+0ZlCetege6Xvb92weo8F+BH3/CelUst4LQ8Igx5/ISFY0iPJYwUtQFnu5YOJ
	 xtE95VhQiXIRvJUVAfs0TQnmepcDOog7iekWF+fK4EsKfRX4jKTAlozvjmFKPq5mT1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QElEmin+;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5671606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 17:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5671606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QElEmin+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796318743; x=1827854743;
  h=date:from:to:cc:subject:message-id;
  bh=yzblNkVZPlf/yIBjxBznwWDIXbPI6FWP7qYx90aAJt8=;
  b=QElEmin+ZCjd5nKd38lttfEmPa4EBIGuWJQnzRfHHRb4rUH7wojegDZW
   54e0GgozNAMjYHiXuTMPYeprO4UUxp7j4TRgNYc43sj6aR1pjwi7XKSQs
   u6/DfNL/VU3f3ETQ7HE/a2GsSIFDce9vxVMsdS2/1+DAIKlQdd82g6t4L
   MnWXx9VYuVMOQR8mLSI4Fl9YBbeN7cqZBa4+LqnWbopSk5t3syFG97QzL
   bIhplw4WrDAZm+4S4srikctSegM48TQ66ucEHVlqIwiqpVCrDAOocsEpO
   zeP5Nr3aVaOoiGpmxaAdTNrDEL/536sI8C7ZVffTAYamoEps86O0T7Gqq
   w==;
X-CSE-ConnectionGUID: Bi61X8wHRneTJpz6Lx2D7A==
X-CSE-MsgGUID: 68QIpgnXRlmezxPbiIt0gA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5199914"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5199914"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:25:42 -0800
X-CSE-ConnectionGUID: ht6HXXgxSLOmvx/mw9Inzg==
X-CSE-MsgGUID: RGVQwBJ4Rf+r9fhxkgprCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14433166"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 09:25:40 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZAYs-00000001iHd-1Qve;
	Thu, 03 Dec 2026 17:25:38 +0000
Date: Fri, 04 Dec 2026 01:24:51 +0800
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [paulmck-rcu:dev] BUILD SUCCESS
 201e43ea2cb272fc88e1f5786c9a3d58c979899c
Message-ID: <20261204012451.ISLxA4mO-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/paulmck/linux-rcu.git dev
branch HEAD: 201e43ea2cb272fc88e1f5786c9a3d58c979899c  rcu: Provide tracing hook for periodic maximum GP duration sampling

elapsed time: 946m

configs tested: 435
configs skipped: 15

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261203    gcc-8.5.0
alpha                 randconfig-2001-20261203    gcc-8.5.0
alpha                 randconfig-2200-20261203    gcc-8.5.0  smatch
alpha                randconfig-r2103-20261203    gcc-8.5.0  cocci
alpha                randconfig-r2106-20261203    gcc-8.5.0  cocci
alpha                randconfig-r2109-20261203    gcc-8.5.0  cocci
alpha                randconfig-r2111-20261203    gcc-11.5.0 cocci
alpha                randconfig-r2111-20261203    gcc-16.2.0 cocci
alpha                randconfig-r2300-20261203    gcc-12.5.0 sparse
alpha                randconfig-r2303-20261203    gcc-12.5.0 sparse
alpha                randconfig-r2306-20261203    clang-24   sparse
alpha                randconfig-r2311-20261203    clang-24   sparse
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                               allyesconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261203    gcc-8.5.0
arc                   randconfig-1001-20261203    gcc-8.5.0
arc                   randconfig-2000-20261203    gcc-12.5.0
arc                   randconfig-2001-20261203    gcc-12.5.0
arc                   randconfig-2002-20261203    gcc-12.5.0
arc                   randconfig-2003-20261203    gcc-12.5.0
arc                   randconfig-2004-20261203    gcc-12.5.0
arc                   randconfig-2005-20261203    gcc-12.5.0
arc                   randconfig-2200-20261203    gcc-8.5.0  smatch
arc                  randconfig-r2101-20261203    clang-19   cocci
arc                  randconfig-r2102-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2103-20261203    clang-19   cocci
arc                  randconfig-r2105-20261203    gcc-14.4.0 cocci
arc                  randconfig-r2107-20261203    gcc-8.5.0  cocci
arc                  randconfig-r2304-20261203    gcc-9.5.0  sparse
arc                  randconfig-r2309-20261203    gcc-10.5.0 sparse
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                        imx_v6_v7_defconfig    gcc-16.2.0
arm                   randconfig-1000-20261203    gcc-8.5.0
arm                   randconfig-1001-20261203    gcc-8.5.0
arm                   randconfig-1002-20261203    gcc-8.5.0
arm                   randconfig-1003-20261203    gcc-8.5.0
arm                   randconfig-2000-20261203    clang-24
arm                   randconfig-2001-20261203    clang-24
arm                   randconfig-2002-20261203    clang-24
arm                   randconfig-2200-20261203    clang-24   smatch
arm                  randconfig-r2100-20261203    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261203    gcc-9.5.0  cocci
arm                  randconfig-r2309-20261203    clang-24   sparse
arm                  randconfig-r2310-20261203    gcc-14     sparse
arm                         vexpress_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261203    clang-24
arm64                 randconfig-1001-20261203    clang-24
arm64                 randconfig-1002-20261203    clang-24
arm64                 randconfig-1003-20261203    clang-24
arm64                 randconfig-2000-20261203    clang-24
arm64                 randconfig-2001-20261203    clang-24
arm64                 randconfig-2002-20261203    clang-24
arm64                 randconfig-2200-20261203    clang-21   smatch
arm64                randconfig-r2101-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2106-20261203    gcc-8.5.0  cocci
arm64                randconfig-r2107-20261203    gcc-16.2.0 cocci
arm64                randconfig-r2301-20261203    gcc-8.5.0  sparse
arm64                randconfig-r2304-20261203    gcc-12.5.0 sparse
arm64                randconfig-r2304-20261203    gcc-14.4.0 sparse
arm64                randconfig-r2304-20261203    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261203    clang-24
csky                  randconfig-1001-20261203    clang-24
csky                  randconfig-2000-20261203    clang-24
csky                  randconfig-2001-20261203    clang-24
csky                  randconfig-2200-20261203    gcc-10.5.0 smatch
csky                 randconfig-r2100-20261203    gcc-9.5.0  cocci
csky                 randconfig-r2104-20261203    gcc-14.4.0 cocci
csky                 randconfig-r2104-20261203    gcc-9.5.0  cocci
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261203    gcc-11.5.0
hexagon               randconfig-1001-20261203    gcc-11.5.0
hexagon               randconfig-2000-20261203    clang-24
hexagon               randconfig-2001-20261203    clang-24
hexagon               randconfig-2200-20261203    clang-17   smatch
hexagon              randconfig-r2100-20261203    gcc-14.4.0 cocci
hexagon              randconfig-r2102-20261203    clang-22   cocci
hexagon              randconfig-r2107-20261203    gcc-14     cocci
hexagon              randconfig-r2300-20261203    gcc-9.5.0  sparse
hexagon              randconfig-r2301-20261203    gcc-12.5.0 sparse
hexagon              randconfig-r2305-20261203    gcc-12.5.0 sparse
hexagon              randconfig-r2305-20261203    gcc-8.5.0  sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386        buildonly-randconfig-1000-20261203    clang-22
i386        buildonly-randconfig-1001-20261203    clang-22
i386        buildonly-randconfig-1002-20261203    clang-22
i386        buildonly-randconfig-1003-20261203    clang-22
i386        buildonly-randconfig-1004-20261203    clang-22
i386        buildonly-randconfig-1005-20261203    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261203    clang-22
i386                  randconfig-1001-20261203    clang-22
i386                  randconfig-1002-20261203    clang-22
i386                  randconfig-1003-20261203    clang-22
i386                  randconfig-1004-20261203    clang-22
i386                  randconfig-1005-20261203    clang-22
i386                  randconfig-1006-20261203    clang-22
i386                  randconfig-2000-20261203    gcc-14
i386                  randconfig-2001-20261203    gcc-14
i386                  randconfig-2002-20261203    gcc-14
i386                  randconfig-2003-20261203    gcc-14
i386                  randconfig-2004-20261203    gcc-14
i386                  randconfig-2005-20261203    gcc-14
i386                  randconfig-2100-20261203    gcc-14     cocci
i386                  randconfig-2101-20261203    gcc-14     cocci
i386                  randconfig-2102-20261203    gcc-14     cocci
i386                  randconfig-2103-20261203    gcc-14     cocci
i386                  randconfig-2104-20261203    gcc-14     cocci
i386                  randconfig-2105-20261203    gcc-14     cocci
i386                  randconfig-2200-20261203    gcc-14     smatch
i386                  randconfig-2300-20261203    gcc-14     sparse
i386                  randconfig-2301-20261203    gcc-14     sparse
i386                  randconfig-2302-20261203    gcc-14     sparse
i386                 randconfig-r2101-20261203    gcc-9.5.0  cocci
i386                 randconfig-r2108-20261203    gcc-11.5.0 cocci
i386                 randconfig-r2108-20261203    gcc-8.5.0  cocci
i386                 randconfig-r2110-20261203    gcc-16.2.0 cocci
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261203    gcc-11.5.0
loongarch             randconfig-1001-20261203    gcc-11.5.0
loongarch             randconfig-2000-20261203    gcc-16.2.0
loongarch             randconfig-2001-20261203    gcc-16.2.0
loongarch             randconfig-2200-20261203    clang-24   smatch
loongarch            randconfig-r2102-20261203    clang-19   cocci
loongarch            randconfig-r2106-20261203    gcc-16.2.0 cocci
loongarch            randconfig-r2106-20261203    gcc-8.5.0  cocci
loongarch            randconfig-r2108-20261203    gcc-9.5.0  cocci
loongarch            randconfig-r2306-20261203    gcc-10.5.0 sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                                 defconfig    clang-24
m68k                             mac_defconfig    gcc-16.2.0
m68k                           multi_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261203    gcc-8.5.0
m68k                  randconfig-2001-20261203    gcc-8.5.0
m68k                  randconfig-2200-20261203    gcc-11.5.0 smatch
m68k                 randconfig-r2103-20261203    gcc-14.4.0 cocci
m68k                 randconfig-r2103-20261203    gcc-15.3.0 cocci
m68k                 randconfig-r2107-20261203    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261203    gcc-8.5.0  cocci
m68k                 randconfig-r2302-20261203    gcc-14.4.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261203    gcc-8.5.0
microblaze            randconfig-2001-20261203    gcc-8.5.0
microblaze            randconfig-2200-20261203    gcc-8.5.0  smatch
microblaze           randconfig-r2108-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2110-20261203    gcc-8.5.0  cocci
microblaze           randconfig-r2306-20261203    gcc-10.5.0 sparse
microblaze           randconfig-r2307-20261203    gcc-10.5.0 sparse
microblaze           randconfig-r2308-20261203    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                  randconfig-2000-20261203    gcc-16.2.0
mips                  randconfig-2001-20261203    gcc-16.2.0
mips                  randconfig-2002-20261203    gcc-16.2.0
mips                  randconfig-2200-20261203    clang-17   smatch
mips                 randconfig-r2102-20261203    clang-22   cocci
mips                 randconfig-r2108-20261203    gcc-14     cocci
mips                 randconfig-r2110-20261203    gcc-8.5.0  cocci
mips                 randconfig-r2306-20261203    gcc-11.5.0 sparse
mips                 randconfig-r2306-20261203    gcc-14     sparse
mips                 randconfig-r2311-20261203    gcc-9.5.0  sparse
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261203    gcc-11.5.0
nios2                 randconfig-1001-20261203    gcc-11.5.0
nios2                 randconfig-2000-20261203    gcc-16.2.0
nios2                 randconfig-2001-20261203    gcc-16.2.0
nios2                 randconfig-2200-20261203    gcc-10.5.0 smatch
nios2                randconfig-r2100-20261203    clang-19   cocci
nios2                randconfig-r2102-20261203    gcc-8.5.0  cocci
nios2                randconfig-r2105-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2106-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2107-20261203    gcc-13.5.0 cocci
nios2                randconfig-r2109-20261203    gcc-16.2.0 cocci
nios2                randconfig-r2110-20261203    gcc-9.5.0  cocci
nios2                randconfig-r2302-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2308-20261203    gcc-14     sparse
nios2                randconfig-r2309-20261203    gcc-9.5.0  sparse
nios2                randconfig-r2310-20261203    gcc-11.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261203    gcc-16.2.0
openrisc              randconfig-2001-20261203    gcc-16.2.0
openrisc              randconfig-2002-20261203    gcc-16.2.0
openrisc              randconfig-2200-20261203    gcc-16.2.0 smatch
openrisc             randconfig-r2100-20261203    gcc-15.3.0 cocci
openrisc             randconfig-r2110-20261203    gcc-14     cocci
openrisc             randconfig-r2306-20261203    gcc-14     sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                randconfig-1000-20261203    gcc-8.5.0
parisc                randconfig-1001-20261203    gcc-8.5.0
parisc                randconfig-2000-20261203    gcc-16.2.0
parisc                randconfig-2001-20261203    gcc-16.2.0
parisc                randconfig-2200-20261203    gcc-16.2.0 smatch
parisc               randconfig-r2107-20261203    gcc-8.5.0  cocci
parisc               randconfig-r2109-20261203    gcc-8.5.0  cocci
parisc               randconfig-r2302-20261203    gcc-12.5.0 sparse
parisc               randconfig-r2303-20261203    gcc-8.5.0  sparse
parisc               randconfig-r2307-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2307-20261203    gcc-14     sparse
parisc               randconfig-r2308-20261203    gcc-10.5.0 sparse
parisc               randconfig-r2311-20261203    gcc-14     sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                      ep8248e_defconfig    gcc-16.2.0
powerpc                     mvme5100_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261203    gcc-8.5.0
powerpc               randconfig-1001-20261203    gcc-8.5.0
powerpc               randconfig-2000-20261203    gcc-8.5.0
powerpc               randconfig-2001-20261203    gcc-8.5.0
powerpc               randconfig-2002-20261203    gcc-8.5.0
powerpc               randconfig-2200-20261203    gcc-15.3.0 smatch
powerpc              randconfig-r2100-20261203    clang-22   cocci
powerpc              randconfig-r2104-20261203    gcc-8.5.0  cocci
powerpc              randconfig-r2109-20261203    gcc-13.5.0 cocci
powerpc              randconfig-r2301-20261203    gcc-9.5.0  sparse
powerpc              randconfig-r2303-20261203    gcc-9.5.0  sparse
powerpc              randconfig-r2305-20261203    gcc-14.4.0 sparse
powerpc              randconfig-r2308-20261203    clang-24   sparse
powerpc              randconfig-r2310-20261203    gcc-10.5.0 sparse
powerpc64             randconfig-1000-20261203    gcc-8.5.0
powerpc64             randconfig-1001-20261203    gcc-8.5.0
powerpc64             randconfig-2000-20261203    gcc-8.5.0
powerpc64             randconfig-2001-20261203    gcc-8.5.0
powerpc64             randconfig-2002-20261203    gcc-8.5.0
powerpc64             randconfig-2200-20261203    gcc-8.5.0  smatch
powerpc64            randconfig-r2101-20261203    clang-22   cocci
powerpc64            randconfig-r2105-20261203    gcc-15.3.0 cocci
powerpc64            randconfig-r2109-20261203    gcc-11.5.0 cocci
powerpc64            randconfig-r2111-20261203    gcc-14     cocci
powerpc64            randconfig-r2111-20261203    gcc-9.5.0  cocci
powerpc64            randconfig-r2308-20261203    gcc-11.5.0 sparse
powerpc64            randconfig-r2309-20261203    gcc-10.5.0 sparse
powerpc64            randconfig-r2310-20261203    clang-24   sparse
powerpc64            randconfig-r2311-20261203    gcc-10.5.0 sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                     nommu_virt_defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261203    gcc-13.5.0
riscv                 randconfig-1001-20261203    gcc-13.5.0
riscv                 randconfig-2000-20261203    clang-22
riscv                 randconfig-2001-20261203    clang-22
riscv                 randconfig-2002-20261203    clang-22
riscv                 randconfig-2003-20261203    clang-22
riscv                 randconfig-2004-20261203    clang-22
riscv                 randconfig-2005-20261203    clang-22
riscv                 randconfig-2200-20261203    gcc-8.5.0  smatch
riscv                randconfig-r2107-20261203    gcc-11.5.0 cocci
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261203    gcc-13.5.0
s390                  randconfig-1001-20261203    gcc-13.5.0
s390                  randconfig-2000-20261203    gcc-11.5.0
s390                  randconfig-2001-20261203    gcc-11.5.0
s390                  randconfig-2002-20261203    gcc-11.5.0
s390                  randconfig-2003-20261203    gcc-11.5.0
s390                  randconfig-2004-20261203    gcc-11.5.0
s390                  randconfig-2005-20261203    gcc-11.5.0
s390                  randconfig-2200-20261203    clang-17   smatch
s390                 randconfig-r2101-20261203    clang-22   cocci
s390                 randconfig-r2102-20261203    gcc-15.3.0 cocci
s390                 randconfig-r2104-20261203    clang-19   cocci
s390                 randconfig-r2106-20261203    gcc-14     cocci
s390                 randconfig-r2108-20261203    gcc-13.5.0 cocci
s390                 randconfig-r2300-20261203    gcc-8.5.0  sparse
s390                 randconfig-r2302-20261203    gcc-9.5.0  sparse
s390                 randconfig-r2307-20261203    gcc-11.5.0 sparse
s390                 randconfig-r2309-20261203    gcc-11.5.0 sparse
s390                 randconfig-r2311-20261203    gcc-10.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                                   defconfig    gcc-14
sh                    randconfig-1000-20261203    gcc-13.5.0
sh                    randconfig-1001-20261203    gcc-13.5.0
sh                    randconfig-2000-20261203    gcc-12.5.0
sh                    randconfig-2001-20261203    gcc-12.5.0
sh                    randconfig-2002-20261203    gcc-12.5.0
sh                    randconfig-2003-20261203    gcc-12.5.0
sh                    randconfig-2004-20261203    gcc-12.5.0
sh                    randconfig-2005-20261203    gcc-12.5.0
sh                    randconfig-2200-20261203    gcc-10.5.0 smatch
sh                   randconfig-r2102-20261203    gcc-9.5.0  cocci
sh                   randconfig-r2109-20261203    gcc-8.5.0  cocci
sh                   randconfig-r2110-20261203    gcc-13.5.0 cocci
sh                   randconfig-r2110-20261203    gcc-8.5.0  cocci
sh                           rsk7201_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261203    gcc-14
sparc                 randconfig-1001-20261203    gcc-14
sparc                 randconfig-2000-20261203    clang-24
sparc                 randconfig-2001-20261203    clang-24
sparc                 randconfig-2200-20261203    gcc-14.4.0 smatch
sparc                randconfig-r2105-20261203    clang-22   cocci
sparc                randconfig-r2107-20261203    gcc-9.5.0  cocci
sparc                randconfig-r2108-20261203    gcc-16.2.0 cocci
sparc                randconfig-r2111-20261203    gcc-13.5.0 cocci
sparc                randconfig-r2300-20261203    gcc-14.4.0 sparse
sparc                randconfig-r2310-20261203    gcc-14     sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261203    gcc-14
sparc64               randconfig-1001-20261203    gcc-14
sparc64               randconfig-2000-20261203    clang-24
sparc64               randconfig-2001-20261203    clang-24
sparc64               randconfig-2200-20261203    clang-24   smatch
sparc64              randconfig-r2100-20261203    clang-22   cocci
sparc64              randconfig-r2101-20261203    gcc-14.4.0 cocci
sparc64              randconfig-r2104-20261203    clang-22   cocci
sparc64              randconfig-r2106-20261203    gcc-11.5.0 cocci
sparc64              randconfig-r2106-20261203    gcc-9.5.0  cocci
sparc64              randconfig-r2305-20261203    gcc-9.5.0  sparse
sparc64              randconfig-r2309-20261203    gcc-14     sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261203    gcc-14
um                    randconfig-1001-20261203    gcc-14
um                    randconfig-2000-20261203    clang-24
um                    randconfig-2001-20261203    clang-24
um                    randconfig-2200-20261203    clang-18   smatch
um                   randconfig-r2103-20261203    clang-22   cocci
um                   randconfig-r2109-20261203    gcc-14     cocci
um                   randconfig-r2109-20261203    gcc-9.5.0  cocci
um                   randconfig-r2300-20261203    gcc-9.5.0  sparse
um                   randconfig-r2303-20261203    gcc-9.5.0  sparse
um                   randconfig-r2308-20261203    gcc-14     sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261203    gcc-13
x86_64      buildonly-randconfig-1001-20261203    gcc-13
x86_64      buildonly-randconfig-1002-20261203    gcc-13
x86_64      buildonly-randconfig-1003-20261203    gcc-13
x86_64      buildonly-randconfig-1004-20261203    gcc-13
x86_64      buildonly-randconfig-1005-20261203    gcc-13
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261203    clang-22
x86_64                randconfig-1001-20261203    clang-22
x86_64                randconfig-1002-20261203    clang-22
x86_64                randconfig-1003-20261203    clang-22
x86_64                randconfig-1004-20261203    clang-22
x86_64                randconfig-1005-20261203    clang-22
x86_64                randconfig-2000-20261203    gcc-14
x86_64                randconfig-2001-20261203    gcc-14
x86_64                randconfig-2002-20261203    gcc-14
x86_64                randconfig-2003-20261203    gcc-14
x86_64                randconfig-2004-20261203    gcc-14
x86_64                randconfig-2005-20261203    gcc-14
x86_64                randconfig-2100-20261203    clang-22   cocci
x86_64                randconfig-2101-20261203    clang-22   cocci
x86_64                randconfig-2102-20261203    clang-22   cocci
x86_64                randconfig-2103-20261203    clang-22   cocci
x86_64                randconfig-2104-20261203    clang-22   cocci
x86_64                randconfig-2105-20261203    clang-22   cocci
x86_64                randconfig-2200-20261203    gcc-14     smatch
x86_64                randconfig-2300-20261203    gcc-14     sparse
x86_64                randconfig-2301-20261203    gcc-14     sparse
x86_64                randconfig-2302-20261203    gcc-14     sparse
x86_64               randconfig-r2103-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    clang-22   cocci
x86_64               randconfig-r2104-20261203    gcc-15.3.0 cocci
x86_64               randconfig-r2105-20261203    clang-22   cocci
x86_64               randconfig-r2110-20261203    gcc-11.5.0 cocci
x86_64               randconfig-r2111-20261203    gcc-8.5.0  cocci
x86_64               randconfig-r2307-20261203    clang-24   sparse
x86_64               randconfig-r2307-20261203    gcc-14     sparse
x86_64               randconfig-r2307-20261203    gcc-9.5.0  sparse
x86_64               randconfig-r2311-20261203    gcc-11.5.0 sparse
x86_64               randconfig-r2311-20261203    gcc-14     sparse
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
xtensa                randconfig-1000-20261203    gcc-14
xtensa                randconfig-1001-20261203    gcc-14
xtensa                randconfig-2000-20261203    clang-24
xtensa                randconfig-2001-20261203    clang-24
xtensa                randconfig-2200-20261203    gcc-12.5.0 smatch
xtensa               randconfig-r2101-20261203    gcc-15.3.0 cocci
xtensa               randconfig-r2105-20261203    clang-19   cocci
xtensa               randconfig-r2105-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261203    gcc-8.5.0  cocci
xtensa               randconfig-r2303-20261203    gcc-14.4.0 sparse
xtensa               randconfig-r2304-20261203    gcc-9.5.0  sparse
xtensa               randconfig-r2309-20261203    gcc-14     sparse
xtensa               randconfig-r2310-20261203    gcc-9.5.0  sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
