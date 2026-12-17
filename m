Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478400;
	b=0xs6uIOoxQ1z9nEtuAedhqP9HpdFWlKgrRe4rD0B6MTZMT2G/OInXbrvrpk2QqJ0Wj/m
	 k+3077dKVvNJXVL79EK7piuZpA1Agwdqqpd+1s4reko+QpqATNc7aWAg3iIkuX6PeirLy
	 lo563gCp0BrQSUJ+mpqOPLn/5Vmet3hsD4AW+fv7ZXamupraz+cNoaNd0dBNl+/sEJKQ2
	 EUjFaytSVBRDzZ5Nbmw7wfFl+LBAr3lvywigr6icZWKGqXAwCAqhPf/QKsNOlbd/Ji8ja
	 Hdl3F7roDW0kmkI+LYi/Q4Gd1pdqTmNDJaf21NQROyTA5G3qgIqaVozmdaaOXLqvScw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478400;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=7PXIQhBIWCWF8YiIDy7cd5bjgFw+GQfD/mwMYHt1Hok=;
	b=ABnuEjlZ2B8+u7DzoP4SevYTd2nA3knf7fCTCE1nGfit9T5W5D2loTt3a1/FVjT5hF3n
	 BUBFEl7xlvLtgXfTJ36OmyP8eJxM9zy2f5GfZE6X6Fv3+vkOlyNjn6atieBJedQigrGVO
	 0cJd2cgUHfa0PbAeXUnPiWCHKRebIvY0Ih+itbVHNm9GQFacX8gZ/rR0k5cHnNzX+lYWX
	 IeVvpyMu+iH0273DRmfxmX7NQw3Fw2KZj72sEki0ey7+YJBUKuK9w+TrURliZqWnFFstM
	 muvuW5m5eWNeELJCPXJDV8If7x2dYP7p0D4m0/JQill0N6IDZBTaxTGNI93ovauyvug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=STjSYtyv;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E84E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E84E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=STjSYtyv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797478399; x=1829014399;
  h=date:from:to:cc:subject:message-id;
  bh=7XNlP773TvE+NqxbsA39K4ZTyhotcS5xBt3Q5x7ZfiQ=;
  b=STjSYtyvdxBIof2uQtAoBgWeWkKlk5wE88vD1de4TIGJDe0gbBhfHVmc
   sBuqSlQ+1dNTr/Yw/cTTJJRFUGpC3qb3iA9HD70UB6Rx3SYpeTMAXacGW
   p0k849hf+MjiWuN7I8JT3FZY9AbgtjtS6lVHtiA6gHzCfS2rllI8D3Kc2
   5fM9HWDmjbkZUnGPfo/y79XIZ4ARc9namDSarR7AUrmNWNqb9hkUKGJng
   Fvz48fhimQoGG1APiS2CauQ8coCs8JXmoli+ycOd9/JW6jAKY79y+69A6
   5a9ncXOoplvjZeQ5MnhqXzQ/GuL68coJey00Zuh0W4XB1ztcCeyhC+Wrn
   A==;
X-CSE-ConnectionGUID: 8NZ835DdReWHOe0jfSldRw==
X-CSE-MsgGUID: cGONXiP3Sg+pMepCp4/Euw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1348337"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1348337"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 19:33:16 -0800
X-CSE-ConnectionGUID: lHxisZKDQHqOxIuATwgqIw==
X-CSE-MsgGUID: jsmF6xZuQZS9vTq5Dwhetw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9051717"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa010.jf.intel.com with ESMTP; 16 Dec 2026 19:33:13 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xe2Ex-00000000MIp-15Pj;
	Thu, 17 Dec 2026 03:33:11 +0000
Date: Thu, 17 Dec 2026 11:33:09 +0800
From: kernel test robot <lkp@intel.com>
To: "x86-ml" <x86@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [tip:perf:urgent] BUILD SUCCESS
 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750
Message-ID: <20261217113309.tMcmfido-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree/branch: https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf/urgent
branch HEAD: 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750  perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()

elapsed time: 1716m

configs tested: 834
configs skipped: 21

The following configs have been built successfully.
More configs may be tested in the coming days.

