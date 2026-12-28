Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462348;
	b=Awx9KhuDA0EX1oybC2blqCcFjRChhklP0RgIpCcSfqNLD03R2VWyNcJaeNJUlNt1zCyr
	 YWn95U8UPGjouoyp56hN1mg55kDZ1m0D32mRKwvnt8FDajsZp2PQQBySnfNNl92toa2LD
	 YRNDiKFPRwOzhiEFafKNgML2dd4waFcQ6lklY2KDe5+4yqBfvpDxs5EtP5PIsHsXUFCux
	 2uRuJGwnzHzFjRV2hRy7atNUO7w0d8SkwjQQgYmrI85/o++1c4Q/+Il4C3VBaoSabOVa6
	 TtGOIVKGOteMGnnIcKEry4Q4ktMwh27cp+CVRZm8YE2GeB5c1gAjs2tB4GM+qGUYUIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462348;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zcCLObP+YyLyOlDc7rKWpaG2u/OVsWzRZxXjHFY5Gm4=;
	b=Eiouq3yUGnmE3FWaNIEX6xqeZ69N//OleJ75SUk1c2u/FMdkPvbWvDG4yU0zL123J7QN
	 UENUKSAuG8ZPMKpDBawjH14URjhTw5NNMI4f3AS7nJylwVEUtE/JYRQ5tqD094yaLHgAb
	 ej02Kb3Gkt1XSB/a4Igi2LMiB+33lXi7d/OHv4735Bq53bZymRcDqPCswtCp2uzj7uN9W
	 xqGCWZOl5aINWrjGkSLgYzdtncH3u2Mzh5ZpaWpbXIQ8ostsVymJFt+BfDB6NvwZaJQK/
	 pO5X/HWplfzDtSwobaTItp2hVjLZyxsoc7jofEkn5zKsdHTcGmWH6ll18yTtSCydmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O3TOQc7Y;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 293AA606A6A7
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:52:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 293AA606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O3TOQc7Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798462348; x=1829998348;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zcCLObP+YyLyOlDc7rKWpaG2u/OVsWzRZxXjHFY5Gm4=;
  b=O3TOQc7Yr3ZK5PLhRvF3m9GK0gsucSWyy04WIkoXtJVIQHz52wVOzL6O
   te7gOYvj99EfpbfWud+j1gHwaOYl7vRAQMH2X3c/6SPOQZvLGY+O0+fMA
   qPKOKvJf/zgGi43/o5liacwLG6nR/nAGbhjp9CU+VktYpEBnqCh6hdlhw
   kGd0a2c/0S56nw2LNtHkVaMZnZm2xpcFRgQrGPJ6nBvZmLslEk3QES+Ox
   4bofyvfw1GQoTvzeVeqkE1z5hI3t2QtJ9RntF06OWPkxC1tLhFLx7jWtx
   XH464HQM7D/IJJifQ4ZicVQWY3IWSaCwoC3R7GFEDO5NoIkeyML5sib5J
   g==;
X-CSE-ConnectionGUID: aZhNZaWyQVahGvYlYfkN/Q==
X-CSE-MsgGUID: c3QvruBHQoeDhJtt3eFPQA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7340704"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7340704"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 04:52:27 -0800
X-CSE-ConnectionGUID: or5g10zFSGyfWRR+dEomgg==
X-CSE-MsgGUID: 2BpyYiHURfKA/XVUcsWU+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="18039919"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Dec 2026 04:52:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiAD6-000000003jD-47HP;
	Mon, 28 Dec 2026 12:52:20 +0000
Date: Mon, 28 Dec 2026 13:51:53 +0100
From: kernel test robot <lkp@intel.com>
To: Qais Yousef <qyousef@layalina.io>, Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: oe-kbuild-all@lists.linux.dev, Juri Lelli <juri.lelli@redhat.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	"Chen, Yu C" <yu.c.chen@intel.com>,
	Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org,
	Qais Yousef <qyousef@layalina.io>
Subject: Re: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in
 fits_capacity()
Message-ID: <20261228134421.6srpMc0q-lkp@intel.com>
References: <20261227232720.37002-5-qyousef@layalina.io>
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
In-Reply-To: <20261227232720.37002-5-qyousef@layalina.io>

Hi Qais,

kernel test robot noticed the following build errors:

[auto build test ERROR on af472be82873f9e0f184a44ec22aabb3a88c9577]

url:    https://github.com/intel-lab-lkp/linux/commits/Qais-Yousef/sched-cpufreq-Rename-map_util_perf-to-sugov_apply_dvfs_headroom/20261228-022710
base:   af472be82873f9e0f184a44ec22aabb3a88c9577
patch link:    https://lore.kernel.org/r/20261227232720.37002-5-qyousef%40layalina.io
patch subject: [PATCH v4 04/11] sched/fair: Remove magic hardcoded margin in fits_capacity()
config: m68k-randconfig-2200-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228134421.6srpMc0q-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228134421.6srpMc0q-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228134421.6srpMc0q-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/m68k/include/asm/cmpxchg.h:6,
                    from arch/m68k/include/asm/atomic.h:7,
                    from include/linux/atomic.h:7,
                    from include/linux/cpumask.h:10,
                    from include/linux/energy_model.h:4,
                    from kernel/sched/fair.c:23:
   kernel/sched/fair.c: In function 'fits_capacity':
>> kernel/sched/fair.c:118:58: error: implicit declaration of function 'get_actual_cpu_capacity'; did you mean 'em_adjust_cpu_capacity'? [-Werror=implicit-function-declaration]
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                                                             ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:28: note: in definition of macro '__careful_cmp_once'
     auto ux = (x); auto uy = (y);   \
                               ^
   include/linux/minmax.h:105:19: note: in expansion of macro '__careful_cmp'
    #define min(x, y) __careful_cmp(min, x, y)
                      ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:16: note: in expansion of macro 'min'
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                   ^~~
   kernel/sched/fair.c: At top level:
>> kernel/sched/fair.c:6244:29: error: conflicting types for 'get_actual_cpu_capacity'
    static inline unsigned long get_actual_cpu_capacity(int cpu)
                                ^~~~~~~~~~~~~~~~~~~~~~~
   In file included from arch/m68k/include/asm/cmpxchg.h:6,
                    from arch/m68k/include/asm/atomic.h:7,
                    from include/linux/atomic.h:7,
                    from include/linux/cpumask.h:10,
                    from include/linux/energy_model.h:4,
                    from kernel/sched/fair.c:23:
   kernel/sched/fair.c:118:58: note: previous implicit declaration of 'get_actual_cpu_capacity' was here
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                                                             ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:28: note: in definition of macro '__careful_cmp_once'
     auto ux = (x); auto uy = (y);   \
                               ^
   include/linux/minmax.h:105:19: note: in expansion of macro '__careful_cmp'
    #define min(x, y) __careful_cmp(min, x, y)
                      ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:16: note: in expansion of macro 'min'
     return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
                   ^~~
   cc1: some warnings being treated as errors


vim +118 kernel/sched/fair.c

   106	
   107	/*
   108	 * fits_capacity() must ensure that a task will not be 'stuck' on a CPU with
   109	 * lower capacity for too long. This threshold is the util value at which if
   110	 * a task becomes always busy it could miss misfit migration load balance
   111	 * event. So we consider a task is misfit before it reaches this point.
   112	 *
   113	 * If there's a pressure on this cpu as returned by get_actual_cpu_capacity(),
   114	 * then use it as-is without threshold as this is a moving target.
   115	 */
   116	static inline bool fits_capacity(unsigned long util, int cpu)
   117	{
 > 118		return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
   119	}
   120	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
