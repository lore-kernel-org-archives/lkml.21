Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047145;
	b=D9p0u/6PrczsfVKK/fZaD2ocIPrSgOQX3B9GhNzLjiBVMpMCXe/qefowA1H9znjP8vUm
	 sggCGSrlCMnUgYmpA20biXfiqFiKk1oSCyiCTQqjzRIA2vkkwg4qLL6y1v3mVXEG0JLHi
	 dM1kUErXhBiQZT2IYtLvupKr4cJwtgbaM0touZhHhjnZi+KrnSMSR8NRNSI51ICPxFXiU
	 M1NtZfPjWl8KMCLqD77XZxd7Ylnqt9wDL3AnxIgW07mB8GjZrfzpTQZE14gFDA+6fiEjm
	 UEVhd0QVJlohX7kzMeHLbUqh1AmoxF6CBpT6jYY3dvzhEXFngKijyfpIzxVAigPjO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047145;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=9ss0edCIKnU9zgS4Wbak/rgJrnTFVTwvAREDRMKwQQ0=;
	b=eKBKxlaFsm85z/4IrQF2HGyl8ylPmAIjfIdbEmer6S93Q5MO6xMf8HqupohYsj2g1nLp
	 l6s9WidtHCV/IQTOVXl2Fkf04PL7BP2ON2N1gMUATYPuQiJRQAumAK7dVCWPkNNuFXM1z
	 qRtejxWK8bRxJuGvD4VmtFmbMEU1FJrrvwiFnzR1HJQghWqvdCmWmUViDHsDU/tEmSa47
	 IWh2MgAJFwpckRBZRkIZwMOMsh6NPRY1xqJr33yxeRjvgSFVpBEXnuiEyBLrI/dnygVmt
	 69VCLn0MLeIoXk8/yvMEUEGRvL98BLo+Z1ChBzq96MWeoEkXMNf63w6BxZ3XLDeYAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=X0R4U3jp;
	arc=none smtp.remote-ip=173.37.86.74
