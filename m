Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796796725;
	b=LDwzu+cva17zJbLmt1D9Mn/WCnSNDtnQglGIxN3B8zFM7L3cXlCTD7VVyu3huSevATIW
	 NzC8uZbtRoHhmKbkBTZk0PM8GkobR2nOGXVKlj1OGa9zIkvcZI1HiEKKGfSkwy8YIuSnW
	 5im7ZsMQ38MSP7XDK73mS3K7Shn02tbXO525dVdlyHBgj4s5ySjp6CwEeuWhNk5p28LgP
	 11y++3wKCB3rP5qy2WiAEa5znWe9GyWdw08yc/b+uCkhizJ/aBoUfZDabasCZmuUH8z1Q
	 cQuXAE7trb5Or4wlCrzdApvj5Q0oqvHPHrNAXD0ZoU5YFWI6UVFsrDm61/cp4Km5xwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796796725;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=sAEfZUOC2JXU+I/QDMwuGgjEJ31Iv5vTvvAT9U0CEpg=;
	b=JCH6E0Bx1LCvvhBpZ7VXuUFy16nAuSjtqy13USXSo6lutm2pgdT4GJbY7nZc+gH0AjhU
	 i6xC+s2y0SRg3JLUbsq+qL5D0Jb7wAbgmuNdiVcxBIGS0U0fWNya6Mpf9XW1k1YX4yG5k
	 o+bhj+X1vvDZ5TdztKrbFw2pGg9fSosyRtquVdA2D8AaJL1f4oqQHDm6FKF3wqVWGsJ0l
	 4u4/unYd2wJRG6JdM6aiNnfLIz9UH9ktbSRNyDswN8jbQt97mSERsykJ/64WszMCtOIG8
	 qrlpKg5jx4v02mvIn/aBUAXHL15X0QvqjSjmBMTQLBEhQPGtP/MpOmAyCi6s4O2jaoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gySOQCkz;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC327606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC327606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gySOQCkz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796796726; x=1828332726;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=sAEfZUOC2JXU+I/QDMwuGgjEJ31Iv5vTvvAT9U0CEpg=;
  b=gySOQCkz/CGg9Kl2np5BxY3AxFNWLMRZjfiqau/0USvWq1tJ9gnBfHAE
   NPbxSh/l48nwn+a9lrOu3zHmDj+AYfhJJ/OEvefO4NmZNwWp3rvB21I4y
   NoZXy+snbPWxqHZ+4KdxfQLZ4PYJUD2sYrh0v3u7/6AxUwBgN8WciaTte
   MZ3grrIRwgoGDE7/S3hxY7jbIoFvNDW86NvmN4Ss6ArI9QKGF4/03up6q
   nqaOfmTwq2LU5cBN2SBSKVKrEBktlPBuWgpoIT+ZM4DP5jI5rsfCmg0kM
   hZZ1j68cWvs4CRqlZaYDKIiEJC6ojTcMFZgXDZtW52s7Slb43ERCFy1OW
   A==;
X-CSE-ConnectionGUID: VH6ZKzgYTZqgBd01obaR4w==
X-CSE-MsgGUID: uaDPiD4OQhCpRaHwxMYtog==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5695285"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5695285"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 22:12:05 -0800
X-CSE-ConnectionGUID: NHZXK5cST/CTz2GvNssWRw==
X-CSE-MsgGUID: lclvVfRRRDm+KAsfY26VRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15195134"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 22:12:03 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbAuG-0000000025P-2dw4;
	Wed, 09 Dec 2026 06:12:00 +0000
Date: Wed, 09 Dec 2026 14:11:05 +0800
From: kernel test robot <lkp@intel.com>
To: Armin Wolf <W_Armin@gmx.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Ilpo =?utf-8?Q?J=C3=A4rvinen"?= <ilpo.jarvinen@linux.intel.com>
Subject: dell-wmi-privacy.c:undefined reference to
 `devm_led_classdev_register_ext'
Message-ID: <20261209140907.TmmboDVr-lkp@intel.com>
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
head:   36727e33dc6a7655d52370afb22696a0b418d70c
commit: ca9338dbc64759b30741b12017c050b33c94dfa2 platform/x86: dell-privacy: Fix race condition
date:   5 months ago
config: i386-buildonly-randconfig-1003-20261208 (https://download.01.org/0day-ci/archive/20261209/20261209140907.TmmboDVr-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209140907.TmmboDVr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ca9338dbc647 ("platform/x86: dell-privacy: Fix race condition")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261209140907.TmmboDVr-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld: drivers/platform/x86/dell/dell-wmi-privacy.o: in function `dell_privacy_wmi_probe':
>> dell-wmi-privacy.c:(.text+0x5a8): undefined reference to `devm_led_classdev_register_ext'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
