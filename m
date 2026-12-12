Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110947;
	b=iOzJRrXPVxm65yzGQY3ITZZpOHZfwyRg8Ly5ng/vJS/ujcavQdS3LwT+SHaVJkOcMBpW
	 1SDfqcEy0c65MqVODLwJwrX1yfg7wWRU001rpvpfeLJUiUICicA4+AEUKRQmB09Da93yh
	 mW6oeNbmhg0p7XrXNCSzxzstNVa7jyY0JJt+JNHq5u+fc+nN0XVctm8lIEV2oy7rLNHJe
	 dk6H+NA2+mF1pMlmnhKV4CJS2JJQZsx58KuINFmFckVPB0dFgBbVDQTJ157plVdlSAqRK
	 3WzlGYEpOLHrMFGJRrQvns2aDjbWDMBLi9nJr3f8sEUbFMMpC41MHo35TJVnmrrkl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110947;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=m+RgHExUyYqEwf9Uu2QwYEaBlzfNWYor+0pdWthK6v4=;
	b=MUUeIJc+5zELfRU9vpwsnaVucjcHToYhpxizOTgwuht/Z/DcWrDaDJEpXgPvo9N/hNWF
	 Th92aEZaP9u6ihH+ZWFE85tSqZDzNnndCKnMImuSF1ls5iSXsFH2+laF1BeJrWfLT0DD7
	 xssKu9V0oQ0g+qNQlpszul/VIy6kWMD30NTBIj30slxoD+kO7wpImRU9qVGaEWI1h53Rj
	 Fzi7MrypR/GtL0n8qO03DETGva9gZsT2uAaPCteFoFWDf1RLlxWv0BZZYcP4tbLZCf9BU
	 jozqAlt4nn5nnMCXxkPfdIjD0S/mA+rTZChnCZf275P8VQXLO2FEhfd/GUcTO82gJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpPRFRio;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA325606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA325606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpPRFRio
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797110947; x=1828646947;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=v3J8p9UBjZE6oD7Ux3xmXoDC8WBQhM+i1iRvn62jho4=;
  b=HpPRFRioPrZVjhW11IovSes+ujbGMDm7AWF7x727W4DrsgmjEIs3ePoH
   zu4OTngKPgJIvTQoQ37M/84n9rYrlI1zaSDIQE+uwVnKbRSjrqsMl6gme
   RmKBk5BYg86tUykckWLSzLLN08v9t1EvYFJTEOZsYsvUNEtAJ30ePebEy
   XEFqyvFBIpyZP7mWjhWNF86av0Yjg5zDSCJEUZoMUsZ973K2GqWmQYjxQ
   +0yk0KcSJc7mQkhA96Po94WrsRFqdfVK+02MCHWqoLFilAC4ILSStK8j3
   8S7kppDkDM4iy8VU02ALwgtJc5pl7oThRRzeHRmafHi91SB0EEM8OPxun
   g==;
X-CSE-ConnectionGUID: NaJf7lkyQ/qFayi6lnJAUQ==
X-CSE-MsgGUID: ID2RambyQzan4N4i6Goh2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="918519"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="918519"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 13:29:06 -0800
X-CSE-ConnectionGUID: akLaVftpSCiqz7SVI8k6rQ==
X-CSE-MsgGUID: ClgAcxC1T/euwrBU9W8Cug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16171434"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 12 Dec 2026 13:29:04 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcUeM-000000002Ed-0Zpp;
	Sat, 12 Dec 2026 21:29:02 +0000
Date: Sat, 12 Dec 2026 22:28:57 +0100
From: kernel test robot <lkp@intel.com>
To: "Thomas =?utf-8?Q?Wei=C3=9Fschuh"?= <thomas.weissschuh@linutronix.de>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Thomas Gleixner <tglx@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed
 binding to STB_GLOBAL
Message-ID: <20261212222403.fiNPujte-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: dce21fb3d570169388e2e9d8a60e8d42c1c82a51 time: Respect COMPAT_32BIT_TIME for old time type functions
date:   5 months ago
config: i386-randconfig-2105-20261212 (https://download.01.org/0day-ci/archive/20261212/20261212222403.fiNPujte-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212222403.fiNPujte-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: dce21fb3d570 ("time: Respect COMPAT_32BIT_TIME for old time type functions")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261212222403.fiNPujte-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: <unknown>:0: compat_sys_gettimeofday changed binding to STB_GLOBAL

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
