Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462349;
	b=ElTlixnMDSV69NQBDO0kvz4e24tEi/SJBTtMj/nroEwtClGEkuP+oIYD/aDtCxsoVtAE
	 7lnd4En4m9xq3I3xQsge1PHcmtBvrmAHXAyWBdR+sjhinqmxCSpsC7USOcDl5Wj3ONwW9
	 9aPmTrVO2OU0I0ML07zKz0LF6Y8Jw127YZEMDwkmjYkGt8eDTvEfTa+i7IqR6KtE9z3tQ
	 Yd4pFLsIh6TM2N34F6t7H+6QbGnmeWUI21+6ePvniKae6akFMhTsP6Bx9TCv1i/P8TkDb
	 v//lwxQqYT+4DgoZ9vaQ4b8Mxs4ri/ZnfZFEQrmJPu+ZkRiQUl3f9JCOnlm1SZIc0fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JcvW+v01vPGQYqUjsL6OvzmapsEjZEJVzs2totshAlo=;
	b=uEzkYgOOUFV99omW99dZ9678gLZEXZoYXDgLFtJi9bqkPDzPIG+mtTwAnHBflRetbBC3
	 BAYCNEAIUTjSH/Cs8XFuCj2bnbushpu22y046ZN7pIPProza661mSmgL0rymChBvs1ocX
	 EzxkJHOeqKgRZaxXEhDo3BHTF+CtWSS/Kisb8AAP79OvPT71rHIIDsWJQajYb5Gs3YO1H
	 QZMOfFU5pkdbIQyTaLfHI/xq78HrHMk3t+uCKvJcM3CTQgOXNUUAMQlo2bBnox09u2MJu
	 G9d2QFFJ9ytar0yB8T+P5X4dESEqL+/g5nuQJdgolsavtXm9HPXEI/Iw3A3ycPkbgzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TKGHc4MY;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98158606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98158606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TKGHc4MY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798462349; x=1829998349;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JcvW+v01vPGQYqUjsL6OvzmapsEjZEJVzs2totshAlo=;
  b=TKGHc4MYqlAKz8Nzz0Qu1iN5yIz4uIvT6CTJoc8NNZg6+c9dfrQPgW6N
   +XKlNeXNdXbApOI7OIWBeoYsVJQDxpQ0QsYJbDPMk9bFJC1bBKMdRjiHs
   FnDKqKxqRB+gTwkkVPVH7GeYRzo/AHytmKtoKVeBBDWz6IM+eKz9SplvE
   T8Z5aJVw1xmR365dGXcjmXeO8Ykwm1NToul5hVx80cYLIPOtOf/PH6XSM
   yoHJ9/oY779fLkPCzMq8l+rnKoYrGco2xJMzjV3Plva+yezos+pzGkhhM
   kMZWS6AL1HqGNw84yG32QEFRN9ehfZ2rLhHxYrH3bw4RXccBWs0hUnOBp
   A==;
X-CSE-ConnectionGUID: HFAJ0BhxRM+xhCKTQiXGgA==
X-CSE-MsgGUID: z63ys0lxRMO/e+sE4Zq+2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7340713"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7340713"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 04:52:27 -0800
X-CSE-ConnectionGUID: RzYYHTCKT6Su2zDgMTfjGg==
X-CSE-MsgGUID: A9nu2YbSSsiv+5Y3WavyFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="18039921"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa009.jf.intel.com with ESMTP; 28 Dec 2026 04:52:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiAD7-000000003jF-05Tx;
	Mon, 28 Dec 2026 12:52:21 +0000
Date: Mon, 28 Dec 2026 13:51:54 +0100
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
Message-ID: <20261228134945.fsvMq9tj-lkp@intel.com>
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
config: alpha-allmodconfig (https://download.01.org/0day-ci/archive/20261228/20261228134945.fsvMq9tj-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261228/20261228134945.fsvMq9tj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261228134945.fsvMq9tj-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/nodemask.h:92,
                    from include/linux/numa.h:6,
                    from include/linux/cpumask.h:15,
                    from include/linux/energy_model.h:4,
                    from kernel/sched/fair.c:23:
   kernel/sched/fair.c: In function 'fits_capacity':
   kernel/sched/fair.c:118:65: error: implicit declaration of function 'get_actual_cpu_capacity'; did you mean 'em_adjust_cpu_capacity'? [-Wimplicit-function-declaration]
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                                                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:35: note: in definition of macro '__careful_cmp_once'
      92 |         auto ux = (x); auto uy = (y);                   \
         |                                   ^
   include/linux/minmax.h:105:25: note: in expansion of macro '__careful_cmp'
     105 | #define min(x, y)       __careful_cmp(min, x, y)
         |                         ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:23: note: in expansion of macro 'min'
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                       ^~~
   kernel/sched/fair.c: At top level:
>> kernel/sched/fair.c:6244:29: error: conflicting types for 'get_actual_cpu_capacity'; have 'long unsigned int(int)'
    6244 | static inline unsigned long get_actual_cpu_capacity(int cpu)
         |                             ^~~~~~~~~~~~~~~~~~~~~~~
   kernel/sched/fair.c:118:65: note: previous implicit declaration of 'get_actual_cpu_capacity' with type 'int()'
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                                                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/minmax.h:92:35: note: in definition of macro '__careful_cmp_once'
      92 |         auto ux = (x); auto uy = (y);                   \
         |                                   ^
   include/linux/minmax.h:105:25: note: in expansion of macro '__careful_cmp'
     105 | #define min(x, y)       __careful_cmp(min, x, y)
         |                         ^~~~~~~~~~~~~
   kernel/sched/fair.c:118:23: note: in expansion of macro 'min'
     118 |         return util < min(cpu_rq(cpu)->fits_capacity_threshold, get_actual_cpu_capacity(cpu));
         |                       ^~~


vim +6244 kernel/sched/fair.c

8c1f560c1ea3f1 Xuewen Yan      2020-12-18  6243  
f1f8d0a224227e Vincent Guittot 2024-03-26 @6244  static inline unsigned long get_actual_cpu_capacity(int cpu)
f1f8d0a224227e Vincent Guittot 2024-03-26  6245  {
f1f8d0a224227e Vincent Guittot 2024-03-26  6246  	unsigned long capacity = arch_scale_cpu_capacity(cpu);
f1f8d0a224227e Vincent Guittot 2024-03-26  6247  
d4dbc991714eef Vincent Guittot 2024-03-26  6248  	capacity -= max(hw_load_avg(cpu_rq(cpu)), cpufreq_get_pressure(cpu));
f1f8d0a224227e Vincent Guittot 2024-03-26  6249  
f1f8d0a224227e Vincent Guittot 2024-03-26  6250  	return capacity;
f1f8d0a224227e Vincent Guittot 2024-03-26  6251  }
f1f8d0a224227e Vincent Guittot 2024-03-26  6252  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
