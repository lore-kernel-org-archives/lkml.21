Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796277122;
	b=J5HaPhdUazbbMooVht97SlbSpQd2euXJfWGsfpFXqbm66lEOiqex+m/emO3hSeYKMq9r
	 jBoPlijKiMmGV/uiOyCgo5CrTt0eWUOxcHoJIA7kJOQSENGrUeH0U3hECO7n/4r+C3wuU
	 0jv9ZtGdkP3//HYbHwehqjMED7yy5oed8PvkMhpBGGQpvf3DwHNVYn3qDqb617Y3dFDYf
	 BqCZNqFwH09HaqzCO5ytBwZ7vZNegHRkViUVotmuVNoWu3WBl3dSNfkEJxXX/s56JA4rj
	 9yzPz82d874oK6Vhn6L+PRA+iCkc9bCeq/1Z7eMBSZ8Up6A7w7XfKxnGSfv5Lh15AEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796277122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
	b=Esu2OEXrlIS9zhgeFe9ABFYxqRIqMdapdRAWhrP9avQ2YmUGvMoSKklO1biKBbE+aNC1
	 glpxdoolsOkBT1l8Q4VaMUe71UdZiWsfkXcS8YymEHgh7XiQxozM7LPhTwqoLF6vBBiJb
	 ihb0+cp6T0Ar+4wWp9kJUlN3xnIq5PR4iv62/dfuukVp0RAH2Qp0YWpiHYky+cOJnua96
	 4ni1WqGwsQI4H3jkOvg8CNA0twNP1Wmnk10GuH9+wXKleQs/k4araiBsG+Tx84bVMqdV+
	 /KEhInIvMC5AM7Ucb85r709Nv6gmzcha6EuN0wKwTHEhB1pMSv9Gm/6zZHAVmsOjOHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P3tnIBDm;
	arc=none smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8DA606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P3tnIBDm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796277122; x=1827813122;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=7IBGHUpdgqxlG8Ib4SYPgG9YymN1D+dfFEnn8TwosIE=;
  b=P3tnIBDmS64LpiwOsr+E1TPyyLq16qenvPNCWWdwBuGcjY7ym7H2qmep
   ajUhr7n9OqWXvJZ09+zqxqzrsx0NnLGbXhxyv3VYG90X8veCuEqNxTDas
   +1KYBX66B5kKE/7vtTvPg92S/KfoAsfO49kob6+C+QFD1+Epb/YWrXfnC
   uD46XeeFB90ozh/xKZlx4n5OQ41AICjNl4VSgQ72Kbk5HPa1D0BN4ri11
   RxuDEa5sARNbJpcZ/YAyb0sgqynM+cOg55AfIXAkqHp4QUI2LbSVMumMT
   xbklQCxUUG9036Ym6dVxJjiffYCGoyjphqw+i1FqJQ6x1PYw1FPmsGlIz
   A==;
X-CSE-ConnectionGUID: YO7sVXNFSweg+z2vCQNt6g==
X-CSE-MsgGUID: eBzvUhT3ThGoN4woll/4LA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5126278"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5126278"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:51:57 -0800
X-CSE-ConnectionGUID: JJ/tFzfRRayavg3o64vK1g==
X-CSE-MsgGUID: Og8FnRNITseTdAo1xT60Ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13704351"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa002.jf.intel.com with ESMTP; 02 Dec 2026 21:51:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYzjR-00000001h0d-3LC2;
	Thu, 03 Dec 2026 05:51:49 +0000
Date: Thu, 3 Dec 2026 13:51:30 +0800
From: kernel test robot <lkp@intel.com>
To: Shivang Upadhyay <shivangu@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com,
	chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com,
	jpoimboe@kernel.org, peterz@infradead.org, shivangu@linux.ibm.com,
	ardb@kernel.org, will@kernel.org, sv@linux.ibm.com,
	joe.lawrence@redhat.com, song@kernel.org, mingo@kernel.org,
	mbenes@suse.cz
Subject: Re: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
Message-ID: <20261203134446.vzB3KVC8-lkp@intel.com>
References: <20261202074059.899491-11-shivangu@linux.ibm.com>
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
In-Reply-To: <20261202074059.899491-11-shivangu@linux.ibm.com>

Hi Shivang,

kernel test robot noticed the following build errors:

[auto build test ERROR on powerpc/next]
[also build test ERROR on powerpc/fixes linus/master v7.4-rc5 next-20261202]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shivang-Upadhyay/objtool-Make-symbol-offsets-section-relative-in-linked-objects/20261202-131048
base:   https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git next
patch link:    https://lore.kernel.org/r/20261202074059.899491-11-shivangu%40linux.ibm.com
patch subject: [PATCH v3 10/11] powerpc: Always build objtool for powerpc
config: powerpc64-randconfig-1001-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/config)
compiler: clang version 18.1.8 (https://github.com/llvm/llvm-project 3b5b5c1ec4a3095ab096dd780e84d7ab81f3d7ff)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203134446.vzB3KVC8-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203134446.vzB3KVC8-lkp@intel.com/

All errors (new ones prefixed by >>):

   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
   ld.lld: warning: address (0xc000000000000100) of section .text is not a multiple of alignment (4096)
>> make[4]: *** [arch/powerpc/Makefile.postlink:48: vmlinux.unstripped] Error 255 shuffle=359930169
--
>> vmlinux.unstripped: error: objtool: _etext(): can't find starting instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