tested configs:
alpha                          defconfig    gcc-16.2.0
alpha           randconfig-2000-20261215    gcc-13.5.0
alpha           randconfig-2000-20261216    gcc-10.5.0
alpha           randconfig-2001-20261215    gcc-13.5.0
alpha           randconfig-2001-20261216    gcc-10.5.0
alpha           randconfig-2200-20261215    gcc-13.5.0 smatch
alpha           randconfig-2200-20261216    gcc-14.4.0 smatch
alpha           randconfig-2200-20261217    gcc-15.3.0 smatch
alpha          randconfig-r2101-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2104-20261215    gcc-11.5.0 cocci
alpha          randconfig-r2105-20261216    gcc-16.2.0 cocci
alpha          randconfig-r2106-20261215    clang-19   cocci
alpha          randconfig-r2106-20261215    gcc-8.5.0  cocci
alpha          randconfig-r2106-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2109-20261215    gcc-14     cocci
alpha          randconfig-r2110-20261215    gcc-16.2.0 cocci
alpha          randconfig-r2110-20261216    clang-24   cocci
alpha          randconfig-r2110-20261216    gcc-11.5.0 cocci
alpha          randconfig-r2111-20261215    clang-17   cocci
alpha          randconfig-r2300-20261215    clang-23   sparse
alpha          randconfig-r2302-20261216    clang-24   sparse
alpha          randconfig-r2304-20261215    gcc-13.5.0 sparse
alpha          randconfig-r2304-20261216    clang-24   sparse
alpha          randconfig-r2305-20261215    clang-23   sparse
alpha          randconfig-r2305-20261215    gcc-13     sparse
alpha          randconfig-r2309-20261215    gcc-15.3.0 sparse
alpha          randconfig-r2310-20261215    clang-23   sparse
alpha          randconfig-r2310-20261215    gcc-10.5.0 sparse
arc                         alldefconfig    gcc-16.2.0
arc                     axs101_defconfig    clang-21
arc                            defconfig    gcc-16.2.0
arc                nsimosci_hs_defconfig    gcc-16.2.0
arc             randconfig-2000-20261215    gcc-13.5.0
arc             randconfig-2000-20261216    gcc-14.4.0
arc             randconfig-2001-20261215    gcc-13.5.0
arc             randconfig-2001-20261216    gcc-14.4.0
arc             randconfig-2002-20261215    gcc-13.5.0
arc             randconfig-2002-20261216    gcc-14.4.0
arc             randconfig-2003-20261215    gcc-13.5.0
arc             randconfig-2003-20261216    gcc-14.4.0
arc             randconfig-2004-20261215    gcc-13.5.0
arc             randconfig-2004-20261216    gcc-14.4.0
arc             randconfig-2005-20261215    gcc-13.5.0
arc             randconfig-2005-20261216    gcc-14.4.0
arc             randconfig-2006-20261215    clang-17
arc             randconfig-2006-20261216    clang-17
arc             randconfig-2007-20261215    clang-17
arc             randconfig-2007-20261216    clang-17
arc             randconfig-2200-20261215    gcc-9.5.0  smatch
arc             randconfig-2200-20261216    gcc-10.5.0 smatch
arc            randconfig-r2100-20261216    gcc-12     cocci
arc            randconfig-r2102-20261215    clang-24   cocci
arc            randconfig-r2106-20261216    gcc-13.5.0 cocci
arc            randconfig-r2106-20261217    gcc-16.2.0 cocci
arc            randconfig-r2108-20261215    gcc-9.5.0  cocci
arc            randconfig-r2111-20261215    clang-19   cocci
arc            randconfig-r2301-20261215    gcc-12.5.0 sparse
arc            randconfig-r2303-20261216    gcc-11.5.0 sparse
arc            randconfig-r2306-20261215    gcc-10.5.0 sparse
arc            randconfig-r2306-20261216    gcc-8.5.0  sparse
arc            randconfig-r2308-20261215    gcc-10.5.0 sparse
arc            randconfig-r2309-20261215    clang-23   sparse
arc            randconfig-r2311-20261216    gcc-15.3.0 sparse
arc                      tb10x_defconfig    gcc-16.2.0
arc                   vdk_hs38_defconfig    clang-22
arm                    assabet_defconfig    gcc-16.2.0
arm                    bcm2835_defconfig    gcc-16.2.0
arm                            defconfig    gcc-16.2.0
arm                     exynos_defconfig    gcc-16.2.0
arm                 footbridge_defconfig    gcc-16.2.0
arm                       hisi_defconfig    clang-21
arm                  imx_v6_v7_defconfig    gcc-16.2.0
arm                    lpc32xx_defconfig    clang-21
arm              milbeaut_m10v_defconfig    gcc-16.2.0
arm                       mmp2_defconfig    clang-17
arm                   multi_v7_defconfig    gcc-16.2.0
arm                   mvebu_v5_defconfig    clang-17
arm                   mvebu_v7_defconfig    gcc-16.2.0
arm                        mxs_defconfig    gcc-16.2.0
arm                   neponset_defconfig    gcc-16.2.0
arm                  netwinder_defconfig    clang-22
arm                     pxa910_defconfig    gcc-16.2.0
arm             randconfig-2000-20261215    clang-24
arm             randconfig-2000-20261216    gcc-8.5.0
arm             randconfig-2001-20261215    clang-24
arm             randconfig-2001-20261216    gcc-8.5.0
arm             randconfig-2002-20261215    clang-24
arm             randconfig-2002-20261216    gcc-8.5.0
arm             randconfig-2003-20261215    clang-17
arm             randconfig-2003-20261216    clang-17
arm             randconfig-2004-20261215    clang-17
arm             randconfig-2004-20261216    clang-17
arm             randconfig-2005-20261215    clang-17
arm             randconfig-2005-20261216    clang-17
arm             randconfig-2006-20261215    clang-17
arm             randconfig-2006-20261216    clang-17
arm             randconfig-2200-20261215    clang-17   smatch
arm             randconfig-2200-20261216    gcc-16.2.0 smatch
arm            randconfig-r2103-20261215    clang-24   cocci
arm            randconfig-r2103-20261216    gcc-16.2.0 cocci
arm            randconfig-r2104-20261216    gcc-16.2.0 cocci
arm            randconfig-r2106-20261216    clang-24   cocci
arm            randconfig-r2107-20261215    clang-19   cocci
arm            randconfig-r2108-20261215    clang-17   cocci
arm            randconfig-r2109-20261215    gcc-15.3.0 cocci
arm            randconfig-r2109-20261216    gcc-10.5.0 cocci
arm            randconfig-r2110-20261215    gcc-8.5.0  cocci
arm            randconfig-r2111-20261215    clang-24   cocci
arm            randconfig-r2111-20261216    gcc-13.5.0 cocci
arm            randconfig-r2300-20261215    gcc-12.5.0 sparse
arm            randconfig-r2300-20261215    gcc-13.5.0 sparse
arm            randconfig-r2300-20261216    clang-24   sparse
arm            randconfig-r2301-20261216    clang-24   sparse
arm            randconfig-r2303-20261215    gcc-13.5.0 sparse
arm            randconfig-r2303-20261216    clang-24   sparse
arm            randconfig-r2306-20261215    gcc-16.2.0 sparse
arm            randconfig-r2307-20261216    gcc-15.3.0 sparse
arm            randconfig-r2308-20261215    clang-24   sparse
arm            randconfig-r2309-20261215    gcc-10.5.0 sparse
arm            randconfig-r2311-20261215    gcc-16.2.0 sparse
arm                   realview_defconfig    clang-21
arm                    s3c6400_defconfig    clang-17
arm                   spear3xx_defconfig    gcc-16.2.0
arm                      u8500_defconfig    gcc-16.2.0
arm64                          defconfig    gcc-16.2.0
arm64           randconfig-2000-20261215    clang-24
arm64           randconfig-2000-20261216    gcc-8.5.0
arm64           randconfig-2001-20261215    clang-24
arm64           randconfig-2001-20261216    gcc-8.5.0
arm64           randconfig-2002-20261215    clang-24
arm64           randconfig-2002-20261216    gcc-8.5.0
arm64           randconfig-2003-20261215    gcc-16.2.0
arm64           randconfig-2003-20261216    gcc-14.4.0
arm64           randconfig-2003-20261217    gcc-16.2.0
arm64           randconfig-2004-20261215    gcc-16.2.0
arm64           randconfig-2004-20261216    gcc-14.4.0
arm64           randconfig-2004-20261217    gcc-16.2.0
arm64           randconfig-2005-20261215    gcc-16.2.0
arm64           randconfig-2005-20261216    gcc-14.4.0
arm64           randconfig-2005-20261217    gcc-16.2.0
arm64           randconfig-2006-20261215    gcc-16.2.0
arm64           randconfig-2006-20261216    gcc-14.4.0
arm64           randconfig-2006-20261217    gcc-16.2.0
arm64           randconfig-2200-20261215    clang-21   smatch
arm64           randconfig-2200-20261216    gcc-13.5.0 smatch
arm64          randconfig-r2104-20261215    gcc-16.2.0 cocci
arm64          randconfig-r2107-20261215    gcc-10.5.0 cocci
arm64          randconfig-r2107-20261216    gcc-13.5.0 cocci
arm64          randconfig-r2108-20261215    gcc-15.3.0 cocci
arm64          randconfig-r2110-20261216    gcc-10.5.0 cocci
arm64          randconfig-r2301-20261215    clang-21   sparse
arm64          randconfig-r2302-20261216    clang-24   sparse
arm64          randconfig-r2304-20261215    clang-23   sparse
arm64          randconfig-r2304-20261216    gcc-11.5.0 sparse
csky                           defconfig    clang-22
csky                           defconfig    gcc-16.2.0
csky            randconfig-2000-20261215    gcc-15.3.0
csky            randconfig-2000-20261216    gcc-12.5.0
csky            randconfig-2001-20261215    gcc-15.3.0
csky            randconfig-2001-20261216    gcc-12.5.0
csky            randconfig-2002-20261215    gcc-16.2.0
csky            randconfig-2002-20261216    gcc-14.4.0
csky            randconfig-2002-20261217    gcc-16.2.0
csky            randconfig-2003-20261215    gcc-16.2.0
csky            randconfig-2003-20261216    gcc-14.4.0
csky            randconfig-2003-20261217    gcc-16.2.0
csky            randconfig-2200-20261215    gcc-9.5.0  smatch
csky            randconfig-2200-20261216    gcc-16.2.0 smatch
csky            randconfig-2200-20261217    gcc-11.5.0 smatch
csky           randconfig-r2100-20261216    gcc-16.2.0 cocci
csky           randconfig-r2101-20261215    clang-19   cocci
csky           randconfig-r2101-20261215    gcc-16.2.0 cocci
csky           randconfig-r2103-20261215    gcc-16.2.0 cocci
csky           randconfig-r2103-20261216    gcc-16.2.0 cocci
csky           randconfig-r2104-20261216    gcc-13.5.0 cocci
csky           randconfig-r2105-20261215    clang-24   cocci
csky           randconfig-r2105-20261215    gcc-16.2.0 cocci
csky           randconfig-r2107-20261215    clang-17   cocci
csky           randconfig-r2108-20261215    gcc-8.5.0  cocci
csky           randconfig-r2109-20261215    gcc-10.5.0 cocci
csky           randconfig-r2111-20261215    gcc-15.3.0 cocci
csky           randconfig-r2111-20261216    gcc-11.5.0 cocci
csky           randconfig-r2302-20261215    gcc-10.5.0 sparse
csky           randconfig-r2302-20261215    gcc-14.4.0 sparse
csky           randconfig-r2303-20261215    clang-23   sparse
csky           randconfig-r2309-20261215    gcc-16.2.0 sparse
csky           randconfig-r2311-20261216    gcc-8.5.0  sparse
hexagon                        defconfig    gcc-16.2.0
hexagon         randconfig-2000-20261215    gcc-15.3.0
hexagon         randconfig-2000-20261216    gcc-12.5.0
hexagon         randconfig-2001-20261215    gcc-15.3.0
hexagon         randconfig-2001-20261216    gcc-12.5.0
hexagon         randconfig-2002-20261215    clang-17
hexagon         randconfig-2002-20261216    clang-24
hexagon         randconfig-2003-20261215    clang-17
hexagon         randconfig-2003-20261216    clang-24
hexagon         randconfig-2200-20261215    clang-24   smatch
hexagon         randconfig-2200-20261216    clang-24   smatch
hexagon        randconfig-r2101-20261215    clang-24   cocci
hexagon        randconfig-r2104-20261215    clang-24   cocci
hexagon        randconfig-r2105-20261215    clang-24   cocci
hexagon        randconfig-r2106-20261215    clang-17   cocci
hexagon        randconfig-r2107-20261215    gcc-9.5.0  cocci
hexagon        randconfig-r2109-20261215    gcc-16.2.0 cocci
hexagon        randconfig-r2110-20261215    clang-17   cocci
hexagon        randconfig-r2111-20261215    gcc-14     cocci
hexagon        randconfig-r2300-20261216    clang-24   sparse
hexagon        randconfig-r2303-20261215    clang-23   sparse
hexagon        randconfig-r2304-20261215    gcc-14.4.0 sparse
hexagon        randconfig-r2306-20261215    clang-23   sparse
hexagon        randconfig-r2306-20261215    gcc-15.3.0 sparse
hexagon        randconfig-r2310-20261215    gcc-16.2.0 sparse
hexagon        randconfig-r2311-20261215    clang-24   sparse
i386                           defconfig    gcc-16.2.0
i386            randconfig-2000-20261215    clang-23
i386            randconfig-2000-20261216    gcc-14
i386            randconfig-2001-20261215    clang-23
i386            randconfig-2001-20261216    gcc-14
i386            randconfig-2002-20261215    clang-23
i386            randconfig-2002-20261216    gcc-14
i386            randconfig-2003-20261215    clang-23
i386            randconfig-2003-20261216    gcc-14
i386            randconfig-2004-20261215    clang-23
i386            randconfig-2004-20261216    gcc-14
i386            randconfig-2005-20261215    clang-23
i386            randconfig-2005-20261216    gcc-14
i386            randconfig-2006-20261215    clang-23
i386            randconfig-2006-20261216    clang-23
i386            randconfig-2007-20261215    clang-23
i386            randconfig-2007-20261216    clang-23
i386            randconfig-2008-20261215    clang-23
i386            randconfig-2008-20261216    clang-23
i386            randconfig-2009-20261215    clang-23
i386            randconfig-2009-20261216    clang-23
i386            randconfig-2010-20261215    clang-23
i386            randconfig-2010-20261216    clang-23
i386            randconfig-2011-20261215    clang-23
i386            randconfig-2011-20261216    clang-23
i386            randconfig-2012-20261215    clang-23
i386            randconfig-2012-20261216    clang-23
i386            randconfig-2100-20261215    clang-23   cocci
i386            randconfig-2100-20261216    clang-23   cocci
i386            randconfig-2101-20261215    clang-23   cocci
i386            randconfig-2101-20261216    clang-23   cocci
i386            randconfig-2102-20261215    clang-23   cocci
i386            randconfig-2102-20261216    clang-23   cocci
i386            randconfig-2103-20261215    clang-23   cocci
i386            randconfig-2103-20261216    clang-23   cocci
i386            randconfig-2104-20261215    clang-23   cocci
i386            randconfig-2104-20261216    clang-23   cocci
i386            randconfig-2105-20261215    clang-23   cocci
i386            randconfig-2105-20261216    clang-23   cocci
i386            randconfig-2200-20261215    gcc-14     smatch
i386            randconfig-2200-20261216    gcc-14     smatch
i386            randconfig-2200-20261217    gcc-14     smatch
i386            randconfig-2300-20261215    clang-23   sparse
i386            randconfig-2300-20261216    gcc-14     sparse
i386            randconfig-2301-20261215    clang-23   sparse
i386            randconfig-2301-20261216    gcc-14     sparse
i386            randconfig-2302-20261215    clang-23   sparse
i386            randconfig-2302-20261216    gcc-14     sparse
i386           randconfig-r2100-20261215    gcc-16.2.0 cocci
i386           randconfig-r2102-20261215    gcc-11.5.0 cocci
i386           randconfig-r2103-20261216    gcc-12     cocci
i386           randconfig-r2104-20261215    gcc-13     cocci
i386           randconfig-r2106-20261215    gcc-9.5.0  cocci
i386           randconfig-r2107-20261215    gcc-14     cocci
i386           randconfig-r2110-20261215    gcc-14     cocci
i386           randconfig-r2110-20261217    gcc-16.2.0 cocci
i386           randconfig-r2301-20261216    clang-24   sparse
i386           randconfig-r2303-20261216    clang-24   sparse
i386           randconfig-r2307-20261215    clang-23   sparse
i386           randconfig-r2309-20261215    clang-23   sparse
i386           randconfig-r2309-20261215    clang-24   sparse
i386           randconfig-r2310-20261215    clang-24   sparse
i386           randconfig-r2310-20261215    gcc-8.5.0  sparse
i386           randconfig-r2311-20261215    gcc-10.5.0 sparse
loongarch                   alldefconfig    clang-24
loongarch                      defconfig    clang-22
loongarch       randconfig-2000-20261215    gcc-9.5.0
loongarch       randconfig-2000-20261216    gcc-10.5.0
loongarch       randconfig-2000-20261217    gcc-8.5.0
loongarch       randconfig-2001-20261215    gcc-9.5.0
loongarch       randconfig-2001-20261216    gcc-10.5.0
loongarch       randconfig-2001-20261217    gcc-8.5.0
loongarch       randconfig-2002-20261215    clang-17
loongarch       randconfig-2002-20261216    clang-24
loongarch       randconfig-2003-20261215    clang-17
loongarch       randconfig-2003-20261216    clang-24
loongarch       randconfig-2200-20261215    clang-18   smatch
loongarch       randconfig-2200-20261216    gcc-13.5.0 smatch
loongarch       randconfig-2200-20261217    gcc-16.2.0 smatch
loongarch      randconfig-r2101-20261215    clang-24   cocci
loongarch      randconfig-r2102-20261215    clang-17   cocci
loongarch      randconfig-r2102-20261215    gcc-16.2.0 cocci
loongarch      randconfig-r2103-20261215    clang-24   cocci
loongarch      randconfig-r2109-20261215    clang-19   cocci
loongarch      randconfig-r2109-20261216    clang-24   cocci
loongarch      randconfig-r2109-20261217    gcc-16.2.0 cocci
loongarch      randconfig-r2111-20261216    clang-24   cocci
loongarch      randconfig-r2301-20261216    gcc-11.5.0 sparse
loongarch      randconfig-r2306-20261215    gcc-8.5.0  sparse
loongarch      randconfig-r2308-20261215    gcc-16.2.0 sparse
loongarch      randconfig-r2309-20261215    gcc-16.2.0 sparse
loongarch      randconfig-r2309-20261215    gcc-8.5.0  sparse
m68k                  bvme6000_defconfig    gcc-16.2.0
m68k                           defconfig    clang-22
m68k                  m5208evb_defconfig    clang-24
m68k                  m5329evb_defconfig    gcc-16.2.0
m68k                     multi_defconfig    clang-22
m68k                   mvme16x_defconfig    clang-17
m68k            randconfig-2000-20261215    gcc-13.5.0
m68k            randconfig-2000-20261216    gcc-10.5.0
m68k            randconfig-2001-20261215    gcc-13.5.0
m68k            randconfig-2001-20261216    gcc-10.5.0
m68k            randconfig-2200-20261215    gcc-12.5.0 smatch
m68k            randconfig-2200-20261216    gcc-11.5.0 smatch
m68k           randconfig-r2102-20261215    clang-17   cocci
m68k           randconfig-r2102-20261215    clang-19   cocci
m68k           randconfig-r2103-20261215    clang-19   cocci
m68k           randconfig-r2105-20261215    gcc-11.5.0 cocci
m68k           randconfig-r2105-20261215    gcc-8.5.0  cocci
m68k           randconfig-r2108-20261215    gcc-14     cocci
m68k           randconfig-r2111-20261215    gcc-16.2.0 cocci
m68k           randconfig-r2302-20261215    gcc-13.5.0 sparse
m68k           randconfig-r2303-20261215    gcc-13     sparse
m68k           randconfig-r2305-20261215    gcc-8.5.0  sparse
m68k           randconfig-r2306-20261215    gcc-16.2.0 sparse
microblaze                     defconfig    clang-22
microblaze      randconfig-2000-20261215    gcc-13.5.0
microblaze      randconfig-2000-20261216    gcc-10.5.0
microblaze      randconfig-2001-20261215    gcc-13.5.0
microblaze      randconfig-2001-20261216    gcc-10.5.0
microblaze      randconfig-2200-20261215    gcc-8.5.0  smatch
microblaze      randconfig-2200-20261216    gcc-8.5.0  smatch
microblaze     randconfig-r2100-20261215    clang-24   cocci
microblaze     randconfig-r2100-20261215    gcc-16.2.0 cocci
microblaze     randconfig-r2101-20261215    clang-17   cocci
microblaze     randconfig-r2101-20261215    clang-24   cocci
microblaze     randconfig-r2101-20261215    gcc-16.2.0 cocci
microblaze     randconfig-r2107-20261215    gcc-8.5.0  cocci
microblaze     randconfig-r2108-20261215    gcc-15.3.0 cocci
microblaze     randconfig-r2110-20261215    clang-19   cocci
microblaze     randconfig-r2300-20261215    gcc-10.5.0 sparse
microblaze     randconfig-r2300-20261215    gcc-13     sparse
microblaze     randconfig-r2307-20261215    gcc-16.2.0 sparse
microblaze     randconfig-r2308-20261215    gcc-16.2.0 sparse
mips                     ath25_defconfig    gcc-16.2.0
mips                   bcm63xx_defconfig    clang-21
mips                    cobalt_defconfig    gcc-16.2.0
mips                      gcw0_defconfig    gcc-16.2.0
mips                       gpr_defconfig    clang-21
mips                      ip32_defconfig    clang-24
mips                      jazz_defconfig    gcc-16.2.0
mips                      mtx1_defconfig    clang-24
mips                      mtx1_defconfig    gcc-16.2.0
mips            randconfig-2000-20261215    gcc-8.5.0
mips            randconfig-2000-20261216    clang-24
mips            randconfig-2001-20261215    gcc-8.5.0
mips            randconfig-2001-20261216    clang-24
mips            randconfig-2002-20261215    gcc-8.5.0
mips            randconfig-2002-20261216    clang-24
mips            randconfig-2200-20261215    clang-17   smatch
mips            randconfig-2200-20261216    clang-23   smatch
mips            randconfig-2200-20261217    clang-24   smatch
mips           randconfig-r2100-20261215    clang-24   cocci
mips           randconfig-r2101-20261216    gcc-13.5.0 cocci
mips           randconfig-r2103-20261215    clang-17   cocci
mips           randconfig-r2103-20261215    clang-24   cocci
mips           randconfig-r2106-20261215    gcc-14     cocci
mips           randconfig-r2107-20261216    gcc-11.5.0 cocci
mips           randconfig-r2108-20261215    gcc-16.2.0 cocci
mips           randconfig-r2108-20261216    gcc-13.5.0 cocci
mips           randconfig-r2109-20261215    gcc-8.5.0  cocci
mips           randconfig-r2109-20261215    gcc-9.5.0  cocci
mips           randconfig-r2302-20261215    clang-21   sparse
mips           randconfig-r2302-20261215    gcc-13     sparse
mips           randconfig-r2302-20261215    gcc-8.5.0  sparse
mips           randconfig-r2307-20261215    gcc-16.2.0 sparse
mips           randconfig-r2311-20261215    clang-23   sparse
mips           randconfig-r2311-20261215    gcc-8.5.0  sparse
mips                  rbtx49xx_defconfig    gcc-16.2.0
mips                     rm200_defconfig    gcc-16.2.0
nios2                       alldefconfig    clang-21
nios2                          defconfig    clang-22
nios2           randconfig-2000-20261215    gcc-9.5.0
nios2           randconfig-2000-20261216    gcc-10.5.0
nios2           randconfig-2000-20261217    gcc-8.5.0
nios2           randconfig-2001-20261215    gcc-9.5.0
nios2           randconfig-2001-20261216    gcc-10.5.0
nios2           randconfig-2001-20261217    gcc-8.5.0
nios2           randconfig-2002-20261215    clang-17
nios2           randconfig-2002-20261216    clang-24
nios2           randconfig-2003-20261215    clang-17
nios2           randconfig-2003-20261216    clang-24
nios2           randconfig-2200-20261215    gcc-9.5.0  smatch
nios2           randconfig-2200-20261216    gcc-8.5.0  smatch
nios2           randconfig-2200-20261217    gcc-8.5.0  smatch
nios2          randconfig-r2100-20261215    gcc-8.5.0  cocci
nios2          randconfig-r2104-20261215    clang-17   cocci
nios2          randconfig-r2106-20261215    gcc-15.3.0 cocci
nios2          randconfig-r2109-20261216    gcc-11.5.0 cocci
nios2          randconfig-r2303-20261215    gcc-12.5.0 sparse
nios2          randconfig-r2304-20261215    gcc-10.5.0 sparse
nios2          randconfig-r2307-20261215    gcc-16.2.0 sparse
openrisc              de0_nano_defconfig    gcc-16.2.0
openrisc    de0_nano_multicore_defconfig    gcc-16.2.0
openrisc                       defconfig    gcc-16.2.0
openrisc        randconfig-2000-20261215    gcc-8.5.0
openrisc        randconfig-2000-20261216    clang-24
openrisc        randconfig-2001-20261215    gcc-8.5.0
openrisc        randconfig-2001-20261216    clang-24
openrisc        randconfig-2002-20261215    gcc-8.5.0
openrisc        randconfig-2002-20261216    clang-24
openrisc        randconfig-2200-20261215    gcc-9.5.0  smatch
openrisc        randconfig-2200-20261216    gcc-16.2.0 smatch
openrisc        randconfig-2200-20261217    gcc-15.3.0 smatch
openrisc       randconfig-r2100-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2101-20261215    clang-17   cocci
openrisc       randconfig-r2105-20261215    clang-17   cocci
openrisc       randconfig-r2105-20261216    gcc-16.2.0 cocci
openrisc       randconfig-r2106-20261215    gcc-10.5.0 cocci
openrisc       randconfig-r2110-20261215    gcc-10.5.0 cocci
openrisc       randconfig-r2300-20261215    gcc-14.4.0 sparse
openrisc       randconfig-r2301-20261215    gcc-13.5.0 sparse
openrisc       randconfig-r2303-20261215    gcc-10.5.0 sparse
openrisc       randconfig-r2307-20261215    gcc-10.5.0 sparse
openrisc       randconfig-r2307-20261216    gcc-8.5.0  sparse
openrisc       randconfig-r2309-20261215    gcc-16.2.0 sparse
openrisc       randconfig-r2309-20261216    gcc-8.5.0  sparse
parisc                         defconfig    gcc-16.2.0
parisc           generic-64bit_defconfig    gcc-16.2.0
parisc          randconfig-2000-20261215    gcc-9.5.0
parisc          randconfig-2000-20261216    gcc-10.5.0
parisc          randconfig-2000-20261217    gcc-8.5.0
parisc          randconfig-2001-20261215    gcc-9.5.0
parisc          randconfig-2001-20261216    gcc-10.5.0
parisc          randconfig-2001-20261217    gcc-8.5.0
parisc          randconfig-2002-20261215    gcc-10.5.0
parisc          randconfig-2002-20261216    gcc-13.5.0
parisc          randconfig-2003-20261215    gcc-10.5.0
parisc          randconfig-2003-20261216    gcc-13.5.0
parisc          randconfig-2200-20261215    gcc-11.5.0 smatch
parisc          randconfig-2200-20261216    gcc-8.5.0  smatch
parisc          randconfig-2200-20261217    gcc-13.5.0 smatch
parisc         randconfig-r2100-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2101-20261215    gcc-11.5.0 cocci
parisc         randconfig-r2101-20261215    gcc-13     cocci
parisc         randconfig-r2105-20261215    clang-24   cocci
parisc         randconfig-r2105-20261216    gcc-12     cocci
parisc         randconfig-r2107-20261215    gcc-15.3.0 cocci
parisc         randconfig-r2107-20261215    gcc-16.2.0 cocci
parisc         randconfig-r2108-20261216    gcc-10.5.0 cocci
parisc         randconfig-r2110-20261216    gcc-13.5.0 cocci
parisc         randconfig-r2111-20261215    gcc-15.3.0 cocci
parisc         randconfig-r2111-20261215    gcc-9.5.0  cocci
parisc         randconfig-r2300-20261216    gcc-11.5.0 sparse
parisc         randconfig-r2301-20261215    clang-23   sparse
parisc         randconfig-r2301-20261215    gcc-10.5.0 sparse
parisc         randconfig-r2304-20261215    clang-21   sparse
parisc         randconfig-r2305-20261215    gcc-14.4.0 sparse
parisc         randconfig-r2307-20261215    gcc-8.5.0  sparse
parisc         randconfig-r2308-20261216    gcc-15.3.0 sparse
parisc         randconfig-r2311-20261215    gcc-16.2.0 sparse
parisc64                       defconfig    clang-22
powerpc                 arches_defconfig    gcc-16.2.0
powerpc              bluestone_defconfig    clang-21
powerpc                  ebony_defconfig    clang-22
powerpc                 ep88xc_defconfig    gcc-16.2.0
powerpc               gamecube_defconfig    gcc-16.2.0
powerpc             iss476-smp_defconfig    clang-21
powerpc             iss476-smp_defconfig    gcc-16.2.0
powerpc              lite5200b_defconfig    clang-17
powerpc              lite5200b_defconfig    gcc-16.2.0
powerpc              microwatt_defconfig    gcc-16.2.0
powerpc            mpc8315_rdb_defconfig    gcc-16.2.0
powerpc             mpc885_ads_defconfig    clang-24
powerpc             mpc885_ads_defconfig    gcc-16.2.0
powerpc                ppa8548_defconfig    clang-17
powerpc                 ppc44x_defconfig    gcc-16.2.0
powerpc                 ppc6xx_defconfig    gcc-16.2.0
powerpc         randconfig-2000-20261215    clang-23
powerpc         randconfig-2000-20261216    gcc-11.5.0
powerpc         randconfig-2001-20261215    clang-23
powerpc         randconfig-2001-20261216    gcc-11.5.0
powerpc         randconfig-2002-20261215    clang-23
powerpc         randconfig-2002-20261216    gcc-11.5.0
powerpc         randconfig-2003-20261215    gcc-10.5.0
powerpc         randconfig-2003-20261216    gcc-13.5.0
powerpc         randconfig-2004-20261215    gcc-10.5.0
powerpc         randconfig-2004-20261216    gcc-13.5.0
powerpc         randconfig-2200-20261215    gcc-12.5.0 smatch
powerpc         randconfig-2200-20261216    clang-24   smatch
powerpc        randconfig-r2100-20261215    clang-17   cocci
powerpc        randconfig-r2101-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2104-20261216    gcc-16.2.0 cocci
powerpc        randconfig-r2106-20261216    gcc-10.5.0 cocci
powerpc        randconfig-r2108-20261216    clang-24   cocci
powerpc        randconfig-r2300-20261215    clang-21   sparse
powerpc        randconfig-r2303-20261215    gcc-8.5.0  sparse
powerpc        randconfig-r2304-20261215    gcc-8.5.0  sparse
powerpc        randconfig-r2305-20261215    clang-23   sparse
powerpc        randconfig-r2305-20261216    gcc-11.5.0 sparse
powerpc        randconfig-r2306-20261215    clang-23   sparse
powerpc        randconfig-r2306-20261215    gcc-10.5.0 sparse
powerpc        randconfig-r2308-20261215    gcc-15.3.0 sparse
powerpc        randconfig-r2310-20261216    gcc-8.5.0  sparse
powerpc                taishan_defconfig    gcc-16.2.0
powerpc                tqm8555_defconfig    gcc-16.2.0
powerpc                 tqm8xx_defconfig    clang-17
powerpc                    wii_defconfig    clang-17
powerpc64                   alldefconfig    gcc-16.2.0
powerpc64       randconfig-2000-20261215    clang-23
powerpc64       randconfig-2000-20261216    gcc-11.5.0
powerpc64       randconfig-2001-20261215    clang-23
powerpc64       randconfig-2001-20261216    gcc-11.5.0
powerpc64       randconfig-2002-20261215    clang-23
powerpc64       randconfig-2002-20261216    gcc-11.5.0
powerpc64       randconfig-2003-20261215    gcc-10.5.0
powerpc64       randconfig-2003-20261216    gcc-13.5.0
powerpc64       randconfig-2004-20261215    gcc-10.5.0
powerpc64       randconfig-2004-20261216    gcc-13.5.0
powerpc64       randconfig-2200-20261215    clang-17   smatch
powerpc64       randconfig-2200-20261216    gcc-8.5.0  smatch
powerpc64      randconfig-r2102-20261216    gcc-12     cocci
powerpc64      randconfig-r2103-20261215    gcc-13     cocci
powerpc64      randconfig-r2109-20261215    gcc-15.3.0 cocci
powerpc64      randconfig-r2303-20261215    clang-21   sparse
powerpc64      randconfig-r2306-20261215    clang-24   sparse
powerpc64      randconfig-r2306-20261215    gcc-16.2.0 sparse
powerpc64      randconfig-r2306-20261216    gcc-15.3.0 sparse
powerpc64      randconfig-r2309-20261216    gcc-15.3.0 sparse
riscv                       alldefconfig    clang-22
riscv                       alldefconfig    clang-24
riscv                          defconfig    gcc-16.2.0
riscv           randconfig-2000-20261215    clang-24
riscv           randconfig-2000-20261216    gcc-15.3.0
riscv           randconfig-2000-20261217    gcc-8.5.0
riscv           randconfig-2001-20261215    clang-24
riscv           randconfig-2001-20261216    gcc-15.3.0
riscv           randconfig-2001-20261217    gcc-8.5.0
riscv           randconfig-2002-20261215    clang-24
riscv           randconfig-2002-20261216    gcc-15.3.0
riscv           randconfig-2002-20261217    gcc-8.5.0
riscv           randconfig-2003-20261215    clang-24
riscv           randconfig-2003-20261216    gcc-15.3.0
riscv           randconfig-2003-20261217    gcc-8.5.0
riscv           randconfig-2004-20261215    clang-24
riscv           randconfig-2004-20261216    gcc-15.3.0
riscv           randconfig-2004-20261217    gcc-8.5.0
riscv           randconfig-2005-20261215    clang-24
riscv           randconfig-2005-20261216    gcc-15.3.0
riscv           randconfig-2005-20261217    gcc-8.5.0
riscv           randconfig-2006-20261215    gcc-8.5.0
riscv           randconfig-2006-20261216    gcc-8.5.0
riscv           randconfig-2007-20261215    gcc-8.5.0
riscv           randconfig-2007-20261216    gcc-8.5.0
riscv           randconfig-2200-20261215    gcc-12.5.0 smatch
riscv           randconfig-2200-20261216    gcc-8.5.0  smatch
riscv           randconfig-2200-20261217    clang-21   smatch
riscv          randconfig-r2100-20261215    clang-19   cocci
riscv          randconfig-r2102-20261215    gcc-8.5.0  cocci
riscv          randconfig-r2104-20261215    clang-19   cocci
riscv          randconfig-r2105-20261215    clang-17   cocci
riscv          randconfig-r2106-20261215    gcc-15.3.0 cocci
riscv          randconfig-r2107-20261215    clang-24   cocci
riscv          randconfig-r2108-20261215    clang-24   cocci
riscv          randconfig-r2109-20261215    clang-17   cocci
riscv          randconfig-r2302-20261215    gcc-12.5.0 sparse
riscv          randconfig-r2303-20261215    gcc-14.4.0 sparse
riscv          randconfig-r2305-20261215    gcc-10.5.0 sparse
riscv          randconfig-r2305-20261216    clang-24   sparse
s390                     debug_defconfig    gcc-16.2.0
s390                           defconfig    gcc-16.2.0
s390            randconfig-2000-20261215    gcc-10.5.0
s390            randconfig-2000-20261216    clang-20
s390            randconfig-2000-20261217    gcc-8.5.0
s390            randconfig-2001-20261215    gcc-10.5.0
s390            randconfig-2001-20261216    clang-20
s390            randconfig-2001-20261217    gcc-8.5.0
s390            randconfig-2002-20261215    gcc-10.5.0
s390            randconfig-2002-20261216    clang-20
s390            randconfig-2002-20261217    gcc-8.5.0
s390            randconfig-2003-20261215    gcc-10.5.0
s390            randconfig-2003-20261216    clang-20
s390            randconfig-2003-20261217    gcc-8.5.0
s390            randconfig-2004-20261215    gcc-10.5.0
s390            randconfig-2004-20261216    clang-20
s390            randconfig-2004-20261217    gcc-8.5.0
s390            randconfig-2005-20261215    gcc-10.5.0
s390            randconfig-2005-20261216    clang-20
s390            randconfig-2005-20261217    gcc-8.5.0
s390            randconfig-2006-20261215    gcc-8.5.0
s390            randconfig-2006-20261216    gcc-8.5.0
s390            randconfig-2007-20261215    gcc-8.5.0
s390            randconfig-2007-20261216    gcc-8.5.0
s390            randconfig-2200-20261215    gcc-8.5.0  smatch
s390            randconfig-2200-20261216    gcc-11.5.0 smatch
s390           randconfig-r2102-20261215    clang-24   cocci
s390           randconfig-r2103-20261215    gcc-8.5.0  cocci
s390           randconfig-r2109-20261216    gcc-13.5.0 cocci
s390           randconfig-r2111-20261215    gcc-10.5.0 cocci
s390           randconfig-r2111-20261215    gcc-8.5.0  cocci
s390           randconfig-r2301-20261215    gcc-14.4.0 sparse
s390           randconfig-r2308-20261215    clang-23   sparse
s390           randconfig-r2310-20261215    clang-23   sparse
sh                    ap325rxa_defconfig    gcc-16.2.0
sh                    apsh4a3a_defconfig    clang-24
sh                             defconfig    gcc-14
sh                     kfr2r09_defconfig    clang-17
sh                     lboxre2_defconfig    gcc-16.2.0
sh                magicpanelr2_defconfig    gcc-16.2.0
sh                       migor_defconfig    clang-21
sh                     r7785rp_defconfig    clang-17
sh                     r7785rp_defconfig    gcc-16.2.0
sh              randconfig-2000-20261215    gcc-15.3.0
sh              randconfig-2000-20261216    gcc-16.2.0
sh              randconfig-2001-20261215    gcc-15.3.0
sh              randconfig-2001-20261216    gcc-16.2.0
sh              randconfig-2002-20261215    gcc-15.3.0
sh              randconfig-2002-20261216    gcc-16.2.0
sh              randconfig-2003-20261215    gcc-15.3.0
sh              randconfig-2003-20261216    gcc-16.2.0
sh              randconfig-2004-20261215    gcc-15.3.0
sh              randconfig-2004-20261216    gcc-16.2.0
sh              randconfig-2005-20261215    gcc-15.3.0
sh              randconfig-2005-20261216    gcc-16.2.0
sh              randconfig-2006-20261215    gcc-8.5.0
sh              randconfig-2006-20261216    gcc-8.5.0
sh              randconfig-2007-20261215    gcc-8.5.0
sh              randconfig-2007-20261216    gcc-8.5.0
sh              randconfig-2200-20261215    gcc-13.5.0 smatch
sh              randconfig-2200-20261216    gcc-10.5.0 smatch
sh             randconfig-r2101-20261216    gcc-12     cocci
sh             randconfig-r2106-20261215    gcc-16.2.0 cocci
sh             randconfig-r2108-20261216    gcc-11.5.0 cocci
sh             randconfig-r2108-20261217    gcc-16.2.0 cocci
sh             randconfig-r2301-20261215    clang-23   sparse
sh             randconfig-r2301-20261215    gcc-13     sparse
sh             randconfig-r2301-20261215    gcc-8.5.0  sparse
sh             randconfig-r2304-20261215    clang-23   sparse
sh             randconfig-r2311-20261215    clang-23   sparse
sh                     rsk7203_defconfig    gcc-16.2.0
sh                     rsk7264_defconfig    clang-24
sh              rts7751r2dplus_defconfig    clang-21
sh                      se7722_defconfig    gcc-16.2.0
sh                      se7751_defconfig    clang-21
sh                   sh7757lcr_defconfig    gcc-16.2.0
sh             sh7785lcr_32bit_defconfig    clang-24
sh                       titan_defconfig    clang-24
sh                         ul2_defconfig    clang-17
sparc                          defconfig    gcc-16.2.0
sparc           randconfig-2000-20261215    clang-21
sparc           randconfig-2000-20261216    clang-24
sparc           randconfig-2000-20261217    clang-24
sparc           randconfig-2001-20261215    clang-21
sparc           randconfig-2001-20261216    clang-24
sparc           randconfig-2001-20261217    clang-24
sparc           randconfig-2002-20261215    gcc-14
sparc           randconfig-2002-20261216    clang-24
sparc           randconfig-2002-20261217    gcc-14
sparc           randconfig-2003-20261215    gcc-14
sparc           randconfig-2003-20261216    clang-24
sparc           randconfig-2003-20261217    gcc-14
sparc           randconfig-2200-20261215    gcc-8.5.0  smatch
sparc           randconfig-2200-20261216    gcc-16.2.0 smatch
sparc           randconfig-2200-20261217    gcc-11.5.0 smatch
sparc          randconfig-r2100-20261215    clang-17   cocci
sparc          randconfig-r2100-20261215    gcc-11.5.0 cocci
sparc          randconfig-r2102-20261216    gcc-13.5.0 cocci
sparc          randconfig-r2106-20261215    clang-24   cocci
sparc          randconfig-r2109-20261215    clang-24   cocci
sparc          randconfig-r2110-20261215    clang-24   cocci
sparc          randconfig-r2302-20261215    clang-23   sparse
sparc          randconfig-r2310-20261215    gcc-16.2.0 sparse
sparc64                        defconfig    gcc-14
sparc64         randconfig-2000-20261215    clang-21
sparc64         randconfig-2000-20261216    clang-24
sparc64         randconfig-2000-20261217    clang-24
sparc64         randconfig-2001-20261215    clang-21
sparc64         randconfig-2001-20261216    clang-24
sparc64         randconfig-2001-20261217    clang-24
sparc64         randconfig-2002-20261215    gcc-14
sparc64         randconfig-2002-20261216    clang-24
sparc64         randconfig-2002-20261217    gcc-14
sparc64         randconfig-2003-20261215    gcc-14
sparc64         randconfig-2003-20261216    clang-24
sparc64         randconfig-2003-20261217    gcc-14
sparc64         randconfig-2200-20261215    gcc-16.2.0 smatch
sparc64         randconfig-2200-20261216    gcc-15.3.0 smatch
sparc64        randconfig-r2102-20261215    clang-24   cocci
sparc64        randconfig-r2102-20261215    gcc-13     cocci
sparc64        randconfig-r2104-20261215    clang-24   cocci
sparc64        randconfig-r2105-20261215    gcc-16.2.0 cocci
sparc64        randconfig-r2107-20261215    gcc-15.3.0 cocci
sparc64        randconfig-r2107-20261216    clang-24   cocci
sparc64        randconfig-r2110-20261215    gcc-9.5.0  cocci
sparc64        randconfig-r2111-20261216    gcc-10.5.0 cocci
sparc64        randconfig-r2300-20261215    gcc-8.5.0  sparse
sparc64        randconfig-r2304-20261215    gcc-12.5.0 sparse
sparc64        randconfig-r2304-20261216    clang-24   sparse
sparc64        randconfig-r2305-20261216    clang-24   sparse
sparc64        randconfig-r2310-20261215    gcc-10.5.0 sparse
sparc64        randconfig-r2310-20261215    gcc-15.3.0 sparse
sparc64        randconfig-r2310-20261215    gcc-16.2.0 sparse
um                             defconfig    gcc-14
um                        i386_defconfig    gcc-14
um              randconfig-2000-20261215    clang-21
um              randconfig-2000-20261216    clang-24
um              randconfig-2000-20261217    clang-24
um              randconfig-2001-20261215    clang-21
um              randconfig-2001-20261216    clang-24
um              randconfig-2001-20261217    clang-24
um              randconfig-2002-20261215    gcc-14
um              randconfig-2002-20261216    clang-24
um              randconfig-2002-20261217    gcc-14
um              randconfig-2003-20261215    gcc-14
um              randconfig-2003-20261216    clang-24
um              randconfig-2003-20261217    gcc-14
um              randconfig-2200-20261215    gcc-14     smatch
um              randconfig-2200-20261216    clang-24   smatch
um              randconfig-2200-20261217    gcc-14     smatch
um             randconfig-r2100-20261215    clang-24   cocci
um             randconfig-r2103-20261216    gcc-13.5.0 cocci
um             randconfig-r2104-20261215    gcc-16.2.0 cocci
um             randconfig-r2104-20261215    gcc-8.5.0  cocci
um             randconfig-r2105-20261215    gcc-13     cocci
um             randconfig-r2107-20261216    gcc-10.5.0 cocci
um             randconfig-r2107-20261217    gcc-16.2.0 cocci
um             randconfig-r2108-20261215    clang-19   cocci
um             randconfig-r2302-20261216    gcc-11.5.0 sparse
um             randconfig-r2305-20261215    clang-21   sparse
um             randconfig-r2308-20261215    clang-23   sparse
um             randconfig-r2308-20261215    gcc-10.5.0 sparse
um                      x86_64_defconfig    gcc-14
x86_64                         defconfig    gcc-14
x86_64                             kexec    clang-23
x86_64          randconfig-2000-20261215    gcc-14
x86_64          randconfig-2000-20261216    gcc-14
x86_64          randconfig-2001-20261215    gcc-14
x86_64          randconfig-2001-20261216    gcc-14
x86_64          randconfig-2002-20261215    gcc-14
x86_64          randconfig-2002-20261216    gcc-14
x86_64          randconfig-2003-20261215    gcc-14
x86_64          randconfig-2003-20261216    gcc-14
x86_64          randconfig-2004-20261215    gcc-14
x86_64          randconfig-2004-20261216    gcc-14
x86_64          randconfig-2005-20261215    gcc-14
x86_64          randconfig-2005-20261216    gcc-14
x86_64          randconfig-2006-20261215    gcc-14
x86_64          randconfig-2006-20261216    clang-23
x86_64          randconfig-2007-20261215    gcc-14
x86_64          randconfig-2007-20261216    clang-23
x86_64          randconfig-2008-20261215    gcc-14
x86_64          randconfig-2008-20261216    clang-23
x86_64          randconfig-2009-20261215    gcc-14
x86_64          randconfig-2009-20261216    clang-23
x86_64          randconfig-2010-20261215    gcc-14
x86_64          randconfig-2010-20261216    clang-23
x86_64          randconfig-2011-20261215    gcc-14
x86_64          randconfig-2011-20261216    clang-23
x86_64          randconfig-2100-20261215    gcc-14     cocci
x86_64          randconfig-2100-20261216    gcc-13     cocci
x86_64          randconfig-2101-20261215    gcc-14     cocci
x86_64          randconfig-2101-20261216    gcc-13     cocci
x86_64          randconfig-2102-20261215    gcc-14     cocci
x86_64          randconfig-2102-20261216    gcc-13     cocci
x86_64          randconfig-2103-20261215    gcc-14     cocci
x86_64          randconfig-2103-20261216    gcc-13     cocci
x86_64          randconfig-2104-20261215    gcc-14     cocci
x86_64          randconfig-2104-20261216    gcc-13     cocci
x86_64          randconfig-2105-20261215    gcc-14     cocci
x86_64          randconfig-2105-20261216    gcc-13     cocci
x86_64          randconfig-2200-20261215    clang-23   smatch
x86_64          randconfig-2200-20261216    clang-23   smatch
x86_64          randconfig-2300-20261215    clang-23   sparse
x86_64          randconfig-2300-20261216    gcc-14     sparse
x86_64          randconfig-2301-20261215    clang-23   sparse
x86_64          randconfig-2301-20261216    gcc-14     sparse
x86_64          randconfig-2302-20261215    clang-23   sparse
x86_64          randconfig-2302-20261216    gcc-14     sparse
x86_64         randconfig-r2101-20261215    gcc-8.5.0  cocci
x86_64         randconfig-r2102-20261216    gcc-16.2.0 cocci
x86_64         randconfig-r2103-20261215    gcc-16.2.0 cocci
x86_64         randconfig-r2104-20261215    clang-17   cocci
x86_64         randconfig-r2105-20261215    clang-19   cocci
x86_64         randconfig-r2105-20261216    gcc-13.5.0 cocci
x86_64         randconfig-r2111-20261217    gcc-16.2.0 cocci
x86_64         randconfig-r2302-20261215    clang-23   sparse
x86_64         randconfig-r2304-20261215    gcc-13     sparse
x86_64         randconfig-r2307-20261215    clang-23   sparse
x86_64         randconfig-r2307-20261215    gcc-10.5.0 sparse
x86_64         randconfig-r2309-20261215    gcc-10.5.0 sparse
x86_64         randconfig-r2310-20261216    gcc-15.3.0 sparse
x86_64         randconfig-r2311-20261215    gcc-10.5.0 sparse
x86_64         randconfig-r2311-20261215    gcc-15.3.0 sparse
x86_64                          rhel-9.4    clang-23
x86_64                      rhel-9.4-bpf    clang-23
x86_64                     rhel-9.4-func    clang-23
x86_64               rhel-9.4-kselftests    clang-23
x86_64                    rhel-9.4-kunit    clang-23
x86_64                      rhel-9.4-ltp    clang-23
x86_64                     rhel-9.4-rust    clang-23
xtensa             cadence_csp_defconfig    clang-22
xtensa             cadence_csp_defconfig    clang-24
xtensa                  common_defconfig    gcc-16.2.0
xtensa                     iss_defconfig    gcc-16.2.0
xtensa          randconfig-2000-20261215    gcc-15.3.0
xtensa          randconfig-2000-20261216    gcc-12.5.0
xtensa          randconfig-2001-20261215    gcc-15.3.0
xtensa          randconfig-2001-20261216    gcc-12.5.0
xtensa          randconfig-2002-20261215    gcc-14
xtensa          randconfig-2002-20261216    clang-24
xtensa          randconfig-2002-20261217    gcc-14
xtensa          randconfig-2003-20261215    gcc-14
xtensa          randconfig-2003-20261216    clang-24
xtensa          randconfig-2003-20261217    gcc-14
xtensa          randconfig-2200-20261215    gcc-11.5.0 smatch
xtensa          randconfig-2200-20261216    gcc-16.2.0 smatch
xtensa         randconfig-r2100-20261215    gcc-13     cocci
xtensa         randconfig-r2102-20261215    gcc-16.2.0 cocci
xtensa         randconfig-r2103-20261215    gcc-11.5.0 cocci
xtensa         randconfig-r2104-20261215    clang-24   cocci
xtensa         randconfig-r2104-20261216    gcc-12     cocci
xtensa         randconfig-r2108-20261215    gcc-10.5.0 cocci
xtensa         randconfig-r2110-20261215    gcc-15.3.0 cocci
xtensa         randconfig-r2300-20261215    clang-23   sparse
xtensa         randconfig-r2305-20261215    gcc-12.5.0 sparse
xtensa         randconfig-r2305-20261215    gcc-13.5.0 sparse
xtensa         randconfig-r2307-20261215    clang-24   sparse
xtensa         randconfig-r2307-20261215    gcc-15.3.0 sparse
xtensa         randconfig-r2308-20261215    gcc-8.5.0  sparse
xtensa         randconfig-r2308-20261216    gcc-8.5.0  sparse
xtensa         randconfig-r2311-20261215    gcc-16.2.0 sparse

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
