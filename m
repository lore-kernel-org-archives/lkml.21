Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460005;
	b=YAKrZfVEHo/XqY1J14/m6B1s0Y4IEA3ckZPPq5xlEEvNOhq+pnc/iMzVtNUS5DCp4TgK
	 s6/ybOwErpS06EkhyinX225ZSDkw8DDtkhsOazs0bY5p8gNctGtZs2nnKkZ/P7AKXLEwv
	 5Tjg52v4Ck5WvofjNrVwdlOZ+nK958rDTutogFDGwQcjP0IztczbWQ0RAa2P0yIWggAQC
	 CIavp6vdTijgyJBHBy61i7M5pbFtWhpoDvkpLEpmCeHm8GboeGN33tmK05Xxpezo9pK+w
	 JsIzJUSdVQnNSBpKlx1yPif5WGxhg1MxFNO4O9pspCu71dPxTOVUMUOXrpes6sRC+Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460005;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=zHIQnm2aUlXbOnLPMr8RVwMAjtYILBsHzb+WmOdbEbM=;
	b=uMQ/f2WSUZkP2RGxmxQfJnkdLtitegDC3P8iyJYId7WQdC/oaIIE9x05crzVmnLFJrdD
	 5b4QHmNPxpFZReRygXNRfrl9Om1xBGBvYPBtIZQe6YAhH3D1mc03YfNWO6sOcU0k8THn5
	 GBOc3MLdZO1y+AFIy3+5cIigJDTo6N1tX10xk1/F2zFmssbhYWrdaqX0gPCToU/WAc3Ta
	 1OUC7C2UnyJkslP0WY3tihuOwkJ6CO5mXxaB0t6zoCErhEnBN+9ixWD0eys1+26H6SwT2
	 +2jJX1ps2d5e0HYnkC1nHYN2HtiHrbHvQAZ69t48lkybktxATeDKDSkz5E/Ri0UMivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mcd4KHwV;
	arc=none smtp.remote-ip=113.46.200.225
