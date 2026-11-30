Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002789;
	b=t18nc3nts9q19Zgg/7rWQsDs2OkCmm9VGmSB3ECnvBUEkT4jN6Qen6y/P/nNfYyVyO6v
	 A/31NY+wV5ZO1L+KRYLAdK4E97xGMVI5SY8DYzSgLmoWYMKHZR78ZD1wpzLhxaLQmqCxq
	 KztOMkFcz5udyncz6tQWs6M1EtP4NWogc1c3pUT8SCV8OTfLmQ7ciMEpFojAt6g3+F8gQ
	 2wUR0AAkzeLlW+by/yzlYdlxr1FjIIETl57FeNlPrXAUSFq4Cm3dv0H8wv/xh7c69m91m
	 j8xxYxf5zzMg/2lKbBIsViQYrWTox/EceZVnpUDkZwXjXTbh97NwDp8awlmlnbCXwzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002789;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lhppVCfZv4U7kSsGiXB5Ycf1pL+nnnuuOC36LaxA2JY=;
	b=AbC68LPEE7Yvq7HprNNfFvXqg+lYFcfmy25kWlkaCSJ+46iUfz0v8ez7PtE0EDnKR+qL
	 tITktbGNJ0XxqJsJqpN5gs9+JuEeSUuH64k1rrTLoef9IpBVjkjtvHxj3hdAwI+8HHwt4
	 HofqzuQCL1ZfMtHCB6G7OnbdlZvL5M9y5ZJuRKRb3vnrir+Iwcwxs7zaRXpgUKFAX6Abo
	 knAcNQrbHGKuOfNXt6YrNnsBL+L+8EBGk7trQnXsci9DdcTfJVWV7KXgBSd8c1p/wKNW9
	 dKbcQkoAEiNXczrWHRg6kX62b5RZuRQZI4EA4sQCtg1qJ5FTS65VyXHKg2ZHGivzP4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DAsVGFQK;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB21606A31C;
	Mon, 30 Nov 2026 01:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB21606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DAsVGFQK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796002787; x=1827538787;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PCbIw8pmKmn9nml2AxwK1elXKvMVCqafjeYNDxkHo98=;
  b=DAsVGFQKi3Lpx8NYV9kqFsi/wl3p+VvYyYMm/fLQ75L7zJUWjGKRWNHw
   fPIbzDGSIlmWGaMb+9nmvdie5BtNVQJVY7mMppP59dEs1jjwUVhOzPOW1
   KmG4fmCeE9Bq+mmWSAUNNL044gk8+0fh03yV8EmGeErVXpK/5ylh6LJMU
   woNYs9RJN5rQbsF5heTlzE8jvND27OaG+SjFd/uIoU8E3XVoPKcWpvuYk
   3w20RKa3k7nOECQ8iZKsnbxzXU5N0g5i9uN5ywofSxCSykahhUhcnupem
   9m5dkF8d5MXpSc/YsHCmZBC+gfb4uCd0yDlxqC0T+Km0JkWQvOgmgC9bD
   w==;
X-CSE-ConnectionGUID: 3S799xSoRSqeIpHQki1aMQ==
X-CSE-MsgGUID: 2JD85StOSi+3/apGx535CQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4730379"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4730379"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 17:39:46 -0800
X-CSE-ConnectionGUID: wFfhI1MpTdeVeCA/9QaZPg==
X-CSE-MsgGUID: 6UuWrgSQTgaiCDG8xDAHZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="14562484"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 29 Nov 2026 17:39:41 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXqMk-00000001Znt-2n67;
	Mon, 30 Nov 2026 01:39:38 +0000
Date: Mon, 30 Nov 2026 09:38:42 +0800
From: kernel test robot <lkp@intel.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>,
	linux-phy@lists.infradead.org
Cc: oe-kbuild-all@lists.linux.dev, Thanh Quan <thanh.quan.xn@renesas.com>,
	Phong Hoang <phong.hoang.wz@renesas.com>,
	Hai Pham <hai.pham.ud@renesas.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Tam Nguyen <tam.nguyen.xa@renesas.com>,
	Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	Vinh Nguyen <vinh.nguyen.xz@renesas.com>,
	Vinod Koul <vkoul@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY
 driver for R-Car X5H
Message-ID: <20261130092534.wxcEPXfE-lkp@intel.com>
References: <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>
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
In-Reply-To: <20261129173739.282027-2-marek.vasut+renesas@mailbox.org>

Hi Marek,

kernel test robot noticed the following build warnings:

