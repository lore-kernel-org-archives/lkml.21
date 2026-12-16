Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391658;
	b=aC7m1qY0891lp+b7aA0r1R99Qx32mR1AF/Md/8GHV9x4LUyP8qtc4XiOEinvK561UXrK
	 XzmkXHIv5Gm8NmqNpfr0EXXels1M+3Kcj/4JFO8+034eDUA8cgzl9dH3JtEPHdhAE50Lf
	 bcA3ArePuQPIfitJIWzdyiHRYQCachL65qnAFID+hpSTYNRloSMdfSggBMWA5GhzdciHA
	 Y4E+BzHB8T989hoSDPJaVzTE3CD5ZZsYzU04Z1A0YtzcP45RjFUnVJFq0JyWiKOKJ4vAM
	 Bk5fJxEx4GVQOOq/s+Oq0mSF0KC0sV4frFVxzQLDLvHImBpGdo3bO2YBq3uUyMGHksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391658;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=9vHX6cgeLV3qK2JYeticM59eNIXLM10E2Tv8p5sj7oM=;
	b=Cvns3j9WqAJldPtLaGRnn3XlE4AYYnYhKBWbpRs5eADuBUcC7y+r/CBI85hKJZtU7a0c
	 saUG67fSR2Cmliwz9hTTNldNG4qcT4eNw4y0S0rxUVYy1tThCBfFd8DZIPOawAy/h0s4K
	 kyq3/ysVKdwwg0hvwmhoRHborxXaSN+90BXVrOs2PnTbVGq3ttGPWALQdQxJGD7RmgHu9
	 L5t7hqVCnhPXlD3MJiqp7iD+75jo1iC9zfGB8h2hASjyICWSrP9RXPHS3ht203ZTf74+L
	 ZKRySmB717EdXnBgF1g36aq2Vhc4DQusChnjk1gjZDl0MaUU78/A2yXC82HatQvCK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AvmAx34y;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B09606A322;
	Wed, 16 Dec 2026 03:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48B09606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=AvmAx34y
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=9vHX6cgeLV3qK2JYeticM59eNIXLM10E2Tv8p5sj7oM=;
	b=AvmAx34y1/s5fn4YkyRBfN/1SD5WNHNySh5CLwx6bvsCEf8NHpX6nVLf8Nr0PGA341Vbma8ct
	oH+v3ogA4xxUAC6Qz+lHfGUt7vkQj0DorSuYcB2MqYLyY9cNwMQig/0D2vYdQWUX5qeDZvvYmaD
	SB94Y+BzvARdYVlqOXSq70s=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpzp95vK1znTVs;
	Wed, 16 Dec 2026 11:25:53 +0800 (CST)
Received: from kwepemo500018.china.huawei.com (unknown [7.202.195.199])
	by mail.maildlp.com (Postfix) with ESMTPS id B26A04056C;
	Wed, 16 Dec 2026 11:27:33 +0800 (CST)
Received: from localhost.huawei.com (10.90.31.46) by
 kwepemo500018.china.huawei.com (7.202.195.199) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 11:27:33 +0800
From: Jijie Shao <shaojijie@huawei.com>
To: <davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>
CC: <shenjian15@huawei.com>, <liuyonglong@huawei.com>,
	<chenhao418@huawei.com>, <yangshuaisong@h-partners.com>,
	<ningwei15@huawei.com>, <fengzheng6@huawei.com>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <shaojijie@huawei.com>
Subject: [PATCH net-next 1/3] net: hibmcge: enable HW CRC stripping and add rx-fcs support
Date: Wed, 16 Dec 2026 11:26:52 +0800
Message-ID: <20261216032654.2892229-2-shaojijie@huawei.com>
X-Mailer: git-send-email 2.33.0
In-Reply-To: <20261216032654.2892229-1-shaojijie@huawei.com>
References: <20261216032654.2892229-1-shaojijie@huawei.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo500018.china.huawei.com (7.202.195.199)

The driver did not enable HW CRC stripping, so the 4-byte FCS
remained in received packets.  Enable stripping by default and
advertise NETIF_F_RXFCS so users can opt in to keeping the FCS via
ethtool:

  ethtool -K eth0 rx-fcs on    # keep FCS (disable stripping)
  ethtool -K eth0 rx-fcs off   # strip FCS (default)

Toggle the strip register through ndo_set_features and restore it
after an error reset.

Signed-off-by: Jijie Shao <shaojijie@huawei.com>
---
 .../net/ethernet/hisilicon/hibmcge/hbg_err.c    |  1 +
 drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c |  9 +++++++--
 drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.h |  1 +
 .../net/ethernet/hisilicon/hibmcge/hbg_main.c   | 17 ++++++++++++++++-
 4 files changed, 25 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
