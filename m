Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798754725;
	b=sn7UORD2z3VQj3JSjVuqyZRII3kCfgdFh6HOniQRj8c8Ci0TI3RsWnho2O7C4ipYFmbW
	 73KffmcXJkIW7M8xcSX/2VwFEz+IMitwgnudUGDh0fuX/8XAIsfTdtH10/LW7vqZFgkOX
	 HNVmDBW8GdQmlSs6a+F24DpSKAZTTbi9eOUkT+loncI0BvosLLrP7Hy9/D7aLz9gCldGz
	 4bYaV06wUviyfClkOPcUMqeQjcIc8QelN8fDrNNZ/nOoeX2W8Ifc8HZ6zHa3+kVyOZj2q
	 NQdgTLRECGlfJXh6+fuFDmkt3LE6Pdvxg26HlhNGH/1Wn4J0nzK+s0kQTDLhcXUq99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798754725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=uTieUNQv1rkezW26NcWXyWh+6m/h2rgD3iuLFQfwfRc=;
	b=KuHDXWGX/0h3Yyzq4bMn0u/Oc/7iGHHTOLTrOd7WmEnWvJ1hMEhdNgpAdKq2ph2ume/r
	 23e6Y76GcbA1peM2b2GTGQ5KgOdpDxKOWnuFNBdDlAexePxxMcFeACBvY4V2Cc5oWTH8v
	 mkObktfnSN46d0LnjcL7DCUSR2SnMY8BGXQrZxfZ0Ecvex2zYOY6nJwPz/7a0ygo/G4ET
	 9rIbY7BaJnE/CGucllfty9tR+7xi7w2wvaDEdjjWhDVW+AX5nNqIgW1xcf1GN06voN02A
	 uXQ6LMZES9p95iZbZ5BhxUbuwI4KNZg13PheXxiWqo6kAQpz3+PKhVsAANpKjsiuxEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DyJ5N6Wg;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6412606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 22:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6412606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DyJ5N6Wg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798754725; x=1830290725;
  h=date:from:to:cc:subject:message-id;
  bh=uTieUNQv1rkezW26NcWXyWh+6m/h2rgD3iuLFQfwfRc=;
  b=DyJ5N6WghrAEJoVB7YM9tIhbGVai9+0WgZdNfunPBLsIhuatUUmDUl+Q
   j2yZyg099ocQ7HTwpBl8M2m1BrpTXHjt6blPxDv+IukWbHW4JMkTR0dNM
   NKb44byiwY3w9lXSI2VIXLot8gmcC9a2UDHGcVk3Jhz5rj7U0ozQ5qEDv
   0Ddd50bc3RX1CNgorgZnei3JNuGzFBfo8PrNczan/Lel9pe9+ZXc0/uM1
   xycDaQi7sdvK1DfQTDZBj37oCiv3gEBoOGN/Q4R7v+DW/VgO5s1pRyODp
   I3RyVybcvOEvA2I/fFUolRbsN0L+qk1yTr91jEj/FknrYksJ+nLUx20Jt
   Q==;
X-CSE-ConnectionGUID: Vr0PovKwSUG3MzRuBt96Kg==
X-CSE-MsgGUID: jaEKryYYTuancf8sxtMU9w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7554095"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7554095"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 14:05:24 -0800
X-CSE-ConnectionGUID: I4LuzXKUQ+y8L/8q2j2h7A==
X-CSE-MsgGUID: j0JVgLNKQhCy5V5qc4pImw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="18150065"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 31 Dec 2026 14:05:22 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjOGu-000000000d5-2uo6;
	Thu, 31 Dec 2026 22:05:20 +0000
Date: Thu, 31 Dec 2026 23:04:48 +0100
From: kernel test robot <lkp@intel.com>
To: "Maciej W. Rozycki" <macro@orcam.me.uk>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 David Laight <david.laight.linux@gmail.com.>
Subject: arch/mips/lib/multi3.c:33:17: warning: no previous prototype
 for '__multi3'
Message-ID: <20261231230102.yaRzMzNX-lkp@intel.com>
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
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: ec8bf18814915460d9c617b556bf024efef26613 MIPS: Fix the GCC version check for `__multi3' workaround
date:   9 months ago
config: mips-randconfig-r2109-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231230102.yaRzMzNX-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 8.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231230102.yaRzMzNX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ec8bf1881491 ("MIPS: Fix the GCC version check for `__multi3' workaround")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231230102.yaRzMzNX-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/mips/lib/multi3.c:33:17: warning: no previous prototype for '__multi3' [-Wmissing-prototypes]
    ti_type notrace __multi3(ti_type a, ti_type b)
                    ^~~~~~~~


vim +/__multi3 +33 arch/mips/lib/multi3.c

ebabcf17bcd7ce James Hogan 2017-12-07  31  
ebabcf17bcd7ce James Hogan 2017-12-07  32  /* multiply 128-bit values, low 128-bits returned */
ebabcf17bcd7ce James Hogan 2017-12-07 @33  ti_type notrace __multi3(ti_type a, ti_type b)
ebabcf17bcd7ce James Hogan 2017-12-07  34  {
ebabcf17bcd7ce James Hogan 2017-12-07  35  	TWunion res, aa, bb;
ebabcf17bcd7ce James Hogan 2017-12-07  36  
ebabcf17bcd7ce James Hogan 2017-12-07  37  	aa.ti = a;
ebabcf17bcd7ce James Hogan 2017-12-07  38  	bb.ti = b;
ebabcf17bcd7ce James Hogan 2017-12-07  39  
ebabcf17bcd7ce James Hogan 2017-12-07  40  	/*
ebabcf17bcd7ce James Hogan 2017-12-07  41  	 * a * b =           (a.lo * b.lo)
ebabcf17bcd7ce James Hogan 2017-12-07  42  	 *         + 2^64  * (a.hi * b.lo + a.lo * b.hi)
ebabcf17bcd7ce James Hogan 2017-12-07  43  	 *        [+ 2^128 * (a.hi * b.hi)]
ebabcf17bcd7ce James Hogan 2017-12-07  44  	 */
ebabcf17bcd7ce James Hogan 2017-12-07  45  	res.s.low = dmulu(aa.s.low, bb.s.low);
ebabcf17bcd7ce James Hogan 2017-12-07  46  	res.s.high = dmuhu(aa.s.low, bb.s.low);
ebabcf17bcd7ce James Hogan 2017-12-07  47  	res.s.high += dmulu(aa.s.high, bb.s.low);
ebabcf17bcd7ce James Hogan 2017-12-07  48  	res.s.high += dmulu(aa.s.low, bb.s.high);
ebabcf17bcd7ce James Hogan 2017-12-07  49  
ebabcf17bcd7ce James Hogan 2017-12-07  50  	return res.ti;
ebabcf17bcd7ce James Hogan 2017-12-07  51  }
ebabcf17bcd7ce James Hogan 2017-12-07  52  EXPORT_SYMBOL(__multi3);
ebabcf17bcd7ce James Hogan 2017-12-07  53  

:::::: The code at line 33 was first introduced by commit
:::::: ebabcf17bcd7ce968b1631ebe08236275698f39b MIPS: Implement __multi3 for GCC7 MIPS64r6 builds

:::::: TO: James Hogan <jhogan@kernel.org>
:::::: CC: Ralf Baechle <ralf@linux-mips.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
