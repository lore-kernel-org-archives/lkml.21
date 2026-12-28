Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456150;
	b=u/tqylLohFDPTXjfIlyEB1oUR11hcBsF93Hwe2M+RDOmDtQYxCTFI27Q1QWrEnTZbTQv
	 yk7sMEgsOA/meWql4sMrRNaETxGSGEd0EpkHqvXGnQOs9tvY/TwMl0K2nf5GJ3xMu36/4
	 wYwbIGv38w+iVmMOyOQ2RRClQgxWYo2/Sr3qgr+oKzpVPR6drlurg529FVizSP1sidG4a
	 At93G8n5y/2yk46vhd6esAlet1qUzB7LC6Z+MlCp0xLvp1s02uJn/BmI/iqxzi2uYtEOz
	 51j3J5EsKo0k3lG2yRDNuwxQ/3Yg2ovIvEAB4J0x3nDJDasfCLENZsg0eg6L/s7NaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456150;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=5xGHcoJimDNuH7gOePDhxJATaLzpRg32szNq6Rp9Z4k=;
	b=dDqMr7wwQis92x6qEPA4/Xs6eP+uhv1L1j/NCD3dm06mTNvoAFDcYNyBHdg0tmE/+4No
	 Mxxr6UW6fWoGO3sBJkkk7vT3wuGfCQyoeb4QRO6LtEzZnvy+Bv9OvfjJzHiHj8pcwWF23
	 0HfNFu5bG1wOGyA0QfYzDaAjucVkowQioIV9PvzeJ8b/YRebUbArPwtkIVqZZ/xiDJqeg
	 NEDYn75GqkFNv0v71LZPTtBBSMNWibJHIb9i46LdNxSuk327OHK3gQa12vKaABWE5Fn1r
	 5HAgZRBBWqjx0gHwFDCnAetLuV0LjEgxF0Rs40Lvow13WdG9mz6F2HvDbGk887yLgng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="FL/RJXAF";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E66606A6AF
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E66606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=FL/RJXAF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5xGHcoJimDNuH7gOePDhxJATaLzpRg32szNq6Rp9Z4k=;
  b=FL/RJXAF7v0EsvVrJ14k+7Imo4bv28jUMeGj5eIQcRGVbE2WU0W5Kf6n
   Vjxb53doLeM9TtgIxIKSVeyA9FUxU6y3uya8HTXswlaJo0AzymJGP6ymz
   Fs0FL698GBgmpqJgYGTcz3OEoLPNyDXv9NF31zfl741lU3JvxWc9/1oyl
   8=;
X-CSE-ConnectionGUID: VtDPicGoS4Klg03mTVve7w==
X-CSE-MsgGUID: 0FXtMir8SeyEmGezrSaUtw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,131,1794870000"; 
   d="scan'208";a="166620606"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:08:59 +0100
Date: Mon, 28 Dec 2026 12:08:58 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Dongdong Hao <doubled@leap-io-kernel.com>
cc: "Martin K. Petersen (Oracle)" <mkp@kernel.org>, 
    Damien Le Moal <dlemoal@kernel.org>, Hannes Reinecke <hare@kernel.org>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/scsi/leapraid/leapraid_func.c:976:1-19:
 leapraid_hold_lock_get_sas_dev_from_tgt() asserts &adapter->dev_topo.sas_dev_lock
 is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check
 prototype (fwd)
Message-ID: <ffed0ee8-d11c-c315-24d6-2d0087f12512@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold will cause clang to check the callers.

julia

---------- Forwarded message ----------
Date: Mon, 28 Dec 2026 12:00:19 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/scsi/leapraid/leapraid_func.c:976:1-19:
    leapraid_hold_lock_get_sas_dev_from_tgt() asserts
    &adapter->dev_topo.sas_dev_lock is held but lacks
    __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Dongdong Hao <doubled@leap-io-kernel.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
