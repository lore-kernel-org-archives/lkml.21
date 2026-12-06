Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556477;
	b=atueWDgbw5WWQQyXECm5iEEznU+bicESrmv+ux3ZtRKXi/vp1CefTE826gaG/l+erogH
	 KNj71XzRHkO7JZM3N7gVo5K8HA2BtCGY0Ar2bZsP6kNRBsKSEmzmyWbKEIq5W3N1WFYIj
	 0iem9uShy99jZXerZ+8br4x8naFrWxG1fxUBpQKYrk5bRlsoveJn0YICpB9oSJ64qrP5W
	 IHuoStwIHNKak1LxKKaUoHVQasQFmSkVkxR7W2upnuz6V8+wXGA8fbjbxhHTTJgu5CRyA
	 ZE788ZL5ilyIjIZXAlliNI4zPP4YIvEJOxHfiZdwiHAxiWHhumwnsE89yxmhznHIF+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=8EskSU1sZ5H/b/Hfczokkbllbv4RvKPMWkRJdJxjfWQ=;
	b=KR8CGuc5YkuJiWMByz8Kbn1G0xJzpMs+9hZE9G5Z7hVTBvlpQBB430vdtpwqse5C3w02
	 l13lRILldNG8pKQY5hWMKe6fnm0Yh4b1yZTXWJpmndjTETS4n1cbWodPZwObmjWQCV1gA
	 jTsEJ2gdTcwDNOQqAc6qOkN1elI0rGzEssdw7Wulb3NO7GhAhIZt8jekjuPy20pndLrVU
	 qX3GkHSnzq/P2Sk79lMJLcT/cMqT6WLF6FUgCNnxBKfDVdH2fuYWL3R7p+/vP/ZswNxAL
	 uEU/80HayiRg4N0o9WDoqzGlEDi8AXMMyLRFhfqYCmTobvYt+IUQMZoUIIngEy9Usew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9kpGX6O;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44463606A69A
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44463606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U9kpGX6O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556477; x=1828092477;
  h=date:from:to:cc:subject:message-id;
  bh=8EskSU1sZ5H/b/Hfczokkbllbv4RvKPMWkRJdJxjfWQ=;
  b=U9kpGX6Ou5pSc+kajbWXpRk2HBa9VnQHUKlIWEuq/oMVj+33d6/9AT02
   qv3HBo8Zl6vUMDdoMChSelvVQAkmFQT2Aasd6xGT7kWcqKf4Li0OT+vlm
   LZwqtd94hN2hpWTaYY2gMZQJbmtdX5u4vWUlGfW/CIEz1C9LCy0K81LJ+
   qznhNFhL4iG0A0K+oidFp9zQRBFu4sg1/bkcnLxZwVsgugQcuVp5tenSf
   TwoOCrMIUR0kxyJXdvNyjbWSjgivWQq5uzXk4QP+7gg+SnHZBdmv6Q/y0
   Hqaz8WS00Fnfz3I4dKIVDyxuqIJItEtcKucnzg0wNcmDIWLHc7+ZZCOSH
   Q==;
X-CSE-ConnectionGUID: YYmBz+u7SzSduFuNK8wujw==
X-CSE-MsgGUID: ZcHLnm5UTsKopkeNchv0+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498653"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498653"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:55 -0800
X-CSE-ConnectionGUID: M/qXHnGoTIyK1fQAS9UzOw==
X-CSE-MsgGUID: FWfkOgCOTZS84UNQ4eFVUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804012"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004ty-0zbk;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:34 +0100
From: kernel test robot <lkp@intel.com>
To: Michal Wajdeczko <michal.wajdeczko@intel.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse:
 sparse: incompatible types for 'case' statement
Message-ID: <20261204130544.ubpg1LVQ-lkp@intel.com>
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
commit: c352c0bd4e092a2a005c6810477f54ca502d7f18 drm/xe/tests: Add Kunit tests for xe_log
date:   4 months ago
config: powerpc-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204130544.ubpg1LVQ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204130544.ubpg1LVQ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c352c0bd4e09 ("drm/xe/tests: Add Kunit tests for xe_log")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204130544.ubpg1LVQ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/gpu/drm/xe/xe_log.c: note: in included file:
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/abi/xe_log_abi.h:183:9: sparse: sparse: bad constant expression
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c: note: in included file:
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
>> drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: incompatible types for 'case' statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/xe_log.c:48:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement
   drivers/gpu/drm/xe/tests/xe_log_kunit.c:30:9: sparse: sparse: Expected constant expression in case statement

vim +/case +30 drivers/gpu/drm/xe/tests/xe_log_kunit.c

    24	
    25	static const char *component_name(u32 component)
    26	{
    27		switch (component) {
    28	#define make_component_tag_case(_CLASS, _ID, _TAG, _SIG, _NAME) \
    29		case XE_LOG_COMPONENT_##_TAG: return _NAME;
  > 30		DEFINE_XE_LOG_COMPONENTS(make_component_tag_case)
    31	#undef make_component_tag_case
    32		}
    33		return component ? "???" : "";
    34	}
    35	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
