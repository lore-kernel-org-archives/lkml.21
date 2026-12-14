Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220377;
	b=LzoblnWIS96at9ozEuxHISXKKHyrcCkqUbDabMoK1gb4tw8XSIUZRgGKqR7nJ+Q/aJbP
	 tLoqrUuLGF+VmnClvieB/UkbOEIgcH8Ygd/l9/A3PfpQMIojp/hPcdnn+klTXeuq4MoI/
	 hx4Fm6FRHZQ/PPYVGomJntfhz/m584Ij1LtJPb8BEPPXBwdjVkjtalgYkH0lWwXmlvQ6L
	 aniivPcLHyCKnD/q8SbEUB5bfVPiaVrV78CjlFvaflD4KnmlWaJymj1zxyaNlPU6iXwkB
	 wal6WlZNI79JDI7VDkyY5ITuV2K3L7mlF01WTfD+qJr3tAc/+yEGeCCYVg/CLZvR5Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pLMT8YzSiVGBZoFePAXSyi8po/uPRJTxDo57T8ct4E4=;
	b=2Yvg/75va1J7waT5rZ5lIKVmI+ifwgtUnhdLulJngI7L26aPW886OQ7k5NBO5Sa8iDfK
	 GddV4ciUzZT/ZhNnRB+Nx8xNZyDfTgqWlTlVapW33VFOQ0ZnBHNRWXlPElOI0pW/3naR4
	 LF7vYHRsau00Kw3HGXNv1bdNrRnwwzFs6rLsLeJ2pr56LLsDzBnkANV/tX+TvcKVV28Vi
	 mvFwTVch1BRxr11H0AomCt79QGgxegwdGCs6m1JBiCJWHuVL1AxjpvgoMMGeIplv9hR/Y
	 /bvQCbSp6u2ReeLOQNbTsEvFAxEPKDVLbcpvdrDetZBsUp8wPjYiUjUsVJI8C8aoweQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXz7jCT2;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A76F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A76F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXz7jCT2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797220376; x=1828756376;
  h=date:from:to:cc:subject:message-id;
  bh=pLMT8YzSiVGBZoFePAXSyi8po/uPRJTxDo57T8ct4E4=;
  b=lXz7jCT2xy122peBEHcOBEs8wGXziIggNZxQiXBNc+IpdwVDjHqPeiYc
   33ElZUHKqD4DrRd9QHtKEt4VZeoXEKeiuQH0Lu93nn3NH13AiSKwmppTh
   HCc0KuSEBRt9UTGgBz52F+ypHlmulrRcHfNd2i9FfE+4BsUDLUf/N3yUH
   08/nuxJUB7duvUKjWq1fUQp7c0B+qzP6WX94iXMDg9svVwpP7a2aLlSzS
   uREHd4N9p+bCPom1W3JuCrIoN3lGILxM/0tEn16bwv0zFn4k1NJSlatf4
   /RWHtboh8mSl4swLV9XEJLKn+YZox7brR/BZjo1GpJznjsKi42SbevYOj
   A==;
X-CSE-ConnectionGUID: iiYil8gISZmmWEWvtJ3wpg==
X-CSE-MsgGUID: 6c0l1l4IQuiBN5rnxLKsfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6117299"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6117299"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 19:52:55 -0800
X-CSE-ConnectionGUID: cirMq5cJR0C1MDpUMIK58A==
X-CSE-MsgGUID: YA9ZeB3wTFyN2b4V1H36YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18224518"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 13 Dec 2026 19:52:49 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcx7G-00000000Fw7-2t4b;
	Mon, 14 Dec 2026 03:52:46 +0000
Date: Mon, 14 Dec 2026 11:52:39 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:irq:drivers] BUILD SUCCESS
 50116671ec4397e3d1cc6b90599b32afc8c2de33
Message-ID: <20261214115239.JXxpWKdV-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
branch HEAD: 50116671ec4397e3d1cc6b90599b32afc8c2de33  irqchip: Introduce TC9564 SoC MSIGEN support

elapsed time: 1752m

