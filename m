Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360441;
	b=psAra5WHnA7f3WQSKWDicgUrkhiJrHweG4g76nZ9lbDPZkQVNQJS12DAP8cJihWG4qeo
	 kUht3Dzwdglo+mV2Af/LJBVKw2B17L34Q2GvfipjfeXMB3b0777y00EgeUSQYSu3ojVZn
	 bx+vELJUENPIv0pPcMaR8zUCQFbc+UA4DwWUkSRhTDxUT2vfpaK2/yqcON0Lxp541VDbJ
	 x14VvviOwFXyWaV7zn8TXgGlOAjpJlLIxndFDf2GQLqyj/ojYOlvp84gkjPBsBAmJXQo7
	 rBq0SBcJ8Megh3U6TtBGUL/Z4PDdL3geBrBFRLIH2zgND+AEScIV+uIO+wK8HWMP9oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360441;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=5YNVUtxjyChI70LrpYiR0sVbRu2Z6NSUx+KBS7ICh3I=;
	b=jaPd489XSjRQS0atNw0qJ7opG4KmcPIUCH9hsxnol7xv86b6RjGriXTTrB8uET30r8Ww
	 plqXyWdn21GWFDVvPWabrBg85yuC8mb77RB3oHPpcSfvfaGDqh3sXEvExxQ+/sS66a8S5
	 PpOwE14Htl+tFbhH7x7h+GdVMM0ctkjMiQuPkFfQyo45NBF0nAliFI6RsiLObSM6pQ6C2
	 c+uMssCO+8s0lcxfCKh6Z80fy/V8pcy4m0O2FrLIKXkxJZdEAebBRptCFNjxNP9yzrul8
	 VC84cekDqlP4umM9E8kkxpw3U7dlL9f5wymUEbHxLsSCpEq5Cq22OWenMapYmgMNUcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jEZlshdj;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02696606A6A7
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:00:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02696606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jEZlshdj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360441; x=1827896441;
  h=date:from:to:cc:subject:message-id;
  bh=5YNVUtxjyChI70LrpYiR0sVbRu2Z6NSUx+KBS7ICh3I=;
  b=jEZlshdjxO6fG2CoTLyZFQdomZGUKf2Sk78vp8eZdxc7bZ5gCyAEUrLz
   Dsd68+vmIYMrWvLVq4oprVdtGFJsdp+uQpLO9vFs9NaB4Q2Y6RWW3pHVn
   tf+7c1JFNt8dVVd+PS9RyQZrSDGw7O+TwJ1CGuUw9+bdUb7pgSN5H5k32
   TZp+7jukaPdsruD1ONPTgwBP7VyubaH1S3SMEC7tkiOiCxE5dnrAgPfCE
   KQZe61EmcaoxzBGm/R/G7btEtjxEyieWIj5qLikdPFyWmGYNzyVCbkJhj
   hJAnkbVcPBIle2rHwLfJtnkIhIZ0uZIAIpzxPC5VhFNoBQ4LOVoTTD8ww
   A==;
X-CSE-ConnectionGUID: zapbOEZQT5yW/+uMizn3PA==
X-CSE-MsgGUID: Nedm4t9SRQm6YBta2m/AbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5413636"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5413636"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:00:40 -0800
X-CSE-ConnectionGUID: RYSrNa8FQtuChMUbgL9NAA==
X-CSE-MsgGUID: dQoRYdFzR8mYkIUwLZLphQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14156167"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 03 Dec 2026 21:00:39 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLPQ-000000004As-3Ool;
	Fri, 04 Dec 2026 05:00:36 +0000
Date: Fri, 04 Dec 2026 06:00:31 +0100
From: kernel test robot <lkp@intel.com>
To: Sean Young <sean@mess.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/rc/bpf-lirc.c:240:17: sparse: sparse:
 incorrect type in initializer (different base types)
Message-ID: <20261204055830.VxYkpYsF-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: f95a9f8472f97c30106513fc7494b7abad243949 media: rc: Fix use after free in bpf progs
date:   3 months ago
config: microblaze-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204055830.VxYkpYsF-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204055830.VxYkpYsF-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: f95a9f8472f9 ("media: rc: Fix use after free in bpf progs")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204055830.VxYkpYsF-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/media/rc/bpf-lirc.c:240:17: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct bpf_prog_array * @@
   drivers/media/rc/bpf-lirc.c:240:17: sparse:     expected void *__tmp
   drivers/media/rc/bpf-lirc.c:240:17: sparse:     got struct bpf_prog_array *

vim +240 drivers/media/rc/bpf-lirc.c

   228	
   229	/*
   230	 * This should be called once the rc thread has been stopped, so there can be
   231	 * no concurrent bpf execution.
   232	 *
   233	 * Should be called with the ir_raw_handler_lock held.
   234	 */
   235	void lirc_bpf_free(struct rc_dev *rcdev)
   236	{
   237		struct bpf_prog_array_item *item;
   238		struct bpf_prog_array *array;
   239	
 > 240		array = rcu_replace_pointer(rcdev->raw->progs, NULL,
   241					    lockdep_is_held(&ir_raw_handler_lock));
   242		if (!array)
   243			return;
   244	
   245		for (item = array->items; item->prog; item++)
   246			bpf_prog_put(item->prog);
   247	
   248		bpf_prog_array_free(array);
   249	}
   250	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
