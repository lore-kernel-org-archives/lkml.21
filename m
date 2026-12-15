Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797371001;
	b=hLJ6BXmKCl3UvhQwGCaaoit4b4aDFB8Z++bBywBWZo601Lz/wwN0KbVLXZNXnaDrverc
	 KN34o6t00SA1JqEdBINuXxNzGLIYmvnivzHNy9e5rrx20WoVyRWBzaL+19xyD5STWYkYj
	 JIudhM5FwowCWW1F6UT7KuVpF90u+iqKygqkKL4HITlqUPVjJAgIYY+H6nkLT6/14gb7k
	 YpGhykSkfiuP0dpZdU5n1z1rT0QDmRWwAw7lULgLC0MjcTQKS9fVNbLzTFOWPUO7OlFaG
	 9P1GUT/1NcE5s8AapkO38MA3ZRCVN9v/vi8XrQg8quvba8rxNq0hcP2nz/SHqLaCGPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797371001;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OtyG2tWZ0fmzMJIBGgHmi1UDzYbo5vgGj8vvbVkz9G8=;
	b=taaohHmvIe9sNB/IWm2UXTHuFNnEvysIwU0ZtgeSmX7M3PkA6mWzvYSk20ilbWUFrCUn
	 kf1FCC9EUmjn5A172GMxty3uN/9t1sctjrt1Y7YxUViuHadydl7l/LOO5LSG8EQblZiSJ
	 z8cssGuej6LxJoLr//mctFboXsTAGGZQ7zW//5nD7M2WhMOIMw2fgQqg+8Kski0mvUqo/
	 B+joPdUfDIzgsfg3KddkO5AhGLlMFHEAfg1vYUJtlLAhyngk5P4CpekEDwrrcEaFWd3UJ
	 4s5jnIv17rR09C9MfjmAsOKMaMvrN9Z3hTlIc+V5IpcaU+1qXPqMZr8WObMeQ1UzpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=esypcdin;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C9C606A334
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C9C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=esypcdin
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797371000; x=1828907000;
  h=date:from:to:cc:subject:message-id;
  bh=OtyG2tWZ0fmzMJIBGgHmi1UDzYbo5vgGj8vvbVkz9G8=;
  b=esypcdinMpjV3PYErdDbaUQQRqBqarwUdDPEUHVd+cb95Ifc5e+FBEIy
   U7U2AYWNpbZgMHf6TmFisTgvHB/3RuHMROTKIITJdnjV1u/9esr6OZuAs
   ZtomH0l+8gbhM6DrTyJ71Jy1Wc6KKRg+Rp+kIk+pLWbykPOzde+aEaAgU
   5u5INAUv+oqI3KIwqGLJnIu1P2jz003rbcLs1ME9OoTeG6qEr8E15/eWB
   byarUfHqiCi03U2e3iPygNT+8bxb6TqvWk9ALRvlUcuyoQye5+59v2ccj
   fNG6Dt2eB9hLI4ymdq/6Tp3tqvOZ6aU0o0lzZGoDlSqLCvDqKVh8DAkjs
   Q==;
X-CSE-ConnectionGUID: Zw0JBdJ5TzqBw1JbNY9qmg==
X-CSE-MsgGUID: FfBf/64MTWyIaA4wo4oBcQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6349047"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6349047"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 13:43:20 -0800
X-CSE-ConnectionGUID: VJLeHM1tR2mGTp8dBNtTJg==
X-CSE-MsgGUID: GH2QRZmJTmy4wPrl+vUI7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17300140"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 15 Dec 2026 13:43:19 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdaIl-000000003Q9-3CK0;
	Tue, 15 Dec 2026 21:43:15 +0000
Date: Tue, 15 Dec 2026 22:43:05 +0100
From: kernel test robot <lkp@intel.com>
To: Raju Rangoju <Raju.Rangoju@amd.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jakub Kicinski <kuba@kernel.org>
Subject: ld.lld: error: unknown argument '--ppc476-workaround'
Message-ID: <20261215223617.dqsOV47Z-lkp@intel.com>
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
head:   9e74372f2d5d53703018ea93805f0f3315399193
commit: ee9241524b4682a34ed4b66d8c68c33304810b93 amd-xgbe: do not select NET_SELFTESTS when INET is disabled
date:   10 months ago
config: powerpc-randconfig-r2302-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215223617.dqsOV47Z-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215223617.dqsOV47Z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ee9241524b46 ("amd-xgbe: do not select NET_SELFTESTS when INET is disabled")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215223617.dqsOV47Z-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: unknown argument '--ppc476-workaround'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
