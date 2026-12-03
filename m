Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796270193;
	b=5NDiriPJjDu0GfBLw4lKJYIXavOoTBzFIryiWMT9z3RmNfY4QAwx7Nhd7g/Ym3D8cMPG
	 t9f2xGzu46a+s2AKzzRmRuvvCc3S5IU5PcKRpNzfz6MeLmGR/GtfCTEEDCr178MVxCbA6
	 pRAfbYPFBKkfvQF/19RqaOY+kbuc9rMhxsYsaP4yU+5LK8CuZ8IqlhuIPhCE/EWltlg4u
	 Fog5jQBgPwAW64AKj0jVDQgoWcrSjVc3uU86W/sY20ElYu6FwLJicm4KPoLRjVbmlbm+P
	 TNGyMDViSLbDtivDaDzzsT6aWhtTSLpPRP8IeHmHXc+E8JvyEQg2oYu4yLoXBRKFlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796270193;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=w2dROHyutQ776E2TrlneRuGNnVchkQpGWsK6xJjB/XQ=;
	b=wxMa1VKfJPxorRWVN8OWJK1/dzYLCX1alvWwQ7LnOUbtyjlHLvH9m8BeLErohec1nemP
	 yHBSBCDNcJ8hKb3HpLWBXBfsP2HyRnjsQdXUz9KnXoR+suUVvjeOvTkdGM/35dz/EUQMh
	 MQ7le6+I6UepdJl4f6v3lbmRU7Iw71DhbB8Qq235HNANr8vICnCUzZQ+DI5sq72naRoLs
	 kL716NRefTd8Egz66THMPZJce1uuFTBGw1Zer0wFa67JsdBbExQgM2RgtVP6+htxp+NIt
	 k+6azYHbUTe3HrRSp7iFj2C9X1hQhKW1j/wuC4Uh2Pp/0wvAKYi7ljPZ3s0tUOmH9XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PwNLpn7u;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F07606A32C;
	Thu,  3 Dec 2026 03:56:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F07606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PwNLpn7u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796270192; x=1827806192;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=w2dROHyutQ776E2TrlneRuGNnVchkQpGWsK6xJjB/XQ=;
  b=PwNLpn7uMx/GI5eeJv+iXoThnH+khTMOFQhpEjJU/iZp53u2CbmeyLtM
   6sHrp5Lzhu7U7+b1qR7V7/cG+rilPcJpUeYb6Fo0QFf3vOBrybmJ0ZBHn
   aALgdyPKoeuDAITwjeLGjk6iee7/7L3JgvJfDP6uRiVSV6wdnUC61g6+z
   XbRELFGPAiaapnXIEqFIVF3nbr+kvpD3HMmvV6iMjY6c3xJdJU9yKl/On
   nk7NO/reLLn6XFYG/oZBVe4K79xxj/t2lO2ON7Ql/c7pn2uXId+SZ/ZrU
   4B30uLjEjDKxXxPCUU3L+Jn9AMuKPHVlJQ/nnCC/OeGl3jJYpzZVBidrf
   w==;
X-CSE-ConnectionGUID: XR0HxmldQJWYNZPEcQBtUQ==
X-CSE-MsgGUID: QWJBjFqjS9GX7RGDkJ/eYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5219568"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5219568"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 19:56:31 -0800
X-CSE-ConnectionGUID: 7sCog2reQh6z6vdeEffybQ==
X-CSE-MsgGUID: PnUrfI+5QF2fnAylqfPD+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13907231"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa001.jf.intel.com with ESMTP; 02 Dec 2026 19:56:28 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYxvl-00000001gsn-04AT;
	Thu, 03 Dec 2026 03:56:25 +0000
Date: Thu, 3 Dec 2026 11:56:03 +0800
From: kernel test robot <lkp@intel.com>
To: han.junyang@zte.com.cn, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, han.junyang@zte.com.cn, ran.ming@zte.com.cn,
	han.chengfei@zte.com.cn, zhang.yanze@zte.com.cn
Subject: Re: [PATCH net-next v7 1/2] dinghai: add MSI-X interrupt pools
Message-ID: <20261203114347.bKDWYQkV-lkp@intel.com>
References: <20261202232629423IClgIi_V1HMg3FsUgAUla@zte.com.cn>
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
In-Reply-To: <20261202232629423IClgIi_V1HMg3FsUgAUla@zte.com.cn>

