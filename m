Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386549;
	b=Zm5Wurfa9YoR5PT3DkJkyl46nn67izeYOY4smB5nIXdXhBnt8xBIslvFFxBAHUwLfxij
	 r+GyFxR/BhPOuTW6PtupXOwS8b7crEnekfvRazITnM/c6ZlpJ5odS9GmA77lm9XQjml5+
	 1cyvGy6N33HToMd54C4PQNAAObNId4KkY+sNJluYmeeFyqMr+zdE2Xqj1iB44HbIoQAJ3
	 pX6lliLOAC78xn9IIyYazmSsqAPPMJdD0p2E719saLMJ5Iqd+AnOXWDgd7CvNzRHZepFj
	 1JQe487gX7rNbBHZ19I1ItegGSAKCzBPb1qwaDoh9A5Ua1JDsl0txgZBl5gLq9Cdbaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386549;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=YTYUoiNIFIsvnkYjB4i9W9o+72pqbf9xSMVjnLjl9KM=;
	b=xCYA5yoIPEh3j+fzdzMZn7s8WsO73xXi+f0Shsyrx+9HzIo9Zbll3hwhuIokG7CeeCPG
	 BcPnQ9t8LVszoaD2mOwQbyZR9gsD1y+eUpO96uSghNShlAmvhBcPatAOb+jev8vZJ8PBy
	 JIdMFA9KT3AUqfdbdx/jr22PRmUcVZYi+9Kc1V3RSbXU/s5dAFI5cEpv21CJFyZRq+axs
	 vX8ULsVGsDH2wgXBtYeq94KmBhBx9zTLZn3U/FMq40ijeq1HNiWhmFwHNDAMVJ1Gw93IQ
	 ky9K1SBESmDTcPHljwCj5XBL0K1yxhXGow6nLvanczulsfkLfAClGcfiL9YtFzTwlvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTk+vJfS;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BF1606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:02:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0BF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KTk+vJfS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797386549; x=1828922549;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YTYUoiNIFIsvnkYjB4i9W9o+72pqbf9xSMVjnLjl9KM=;
  b=KTk+vJfSjxRa8WcEfhfxdJrm8etzrKD+C36l+fVWqVinmbuLKvZG73Yj
   IZIu1MfVWCCQN+EBsEMIK10QNN858pgpPmjKKisUr8pYIkBysS8SS4YoY
   IKEZAzx+gWvrYy3uVKZIa4aDE9b5lhRickeZBeTenyrUfbHiscL30ve+q
   tzoVHesyzQr1tBHbSVBT4077nO62J/5xNwwsxhAC1iDybi3/2bxxiQ7H5
   Okh5arqQTriRfZ5aIMdA1FYv2TsIX/4OCiNWO6Fj389q+Xky73zyavm/R
   MhZe+P6RsCeAyAmunIytpbaoswTYlW9wici1+wMl/bl3oHE8IX60/g5B7
   Q==;
X-CSE-ConnectionGUID: sxrki+6MRzmrSqiz1LNSyw==
X-CSE-MsgGUID: OOwxKBC4Q7K28terNLth9A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6413685"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6413685"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 18:02:28 -0800
X-CSE-ConnectionGUID: viJIbk3XTFKi/S0joBvouQ==
X-CSE-MsgGUID: 9mlRkIKnT+2MZKFIVZ7m5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17027683"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 15 Dec 2026 18:02:27 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdeLY-000000003Uf-2LhQ;
	Wed, 16 Dec 2026 02:02:24 +0000
Date: Wed, 16 Dec 2026 03:02:07 +0100
From: kernel test robot <lkp@intel.com>
To: =?utf-8?Q?"Micka=C3=ABl?= =?utf-8?Q?_Sala=C3=BCn"?= <mic@digikod.net>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 =?utf-8?Q?"G=C3=BCnther?= Noack" <gnoack@google.com>
Subject: security/landlock/cap.c:108 hook_mmap_addr() warn: always
 true condition '(addr >= 0) => (0-u64max >= 0)'
Message-ID: <20261216025517.RxWvTKBH-lkp@intel.com>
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
head:   0c96cc29d5403fd53da416cbb3689282fecf5b24
commit: 25590e68c40753e28e4713d2dbfde6ba10a7daeb landlock: Mediate CAP_SYS_RAWIO for mappings below mmap_min_addr
date:   4 weeks ago
config: um-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216025517.RxWvTKBH-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 25590e68c407 ("landlock: Mediate CAP_SYS_RAWIO for mappings below mmap_min_addr")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216025517.RxWvTKBH-lkp@intel.com/

smatch warnings:
security/landlock/cap.c:108 hook_mmap_addr() warn: always true condition '(addr >= 0) => (0-u64max >= 0)'

vim +108 security/landlock/cap.c

    93	
    94	/**
    95	 * hook_mmap_addr - Restrict mappings below dac_mmap_min_addr
    96	 *
    97	 * @addr: Address of the new mapping.
    98	 *
    99	 * cap_mmap_addr() requires CAP_SYS_RAWIO to map below dac_mmap_min_addr, but
   100	 * calls cap_capable() directly, which skips hook_capable().  Check the same
   101	 * condition against the domain.  commoncap runs first, so this only sees
   102	 * mappings that commoncap allowed.
   103	 *
   104	 * Return: 0 if allowed, -EPERM if CAP_SYS_RAWIO use is denied.
   105	 */
   106	static int hook_mmap_addr(unsigned long addr)
   107	{
 > 108		if (addr >= dac_mmap_min_addr)
   109			return 0;
   110	
   111		return check_cap(current_cred(), CAP_SYS_RAWIO, CAP_OPT_NONE);
   112	}
   113	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