Received: from rcdn-iport-3.cisco.com (rcdn-iport-3.cisco.com [173.37.86.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0933606A327;
	Mon, 30 Nov 2026 13:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0933606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=X0R4U3jp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2729; q=dns/txt;
  s=iport01; t=1796047144; x=1797256744;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=9ss0edCIKnU9zgS4Wbak/rgJrnTFVTwvAREDRMKwQQ0=;
  b=X0R4U3jp+HIz5m/85stHnK2GS9xbySqt9y1V4SdTxvXfoYaGK/0M/Tls
   oZKxHSQfjLVuRoffg7K4xuvD0JUMswipgT1hYpeJPLlDyUlIC0gw/JJfX
   t1/rP0C/0UkV1Mfyqdi76LGa6CS4mChM0sMnFeZnvjwITCKQ0iwuHmd0p
   qAWhBnITDk8AwUJFotxZUs7iUVYzhHV4r/WXYnKO+P7MgduPqHOXh9Nr9
   qgmGMsPzN+89lBIkgrSAeDqkNTwqqYrTDhuUPq2yd3ZCSLKAJJRSw4gPq
   h7AbxslQs5ztCJI+A4ndHY3z8RJQw7ojpYPxIuaFGTTHFErdnHllGVi00
   g==;
X-CSE-ConnectionGUID: S8Wh+k7fRDe13a1oVsV2sw==
X-CSE-MsgGUID: tlVBkUtNTS+0vd4KhnmTnQ==
X-IPAS-Result: =?us-ascii?q?A0BGAgDLgA1r/47/Ja1aglmCGD+BVUNJhFePU4IhmEqFY?=
 =?us-ascii?q?hSBag8BAQEPUQQBAYUFAo4jAiY0CQ4BAgQDAgMBAQEBAQEBAQEBAQEKAQEFA?=
 =?us-ascii?q?QEBAgEHBYEOE4ZckBMCAQMjVhAlAiYCAkYQBgESgwKCdQO5TXqBMoEBhH7ZS?=
 =?us-ascii?q?4FoAQsUAYEKLoV0gm4BgXGECTuEQycbgUlEgRWDaoQqg3WCagSDHBKCVpYwC?=
 =?us-ascii?q?T+BAhwDWSwBVRMNCgsHBWNSMwMgCgsSEhgVAhQdEg8EFjIdcAwnEikXL1gbB?=
 =?us-ascii?q?gWBHHMUBBOBEoEDW4ErJl0BIYEGToEoAgaCS4IAAgFGQQ4HRVMJJUMSRyQiC?=
 =?us-ascii?q?BIJARMaLAqBGjU8CSY/FQxnCAMaBUACHwgCDQxyORAwHCQvBRcmPBsHgQwnH?=
 =?us-ascii?q?RsXDgIoBhUhC0MYDUgRLDcGDxkEPQFuB5QSgipgAhCBDyVagRRVk0KDWo1da?=
 =?us-ascii?q?6ERhCuBaKAQM4QEk2aTCS6HZpB0I4I2oSpZhGqBaDyBWTMaCBsVO4JnUxkPj?=
 =?us-ascii?q?i4WgRQBAZIHAb52JjI+AQcCBw8CgXORfgEB?=
IronPort-Data: A9a23:6SL7CKmudZBNqj+uoyevSDjo5gxvJ0RdPkR7XQ2eYbSJt1+Wr1Gzt
 xJKXGuCO/2KNGPwLtp/OY7gpkgHuMPSn4JjSwM5/n81EltH+JHPbTi7wugcHM8zwunrFh8PA
 xA2M4GYRCwMZiaC4Errav6x9yQUOZigHtLUEPTDNj16WThqQSIgjQMLs+Mii+aEu/Dha++2k
 Y20+ZK31GONgWYubDtNsPrb8XuDgdyr0N8mlg1mDRx0lAe2e0k9VPo3Oay3Jn3kdYhYdsbSb
 /rD1ryw4lTC9B4rDN6/+p6jGqHdauePVeQmoiM+t5mK2nCulARrukoIHKZ0hXNsttm8t4sZJ
 OOhGnCHYVxB0qXkwIzxWvTDes10FfUuFLTveRBTvSEPpqHLWyOE/hlgMK05FbZIxeY0Aj5Az
 9AVcWsENxe9nNzs263uH4GAhux7RCXqFJkUtnclyXTSCuwrBMieBa7L/tRfmjw3g6iiH96HO
 JFfMmUpNkmdJUQTYD/7C7pm9AusrmL2bzxDqFGVjaE2+GPUigd21dABNfKIJ4XaHp4FxRnwS
 mTu42DHKBInKPqj8nnd7H7wpe/JmB/9YddHfFG/3rsw6LGJ/UQfAQMbUHO3qOe0j0q5Vc4ZL
 UEIkgIxrKw2+UmhZtb6WBK8rTiPuRt0c9dcDugz+gyR4qnZ+QCUAi4DVDEpQNwhrsotbT8nz
 FmEm5XuHzMHmL6IQ3u19bqOqz62fy8PIgcqbCkIVwYaoN/uvI0+kDrLU9BlVqW15vXtEDv9x
 TGitiUyh7wPy8UM0s2T+VHBniLppZXTSAMxzhvYU3jj7Q5jYoOhIYuy5jDz6/tcIIuHZkeOs
 WJCmMWE6u0KS5aXm0SwrP4lBrql4bOBdTbbm1MqR8Rn/DW28HnldodViN1jGHpU3g8/UWeBS
 CfuVcl5vve/4FPCgXdLXr+M
IronPort-HdrOrdr: A9a23:qtpPkKoefPb67FSdB23BqFwaV5rdeYIsimQD101hICG9vPbo8/
 xG+8576faUslgssR4b9OxoVJPrfZqYz+8W3WBzB9iftXfd2FdARbsKheDfKn/bak7DH4VmuZ
 uIHZIObeHYPBxWgdn35Q+gH81l4tWWmZrY/Nv2/jNBQR5nbqd44xw8MAaUFUVqWBJLbKBJcq
 Z0nvA3wAaISDAwctmxAGUDUqzoot3Gk4+jXDs9biRXkDVnSViTmcTH+9/y5GZkbw9y
X-Talos-CUID: 9a23:TQNXPm5Hj6hwRQ/NJtsszx4rGoMmLXPn4HqJeEbhDlhydueOVgrF
X-Talos-MUID: =?us-ascii?q?9a23=3ADPacxAxYVpPEvIJe11XmE5hP9DqaqLiqNmoOrIk?=
 =?us-ascii?q?gh/LHbTJ8ZxSdijGLRLZyfw=3D=3D?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,242,1787011200"; 
   d="scan'208";a="551833837"
Received: from rcdn-l-core-05.cisco.com ([173.37.255.142])
  by rcdn-iport-3.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 30 Nov 2026 13:58:44 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-05.cisco.com (Postfix) with ESMTPS id E5E0018000347;
	Mon, 30 Nov 2026 13:58:43 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 05:58:26 -0800
Subject: [PATCH net-next v4 1/6] net: add netif_rx_mode_schedule_update()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-1-5858d5a9ecb1@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v4-0-5858d5a9ecb1@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796047122; l=2735;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=RY6N2BL+n1de0KhGw6a8y6n0uiIt1YEx+0WA7t5lyLw=;
 b=Gib0JMg0hmblvGekxk45bq5yPQrqx0+DuUg8CQ/y/hIFHJ4m/DBwFSRXUcC/9p82Y1w9f5/wP
 CnHbs9XD5qlCE99NrBCz3PVh2E8Mr8UhzMq7y/ZhCu58xFub2L7R/ui
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-05.cisco.com

Add a receive-mode scheduling helper for callers which start a new update
after a state transition. Cancel a pending retry and reset its backoff
before queueing the immediate update so the preceding operation's retry
state cannot shorten the new operation's bounded retry sequence.

The helper preserves address-list synchronization state. Callers which
need to replay configuration lost by the device must unsynchronize the
affected address lists before scheduling the update.

The first callers are added by the enic V2 VF patches later in this
series: the administrative-MAC notification, the V2 VF set-MAC path, and
the _enic_change_mtu(), soft-reset and hang-reset reopen paths.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h |  1 +
 net/core/dev_addr_lists.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 0325c6f2a7d1..4ff3523f9474 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5232,6 +5232,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
 
 /* Functions used for secondary unicast and multicast support */
 void dev_set_rx_mode(struct net_device *dev);
+void netif_rx_mode_schedule_update(struct net_device *dev);
 void netif_rx_mode_schedule_retry(struct net_device *dev);
 int netif_set_promiscuity(struct net_device *dev, int inc);
 int dev_set_promiscuity(struct net_device *dev, int inc);
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index b6f25e487984..89ae77360a0b 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1568,6 +1568,27 @@ static void netif_rx_mode_queue(struct net_device *dev)
 	__netdev_work_core_sched(dev, NETDEV_WORK_RX_MODE);
 }
 
+/**
+ * netif_rx_mode_schedule_update() - schedule a new receive-mode update
+ * @dev: network device
+ *
+ * Cancel any pending retry and reset its backoff before scheduling an
+ * immediate receive-mode update. This does not reset address-list
+ * synchronization state. Callers which need to replay lost device state must
+ * unsynchronize the affected address lists before scheduling the update.
+ *
+ * Context: sleepable. The caller must hold the device operations lock, or
+ * RTNL for a device which still uses RTNL-compatible operations.
+ */
+void netif_rx_mode_schedule_update(struct net_device *dev)
+{
+	might_sleep();
+	netdev_assert_locked_ops_compat(dev);
+	netif_rx_mode_cancel_retry(dev);
+	netif_rx_mode_queue(dev);
+}
+EXPORT_SYMBOL_GPL(netif_rx_mode_schedule_update);
+
 static void netif_rx_mode_retry(struct timer_list *t)
 {
 	struct net_device *dev =

-- 
2.43.0

