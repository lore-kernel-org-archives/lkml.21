Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797208244;
	b=vXWm4virerskEDzvfBbk81T/a1AHmycHvGNN38RY25f4pF227NpB69s/waNCawSpZ8a+
	 FMpWGSd1RMFH9tI7t7qWWdF3YX26FRCda2pQk2weRLHIDtYiVYN1fv4xxWG3bCblvaW7N
	 OxhxTvbE8x0XnzACRmMKFszKumZ/FF3N2L0yj3gTZlFc+isaVlAOsksDUw8LSWWXi5GIA
	 QvP4vlp7vqR2eJE79N8SMmnhUWaOIqqXApdX8g3+6t5ix5XayMsDYkAJL9fiPjtkhVHRW
	 VvfNwTkNnsdSCZhsQG+/NzuT8LYjHI+hITgTV+1iQ83UQ9dIANeLZgjNgK9DceKnQlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797208244;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W/SbmlxvrVGTOXnnfBmUY1HicqATs1JeWG5lH2yX2sU=;
	b=eGvBEsWdC3yby5OA5Q9/6/AQJFsgWxq1c//ENVja/21BPZMLOHOMwlGJo3xc5pY+YNtL
	 cvXQAsUTM/r6HkI+uE0P+j25yJGIn+HMupkkmgVSbmZu7VR8DBNNQU+AqcM9HPHr0VyRh
	 5MOVANrg8PzUbORBmI013WUTw/rtUL/eBI6W+xZyY+/M3sPbFjXHKAB+NcMQeQv176hKy
	 MjXQTmk/m6RLch1+ot+JRB0cpOyHhkWoUrHdyi/1PxnD52utj8FN0IQ/B0pnRYkly39UZ
	 VPyN27M1u2DDGr2Sq8pQvSjODv9pRTxl51EmbjLDdSHB0gwtNfVUrMACWzr1Dj/+5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="J/z5Aqde";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A346A606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:30:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A346A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J/z5Aqde
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797208243; x=1828744243;
  h=date:from:to:cc:subject:message-id;
  bh=W/SbmlxvrVGTOXnnfBmUY1HicqATs1JeWG5lH2yX2sU=;
  b=J/z5AqdeGR9XPdSxrWxNS631log/bac+3xN9xGO868do3xXQiaFJTloz
   1lSATboHIn6k5a8SKvoDy5zv+uI9Lrcl6u8wGza/YzGLE/VgDOEgMZNTQ
   MXcOWdK+4RnuNlff2kst4p+2hiZPecrrnEXUGSgn/TXUULcaffguMYZp/
   26w72qUL8+4Ra9C9n0D3ClQLt0drcLOxVyADdTDflobpfnWLeD+hc0n3R
   uYZ2FcjuI7X3ZlTCqvtjqIHB4pw59rgopwLtIYidswxNTX6HuaE+ot0vU
   ievusaaJ8r/aoqdq2wMyLGMdEBR+UiQ/w2DeZO6IYlmz5H/LkHRVH709n
   Q==;
X-CSE-ConnectionGUID: Y8YB9KoRQPmLKoXgcUeQRw==
X-CSE-MsgGUID: gfU/9xnCRIGGZcYwvvzssQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6096746"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6096746"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 16:30:42 -0800
X-CSE-ConnectionGUID: JNRq0NVmSpyy7NTeQXYbpg==
X-CSE-MsgGUID: 6VqcsiRATyeAxCBw7nyXYg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="18454788"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 13 Dec 2026 16:30:41 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xctxd-00000000Fgo-46xb;
	Mon, 14 Dec 2026 00:30:37 +0000
Date: Mon, 14 Dec 2026 08:29:59 +0800
From: kernel test robot <lkp@intel.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [paulmck-rcu:non-rcu:next] BUILD SUCCESS
 346449610163a28cd29e8d5bf6e266721ef35be6
Message-ID: <20261214082959.Ufq5wnj3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/paulmck/linux-rcu.git non-rcu/next
branch HEAD: 346449610163a28cd29e8d5bf6e266721ef35be6  Merge branches 'hazptr.2026.11.20a' and 'nmi.2026.12.11a' into HEAD

elapsed time: 1550m

