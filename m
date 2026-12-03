Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292092;
	b=d/JXTrbYTvbjdL0/P2selIR0WZFc872r4aDEm4DwN6i9LB0D2FLMRbvjXlz1dgbk+PbQ
	 rTFv9vD9i7s/sMWrltcdSg90aGPwqIME2QQR7vdxa0rBf4XWx1aceFEK6FlhIGYDnsnhW
	 QAG/hZpYtVw/P1MfplvNyzwf4KvKR2BU1RoWFIX0B+taSpHSybOe06RempYq8CG5gCBRa
	 ol64VB0KSAzhW8Zvsx3b64VFjPqoPEQ9Wpmt1ynLxJ9HGbmoAiJbjROkJTKTtAFSB8Sac
	 VMsTuap5O2lrXQKJBywtEPPtPQkCv9QgoIMklN+V0HVUbZlpU5F6gTQ2mxQziR8ALdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=99kZ0PTpHgWuPIWWZo0PYgZnN+im1QxwaYoLUDE2/EA=;
	b=JHH63pYcXzTo5JaDIj9JRlmQNdaC/KOLbWMdRw2jWAIN4D7v2FWAHiSIHMr8sz+K0jzs
	 HYXWOk2QzO7LIywhE7Y1EOWGhfhWEm6rZ+K5i21KK1kdgmT4HFxXaRti8WJXc/AZGo5bq
	 vbEKDe/NxVkH2+y6LtDXPdqpCGir443IVTQNpq1mT2iJNgCUSsAiVUlCY+iy2gKGvJRdR
	 ltiqeTW6ALCxNLYH+d0dhbcxIX0W2N1nX6s+wwb9c8uuw8EIJhlcKsZA6X8EkaMLSDL5C
	 QxGVOoU7f9WW6DbOe6G5wt8nkMyV1FeZovdjQpEEFfYZo/KzkuxO8iCRTx2qBreoncg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V561sRLG;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE61606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V561sRLG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796292090; x=1827828090;
  h=date:from:to:cc:subject:message-id;
  bh=99kZ0PTpHgWuPIWWZo0PYgZnN+im1QxwaYoLUDE2/EA=;
  b=V561sRLGZ4OniufNBIfo1tj1QbO7d7OiuzVS64aNJGlPZNWkR94zUidJ
   PN2vxy9t510G1AgmVuZ+hg0SBAvf5uQxXggCj6DDKQ6/lJGg7Ii2rqqo2
   kP1V6w1wGkRALczm/v5Q7G0iOuatv2yMubIjifD3M8hfWmZ3SoXzGZiop
   Q118l9EC9uyIq5rzGlzEV1duzAf69b7hp2QUoA3Wf75GYDBLuPYRHduOk
   VI+vidHxUH2mHF6c9lFCH4R4fsKlXGUDjgHXLe2/kPUm5esdtITzHpTBg
   YJqhM9eWBSGGHuCaGG1B9UiUXsfFxcLq6pC/MvnybO8D1cp2jW9/a9ikv
   Q==;
X-CSE-ConnectionGUID: dlEYNNbgSxCEjsPvh6b2ug==
X-CSE-MsgGUID: 9Zf8lCgvR7msS4+rvCs7bA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5156768"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5156768"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 02:00:56 -0800
X-CSE-ConnectionGUID: SKB8t96jTnaImb74l2jFvQ==
X-CSE-MsgGUID: hXjCy4yySc2TRs6QewkBIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14326511"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 03 Dec 2026 02:00:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ3cS-000000003fK-2Z6y;
	Thu, 03 Dec 2026 10:00:52 +0000
Date: Thu, 03 Dec 2026 10:59:54 +0100
From: kernel test robot <lkp@intel.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>
Subject: kernel/unwind/deferred.c:52:1: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203105459.SYfOD3Tp-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Josh,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 49cf34c0815f93fb2ea3ab5cfbac1124bd9b45d0 unwind_user/x86: Enable frame pointer unwinding on x86
date:   1 year, 1 month ago
config: x86_64-randconfig-r2311-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203105459.SYfOD3Tp-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203105459.SYfOD3Tp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 49cf34c0815f ("unwind_user/x86: Enable frame pointer unwinding on x86")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203105459.SYfOD3Tp-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> kernel/unwind/deferred.c:52:1: sparse: sparse: Initializer entry defined twice
   kernel/unwind/deferred.c:52:1: sparse:   also defined here
   kernel/unwind/deferred.c:149:13: sparse: sparse: context imbalance in 'process_unwind_deferred' - different lock contexts for basic block
   kernel/unwind/deferred.c:257:13: sparse: sparse: unsigned value that used to be signed checked against zero?
   kernel/unwind/deferred.c:256:15: sparse: signed value source
   kernel/unwind/deferred.c: note: in included file (through include/linux/rbtree.h, include/linux/mm_types.h, include/asm-generic/fixmap.h, arch/x86/include/asm/fixmap.h, ...):
   include/linux/rcupdate.h:897:25: sparse: sparse: context imbalance in 'unwind_deferred_cancel' - unexpected unlock

vim +52 kernel/unwind/deferred.c

be3d526a5b34109 Steven Rostedt 2025-07-29  49  
be3d526a5b34109 Steven Rostedt 2025-07-29  50  /* Zero'd bits are available for assigning callback users */
be3d526a5b34109 Steven Rostedt 2025-07-29  51  static unsigned long unwind_mask = RESERVED_BITS;
357eda2d745054e Steven Rostedt 2025-07-29 @52  DEFINE_STATIC_SRCU(unwind_srcu);
be3d526a5b34109 Steven Rostedt 2025-07-29  53  

:::::: The code at line 52 was first introduced by commit
:::::: 357eda2d745054eb737397368bc9b0f84814b0a5 unwind deferred: Use SRCU unwind_deferred_task_work()

:::::: TO: Steven Rostedt <rostedt@goodmis.org>
:::::: CC: Steven Rostedt (Google) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
