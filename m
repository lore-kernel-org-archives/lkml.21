Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795994699;
	b=RfFQW/FSQGLxqXbTXwIcbkrVCnalvmuSATT+h+ZCUaPtIs7tvVOG0K/d150OFaUpz/q3
	 2Mj4AHkQUlUnxTAHVV5R5GDK++M2RhKgfXJYHxD9NkQsIfAMhmx9EPl8rXEpiQZdKB3w1
	 yYgd312Mubp18SnT68lCpYWdBbPZW+o6KVdpY6wW9WVeivHHsogD2KmnrqTml/lG+MPvX
	 coRo8lcYAQTrTqhr1Psp/LJsiSNPMNPn4alBerOaYvYKkkUyca80qFDprCDlU0hP12L5W
	 kzUuXcM4jBCQ/44k8ZVZ+EYsQNB52pT2cDFAmYS7XWTcof545iL5B44LWjctaW9Qfog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795994699;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+XDNIVkymzTaC6psS1At8EihwqrEro+ArJRdMW6t42Y=;
	b=HyXaDGIGwbLgkl6S7tW5ZfzQIC+djzelvy9QDHyftXcAZqkGpeavg2YbLQRB9Zf9MHaz
	 sAbYh9UytHdU9gXLpsgKHUpZ8t4pwJZ5X9j28l9Op5FvZFTf+Ervulk0yHL2cUwAHtQo4
	 tQw8bGzrcZz2pOgoQ0Km1+9XeMx803vS2QPeeL2ul9DJqudqNV3/i4yZw6CJ4y1nwyWVv
	 d5m4PgqVchzRfpj+MIUg/Fr0EWb3uL2+7AQiK3EbEhfVo5C0PfznOrivG7e+mXcXdI85K
	 wr/Ih7LybjgGnieEbR2+bVJuN1Sbr3Xgebc4PFEJuU85PzikQ6uj+AwJUKa8ZixKA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnVdsmBR;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91328606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91328606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnVdsmBR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795994698; x=1827530698;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=frHXeP3ieGjsJCQS8/csctM2oAAItYaVki4+pHhRu6w=;
  b=MnVdsmBRsPDaKLDeKousDo7MnfhYjWrahYhhHynvxlyskqIkUpvZwgfO
   wFUasjJ+JUgV7oHqD/HpcERopAMxGFWwBvAeHbnVNwEFRow7VsbCqL058
   hB0ElgeaK7LZeYjDRzJw1kWaNvxWW6/7EO/c5v+GfV66g9AV7hsdkxJU8
   2l8B5scTEZSuYgrQoROD2Ebzj0EJHVheQQzpJazZyFnr6kJxkzaxOBFGP
   hNlNuJs7Yon4orEoDdeyxoR04I0/aDmXBsQXlv1C2/KRmeXiIjqdwIcl6
   gk0eZRVp56yTx//4b15FArmdx8UF0ywn65PIrUPGTjcaxOWYvgxu2RiGX
   A==;
X-CSE-ConnectionGUID: 97a9PsyQR1O3quDJeskhgg==
X-CSE-MsgGUID: WI7baZxUSa+qy6wsOOHhgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4880679"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4880679"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:24:57 -0800
X-CSE-ConnectionGUID: OnUlsOpBTKGMmkUDmZszlw==
X-CSE-MsgGUID: +H2dUA9+TYaVX9S/mserGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="13105911"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 29 Nov 2026 15:24:54 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXoGJ-00000001ZgL-0rD5;
	Sun, 29 Nov 2026 23:24:51 +0000
Date: Mon, 30 Nov 2026 07:24:19 +0800
From: kernel test robot <lkp@intel.com>
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>, Wei Wang <wvw@google.com>
Subject: Re: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to
 imbalanced uclamp_rq
Message-ID: <20261130072230.6mbHPGsN-lkp@intel.com>
References: <20261129184052.15594-4-qyousef@layalina.io>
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
Content-Disposition: inline
In-Reply-To: <20261129184052.15594-4-qyousef@layalina.io>

Hi Qais,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tip/sched/core]
[also build test WARNING on tip/master peterz-queue/sched/core linus/master v7.4-rc4 next-20261127]
[cannot apply to tip/auto-latest]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Qais-Yousef/sched-uclamp-Use-wrappers-instead-of-open-coding-UCLAMP_FLAG_IDLE/20261129-184050
base:   tip/sched/core
patch link:    https://lore.kernel.org/r/20261129184052.15594-4-qyousef%40layalina.io
patch subject: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130072230.6mbHPGsN-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130072230.6mbHPGsN-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130072230.6mbHPGsN-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/sched/fair.c:7948:6: warning: no previous prototype for 'task_is_throttled' [-Wmissing-prototypes]
    7948 | bool task_is_throttled(struct task_struct *p) { return false; }
         |      ^~~~~~~~~~~~~~~~~


vim +/task_is_throttled +7948 kernel/sched/fair.c

  7942	
  7943	static bool account_cfs_rq_runtime(struct cfs_rq *cfs_rq, u64 delta_exec) { return false; }
  7944	static void check_enqueue_throttle(struct cfs_rq *cfs_rq) {}
  7945	static inline void sync_throttle(struct task_group *tg, int cpu) {}
  7946	static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq) {}
  7947	static void task_throttle_setup_work(struct task_struct *p) {}
> 7948	bool task_is_throttled(struct task_struct *p) { return false; }
  7949	static void dequeue_throttled_task(struct task_struct *p, int flags) {}
  7950	static bool enqueue_throttled_task(struct task_struct *p) { return false; }
  7951	static void record_throttle_clock(struct cfs_rq *cfs_rq) {}
  7952	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
