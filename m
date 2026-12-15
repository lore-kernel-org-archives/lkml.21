Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304167;
	b=K22U98IMxhqAiFLev1boc/24hr7JJfPajlGXlLRYgz7LrZme1lMkrOssBqCZeRC/uLwk
	 dQ3x6KWzi+8Qf8FgKxZTZVs7PWkoGalw2CREVabJYQkIAlI/JRyneO047S1TmGfX1QANT
	 hvhT0Dc04r2KWMOUHL23YgcsLZvO6UqPuwOUlF2dT+o2UoDlEcDw1CDtWnCNb3s2aAAF6
	 vuRT4tcesE6Gf967hnNjQwzaYasLEyDktTu6Q1A+AbypiDuR4wo1sp8Bsd/j+A4jDJbSJ
	 rSj1FAzvSbWlDxyo5lMm1RHB62cM1pOjpK0Y+L3lPG9vT4mMk7Y/tUPFQMowKd7MOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304167;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=3/QyPfkhoy9hJNGZEsuR7/cCtGdVHRyB9zxKwrwy/oA=;
	b=MSc/2rmKnCNIgiqMG2i5w+QECycq5sL18Jp2Sc8nH/Ia53kgYsEebSt1u1QDkXtmj25K
	 GDOxPHg7NmLlZeZBWmG7fy+ItdPg913bdlzp7DABR1h2xcE56tLIoYqNaSYX4CfbbfB1z
	 gGrCBFvJTHyXQJxrcuBu1bz6EZerzLHtefRIpjB6lEBw4bZg5a4MpAjHDCTtAyKQLKz5j
	 UkQ7/hBkGZMqyyxa4LpAnhbHxTet5ETteQUcK4ycCCiCrd50ndsrM92n/SaXR4sbPquuA
	 SyHIIf3AIxuj5jhlAiSkkI6tZlMYdkmk313AW5hyvRhL2+65Cs0iBrd0mrQ/nbsw5eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLw5T5Fq;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18819606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18819606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fLw5T5Fq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797304167; x=1828840167;
  h=date:from:to:cc:subject:message-id;
  bh=3/QyPfkhoy9hJNGZEsuR7/cCtGdVHRyB9zxKwrwy/oA=;
  b=fLw5T5Fq4ZubqniAHJpAkfQEZVpSYPCaxlaYYn7wgQX9SfyjKZ0G9t6c
   rwDHHTng/pK8uSldzOziT96eQHrEDR6jn4jmt8s8FigGkfRqBBI1QF53C
   lTgYmn+rjX1KxttClpFu1QgaR3ALyPJz3LrucCYVmzbrgffCeOZEv1ijB
   9wr+dmz9zvqFe8gdly4ChYHMtybLpN+SHQaQ1cz50C7eVUQYoNq8OkOdz
   dtwtOpfMlszj7sc2VIppuvnpzTYYCU+vT4TWzSYdbkjruPAXIIG19GOu5
   nkfkQgOdADM2Jik8QqL+FvfZ8CVzg+iBIbMJM4s17z92rClA2+pTs6uDC
   Q==;
X-CSE-ConnectionGUID: LI7Agl9oQI2Gu+m9ODBv7w==
X-CSE-MsgGUID: Jr1pIeYkTNagXahMcozipA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6238509"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6238509"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 19:09:27 -0800
X-CSE-ConnectionGUID: 0WyMN5tNRvyvS4J17BuR3g==
X-CSE-MsgGUID: mL8pNs2XRr2NVmqj1qnGgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16761042"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 14 Dec 2026 19:09:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdIuo-0000000033J-1ca5;
	Tue, 15 Dec 2026 03:09:22 +0000
Date: Tue, 15 Dec 2026 04:08:34 +0100
From: kernel test robot <lkp@intel.com>
To: Manish Rangankar <mrangankar@marvell.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>,
 Nilesh Javali <njavali@marvell.com>, Hannes Reinecke <hare@kernel.org>
Subject: drivers/scsi/qla2xxx/qla_os.c:4979:2-7: WARNING: NULL check
 before some freeing functions is not needed.
