Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266329;
	b=eJ17/3Sq73QlNU+/hLhEoEnx1k0XO/vnecHBIAFWqkPahSxjwFrk1dig196mNAy2R2MQ
	 9o/wnmTBt8MxPbvuFUylpfamLt+HW3zdGPBCrupR/KvLyBjwbhlElm5BNEcZwdtSkUsV2
	 Ot9HkbOzBEShmo0j5No9J4E0qm8vrES5zKf39847sMIxKLlv54HflMU+mKc6pH2XXFHD4
	 oU46jl77II6dxtfKtHn+oTMtY+3+ruz0L7tauFieq0amAhpRMUYSkUanw9M6sGY081X02
	 THD/AKInoXZu85ppuiCuisc+zrp8VaKFBgq7CW1SrgOj5d0+CXChY5u6+vfns3eZ3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266329;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lwcufA1qus2hTBlT/yHgL9MHN/+Pkf//w0AlW+M7/b8=;
	b=k6LEfD/KnVymFeJt+/lC9nEZ96AInA9b5944ad3xEa7qXrJXnnhrEDfPs0yDDUke6VsB
	 RHN6hng2LhcdROstXurh8ji7cNQu58l8IpUMfHIjkYMOt/OBwyEF7npjAK44mJ1lYqof4
	 M1VLjl9xBiXgfJmYuZ0V/1uqy6AjLDFVhOeN7gQfPW3XcXBOmnnJBcq+a44IkH+6bm3jw
	 974OHseYp1jqVl1Ioq9qElwd5OHTnwnj7a1KtsANVbeQnsgG4OfWZQX2o7IFvT8bWDaDV
	 Oknqm8UY3Yh6/nnF9o5Qb84m9dtaNjxmJw2OCS+icF6b+5wfYA5nF1TaPL3R7Yc2yUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DpyZnFlP;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6393606A32C;
	Thu,  3 Dec 2026 02:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6393606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DpyZnFlP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796266329; x=1827802329;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=lwcufA1qus2hTBlT/yHgL9MHN/+Pkf//w0AlW+M7/b8=;
  b=DpyZnFlPzz3nEnL4ISfeJLD35WYufDHlruRIZSsQxmQBlvezDqx8Bsum
   E9vTuHAYKGjkWuHGLpcwE/oOjYc8xhTbsgwqKjvaIJla6OJOxxRYjaQCy
   NMSj7xG9rzc2DXHVbu+g3siSBOvs3Xlj4S+oYoCorR3Acn3UMjhG13duT
   ncrBOaPYzyS7h0tyD2nBAPCp0D9zuChRRorpgUAxhQey/FNZeg/V0HIeA
   vBfmmOOImRDycXR/5q63GQinTLAMiRs70DLJMONdbYCLQYtwImCX1f5N7
   /I2WuRzF4ftxOT9kVqdLA5B+fBoAHhGglrRTu/Q6XuRlb2NX1tluKAvDz
   g==;
X-CSE-ConnectionGUID: kU3W8I+ZQM21kf40pGG9FA==
X-CSE-MsgGUID: DBL1OBVaR7e1bnKPPBct3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5207122"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5207122"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:52:08 -0800
X-CSE-ConnectionGUID: q42+ofbCRvO82Ol32axWrQ==
X-CSE-MsgGUID: 9y59+s5bTjarb113nKUg6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="14002442"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa006.fm.intel.com with ESMTP; 02 Dec 2026 18:52:05 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYwvS-00000001gll-0X6I;
	Thu, 03 Dec 2026 02:52:02 +0000
Date: Thu, 3 Dec 2026 10:51:45 +0800
From: kernel test robot <lkp@intel.com>
To: han.junyang@zte.com.cn, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
	horms@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org, han.junyang@zte.com.cn, ran.ming@zte.com.cn,
	han.chengfei@zte.com.cn, zhang.yanze@zte.com.cn
Subject: Re: [PATCH net-next v7 1/2] dinghai: add MSI-X interrupt pools
Message-ID: <20261203104704.ZrYQAe8h-lkp@intel.com>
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
config: um-allyesconfig (https://download.01.org/0day-ci/archive/20261203/20261203104704.ZrYQAe8h-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203104704.ZrYQAe8h-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203104704.ZrYQAe8h-lkp@intel.com/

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
   drivers/net/ethernet/zte/dinghai/en_pf.c:534:5: warning: no previous prototype for 'zxdh_pf_irq_table_init' [-Wmissing-prototypes]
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
   drivers/net/ethernet/zte/dinghai/en_pf.c:572:6: warning: no previous prototype for 'zxdh_pf_irq_table_destroy' [-Wmissing-prototypes]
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
   drivers/net/ethernet/zte/dinghai/en_pf.c:584:18: warning: no previous prototype for 'zxdh_pf_async_irq_request' [-Wmissing-prototypes]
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
   drivers/net/ethernet/zte/dinghai/en_pf.c: In function 'zxdh_pf_async_channels':
>> drivers/net/ethernet/zte/dinghai/en_pf.c:510:1: warning: control reaches end of non-void function [-Wreturn-type]
     510 | }
         | ^


vim +510 drivers/net/ethernet/zte/dinghai/en_pf.c

   503	
   504	static int zxdh_pf_async_channels(struct zxdh_core_dev *zxdh_dev)
   505	{
   506		if (zxdh_pf_is_vf(zxdh_dev))
   507			return ZXDH_VF_ASYNC_CHANNELS_NUM;
   508	
   509		return ZXDH_ASYNC_CHANNELS_NUM;
 > 510	}
   511	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
