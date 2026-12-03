Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796284433;
	b=e0dNOWe+HqS8jaw8hN9IYY0crcocp0CsUhLuxZYlg4DOcPAB8FtdisuBc7bXWy5d0zOz
	 S/3XWpuD8ty9gtOlwLTPPuZdJCu20EByBSKO2Wt//sfNwnp96EKckQIO7wZFeFZMT1YwT
	 zxhHRjS6wxNYgXiqG2XymddQuIUz8lxMUc6wkWeZC9Bpe68zzqbZxwJo31qQLc0ASve5m
	 Cq+SfFJw3K6g0KNSKqMVp33+z39FbAB3r/hvG9Jv6CespGSMpsJUDcFTR/ZE6xPeL6Npb
	 IvVs4WOs4HhBqhtDWR45UrEdqt2XqQuQjgyFqLarnTZ/scoPDICYeFLPIAclrn1bXmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796284433;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=hyxfOVaqGOLLIJQjZHRfHUD6lyqw31RUyB10Whr8Fk0=;
	b=OfESTpICquCrtz72XxGdV02qypO6HmCwe7YPtdboaQiBScWEWnxq/yh9bqnUsaekeoEo
	 GJ9pe8PSSwM7r8Mz73F5mwJUEQSLaTyVZqBeDEWJ2bgbeJ+ysR5oyqo64TwEFkcm1uOrb
	 CNdg0GR9ePuXP2rVGv/7Op0eMWqw1erLW8o9YCZk4I/LLMTud+dWfP1f55pBA194WduRC
	 ZU/skCHo7TLchiWFDv9xeZZ566wU+UZCaMg5X4n+fSAefXkTW7qgv4EdHnmsPw3JB/3ps
	 PMfcvszcB+tSlYvm4qmwlGZ3ZXVT+QEcuByvsvzkArwrkbFyz3JzX89RjsV6r6wyQtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCX4uZGM;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DB9606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66DB9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CCX4uZGM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796284433; x=1827820433;
  h=date:from:to:cc:subject:message-id;
  bh=hyxfOVaqGOLLIJQjZHRfHUD6lyqw31RUyB10Whr8Fk0=;
  b=CCX4uZGMgwcRDNff0kPHwnAqs6ZezGJkWwGtux5gBNMy/aVuqLuS7QpB
   QB0kxn45IoaDzb+BfnEAGnK+Lb5bnoYzjYAvyMvPz3Y9fUWOJd1RPAEKZ
   sK5BXu3nF+O3ImBqU+3ammDvVQf+HMFz4PbOH4MNj1uZQT2j48oZET3RD
   UrlFUHcvKR3CxynUzqq/0qJ8fu8Vidfi32YQe1Y+UvF7kza9UqUpRRlE+
   B1iM4oJDQ6VUaRZvpYYV1Ramg/+uZfDdTT+SYuD+0BTqugeAPd+Ilk7k8
   /pQ/1RL/C/eIRMi3MyyjE3QRj0gjJFnCoKttIEiFZaZlwdRq3yDb060YM
   Q==;
X-CSE-ConnectionGUID: eGMDeberR5utxI6S5G+nbg==
X-CSE-MsgGUID: V+/UuXM8TLuDdYzAiUZ9ig==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5239306"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5239306"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 23:53:52 -0800
X-CSE-ConnectionGUID: tyhPqCzgSOWBrslG/A9RFA==
X-CSE-MsgGUID: FHrnvaaxSNi7xmPaT7KlFg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13989432"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 02 Dec 2026 23:53:51 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ1dV-000000003cY-24bo;
	Thu, 03 Dec 2026 07:53:49 +0000
Date: Thu, 03 Dec 2026 08:53:43 +0100
From: kernel test robot <lkp@intel.com>
To: Nikita Dubrovskih <testname142@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Guenter Roeck <linux@roeck-us.net>
Subject: drivers/hwmon/honor-fmi.c:26:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203084333.HcWdHxfL-lkp@intel.com>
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
commit: 9d5443e2cdaaff3df7c4c383b8656bc7fc9f4144 hwmon: Add fan monitoring support for HONOR FMI-XX
date:   7 weeks ago
config: x86_64-randconfig-2300-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203084333.HcWdHxfL-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203084333.HcWdHxfL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9d5443e2cdaa ("hwmon: Add fan monitoring support for HONOR FMI-XX")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203084333.HcWdHxfL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/honor-fmi.c:26:9: sparse: sparse: Initializer entry defined twice
   drivers/hwmon/honor-fmi.c:32:9: sparse:   also defined here

vim +26 drivers/hwmon/honor-fmi.c

    24	
    25	static const struct dmi_system_id honor_fmi_dmi_table[] = {
  > 26		{
    27			.matches = {
    28				DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
    29				DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "FMI-XX"),
    30			},
    31		},
    32		{}
    33	};
    34	MODULE_DEVICE_TABLE(dmi, honor_fmi_dmi_table);
    35	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
