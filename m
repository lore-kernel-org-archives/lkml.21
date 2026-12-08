Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765889;
	b=bJURVBjFZ5UReResGkxjxGVzV/KfpJrb47cuYsHGXGh3JmgUJtcFAD9TA4KlpkpCbEkZ
	 T5pinD7KgMXEZfh0DJNMqwHSNeSM/W8M7HWivPAieXyGQ1iyZ7P3PGAKXLz/68k3tWr8e
	 vNXllfJnM08JB9VsR91Zmn87uP3jAm7GC/MTaU9CTf7CB31Sfa0bXXSuDePXfIaJZc1Me
	 r4f0wodLyuwF3sBGHAMDl9tTmQx0Ux91VrYTHuTD/JDEx/9RL7wBYRLE6MkCHupnRJXUt
	 ablI+fdMsRkTU+i30eU+OTj77nqtWytxYxIl+QKr9eg4IoVJIMx4J9qdr5DDv+hYmRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765889;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IwD5guHOhPlkTwI5LmMCZm8r/+vJKov8360VIoLsphs=;
	b=2fDnrFuNID7FgNwhmpwTfM0UOCGlymNGlWsPNaLjL5vOC8/+rOc1eZR8eeP3rDli9l3N
	 GvUMpByHkrECYfEsuTirsE4CaDfTNq+xPlib082yqDE9pj8rMH2pg89GPrKXXfm2zeKZ7
	 BwNqBo7omlllPhZwEEaMkp5GCJS8GqPkUjAGpzmUwyG7Wr1amAqLwIt1wFPAwcxM0bZZl
	 MJT4O/p8kTSqkj+J0XR3+lZRIuc3hwuRXWmqCLmvkoRb67tgnvww49SaEh8ziDts2IL/j
	 FrJB/4kT2TO2e6Z7jI3aEuF69oQhjGV8PUSplTNAKAEc4eu+UDYSB9I0TQjx5JkMcSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CSOeUb9i;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0521606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CSOeUb9i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796765887; x=1828301887;
  h=date:from:to:cc:subject:message-id;
  bh=IwD5guHOhPlkTwI5LmMCZm8r/+vJKov8360VIoLsphs=;
  b=CSOeUb9ikOO/zbhbgLV6ifUfMwu5CJd8U+Gztem2C3OnITN+ISyZTUNL
   2jedn0LnIiGCKnT7f/k6ivnqwoEPmsQPkzdPqvR/WoMyapa0R028h1Dmy
   WuKLKSsP/f5DVashQt+b7LcbYLrKBkKEkOnXIJY/nAjto2BXPfkNRkwHh
   +E5c9ABCzvOKykwzWxF2eWBsbfM7OR1Oc0k3bx/A8fx58qgLM/vt9Hb2k
   CftlJNWZxR9E4m4ZacT2pFk079XOXviLPc9L3d+FAey7K9/rb+IV7BKi/
   hj9pI34v0W4XtXxQYut3vbHtuPHMKEwN3Lsr7UFxSkHcdoNakFx0aplb3
   A==;
X-CSE-ConnectionGUID: g7C9+XJoThOaz78boDtBBw==
X-CSE-MsgGUID: YFCawHcZRnmx0mChkXXGhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5637352"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5637352"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 13:38:07 -0800
X-CSE-ConnectionGUID: BXvZS33yS1iIWFio1YpStQ==
X-CSE-MsgGUID: t3lK8TAtTsuEShqq7klXtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15103043"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 08 Dec 2026 13:38:06 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb2ss-000000000lv-2Ele;
	Tue, 08 Dec 2026 21:38:02 +0000
Date: Tue, 08 Dec 2026 22:37:13 +0100
From: kernel test robot <lkp@intel.com>
To: "Darrick J. Wong" <djwong@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christoph Hellwig <hch@lst.de>
Subject: hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot
 reach 00001d08_trace_event_buffer_reserve+0, recompile with
 -ffunction-sections
Message-ID: <20261208222818.NR42coXD-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Darrick,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a881f0a88e12fc971c84ea699875540ecc3681e0
commit: 5eb4cb18e445d09f64ef4b7c8fdc3b2296cb0702 xfs: convey metadata health events to the health monitor
date:   11 months ago
config: parisc-randconfig-r2103-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208222818.NR42coXD-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208222818.NR42coXD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5eb4cb18e445 ("xfs: convey metadata health events to the health monitor")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208222818.NR42coXD-lkp@intel.com/

All errors (new ones prefixed by >>):

>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot reach 00001d08_trace_event_buffer_reserve+0, recompile with -ffunction-sections
>> hppa-linux-ld: fs/xfs/xfs_trace.o(.text+0x40308): cannot handle R_PARISC_PCREL17F for trace_event_buffer_reserve
   hppa-linux-ld: final link failed: bad value

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
