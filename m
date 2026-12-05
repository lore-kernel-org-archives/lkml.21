Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796500299;
	b=YniuLPjTZq6SZwRfdzRq+Zsjig9EYFpAURyV8v5iY+ztb2+/fx5t4AopE9W8kZp98GdZ
	 IPJNevWeUoT/jm6nS5S+CkXlV6rRcnNzbptH44rsJJe9ooYk9goFkNtJj1Qv7Yhz0vD5m
	 pl2gvSaNhGVz3p+AAU5sMuGvUa2X1cx4WoxMICoBQRJuCQhb6q6oL6cBwhQd6csR8Scew
	 7coWZcc52bvLjgFIpz3465Q+ng8e0qKrckESW/hZeIZ5tt9NkAZ00lM0UQ9fa55ToWqAa
	 ox8xM7mX4qHYEzworNMQN2O35Kn6a+cfIhunTexrc9p/sz+UhfZkVQAXIcU17Mpbr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796500299;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uxttKzd+o+AfXr2aegYOtmOIbkiNXePJZzUAvcDSoI8=;
	b=K8KjrBdlL4tjF7iQi60Q8jf+JDvbmVKa3/RaUGMmp/C0Lw1oJlxb+BaJtQtC059k+cMF
	 WSDYMHkXXaPqVbocmNVMRViInzpvc3tiQoHIArZBrwRBtRYkcLlViSr8xmoVb71a7hwrw
	 5vRuCu17dwi+xh7dFcRXoDOTST8CeXZonzDOP3LQSGVg9HrpvHOvEJ37f1k4loLfK9NN7
	 OWxJ5eOUFVrNPJXMXbvadm+NWScYTeUZBsZqgMqNdAigsys2HBJwYEI+SSYCNkSqWXR6x
	 SCTwyKvIl9yd+BO+jKCgO7w+w1wtzG+XQtQaDrT/wIJnrd4fCMg98SBhWaERMjIYylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wle5kzDs;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B8D606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wle5kzDs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796500299; x=1828036299;
  h=date:from:to:cc:subject:message-id;
  bh=uxttKzd+o+AfXr2aegYOtmOIbkiNXePJZzUAvcDSoI8=;
  b=Wle5kzDsBhpqk0NbYkoiPmP9nvLfiMI9IXzA3xkikl1M+FkVDfwdQuV+
   ufkg2GATUa9A81IofoGIRmbSl8Y2aXQlaedV3l2KakxgYK7u1o/0fUrGW
   rSsqMrDNYycIYrYD/HB9n9Bv80DUYhIl9MIv+Q/k4ImxAs6FQYd0qBD5w
   rSUHjRJ+aegIsnqBIw1OEwYCRSAjF2cPB/gIPSGpPyMqvKeoQFgYeOjPa
   mCLxRlafIu3alpspBOwRAoZpSMkk6mGJvaQ9qYsoL3RbybGsxOO+5xhUN
   W5s3G1xuUfp562hQ9+aXMjjDjBUjmRN22qEuh9hMVs7VzAVJNpkq4w7mD
   A==;
X-CSE-ConnectionGUID: tzUgoOE9Q46On0yo1GLtjg==
X-CSE-MsgGUID: SRIV1ImsTEe29A/pK/cJAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5473113"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5473113"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 11:51:39 -0800
X-CSE-ConnectionGUID: cMTXzM+pTuWubfsY6nO7IA==
X-CSE-MsgGUID: Yf9BFqIcSa+pdMpxB4PlFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5812475"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 05 Dec 2026 11:51:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZvnD-00000001ms5-0ueT;
	Sat, 05 Dec 2026 19:51:35 +0000
Date: Sun, 06 Dec 2026 03:51:04 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:master] BUILD SUCCESS
 c80d44e05ac2811761fe0f4266125134f1eb04f1
Message-ID: <20261206035104.e6TTAen9-lkp@intel.com>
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
branch HEAD: c80d44e05ac2811761fe0f4266125134f1eb04f1  Merge branch into tip/master: 'x86/sev'

elapsed time: 798m