[auto build test WARNING on phy/next]
[also build test WARNING on geert-renesas-devel/next soc/for-next linus/master v7.4-rc4 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Marek-Vasut/phy-renesas-Add-Renesas-Multi-Protocol-PHY-driver-for-R-Car-X5H/20261129-183704
base:   https://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git next
patch link:    https://lore.kernel.org/r/20261129173739.282027-2-marek.vasut%2Brenesas%40mailbox.org
patch subject: [PATCH v2 2/3] phy: renesas: Add Renesas Multi-Protocol PHY driver for R-Car X5H
config: sparc-randconfig-1001-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130092534.wxcEPXfE-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130092534.wxcEPXfE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130092534.wxcEPXfE-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/phy/renesas/phy-rcar-gen5-mpphy.c:635:12: warning: 'mp_phy_resume' defined but not used [-Wunused-function]
     635 | static int mp_phy_resume(struct device *dev)
         |            ^~~~~~~~~~~~~
>> drivers/phy/renesas/phy-rcar-gen5-mpphy.c:584:12: warning: 'mp_phy_suspend' defined but not used [-Wunused-function]
     584 | static int mp_phy_suspend(struct device *dev)
         |            ^~~~~~~~~~~~~~


vim +/mp_phy_resume +635 drivers/phy/renesas/phy-rcar-gen5-mpphy.c

   583	
 > 584	static int mp_phy_suspend(struct device *dev)
   585	{
   586		struct mp_phy_priv *priv = dev_get_drvdata(dev);
   587		int i, ret;
   588	
   589		for (i = 0; i < MPPHY_NUM_CHANNELS; i++)
   590			priv->chan[i].initialized = false;
   591	
   592		ret = reset_control_bulk_assert(ARRAY_SIZE(priv->reset_phy), priv->reset_phy);
   593		if (ret)
   594			return dev_err_probe(dev, ret, "Failed to assert PHY resets\n");
   595	
   596		clk_bulk_disable_unprepare(priv->num_clks, priv->clk_phy);
   597	
   598		return 0;
   599	}
   600	
   601	static int mp_phy_suspend_late(struct device *dev)
   602	{
   603		struct mp_phy_priv *priv = dev_get_drvdata(dev);
   604		int ret;
   605	
   606		ret = pm_runtime_force_suspend(dev);
   607		if (ret)
   608			return dev_err_probe(dev, ret, "Failed to force suspend\n");
   609	
   610		ret = reset_control_assert(priv->reset_core);
   611		if (ret)
   612			return dev_err_probe(dev, ret, "Failed to assert PHY core reset\n");
   613	
   614		clk_disable_unprepare(priv->clk_core);
   615	
   616		return 0;
   617	}
   618	
   619	static int mp_phy_resume_early(struct device *dev)
   620	{
   621		struct mp_phy_priv *priv = dev_get_drvdata(dev);
   622		int ret;
   623	
   624		ret = clk_prepare_enable(priv->clk_core);
   625		if (ret)
   626			return dev_err_probe(dev, ret, "Failed to enable PHY core clock\n");
   627	
   628		ret = reset_control_reset(priv->reset_core);
   629		if (ret)
   630			return dev_err_probe(dev, ret, "Failed to deassert PHY core reset\n");
   631	
   632		return pm_runtime_force_resume(dev);
   633	}
   634	
 > 635	static int mp_phy_resume(struct device *dev)
   636	{
   637		struct mp_phy_priv *priv = dev_get_drvdata(dev);
   638		int i, ret;
   639	
   640		ret = clk_bulk_prepare_enable(priv->num_clks, priv->clk_phy);
   641		if (ret)
   642			return dev_err_probe(dev, ret, "Failed to enable PHY clocks\n");
   643	
   644		ret = reset_control_bulk_reset(ARRAY_SIZE(priv->reset_phy), priv->reset_phy);
   645		if (ret)
   646			return dev_err_probe(dev, ret, "Failed to deassert PHY resets\n");
   647	
   648		/* Reload configuration */
   649		regmap_set_bits(priv->map, MPPHY_CMNCNT1, priv->cmncnt[0]);
   650		regmap_write(priv->map, MPPHY_CMNCNT2, priv->cmncnt[1]);
   651	
   652		for (i = 0; i < MPPHY_NUM_CHANNELS; i++) {
   653			regmap_set_bits(priv->map, MPPHY_PXTEST(i), MPPHY_PXTEST_BIT);
   654			regmap_write(priv->map, MPPHY_PXSRAMCNT(i), priv->sramcnt[i]);
   655	
   656			if (priv->write_cntxt1 & BIT(i)) {
   657				regmap_write(priv->map, MPPHY_CHAN_BASE(i) + 0x10c, 0xff0ff);
   658				regmap_write(priv->map, MPPHY_PXCNTXT1(i), 0x180023);
   659			}
   660	
   661			regmap_clear_bits(priv->map, MPPHY_PXTEST(i), MPPHY_PXTEST_BIT);
   662		}
   663	
   664		regmap_clear_bits(priv->map, MPPHY_PCS0REG1, MPPHY_PCS0REG1_VAL);
   665		/*
   666		 * Release only the PCIe PHYs here. Ethernet PCS released while its
   667		 * PHY is still not initialized blocks the PCIe40 rate change (link
   668		 * stuck at Gen1).
   669		 */
   670		regmap_clear_bits(priv->map, MPPHY_PCS0REG5, priv->pcs0reg5_mask);
   671	
   672		return 0;
   673	}
   674	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