configs tested: 658
configs skipped: 2

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                    alldefconfig    gcc-16.2.0
alpha                       defconfig    gcc-16.2.0
alpha        randconfig-2000-20261211    gcc-8.5.0
alpha        randconfig-2000-20261212    gcc-8.5.0
alpha        randconfig-2000-20261213    gcc-15.3.0
alpha        randconfig-2001-20261211    gcc-8.5.0
alpha        randconfig-2001-20261212    gcc-8.5.0
alpha        randconfig-2001-20261213    gcc-15.3.0
alpha        randconfig-2200-20261211    gcc-8.5.0  smatch
alpha        randconfig-2200-20261212    gcc-10.5.0 smatch
alpha       randconfig-r2104-20261211    gcc-12.5.0 cocci
alpha       randconfig-r2105-20261212    gcc-8.5.0  cocci
alpha       randconfig-r2107-20261212    clang-24   cocci
arc                         defconfig    gcc-16.2.0
arc                nsim_700_defconfig    clang-17
arc          randconfig-2000-20261211    gcc-8.5.0
arc          randconfig-2000-20261212    gcc-14.4.0
arc          randconfig-2001-20261211    gcc-8.5.0
arc          randconfig-2001-20261212    gcc-14.4.0
arc          randconfig-2002-20261211    gcc-8.5.0
arc          randconfig-2002-20261212    gcc-14.4.0
arc          randconfig-2003-20261211    gcc-8.5.0
arc          randconfig-2003-20261212    gcc-14.4.0
arc          randconfig-2004-20261211    gcc-8.5.0
arc          randconfig-2004-20261212    gcc-14.4.0
arc          randconfig-2005-20261211    gcc-8.5.0
arc          randconfig-2005-20261212    gcc-14.4.0
arc          randconfig-2006-20261211    clang-19
arc          randconfig-2006-20261212    gcc-8.5.0
arc          randconfig-2007-20261211    clang-19
arc          randconfig-2007-20261212    gcc-8.5.0
arc          randconfig-2200-20261212    gcc-8.5.0  smatch
arc          randconfig-2200-20261213    gcc-15.3.0 smatch
arc         randconfig-r2103-20261212    gcc-9.5.0  cocci
arc         randconfig-r2307-20261212    clang-18   sparse
arc                   tb10x_defconfig    clang-21
arc                vdk_hs38_defconfig    gcc-16.2.0
arm                 bcm2835_defconfig    clang-17
arm                         defconfig    gcc-16.2.0
arm                  exynos_defconfig    clang-17
arm              footbridge_defconfig    clang-17
arm               imx_v6_v7_defconfig    gcc-16.2.0
arm                 lpc18xx_defconfig    gcc-16.2.0
arm           milbeaut_m10v_defconfig    clang-21
arm                multi_v5_defconfig    gcc-16.2.0
arm                 mv78xx0_defconfig    gcc-16.2.0
arm                   omap1_defconfig    gcc-16.2.0
arm               omap2plus_defconfig    gcc-16.2.0
arm                     pxa_defconfig    gcc-16.2.0
arm          randconfig-2000-20261211    clang-21
arm          randconfig-2000-20261212    gcc-9.5.0
arm          randconfig-2001-20261211    clang-21
arm          randconfig-2001-20261212    gcc-9.5.0
arm          randconfig-2002-20261211    clang-21
arm          randconfig-2002-20261212    gcc-9.5.0
arm          randconfig-2003-20261211    clang-19
arm          randconfig-2003-20261212    gcc-8.5.0
arm          randconfig-2004-20261211    clang-19
arm          randconfig-2004-20261212    gcc-8.5.0
arm          randconfig-2005-20261211    clang-19
arm          randconfig-2005-20261212    gcc-8.5.0
arm          randconfig-2006-20261211    clang-19
arm          randconfig-2006-20261212    gcc-8.5.0
arm          randconfig-2200-20261211    gcc-8.5.0  smatch
arm          randconfig-2200-20261212    clang-17   smatch
arm          randconfig-2200-20261212    clang-24   smatch
arm          randconfig-2200-20261213    gcc-13.5.0 smatch
arm         randconfig-r2101-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-8.5.0  cocci
arm         randconfig-r2104-20261212    gcc-9.5.0  cocci
arm         randconfig-r2111-20261211    gcc-11.5.0 cocci
arm         randconfig-r2310-20261212    clang-18   sparse
arm                     rpc_defconfig    gcc-16.2.0
arm                 socfpga_defconfig    gcc-16.2.0
arm                   spitz_defconfig    gcc-16.2.0
arm                   u8500_defconfig    clang-17
arm                vexpress_defconfig    clang-21
arm                vexpress_defconfig    gcc-16.2.0
arm64                    alldefconfig    clang-17
arm64                       defconfig    gcc-16.2.0
arm64        randconfig-2000-20261211    clang-21
arm64        randconfig-2000-20261212    gcc-9.5.0
arm64        randconfig-2001-20261211    clang-21
arm64        randconfig-2001-20261212    gcc-9.5.0
arm64        randconfig-2002-20261211    clang-21
arm64        randconfig-2002-20261212    gcc-9.5.0
arm64        randconfig-2003-20261211    gcc-9.5.0
arm64        randconfig-2003-20261212    gcc-14.4.0
arm64        randconfig-2004-20261211    gcc-9.5.0
arm64        randconfig-2004-20261212    gcc-14.4.0
arm64        randconfig-2005-20261211    gcc-9.5.0
arm64        randconfig-2005-20261212    gcc-14.4.0
arm64        randconfig-2006-20261211    gcc-9.5.0
arm64        randconfig-2006-20261212    gcc-14.4.0
arm64        randconfig-2200-20261212    gcc-8.5.0  smatch
arm64       randconfig-r2100-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-11.5.0 cocci
arm64       randconfig-r2102-20261212    gcc-9.5.0  cocci
arm64       randconfig-r2108-20261212    gcc-14     cocci
csky                        defconfig    gcc-16.2.0
csky         randconfig-2000-20261211    gcc-11.5.0
csky         randconfig-2000-20261212    gcc-16.2.0
csky         randconfig-2001-20261211    gcc-11.5.0
csky         randconfig-2001-20261212    gcc-16.2.0
csky         randconfig-2002-20261211    gcc-9.5.0
csky         randconfig-2002-20261212    gcc-14.4.0
csky         randconfig-2003-20261211    gcc-9.5.0
csky         randconfig-2003-20261212    gcc-14.4.0
csky         randconfig-2200-20261211    gcc-9.5.0  smatch
csky         randconfig-2200-20261212    gcc-10.5.0 smatch
csky         randconfig-2200-20261213    gcc-16.2.0 smatch
csky        randconfig-r2102-20261212    gcc-10.5.0 cocci
csky        randconfig-r2103-20261211    gcc-12.5.0 cocci
csky        randconfig-r2104-20261213    gcc-13     cocci
csky        randconfig-r2105-20261211    gcc-12.5.0 cocci
csky        randconfig-r2107-20261212    gcc-14     cocci
csky        randconfig-r2108-20261212    gcc-11.5.0 cocci
csky        randconfig-r2109-20261212    gcc-15.3.0 cocci
csky        randconfig-r2305-20261212    gcc-11.5.0 sparse
csky        randconfig-r2308-20261212    gcc-16.2.0 sparse
hexagon                     defconfig    gcc-16.2.0
hexagon      randconfig-2000-20261211    gcc-11.5.0
hexagon      randconfig-2000-20261212    gcc-16.2.0
hexagon      randconfig-2001-20261211    gcc-11.5.0
hexagon      randconfig-2001-20261212    gcc-16.2.0
hexagon      randconfig-2002-20261211    clang-24
hexagon      randconfig-2002-20261212    clang-24
hexagon      randconfig-2002-20261213    clang-17
hexagon      randconfig-2003-20261211    clang-24
hexagon      randconfig-2003-20261212    clang-24
hexagon      randconfig-2003-20261213    clang-17
hexagon      randconfig-2200-20261211    clang-20   smatch
hexagon      randconfig-2200-20261212    clang-17   smatch
hexagon      randconfig-2200-20261212    clang-24   smatch
hexagon     randconfig-r2101-20261212    clang-24   cocci
hexagon     randconfig-r2103-20261212    gcc-8.5.0  cocci
hexagon     randconfig-r2106-20261212    gcc-11.5.0 cocci
hexagon     randconfig-r2109-20261212    gcc-14     cocci
hexagon     randconfig-r2300-20261212    clang-24   sparse
hexagon     randconfig-r2308-20261212    gcc-8.5.0  sparse
hexagon     randconfig-r2311-20261212    clang-18   sparse
i386                        defconfig    gcc-16.2.0
i386         randconfig-2000-20261211    clang-22
i386         randconfig-2000-20261212    clang-22
i386         randconfig-2000-20261212    clang-23
i386         randconfig-2001-20261211    clang-22
i386         randconfig-2001-20261212    clang-22
i386         randconfig-2001-20261212    clang-23
i386         randconfig-2002-20261211    clang-22
i386         randconfig-2002-20261212    clang-22
i386         randconfig-2002-20261212    clang-23
i386         randconfig-2003-20261211    clang-22
i386         randconfig-2003-20261212    clang-22
i386         randconfig-2003-20261212    clang-23
i386         randconfig-2004-20261211    clang-22
i386         randconfig-2004-20261212    clang-22
i386         randconfig-2004-20261212    clang-23
i386         randconfig-2005-20261211    clang-22
i386         randconfig-2005-20261212    clang-22
i386         randconfig-2005-20261212    clang-23
i386         randconfig-2006-20261211    gcc-14
i386         randconfig-2006-20261212    clang-22
i386         randconfig-2006-20261212    clang-23
i386         randconfig-2007-20261211    gcc-14
i386         randconfig-2007-20261212    clang-22
i386         randconfig-2007-20261212    clang-23
i386         randconfig-2008-20261211    gcc-14
i386         randconfig-2008-20261212    clang-22
i386         randconfig-2008-20261212    clang-23
i386         randconfig-2009-20261211    gcc-14
i386         randconfig-2009-20261212    clang-22
i386         randconfig-2009-20261212    clang-23
i386         randconfig-2010-20261211    gcc-14
i386         randconfig-2010-20261212    clang-22
i386         randconfig-2010-20261212    clang-23
i386         randconfig-2011-20261211    gcc-14
i386         randconfig-2011-20261212    clang-22
i386         randconfig-2011-20261212    clang-23
i386         randconfig-2012-20261211    gcc-14
i386         randconfig-2012-20261212    clang-22
i386         randconfig-2012-20261212    clang-23
i386         randconfig-2100-20261211    clang-22   cocci
i386         randconfig-2100-20261212    clang-22   cocci
i386         randconfig-2100-20261212    clang-23   cocci
i386         randconfig-2100-20261213    clang-23   cocci
i386         randconfig-2101-20261211    clang-22   cocci
i386         randconfig-2101-20261212    clang-22   cocci
i386         randconfig-2101-20261212    clang-23   cocci
i386         randconfig-2101-20261213    clang-23   cocci
i386         randconfig-2102-20261211    clang-22   cocci
i386         randconfig-2102-20261212    clang-22   cocci
i386         randconfig-2102-20261212    clang-23   cocci
i386         randconfig-2102-20261213    clang-23   cocci
i386         randconfig-2103-20261211    clang-22   cocci
i386         randconfig-2103-20261212    clang-22   cocci
i386         randconfig-2103-20261212    clang-23   cocci
i386         randconfig-2103-20261213    clang-23   cocci
i386         randconfig-2104-20261211    clang-22   cocci
i386         randconfig-2104-20261212    clang-22   cocci
i386         randconfig-2104-20261212    clang-23   cocci
i386         randconfig-2104-20261213    clang-23   cocci
i386         randconfig-2105-20261211    clang-22   cocci
i386         randconfig-2105-20261212    clang-22   cocci
i386         randconfig-2105-20261212    clang-23   cocci
i386         randconfig-2105-20261213    clang-23   cocci
i386         randconfig-2200-20261211    clang-22   smatch
i386         randconfig-2200-20261212    gcc-14     smatch
i386         randconfig-2200-20261213    gcc-13     smatch
i386         randconfig-2300-20261211    gcc-14     sparse
i386         randconfig-2300-20261212    clang-22   sparse
i386         randconfig-2301-20261211    gcc-14     sparse
i386         randconfig-2301-20261212    clang-22   sparse
i386         randconfig-2302-20261211    gcc-14     sparse
i386         randconfig-2302-20261212    clang-22   sparse
i386        randconfig-r2103-20261212    gcc-11.5.0 cocci
i386        randconfig-r2103-20261213    gcc-13     cocci
i386        randconfig-r2105-20261212    gcc-11.5.0 cocci
i386        randconfig-r2110-20261212    gcc-14     cocci
i386        randconfig-r2305-20261212    clang-24   sparse
loongarch                   defconfig    clang-24
loongarch    randconfig-2000-20261211    gcc-9.5.0
loongarch    randconfig-2000-20261212    gcc-10.5.0
loongarch    randconfig-2001-20261211    gcc-9.5.0
loongarch    randconfig-2001-20261212    gcc-10.5.0
loongarch    randconfig-2002-20261211    clang-24
loongarch    randconfig-2002-20261212    clang-24
loongarch    randconfig-2002-20261213    clang-17
loongarch    randconfig-2003-20261211    clang-24
loongarch    randconfig-2003-20261212    clang-24
loongarch    randconfig-2003-20261213    clang-17
loongarch    randconfig-2200-20261211    clang-21   smatch
loongarch    randconfig-2200-20261212    clang-24   smatch
loongarch   randconfig-r2102-20261212    clang-24   cocci
loongarch   randconfig-r2106-20261211    gcc-11.5.0 cocci
loongarch   randconfig-r2106-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2107-20261212    gcc-15.3.0 cocci
loongarch   randconfig-r2109-20261212    clang-24   cocci
loongarch   randconfig-r2111-20261212    gcc-14     cocci
loongarch   randconfig-r2310-20261212    gcc-8.5.0  sparse
m68k                 amcore_defconfig    gcc-16.2.0
m68k                        defconfig    clang-24
m68k                  hp300_defconfig    gcc-16.2.0
m68k                m5272c3_defconfig    gcc-16.2.0
m68k               m5275evb_defconfig    gcc-16.2.0
m68k               m5329evb_defconfig    clang-17
m68k               m5329evb_defconfig    gcc-16.2.0
m68k                    mac_defconfig    gcc-16.2.0
m68k         randconfig-2000-20261211    gcc-8.5.0
m68k         randconfig-2000-20261212    gcc-8.5.0
m68k         randconfig-2000-20261213    gcc-15.3.0
m68k         randconfig-2001-20261211    gcc-8.5.0
m68k         randconfig-2001-20261212    gcc-8.5.0
m68k         randconfig-2001-20261213    gcc-15.3.0
m68k         randconfig-2200-20261211    gcc-16.2.0 smatch
m68k         randconfig-2200-20261212    gcc-15.3.0 smatch
m68k         randconfig-2200-20261213    gcc-8.5.0  smatch
m68k        randconfig-r2101-20261212    gcc-10.5.0 cocci
m68k        randconfig-r2101-20261212    gcc-11.5.0 cocci
m68k        randconfig-r2105-20261212    clang-24   cocci
m68k        randconfig-r2111-20261212    gcc-8.5.0  cocci
microblaze                  defconfig    clang-24
microblaze   randconfig-2000-20261211    gcc-8.5.0
microblaze   randconfig-2000-20261212    gcc-8.5.0
microblaze   randconfig-2000-20261213    gcc-15.3.0
microblaze   randconfig-2001-20261211    gcc-8.5.0
microblaze   randconfig-2001-20261212    gcc-8.5.0
microblaze   randconfig-2001-20261213    gcc-15.3.0
microblaze   randconfig-2200-20261211    gcc-9.5.0  smatch
microblaze   randconfig-2200-20261212    gcc-8.5.0  smatch
microblaze  randconfig-r2100-20261211    gcc-12.5.0 cocci
microblaze  randconfig-r2103-20261212    gcc-10.5.0 cocci
microblaze  randconfig-r2301-20261212    clang-24   sparse
mips             cu1000-neo_defconfig    clang-17
mips             cu1000-neo_defconfig    clang-21
mips                   ip30_defconfig    gcc-16.2.0
mips                   ip32_defconfig    clang-21
mips        malta_qemu_32r6_defconfig    gcc-16.2.0
mips              maltaaprp_defconfig    clang-17
mips            maltaup_xpa_defconfig    gcc-16.2.0
mips                omega2p_defconfig    clang-17
mips         randconfig-2000-20261211    gcc-15.3.0
mips         randconfig-2000-20261212    clang-22
mips         randconfig-2000-20261212    clang-24
mips         randconfig-2001-20261211    gcc-15.3.0
mips         randconfig-2001-20261212    clang-22
mips         randconfig-2001-20261212    clang-24
mips         randconfig-2002-20261211    gcc-15.3.0
mips         randconfig-2002-20261212    clang-22
mips         randconfig-2002-20261212    clang-24
mips         randconfig-2200-20261211    clang-24   smatch
mips         randconfig-2200-20261212    clang-20   smatch
mips         randconfig-2200-20261214    clang-24   smatch
mips        randconfig-r2100-20261212    gcc-10.5.0 cocci
mips        randconfig-r2102-20261212    gcc-8.5.0  cocci
mips        randconfig-r2107-20261212    clang-18   cocci
mips        randconfig-r2110-20261212    gcc-11.5.0 cocci
mips        randconfig-r2110-20261212    gcc-15.3.0 cocci
mips        randconfig-r2110-20261212    gcc-8.5.0  cocci
mips                  rb532_defconfig    clang-21
mips                 rt305x_defconfig    gcc-16.2.0
nios2                 10m50_defconfig    clang-21
nios2                       defconfig    clang-24
nios2        randconfig-2000-20261211    gcc-9.5.0
nios2        randconfig-2000-20261212    gcc-10.5.0
nios2        randconfig-2001-20261211    gcc-9.5.0
nios2        randconfig-2001-20261212    gcc-10.5.0
nios2        randconfig-2002-20261211    clang-24
nios2        randconfig-2002-20261212    clang-24
nios2        randconfig-2002-20261213    clang-17
nios2        randconfig-2003-20261211    clang-24
nios2        randconfig-2003-20261212    clang-24
nios2        randconfig-2003-20261213    clang-17
nios2        randconfig-2200-20261211    gcc-8.5.0  smatch
nios2        randconfig-2200-20261212    gcc-10.5.0 smatch
nios2       randconfig-r2107-20261212    gcc-8.5.0  cocci
nios2       randconfig-r2109-20261212    gcc-11.5.0 cocci
nios2       randconfig-r2304-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2305-20261212    gcc-9.5.0  sparse
nios2       randconfig-r2309-20261212    clang-18   sparse
nios2       randconfig-r2311-20261212    gcc-8.5.0  sparse
openrisc           de0_nano_defconfig    gcc-16.2.0
openrisc                    defconfig    gcc-16.2.0
openrisc            or1ksim_defconfig    gcc-16.2.0
openrisc     randconfig-2000-20261211    gcc-15.3.0
openrisc     randconfig-2000-20261212    clang-22
openrisc     randconfig-2000-20261212    clang-24
openrisc     randconfig-2001-20261211    gcc-15.3.0
openrisc     randconfig-2001-20261212    clang-22
openrisc     randconfig-2001-20261212    clang-24
openrisc     randconfig-2002-20261211    gcc-15.3.0
openrisc     randconfig-2002-20261212    clang-22
openrisc     randconfig-2002-20261212    clang-24
openrisc     randconfig-2200-20261211    gcc-9.5.0  smatch
openrisc     randconfig-2200-20261212    gcc-14.4.0 smatch
openrisc    randconfig-r2102-20261213    gcc-13     cocci
openrisc    randconfig-r2104-20261212    gcc-10.5.0 cocci
openrisc    randconfig-r2105-20261213    gcc-13     cocci
openrisc    randconfig-r2106-20261212    clang-18   cocci
openrisc    randconfig-r2300-20261212    gcc-9.5.0  sparse
openrisc    randconfig-r2302-20261212    gcc-11.5.0 sparse
openrisc    randconfig-r2307-20261212    gcc-8.5.0  sparse
openrisc    randconfig-r2309-20261212    gcc-8.5.0  sparse
parisc                      defconfig    gcc-16.2.0
parisc       randconfig-2000-20261211    gcc-9.5.0
parisc       randconfig-2000-20261212    gcc-10.5.0
parisc       randconfig-2001-20261211    gcc-9.5.0
parisc       randconfig-2001-20261212    gcc-10.5.0
parisc       randconfig-2002-20261211    gcc-10.5.0
parisc       randconfig-2002-20261212    clang-20
parisc       randconfig-2002-20261212    clang-24
parisc       randconfig-2003-20261211    gcc-10.5.0
parisc       randconfig-2003-20261212    clang-20
parisc       randconfig-2003-20261212    clang-24
parisc       randconfig-2200-20261211    gcc-15.3.0 smatch
parisc       randconfig-2200-20261212    gcc-12.5.0 smatch
parisc       randconfig-2200-20261213    gcc-13.5.0 smatch
parisc      randconfig-r2101-20261212    gcc-9.5.0  cocci
parisc      randconfig-r2101-20261213    gcc-13     cocci
parisc      randconfig-r2302-20261212    gcc-9.5.0  sparse
parisc64                    defconfig    clang-24
powerpc            adder875_defconfig    gcc-16.2.0
powerpc         canyonlands_defconfig    gcc-16.2.0
powerpc               eiger_defconfig    gcc-16.2.0
powerpc          iss476-smp_defconfig    gcc-16.2.0
powerpc              mgcoge_defconfig    clang-21
powerpc         mpc837x_rdb_defconfig    gcc-16.2.0
powerpc              pcm030_defconfig    gcc-16.2.0
powerpc              ppc44x_defconfig    clang-17
powerpc              ppc64e_defconfig    clang-17
powerpc      randconfig-2000-20261211    gcc-16.2.0
powerpc      randconfig-2000-20261212    gcc-8.5.0
powerpc      randconfig-2001-20261211    gcc-16.2.0
powerpc      randconfig-2001-20261212    gcc-8.5.0
powerpc      randconfig-2002-20261211    gcc-16.2.0
powerpc      randconfig-2002-20261212    gcc-8.5.0
powerpc      randconfig-2003-20261211    gcc-10.5.0
powerpc      randconfig-2003-20261212    clang-20
powerpc      randconfig-2003-20261212    clang-24
powerpc      randconfig-2004-20261211    gcc-10.5.0
powerpc      randconfig-2004-20261212    clang-20
powerpc      randconfig-2004-20261212    clang-24
powerpc      randconfig-2200-20261211    clang-17   smatch
powerpc      randconfig-2200-20261213    clang-24   smatch
powerpc     randconfig-r2108-20261212    gcc-8.5.0  cocci
powerpc     randconfig-r2110-20261211    gcc-11.5.0 cocci
powerpc     randconfig-r2307-20261212    gcc-16.2.0 sparse
powerpc     randconfig-r2309-20261212    gcc-16.2.0 sparse
powerpc            sam440ep_defconfig    gcc-16.2.0
powerpc             sequoia_defconfig    gcc-16.2.0
powerpc             tqm8555_defconfig    clang-17
powerpc             tqm8555_defconfig    gcc-16.2.0
powerpc                warp_defconfig    clang-17
powerpc64    randconfig-2000-20261211    gcc-16.2.0
powerpc64    randconfig-2000-20261212    gcc-8.5.0
powerpc64    randconfig-2001-20261211    gcc-16.2.0
powerpc64    randconfig-2001-20261212    gcc-8.5.0
powerpc64    randconfig-2002-20261211    gcc-16.2.0
powerpc64    randconfig-2002-20261212    gcc-8.5.0
powerpc64    randconfig-2003-20261211    gcc-10.5.0
powerpc64    randconfig-2003-20261212    clang-20
powerpc64    randconfig-2003-20261212    clang-24
powerpc64    randconfig-2004-20261211    gcc-10.5.0
powerpc64    randconfig-2004-20261212    clang-20
powerpc64    randconfig-2004-20261212    clang-24
powerpc64    randconfig-2200-20261211    clang-24   smatch
powerpc64    randconfig-2200-20261212    gcc-8.5.0  smatch
powerpc64    randconfig-2200-20261213    gcc-12.5.0 smatch
powerpc64   randconfig-r2106-20261212    gcc-8.5.0  cocci
powerpc64   randconfig-r2109-20261211    gcc-11.5.0 cocci
powerpc64   randconfig-r2109-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-18   cocci
powerpc64   randconfig-r2111-20261212    clang-24   cocci
powerpc64   randconfig-r2306-20261212    clang-18   sparse
riscv                       defconfig    gcc-16.2.0
riscv        randconfig-2000-20261211    clang-24
riscv        randconfig-2000-20261212    gcc-11.5.0
riscv        randconfig-2001-20261211    clang-24
riscv        randconfig-2001-20261212    gcc-11.5.0
riscv        randconfig-2002-20261211    clang-24
riscv        randconfig-2002-20261212    gcc-11.5.0
riscv        randconfig-2003-20261211    clang-24
riscv        randconfig-2003-20261212    gcc-11.5.0
riscv        randconfig-2004-20261211    clang-24
riscv        randconfig-2004-20261212    gcc-11.5.0
riscv        randconfig-2005-20261211    clang-24
riscv        randconfig-2005-20261212    gcc-11.5.0
riscv        randconfig-2006-20261211    clang-24
riscv        randconfig-2006-20261212    gcc-11.5.0
riscv        randconfig-2007-20261211    clang-24
riscv        randconfig-2007-20261212    gcc-11.5.0
riscv        randconfig-2200-20261212    gcc-15.3.0 smatch
riscv        randconfig-2200-20261213    clang-24   smatch
riscv       randconfig-r2101-20261211    gcc-12.5.0 cocci
riscv       randconfig-r2104-20261212    gcc-11.5.0 cocci
riscv       randconfig-r2105-20261212    gcc-10.5.0 cocci
riscv       randconfig-r2106-20261212    clang-24   cocci
riscv       randconfig-r2108-20261211    gcc-11.5.0 cocci
riscv       randconfig-r2304-20261212    clang-24   sparse
riscv       randconfig-r2306-20261212    gcc-16.2.0 sparse
s390                  debug_defconfig    clang-17
s390                        defconfig    gcc-16.2.0
s390         randconfig-2000-20261211    gcc-14.4.0
s390         randconfig-2000-20261212    gcc-13.5.0
s390         randconfig-2000-20261213    clang-17
s390         randconfig-2001-20261211    gcc-14.4.0
s390         randconfig-2001-20261212    gcc-13.5.0
s390         randconfig-2001-20261213    clang-17
s390         randconfig-2002-20261211    gcc-14.4.0
s390         randconfig-2002-20261212    gcc-13.5.0
s390         randconfig-2002-20261213    clang-17
s390         randconfig-2003-20261211    gcc-14.4.0
s390         randconfig-2003-20261212    gcc-13.5.0
s390         randconfig-2003-20261213    clang-17
s390         randconfig-2004-20261211    gcc-14.4.0
s390         randconfig-2004-20261212    gcc-13.5.0
s390         randconfig-2004-20261213    clang-17
s390         randconfig-2005-20261211    gcc-14.4.0
s390         randconfig-2005-20261212    gcc-13.5.0
s390         randconfig-2005-20261213    clang-17
s390         randconfig-2006-20261211    clang-24
s390         randconfig-2006-20261212    gcc-11.5.0
s390         randconfig-2007-20261211    clang-24
s390         randconfig-2007-20261212    gcc-11.5.0
s390         randconfig-2200-20261211    gcc-8.5.0  smatch
s390         randconfig-2200-20261212    clang-19   smatch
s390        randconfig-r2100-20261212    gcc-9.5.0  cocci
s390        randconfig-r2104-20261212    clang-24   cocci
s390        randconfig-r2107-20261211    gcc-11.5.0 cocci
sh                          defconfig    gcc-14
sh                  r7785rp_defconfig    gcc-16.2.0
sh           randconfig-2000-20261211    gcc-16.2.0
sh           randconfig-2000-20261212    gcc-16.2.0
sh           randconfig-2000-20261213    gcc-13.5.0
sh           randconfig-2001-20261211    gcc-16.2.0
sh           randconfig-2001-20261212    gcc-16.2.0
sh           randconfig-2001-20261213    gcc-13.5.0
sh           randconfig-2002-20261211    gcc-16.2.0
sh           randconfig-2002-20261212    gcc-16.2.0
sh           randconfig-2002-20261213    gcc-13.5.0
sh           randconfig-2003-20261211    gcc-16.2.0
sh           randconfig-2003-20261212    gcc-16.2.0
sh           randconfig-2003-20261213    gcc-13.5.0
sh           randconfig-2004-20261211    gcc-16.2.0
sh           randconfig-2004-20261212    gcc-16.2.0
sh           randconfig-2004-20261213    gcc-13.5.0
sh           randconfig-2005-20261211    gcc-16.2.0
sh           randconfig-2005-20261212    gcc-16.2.0
sh           randconfig-2005-20261213    gcc-13.5.0
sh           randconfig-2006-20261211    clang-24
sh           randconfig-2006-20261212    gcc-11.5.0
sh           randconfig-2007-20261211    clang-24
sh           randconfig-2007-20261212    gcc-11.5.0
sh           randconfig-2200-20261211    gcc-13.5.0 smatch
sh           randconfig-2200-20261212    gcc-10.5.0 smatch
sh           randconfig-2200-20261213    gcc-16.2.0 smatch
sh          randconfig-r2100-20261213    gcc-13     cocci
sh          randconfig-r2108-20261212    clang-18   cocci
sh          randconfig-r2110-20261212    clang-24   cocci
sh          randconfig-r2302-20261212    clang-24   sparse
sh          randconfig-r2303-20261212    gcc-9.5.0  sparse
sh                  sdk7786_defconfig    gcc-16.2.0
sh                   se7619_defconfig    gcc-16.2.0
sh                   se7721_defconfig    gcc-16.2.0
sh           secureedge5410_defconfig    gcc-16.2.0
sh             sh7710voipgw_defconfig    gcc-16.2.0
sh          sh7785lcr_32bit_defconfig    clang-17
sh          sh7785lcr_32bit_defconfig    gcc-16.2.0
sh                      ul2_defconfig    gcc-16.2.0
sh                  urquell_defconfig    gcc-16.2.0
sparc                       defconfig    gcc-16.2.0
sparc        randconfig-2000-20261211    clang-24
sparc        randconfig-2000-20261212    gcc-8.5.0
sparc        randconfig-2001-20261211    clang-24
sparc        randconfig-2001-20261212    gcc-8.5.0
sparc        randconfig-2002-20261211    clang-24
sparc        randconfig-2002-20261212    clang-24
sparc        randconfig-2002-20261213    gcc-14
sparc        randconfig-2003-20261211    clang-24
sparc        randconfig-2003-20261212    clang-24
sparc        randconfig-2003-20261213    gcc-14
sparc        randconfig-2200-20261211    gcc-13.5.0 smatch
sparc        randconfig-2200-20261212    gcc-16.2.0 smatch
sparc        randconfig-2200-20261213    gcc-15.3.0 smatch
sparc       randconfig-r2100-20261212    clang-24   cocci
sparc       randconfig-r2102-20261211    gcc-12.5.0 cocci
sparc       randconfig-r2110-20261212    clang-18   cocci
sparc       randconfig-r2111-20261212    gcc-11.5.0 cocci
sparc       randconfig-r2303-20261212    clang-24   sparse
sparc               sparc64_defconfig    gcc-16.2.0
sparc64                     defconfig    gcc-14
sparc64      randconfig-2000-20261211    clang-24
sparc64      randconfig-2000-20261212    gcc-8.5.0
sparc64      randconfig-2001-20261211    clang-24
sparc64      randconfig-2001-20261212    gcc-8.5.0
sparc64      randconfig-2002-20261211    clang-24
sparc64      randconfig-2002-20261212    clang-24
sparc64      randconfig-2002-20261213    gcc-14
sparc64      randconfig-2003-20261211    clang-24
sparc64      randconfig-2003-20261212    clang-24
sparc64      randconfig-2003-20261213    gcc-14
sparc64      randconfig-2200-20261211    gcc-16.2.0 smatch
sparc64      randconfig-2200-20261212    clang-20   smatch
sparc64      randconfig-2200-20261212    clang-24   smatch
sparc64      randconfig-2200-20261213    gcc-10.5.0 smatch
sparc64     randconfig-r2300-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2303-20261212    gcc-11.5.0 sparse
sparc64     randconfig-r2308-20261212    clang-18   sparse
sparc64     randconfig-r2310-20261212    gcc-16.2.0 sparse
um                          defconfig    gcc-14
um                     i386_defconfig    gcc-14
um           randconfig-2000-20261211    clang-24
um           randconfig-2000-20261212    gcc-8.5.0
um           randconfig-2001-20261211    clang-24
um           randconfig-2001-20261212    gcc-8.5.0
um           randconfig-2002-20261211    clang-24
um           randconfig-2002-20261212    clang-24
um           randconfig-2002-20261213    gcc-14
um           randconfig-2003-20261211    clang-24
um           randconfig-2003-20261212    clang-24
um           randconfig-2003-20261213    gcc-14
um           randconfig-2200-20261211    gcc-14     smatch
um           randconfig-2200-20261212    clang-24   smatch
um           randconfig-2200-20261213    clang-20   smatch
um          randconfig-r2106-20261212    gcc-14     cocci
um          randconfig-r2301-20261212    gcc-9.5.0  sparse
um          randconfig-r2304-20261212    gcc-11.5.0 sparse
um          randconfig-r2306-20261212    gcc-8.5.0  sparse
um                   x86_64_defconfig    gcc-14
um                   x86_64_defconfig    gcc-16.2.0
x86_64                      defconfig    gcc-14
x86_64                          kexec    clang-22
x86_64       randconfig-2000-20261211    gcc-14
x86_64       randconfig-2000-20261212    clang-22
x86_64       randconfig-2000-20261212    clang-23
x86_64       randconfig-2001-20261211    gcc-14
x86_64       randconfig-2001-20261212    clang-22
x86_64       randconfig-2001-20261212    clang-23
x86_64       randconfig-2002-20261211    gcc-14
x86_64       randconfig-2002-20261212    clang-22
x86_64       randconfig-2002-20261212    clang-23
x86_64       randconfig-2003-20261211    gcc-14
x86_64       randconfig-2003-20261212    clang-22
x86_64       randconfig-2003-20261212    clang-23
x86_64       randconfig-2004-20261211    gcc-14
x86_64       randconfig-2004-20261212    clang-22
x86_64       randconfig-2004-20261212    clang-23
x86_64       randconfig-2005-20261211    gcc-14
x86_64       randconfig-2005-20261212    clang-22
x86_64       randconfig-2005-20261212    clang-23
x86_64       randconfig-2006-20261211    clang-22
x86_64       randconfig-2006-20261212    clang-22
x86_64       randconfig-2007-20261211    clang-22
x86_64       randconfig-2007-20261212    clang-22
x86_64       randconfig-2008-20261211    clang-22
x86_64       randconfig-2008-20261212    clang-22
x86_64       randconfig-2009-20261211    clang-22
x86_64       randconfig-2009-20261212    clang-22
x86_64       randconfig-2010-20261211    clang-22
x86_64       randconfig-2010-20261212    clang-22
x86_64       randconfig-2011-20261211    clang-22
x86_64       randconfig-2011-20261212    clang-22
x86_64       randconfig-2100-20261211    gcc-14     cocci
x86_64       randconfig-2100-20261212    clang-22   cocci
x86_64       randconfig-2100-20261212    clang-23   cocci
x86_64       randconfig-2101-20261211    gcc-14     cocci
x86_64       randconfig-2101-20261212    clang-22   cocci
x86_64       randconfig-2101-20261212    clang-23   cocci
x86_64       randconfig-2102-20261211    gcc-14     cocci
x86_64       randconfig-2102-20261212    clang-22   cocci
x86_64       randconfig-2102-20261212    clang-23   cocci
x86_64       randconfig-2103-20261211    gcc-14     cocci
x86_64       randconfig-2103-20261212    clang-22   cocci
x86_64       randconfig-2103-20261212    clang-23   cocci
x86_64       randconfig-2104-20261211    gcc-14     cocci
x86_64       randconfig-2104-20261212    clang-22   cocci
x86_64       randconfig-2104-20261212    clang-23   cocci
x86_64       randconfig-2105-20261211    gcc-14     cocci
x86_64       randconfig-2105-20261212    clang-22   cocci
x86_64       randconfig-2105-20261212    clang-23   cocci
x86_64       randconfig-2200-20261211    gcc-14     smatch
x86_64       randconfig-2200-20261212    clang-22   smatch
x86_64       randconfig-2200-20261212    clang-23   smatch
x86_64       randconfig-2300-20261211    gcc-14     sparse
x86_64       randconfig-2300-20261212    clang-22   sparse
x86_64       randconfig-2301-20261211    gcc-14     sparse
x86_64       randconfig-2301-20261212    clang-22   sparse
x86_64       randconfig-2302-20261211    gcc-14     sparse
x86_64       randconfig-2302-20261212    clang-22   sparse
x86_64      randconfig-r2105-20261212    gcc-9.5.0  cocci
x86_64      randconfig-r2108-20261212    clang-24   cocci
x86_64      randconfig-r2108-20261212    gcc-15.3.0 cocci
x86_64      randconfig-r2109-20261212    gcc-8.5.0  cocci
x86_64      randconfig-r2311-20261212    gcc-16.2.0 sparse
x86_64                       rhel-9.4    clang-22
x86_64                   rhel-9.4-bpf    clang-22
x86_64                  rhel-9.4-func    clang-22
x86_64            rhel-9.4-kselftests    clang-22
x86_64                 rhel-9.4-kunit    clang-22
x86_64                   rhel-9.4-ltp    clang-22
x86_64                  rhel-9.4-rust    clang-22
xtensa               common_defconfig    gcc-16.2.0
xtensa       randconfig-2000-20261211    gcc-11.5.0
xtensa       randconfig-2000-20261212    gcc-16.2.0
xtensa       randconfig-2001-20261211    gcc-11.5.0
xtensa       randconfig-2001-20261212    gcc-16.2.0
xtensa       randconfig-2002-20261211    clang-24
xtensa       randconfig-2002-20261212    clang-24
xtensa       randconfig-2002-20261213    gcc-14
xtensa       randconfig-2003-20261211    clang-24
xtensa       randconfig-2003-20261212    clang-24
xtensa       randconfig-2003-20261213    gcc-14
xtensa       randconfig-2200-20261212    gcc-8.5.0  smatch
xtensa       randconfig-2200-20261213    gcc-13.5.0 smatch
xtensa      randconfig-r2100-20261212    gcc-8.5.0  cocci
xtensa      randconfig-r2103-20261212    clang-24   cocci
xtensa      randconfig-r2107-20261212    gcc-11.5.0 cocci
xtensa      randconfig-r2111-20261212    gcc-15.3.0 cocci
xtensa      randconfig-r2301-20261212    gcc-11.5.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
