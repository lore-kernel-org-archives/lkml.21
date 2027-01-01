Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792901;
	b=DCJSJgamHY00LcHReYV6UFUDh+ZEHQSKER7CzGcIZyhALDA07Mivk6Wa8w7ChisgvIpe
	 JwzI0GJWaLFCEbJRrVDN8BUC+99nwp56TkL2V+MnQN3KxORglDoc30iYQfnbtm4V9rgiV
	 LdQhcQaJpPpLNmx7elWyOUD2qGggGkQKwdexuYJ9YsSZ1tfgXhzsGkqukZgYzLKnTX9ni
	 +ChXo8hSNgEzjueuBBWctJBjtlnVUzuf+4piagFRVt69n854j1mgPThcY3T77OMu37/yW
	 n7oiZgkYT4DedauYfpiMzmZqn4+yurLy5lyb0pd8Pmx4KhsUqzD4MqYpkzqZ97S1KmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792901;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3AcrZuYOOl4FQWLActgIMA5182bAMrxxA9Wd73l60PM=;
	b=oKEspNQIkaT9HUoYL6eWGhVPSSa3/P4H7JSvaKM7m2CN7VEPoY98Iq1SRq0V+jdCADDu
	 uJm43TKdDjr6GJqa5lJAZAfmjmxhoikzc4VrYoHc3TqcQMlE1/07xuOHf/dqGFhAV/BSY
	 VZJL36Jg1TM+r0z7ljzhLE0Fxh9gx1V0UdjbF7cmWFqTEdIs1aI7Zs6qxAVU/02DQlZp4
	 3V7Wh8wcQLqC9dIGKe1B9agce24qPDL4btTorBoBtDjyRYjxM09Hp9GZu5IeYomN9neMR
	 X0EQkBevSkaHw0TWCn8W7EFDPoyCFwl81vtdxEKzpCdgJFQzlzfUSG6QHDIMBYeX9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSCQnFfa;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46D4606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aSCQnFfa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798792900; x=1830328900;
  h=date:from:to:cc:subject:message-id;
  bh=3AcrZuYOOl4FQWLActgIMA5182bAMrxxA9Wd73l60PM=;
  b=aSCQnFfa7ouv9a7AKgX80gCL7y9qd6MxeiEy2cVGfkzWiNow7lLBnBC3
   k3sJjqsN1pPQtQadax+jBvFnON/PCqrsnOLjLWdnYANhn5xxRkgYvjIaF
   dCqKvzCLvEj84+nqOWwWlu+DbyePKxsnuIfjV9P22ieqb73xZgq+m4v2O
   NLDVf9j2upYtVKSaeZFApFeLG11+SW2VnH7Tu0vNvyub62NmBNmxjOLAv
   FMmR4gksamg/GA6c7cAuc082M4ipq6GpQBtC+LToCrvtOffj35unaHLej
   hASmiMBJdt2VqjP0nokZHbVCoDG4ZLAyEQA9jhgeMPFPXvaLYUMHVVUnq
   w==;
X-CSE-ConnectionGUID: bj/RrXLvTsikhxyAr/KcNA==
X-CSE-MsgGUID: kXYwMPVyT4ykOs1I/XzXoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7603826"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7603826"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 00:41:40 -0800
X-CSE-ConnectionGUID: XgaQbO+GRtCbMtDjTkFjpg==
X-CSE-MsgGUID: Ki6MzNDsSJGriLHtVqLUfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="21346144"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 01 Jan 2027 00:41:38 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjYCd-000000000s5-3PxR;
	Fri, 01 Jan 2027 08:41:35 +0000
Date: Fri, 01 Jan 2027 09:40:44 +0100
From: kernel test robot <lkp@intel.com>
To: John Erasmus Mari Geronimo <johnerasmusmari.geronimo@analog.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: drivers/iio/temperature/max30210.c:166:1-20:
 max30210_autoconv_get() asserts &st->lock is held but lacks
 __must_hold(&st->lock) or __must_hold_shared(&st->lock)
Message-ID: <20270101093715.LpbpfFPT-lkp@intel.com>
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
commit: 748813403868b568b21f92591a47f24e704f1656 iio: temperature: add support for Analog Devices MAX30210
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101093715.LpbpfFPT-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 748813403868 ("iio: temperature: add support for Analog Devices MAX30210")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101093715.LpbpfFPT-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/iio/temperature/max30210.c:166:1-20: max30210_autoconv_get() asserts &st->lock is held but lacks __must_hold(&st->lock) or __must_hold_shared(&st->lock)
>> drivers/iio/temperature/max30210.c:184:1-20: max30210_autoconv_put() asserts &st->lock is held but lacks __must_hold(&st->lock) or __must_hold_shared(&st->lock)

vim +166 drivers/iio/temperature/max30210.c

   160	
   161	/* Keeps the device sampling autonomously while buffer and/or events need it. */
   162	static int max30210_autoconv_get(struct max30210_state *st)
   163	{
   164		int ret;
   165	
 > 166		lockdep_assert_held(&st->lock);
   167	
   168		if (st->autoconv_users == 0) {
   169			ret = regmap_write(st->regmap, MAX30210_TEMP_CONV_REG,
   170					   MAX30210_TEMPCONV_AUTO | MAX30210_TEMPCONV_CONV_T);
   171			if (ret)
   172				return ret;
   173		}
   174	
   175		st->autoconv_users++;
   176	
   177		return 0;
   178	}
   179	
   180	static int max30210_autoconv_put(struct max30210_state *st)
   181	{
   182		int ret = 0;
   183	
 > 184		lockdep_assert_held(&st->lock);
   185	
   186		/*
   187		 * Drop the reference even if the write fails;
   188		 * a later direct read clears AUTO anyway.
   189		 */
   190		if (st->autoconv_users == 1)
   191			ret = regmap_write(st->regmap, MAX30210_TEMP_CONV_REG, 0);
   192		if (st->autoconv_users)
   193			st->autoconv_users--;
   194	
   195		return ret;
   196	}
   197	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