index 7234618e8e81..9c0871552765 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_err.c
@@ -35,6 +35,7 @@ static void hbg_restore_user_def_settings(struct hbg_priv *priv)
 	hbg_hw_set_pause_enable(priv, pause_param->tx_pause,
 				pause_param->rx_pause);
 	hbg_hw_set_rx_pause_mac_addr(priv, rx_pause_addr);
+	hbg_hw_set_crc_strip(priv, !(priv->netdev->features & NETIF_F_RXFCS));
 }
 
 int hbg_rebuild(struct hbg_priv *priv)
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c
index 54ed1c17bc2d..4ec0c3189f17 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.c
@@ -175,6 +175,12 @@ static void hbg_hw_set_mac_max_frame_len(struct hbg_priv *priv,
 			    HBG_REG_MAX_FRAME_LEN_M, max_frame_size);
 }
 
+void hbg_hw_set_crc_strip(struct hbg_priv *priv, bool enable)
+{
+	hbg_reg_write_field(priv, HBG_REG_CF_CRC_STRIP_ADDR,
+			    HBG_REG_CF_CRC_STRIP_B, !!enable);
+}
+
 void hbg_hw_set_mtu(struct hbg_priv *priv, u16 mtu)
 {
 	/* burst_len BIT(29) set to 1 can improve the TX performance.
@@ -368,8 +374,7 @@ static void hbg_hw_init_rx_control(struct hbg_priv *priv)
 			    HBG_STATUS_ENABLE);
 	hbg_reg_write_field(priv, HBG_REG_RX_BUF_SIZE_ADDR,
 			    HBG_REG_RX_BUF_SIZE_M, priv->dev_specs.rx_buf_size);
-	hbg_reg_write_field(priv, HBG_REG_CF_CRC_STRIP_ADDR,
-			    HBG_REG_CF_CRC_STRIP_B, HBG_STATUS_DISABLE);
+	hbg_hw_set_crc_strip(priv, HBG_STATUS_ENABLE);
 }
 
 int hbg_hw_init(struct hbg_priv *priv)
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.h b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.h
index a4a049b5121d..4f94ac3e505c 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.h
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_hw.h
@@ -59,5 +59,6 @@ void hbg_hw_set_mac_filter_enable(struct hbg_priv *priv, u32 enable);
 void hbg_hw_set_pause_enable(struct hbg_priv *priv, u32 tx_en, u32 rx_en);
 void hbg_hw_get_pause_enable(struct hbg_priv *priv, u32 *tx_en, u32 *rx_en);
 void hbg_hw_set_rx_pause_mac_addr(struct hbg_priv *priv, u64 mac_addr);
+void hbg_hw_set_crc_strip(struct hbg_priv *priv, bool enable);
 
 #endif
diff --git a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
index 4c8bd32166b4..536f74f0dd84 100644
--- a/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
+++ b/drivers/net/ethernet/hisilicon/hibmcge/hbg_main.c
@@ -19,6 +19,8 @@
 #define HBG_SUPPORT_FEATURES (NETIF_F_IP_CSUM | NETIF_F_IPV6_CSUM | \
 			     NETIF_F_RXCSUM)
 
+#define HBG_HW_FEATURES (HBG_SUPPORT_FEATURES | NETIF_F_RXFCS)
+
 static void hbg_all_irq_enable(struct hbg_priv *priv, bool enabled)
 {
 	const struct hbg_irq_info *info;
@@ -235,6 +237,18 @@ static void hbg_net_tx_timeout(struct net_device *netdev, unsigned int txqueue)
 	netdev_info(netdev, "%s", buf);
 }
 
+static int hbg_net_set_features(struct net_device *netdev,
+				netdev_features_t features)
+{
+	netdev_features_t changed = features ^ netdev->features;
+	struct hbg_priv *priv = netdev_priv(netdev);
+
+	if (changed & NETIF_F_RXFCS)
+		hbg_hw_set_crc_strip(priv, !(features & NETIF_F_RXFCS));
+
+	return 0;
+}
+
 static void hbg_net_get_stats(struct net_device *netdev,
 			      struct rtnl_link_stats64 *stats)
 {
@@ -278,6 +292,7 @@ static const struct net_device_ops hbg_netdev_ops = {
 	.ndo_tx_timeout		= hbg_net_tx_timeout,
 	.ndo_set_rx_mode	= hbg_net_set_rx_mode,
 	.ndo_get_stats64	= hbg_net_get_stats,
+	.ndo_set_features	= hbg_net_set_features,
 	.ndo_eth_ioctl		= phy_do_ioctl_running,
 };
 
@@ -455,7 +470,7 @@ static int hbg_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	/* set default features */
 	netdev->features |= HBG_SUPPORT_FEATURES;
-	netdev->hw_features |= HBG_SUPPORT_FEATURES;
+	netdev->hw_features |= HBG_HW_FEATURES;
 	netdev->priv_flags |= IFF_UNICAST_FLT;
 
 	netdev->pcpu_stat_type = NETDEV_PCPU_STAT_TSTATS;
-- 
2.33.0

