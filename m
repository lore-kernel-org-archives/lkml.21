Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795993438;
	b=w/o4Q5NXcpTCy3qYnRdVBbLGCXtzqJZGug+BhBftbmaTjlGjlTWFV8EWYkVZroEard95
	 wTaURw9je2qhnoS4GCWEugl6QAJ48hZWIqM/zt2BjvtZKVG8tBwPfm2zcga7Ohw/yZYDD
	 +jZK8ZHwQGSjwsZfjxAsPIlcUM1tXkzVWXfVTgej6aoHBdJWnQlS1REh9af4cgqFQCKph
	 8YYjZY6gWpd7lv8GnjitIa8sdE+HxWap3XSBLN4s+cvEPnI66xS7IZTu13ZO8EsT2iSvC
	 hNf7krZ53stwJM4k9RNef30p9GtTiyvnZKzauy736hD4pGxS0Of8nN9BUXH9cywo25w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795993438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w3HhlcQujnTPT+GE4g/G0oVUEF5CQlHz+LuayQ+nTWc=;
	b=QOw/xEeTOtnujLqYvIRB4AW9nO085gCwAPPK7IlKL00n+HzvjiZPsXzxSyKl50YTOu4C
	 qaPlY12XYA8penELPoxgRTUjaB37miHEHFhXXuVAc1QW8iWnymH4XO0gNI98U9sDE9M9i
	 t6BjIqcmGLpnOjvY5rDAj0hzaQn1SnHAkrF9qyB9Mh39Bsg7seKDl8ya/dRXE+95A/y6E
	 jfumYgTb9KLNT82b+IWdZlIddta4ewFu77035rOnh0y1wLqrsxhoEv3I2J2vQTqFV2TPp
	 i19cX5v0fAmrFKQwg7lI6xc3GKbrHgS/CZuQpkVHjoMRxy9PGSiiEJlNVx5oDCYmgoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEwyTbDW;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927AC606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927AC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nEwyTbDW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795993436; x=1827529436;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Kmm9EwFUzMed7pVH1UpqPBPZCVJDbmAaWlGPVFEOr4I=;
  b=nEwyTbDWBFKMoeSTy2Zr99qyxRQTnAf7RbIvVUfqVy74lPIIuBLMktrY
   RzoTwdZhlBAMBCpyIJuM5zfFvIwEcPzSK2f1Z8VEnmPXkan1CAbk75VDa
   PxrnkdwDyBuAJj+KrI/ewLHc/tTLFv9GmSz6CRA/lFZekmX5534S+6zG7
   AvnJnO5JGjo1mCN2U1wzmE1NpGeYvXCnD7JfvQJbkp1YQu5esjGgq+2cf
   jrbXKkEgU9AggyBB4XCI7pi1RE1rCJtHm8PSuKs1wg599KFjP5wEluPpx
   aQZGhzQcrxGo3G7Mj9gMxsXoyJS9NrpQBVn8/2XEO3C32Dr8kTOr/czZM
   A==;
X-CSE-ConnectionGUID: hDh6FkVLRH6yP+tFOQqmkA==
X-CSE-MsgGUID: 0zuF0XKgSAOm4gc7NV20/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4717840"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4717840"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 15:03:55 -0800
X-CSE-ConnectionGUID: ujPK4b9uTtO8dsrNY1iSSA==
X-CSE-MsgGUID: 4FEqCZK+SXa//WWW+HTqAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12662104"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 15:03:52 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXnvw-00000001Zet-3fPe;
	Sun, 29 Nov 2026 23:03:48 +0000
Date: Mon, 30 Nov 2026 07:03:08 +0800
From: kernel test robot <lkp@intel.com>
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>, linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>, Wei Wang <wvw@google.com>
Subject: Re: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to
 imbalanced uclamp_rq
Message-ID: <20261130065142.jL2yjqPL-lkp@intel.com>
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
config: s390-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130065142.jL2yjqPL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 04597ff5c4eda9d66da39a536aa26a7bab2fb2dd)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130065142.jL2yjqPL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130065142.jL2yjqPL-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> kernel/sched/fair.c:7948:6: warning: no previous prototype for function 'task_is_throttled' [-Wmissing-prototypes]
    7948 | bool task_is_throttled(struct task_struct *p) { return false; }
         |      ^
   kernel/sched/fair.c:7948:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
    7948 | bool task_is_throttled(struct task_struct *p) { return false; }
         | ^
         | static 
   1 warning generated.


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
