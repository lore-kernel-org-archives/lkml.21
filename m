Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955562;
	b=Lk54frZJmNfLznGiSB6MOxDCDnhJ1VDAuFhv7cVJ/CkUxPvSW54KWWFvCxsyIbNWtEAB
	 zWLbKKcOtfOVPRcNeINXdlz3kizsQOjbxpCSes0YwBq8wXL3OPBgMNbMVCuY3PfopOP6Q
	 KP3h/5lPK/wrkcuNjt0/4rq4EWT17RxTtyW4DqEsvYNkqQrRyLlb5kxsSbKPLmkJTEvlT
	 0Nlq1st/edZyaYGXSoLV1TBp54eotmRYF9TRRX96EVwGk01km56COVFZl/cw3AuETfG7v
	 /CcN4lcHYRg18DAz/aTeJR940iCWn1NIuppLp6K5R27QSZgKasmOd/kUSul+yhUhpFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=o4Y1d09/MmkbN9SABE8FyJ2Ww4YwGku2Esw3zIgTdh0=;
	b=fMyqWx53A1PzeQnSmy2zzJTJSIBt+ROTw+nEJRkFgkPn8Oc9TR44c6EHoO5xNpOxTevT
	 DGYpPW71bMagFGOLnZ/zGc50/IQdhdeMw8AC9IHO5odJI45sUyQcESefdhHv+49fidZZd
	 HBmKkJQn8lbhQB+EfT/Pe9nJ/oNYhWyBc/R2yH0CVUJdkZ5Fa23k2f7+m64tjqNyjslKx
	 u5lK9yxNa73p/jCOfBUcEWw0LTD4MR7mhHIglsqzxwN/HrTK9PVo5TNPQX5sWu8tPvVxL
	 LSW+k28uhtYmcoUPypSDLAGQs1gvIuAlfGtmXskn1/RU9BwOLf9KUTkr3jmJ8E/+EWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wgjxb9qP;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338CA606A31D;
	Fri, 11 Dec 2026 02:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wgjxb9qP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796955562; x=1828491562;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=o4Y1d09/MmkbN9SABE8FyJ2Ww4YwGku2Esw3zIgTdh0=;
  b=Wgjxb9qPThKQtpaG1DveOc2KaiuXN3uJqy3Zw5HLJYm/RMu4jjF+iWj7
   GnJfbIQi2uFToz6hcLCM394iVDp6KOs3LR7No2uCxDSHFzcqTWHlabbJK
   aFUsEM3iLR8PAyIRp1Z/8rd55P/er7mTItCq9z9vuavjX4Z/6sHVJPimt
   tN1N78l8avNNps3j5BoTPKiJN/JGMzH7bWj1oxd37/QK+W0NtasC9XWdi
   k8XZy6J2rpPbpN/8qu4ef1SwYAYrkVrOulsRzW9mDuSnGP9PLMwc+2igr
   8tX4MvgoJsJilnh0lErH4Q+RHfd4wMzywHmbLXGWZkoEvPKjsstFEataY
   w==;
X-CSE-ConnectionGUID: 3oahnTIyQA+BrXxkP+qvtQ==
X-CSE-MsgGUID: gwAXCMJXQyukK7QztFgZjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5988482"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5988482"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 18:19:20 -0800
X-CSE-ConnectionGUID: P1v816XVTHC3bMBnT0kKWw==
X-CSE-MsgGUID: cK7YcyVkThuIHdUv8ZwNKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15538219"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 18:19:17 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbqE6-0000000084N-3fQq;
	Fri, 11 Dec 2026 02:19:14 +0000
Date: Fri, 11 Dec 2026 10:18:55 +0800
From: kernel test robot <lkp@intel.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	lgirdwood@gmail.com
Cc: oe-kbuild-all@lists.linux.dev, broonie@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
Message-ID: <20261211100703.soZocjxc-lkp@intel.com>
References: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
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
In-Reply-To: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>

Hi AngeloGioacchino,

kernel test robot noticed the following build warnings:

[auto build test WARNING on broonie-regulator/for-next]
[also build test WARNING on linus/master v7.4-rc6 next-20261210]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/AngeloGioacchino-Del-Regno/regulator-dt-bindings-Document-MediaTek-MT6373-PMIC-Regulators/20261210-111218
base:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git for-next
patch link:    https://lore.kernel.org/r/20261210101219.9931-3-angelogioacchino.delregno%40collabora.com
patch subject: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI PMIC Regulators
config: m68k-allyesconfig (https://download.01.org/0day-ci/archive/20261211/20261211100703.soZocjxc-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211100703.soZocjxc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211100703.soZocjxc-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/regulator/mt6373-regulator.c: In function 'mt6373_buck_write_secure':
>> drivers/regulator/mt6373-regulator.c:403:13: warning: unused variable 'key' [-Wunused-variable]
     403 |         u16 key;
         |             ^~~


vim +/key +403 drivers/regulator/mt6373-regulator.c

   400	
   401	static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
   402	{
 > 403		u16 key;
   404		int ret;
   405	
   406		guard(mutex)(&mt6373_buck_top_lock);
   407	
   408		ret = mt6373_buck_unlock(map, true);
   409		if (ret)
   410			return ret;
   411	
   412		ret = regmap_update_bits(map, reg, mask, val);
   413	
   414		mt6373_buck_unlock(map, false);
   415		return ret;
   416	}
   417	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
