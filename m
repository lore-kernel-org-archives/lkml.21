Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139442;
	b=Vy7z+K1W28ojLm1nDIHpG4rNQuJl5fk9LDY+Kdcijn6Fl4cHtY8873zz34JM9RqD1etY
	 LNK7KGKRbMeG1yuZKSgLjrHQyr1XjrroE9saosxOggZbd0IwnXAwITMX3nyqJ67gpGXxn
	 fZfIQ3N8Z4uHtXJof3ViwUKB/7p0IQQJMffs/xhjBWNMLmJHjcFE0TTbY/S0Grxwd7+/2
	 GwgmNHuNEYQ+qe8RbAPxze+s5Z7BCwkQsHvdXwtO1lMC+qU7/fLCWNTvJ4rIznzHD65n6
	 97Z3oCmwuv5gcx5s8YfOQtW0D5fsEbz9iN3yyZm3mbqFiAvw+my2I6PuZdK+bm4IFOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139442;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZUOhi4oRHcUYzVhE7StNMXoAUXZxGA4njY7mJZHwn5w=;
	b=MgO8Ih0AkEddZ4GQX2ngg7O7Fn99A6mVxFyOgKtXDdwaALk98fNoodY5m/plCCfQmPDg
	 gp0CDfdlfLAzN5BdOquF+n0nTUVK796WM0j+L1QYBK7/Q9op/DRdhxeok3xuq3PnaH7oJ
	 ox07KWO0gsub1RbHnbLZt33j+NAmBB93pzNZVMGpL4addVW6YdZZOU5Bj3Qk5UOrszhkL
	 PZd1pO8aN5uvO9E6w46yX1dd+zspcd74PmiuiFGoRuCjxtHfo/31oXsxBKK6s2Xf0K0+a
	 1Q70SMIM3Su4bruJ9NBUxAqaELV8Cm8rKUZ4Gowu3gmH2kfTdg1FxWYYWBBO58L6rNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Zm23hI/t";
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D11F606A327;
	Sun, 13 Dec 2026 05:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D11F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zm23hI/t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797139441; x=1828675441;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZUOhi4oRHcUYzVhE7StNMXoAUXZxGA4njY7mJZHwn5w=;
  b=Zm23hI/tAdT7liqUrkya7HmdjwF9OSra6UCE+o/UXzfphAvqA8Z0iueZ
   v5YssZYvqcztb/zpTaEq+wcki1OolyqFenEfMGRHy+w82BLvHFVks5px9
   02M1PD226ApiLePCknG4R8iltJ22UyTRGnxE3EgkF/20b4nBw36NKAv8R
   3CA1JpOoD4iapb/GYsohOs+HQnb8mWjUnEJDBpKBXVVUSISOfRxWYOitg
   aapTAIakzF7bnD2Hre3v2Xrm3KxSNU7jk+FUjq/+R1W82/n1JkbsYKxb4
   rIMawyDo/QrZAB/COgaPMD2n/t6AJi/i37O5OeL5FVZz9T6qUyTc+b64c
   g==;
X-CSE-ConnectionGUID: SyoclqPkSeGrgIIa++FP7A==
X-CSE-MsgGUID: 94LMVEMTRcynXTM3+0pj6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6167788"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6167788"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 21:24:00 -0800
X-CSE-ConnectionGUID: drkmoTRAQui0/eWv6fCh4g==
X-CSE-MsgGUID: SYaUIDurRdSL2dptwp6Djw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16734103"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 12 Dec 2026 21:23:58 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcc3v-00000000EBr-3g8z;
	Sun, 13 Dec 2026 05:23:55 +0000
Date: Sun, 13 Dec 2026 13:23:45 +0800
From: kernel test robot <lkp@intel.com>
To: Hao Jiang <haojiang@stu.pku.edu.cn>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>, linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smsm: disable per-entry IRQ before domain
 removal
Message-ID: <20261213131140.geWnkZDw-lkp@intel.com>
References: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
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
In-Reply-To: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>

Hi Hao,

kernel test robot noticed the following build warnings:

[auto build test WARNING on abelvesa/for-next]
[also build test WARNING on linus/master v7.4-rc6 next-20261211]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hao-Jiang/soc-qcom-smsm-disable-per-entry-IRQ-before-domain-removal/20261212-172845
base:   https://git.kernel.org/pub/scm/linux/kernel/git/abelvesa/linux.git for-next
patch link:    https://lore.kernel.org/r/20261212092845.2753155-1-haojiang%40stu.pku.edu.cn
patch subject: [PATCH] soc: qcom: smsm: disable per-entry IRQ before domain removal
config: sh-allmodconfig (https://download.01.org/0day-ci/archive/20261213/20261213131140.geWnkZDw-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213131140.geWnkZDw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213131140.geWnkZDw-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> Warning: drivers/soc/qcom/smsm.c:120 struct member 'irq' not described in 'smsm_entry'
>> Warning: drivers/soc/qcom/smsm.c:120 struct member 'irq' not described in 'smsm_entry'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
