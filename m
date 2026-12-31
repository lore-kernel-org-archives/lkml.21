Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741582;
	b=HvNYK2T+fm65mWJ2r3O1OgPNC+JXyFAIx1Et+V3a0AgDqNgIVsaoVYWzHk4Xkdq5GX/5
	 EKiKG5Qj6rED6iSWqE6IHraEqZr/SJZFhdiqssSL2Nt3M8tHHSKLMf+nHwRbrIA7TeDVe
	 aHcscqSGjayeSJP10yUr8IkvYtImke42jAntApR9zsJn89A2BLa/g0MVaPNbLtUqTc1qp
	 tHTli9KM8sXCVPqHAjVroWX8GfPdbSNGirYrzf4KP+LA9AmqZ9DVWwLw0c+6PLSaakgCz
	 7Mi96wWxp7UXTC1zebl+pf6zihrzC1Am4tJYAdYC5FvoR0kfN6OZoUTxOgzV9G5UeDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=mUmPv9RpgquSRfcegwElo9eu4r9i0W9dq67XOL73J+o=;
	b=rSReLmqoMa2SoxPYKdKmMdK2VxTme8FPvTYRWhNstCFDpdLGxh1Ned6qXv6C03z2RTJZ
	 tdNYpWXYGtx7mf2GK0jn09O74FvNwS+wS3QhD8FlmgtWSfNPn5FHIXJKFip0LvBIL5R5l
	 roVfxDeiiqX+lrrLuiqMqq42btkmXQa9OOEYh+usdwLQKYxVpGjUQwWVKFmCzLvgG0Wms
	 5CRZ4ScOq+XalRIgoY9xIaWLKa5kIdhqY1VWHcmZDT5FQC9XhhiOXqH8VeuD9iYw1YSvj
	 m3e6BLdAVt3TGcUZ9VMz3TPSqwIWEiKnR/gkt2zvR+KlaghHb/KA0B7xPm1C+ixCb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lteKrsjv;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A701606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A701606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lteKrsjv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798741581; x=1830277581;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=mUmPv9RpgquSRfcegwElo9eu4r9i0W9dq67XOL73J+o=;
  b=lteKrsjvD2rp/GcurIF2JNPpQnGstXRhScW4SLaW/8cXmbpz+LT6TKhi
   RSOgVphLFTR3Hw9WYAIBHdrwemdxuvDCY9Ta39qMD3VvHyCGAXP8iQzvO
   H7mErN0GDl94Tg3xF7U6WYwd8nMZrSng1rpPn5PbvoOU6xWjZmOFDo4FS
   xS7e1XgPstcN5SFG9euF/PTBxECvl3gZz+jl8msdBigk2uPux0LxAFKt6
   0KqcEjw20ZctW/DXnJwsHARFaZWEVh4T07N7inoLm9xlW+NzICYEEbEY7
   6dqdoqJ9upBdV1QjA+/8dHFgJeMUsVc9nJJf9PU+TuFO2VweK8LwUB6sR
   g==;
X-CSE-ConnectionGUID: 8CZAmr9lRb2PuWziIaxgmA==
X-CSE-MsgGUID: SBq/HT+7RHOHdgOq3N6RrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7560559"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7560559"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:26:21 -0800
X-CSE-ConnectionGUID: oKCDvFPNT6udSVRCyzR1KQ==
X-CSE-MsgGUID: g+h8q1aPTbSRv9c4bhG5Ng==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="20863612"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 31 Dec 2026 10:26:16 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjKqs-000000000Xb-3FQj;
	Thu, 31 Dec 2026 18:26:14 +0000
