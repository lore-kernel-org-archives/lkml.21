Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798299087;
	b=oAoZJkgap/pFWNkx6r70MSW3zYzTlpy6yjrgn9gRXxfoKsEn38zjrel5gCHtdpocs/c8
	 N90KYDYbJAoRqhIKDbJIdIjqrUgd7IWq+jQnZmPdmGB+93uGhpSWGYMPaZcTRfxj96G1U
	 pH7CaeuVgYAfBkD0g8ygcwpA2MH+HDpK5XZP4uA2yv3iTirKotK9hOIclJLoaIYU5w41a
	 eTWf/rePmU/WTtsoQIJwow6RxVMFTFft/1jjf2h5HLrIvf3heDwPRIcC29WDjokRa4gtY
	 H22LPgQD9ROf7BFQDX3z4FVoDm5YbMfhJXeuoGmB4yYvwZ0lb51D7ajFjy4DPLL0yXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798299087;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=woImqF/NSLfMcKj9bkMRuJr3DtWfoSWCZZzOV+xxBbM=;
	b=hrlnC5k3fZ23fbvbrYRZbnbuSdfuRSwunKM6R+79X1IFraJJ5Lmi9hV+ajSBoOgNw/3D
	 /4QdKaciSmlFayOAkW0FK8s5O2lB8bN5PWyKQUXWZvjCFmncWVKWgFAObHWRC7HTyHNwm
	 Oxvp/4bRdd8QxKI+oF/fqMRtEXBchU6BT0ecfOI5EuyoFcSDZienbkf4d/6O1YkClBzna
	 9mW5zUJ5+Bl/9CBJQ4IqYADCYjvehgdyYUC3UF2rCurdJkzfxrMa2QvInwiaiOFJBI1l/
	 5OWSqDGXFZg5ftoT9yqWGttsZ2Ybh3DSb6UfReYcLcySwGR9fsPmhnWFkV8XIgfTmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="M/HSGkqS";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90132606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 15:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90132606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M/HSGkqS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798299086; x=1829835086;
  h=date:from:to:cc:subject:message-id;
  bh=woImqF/NSLfMcKj9bkMRuJr3DtWfoSWCZZzOV+xxBbM=;
  b=M/HSGkqSqrCfMWdvFh9SF0uRmVYNl+Nh3GIInuuBvkV+ZNXFx+ze1JpI
   Nxa/ddkFRpHVK96UpzTMo1tTECtb9wzvvoKAZcdCYjwcpMXhJvVys3naO
   KFS0DzjsANvdl+rHBSvSjlQnFQdibGh8Zmrp2toA+r48TvsR2fg8yZNmm
   Y9jfviQsoDdXdQTnwUxXQkSgVZvsrTF31yIdlKfI5lciBSje9zExYlhNq
   YaC+M6XGBkmWUHMYhRivOr7Mfwvbe3x5o5CkBmjQFXeSYt8J0QWkDjgnA
   eYqFa7Up5Ji+X66i/P1uTjzWOdyV4QPkHma+zl+i1wcF7EjXuVaK8mWTt
   Q==;
X-CSE-ConnectionGUID: vq2aJyxwTtGafjQAIu9adg==
X-CSE-MsgGUID: Qi6/iaNPRESi+shKbPDjeg==
X-IronPort-AV: E=McAfee;i="6800,10657,12007"; a="7250530"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="7250530"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 07:31:25 -0800
X-CSE-ConnectionGUID: 8W2qqppOQzi1jlz/LQw5Jg==
X-CSE-MsgGUID: 4AxUZsOWRJWuFBCU7EohnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="16538075"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 26 Dec 2026 07:31:24 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhTjt-000000002zf-31rZ;
	Sat, 26 Dec 2026 15:31:21 +0000
Date: Sat, 26 Dec 2026 16:30:31 +0100
From: kernel test robot <lkp@intel.com>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: vmlinux.o: warning: objtool: __efistub_efi_boot_kernel():
 unexpected end of section .init.text.efi_boot_kernel
Message-ID: <20261226162116.MwfPtSr3-lkp@intel.com>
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
commit: 3137ff4cb21e7fb34e685187674eb69e996a5fca efi/zboot: Eliminate unused code from the zboot executable
date:   4 weeks ago
config: loongarch-randconfig-r2101-20261226 (https://download.01.org/0day-ci/archive/20261226/20261226162116.MwfPtSr3-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226162116.MwfPtSr3-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3137ff4cb21e ("efi/zboot: Eliminate unused code from the zboot executable")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261226162116.MwfPtSr3-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> vmlinux.o: warning: objtool: __efistub_efi_boot_kernel(): unexpected end of section .init.text.efi_boot_kernel

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
