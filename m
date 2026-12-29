Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=47.88.81.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532666;
	b=Ib26TpbOFAOd+FutslSfnGgri6scb/j6UuKrf8BdmI29lWm+FCV8kBWcy5aef4gYVvVm
	 vZgEKMUOQ0WTqPM2o/p/ynDvzfciGj9NJAtUVz1JEkkBMSD0EyD8JJNSLXXtCOCQ8ClC9
	 rRpw56n9Tr+i4CWPwiiVyk9ZAorSc5ztiOZUSnXvflkkj4SK2XsDVcadKtzAj86sXZUv/
	 CROdRVLAgpf9RQwTk9M2Vfo8Y/UVlNNQv1vWaGS9UidXv1doUduWnFVUeGo6YgHCxSX6K
	 2YkBoKpBsGNvNE0Juhio0peVDc992tYvitF1ip5NaY8TXLpiJWDt63yD4dOFwMgy4UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532666;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=AmHbTUsZSHWoeUluW6gm1XGXaRSoigntucOxidzyyN8=;
	b=MTi7fuARfYGaT48unCMaFtNA1NL+8E4yYGuKkosUcYYaNFfI5KM3QMGmm2cGr7wDsRcz
	 YpIrdwsZeLwcIv+86dEZLq3wpWD8chfSIBZqPEFf/1E35kPAoRtw39t65cIBVPda6rT5M
	 HVsuCTm31OOPm22KrAouVYkEsH6fDNj9AcAzssd8BkwVhFrJK9Z2hdJ70Sgpy0CPWMR1z
	 TTTg8qtwm6wjJo5I6ixroOko7XwmV4N4RTzvqPLXmtxDQqi09Wj5wn85DxjaDbI9ZdWr4
	 W0vVQogm1/JX0+y+IvCeTmHhhcIIyWF9tLZTDKDcoPhRu2HjTCQ+UlY7rXawSuilcPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=EHhpItZP;
	arc=none smtp.remote-ip=47.88.81.251
