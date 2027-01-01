Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827535;
	b=22AGBcWejeR22G61/hWbNRGhkUzCOFNIryGc8iOwzLI57GaA/RXhHp7BdSHxych+29zb
	 nKyaAhrugJY2uTVpNNH5NHB+LpWAT/zT92hi1xDa9NVBk8uacsh8VWWvEu/JF8KbKDz42
	 Se1nLtpqp1+ns0ZtRmdby0QJnM95FVLQ9b/KxNacloxArYXXtwr1kIy89Ad0U6mb40ijT
	 b+byZcSuvXIo9kNoL6ZJcEWcfCn5udyptLZ1cXJ4P61qJLvCguEuZR/5w60X/9fuv/AIi
	 DI4KwGcq3Gw5WJdwWUKXMj0hOQYEyRBswvFCdVoWyRnDlnkTusmhnV2C8MKG8dy88xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=W5xGXgQxNZ79BAvXk0sHPxmHKNxWtYKEpmhd2zW0DSM=;
	b=1dIY0Q76IUzPDh4avXN6vXOHwbVFfCesQFfG7uNt0KWoBHzyBYlf5AYxxShWWmMHTSF/
	 JOpiKuBPvT6cqhDxfq3bBGIfXp/6kOmjJool6oIJrZIIsCmYRvFQ5El3hW/yNoFxy9X8Z
	 P57HxBpqEJJrAj7gYPPg/+XbOWubsKGPVpM7QJPlAJGwpmIIShEockrPz3n6cGCLwTxDy
	 FHNSapAMGS5Ezrj0W9USnxRTSERbbEaAH+eN4VW8hi5GGpcd/NvqhuAThngFz/680TCkO
	 PwNjuaby74FhlI4ZLG1WBtHtR3wR9vJm9aJppDEsTjl+oSGV225OKJ1r8ktuxcAhUMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5mQGoAF;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11575606A698
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11575606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K5mQGoAF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798827534; x=1830363534;
  h=date:from:to:cc:subject:message-id;
  bh=W5xGXgQxNZ79BAvXk0sHPxmHKNxWtYKEpmhd2zW0DSM=;
  b=K5mQGoAFhU7Mu/i72Dj0aIqpwOCgkwICB1Kd8HnwtWWXEOogDWnHNMNS
   7gLve+wGlT248yNUrBX7W6kSeyDVFlt4p64UDBDVBn3sYQ2lelLJkeFbc
   aeS9nqlGx5R0Se6VkBQpbWpXzWdGGKmcEq+6JHUwJBUCOGsKzFppAOQ5A
   yTRo4AMfKjhtmIxYpQu7rUc4YzMy054UIDwf2rpJL/kGmWonhWHUl08tj
   GW53mfrWu4RA2drOO8tlKZ0XbIljWcWwWT9dAZ9o+39YfGOttzhfrB1eQ
   eVQu8YJt8SVrFpxPnCtW/yYogATpKoFk/vGkMWNpWiXmkXUmzvYEzPH8E
   Q==;
X-CSE-ConnectionGUID: J65QNoxySQuYLW0X+jXnRw==
X-CSE-MsgGUID: 3Ixb2vH+SEKdvaFxRMj5pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7685193"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7685193"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 10:18:53 -0800
X-CSE-ConnectionGUID: 6oMLM1e8R2yQinWDyJml9g==
X-CSE-MsgGUID: PTs/SwaHREOIpyyoAY111w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21408640"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 01 Jan 2027 10:18:51 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjhDF-00000000103-2GfT;
	Fri, 01 Jan 2027 18:18:49 +0000
Date: Fri, 01 Jan 2027 19:17:53 +0100
From: kernel test robot <lkp@intel.com>
To: Petr Pavlu <petr.pavlu@suse.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Aaron Tomlin <atomlin@atomlin.com>
Subject: kernel/module/dups.c:70:1-20: kmod_dup_request_lookup()
 asserts &kmod_dup_mutex is held but lacks __must_hold(&kmod_dup_mutex) or
 __must_hold_shared(&kmod_dup_mutex)
Message-ID: <20270101191505.r1xaXWZj-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 5eecb11b543f9f417bcf0dea239ff99c6af65dbd module/dups: Fix use-after-free in kmod_dup_req lifetime handling
date:   5 months ago
config: hexagon-randconfig-r2105-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101191505.r1xaXWZj-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b2966e5ed3f91141d9dae4ebde87cb32d12a89)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5eecb11b543f ("module/dups: Fix use-after-free in kmod_dup_req lifetime handling")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101191505.r1xaXWZj-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/module/dups.c:70:1-20: kmod_dup_request_lookup() asserts &kmod_dup_mutex is held but lacks __must_hold(&kmod_dup_mutex) or __must_hold_shared(&kmod_dup_mutex)

vim +70 kernel/module/dups.c

    65	
    66	static struct kmod_dup_req *kmod_dup_request_lookup(char *module_name)
    67	{
    68		struct kmod_dup_req *kmod_req;
    69	
  > 70		lockdep_assert_held(&kmod_dup_mutex);
    71	
    72		list_for_each_entry(kmod_req, &dup_kmod_reqs, list) {
    73			if (strlen(kmod_req->name) == strlen(module_name) &&
    74			    !memcmp(kmod_req->name, module_name, strlen(module_name))) {
    75				return kmod_req;
    76	                }
    77	        }
    78	
    79		return NULL;
    80	}
    81	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
