Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043273;
	b=UVZSQoBalc6aIfKUz7Ntbbs2k6l6JS3rKtKkAUpa2rQASobWpwRxvwiSH6qRf7RZbc1P
	 k7ydDxe6MrB6Wl6RUYWikNI4S637K7j5Vd8ppSsDpZ1ptlYS4qxPcmgihyghrdLPkCKnZ
	 eB5MjFuey37geV4Halb8/KQd4ED9rzay4FhJDo99egsseon3aH4p7yE3P7KvXa4LKfepv
	 HsKpc47ZGzUkyHexD2iORQ+AHCTxuFd7K6Jthg8h1wdSqlzvnoWtR6o9kQ3KqqeZmmn8B
	 8MBFJJJQ1ThbJH4hAVOGg/XrPAUJrIFVFLNVAII03Z5NTQw71Ds/eTRhmGOXW7JSLgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043273;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=8PQVHw9tBFLHIjinFv4zhW0Nd8pFjwfOqGY0sr73p5E=;
	b=VISiT2dJRDJwAXsdzH/UfI6tCaZh4AAYAgl3kAnZiDu6ntFQBKf32CEhJTM5RjHwuMEV
	 lyzoblvPLbIajPtR7g3VIuHYHGRewl88+y2f2PKEnYoBUVynMPLatk0QfA+ixa6b6P5gm
	 exGS7yAzmqT5PRnrMCoS2uUK3xIeP2TmkTxOOqpG7J0Mff3LTHLg03lLH5rmqolo2aela
	 QuJC29VOSCQQbag80kR8Y2M09sTfSK/oO9cL2pvgKLQ9Ja8DCF8xHy0uLkhICDs5hEJBt
	 5wtBFWoh/LG4fK6LKM2ohX/IYgphR01XqWoHRM5Gu0uMdCzzIu0v2sm25wFbK4+SFrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gPSykOdy;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368CB606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 16:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 368CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gPSykOdy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8PQVHw9tBFLHIjinFv4zhW0Nd8pFjwfOqGY0sr73p5E=;
  b=gPSykOdyChu8CKc5izT06fTfi1tLsFcDVOrfEX9Hbm9x9jmTz/YWJpOI
   3ZXSacI9jToJfWGNLPKZQunkjo6fzN5GsYUnDh1WaE1l999BoodVrokK4
   G6fz6QT7qR5Qs8uefuMwUqbVSnqhp6kldxrWP1qIGF0ig8jurdeY17fvj
   w=;
X-CSE-ConnectionGUID: Lwh/5pN/QWe1wlRY/4+46g==
X-CSE-MsgGUID: EaKY20uxSaGnicBmmU4uSA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311775848"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:27:41 +0100
Date: Wed, 23 Dec 2026 17:27:41 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: "William A. Kennington III" <william@wkennington.com>, 
    Andrew Jeffery <andrew@codeconstruct.com.au>, 
    Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
    Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>
cc: Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
    Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
    linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec
 support (fwd)
Message-ID: <aad6607a-85b3-6916-490b-f2a3242ee6b7@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII



---------- Forwarded message ----------
Date: Wed, 23 Dec 2026 17:17:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec
    support

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261222015316.1546428-1-william@wkennington.com>
References: <20261222015316.1546428-1-william@wkennington.com>
TO: "William A. Kennington III" <william@wkennington.com>
TO: Andrew Jeffery <andrew@codeconstruct.com.au>
TO: Avi Fishman <avifishman70@gmail.com>
TO: Tomer Maimon <tmaimon77@gmail.com>
TO: Tali Perry <tali.perry1@gmail.com>
TO: Russell King <linux@armlinux.org.uk>
CC: Patrick Venture <venture@google.com>
CC: Nancy Yuen <yuenn@google.com>
CC: Benjamin Fair <benjaminfair@google.com>
CC: openbmc@lists.ozlabs.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org

Hi William,

kernel test robot noticed the following build warnings:

[auto build test WARNING on soc/for-next]
[also build test WARNING on linus/master v7.4 next-20261221]
[cannot apply to arm/for-next arm/fixes]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/William-A-Kennington-III/ARM-npcm-Add-CPU-hotplug-callbacks-for-kexec-support/20261222-015316
base:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git for-next
patch link:    https://lore.kernel.org/r/20261222015316.1546428-1-william%40wkennington.com
patch subject: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-randconfig-r2108-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223171135.Y8kbZoE2-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261223171135.Y8kbZoE2-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm/mach-npcm/platsmp.c:108:14-35: WARNING: opportunity for ARRAY_END

vim +108 arch/arm/mach-npcm/platsmp.c

94160556b49645d William A. Kennington III 2026-12-22  105
94160556b49645d William A. Kennington III 2026-12-22  106  static void npcm7xx_cpu_die(unsigned int cpu)
94160556b49645d William A. Kennington III 2026-12-22  107  {
94160556b49645d William A. Kennington III 2026-12-22 @108  	u64 *stack = npcm7xx_cpu_die_stack +
94160556b49645d William A. Kennington III 2026-12-22  109  		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
94160556b49645d William A. Kennington III 2026-12-22  110
94160556b49645d William A. Kennington III 2026-12-22  111  	local_fiq_disable();
94160556b49645d William A. Kennington III 2026-12-22  112
94160556b49645d William A. Kennington III 2026-12-22  113  	asm volatile("mov\tsp, %0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  114  		     "mov\tfp, #0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  115  		     "bx\t%1"
94160556b49645d William A. Kennington III 2026-12-22  116  		     :
94160556b49645d William A. Kennington III 2026-12-22  117  		     : "r" (stack), "r" (npcm7xx_cpu_reset)
94160556b49645d William A. Kennington III 2026-12-22  118  		     : "memory");
94160556b49645d William A. Kennington III 2026-12-22  119
94160556b49645d William A. Kennington III 2026-12-22  120  	unreachable();
94160556b49645d William A. Kennington III 2026-12-22  121  }
94160556b49645d William A. Kennington III 2026-12-22  122

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