Date: Thu, 31 Dec 2026 19:25:22 +0100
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
Subject: Re: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231191509.fIqhlpxI-lkp@intel.com>
References: <20261231105725.293069-12-david.laight.linux@gmail.com>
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
In-Reply-To: <20261231105725.293069-12-david.laight.linux@gmail.com>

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
patch link:    https://lore.kernel.org/r/20261231105725.293069-12-david.laight.linux%40gmail.com
patch subject: [PATCH next 11/11] tracing: Remove trace_printk.h from kernel.h
config: powerpc64-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231191509.fIqhlpxI-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231191509.fIqhlpxI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231191509.fIqhlpxI-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/powerpc/xmon/xmon.c: In function 'xmon_core':
>> arch/powerpc/xmon/xmon.c:498:21: error: implicit declaration of function 'tracing_is_on' [-Werror=implicit-function-declaration]
     498 |   tracing_enabled = tracing_is_on();
         |                     ^~~~~~~~~~~~~
>> arch/powerpc/xmon/xmon.c:499:3: error: implicit declaration of function 'tracing_off' [-Werror=implicit-function-declaration]
     499 |   tracing_off();
         |   ^~~~~~~~~~~
   arch/powerpc/xmon/xmon.c: In function 'cmds':
>> arch/powerpc/xmon/xmon.c:1110:5: error: implicit declaration of function 'tracing_on' [-Werror=implicit-function-declaration]
    1110 |     tracing_on();
         |     ^~~~~~~~~~
   arch/powerpc/xmon/xmon.c: In function 'dump_tracing':
>> arch/powerpc/xmon/xmon.c:2584:3: error: implicit declaration of function 'ftrace_dump' [-Werror=implicit-function-declaration]
    2584 |   ftrace_dump(DUMP_ORIG);
         |   ^~~~~~~~~~~
>> arch/powerpc/xmon/xmon.c:2584:15: error: 'DUMP_ORIG' undeclared (first use in this function)
    2584 |   ftrace_dump(DUMP_ORIG);
         |               ^~~~~~~~~
   arch/powerpc/xmon/xmon.c:2584:15: note: each undeclared identifier is reported only once for each function it appears in
>> arch/powerpc/xmon/xmon.c:2586:15: error: 'DUMP_ALL' undeclared (first use in this function)
    2586 |   ftrace_dump(DUMP_ALL);
         |               ^~~~~~~~
   cc1: some warnings being treated as errors


vim +/tracing_is_on +498 arch/powerpc/xmon/xmon.c

^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  491  
f13659e0b390754 arch/powerpc/xmon/xmon.c Anton Blanchard      2007-03-21  492  	local_irq_save(flags);
a71d64b4dc40678 arch/powerpc/xmon/xmon.c Anton Blanchard      2014-08-05  493  	hard_irq_disable();
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  494  
69393cb03ccdf29 arch/powerpc/xmon/xmon.c Christopher M. Riedl 2019-09-07  495  	locked_down = xmon_is_locked_down();
69393cb03ccdf29 arch/powerpc/xmon/xmon.c Christopher M. Riedl 2019-09-07  496  
aaf06665f7ea3ee arch/powerpc/xmon/xmon.c Naveen N Rao         2019-06-27  497  	if (!fromipi) {
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02 @498  		tracing_enabled = tracing_is_on();
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02 @499  		tracing_off();
aaf06665f7ea3ee arch/powerpc/xmon/xmon.c Naveen N Rao         2019-06-27  500  	}
ed49f7fd6438dcc arch/powerpc/xmon/xmon.c Breno Leitao         2017-08-02  501  
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  502  	bp = in_breakpoint_table(regs->nip, &offset);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  503  	if (bp != NULL) {
59dc5bfca0cb6a2 arch/powerpc/xmon/xmon.c Nicholas Piggin      2021-06-18  504  		regs_set_return_ip(regs, bp->address + offset);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  505  		atomic_dec(&bp->ref_count);
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  506  	}
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  507  
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  508  	remove_cpu_bpts();
^1da177e4c3f415 arch/ppc64/xmon/xmon.c   Linus Torvalds       2005-04-16  509  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
