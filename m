Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393640;
	b=PfLAbeMt9TFgdGh9EYsK25Gnk/fTLxIzbuk582Hza7tEU7t+/1hUcjpUacVk9dUNBEcj
	 +cf21rxKaP3FN1vKmlTC0yWh99RQ2o0kB54A6wwa/cdccFAocyLPUmuLLlxQc1LPWPUYw
	 8Ivl81LnPSWDomEpECjR4hrvm5x+v+ZKpLTUAqrq0yapCQva8sZWAh/LWZZjiYYJQljWH
	 DDWQKV6Y+nQ+9u+KWLX1s46HAL9stk1IajshLv2mSbjjtzR4+sfGn/QzED623zXl0gdhA
	 F+4NgiarybW5QG21Ge8cQ+cOVa3AhzK8c9F0nWFIVIi9b49zvoFiTmuuQM7cVEcSGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393640;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QmwJ45rWtU20HvP22oW72BMexf6BLID9uThnVZwJLA4=;
	b=ycQQKzsDYf73iAJEu68zZijgSvax6P4SXT8DBY9wEhQevFbC22dGdOUqvndSafxIU5kb
	 QzsqLCAdcld/FU174XbkoK64tXM3PmYjpTpXlA721hdchweVHcSwUZv1WJXtCg+I8eEQi
	 OnG1vUlNoFw9K72K9aIXbT2ncwhzO9tST+sm72o3zYhENGIspo1qUb443IAmyOu7Zp0cV
	 MEsFIL8mJ6O/A5UUHbbkDIlz0tBmKmHbIKmQtPJWyPEfkAw8wAd9ZY0KUnWGn2uqzKy98
	 6yUdd9Gm62RTiQ7TdTUjzDTFhLwUn1XGoF1haQebEkbgToN5ZHOEiB0dhnPiY2ZMJkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUt8xRdp;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937D9606A324;
	Wed, 16 Dec 2026 04:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937D9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUt8xRdp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797393640; x=1828929640;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=QmwJ45rWtU20HvP22oW72BMexf6BLID9uThnVZwJLA4=;
  b=FUt8xRdpNl1CU1YKwAYu68Zytfrnwr+wWvnW9eEwS9i5uKbXgPz/cdXO
   CblWZFVhcKkcU/nQn0fj53Ig20q0n8mH6/QR1hCKnQUCZnlV0RQrhihPD
   1cohHB/ddYgshPHVmq93eCOHh7DWGvglMpGE2tHkH5BkPrreOnBdEksfD
   wZw2Wf14omzahQFES34UZ9GVDO+syIEO0UE7/hA5PTOMhh5NEHYSU90bt
   MW6iwoU/zc5RkFzCz+D7ee0/PA2CUULDoA/MBJcA8IpJcqkqUHFFdsRwv
   cC915iRRrNDk5FaO/iewcAVZUlIDA0wcGTinDRAklPpdB6alYjPk3x+l5
   A==;
X-CSE-ConnectionGUID: HsmJVlU3RyOAxXhbmSw9HQ==
X-CSE-MsgGUID: jbPAwu+VQW2slh77AUMDzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440255"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6440255"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:00:39 -0800
X-CSE-ConnectionGUID: w///ToH2Qj+uqHKHKEW0Iw==
X-CSE-MsgGUID: mCIu1bQkTyy3E7lwNxxsoQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18857358"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 20:00:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgBr-00000000KKZ-0vdG;
	Wed, 16 Dec 2026 04:00:31 +0000
Date: Wed, 16 Dec 2026 12:00:08 +0800
From: kernel test robot <lkp@intel.com>
To: Daniel Thompson <daniel@riscstar.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	James Hilliard <james.hilliard1@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Daniel Thompson <daniel@riscstar.com>,
	Alex Elder <elder@kernel.org>
Subject: Re: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl
 support
Message-ID: <20261216115406.e2V4n6VI-lkp@intel.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>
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
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65@riscstar.com>

