Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595381;
	b=Yc8WfnMl/D5bAO0IiFbYlOCtEm0TAswhd3SKMtEtS4JVvxjc56h3zj5dIKV5EwkVCzN5
	 9s6qnDBRJIubHaCAXoJnfAZjuFwxfYbjQ9FdrtvOvUOdpNou3lkE0pnS8/6os8DLxZQzi
	 lZXwGciY1+FFPueSHY/I9XvLsqAyRDheG/bI1lQ6al+w+bValcOgNbh8NW0RdeBno8Rqq
	 VBjpzkcNIB81KJuOyQtjpfG1AicSm7RI9QEbvQBaQ4vZ+C/daAO9KT2OF0dZWhSD9uRg9
	 /QF9Pr6zYtT6r8y2KpySSRxkqqsLABZLj7t2vVH9yCoUxMAG1eboMSsTNpvTGUaW4HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595381;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=icm3bkDLH0zM1gSWiUdyKfECauhOn03y3GFLKe5+Z9k=;
	b=MTsL7iRyYzeE1uorq/du2rAcCnBoK3tDoVDUbfovpyEjxyTV3XXd6ZsDZaQIyu4zGxk5
	 Xy3GQ5fhQYZ4zu2Gugzjgh0YfNKmnjyaWaZfWAMt5rxOM83f1MZd1Ug4Jeni07Ni2pcog
	 9MoalricxbwHz3Rzt5LP6DrrVs/FMQ2h1o9ScBXD0xN8/5W3fwvJfcpG6DFEyQFz8Iadp
	 QGNEybisL9Nxnvvh27fZIueKs9Le997BiwAGITjjlLPaEhnVghvL0fggKPjbEPI6tqFO3
	 e3+WtbDD1jRGpvph08OM0Ericu5PF5/j753Wi4dhzdMxI8Jzkd1h4czig1cIjuTJ9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yu4X9Prs;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E296F606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E296F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yu4X9Prs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796595380; x=1828131380;
  h=date:from:to:cc:subject:message-id;
  bh=icm3bkDLH0zM1gSWiUdyKfECauhOn03y3GFLKe5+Z9k=;
  b=Yu4X9PrsrUjRSCPwk3QUph8TzNP1AhBwtGE2hn3CXm8sH8oOKLjvrFBy
   JEYEgNjdZFOoUo6r5ehAOBCGx0PLE3buuqZ/i+5dbKL8FB/gU52x+7TBR
   ul6InssT7/bJXpeVf4tVlXHJ45UXTNVTD2InsgmbR6C6UvunGZVPjXElG
   wBA+6AKBWAI4cYKfZ7eLmKUgQrRPpBqhYz4eym1/ThZV3dM9GFOEU993+
   ZO2VHZy0/i2B5xAFTcXM4Yq9dQZrOSZ+Pilunaf3QBsAev1+9qR2Ip/OK
   sw5PEjG7ivDKepzQW6NlzNBPRJ80jHzZ3qw3ROup7rjw5Qi/HxjFCFlT9
   Q==;
X-CSE-ConnectionGUID: pKXssg99T1GJMaw7CiYNuA==
X-CSE-MsgGUID: v27WYjIhT3qVkBSDCxwI6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5479435"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5479435"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 14:16:19 -0800
X-CSE-ConnectionGUID: eN+8+uTNS96JM5QbWOvITQ==
X-CSE-MsgGUID: FqL6gC5xRO6CtWbL/8bYiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14462759"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 06 Dec 2026 14:16:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaKWl-000000005DO-23J6;
	Sun, 06 Dec 2026 22:16:15 +0000
Date: Sun, 06 Dec 2026 23:16:01 +0100
From: kernel test robot <lkp@intel.com>
To: Igor Velkov <iav@iav.lv>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 x86@kernel.org, Thomas Gleixner <tglx@kernel.org>
Subject: [tip:timers/core 43/47] kernel/time/alarmtimer.c:66:26:
 warning: unused variable 'wakeup_ctl'
Message-ID: <20261206231130.vPgxytQj-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers/core
head:   cf991ba56293172546a929eac2ce2a40d80975b4
commit: c82831781ec2dca16e0474cce9ef2858ec0d5d8a [43/47] alarmtimer: Replace the freezer delta with per type expiry times
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261206/20261206231130.vPgxytQj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206231130.vPgxytQj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261206231130.vPgxytQj-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/time/alarmtimer.c:66:26: warning: unused variable 'wakeup_ctl' [-Wunused-variable]
      66 | static struct rtc_wakeup wakeup_ctl;
         |                          ^~~~~~~~~~
   1 warning generated.


vim +/wakeup_ctl +66 kernel/time/alarmtimer.c

2c988df1fc8c35 Igor Velkov     2026-11-16  65  
2c988df1fc8c35 Igor Velkov     2026-11-16 @66  static struct rtc_wakeup wakeup_ctl;
b6b3b80fceb175 Thomas Gleixner 2017-05-27  67  #endif
c008ba58af24dc John Stultz     2011-06-16  68  

:::::: The code at line 66 was first introduced by commit
:::::: 2c988df1fc8c35cf406f25cd22fc673f0b4f53a7 alarmtimer: Move the wakeup state into struct rtc_wakeup

:::::: TO: Igor Velkov <iav@iav.lv>
:::::: CC: Thomas Gleixner <tglx@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
