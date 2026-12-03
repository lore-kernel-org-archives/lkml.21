Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265532;
	b=HGffCKpaiQd+edZzy1nfhNOL32RZtm8J0+dfVFvCF6NBof9SsF6hKjigJX/BM3UP0s28
	 /ZX+tbU9Li9LRQF+xnzqTS0UlUDLAewoV7P6FTNpifMsvYxOP19snWFOy8mYp1ZTiV/uY
	 GSCzwxm8qvUtZ8DMBVyYbDW0nPOpz7b1J2RoRALbUKKUAYEXN2OQ5txCLrW0toQK9zYuq
	 LcR8GIagLsnhlBetANudiDlDQXqZnhG4izRDQ7/nlbmFcXAcm6JnMss9BZNKpMgZXs8Rf
	 4QJXO9epedyyQJBuxmkHqx2C11nOwQQZw7sF0KMIlPXlXyVxHKA+iY9PjVkrzJWGkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lSPirTdsEjIUyZ+SqKo1AYCcE5bHexq8FnCTs8tzjnk=;
	b=ckX5NDSGtULVY4NfxU921JzAZHSksZPRnN0lFf7pbStlNzB67uzrPweg+BG594MAjMhr
	 XHtvr16DD2rNggG4/J4sGbpngPU1OLtQbK/DN3H2tnp9cpFcrTYzlHQzfJ3b8MK/5ePNH
	 08nMQT31gDDLv4lGlo8VbHdeZFpU96JrpOgzoA9ahyNpgrr6RXlzzuYZc8VEhFwqH6Wz/
	 2UgJz8JPtByNDp5TWbz5mL0nbe+NCEwnKvkontMiPalRoq6rPhLfxeJfiZmHpTOcZS3Mc
	 NlfDNWoDLzRJOd2DVLgQ7K32Wqsrm7f+KC/B7DuCtzAj5MbZuK9IGI9hUBJYrY086kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gomwdRjs;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF7A606A32C;
	Thu,  3 Dec 2026 02:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF7A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gomwdRjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265533; x=1827801533;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lSPirTdsEjIUyZ+SqKo1AYCcE5bHexq8FnCTs8tzjnk=;
  b=gomwdRjs8nAPBlZYt2wboc37gWiPkhy4Q5gtIndDR/At2XnKEZ5DdBxC
   p77srO0LqQ+iU3/vT5Rz8HuiWPbzjrQMifsMBF3nQ7yjm8UnpQ0QL7a0N
   Ic3Neu7GKLO08vgRnFBoKUSCa2Jb0pJP+meyc/ZoSV1NxL4LsRrDoYN46
   a3MutAaj8heVVWmY2GnlZsBtbt5IY/Qc7ygAZDotfBR2bhpf6gKRTwG0p
   lT+HQmVpmRrTvXlvdWlSS/NrzKo7j09QtwOeMM25CKLWAzMpiyA3TmOBz
   MjYjfSIc5/udy6CpvWpy9puXjY3B9B/aHspf0jImhSi5dTQcFBF8c/Fu2
   w==;
X-CSE-ConnectionGUID: F1WD49PrRwaZHYiVI0BeQg==
X-CSE-MsgGUID: g49gUM10Rs2iMCkodnubSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5216534"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5216534"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:38:52 -0800
X-CSE-ConnectionGUID: q2kGvon+TGiz3zAem8QY6w==
X-CSE-MsgGUID: ta0iXOp2S4OlbMSRjIwP/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13622935"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 02 Dec 2026 18:38:49 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYwib-00000001gjl-41r5;
	Thu, 03 Dec 2026 02:38:45 +0000
Date: Thu, 3 Dec 2026 10:38:38 +0800
From: kernel test robot <lkp@intel.com>
To: han.junyang@zte.com.cn, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	han.junyang@zte.com.cn, ran.ming@zte.com.cn,
	han.chengfei@zte.com.cn, zhang.yanze@zte.com.cn
Subject: Re: [PATCH net-next v7 1/2] dinghai: add MSI-X interrupt pools
Message-ID: <20261203103413.0xeXNirh-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on net-next/main]

