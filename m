Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287617;
	b=gSIrzzZ7T/YcCqKGLhqqi6hCMuudGyr61YMlVh2VeI9WiBSv0ztXV6o8SDuEZbtFhBRy
	 8+sqHhuzccafGsWosxm3ewaOh0BqWFGSSsxq5gIxCvVax8+ZZaLXA/g35cC4Sqj06wd8u
	 Z8mXKYVA7vDzleG9vFTjEQZmfspWRy5aWRODPQgBWz8Lrx+tP5Eyqg7jWMqLE6MXJnuoI
	 WhngfoHElhHGI5hQDGs3g1miBynT/BEQppfzatT7DPuHDotFU7VbLF1ySLoQrVVEkV3JW
	 4azzHVIYiL1IDIjB5suupFLagsm3S9iQyHzq2ZSiTdj7/3J9SARxV86L8UIpZlR4XTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287617;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=c8S8dhRbmorPM+Z5PPotca7INdAqGLrrrDPfaUPoKx4=;
	b=VzzgJJfQuu9Ie0cJPhqIYnybx3xoXRkfUgXDps97TLhSuvUpIpE6XozLdCRvup6f1PZ5
	 OYWkQB8i6LuQuaKN10kXI0LxAsUtOLB+28+jo7qUE6pS/0N9GEWkGATfMMGT4J4C07bMF
	 /6eKxpoRejWiiQn4qSexKVKVslV6ZZc/daDq0czBUP5dOrkcdXwiMx0Znj5O9Dg6608zS
	 8pBP82dsn5vTAdT3c17Fim5zuieOnaHAVZhzor0kfRNRzb/lWzg4tWCNsL48CfI5Fvmsl
	 Gn8nv1KH91mMqoh41rbJpj/mHh3OBVJI4oeqsMzNCcXY85yGazfTUOZtki747uFl0Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SV6okm4H;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C65606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C65606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SV6okm4H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796287617; x=1827823617;
  h=date:from:to:cc:subject:message-id;
  bh=c8S8dhRbmorPM+Z5PPotca7INdAqGLrrrDPfaUPoKx4=;
  b=SV6okm4HoIMTNZ8VXYNJaXwAZcTuxGyChzq9eHVUe8Yl5HvveLPMzig1
   fX/7txzt6aNPblg5u3vIlLI/qdjyQ4yikw3E4gWGzR87UgxmWgojYoEIL
   He7JG2m6sWRG8a5c2KaO8PHfaVrLlfGHp1Gd0jH3zULuEOvve7WeCY88s
   kZ5RbFM40YUpPRoof3C2HeGwD5uIRMJ3K5FBv7acr416kVD/hZD76DtL/
   0Ys34qUsTdMqyioxg/AD3lgHydpYpJuiGb1OK/CXWTaSD1TEZ3JaL5oLV
   7Vm7tHUjNVusxMFBqFi4c1T6Nr8dYihgvl07FO6CPV3FVnnr+EjgMff+3
   w==;
X-CSE-ConnectionGUID: CVDs0ga1T32tMxDLQ40JfQ==
X-CSE-MsgGUID: 3k30s0e3Sfm/IVsEh39zag==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5234330"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5234330"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 00:46:55 -0800
X-CSE-ConnectionGUID: lZopegklSXKfLU/GdqjIJw==
X-CSE-MsgGUID: TjCTlnqSR4e7WEC6KE+gFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13685636"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 00:46:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ2So-000000003dc-1SXd;
	Thu, 03 Dec 2026 08:46:50 +0000
Date: Thu, 03 Dec 2026 09:46:11 +0100
From: kernel test robot <lkp@intel.com>
To: Richard Fitzgerald <rf@opensource.cirrus.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Mark Brown <broonie@kernel.org>, Takashi Iwai <tiwai@suse.de>
Subject: sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203094248.DcCJc6HG-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 191a27faf53edf9e9101901e402bfee49c44073c ASoC: cs35l56: Create debugfs files for factory calibration
date:   1 year, 1 month ago
config: m68k-randconfig-r2302-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203094248.DcCJc6HG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 191a27faf53e ("ASoC: cs35l56: Create debugfs files for factory calibration")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203094248.DcCJc6HG-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> sound/soc/codecs/cs35l56.c:1018:10: sparse: sparse: Initializer entry defined twice
   sound/soc/codecs/cs35l56.c:1021:10: sparse:   also defined here

vim +1018 sound/soc/codecs/cs35l56.c

  1013	
  1014	static const struct cs35l56_cal_debugfs_fops cs35l56_cal_debugfs_fops = {
  1015		.calibrate = {
  1016			.write = cs35l56_debugfs_calibrate_write,
  1017		},
> 1018		.cal_temperature = {
  1019			.write = cs35l56_debugfs_cal_temperature_write,
  1020		},
  1021		.cal_data = {
  1022			.read = cs35l56_debugfs_cal_data_read,
  1023			.write = cs35l56_debugfs_cal_data_write,
  1024		},
  1025	};
  1026	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
