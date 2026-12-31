Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798743502;
	b=XbwE2mTOVIioVdHbzYMKDHGT5VL+vEN9kSZyek2fmUN9nuJpI40eam0tYhRyQeT4xmnj
	 Wi3bKos+WY0FJNx555qz1nzBsAcj99dryFN1EOfz6CwmhWd9Q7aT7mxJXO+xFdFmkvuqP
	 KqJBMFE/TBxcJEOIVFCiJqcbZR5C+YpzKyKc62aRu0XR+ghmOlr0Y3XvafwegGSXCfa6h
	 xDXkkb93r76uqU/E73k6h42WrhRb1thK6/K00IAtusopSzu2MpmTI2RSGkEgM8GYiuTR/
	 lUlKvttUg0Yykf4riGFNUpnXSoG91FL9S220dl20bY8kHOjwBLSiBbbJ6f0b+qpSJfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798743502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JDzBZC+0uqvrmY6gcPBPh4InJX8eqaly4JwKhjf0E/I=;
	b=G6J0Q3vxTTvUtO+MAR8KMpaJt7LJuHii9kJ2fE6v1TArVIc1m2G2ciNzxR8IiTqIbq2F
	 08zh9u4N4YYNhjd1ZT4HJ6rNUWSKPfBXEii2tx/Kns97xxtCeLNQG/Gm6vsLliWpRHBwa
	 Yu9f1vOqPnj95yT128AAbzBe0CSIYtpti08P8QKF5i5K5E53FTa1Wn41LWNVyVX2w2NRm
	 VY/7toMplLhRA9xeqg6URNxmwkXI10UX1Yl1zAnZxvoCJZzkAAgGj7EVevkel9di5OSTo
	 Uwuwf3GCgqJUmn9YPwIWMJx7+mcn+xD7psdly7EatZyIN8egIn1h6lglp23hOwNIQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IZyHtECw;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB81606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 18:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB81606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IZyHtECw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798743502; x=1830279502;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JDzBZC+0uqvrmY6gcPBPh4InJX8eqaly4JwKhjf0E/I=;
  b=IZyHtECw9QCqP3xtb0PnXI43XzmFy2b2yBjMp9wsGcyVhkBv66nkuF28
   oCzeoRW+jXsbaIgs1OROTl02eXcB7iMKEx5Q025gbaURlsJEqFShFiHfY
   9qgDn1kAgEJ8un0J5SbJ/4qMFtsa70hbAbtpb9utpm+O2uXHLtD+G8zBY
   561pnK5JPnzpT9iQui9oYs6b2BGufU7XZ0RL9EptdikjsktKxoMwMpE/8
   o6etTo0gtijd3pv5yy/tAjyxo2uu2KwtEJv6ZNmFxdoa11F1c53t9OQLZ
   QRXE9VuJatNLzRwxLOOIOKd4wNxhlhutJtz3JWUNH6bjpVzUZYWG4PZbW
   A==;
X-CSE-ConnectionGUID: 9ywQJZY8SF26jpCO1BduiQ==
X-CSE-MsgGUID: QbUuxa9dRQyMCIQ39mmUsQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7547089"
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="7547089"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 10:58:22 -0800
X-CSE-ConnectionGUID: mSplDr94R76xu2jqwH8dZw==
X-CSE-MsgGUID: RbJTXRxHSx6Dz1W3HA9xEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,138,1794902400"; 
   d="scan'208";a="21250525"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 31 Dec 2026 10:58:18 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjLLr-000000000Yh-3JED;
	Thu, 31 Dec 2026 18:58:15 +0000
Date: Thu, 31 Dec 2026 19:57:34 +0100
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
Message-ID: <20261231195105.EA7xeTO1-lkp@intel.com>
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
config: s390-randconfig-2200-20261231 (https://download.01.org/0day-ci/archive/20261231/20261231195105.EA7xeTO1-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 15.3.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231195105.EA7xeTO1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261231195105.EA7xeTO1-lkp@intel.com/

All errors (new ones prefixed by >>):

   arch/s390/kernel/ipl.c: In function 'do_restart':
>> arch/s390/kernel/ipl.c:2176:9: error: implicit declaration of function 'tracing_off' [-Wimplicit-function-declaration]
    2176 |         tracing_off();
         |         ^~~~~~~~~~~
--
   arch/s390/kernel/machine_kexec.c: In function '__machine_kexec':
>> arch/s390/kernel/machine_kexec.c:255:9: error: implicit declaration of function 'tracing_off' [-Wimplicit-function-declaration]
     255 |         tracing_off();
         |         ^~~~~~~~~~~


vim +/tracing_off +2176 arch/s390/kernel/ipl.c

7dd6b3343fdc19 Michael Holzheu    2011-08-03  2173  
b44913fceb1324 Alexander Gordeev  2021-04-06  2174  void do_restart(void *arg)
8b646bd759086f Martin Schwidefsky 2012-03-11  2175  {
3ab121ab186692 Michael Holzheu    2012-03-11 @2176  	tracing_off();
3ab121ab186692 Michael Holzheu    2012-03-11  2177  	debug_locks_off();
3ab121ab186692 Michael Holzheu    2012-03-11  2178  	lgr_info_log();
a795eeaf851b91 Sven Schnelle      2024-07-16  2179  	smp_call_ipl_cpu(__do_restart, arg);
8b646bd759086f Martin Schwidefsky 2012-03-11  2180  }
8b646bd759086f Martin Schwidefsky 2012-03-11  2181  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
