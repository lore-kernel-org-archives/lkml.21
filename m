Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798744766;
	b=T8qZveINRMTno33xbzLVwZ6yRydLFTHqwVpzswgGYxjfNC7sdaO1hQxIurcnGDghyeCg
	 CkaE0u//2NQ3RW2qGhI4fHcjfTGqjfsqco4Iz8cjsAQE5tMdcvlWMAqiO34XFohEdrtba
	 zs+PJJd+A1Raman/kaO3+6106Xzc8llf35BpZtVp3eyEP9szMF2J/vm3F+xAVAgY0Z2GX
	 I2VwDvSz7rARyqDAJLwLf5N6Oo8e7+LuC7I8+8FimpZPRR0xLHX6DSp6/WHBqiu0CAiQd
	 XFguTrKWyZioY3UJPQlRHLRMrCKOpF3gFC0j81mpHtOyoIKKwQDYVn1SrE9/DstJCsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744766;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ed+57N6L3XntjkGN+a7pGANSIHAch+anD5rSCBgWJPk=;
	b=lY6BOQXPfRTuCqpZ0W/ulFtYy/MJ6SuZbJ/Xjr1WI55/6OamCQJFBmWdUTrVqvgi9UMX
	 6VrLXP75ADj/7YaUYaZl4nb16FifrLd9Tru0kgLOMgB2bhC+ZWIjiSoM4XsKxhI0raoJy
	 9jl4IxGm4y6QokhajXQ6AVh1VzQx3PFQGrEaDIWRbuy92ed6Spu0I5dm9Ksi8p0qfWgF8
	 eAFgH8+s7KfSy6p1QLFpgEsYaVxUvde0Dzqmr4edFEZCvocGXmzYyGTPWsBmc5/yQp8D7
	 vpIMTZhEQZtprrE8qxGMttBTaP2hxQlzcRRhPXRs+GcIAf6DuICwLMP4jdY4Te+OmTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iBwxborH;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A044B606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A044B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iBwxborH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798744765; x=1830280765;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ed+57N6L3XntjkGN+a7pGANSIHAch+anD5rSCBgWJPk=;
  b=iBwxborH21hRVqGWMHX8bFqrC0Xof1Hw8IKbJdNYG+gk6KoPudMavJ/L
   hbSj+d/HkB7gRcXSRVgjbAOSylBBoWhS4SK5E/DxcxkaD0a3BFGQ6R+TM
   6bZonhzRHMobHg/n78D7wgB2ny06orX52eFW1LZ4bn2InLbOC0OoqGCrW
   7IlxELFVpWqemFfA3vNf65IGfXTK/v1dLX5iHGC+B7Y5xFn9DV/NS2Cal
   +U0i1X9zztydNGdHPj5CUnNGJCBXUfbNrwruK6mCD1LO09tQFrChu3EIZ
   xnlhSzpgYgOcrewBr56kdOmLVh96lt8XA+ZQZ0+YppnZiyDTBb2quSTtL
   Q==;
X-CSE-ConnectionGUID: Z4iJafUQSlacnjp5xPDZNw==
X-CSE-MsgGUID: jswXhCwfScqHpVb7FGbzPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7671393"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7671393"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 11:19:23 -0800
X-CSE-ConnectionGUID: a3bqaYowT/C8AC8aPw4G+w==
X-CSE-MsgGUID: +gbbyrTrRSC3zdM+mrpdVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21644191"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 31 Dec 2026 11:19:19 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLgC-000000000ZT-20II;
	Thu, 31 Dec 2026 19:19:16 +0000
Date: Thu, 31 Dec 2026 20:18:37 +0100
From: kernel test robot <lkp@intel.com>
To: David Laight <david.laight.linux@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Chuck Lever <chuck.lever@oracle.com>,
	Daniel Thompson <danielt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jason Wessel <jason.wessel@windriver.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	linux-kernel@vger.kernel.org, Mark Rutland <mark.rutland@arm.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	"Paul E . McKenney" <paulmck@kernel.org>,
	Puranjay Mohan <puranjay@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	David Laight <david.laight.linux@gmail.com>
Subject: Re: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
Message-ID: <20261231201156.9rR01cTl-lkp@intel.com>
References: <20261231105725.293069-2-david.laight.linux@gmail.com>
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
In-Reply-To: <20261231105725.293069-2-david.laight.linux@gmail.com>

