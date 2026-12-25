Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167323;
	b=xD45gGxN6/tI+4xwpQWz8AmoTTY9rknrjuYnqvDTUL6KoPRD7Kd9CRSQRXgz79ESTWyB
	 GFkVHmTpFw9GEBDHGQa6EKz8nHuV8dRTERuaHy+eluF7wQUVUJwMt/tMejYGsSrucZV5G
	 IefklBpDkjjvKuGdLZS4NcljNyUm0agLRs5v/D2VacX/Xv8xI9dStkL6KVh+bdB+DIaEt
	 UFv0Lh27gCYkRFBKcPnsYpYgYlbAHPf5SJaT/93zHUz1mLtBSJlJTUJMGCkHte5GMwr9o
	 uu01OAuZZFLk1MZ3Aas6is2M2iuD1gctfCesHYw5uQCFwFhFhH6R5mZZzuMLFU9ZCsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167323;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DdQ4ENnChUsTFBB8HkM+oIp/FvJ+3bUIJDX+ud5MKiw=;
	b=j8Ciben+HsjE7fL/cw9TRxUf6hmms2UU4qXxEQ6IVge7N0C58SFA1Su3Bw0kChM6QJf0
	 kJBzEMel1OfztwGm7sDIpFbqWr+7/m60NW5ZtYLyzEQNUKjDdMMY+sfVwF47/5nJO0etF
	 R8PcumRmy6xWUC3jo9ILKixqJ02E/boaQJQMWinYukBIc4qRlCDrLBeLCwr1B9guqrJrm
	 poEs6D9FmE2dCyDXujvy+OYu3/rbl0zTmN6xGhbesbEAEBmN/pzaiMRtsE74HpXGvjDAK
	 9t0Tk5b9PD7BlEANoKjnTnTLjloK+WUT7DsaUfPU9UEcpVTpvmXNJoslJ8W5KJDLD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iU7qFfpf;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E90606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iU7qFfpf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798167322; x=1829703322;
  h=date:from:to:cc:subject:message-id;
  bh=DdQ4ENnChUsTFBB8HkM+oIp/FvJ+3bUIJDX+ud5MKiw=;
  b=iU7qFfpf4lzhcTrORYy+qgNumq2S18x5lgjyV3cas8VwN5hDzZ/n+w0N
   oBKjeW2n4e3M9aawS4p0AB+ktcGQNZZ76vkP2xvifXpcg2dVwPIIk9eSV
   Jtn0yjokyeAtXtbdr20YAMkwiNSQQwaxioHbDCko21Cs7ktc0E+xs96Se
   bkhXHPFfPL/OuOacaCpRXRlXTonxY7VToRAg7fVouhT/OSRiw9jzzwbrN
   H1HPmV3w93HJ3dq55oVg33xEvd/gor5hrsVkaZ2GlWg1bNpYygvKIZ0Io
   JcCJWkl+/umQHfiKNRgSuBjYF2cHUeSGOYvL9RrCeGG4iQTyktkePruun
   A==;
X-CSE-ConnectionGUID: ssFO5nlcQlKAESxP9AVX1A==
X-CSE-MsgGUID: lKW0bY+1SguVq3fnqZfsNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7192437"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7192437"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 18:55:22 -0800
X-CSE-ConnectionGUID: 02eK2N9aRZWu7k+RYETlXg==
X-CSE-MsgGUID: lFdROTLoSgmjf3AJ1b0pJw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19733051"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 24 Dec 2026 18:55:21 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgvSh-0000000028t-0C9K;
	Fri, 25 Dec 2026 02:55:19 +0000
Date: Fri, 25 Dec 2026 03:54:34 +0100
From: kernel test robot <lkp@intel.com>
To: Thorsten Blum <blum@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Subject: include/linux/decompress/mm.h:undefined reference to
 `__ashldi3'
Message-ID: <20261225034402.UtVcIBZy-lkp@intel.com>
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
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 1fc8ecaa6ac2d93549242abb4685fa9f84caecb3 MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn
date:   2 weeks ago
config: mips-randconfig-r2107-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225034402.UtVcIBZy-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261225/20261225034402.UtVcIBZy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1fc8ecaa6ac2 ("MIPS: decompress: Mark error() and __stack_chk_fail() as __noreturn")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261225034402.UtVcIBZy-lkp@intel.com/

All errors (new ones prefixed by >>):

   mips-linux-ld: arch/mips/boot/compressed/decompress.o: in function `get_bits':
>> include/linux/decompress/mm.h:(.text+0xf8): undefined reference to `__ashldi3'
>> mips-linux-ld: include/linux/decompress/mm.h:(.text+0x16c): undefined reference to `__ashldi3'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