Message-ID: <20261215040132.vqSPhEe9-lkp@intel.com>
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
head:   741be8d29b7ed4f9410ff8e70589e93b816f150a
commit: 3d2e901768c763bc6372b8e272f81f8a56595988 scsi: qla2xxx: Add flash read/write interface for 29xx
date:   4 months ago
config: sparc-randconfig-r2100-20261214 (https://download.01.org/0day-ci/archive/20261215/20261215040132.vqSPhEe9-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3d2e901768c7 ("scsi: qla2xxx: Add flash read/write interface for 29xx")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215040132.vqSPhEe9-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/qla2xxx/qla_os.c:4979:2-7: WARNING: NULL check before some freeing functions is not needed.

vim +4979 drivers/scsi/qla2xxx/qla_os.c

  4923	
  4924	/*
  4925	* qla2x00_mem_free
  4926	*      Frees all adapter allocated memory.
  4927	*
  4928	* Input:
  4929	*      ha = adapter block pointer.
  4930	*/
  4931	static void
  4932	qla2x00_mem_free(struct qla_hw_data *ha)
  4933	{
  4934		qla2x00_free_fw_dump(ha);
  4935	
  4936		if (ha->mctp_dump)
  4937			dma_free_coherent(&ha->pdev->dev, MCTP_DUMP_SIZE, ha->mctp_dump,
  4938			    ha->mctp_dump_dma);
  4939		ha->mctp_dump = NULL;
  4940	
  4941		mempool_destroy(ha->srb_mempool);
  4942		ha->srb_mempool = NULL;
  4943	
  4944		if (ha->dcbx_tlv)
  4945			dma_free_coherent(&ha->pdev->dev, DCBX_TLV_DATA_SIZE,
  4946			    ha->dcbx_tlv, ha->dcbx_tlv_dma);
  4947		ha->dcbx_tlv = NULL;
  4948	
  4949		if (ha->xgmac_data)
  4950			dma_free_coherent(&ha->pdev->dev, XGMAC_DATA_SIZE,
  4951			    ha->xgmac_data, ha->xgmac_data_dma);
  4952		ha->xgmac_data = NULL;
  4953	
  4954		if (ha->sns_cmd)
  4955			dma_free_coherent(&ha->pdev->dev, sizeof(struct sns_cmd_pkt),
  4956			ha->sns_cmd, ha->sns_cmd_dma);
  4957		ha->sns_cmd = NULL;
  4958		ha->sns_cmd_dma = 0;
  4959	
  4960		if (ha->ct_sns)
  4961			dma_free_coherent(&ha->pdev->dev, sizeof(struct ct_sns_pkt),
  4962			ha->ct_sns, ha->ct_sns_dma);
  4963		ha->ct_sns = NULL;
  4964		ha->ct_sns_dma = 0;
  4965	
  4966		if (ha->sfp_data)
  4967			dma_free_coherent(&ha->pdev->dev, SFP_DEV_SIZE, ha->sfp_data,
  4968			    ha->sfp_data_dma);
  4969		ha->sfp_data = NULL;
  4970	
  4971		if (ha->flt)
  4972			dma_free_coherent(&ha->pdev->dev,
  4973			    sizeof(struct qla_flt_header) + FLT_REGIONS_SIZE,
  4974			    ha->flt, ha->flt_dma);
  4975		ha->flt = NULL;
  4976		ha->flt_dma = 0;
  4977	
  4978		if (ha->flt_data)
> 4979			vfree(ha->flt_data);
  4980		ha->flt_data = NULL;
  4981	
  4982		if (ha->ms_iocb)
  4983			dma_pool_free(ha->s_dma_pool, ha->ms_iocb, ha->ms_iocb_dma);
  4984		ha->ms_iocb = NULL;
  4985		ha->ms_iocb_dma = 0;
  4986	
  4987		if (ha->sf_init_cb)
  4988			dma_pool_free(ha->s_dma_pool,
  4989				      ha->sf_init_cb, ha->sf_init_cb_dma);
  4990	
  4991		if (ha->ex_init_cb)
  4992			dma_pool_free(ha->s_dma_pool,
  4993				ha->ex_init_cb, ha->ex_init_cb_dma);
  4994		ha->ex_init_cb = NULL;
  4995		ha->ex_init_cb_dma = 0;
  4996	
  4997		if (ha->async_pd)
  4998			dma_pool_free(ha->s_dma_pool, ha->async_pd, ha->async_pd_dma);
  4999		ha->async_pd = NULL;
  5000		ha->async_pd_dma = 0;
  5001	
  5002		dma_pool_destroy(ha->s_dma_pool);
  5003		ha->s_dma_pool = NULL;
  5004	
  5005		if (ha->gid_list)
  5006			dma_free_coherent(&ha->pdev->dev, qla2x00_gid_list_size(ha),
  5007			ha->gid_list, ha->gid_list_dma);
  5008		ha->gid_list = NULL;
  5009		ha->gid_list_dma = 0;
  5010	
  5011		if (ha->base_qpair && !list_empty(&ha->base_qpair->dsd_list)) {
  5012			struct dsd_dma *dsd_ptr, *tdsd_ptr;
  5013	
  5014			/* clean up allocated prev pool */
  5015			list_for_each_entry_safe(dsd_ptr, tdsd_ptr,
  5016						 &ha->base_qpair->dsd_list, list) {
  5017				dma_pool_free(ha->dl_dma_pool, dsd_ptr->dsd_addr,
  5018					      dsd_ptr->dsd_list_dma);
  5019				list_del(&dsd_ptr->list);
  5020				kfree(dsd_ptr);
  5021			}
  5022		}
  5023	
  5024		dma_pool_destroy(ha->dl_dma_pool);
  5025		ha->dl_dma_pool = NULL;
  5026	
  5027		dma_pool_destroy(ha->fcp_cmnd_dma_pool);
  5028		ha->fcp_cmnd_dma_pool = NULL;
  5029	
  5030		mempool_destroy(ha->ctx_mempool);
  5031		ha->ctx_mempool = NULL;
  5032	
  5033		if (ql2xenabledif && ha->dif_bundl_pool) {
  5034			struct dsd_dma *dsd, *nxt;
  5035	
  5036			list_for_each_entry_safe(dsd, nxt, &ha->pool.unusable.head,
  5037						 list) {
  5038				list_del(&dsd->list);
  5039				dma_pool_free(ha->dif_bundl_pool, dsd->dsd_addr,
  5040					      dsd->dsd_list_dma);
  5041				ha->dif_bundle_dma_allocs--;
  5042				kfree(dsd);
  5043				ha->dif_bundle_kallocs--;
  5044				ha->pool.unusable.count--;
  5045			}
  5046			list_for_each_entry_safe(dsd, nxt, &ha->pool.good.head, list) {
  5047				list_del(&dsd->list);
  5048				dma_pool_free(ha->dif_bundl_pool, dsd->dsd_addr,
  5049					      dsd->dsd_list_dma);
  5050				ha->dif_bundle_dma_allocs--;
  5051				kfree(dsd);
  5052				ha->dif_bundle_kallocs--;
  5053			}
  5054		}
  5055	
  5056		dma_pool_destroy(ha->dif_bundl_pool);
  5057		ha->dif_bundl_pool = NULL;
  5058	
  5059		qlt_mem_free(ha);
  5060		qla_remove_hostmap(ha);
  5061	
  5062		if (ha->init_cb)
  5063			dma_free_coherent(&ha->pdev->dev, ha->init_cb_size,
  5064				ha->init_cb, ha->init_cb_dma);
  5065	
  5066		dma_pool_destroy(ha->purex_dma_pool);
  5067		ha->purex_dma_pool = NULL;
  5068	
  5069		if (ha->elsrej.c) {
  5070			dma_free_coherent(&ha->pdev->dev, ha->elsrej.size,
  5071			    ha->elsrej.c, ha->elsrej.cdma);
  5072			ha->elsrej.c = NULL;
  5073		}
  5074	
  5075		if (ha->lsrjt.c) {
  5076			dma_free_coherent(&ha->pdev->dev, ha->lsrjt.size, ha->lsrjt.c,
  5077					  ha->lsrjt.cdma);
  5078			ha->lsrjt.c = NULL;
  5079		}
  5080	
  5081		ha->init_cb = NULL;
  5082		ha->init_cb_dma = 0;
  5083	
  5084		vfree(ha->optrom_buffer);
  5085		ha->optrom_buffer = NULL;
  5086		kfree(ha->nvram);
  5087		ha->nvram = NULL;
  5088		kfree(ha->npiv_info);
  5089		ha->npiv_info = NULL;
  5090		kfree(ha->swl);
  5091		ha->swl = NULL;
  5092		kfree(ha->loop_id_map);
  5093		ha->sf_init_cb = NULL;
  5094		ha->sf_init_cb_dma = 0;
  5095		ha->loop_id_map = NULL;
  5096	
  5097		kfree(ha->vp_map);
  5098		ha->vp_map = NULL;
  5099	}
  5100	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