Hi David,

kernel test robot noticed the following build errors:

[auto build test ERROR on cel/nfsd-next]
[also build test ERROR on cel/nfsd-testing trondmy-nfs/linux-next rcu/rcu/dev v7.4]
[cannot apply to next-20261229 trace/for-next akpm-mm/mm-everything tty/tty-testing tty/tty-next tty/tty-linus akpm-mm/mm-nonmm-unstable linus/master next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/David-Laight/tracing-Fix-nested-includes-in-trace_printk-h/20261231-105715
base:   https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux nfsd-next
patch link:    https://lore.kernel.org/r/20261231105725.293069-2-david.laight.linux%40gmail.com
patch subject: [PATCH next 01/11] tracing: Fix nested includes in trace_printk.h
config: i386-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231201156.9rR01cTl-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231201156.9rR01cTl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231201156.9rR01cTl-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:46:2: error: use of undeclared identifier '_THIS_IP_'
      46 |         lock_map_acquire(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:544:69: note: expanded from macro 'lock_map_acquire'
     544 | #define lock_map_acquire(l)                     lock_acquire_exclusive(l, 0, 0, NULL, _THIS_IP_)
         |                                                                                       ^~~~~~~~~
   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:53:2: error: use of undeclared identifier '_THIS_IP_'
      53 |         lock_map_acquire_try(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:545:73: note: expanded from macro 'lock_map_acquire_try'
     545 | #define lock_map_acquire_try(l)                 lock_acquire_exclusive(l, 0, 1, NULL, _THIS_IP_)
         |                                                                                       ^~~~~~~~~
   In file included from lib/test_context-analysis.c:9:
   In file included from include/linux/local_lock.h:5:
>> include/linux/local_lock_internal.h:62:2: error: use of undeclared identifier '_THIS_IP_'
      62 |         lock_map_release(&l->dep_map);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/lockdep.h:548:47: note: expanded from macro 'lock_map_release'
     548 | #define lock_map_release(l)                     lock_release(l, _THIS_IP_)
         |                                                                 ^~~~~~~~~
   3 errors generated.


vim +/_THIS_IP_ +46 include/linux/local_lock_internal.h

0aaddfb06882504 Sebastian Andrzej Siewior 2025-02-21  31  
91710728d1725de Thomas Gleixner           2020-05-27  32  #ifdef CONFIG_DEBUG_LOCK_ALLOC
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  33  # define LOCAL_LOCK_DEBUG_INIT(lockname)		\
91710728d1725de Thomas Gleixner           2020-05-27  34  	.dep_map = {					\
91710728d1725de Thomas Gleixner           2020-05-27  35  		.name = #lockname,			\
91710728d1725de Thomas Gleixner           2020-05-27  36  		.wait_type_inner = LD_WAIT_CONFIG,	\
dfd5e3f5fe27bda Peter Zijlstra            2020-12-09  37  		.lock_type = LD_LOCK_PERCPU,		\
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  38  	},						\
d8bbd97ad0b99a9 Thomas Gleixner           2021-08-15  39  	.owner = NULL,
91710728d1725de Thomas Gleixner           2020-05-27  40  
51339d99c0131bc Alexei Starovoitov        2025-04-02  41  # define LOCAL_TRYLOCK_DEBUG_INIT(lockname)		\
212b0f07cf02157 Alexei Starovoitov        2025-09-03  42  	LOCAL_LOCK_DEBUG_INIT(lockname)
51339d99c0131bc Alexei Starovoitov        2025-04-02  43  
91710728d1725de Thomas Gleixner           2020-05-27  44  static inline void local_lock_acquire(local_lock_t *l)
91710728d1725de Thomas Gleixner           2020-05-27  45  {
91710728d1725de Thomas Gleixner           2020-05-27 @46  	lock_map_acquire(&l->dep_map);
91710728d1725de Thomas Gleixner           2020-05-27  47  	DEBUG_LOCKS_WARN_ON(l->owner);
91710728d1725de Thomas Gleixner           2020-05-27  48  	l->owner = current;
91710728d1725de Thomas Gleixner           2020-05-27  49  }
91710728d1725de Thomas Gleixner           2020-05-27  50  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