Hi Daniel,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 32f501970f1d0449b2f30e037de77afc8adc0689]

url:    https://github.com/intel-lab-lkp/linux/commits/Daniel-Thompson/net-stmmac-reset-priority-when-a-VLAN-flow-is-deleted/20261209-121806
base:   32f501970f1d0449b2f30e037de77afc8adc0689
patch link:    https://lore.kernel.org/r/20261209-stmmac-xgmac3-dcbnl-v1-4-f3b1ba984b65%40riscstar.com
patch subject: [PATCH net-next 4/8] net: stmmac: add strict priority dcbnl support
config: x86_64-rhel-9.4-bpf (https://download.01.org/0day-ci/archive/20261216/20261216115406.e2V4n6VI-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216115406.e2V4n6VI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216115406.e2V4n6VI-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c: In function 'stmmac_ieee_setets':
>> drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c:96:22: warning: variable 'old_real_num_tx_queues' set but not used [-Wunused-but-set-variable]
      96 |         unsigned int old_real_num_tx_queues;
         |                      ^~~~~~~~~~~~~~~~~~~~~~


vim +/old_real_num_tx_queues +96 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c

    92	
    93	static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
    94	{
    95		struct stmmac_priv *priv = netdev_priv(ndev);
  > 96		unsigned int old_real_num_tx_queues;
    97		struct ieee_ets old_settings;
    98		int old_num_tc;
    99		int num_tc;
   100		int err;
   101		int i;
   102	
   103		/* Refuse setets if there is an active qdisc */
   104		if (priv->xmit_qdisc.enabled || (priv->est && priv->est->enable))
   105			return -EBUSY;
   106	
   107		/* Refuse setets if the platform data included AVB queues (there is
   108		 * no logic in this function to support peaceful co-existence)
   109		 */
   110		for (i = 0; i < priv->plat->tx_queues_to_use; i++)
   111			if (priv->plat->tx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
   112				return -EOPNOTSUPP;
   113		for (i = 0; i < priv->plat->rx_queues_to_use; i++)
   114			if (priv->plat->rx_queues_cfg[i].mode_to_use != MTL_QUEUE_DCB)
   115				return -EOPNOTSUPP;
   116	
   117		/* Every priority must map to a traffic class */
   118		if (!stmmac_dcb_ets_configured(ets->prio_tc))
   119			return -EINVAL;
   120	
   121		num_tc = stmmac_dcb_num_tc(ets->prio_tc);
   122	
   123		if (num_tc > min(priv->plat->tx_queues_to_use,
   124				 priv->plat->rx_queues_to_use))
   125			return -EINVAL;
   126	
   127		/* For now, only strict prioritization is supported */
   128		for (i = 0; i < num_tc; i++)
   129			if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
   130				return -EOPNOTSUPP;
   131	
   132		/* Save the previous configuration for the unwind */
   133		old_settings = priv->dcbnl_settings;
   134		old_num_tc = netdev_get_num_tc(ndev);
   135		old_real_num_tx_queues = ndev->real_num_tx_queues;
   136	
   137		priv->dcbnl_settings = *ets;
   138	
   139		err = netdev_set_num_tc(ndev, num_tc);
   140		if (err)
   141			goto err_unwind;
   142	
   143		stmmac_dcb_update_netdev(priv);
   144	
   145		err = netif_set_real_num_tx_queues(ndev,
   146						   priv->plat->tx_queues_to_use);
   147		if (err)
   148			goto err_unwind;
   149	
   150		stmmac_mac_reinit_tx_queues_prio(priv);
   151		stmmac_mac_config_rx_queues_prio(priv, -1);
   152		stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
   153	
   154		return 0;
   155	
   156	err_unwind:
   157		priv->dcbnl_settings = old_settings;
   158		netdev_set_num_tc(ndev, old_num_tc);
   159		stmmac_dcb_update_netdev(priv);
   160	
   161		return err;
   162	}
   163	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