configs tested: 529
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha        randconfig-2200-20261214    gcc-12.5.0 smatch
alpha       randconfig-r2107-20261212    clang-24   cocci
alpha       randconfig-r2307-20261214    gcc-16.2.0 sparse
alpha       randconfig-r2308-20261214    gcc-16.2.0 sparse
arc                         defconfig    gcc-16.2.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2000-20261214    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2001-20261214    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2002-20261214    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2003-20261214    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2004-20261214    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2005-20261214    gcc-8.5.0
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2006-20261213    clang-24
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2007-20261213    clang-24
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc                   tb10x_defconfig    clang-21
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                  ixp4xx_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2003-20261213    clang-24
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2004-20261213    clang-24
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2005-20261213    clang-24
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2006-20261213    clang-24
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2107-20261213    gcc-11.5.0 cocci
arm         randconfig-r2306-20261212    clang-17   sparse
arm         randconfig-r2308-20261212    clang-17   sparse
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm64                    alldefconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2003-20261214    gcc-16.2.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2004-20261214    gcc-16.2.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2005-20261214    gcc-16.2.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2006-20261214    gcc-16.2.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64        randconfig-2200-20261213    gcc-16.2.0 smatch
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2000-20261213    gcc-13.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2001-20261213    gcc-13.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2002-20261214    gcc-16.2.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2003-20261214    gcc-16.2.0
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2106-20261212    clang-23   cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2306-20261214    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2000-20261213    gcc-13.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261213    gcc-13.5.0
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon      randconfig-2200-20261213    clang-24   smatch
hexagon     randconfig-r2109-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2110-20261212    clang-23   cocci
hexagon     randconfig-r2110-20261213    gcc-11.5.0 cocci
hexagon     randconfig-r2111-20261212    clang-23   cocci
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-17   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2006-20261213    clang-23
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2007-20261213    clang-23
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2008-20261213    clang-23
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2009-20261213    clang-23
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2010-20261213    clang-23
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2011-20261213    clang-23
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2012-20261213    clang-23
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2300-20261212    clang-23   sparse
i386         randconfig-2300-20261213    clang-23   sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2301-20261212    clang-23   sparse
i386         randconfig-2301-20261213    clang-23   sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386         randconfig-2302-20261212    clang-23   sparse
i386         randconfig-2302-20261213    clang-23   sparse
i386        randconfig-r2101-20261213    clang-24   cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2310-20261214    gcc-16.2.0 sparse
i386        randconfig-r2311-20261214    gcc-16.2.0 sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2000-20261214    gcc-8.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261214    gcc-8.5.0
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch    randconfig-2200-20261213    gcc-16.2.0 smatch
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2303-20261213    gcc-14.4.0 sparse
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2102-20261212    gcc-8.5.0  cocci
m68k        randconfig-r2108-20261212    clang-23   cocci
m68k        randconfig-r2302-20261213    gcc-14.4.0 sparse
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze   randconfig-2200-20261214    gcc-12.5.0 smatch
microblaze  randconfig-r2300-20261213    gcc-14.4.0 sparse
microblaze  randconfig-r2307-20261212    clang-17   sparse
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips        econet_en751221_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2000-20261213    clang-24
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2001-20261213    clang-24
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2002-20261213    clang-24
mips         randconfig-2200-20261212    clang-19   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2105-20261213    clang-24   cocci
mips        randconfig-r2107-20261212    clang-18   cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2000-20261214    gcc-8.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2001-20261214    gcc-8.5.0
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2108-20261213    gcc-11.5.0 cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc                    defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2000-20261213    clang-24
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2001-20261213    clang-24
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2002-20261213    clang-24
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc     randconfig-2200-20261213    gcc-11.5.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2106-20261213    gcc-11.5.0 cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2305-20261213    gcc-14.4.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2310-20261212    clang-17   sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2000-20261214    gcc-8.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2001-20261214    gcc-8.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2002-20261214    gcc-8.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2003-20261214    gcc-8.5.0
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2104-20261213    clang-24   cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc             mpc83xx_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2000-20261214    gcc-8.5.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261214    gcc-8.5.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261214    gcc-8.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2003-20261214    gcc-8.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2004-20261214    gcc-8.5.0
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2000-20261214    gcc-8.5.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261214    gcc-8.5.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261214    gcc-8.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2003-20261214    gcc-8.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2004-20261214    gcc-8.5.0
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2301-20261213    gcc-14.4.0 sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2000-20261213    gcc-8.5.0
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2001-20261213    gcc-8.5.0
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2002-20261213    gcc-8.5.0
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2003-20261213    gcc-8.5.0
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2004-20261213    gcc-8.5.0
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2005-20261213    gcc-8.5.0
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2309-20261214    gcc-16.2.0 sparse
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2000-20261214    clang-24
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2001-20261214    clang-24
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2002-20261214    clang-24
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2003-20261214    clang-24
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2004-20261214    clang-24
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2005-20261214    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261212    clang-17   smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2102-20261213    clang-24   cocci
s390        randconfig-r2103-20261212    gcc-8.5.0  cocci
s390        randconfig-r2105-20261212    gcc-8.5.0  cocci
s390        randconfig-r2107-20261212    clang-23   cocci
s390        randconfig-r2111-20261213    gcc-11.5.0 cocci
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261212    gcc-8.5.0  cocci
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh          randconfig-r2309-20261212    clang-17   sparse
sh                  rsk7203_defconfig    gcc-16.2.0
sh              rts7751r2d1_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2000-20261213    clang-20
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2001-20261213    clang-20
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261213    clang-24   cocci
sparc       randconfig-r2103-20261213    clang-24   cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2000-20261213    clang-20
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261213    clang-20
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2101-20261212    gcc-8.5.0  cocci
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2304-20261213    gcc-14.4.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2000-20261213    clang-20
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2001-20261213    clang-20
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2104-20261212    gcc-8.5.0  cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261213    clang-23
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261213    clang-23
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261213    clang-23
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261213    clang-23
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261213    clang-23
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261213    clang-23
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2006-20261212    clang-23
x86_64       randconfig-2006-20261213    gcc-14
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2007-20261212    clang-23
x86_64       randconfig-2007-20261213    gcc-14
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2008-20261212    clang-23
x86_64       randconfig-2008-20261213    gcc-14
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2009-20261212    clang-23
x86_64       randconfig-2009-20261213    gcc-14
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2010-20261212    clang-23
x86_64       randconfig-2010-20261213    gcc-14
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2011-20261212    clang-23
x86_64       randconfig-2011-20261213    gcc-14
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2100-20261213    clang-23   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2101-20261213    clang-23   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2102-20261213    clang-23   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2103-20261213    clang-23   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2104-20261213    clang-23   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2105-20261213    clang-23   cocci
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2200-20261213    gcc-14     smatch
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2300-20261212    clang-23   sparse
x86_64       randconfig-2300-20261213    clang-23   sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2301-20261212    clang-23   sparse
x86_64       randconfig-2301-20261213    clang-23   sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64       randconfig-2302-20261212    clang-23   sparse
x86_64       randconfig-2302-20261213    clang-23   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2109-20261212    clang-23   cocci
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2000-20261213    gcc-13.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261213    gcc-13.5.0
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
