Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752864;
	b=sdYW5dcttuHaNdnyljKz9uHMkyLZdqyGtHgk5xYTXwoELrnkjxeIOs7PIAyn+rSEnCpN
	 jIo2+fXUZamGLTxUTcIAqTTdUu3Qi9SgXJ3Io4/qxJkWLDX/badlO+9E/ZFMZIKNfLf9S
	 GOEaznIt8A5y4z5qnOGNr0mhXVYG6brPyoTbI75vEmdIZ+S6Erixq9WefCIP/4KXI0iWH
	 tc7w1pSWgZzAVnGcg+L++C9rloG2z1a/Yr7rYrAC8OL56DZFKXp3pppVBKxhuWJWDpT1B
	 pb25BNP4J/mnjS0zxWQiMasJAxroEVn1P0wQWXUI5pmr4AItstJHn29Va+Q4ZOX+jOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752864;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=wgOGl6fbGYvJB4W/xkjkb2W3vbzmp4Adyn2qxHBO6Us=;
	b=ycTFvzL3BQo+7hEOF9UtHNnbxQCTjEMCcNF2TblLH7sdmwX5bbCn32o9sI7OTzLPLFRh
	 L1T3c79uSPZKm4UeK3NZXp4bMv1/EAY1QSni+jBfqyCIJMwNW06CVRsPTlXloF8QkxD0A
	 xPGo7msgjf/ierRKP9LNXsLOaBsXVqF9OnRjHI5nz6li7DnlWM6NawJBy5lkmcv8aAqUn
	 enSHRnpuhu3yolnOORLkxUHZP4f9t/TYaPfs4cH8ma36tYtLi7aoOLjJO7oDx4xWDKxDT
	 u5xK3nHqvPTOpNYV7oOCJcz5zPoorBsLWNPAfvTMm25dS0/EF/g6WeXmXqwfmSBY8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eq8Mt8VG;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC09606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 21:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC09606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eq8Mt8VG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798752864; x=1830288864;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=wgOGl6fbGYvJB4W/xkjkb2W3vbzmp4Adyn2qxHBO6Us=;
  b=eq8Mt8VGoDwonc4dDa2PSDILW4AYT91Qg74jFClNcTJcnkXGiDDmHwY2
   t0BELLix9pcsvKPKtm4AlgjhzfaoZsY3I3AaF9V+14Kai9/2jpUf4sN3y
   Lrmn05m6MmbrrFC48YFyrM3oWOm73r8iFAKvlKb/1+XqpTnun6t1mmAQt
   oTsC+Xb5uV3GrFKr3NZZXTEie6E+emtqXG1WdFQP9wCabPKlEFvrv8QFr
   Cc95FCNz1sSoIB93JALUQjhFyhZv+g7pKsygQFl7VA2S6kF7PkNB9Jul4
   25WNymb/aZyrZNxraDLjasjXQQnDjOvfwAFEwH1el+a2W/oWcqwFKOXxM
   A==;
X-CSE-ConnectionGUID: PMifMCKhRSmib3A2vYR28Q==
X-CSE-MsgGUID: 09qy9hHsS+G5tsQP9Zxr6A==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7610681"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7610681"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 13:34:23 -0800
X-CSE-ConnectionGUID: co4WihmtTfSHTzXCl4073Q==
X-CSE-MsgGUID: ZsflmTIST76jM3R65pJMnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20814562"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 31 Dec 2026 13:34:21 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjNms-000000000cR-3yVJ;
	Thu, 31 Dec 2026 21:34:18 +0000
Date: Thu, 31 Dec 2026 22:33:37 +0100
From: kernel test robot <lkp@intel.com>
To: Oleg Keri <okerixx@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Subject: 
 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c:74:1-20:
 slim7x11_ec_command() asserts &ec->lock is held but lacks
 __must_hold(&ec->lock) or __must_hold_shared(&ec->lock)
Message-ID: <20261231223132.H9vkHgG0-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   60033c8dd82da88b3dc7bfdd0895dfcea7017078
commit: f6f1e70a9d241d523a8f1f95b0869a25338c9aca platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver
date:   3 months ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231223132.H9vkHgG0-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f6f1e70a9d24 ("platform/arm64: add Lenovo Yoga Slim 7x Gen 11 EC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231223132.H9vkHgG0-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c:74:1-20: slim7x11_ec_command() asserts &ec->lock is held but lacks __must_hold(&ec->lock) or __must_hold_shared(&ec->lock)

vim +74 drivers/platform/arm64/lenovo-yoga-slim7x-gen11-ec.c

    67	
    68	static int slim7x11_ec_command(struct slim7x11_ec *ec, u8 cmd, u8 arg0, u8 arg1,
    69				       u8 resp[SLIM7X11_EC_RESP_LEN])
    70	{
    71		u8 req[SLIM7X11_EC_REQ_LEN] = { cmd, arg0, arg1 };
    72		int ret;
    73	
  > 74		lockdep_assert_held(&ec->lock);
    75	
    76		ret = i2c_smbus_write_i2c_block_data(ec->client, SLIM7X11_EC_BLOCK_WRITE, sizeof(req), req);
    77		if (ret < 0)
    78			return ret;
    79	
    80		usleep_range(2000, 3000);
    81	
    82		ret = i2c_smbus_read_i2c_block_data(ec->client, SLIM7X11_EC_BLOCK_READ,
    83						    SLIM7X11_EC_RESP_LEN, resp);
    84		if (ret < 0)
    85			return ret;
    86		if (ret != SLIM7X11_EC_RESP_LEN)
    87			return -EIO;
    88	
    89		return 0;
    90	}
    91	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