configs tested: 559
configs skipped: 28

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                              allnoconfig    gcc-16.2.0
alpha                             allyesconfig    gcc-16.2.0
alpha                                defconfig    gcc-16.2.0
alpha                 randconfig-2000-20261204    gcc-8.5.0
alpha                 randconfig-2001-20261204    gcc-8.5.0
alpha                 randconfig-2200-20261204    gcc-8.5.0  smatch
alpha                randconfig-r2102-20261204    gcc-14     cocci
alpha                randconfig-r2102-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2107-20261204    gcc-16.2.0 cocci
alpha                randconfig-r2107-20261204    gcc-8.5.0  cocci
alpha                randconfig-r2109-20261204    clang-20   cocci
alpha                randconfig-r2300-20261204    gcc-11.5.0 sparse
alpha                randconfig-r2300-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2304-20261204    gcc-16.2.0 sparse
alpha                randconfig-r2307-20261204    clang-22   sparse
alpha                randconfig-r2308-20261204    gcc-12.5.0 sparse
arc                               alldefconfig    gcc-16.2.0
arc                               allmodconfig    clang-24
arc                                allnoconfig    gcc-16.2.0
arc                               allyesconfig    clang-24
arc                           axs101_defconfig    gcc-16.2.0
arc                                  defconfig    gcc-16.2.0
arc                   randconfig-1000-20261205    gcc-15.3.0
arc                   randconfig-1000-20261206    gcc-8.5.0
arc                   randconfig-1001-20261205    gcc-15.3.0
arc                   randconfig-1001-20261206    gcc-8.5.0
arc                   randconfig-2000-20261204    gcc-15.3.0
arc                   randconfig-2001-20261204    gcc-15.3.0
arc                   randconfig-2002-20261204    gcc-15.3.0
arc                   randconfig-2003-20261204    gcc-15.3.0
arc                   randconfig-2004-20261204    gcc-15.3.0
arc                   randconfig-2005-20261204    gcc-15.3.0
arc                   randconfig-2200-20261204    gcc-8.5.0  smatch
arc                  randconfig-r2109-20261204    gcc-16.2.0 cocci
arc                  randconfig-r2110-20261204    clang-20   cocci
arc                  randconfig-r2111-20261204    clang-24   cocci
arc                  randconfig-r2300-20261204    gcc-10.5.0 sparse
arc                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2302-20261204    gcc-16.2.0 sparse
arc                  randconfig-r2307-20261204    gcc-8.5.0  sparse
arc                  randconfig-r2308-20261204    clang-17   sparse
arc                  randconfig-r2308-20261204    gcc-11.5.0 sparse
arc                  randconfig-r2309-20261204    clang-20   sparse
arc                  randconfig-r2309-20261204    gcc-8.5.0  sparse
arc                     vdk_hs38_smp_defconfig    clang-24
arm                               alldefconfig    gcc-16.2.0
arm                                allnoconfig    gcc-16.2.0
arm                               allyesconfig    clang-24
arm                          at91_dt_defconfig    gcc-16.2.0
arm                         clps711x_defconfig    gcc-16.2.0
arm                      davinci_all_defconfig    clang-24
arm                                  defconfig    gcc-16.2.0
arm                             mmp2_defconfig    gcc-16.2.0
arm                         multi_v7_defconfig    gcc-16.2.0
arm                        omap2plus_defconfig    gcc-16.2.0
arm                           pxa168_defconfig    gcc-16.2.0
arm                           pxa910_defconfig    gcc-16.2.0
arm                              pxa_defconfig    gcc-16.2.0
arm                             qcom_defconfig    clang-24
arm                   randconfig-1000-20261205    gcc-15.3.0
arm                   randconfig-1000-20261206    gcc-8.5.0
arm                   randconfig-1001-20261205    gcc-15.3.0
arm                   randconfig-1001-20261206    gcc-8.5.0
arm                   randconfig-1002-20261205    gcc-15.3.0
arm                   randconfig-1002-20261206    gcc-8.5.0
arm                   randconfig-1003-20261205    gcc-15.3.0
arm                   randconfig-1003-20261206    gcc-8.5.0
arm                   randconfig-2000-20261204    gcc-15.3.0
arm                   randconfig-2001-20261204    gcc-15.3.0
arm                   randconfig-2002-20261204    gcc-15.3.0
arm                   randconfig-2200-20261204    gcc-8.5.0  smatch
arm                  randconfig-r2100-20261204    clang-24   cocci
arm                  randconfig-r2101-20261204    gcc-14.4.0 cocci
arm                  randconfig-r2101-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2102-20261204    gcc-8.5.0  cocci
arm                  randconfig-r2103-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2106-20261204    clang-24   cocci
arm                  randconfig-r2109-20261204    clang-24   cocci
arm                  randconfig-r2110-20261204    gcc-16.2.0 cocci
arm                  randconfig-r2301-20261204    gcc-16.2.0 sparse
arm                  randconfig-r2302-20261204    gcc-10.5.0 sparse
arm                  randconfig-r2309-20261204    clang-24   sparse
arm                  randconfig-r2310-20261204    gcc-11.5.0 sparse
arm                  randconfig-r2310-20261204    gcc-8.5.0  sparse
arm                          s3c6400_defconfig    gcc-16.2.0
arm64                             allmodconfig    clang-24
arm64                              allnoconfig    gcc-16.2.0
arm64                                defconfig    gcc-16.2.0
arm64                 randconfig-1000-20261205    clang-17
arm64                 randconfig-1001-20261205    clang-17
arm64                 randconfig-1002-20261205    clang-17
arm64                 randconfig-1003-20261205    clang-17
arm64                 randconfig-2000-20261204    gcc-15.3.0
arm64                 randconfig-2001-20261204    gcc-15.3.0
arm64                 randconfig-2002-20261204    gcc-15.3.0
arm64                 randconfig-2200-20261204    gcc-14.4.0 smatch
arm64                randconfig-r2100-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2102-20261204    clang-17   cocci
arm64                randconfig-r2102-20261204    clang-24   cocci
arm64                randconfig-r2103-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2104-20261204    clang-17   cocci
arm64                randconfig-r2104-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2105-20261204    clang-24   cocci
arm64                randconfig-r2108-20261204    gcc-16.2.0 cocci
arm64                randconfig-r2109-20261204    gcc-12.5.0 cocci
arm64                randconfig-r2109-20261204    gcc-8.5.0  cocci
arm64                randconfig-r2302-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2303-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2304-20261204    gcc-16.2.0 sparse
arm64                randconfig-r2306-20261204    gcc-8.5.0  sparse
csky                              allmodconfig    gcc-16.2.0
csky                               allnoconfig    gcc-16.2.0
csky                                 defconfig    gcc-16.2.0
csky                  randconfig-1000-20261205    clang-17
csky                  randconfig-1001-20261205    clang-17
csky                  randconfig-2000-20261204    clang-24
csky                  randconfig-2001-20261204    clang-24
csky                  randconfig-2200-20261204    gcc-16.2.0 smatch
csky                 randconfig-r2100-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2101-20261204    gcc-16.2.0 cocci
csky                 randconfig-r2105-20261204    gcc-14     cocci
csky                 randconfig-r2107-20261204    clang-20   cocci
csky                 randconfig-r2303-20261204    gcc-10.5.0 sparse
csky                 randconfig-r2303-20261204    gcc-9.5.0  sparse
csky                 randconfig-r2305-20261204    gcc-16.2.0 sparse
csky                 randconfig-r2306-20261204    clang-24   sparse
hexagon                           allmodconfig    gcc-16.2.0
hexagon                            allnoconfig    gcc-16.2.0
hexagon                              defconfig    gcc-16.2.0
hexagon               randconfig-1000-20261205    gcc-8.5.0
hexagon               randconfig-1000-20261206    gcc-10.5.0
hexagon               randconfig-1001-20261205    gcc-8.5.0
hexagon               randconfig-1001-20261206    gcc-10.5.0
hexagon               randconfig-2000-20261204    clang-24
hexagon               randconfig-2001-20261204    clang-24
hexagon               randconfig-2200-20261204    clang-17   smatch
hexagon              randconfig-r2100-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2104-20261204    clang-24   cocci
hexagon              randconfig-r2106-20261204    gcc-16.2.0 cocci
hexagon              randconfig-r2107-20261204    gcc-12.5.0 cocci
hexagon              randconfig-r2111-20261204    clang-24   cocci
hexagon              randconfig-r2303-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2304-20261204    gcc-16.2.0 sparse
hexagon              randconfig-r2305-20261204    gcc-8.5.0  sparse
hexagon              randconfig-r2306-20261204    clang-17   sparse
i386                              allmodconfig    clang-22
i386                               allnoconfig    gcc-16.2.0
i386                              allyesconfig    clang-22
i386                                 defconfig    gcc-16.2.0
i386                  randconfig-1000-20261205    gcc-14
i386                  randconfig-1000-20261206    gcc-12
i386                  randconfig-1001-20261205    gcc-14
i386                  randconfig-1001-20261206    gcc-12
i386                  randconfig-1002-20261205    gcc-14
i386                  randconfig-1002-20261206    gcc-12
i386                  randconfig-1003-20261205    gcc-14
i386                  randconfig-1003-20261206    gcc-12
i386                  randconfig-1004-20261205    gcc-14
i386                  randconfig-1004-20261206    gcc-12
i386                  randconfig-1005-20261205    gcc-14
i386                  randconfig-1005-20261206    gcc-12
i386                  randconfig-1006-20261205    gcc-14
i386                  randconfig-1006-20261206    gcc-12
i386                  randconfig-2000-20261204    gcc-14
i386                  randconfig-2001-20261204    gcc-14
i386                  randconfig-2002-20261204    gcc-14
i386                  randconfig-2003-20261204    gcc-14
i386                  randconfig-2004-20261204    gcc-14
i386                  randconfig-2005-20261204    gcc-14
i386                  randconfig-2100-20261204    gcc-14     cocci
i386                  randconfig-2101-20261204    gcc-14     cocci
i386                  randconfig-2102-20261204    gcc-14     cocci
i386                  randconfig-2103-20261204    gcc-14     cocci
i386                  randconfig-2104-20261204    gcc-14     cocci
i386                  randconfig-2105-20261204    gcc-14     cocci
i386                  randconfig-2200-20261204    gcc-14     smatch
i386                  randconfig-2300-20261204    gcc-14     sparse
i386                  randconfig-2301-20261204    gcc-14     sparse
i386                  randconfig-2302-20261204    gcc-14     sparse
i386                 randconfig-r2101-20261204    gcc-14     cocci
i386                 randconfig-r2302-20261204    gcc-11.5.0 sparse
i386                 randconfig-r2302-20261204    gcc-8.5.0  sparse
i386                 randconfig-r2311-20261204    gcc-8.5.0  sparse
loongarch                         allmodconfig    clang-24
loongarch                          allnoconfig    gcc-16.2.0
loongarch                            defconfig    clang-24
loongarch             randconfig-1000-20261205    gcc-8.5.0
loongarch             randconfig-1000-20261206    gcc-10.5.0
loongarch             randconfig-1001-20261205    gcc-8.5.0
loongarch             randconfig-1001-20261206    gcc-10.5.0
loongarch             randconfig-2000-20261204    clang-24
loongarch             randconfig-2001-20261204    clang-24
loongarch             randconfig-2200-20261204    clang-18   smatch
loongarch            randconfig-r2104-20261204    clang-24   cocci
loongarch            randconfig-r2105-20261204    clang-17   cocci
loongarch            randconfig-r2105-20261204    clang-24   cocci
loongarch            randconfig-r2106-20261204    clang-20   cocci
loongarch            randconfig-r2106-20261204    gcc-8.5.0  cocci
loongarch            randconfig-r2301-20261204    gcc-16.2.0 sparse
loongarch            randconfig-r2306-20261204    gcc-11.5.0 sparse
loongarch            randconfig-r2311-20261204    clang-22   sparse
m68k                              allmodconfig    gcc-16.2.0
m68k                               allnoconfig    gcc-16.2.0
m68k                              allyesconfig    clang-24
m68k                          amcore_defconfig    clang-24
m68k                                 defconfig    clang-24
m68k                        m5208evb_defconfig    gcc-11.5.0
m68k                        m5275evb_defconfig    gcc-11.5.0
m68k                        m5282evb_defconfig    gcc-16.2.0
m68k                          nettel_defconfig    gcc-16.2.0
m68k                  randconfig-2000-20261204    gcc-8.5.0
m68k                  randconfig-2001-20261204    gcc-8.5.0
m68k                  randconfig-2200-20261204    gcc-16.2.0 smatch
m68k                 randconfig-r2104-20261204    gcc-14.4.0 cocci
m68k                 randconfig-r2106-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2111-20261204    gcc-8.5.0  cocci
m68k                 randconfig-r2303-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2304-20261204    gcc-11.5.0 sparse
m68k                 randconfig-r2305-20261204    gcc-10.5.0 sparse
m68k                 randconfig-r2310-20261204    gcc-12.5.0 sparse
microblaze                         allnoconfig    gcc-16.2.0
microblaze                        allyesconfig    gcc-16.2.0
microblaze                           defconfig    clang-24
microblaze            randconfig-2000-20261204    gcc-8.5.0
microblaze            randconfig-2001-20261204    gcc-8.5.0
microblaze            randconfig-2200-20261204    gcc-13.5.0 smatch
microblaze           randconfig-r2101-20261204    clang-24   cocci
microblaze           randconfig-r2103-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2105-20261204    gcc-8.5.0  cocci
microblaze           randconfig-r2109-20261204    gcc-16.2.0 cocci
microblaze           randconfig-r2304-20261204    gcc-10.5.0 sparse
microblaze           randconfig-r2305-20261204    gcc-9.5.0  sparse
mips                              allmodconfig    gcc-16.2.0
mips                               allnoconfig    gcc-16.2.0
mips                              allyesconfig    gcc-16.2.0
mips                   cavium_octeon_defconfig    gcc-16.2.0
mips                            ci20_defconfig    gcc-16.2.0
mips                      decstation_defconfig    gcc-11.5.0
mips                           eyeq6_defconfig    gcc-16.2.0
mips                      eyeq6lplus_defconfig    gcc-16.2.0
mips                            ip22_defconfig    gcc-16.2.0
mips                       maltaaprp_defconfig    gcc-16.2.0
mips                       maltasmvp_defconfig    gcc-16.2.0
mips                  randconfig-2000-20261204    gcc-15.3.0
mips                  randconfig-2001-20261204    gcc-15.3.0
mips                  randconfig-2002-20261204    gcc-15.3.0
mips                  randconfig-2200-20261204    gcc-11.5.0 smatch
mips                 randconfig-r2103-20261204    clang-24   cocci
mips                 randconfig-r2105-20261204    gcc-14.4.0 cocci
mips                 randconfig-r2105-20261204    gcc-16.2.0 cocci
mips                 randconfig-r2109-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2110-20261204    gcc-8.5.0  cocci
mips                 randconfig-r2304-20261204    clang-24   sparse
mips                 randconfig-r2305-20261204    gcc-8.5.0  sparse
mips                 randconfig-r2306-20261204    clang-22   sparse
nios2                          10m50_defconfig    gcc-16.2.0
nios2                             alldefconfig    gcc-11.5.0
nios2                             allmodconfig    clang-20
nios2                              allnoconfig    clang-24
nios2                                defconfig    clang-24
nios2                 randconfig-1000-20261205    gcc-8.5.0
nios2                 randconfig-1000-20261206    gcc-10.5.0
nios2                 randconfig-1001-20261205    gcc-8.5.0
nios2                 randconfig-1001-20261206    gcc-10.5.0
nios2                 randconfig-2000-20261204    clang-24
nios2                 randconfig-2001-20261204    clang-24
nios2                 randconfig-2200-20261204    gcc-8.5.0  smatch
nios2                randconfig-r2101-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2105-20261204    gcc-16.2.0 cocci
nios2                randconfig-r2107-20261204    clang-24   cocci
nios2                randconfig-r2110-20261204    gcc-8.5.0  cocci
nios2                randconfig-r2301-20261204    gcc-11.5.0 sparse
nios2                randconfig-r2303-20261204    gcc-8.5.0  sparse
nios2                randconfig-r2309-20261204    gcc-12.5.0 sparse
openrisc                          allmodconfig    clang-20
openrisc                           allnoconfig    clang-24
openrisc                             defconfig    gcc-16.2.0
openrisc              randconfig-2000-20261204    gcc-15.3.0
openrisc              randconfig-2001-20261204    gcc-15.3.0
openrisc              randconfig-2002-20261204    gcc-15.3.0
openrisc              randconfig-2200-20261204    gcc-9.5.0  smatch
openrisc             randconfig-r2111-20261204    gcc-16.2.0 cocci
openrisc             randconfig-r2307-20261204    gcc-12.5.0 sparse
openrisc             randconfig-r2308-20261204    clang-17   sparse
openrisc             randconfig-r2311-20261204    gcc-11.5.0 sparse
parisc                            allmodconfig    gcc-16.2.0
parisc                             allnoconfig    clang-24
parisc                            allyesconfig    clang-17
parisc                               defconfig    gcc-16.2.0
parisc                 generic-32bit_defconfig    gcc-16.2.0
parisc                randconfig-1000-20261205    gcc-16.2.0
parisc                randconfig-1001-20261205    gcc-16.2.0
parisc                randconfig-2000-20261204    clang-24
parisc                randconfig-2001-20261204    clang-24
parisc                randconfig-2200-20261204    gcc-11.5.0 smatch
parisc               randconfig-r2102-20261204    clang-24   cocci
parisc               randconfig-r2104-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2104-20261204    gcc-8.5.0  cocci
parisc               randconfig-r2105-20261204    clang-24   cocci
parisc               randconfig-r2106-20261204    gcc-12.5.0 cocci
parisc               randconfig-r2107-20261204    clang-24   cocci
parisc               randconfig-r2107-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2109-20261204    gcc-16.2.0 cocci
parisc               randconfig-r2110-20261204    clang-24   cocci
parisc               randconfig-r2302-20261204    gcc-9.5.0  sparse
parisc               randconfig-r2303-20261204    gcc-16.2.0 sparse
parisc               randconfig-r2309-20261204    clang-17   sparse
parisc64                             defconfig    clang-24
powerpc                           allmodconfig    gcc-16.2.0
powerpc                            allnoconfig    clang-24
powerpc                     amigaone_defconfig    gcc-16.2.0
powerpc                         cell_defconfig    gcc-16.2.0
powerpc                       cm5200_defconfig    gcc-16.2.0
powerpc                    currituck_defconfig    gcc-11.5.0
powerpc                        eiger_defconfig    gcc-11.5.0
powerpc                      ep8248e_defconfig    clang-24
powerpc                     ge_imp3a_defconfig    gcc-16.2.0
powerpc                         icon_defconfig    gcc-16.2.0
powerpc                  mpc832x_rdb_defconfig    gcc-16.2.0
powerpc                       pcm030_defconfig    gcc-16.2.0
powerpc                      powernv_defconfig    gcc-16.2.0
powerpc                      ppa8548_defconfig    clang-24
powerpc                      ppa8548_defconfig    gcc-16.2.0
powerpc               randconfig-1000-20261205    gcc-16.2.0
powerpc               randconfig-1001-20261205    gcc-16.2.0
powerpc               randconfig-2000-20261204    clang-17
powerpc               randconfig-2001-20261204    clang-17
powerpc               randconfig-2002-20261204    clang-17
powerpc               randconfig-2200-20261204    clang-24   smatch
powerpc              randconfig-r2100-20261204    gcc-8.5.0  cocci
powerpc              randconfig-r2104-20261204    gcc-14     cocci
powerpc              randconfig-r2106-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2107-20261204    gcc-16.2.0 cocci
powerpc              randconfig-r2108-20261204    clang-24   cocci
powerpc              randconfig-r2301-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2303-20261204    clang-24   sparse
powerpc              randconfig-r2304-20261204    gcc-16.2.0 sparse
powerpc              randconfig-r2306-20261204    clang-24   sparse
powerpc                          wii_defconfig    gcc-16.2.0
powerpc64             randconfig-1000-20261205    gcc-16.2.0
powerpc64             randconfig-1001-20261205    gcc-16.2.0
powerpc64             randconfig-2000-20261204    clang-17
powerpc64             randconfig-2001-20261204    clang-17
powerpc64             randconfig-2002-20261204    clang-17
powerpc64             randconfig-2200-20261204    gcc-10.5.0 smatch
powerpc64            randconfig-r2100-20261204    clang-24   cocci
powerpc64            randconfig-r2101-20261204    clang-17   cocci
powerpc64            randconfig-r2101-20261204    gcc-8.5.0  cocci
powerpc64            randconfig-r2103-20261204    clang-24   cocci
powerpc64            randconfig-r2301-20261204    gcc-10.5.0 sparse
powerpc64            randconfig-r2301-20261204    gcc-8.5.0  sparse
powerpc64            randconfig-r2307-20261204    clang-17   sparse
powerpc64            randconfig-r2311-20261204    clang-17   sparse
riscv                             allmodconfig    clang-24
riscv                              allnoconfig    clang-24
riscv                             allyesconfig    clang-24
riscv                                defconfig    gcc-16.2.0
riscv                 randconfig-1000-20261205    gcc-15.3.0
riscv                 randconfig-1000-20261206    gcc-16.2.0
riscv                 randconfig-1001-20261205    gcc-15.3.0
riscv                 randconfig-1001-20261206    gcc-16.2.0
riscv                 randconfig-2000-20261204    clang-17
riscv                 randconfig-2001-20261204    clang-17
riscv                 randconfig-2002-20261204    clang-17
riscv                 randconfig-2003-20261204    clang-17
riscv                 randconfig-2004-20261204    clang-17
riscv                 randconfig-2005-20261204    clang-17
riscv                 randconfig-2200-20261204    gcc-8.5.0  smatch
riscv                randconfig-r2102-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2103-20261204    clang-24   cocci
riscv                randconfig-r2103-20261204    gcc-14     cocci
riscv                randconfig-r2103-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2105-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2108-20261204    gcc-12.5.0 cocci
riscv                randconfig-r2109-20261204    clang-24   cocci
riscv                randconfig-r2111-20261204    gcc-16.2.0 cocci
riscv                randconfig-r2111-20261204    gcc-8.5.0  cocci
riscv                randconfig-r2300-20261204    clang-24   sparse
riscv                randconfig-r2305-20261204    clang-24   sparse
s390                              allmodconfig    clang-17
s390                               allnoconfig    clang-24
s390                              allyesconfig    gcc-16.2.0
s390                           debug_defconfig    gcc-16.2.0
s390                                 defconfig    gcc-16.2.0
s390                  randconfig-1000-20261205    gcc-15.3.0
s390                  randconfig-1000-20261206    gcc-16.2.0
s390                  randconfig-1001-20261205    gcc-15.3.0
s390                  randconfig-1001-20261206    gcc-16.2.0
s390                  randconfig-2000-20261204    gcc-8.5.0
s390                  randconfig-2001-20261204    gcc-8.5.0
s390                  randconfig-2002-20261204    gcc-8.5.0
s390                  randconfig-2003-20261204    gcc-8.5.0
s390                  randconfig-2004-20261204    gcc-8.5.0
s390                  randconfig-2005-20261204    gcc-8.5.0
s390                  randconfig-2200-20261204    gcc-8.5.0  smatch
s390                 randconfig-r2101-20261204    clang-24   cocci
s390                 randconfig-r2106-20261204    clang-24   cocci
s390                 randconfig-r2301-20261204    gcc-9.5.0  sparse
s390                 randconfig-r2303-20261204    gcc-16.2.0 sparse
s390                 randconfig-r2307-20261204    clang-24   sparse
s390                 randconfig-r2308-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    clang-24   sparse
s390                 randconfig-r2311-20261204    gcc-12.5.0 sparse
sh                                allmodconfig    gcc-16.2.0
sh                                 allnoconfig    clang-24
sh                                allyesconfig    clang-17
sh                          apsh4a3a_defconfig    gcc-16.2.0
sh                                   defconfig    gcc-14
sh                              espt_defconfig    gcc-16.2.0
sh                             hp6xx_defconfig    gcc-16.2.0
sh                           lboxre2_defconfig    gcc-16.2.0
sh                      magicpanelr2_defconfig    gcc-16.2.0
sh                           r7785rp_defconfig    clang-24
sh                    randconfig-1000-20261205    gcc-15.3.0
sh                    randconfig-1000-20261206    gcc-16.2.0
sh                    randconfig-1001-20261205    gcc-15.3.0
sh                    randconfig-1001-20261206    gcc-16.2.0
sh                    randconfig-2000-20261204    gcc-11.5.0
sh                    randconfig-2001-20261204    gcc-11.5.0
sh                    randconfig-2002-20261204    gcc-11.5.0
sh                    randconfig-2003-20261204    gcc-11.5.0
sh                    randconfig-2004-20261204    gcc-11.5.0
sh                    randconfig-2005-20261204    gcc-11.5.0
sh                    randconfig-2200-20261204    gcc-9.5.0  smatch
sh                   randconfig-r2100-20261204    gcc-14     cocci
sh                   randconfig-r2103-20261204    clang-17   cocci
sh                   randconfig-r2103-20261204    gcc-14.4.0 cocci
sh                   randconfig-r2104-20261204    gcc-16.2.0 cocci
sh                   randconfig-r2106-20261204    gcc-16.2.0 cocci
sh                   randconfig-r2111-20261204    clang-20   cocci
sh                   randconfig-r2300-20261204    gcc-9.5.0  sparse
sh                   randconfig-r2306-20261204    gcc-12.5.0 sparse
sh                           rsk7201_defconfig    gcc-16.2.0
sh                    rts7751r2dplus_defconfig    gcc-16.2.0
sh                            se7206_defconfig    gcc-11.5.0
sh                            se7343_defconfig    gcc-16.2.0
sh                            se7750_defconfig    clang-24
sh                    secureedge5410_defconfig    gcc-16.2.0
sparc                              allnoconfig    clang-24
sparc                                defconfig    gcc-16.2.0
sparc                 randconfig-1000-20261205    clang-24
sparc                 randconfig-1000-20261206    clang-17
sparc                 randconfig-1001-20261205    clang-24
sparc                 randconfig-1001-20261206    clang-17
sparc                 randconfig-2000-20261204    gcc-14
sparc                 randconfig-2001-20261204    gcc-14
sparc                 randconfig-2200-20261204    gcc-16.2.0 smatch
sparc                randconfig-r2101-20261204    clang-24   cocci
sparc                randconfig-r2110-20261204    gcc-16.2.0 cocci
sparc                randconfig-r2302-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2308-20261204    gcc-8.5.0  sparse
sparc                randconfig-r2310-20261204    clang-24   sparse
sparc64                           allmodconfig    clang-20
sparc64                              defconfig    gcc-14
sparc64               randconfig-1000-20261205    clang-24
sparc64               randconfig-1000-20261206    clang-17
sparc64               randconfig-1001-20261205    clang-24
sparc64               randconfig-1001-20261206    clang-17
sparc64               randconfig-2000-20261204    gcc-14
sparc64               randconfig-2001-20261204    gcc-14
sparc64               randconfig-2200-20261204    gcc-8.5.0  smatch
sparc64              randconfig-r2100-20261204    clang-24   cocci
sparc64              randconfig-r2100-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2102-20261204    gcc-14.4.0 cocci
sparc64              randconfig-r2104-20261204    clang-24   cocci
sparc64              randconfig-r2108-20261204    clang-20   cocci
sparc64              randconfig-r2108-20261204    gcc-16.2.0 cocci
sparc64              randconfig-r2307-20261204    clang-20   sparse
sparc64              randconfig-r2308-20261204    clang-22   sparse
um                                allmodconfig    clang-17
um                                 allnoconfig    clang-24
um                                allyesconfig    gcc-16.2.0
um                                   defconfig    gcc-14
um                              i386_defconfig    gcc-14
um                    randconfig-1000-20261205    clang-24
um                    randconfig-1000-20261206    clang-17
um                    randconfig-1001-20261205    clang-24
um                    randconfig-1001-20261206    clang-17
um                    randconfig-2000-20261204    gcc-14
um                    randconfig-2001-20261204    gcc-14
um                    randconfig-2200-20261204    clang-21   smatch
um                   randconfig-r2108-20261204    gcc-16.2.0 cocci
um                   randconfig-r2108-20261204    gcc-8.5.0  cocci
um                   randconfig-r2300-20261204    gcc-8.5.0  sparse
um                   randconfig-r2307-20261204    clang-24   sparse
um                   randconfig-r2309-20261204    clang-24   sparse
um                            x86_64_defconfig    gcc-14
x86_64                            allmodconfig    clang-22
x86_64                             allnoconfig    clang-24
x86_64                            allyesconfig    clang-22
x86_64      buildonly-randconfig-1000-20261205    gcc-14
x86_64      buildonly-randconfig-1001-20261205    gcc-14
x86_64      buildonly-randconfig-1002-20261205    gcc-14
x86_64      buildonly-randconfig-1003-20261205    gcc-14
x86_64      buildonly-randconfig-1004-20261205    gcc-14
x86_64      buildonly-randconfig-1005-20261205    gcc-14
x86_64                               defconfig    gcc-14
x86_64                                   kexec    clang-22
x86_64                randconfig-1000-20261205    gcc-14
x86_64                randconfig-1001-20261205    gcc-14
x86_64                randconfig-1002-20261205    gcc-14
x86_64                randconfig-1003-20261205    gcc-14
x86_64                randconfig-1004-20261205    gcc-14
x86_64                randconfig-1005-20261205    gcc-14
x86_64                randconfig-2000-20261204    gcc-14
x86_64                randconfig-2001-20261204    gcc-14
x86_64                randconfig-2002-20261204    gcc-14
x86_64                randconfig-2003-20261204    gcc-14
x86_64                randconfig-2004-20261204    gcc-14
x86_64                randconfig-2005-20261204    gcc-14
x86_64                randconfig-2100-20261204    gcc-14     cocci
x86_64                randconfig-2101-20261204    gcc-14     cocci
x86_64                randconfig-2102-20261204    gcc-14     cocci
x86_64                randconfig-2103-20261204    gcc-14     cocci
x86_64                randconfig-2104-20261204    gcc-14     cocci
x86_64                randconfig-2105-20261204    gcc-14     cocci
x86_64                randconfig-2200-20261204    clang-22   smatch
x86_64                randconfig-2300-20261204    gcc-14     sparse
x86_64                randconfig-2301-20261204    gcc-14     sparse
x86_64                randconfig-2302-20261204    gcc-14     sparse
x86_64               randconfig-r2100-20261204    clang-17   cocci
x86_64               randconfig-r2110-20261204    gcc-16.2.0 cocci
x86_64               randconfig-r2111-20261204    gcc-12.5.0 cocci
x86_64               randconfig-r2302-20261204    gcc-16.2.0 sparse
x86_64               randconfig-r2304-20261204    gcc-8.5.0  sparse
x86_64               randconfig-r2304-20261204    gcc-9.5.0  sparse
x86_64               randconfig-r2307-20261204    gcc-11.5.0 sparse
x86_64               randconfig-r2310-20261204    clang-22   sparse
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
xtensa                            alldefconfig    gcc-16.2.0
xtensa                             allnoconfig    clang-24
xtensa                            allyesconfig    clang-20
xtensa                randconfig-1000-20261205    clang-24
xtensa                randconfig-1000-20261206    clang-17
xtensa                randconfig-1001-20261205    clang-24
xtensa                randconfig-1001-20261206    clang-17
xtensa                randconfig-2000-20261204    clang-24
xtensa                randconfig-2001-20261204    clang-24
xtensa                randconfig-2200-20261204    gcc-11.5.0 smatch
xtensa               randconfig-r2102-20261204    clang-24   cocci
xtensa               randconfig-r2107-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2108-20261204    clang-24   cocci
xtensa               randconfig-r2108-20261204    gcc-8.5.0  cocci
xtensa               randconfig-r2110-20261204    gcc-12.5.0 cocci
xtensa               randconfig-r2300-20261204    gcc-8.5.0  sparse
xtensa               randconfig-r2305-20261204    gcc-16.2.0 sparse
xtensa               randconfig-r2307-20261204    clang-17   sparse
xtensa               randconfig-r2310-20261204    clang-17   sparse
xtensa                          virt_defconfig    gcc-16.2.0

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