CC: Damien Le Moal <dlemoal@kernel.org>
CC: Hannes Reinecke <hare@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: 5597088c9e79c94905367c580bb3ff21136b084a scsi: leapraid: Add new SCSI driver
date:   5 months ago
:::::: branch date: 4 days ago
:::::: commit date: 5 months ago
config: i386-randconfig-2104-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228115505.Ap0ylG3X-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228115505.Ap0ylG3X-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/leapraid/leapraid_func.c:976:1-19: leapraid_hold_lock_get_sas_dev_from_tgt() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1059:1-19: leapraid_hold_lock_get_sas_dev_by_addr_and_rphy() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1089:1-19: leapraid_hold_lock_get_sas_dev_by_addr() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype
>> drivers/scsi/leapraid/leapraid_func.c:1132:1-19: leapraid_hold_lock_get_sas_dev_by_hdl() asserts &adapter->dev_topo.sas_dev_lock is held but lacks __must_hold(&adapter->dev_topo.sas_dev_lock); check prototype

vim +976 drivers/scsi/leapraid/leapraid_func.c

5597088c9e79c94 Dongdong Hao 2026-08-04   971
5597088c9e79c94 Dongdong Hao 2026-08-04   972  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_from_tgt(
5597088c9e79c94 Dongdong Hao 2026-08-04   973  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   974  		struct leapraid_starget_priv *tgt_priv)
5597088c9e79c94 Dongdong Hao 2026-08-04   975  {
5597088c9e79c94 Dongdong Hao 2026-08-04  @976  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04   977  	if (tgt_priv->sas_dev)
5597088c9e79c94 Dongdong Hao 2026-08-04   978  		leapraid_sdev_get(tgt_priv->sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04   979
5597088c9e79c94 Dongdong Hao 2026-08-04   980  	return tgt_priv->sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   981  }
5597088c9e79c94 Dongdong Hao 2026-08-04   982
5597088c9e79c94 Dongdong Hao 2026-08-04   983  struct leapraid_sas_dev *leapraid_get_sas_dev_from_tgt(
5597088c9e79c94 Dongdong Hao 2026-08-04   984  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   985  		struct leapraid_starget_priv *tgt_priv)
5597088c9e79c94 Dongdong Hao 2026-08-04   986  {
5597088c9e79c94 Dongdong Hao 2026-08-04   987  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   988  	unsigned long flags;
5597088c9e79c94 Dongdong Hao 2026-08-04   989
5597088c9e79c94 Dongdong Hao 2026-08-04   990  	spin_lock_irqsave(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04   991  	sas_dev = leapraid_hold_lock_get_sas_dev_from_tgt(adapter, tgt_priv);
5597088c9e79c94 Dongdong Hao 2026-08-04   992  	spin_unlock_irqrestore(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04   993  	return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04   994  }
5597088c9e79c94 Dongdong Hao 2026-08-04   995
5597088c9e79c94 Dongdong Hao 2026-08-04   996  static struct leapraid_card_port *leapraid_get_port_by_id(
5597088c9e79c94 Dongdong Hao 2026-08-04   997  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04   998  		u8 port_id, bool skip_dirty)
5597088c9e79c94 Dongdong Hao 2026-08-04   999  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1000  	struct leapraid_card_port *port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1001  	struct leapraid_card_port *dirty_port = NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1002
5597088c9e79c94 Dongdong Hao 2026-08-04  1003  	if (!adapter->adapter_attr.enable_mp)
5597088c9e79c94 Dongdong Hao 2026-08-04  1004  		port_id = LEAPRAID_DISABLE_MP_PORT_ID;
5597088c9e79c94 Dongdong Hao 2026-08-04  1005
5597088c9e79c94 Dongdong Hao 2026-08-04  1006  	list_for_each_entry(port, &adapter->dev_topo.card_port_list, list) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1007  		if (port->port_id != port_id)
5597088c9e79c94 Dongdong Hao 2026-08-04  1008  			continue;
5597088c9e79c94 Dongdong Hao 2026-08-04  1009
5597088c9e79c94 Dongdong Hao 2026-08-04  1010  		if (!(port->flg & LEAPRAID_CARD_PORT_FLG_DIRTY))
5597088c9e79c94 Dongdong Hao 2026-08-04  1011  			return port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1012
5597088c9e79c94 Dongdong Hao 2026-08-04  1013  		if (skip_dirty && !dirty_port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1014  			dirty_port = port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1015  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1016
5597088c9e79c94 Dongdong Hao 2026-08-04  1017  	if (dirty_port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1018  		return dirty_port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1019
5597088c9e79c94 Dongdong Hao 2026-08-04  1020  	if (unlikely(!adapter->adapter_attr.enable_mp)) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1021  		port = kzalloc_obj(*port, GFP_ATOMIC);
5597088c9e79c94 Dongdong Hao 2026-08-04  1022  		if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1023  			dev_warn(&adapter->pdev->dev,
5597088c9e79c94 Dongdong Hao 2026-08-04  1024  				 "%s: Failed to alloc port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1025  			return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1026  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1027
5597088c9e79c94 Dongdong Hao 2026-08-04  1028  		port->port_id = LEAPRAID_DISABLE_MP_PORT_ID;
5597088c9e79c94 Dongdong Hao 2026-08-04  1029  		list_add_tail(&port->list, &adapter->dev_topo.card_port_list);
5597088c9e79c94 Dongdong Hao 2026-08-04  1030  		return port;
5597088c9e79c94 Dongdong Hao 2026-08-04  1031  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1032
5597088c9e79c94 Dongdong Hao 2026-08-04  1033  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1034  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1035
5597088c9e79c94 Dongdong Hao 2026-08-04  1036  struct leapraid_vphy *leapraid_get_vphy_by_phy(struct leapraid_card_port *port,
5597088c9e79c94 Dongdong Hao 2026-08-04  1037  					       u32 phy_seq_num)
5597088c9e79c94 Dongdong Hao 2026-08-04  1038  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1039  	struct leapraid_vphy *vphy;
5597088c9e79c94 Dongdong Hao 2026-08-04  1040
5597088c9e79c94 Dongdong Hao 2026-08-04  1041  	if (!port || !port->vphys_mask)
5597088c9e79c94 Dongdong Hao 2026-08-04  1042  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1043
5597088c9e79c94 Dongdong Hao 2026-08-04  1044  	list_for_each_entry(vphy, &port->vphys_list, list) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1045  		if (vphy->phy_mask & BIT(phy_seq_num))
5597088c9e79c94 Dongdong Hao 2026-08-04  1046  			return vphy;
5597088c9e79c94 Dongdong Hao 2026-08-04  1047  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1048
5597088c9e79c94 Dongdong Hao 2026-08-04  1049  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1050  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1051
5597088c9e79c94 Dongdong Hao 2026-08-04  1052  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr_and_rphy(
5597088c9e79c94 Dongdong Hao 2026-08-04  1053  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1054  		u64 sas_address,
5597088c9e79c94 Dongdong Hao 2026-08-04  1055  		struct sas_rphy *rphy)
5597088c9e79c94 Dongdong Hao 2026-08-04  1056  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1057  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1058
5597088c9e79c94 Dongdong Hao 2026-08-04 @1059  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1060  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1061  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1062  		    sas_dev->rphy == rphy) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1063  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1064  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1065  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1066
5597088c9e79c94 Dongdong Hao 2026-08-04  1067  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1068  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1069  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1070  		    sas_dev->rphy == rphy) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1071  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1072  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1073  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1074
5597088c9e79c94 Dongdong Hao 2026-08-04  1075  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1076  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1077
5597088c9e79c94 Dongdong Hao 2026-08-04  1078  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_addr(
5597088c9e79c94 Dongdong Hao 2026-08-04  1079  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1080  		u64 sas_address, struct leapraid_card_port *port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1081  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1082  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1083
5597088c9e79c94 Dongdong Hao 2026-08-04  1084  	if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1085  		dev_warn(&adapter->pdev->dev, "%s: Invalid port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1086  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1087  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1088
5597088c9e79c94 Dongdong Hao 2026-08-04 @1089  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1090  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1091  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1092  		    sas_dev->card_port == port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1093  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1094  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1095  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1096
5597088c9e79c94 Dongdong Hao 2026-08-04  1097  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1098  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1099  		if (sas_dev->sas_addr == sas_address &&
5597088c9e79c94 Dongdong Hao 2026-08-04  1100  		    sas_dev->card_port == port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1101  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1102  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1103  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1104
5597088c9e79c94 Dongdong Hao 2026-08-04  1105  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1106  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1107
5597088c9e79c94 Dongdong Hao 2026-08-04  1108  struct leapraid_sas_dev *leapraid_get_sas_dev_by_addr(
5597088c9e79c94 Dongdong Hao 2026-08-04  1109  		struct leapraid_adapter *adapter,
5597088c9e79c94 Dongdong Hao 2026-08-04  1110  		u64 sas_address, struct leapraid_card_port *port)
5597088c9e79c94 Dongdong Hao 2026-08-04  1111  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1112  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1113  	unsigned long flags;
5597088c9e79c94 Dongdong Hao 2026-08-04  1114
5597088c9e79c94 Dongdong Hao 2026-08-04  1115  	if (!port) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1116  		dev_warn(&adapter->pdev->dev, "%s: Invalid port\n", __func__);
5597088c9e79c94 Dongdong Hao 2026-08-04  1117  		return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1118  	}
5597088c9e79c94 Dongdong Hao 2026-08-04  1119
5597088c9e79c94 Dongdong Hao 2026-08-04  1120  	spin_lock_irqsave(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04  1121  	sas_dev = leapraid_hold_lock_get_sas_dev_by_addr(adapter, sas_address,
5597088c9e79c94 Dongdong Hao 2026-08-04  1122  							 port);
5597088c9e79c94 Dongdong Hao 2026-08-04  1123  	spin_unlock_irqrestore(&adapter->dev_topo.sas_dev_lock, flags);
5597088c9e79c94 Dongdong Hao 2026-08-04  1124  	return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1125  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1126
5597088c9e79c94 Dongdong Hao 2026-08-04  1127  struct leapraid_sas_dev *leapraid_hold_lock_get_sas_dev_by_hdl(
5597088c9e79c94 Dongdong Hao 2026-08-04  1128  		struct leapraid_adapter *adapter, u16 hdl)
5597088c9e79c94 Dongdong Hao 2026-08-04  1129  {
5597088c9e79c94 Dongdong Hao 2026-08-04  1130  	struct leapraid_sas_dev *sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1131
5597088c9e79c94 Dongdong Hao 2026-08-04 @1132  	assert_spin_locked(&adapter->dev_topo.sas_dev_lock);
5597088c9e79c94 Dongdong Hao 2026-08-04  1133  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_list, list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1134  		if (sas_dev->hdl == hdl) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1135  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1136  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1137  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1138
5597088c9e79c94 Dongdong Hao 2026-08-04  1139  	list_for_each_entry(sas_dev, &adapter->dev_topo.sas_dev_init_list,
5597088c9e79c94 Dongdong Hao 2026-08-04  1140  			    list)
5597088c9e79c94 Dongdong Hao 2026-08-04  1141  		if (sas_dev->hdl == hdl) {
5597088c9e79c94 Dongdong Hao 2026-08-04  1142  			leapraid_sdev_get(sas_dev);
5597088c9e79c94 Dongdong Hao 2026-08-04  1143  			return sas_dev;
5597088c9e79c94 Dongdong Hao 2026-08-04  1144  		}
5597088c9e79c94 Dongdong Hao 2026-08-04  1145
5597088c9e79c94 Dongdong Hao 2026-08-04  1146  	return NULL;
5597088c9e79c94 Dongdong Hao 2026-08-04  1147  }
5597088c9e79c94 Dongdong Hao 2026-08-04  1148

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