url:    https://github.com/intel-lab-lkp/linux/commits/han-junyang-zte-com-cn/dinghai-add-MSI-X-interrupt-pools/20261202-232629
base:   net-next/main
patch link:    https://lore.kernel.org/r/20261202232629423IClgIi_V1HMg3FsUgAUla%40zte.com.cn
patch subject: [PATCH net-next v7 1/2] dinghai: add MSI-X interrupt pools
config: s390-allmodconfig (https://download.01.org/0day-ci/archive/20261203/20261203103413.0xeXNirh-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ed93dc8f7a98c7dfdbf6f203bf72e6e9a82cde3e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203103413.0xeXNirh-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203103413.0xeXNirh-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

>> drivers/net/ethernet/zte/dinghai/en_pf.c:507:10: error: use of undeclared identifier 'ZXDH_VF_ASYNC_CHANNELS_NUM'
     507 |                 return ZXDH_VF_ASYNC_CHANNELS_NUM;
         |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:509:9: error: use of undeclared identifier 'ZXDH_ASYNC_CHANNELS_NUM'
     509 |         return ZXDH_ASYNC_CHANNELS_NUM;
         |                ^~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:514:53: error: no member named 'irq_table' in 'struct zxdh_core_dev'
     514 |         struct zxdh_pf_irq_table *pf_irq_table = zxdh_dev->irq_table.priv;
         |                                                  ~~~~~~~~  ^
>> drivers/net/ethernet/zte/dinghai/en_pf.c:517:9: error: call to undeclared function 'zxdh_irq_pool_alloc'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     517 |         pool = zxdh_irq_pool_alloc(zxdh_dev, 0, zxdh_pf_async_channels(zxdh_dev),
         |                ^
>> drivers/net/ethernet/zte/dinghai/en_pf.c:517:7: error: incompatible integer to pointer conversion assigning to 'struct zxdh_irq_pool *' from 'int' [-Wint-conversion]
     517 |         pool = zxdh_irq_pool_alloc(zxdh_dev, 0, zxdh_pf_async_channels(zxdh_dev),
         |              ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     518 |                                    "zxdh_pf_async", ZXDH_PF_ASYNC_IRQ_MIN_COMP,
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     519 |                                    ZXDH_PF_ASYNC_IRQ_MAX_COMP);
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:531:3: error: call to undeclared function 'zxdh_irq_pool_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     531 |                 zxdh_irq_pool_free(pf_irq_table->async_pool);
         |                 ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:536:44: error: no member named 'irq_table' in 'struct zxdh_core_dev'
     536 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                                         ~~~~~~~~  ^
>> drivers/net/ethernet/zte/dinghai/en_pf.c:544:7: error: incomplete definition of type 'struct zxdh_irq_table'
     544 |         table->priv = priv;
         |         ~~~~~^
   drivers/net/ethernet/zte/dinghai/en_pf.c:536:9: note: forward declaration of 'struct zxdh_irq_table'
     536 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                ^
>> drivers/net/ethernet/zte/dinghai/en_pf.c:547:15: error: use of undeclared identifier 'ZXDH_VF_VQS_CHANNELS_NUM'
     547 |                 total_vec = ZXDH_VF_VQS_CHANNELS_NUM +
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:548:8: error: use of undeclared identifier 'ZXDH_VF_ASYNC_CHANNELS_NUM'
     548 |                             ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
         |                             ^~~~~~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:548:37: error: use of undeclared identifier 'ZXDH_RDMA_CHANNELS_NUM'
     548 |                             ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
         |                                                          ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:550:15: error: use of undeclared identifier 'ZXDH_VQS_CHANNELS_NUM'
     550 |                 total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
         |                             ^~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:550:39: error: use of undeclared identifier 'ZXDH_ASYNC_CHANNELS_NUM'
     550 |                 total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
         |                                                     ^~~~~~~~~~~~~~~~~~~~~~~
   drivers/net/ethernet/zte/dinghai/en_pf.c:551:8: error: use of undeclared identifier 'ZXDH_RDMA_CHANNELS_NUM'
     551 |                             ZXDH_RDMA_CHANNELS_NUM;
         |                             ^~~~~~~~~~~~~~~~~~~~~~
>> drivers/net/ethernet/zte/dinghai/en_pf.c:534:5: warning: no previous prototype for function 'zxdh_pf_irq_table_init' [-Wmissing-prototypes]
     534 | int zxdh_pf_irq_table_init(struct zxdh_core_dev *zxdh_dev)
         |     ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:534:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     534 | int zxdh_pf_irq_table_init(struct zxdh_core_dev *zxdh_dev)
         | ^
         | static 
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:44: error: no member named 'irq_table' in 'struct zxdh_core_dev'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                                         ~~~~~~~~  ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:576:11: error: incomplete definition of type 'struct zxdh_irq_table'
     576 |         if (table->priv)
         |             ~~~~~^
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:9: note: forward declaration of 'struct zxdh_irq_table'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:577:34: error: incomplete definition of type 'struct zxdh_irq_table'
     577 |                 zxdh_pf_irq_pools_destroy(table->priv);
         |                                           ~~~~~^
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:9: note: forward declaration of 'struct zxdh_irq_table'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:578:14: error: incomplete definition of type 'struct zxdh_irq_table'
     578 |         kvfree(table->priv);
         |                ~~~~~^
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:9: note: forward declaration of 'struct zxdh_irq_table'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:579:7: error: incomplete definition of type 'struct zxdh_irq_table'
     579 |         table->priv = NULL;
         |         ~~~~~^
   drivers/net/ethernet/zte/dinghai/en_pf.c:574:9: note: forward declaration of 'struct zxdh_irq_table'
     574 |         struct zxdh_irq_table *table = &zxdh_dev->irq_table;
         |                ^
>> drivers/net/ethernet/zte/dinghai/en_pf.c:572:6: warning: no previous prototype for function 'zxdh_pf_irq_table_destroy' [-Wmissing-prototypes]
     572 | void zxdh_pf_irq_table_destroy(struct zxdh_core_dev *zxdh_dev)
         |      ^
   drivers/net/ethernet/zte/dinghai/en_pf.c:572:1: note: declare 'static' if the function is not intended to be used outside of this translation unit
     572 | void zxdh_pf_irq_table_destroy(struct zxdh_core_dev *zxdh_dev)
         | ^
         | static 
   fatal error: too many errors emitted, stopping now [-ferror-limit=]
   2 warnings and 20 errors generated.


vim +/ZXDH_VF_ASYNC_CHANNELS_NUM +507 drivers/net/ethernet/zte/dinghai/en_pf.c

   503	
   504	static int zxdh_pf_async_channels(struct zxdh_core_dev *zxdh_dev)
   505	{
   506		if (zxdh_pf_is_vf(zxdh_dev))
 > 507			return ZXDH_VF_ASYNC_CHANNELS_NUM;
   508	
 > 509		return ZXDH_ASYNC_CHANNELS_NUM;
   510	}
   511	
   512	static int zxdh_pf_irq_pools_init(struct zxdh_core_dev *zxdh_dev)
   513	{
 > 514		struct zxdh_pf_irq_table *pf_irq_table = zxdh_dev->irq_table.priv;
   515		struct zxdh_irq_pool *pool;
   516	
 > 517		pool = zxdh_irq_pool_alloc(zxdh_dev, 0, zxdh_pf_async_channels(zxdh_dev),
   518					   "zxdh_pf_async", ZXDH_PF_ASYNC_IRQ_MIN_COMP,
   519					   ZXDH_PF_ASYNC_IRQ_MAX_COMP);
   520		if (IS_ERR(pool))
   521			return PTR_ERR(pool);
   522	
   523		pf_irq_table->async_pool = pool;
   524	
   525		return 0;
   526	}
   527	
   528	static void zxdh_pf_irq_pools_destroy(struct zxdh_pf_irq_table *pf_irq_table)
   529	{
   530		if (pf_irq_table->async_pool)
 > 531			zxdh_irq_pool_free(pf_irq_table->async_pool);
   532	}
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
 > 544		table->priv = priv;
   545	
   546		if (zxdh_pf_is_vf(zxdh_dev))
 > 547			total_vec = ZXDH_VF_VQS_CHANNELS_NUM +
 > 548				    ZXDH_VF_ASYNC_CHANNELS_NUM + ZXDH_RDMA_CHANNELS_NUM;
   549		else
 > 550			total_vec = ZXDH_VQS_CHANNELS_NUM + ZXDH_ASYNC_CHANNELS_NUM +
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

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