Received: from canpmsgout10.his.huawei.com (canpmsgout10.his.huawei.com [113.46.200.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81FA606A33C;
	Sat,  5 Dec 2026 08:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81FA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=mcd4KHwV
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=zHIQnm2aUlXbOnLPMr8RVwMAjtYILBsHzb+WmOdbEbM=;
	b=mcd4KHwVNBZQpboeYWqJEliM28Uble8PRAsFKMP34e+Vtyk1cw+Rf8P9ZxYj4FkvQ98xdG4BP
	6QmLxgZ0N+XQlHqQxe/wotWJeocH2U9Z1Kl46Obf1uru97U6WYILwsTrrkXGscIlwiaqA5bcg8H
	sswAQwuLfjYSKlTZ6ep2Xvw=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jhMG450q3z1K998;
	Sat,  5 Dec 2026 16:38:36 +0800 (CST)
Received: from dggpemr200011.china.huawei.com (unknown [7.185.36.15])
	by mail.maildlp.com (Postfix) with ESMTPS id 26F3240586;
	Sat,  5 Dec 2026 16:40:02 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr200011.china.huawei.com (7.185.36.15) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.46; Sat, 5 Dec 2026 16:40:01 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 5 Dec 2026 16:39:59 +0800
From: Fan Gong <gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>, Wu Di <wudi234@huawei.com>, Teng Peisen
	<tengpeisen@huawei.com>, <netdev@vger.kernel.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, Ioana Ciornei
	<ioana.ciornei@nxp.com>, Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, Dimitri Daskalakis
	<dimitri.daskalakis1@gmail.com>, Harshitha Ramamurthy
	<hramamurthy@google.com>, Larysa Zaremba <larysa.zaremba@intel.com>, "Vadim
 Fedorenko" <vadim.fedorenko@linux.dev>
CC: <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>, Zhou Shuai
	<zhoushuai28@huawei.com>, Wu Like <wulike1@huawei.com>
Subject: [PATCH net-next v20 4/4] hinic3: Add ethtool pause param ops
Date: Sat, 5 Dec 2026 16:39:03 +0800
Message-ID: <679cdc9272a748fafa4a7023247e9611a9e6ed3f.1796460256.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796460256.git.gongfan1@huawei.com>
References: <cover.1796460256.git.gongfan1@huawei.com>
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
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemq100015.china.huawei.com (7.152.185.230)

Add .get_pauseparam and .set_pauseparam callbacks to support reading and
configuring port pause parameters.

Also initialize nic_cfg.cfg_mutex and use it to protect the cached pause
state, and skip the pause query for VF during probe.

The getter reports the firmware values whenever the query succeeds and
falls back to the cached state on error.  The setter reads the current
pause state, preserves the existing auto_neg because pause
autonegotiation is not user configurable, and rejects an explicit
change with -EOPNOTSUPP instead of silently ignoring it.

The initial PF pause query runs during hinic3_sw_init(); an error there
is logged and the cache stays zeroed.  VFs skip the query.

The patch also replaces the unused pause_set flag with cfg_mutex and
embeds struct hinic3_nic_cfg in struct hinic3_nic_dev.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_ethtool.c   | 66 +++++++++++++++++++
 .../net/ethernet/huawei/hinic3/hinic3_main.c  |  9 +++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.c   |  7 ++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.h   |  6 +-
 .../ethernet/huawei/hinic3/hinic3_nic_dev.h   |  3 +
 5 files changed, 89 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
index 2d9caf859935..edb662059e14 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
@@ -825,6 +825,70 @@ static void hinic3_get_pause_stats(struct net_device *netdev,
 	kfree(ps);
 }
 
+static void hinic3_get_pauseparam(struct net_device *netdev,
+				  struct ethtool_pauseparam *pause)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_nic_pause_config nic_pause = {};
+	int err;
+
+	err = hinic3_get_pause_info(nic_dev, &nic_pause);
+	if (!err) {
+		mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+		nic_dev->nic_cfg.nic_pause = nic_pause;
+		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+		pause->autoneg  = !!nic_pause.auto_neg;
+		pause->rx_pause = nic_pause.rx_pause;
+		pause->tx_pause = nic_pause.tx_pause;
+	} else {
+		mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+		pause->autoneg  = !!nic_dev->nic_cfg.nic_pause.auto_neg;
+		pause->rx_pause = nic_dev->nic_cfg.nic_pause.rx_pause;
+		pause->tx_pause = nic_dev->nic_cfg.nic_pause.tx_pause;
+		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+	}
+}
+
+static int hinic3_set_pauseparam(struct net_device *netdev,
+				 struct ethtool_pauseparam *pause)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_nic_pause_config nic_pause = {};
+	struct hinic3_nic_pause_config cur = {};
+	int err;
+
+	nic_pause.rx_pause = !!pause->rx_pause;
+	nic_pause.tx_pause = !!pause->tx_pause;
+
+	mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+
+	err = hinic3_get_pause_info(nic_dev, &cur);
+	if (err) {
+		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+		return err;
+	}
+	nic_pause.auto_neg = cur.auto_neg;
+	/* Pause autoneg is not user-configurable.  Reject an explicit
+	 * change instead of silently ignoring it.
+	 */
+	if (!!pause->autoneg != !!nic_pause.auto_neg) {
+		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+		return -EOPNOTSUPP;
+	}
+
+	err = hinic3_set_pause_info(nic_dev, &nic_pause);
+	if (err) {
+		netdev_err_once(netdev, "Failed to set pauseparam\n");
+	} else {
+		nic_dev->nic_cfg.nic_pause.auto_neg = nic_pause.auto_neg;
+		nic_dev->nic_cfg.nic_pause.rx_pause = nic_pause.rx_pause;
+		nic_dev->nic_cfg.nic_pause.tx_pause = nic_pause.tx_pause;
+	}
+	mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+
+	return err;
+}
+
 static const struct ethtool_ops hinic3_ethtool_ops = {
 	.supported_coalesce_params      = ETHTOOL_COALESCE_USECS |
 					  ETHTOOL_COALESCE_PKT_RATE_RX_USECS,
@@ -841,6 +905,8 @@ static const struct ethtool_ops hinic3_ethtool_ops = {
 	.get_eth_ctrl_stats             = hinic3_get_eth_ctrl_stats,
 	.get_rmon_stats                 = hinic3_get_rmon_stats,
 	.get_pause_stats                = hinic3_get_pause_stats,
+	.get_pauseparam                 = hinic3_get_pauseparam,
+	.set_pauseparam                 = hinic3_set_pauseparam,
 };
 
 static const struct ethtool_ops hinic3vf_ethtool_ops = {
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
index a288957a9412..e0d7e59d246f 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
@@ -240,10 +240,19 @@ static int hinic3_sw_init(struct net_device *netdev)
 	int err;
 
 	mutex_init(&nic_dev->port_state_mutex);
+	mutex_init(&nic_dev->nic_cfg.cfg_mutex);
 
 	nic_dev->q_params.sq_depth = HINIC3_SQ_DEPTH;
 	nic_dev->q_params.rq_depth = HINIC3_RQ_DEPTH;
 
+	if (!HINIC3_IS_VF(hwdev)) {
+		err = hinic3_get_pause_info(nic_dev,
+					    &nic_dev->nic_cfg.nic_pause);
+		if (err)
+			dev_warn(hwdev->dev,
+				 "Failed to get pause info, using defaults\n");
+	}
+
 	hinic3_try_to_enable_rss(netdev);
 
 	if (HINIC3_IS_VF(hwdev)) {
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
index e4a3fa6fb8db..b5c696fe6cdf 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
@@ -739,6 +739,13 @@ int hinic3_get_pause_info(struct hinic3_nic_dev *nic_dev,
 				   nic_pause);
 }
 
+int hinic3_set_pause_info(struct hinic3_nic_dev *nic_dev,
+			  struct hinic3_nic_pause_config *nic_pause)
+{
+	return hinic3_cfg_hw_pause(nic_dev->hwdev, MGMT_MSG_CMD_OP_SET,
+				   nic_pause);
+}
+
 int hinic3_get_vport_stats(struct hinic3_hwdev *hwdev, u16 func_id,
 			   struct l2nic_vport_stats *stats)
 {
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
index bcfdc8c7367d..b98c85a149e3 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
@@ -268,8 +268,8 @@ struct hinic3_nic_pause_config {
 };
 
 struct hinic3_nic_cfg {
-	/* Valid when pfc is disabled */
-	bool                           pause_set;
+	/* protects the cached pause state and serializes pause updates */
+	struct mutex                   cfg_mutex;
 	struct hinic3_nic_pause_config nic_pause;
 
 	u8                             pfc_en;
@@ -318,6 +318,8 @@ int hinic3_del_vlan(struct hinic3_hwdev *hwdev, u16 vlan_id, u16 func_id);
 
 int hinic3_get_pause_info(struct hinic3_nic_dev *nic_dev,
 			  struct hinic3_nic_pause_config *nic_pause);
+int hinic3_set_pause_info(struct hinic3_nic_dev *nic_dev,
+			  struct hinic3_nic_pause_config *nic_pause);
 
 int hinic3_get_vport_stats(struct hinic3_hwdev *hwdev, u16 func_id,
 			   struct l2nic_vport_stats *stats);
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_dev.h b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_dev.h
index 5d6710f13b2c..55bad30cc34f 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_dev.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_dev.h
@@ -10,6 +10,7 @@
 #include "hinic3_hw_cfg.h"
 #include "hinic3_hwdev.h"
 #include "hinic3_mgmt_interface.h"
+#include "hinic3_nic_cfg.h"
 
 #define HINIC3_VLAN_BITMAP_BYTE_SIZE(nic_dev)  (sizeof(*(nic_dev)->vlan_bitmap))
 #define HINIC3_VLAN_BITMAP_SIZE(nic_dev)  \
@@ -141,6 +142,8 @@ struct hinic3_nic_dev {
 	/* flag bits defined by hinic3_event_work_flags */
 	unsigned long                   event_flag;
 	bool                            link_status_up;
+
+	struct hinic3_nic_cfg           nic_cfg;
 };
 
 void hinic3_set_netdev_ops(struct net_device *netdev);
-- 
2.43.0