Hi,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/han-junyang-zte-com-cn/dinghai-add-MSI-X-interrupt-pools/20261202-232629
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261202232629423IClgIi_V1HMg3FsUgAUla%40zte.com.cn
patch subject: [PATCH net-next v7 1/2] dinghai: add MSI-X interrupt pools
config: parisc-allyesconfig (https://download.01.org/0day-ci/archive/20261203/20261203114347.bKDWYQkV-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203114347.bKDWYQkV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203114347.bKDWYQkV-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_async_channels':
   drivers/net/ethernet/zte/dinghai/en_pf.c:507:24: error: 'ZXDH_VF_ASYNC_CHANNELS_NUM' undeclared (first use in this function)
     507 |                 return ZXDH_VF_ASYNC_CHANNELS_NUM;
         |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:507:24: note: each undeclared identifier is reported only once for each function it appears in
   drivers/net/ethernet/zte/dinghai/en_pf.c:509:16: error: 'ZXDH_ASYNC_CHANNELS_NUM' undeclared (first use in this function)
     509 |         return ZXDH_ASYNC_CHANNELS_NUM;
         |                ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_irq_pools_init':
   drivers/net/ethernet/zte/dinghai/en_pf.c:514:58: error: 'struct zxdh_core_dev' has no member named 'irq_table'
     514 |         struct zxdh_pf_irq_table *pf_irq_table = zxdh_dev->irq_table.priv;
         |                                                          ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:517:16: error: implicit declaration of function 'zxdh_irq_pool_alloc'; did you mean 'dma_pool_alloc'? [-Wimplicit-function-declaration]
     517 |         pool = zxdh_irq_pool_alloc(zxdh_dev, 0, zxdh_pf_async_channels(zxdh_dev),
         |                ^~~~~~~~~~~~~~~~~~~
         |                dma_pool_alloc
   drivers/net/ethernet/zte/dinghai/en_pf.c:517:14: error: assignment to 'struct zxdh_irq_pool *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     517 |         pool = zxdh_irq_pool_alloc(zxdh_dev, 0, zxdh_pf_async_channels(zxdh_dev),
         |              ^
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_irq_pools_destroy':
   drivers/net/ethernet/zte/dinghai/en_pf.c:531:17: error: implicit declaration of function 'zxdh_irq_pool_free' [-Wimplicit-function-declaration]
     531 |                 zxdh_irq_pool_free(pf_irq_table->async_pool);
         |                 ^~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: At top level:
>> drivers/net/ethernet/zte/dinghai/en_pf.c:534:5: warning: no previous prototype for 'zxdh_pf_irq_table_init' [-Wmissing-prototypes]
     534 | int zxdh_pf_irq_table_init(struct zxdh_core_dev *zxdh_dev)
         |     ^~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_irq_table_init':
   drivers/net/ethernet/zte/dinghai/en_pf.c:536:49: error: 'struct zxdh_core_dev' has no member named 'irq_table'
     536 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                                                 ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:544:14: error: invalid use of undefined type 'struct zxdh_irq_table'
     544 |         table->priv = priv;
         |              ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:547:29: error: 'ZXDH_VF_VQS_CHANNELS_NUM' undeclared (first use in this function)
     547 |                 total_vec = ZXDH_VF_VQS_CHANNELS_NUM +
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:548:29: error: 'ZXDH_VF_ASYNC_CHANNELS_NUM' undeclared (first use in this function)
     548 |                             ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:548:58: error: 'ZXDH_RDMA_CHANNELS_NUM' undeclared (first use in this function)
     548 |                             ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
         |                                                          ^~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:550:29: error: 'ZXDH_VQS_CHANNELS_NUM' undeclared (first use in this function)
     550 |                 total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
         |                             ^~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:550:53: error: 'ZXDH_ASYNC_CHANNELS_NUM' undeclared (first use in this function)
     550 |                 total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
         |                                                     ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: At top level:
>> drivers/net/ethernet/zte/dinghai/en_pf.c:572:6: warning: no previous prototype for 'zxdh_pf_irq_table_destroy' [-Wmissing-prototypes]
     572 | void zxdh_pf_irq_table_destroy(struct zxdh_core_dev *zxdh_dev)
         |      ^~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_irq_table_destroy':
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:49: error: 'struct zxdh_core_dev' has no member named 'irq_table'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                                                 ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:576:18: error: invalid use of undefined type 'struct zxdh_irq_table'
     576 |         if (table->priv)
         |                  ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:577:48: error: invalid use of undefined type 'struct zxdh_irq_table'
     577 |                 zxdh_pf_irq_pools_destroy(table->priv);
         |                                                ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:578:21: error: invalid use of undefined type 'struct zxdh_irq_table'
     578 |         kvfree(table->priv);
         |                     ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:579:14: error: invalid use of undefined type 'struct zxdh_irq_table'
     579 |         table->priv = NULL;
         |              ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c: At top level:
>> drivers/net/ethernet/zte/dinghai/en_pf.c:584:18: warning: no previous prototype for 'zxdh_pf_async_irq_request' [-Wmissing-prototypes]
     584 | struct zxdh_irq *zxdh_pf_async_irq_request(struct zxdh_core_dev *zxdh_dev)
         |                  ^~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_async_irq_request':
   drivers/net/ethernet/zte/dinghai/en_pf.c:586:58: error: 'struct zxdh_core_dev' has no member named 'irq_table'
     586 |         struct zxdh_pf_irq_table *pf_irq_table = zxdh_dev->irq_table.priv;
         |                                                          ^~
   drivers/net/ethernet/zte/dinghai/en_pf.c:588:16: error: implicit declaration of function 'zxdh_get_irq_of_pool' [-Wimplicit-function-declaration]
     588 |         return zxdh_get_irq_of_pool(pf_irq_table->async_pool);
         |                ^~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:588:16: error: returning 'int' from a function with return type 'struct zxdh_irq *' makes pointer from integer without a cast [-Wint-conversion]
     588 |         return zxdh_get_irq_of_pool(pf_irq_table->async_pool);
         |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_probe':
   drivers/net/ethernet/zte/dinghai/en_pf.c:645:15: error: implicit declaration of function 'zxdh_pf_eq_table_init'; did you mean 'zxdh_pf_irq_table_init'? [-Wimplicit-function-declaration]
     645 |         ret = zxdh_pf_eq_table_init(zxdh_dev);
         |               ^~~~~~~~~~~~~~~~~~~~~
         |               zxdh_pf_irq_table_init
   drivers/net/ethernet/zte/dinghai/en_pf.c:656:9: error: implicit declaration of function 'zxdh_pf_eq_table_destroy'; did you mean 'zxdh_pf_irq_table_destroy'? [-Wimplicit-function-declaration]
     656 |         zxdh_pf_eq_table_destroy(zxdh_dev);
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
         |         zxdh_pf_irq_table_destroy


vim +/zxdh_pf_irq_table_init +534 drivers/net/ethernet/zte/dinghai/en_pf.c

   533	
 > 534	int zxdh_pf_irq_table_init(struct zxdh_core_dev *zxdh_dev)
   535	{
   536		struct zxdh_irq_table *table = &zxdh_dev->irq_table;
   537		struct zxdh_pf_irq_table *priv;
   538		int vec_count;
   539		int total_vec;
   540	
   541		priv = kvzalloc_obj(*priv, GFP_KERNEL);
   542		if (!priv)
   543			return -ENOMEM;
   544		table->priv = priv;
   545	
   546		if (zxdh_pf_is_vf(zxdh_dev))
   547			total_vec = ZXDH_VF_VQS_CHANNELS_NUM +
   548				    ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
   549		else
   550			total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
   551				    ZXDH_RDMA_CHANNELS_NUM;
   552	
   553		vec_count = pci_msix_vec_count(zxdh_dev->pdev);
   554		if (vec_count < total_vec) {
   555			dev_err(zxdh_dev->device,
   556				"device provides %d MSI-X vectors, %d required\n",
   557				vec_count, total_vec);
   558			return vec_count < 0 ? vec_count : -ENOSPC;
   559		}
   560	
   561		total_vec = pci_alloc_irq_vectors(zxdh_dev->pdev, total_vec, total_vec,
   562						  PCI_IRQ_MSIX);
   563		if (total_vec < 0) {
   564			dev_err(zxdh_dev->device, "pci_alloc_irq_vectors failed: %d\n",
   565				total_vec);
   566			return total_vec;
   567		}
   568	
   569		return zxdh_pf_irq_pools_init(zxdh_dev);
   570	}
   571	
 > 572	void zxdh_pf_irq_table_destroy(struct zxdh_core_dev *zxdh_dev)
   573	{
   574		struct zxdh_irq_table *table = &zxdh_dev->irq_table;
   575	
   576		if (table->priv)
   577			zxdh_pf_irq_pools_destroy(table->priv);
   578		kvfree(table->priv);
   579		table->priv = NULL;
   580		pci_free_irq_vectors(zxdh_dev->pdev);
   581	}
   582	
   583	/* Fetch a vector from the async pool for one async event queue. */
 > 584	struct zxdh_irq *zxdh_pf_async_irq_request(struct zxdh_core_dev *zxdh_dev)
   585	{
   586		struct zxdh_pf_irq_table *pf_irq_table = zxdh_dev->irq_table.priv;
   587	
   588		return zxdh_get_irq_of_pool(pf_irq_table->async_pool);
   589	}
   590	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