Received: from mail-m81251.netease.com (mail-m81251.netease.com [47.88.81.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABD0606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ABD0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=EHhpItZP
Received: from [10.0.103.19] (unknown [124.90.103.159])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7296af689;
	Tue, 29 Dec 2026 16:24:12 +0800 (GMT+08:00)
Message-ID: <d7a93ad3-bee1-459d-9965-e37ee0b683bf@leap-io-kernel.com>
Date: Tue, 29 Dec 2026 16:24:10 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: drivers/scsi/leapraid/leapraid_os.c:185:1-20: leapraid_issue_tm()
 asserts &adapter->driver_cmds.tm_cmd.mutex is held but lacks
 __must_hold(&adapter->driver_cmds.tm_cmd.mutex) or
 __must_hold_shared(&adapter->driver_cmds.tm_cmd.mutex); check prototype (fwd)
To: Julia Lawall <julia.lawall@inria.fr>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Martin K. Petersen (Oracle)" <mkp@kernel.org>,
 Damien Le Moal <dlemoal@kernel.org>, Hannes Reinecke <hare@kernel.org>
References: <cfb0c1ee-bbb8-222b-d8b9-e691f8540e14@inria.fr>
From: Dongdong Hao <doubled@leap-io-kernel.com>
In-Reply-To: <cfb0c1ee-bbb8-222b-d8b9-e691f8540e14@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2c0e65e7f03aekunm9a696a8485ebf6
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSEJPVk5MSxpLQhlNT0IeGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VQktVSktIVUpOQllXWRYaDxIVHRRZQVlLVUtVS1
	VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=EHhpItZPCcVlOds2TtfnKk2XRYwbQt70hAnnV5/5/cxZlJj3c40b7o2yPhzIbIE7OfI8LOYCbLd3mlS2F/zQmMCVV9rZ2pePvCRe+ZleTpNDPqZ7LF+tMUbSLGAEbPiYw9RtzlTXG31D+4ffeSNHDt4ktvkanrSWDO4nrkOprInu3P8Mdbkzob2Ag+nIoqhG9MoQdOBsd89J6Vlt/Qqrph+FWGRhbcYQYJDf0sOC2o//oLIrERi3LmPEFhmO2KdqNQkbJJCBpncuO33+UOnLJIB1GZL9FxoRQLHER6RHXkToGwGbVIsj03krDKhsaOFkPGm/mYnPonTeQRWLQc2xnA==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=AmHbTUsZSHWoeUluW6gm1XGXaRSoigntucOxidzyyN8=;
	h=date:mime-version:subject:message-id:from;

在 2026/12/29 0:38, Julia Lawall 写道:
> Using __must_hold allows clang to check callers.
> 
> julia

Hi Julia,

Thanks for both reports. I'll add the __must_hold() annotations
to all five functions right away and send a single patch covering
both reports.

Best regards,
Dongdong

> 
> ---------- Forwarded message ----------
> Date: Mon, 28 Dec 2026 07:55:50 +0100
> From: kernel test robot <lkp@intel.com>
> To: oe-kbuild@lists.linux.dev
> Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
> Subject: drivers/scsi/leapraid/leapraid_os.c:185:1-20: leapraid_issue_tm()
>     asserts &adapter->driver_cmds.tm_cmd.mutex is held but lacks
>     __must_hold(&adapter->driver_cmds.tm_cmd.mutex) or
>     __must_hold_shared(&adapter->driver_cmds.tm_cmd.mutex); check prototype
> 
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> CC: linux-kernel@vger.kernel.org
> TO: Dongdong Hao <doubled@leap-io-kernel.com>
> CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
> CC: Damien Le Moal <dlemoal@kernel.org>
> CC: Hannes Reinecke <hare@kernel.org>
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> commit: 5597088c9e79c94905367c580bb3ff21136b084a scsi: leapraid: Add new SCSI driver
> date:   5 months ago
> :::::: branch date: 4 days ago
> :::::: commit date: 5 months ago
> config: arm-randconfig-r2111-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228075211.y6nyHgxo-lkp@intel.com/config)
> compiler: arm-linux-gnueabi-gcc (GCC) 14.4.0
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Julia Lawall <julia.lawall@inria.fr>
> | Closes: https://lore.kernel.org/r/20261228075211.y6nyHgxo-lkp@intel.com/
> 
> cocci warnings: (new ones prefixed by >>)
>>> drivers/scsi/leapraid/leapraid_os.c:185:1-20: leapraid_issue_tm() asserts &adapter->driver_cmds.tm_cmd.mutex is held but lacks __must_hold(&adapter->driver_cmds.tm_cmd.mutex) or __must_hold_shared(&adapter->driver_cmds.tm_cmd.mutex); check prototype
> 
> vim +185 drivers/scsi/leapraid/leapraid_os.c
> 
> 5597088c9e79c94 Dongdong Hao 2026-08-04  171
> 5597088c9e79c94 Dongdong Hao 2026-08-04  172  int leapraid_issue_tm(struct leapraid_adapter *adapter, u16 hdl, uint channel,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  173  		      uint id, uint lun, u8 type,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  174  		      u16 target_taskid, u8 tr_method)
> 5597088c9e79c94 Dongdong Hao 2026-08-04  175  {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  176  	struct leapraid_scsi_tm_req *scsi_tm_req;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  177  	struct leapraid_scsiio_req *scsiio_req;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  178  	struct leapraid_io_req_tracker *io_req_tracker = NULL;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  179  	u16 msix_task;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  180  	u16 taskid;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  181  	bool issue_reset = false;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  182  	u32 db;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  183  	int rc;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  184
> 5597088c9e79c94 Dongdong Hao 2026-08-04 @185  	lockdep_assert_held(&adapter->driver_cmds.tm_cmd.mutex);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  186
> 5597088c9e79c94 Dongdong Hao 2026-08-04  187  	if (adapter->access_ctrl.shost_recovering ||
> 5597088c9e79c94 Dongdong Hao 2026-08-04  188  	    adapter->access_ctrl.host_removing ||
> 5597088c9e79c94 Dongdong Hao 2026-08-04  189  	    adapter->access_ctrl.pcie_recovering) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  190  		dev_info(&adapter->pdev->dev,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  191  			 "%s %s: Host is recovering, skip tm command!\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  192  			 __func__, adapter->adapter_attr.name);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  193  		return FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  194  	}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  195
> 5597088c9e79c94 Dongdong Hao 2026-08-04  196  	db = leapraid_readl(&adapter->iomem_base->db);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  197  	if (db & LEAPRAID_DB_USED) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  198  		dev_info(&adapter->pdev->dev,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  199  			 "%s Unexpected db status, issuing hard reset!\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  200  			 adapter->adapter_attr.name);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  201  		dev_info(&adapter->pdev->dev, "%s:%d: call hard_reset\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  202  			 __func__, __LINE__);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  203  		rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  204  		return !rc ? SUCCESS : FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  205  	}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  206
> 5597088c9e79c94 Dongdong Hao 2026-08-04  207  	if ((db & LEAPRAID_DB_MASK) == LEAPRAID_DB_FAULT) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  208  		dev_info(&adapter->pdev->dev, "%s:%d: call hard_reset\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  209  			 __func__, __LINE__);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  210  		rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  211  		return !rc ? SUCCESS : FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  212  	}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  213
> 5597088c9e79c94 Dongdong Hao 2026-08-04  214  	if (type == LEAPRAID_TM_TASKTYPE_ABORT_TASK)
> 5597088c9e79c94 Dongdong Hao 2026-08-04  215  		io_req_tracker =
> 5597088c9e79c94 Dongdong Hao 2026-08-04  216  			leapraid_get_io_tracker_from_taskid(adapter,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  217  							    target_taskid);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  218
> 5597088c9e79c94 Dongdong Hao 2026-08-04  219  	adapter->driver_cmds.tm_cmd.status = LEAPRAID_CMD_PENDING;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  220  	scsi_tm_req =
> 5597088c9e79c94 Dongdong Hao 2026-08-04  221  		leapraid_get_task_desc(adapter,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  222  				       adapter->driver_cmds.tm_cmd.hp_taskid);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  223  	leapraid_build_tm_req(scsi_tm_req, hdl, lun, type, tr_method,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  224  			      target_taskid);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  225  	memset(&adapter->driver_cmds.tm_cmd.reply, 0,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  226  	       sizeof(struct leapraid_scsi_tm_rep));
> 5597088c9e79c94 Dongdong Hao 2026-08-04  227  	leapraid_set_tm_flg(adapter, hdl);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  228  	init_completion(&adapter->driver_cmds.tm_cmd.done);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  229  	if (type == LEAPRAID_TM_TASKTYPE_ABORT_TASK &&
> 5597088c9e79c94 Dongdong Hao 2026-08-04  230  	    io_req_tracker &&
> 5597088c9e79c94 Dongdong Hao 2026-08-04  231  	    io_req_tracker->msix_io < adapter->adapter_attr.rq_cnt)
> 5597088c9e79c94 Dongdong Hao 2026-08-04  232  		msix_task = io_req_tracker->msix_io;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  233  	else
> 5597088c9e79c94 Dongdong Hao 2026-08-04  234  		msix_task = 0;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  235  	taskid = adapter->driver_cmds.tm_cmd.hp_taskid;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  236  	leapraid_fire_hpr_task(adapter, taskid, msix_task);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  237  	wait_for_completion_timeout(&adapter->driver_cmds.tm_cmd.done,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  238  				    LEAPRAID_TM_CMD_TIMEOUT * HZ);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  239  	if (!(adapter->driver_cmds.tm_cmd.status & LEAPRAID_CMD_DONE)) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  240  		dev_err(&adapter->pdev->dev,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  241  			"%s: TM cmd timeout, status=0x%x\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  242  			__func__, adapter->driver_cmds.tm_cmd.status);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  243  		leapraid_log_req_context(adapter, taskid, scsi_tm_req);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  244  		issue_reset =
> 5597088c9e79c94 Dongdong Hao 2026-08-04  245  			leapraid_check_reset(
> 5597088c9e79c94 Dongdong Hao 2026-08-04  246  				adapter->driver_cmds.tm_cmd.status);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  247  		if (issue_reset) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  248  			dev_info(&adapter->pdev->dev,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  249  				 "%s:%d: call hard_reset\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  250  				 __func__, __LINE__);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  251  			rc = leapraid_hard_reset_handler(adapter, FULL_RESET);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  252  			rc = !rc ? SUCCESS : FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  253  			goto out_cleanup;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  254  		}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  255  	}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  256
> 5597088c9e79c94 Dongdong Hao 2026-08-04  257  	leapraid_sync_irqs(adapter, false);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  258
> 5597088c9e79c94 Dongdong Hao 2026-08-04  259  	switch (type) {
> 5597088c9e79c94 Dongdong Hao 2026-08-04  260  	case LEAPRAID_TM_TASKTYPE_TARGET_RESET:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  261  	case LEAPRAID_TM_TASKTYPE_ABRT_TASK_SET:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  262  	case LEAPRAID_TM_TASKTYPE_LOGICAL_UNIT_RESET:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  263  		rc = leapraid_tm_post_processing(adapter, hdl, channel, id,
> 5597088c9e79c94 Dongdong Hao 2026-08-04  264  						 lun, type, target_taskid);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  265  		break;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  266  	case LEAPRAID_TM_TASKTYPE_ABORT_TASK:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  267  		rc = SUCCESS;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  268  		scsiio_req = leapraid_get_task_desc(adapter, target_taskid);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  269  		if (le16_to_cpu(scsiio_req->dev_hdl) != hdl)
> 5597088c9e79c94 Dongdong Hao 2026-08-04  270  			break;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  271  		dev_err(&adapter->pdev->dev, "%s: Abort failed, hdl=0x%04x\n",
> 5597088c9e79c94 Dongdong Hao 2026-08-04  272  			adapter->adapter_attr.name, hdl);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  273  		rc = FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  274  		break;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  275  	case LEAPRAID_TM_TASKTYPE_QUERY_TASK:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  276  		rc = SUCCESS;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  277  		break;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  278  	default:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  279  		rc = FAILED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  280  		break;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  281  	}
> 5597088c9e79c94 Dongdong Hao 2026-08-04  282
> 5597088c9e79c94 Dongdong Hao 2026-08-04  283  out_cleanup:
> 5597088c9e79c94 Dongdong Hao 2026-08-04  284  	leapraid_clear_tm_flg(adapter, hdl);
> 5597088c9e79c94 Dongdong Hao 2026-08-04  285  	adapter->driver_cmds.tm_cmd.status = LEAPRAID_CMD_NOT_USED;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  286  	return rc;
> 5597088c9e79c94 Dongdong Hao 2026-08-04  287  }
> 5597088c9e79c94 Dongdong Hao 2026-08-04  288
> 
