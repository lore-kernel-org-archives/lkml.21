Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977315;
	b=0lUZK1nBOnxg8TW+FvWKYUjJ98zq4lWw4NL1Qh8NVAY3ucfBEpugBfy0N+eV7VamBvJm
	 BPj19LtsG7uYtZbcT9VqVW4d2vV56UGPlvnmuGK5hZT0hi2Ord5ZJLMSp0x7ML6fXVJ+P
	 lbBZIePpqhEVRdqi2ZiR71187/yzA+CjLcaQZMNiO1Sl6OugxOa03zqX76IEgsgm+SP/x
	 fe7fKG87kDsb8n7tI3z+fh9Zv5d/kI0Ypie0wWwdvyiM+XnLKkPZm8/gq+Gvq8QDZwhvl
	 +6UBHTziI8TolsJUNcC5fgp71nXcGp2zSaq1PwFraZ4w2byaIPNpBvZSs10872WLFnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977315;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=XEkLZeHBBQgmMU1fvHEfxMe860DCQzh8wpF3PkfWzyo=;
	b=Z5jA2fLzVoB3NqP50j43q3Jt9ujlhXso4PR3k78FKTjhe56xIefHemQbMDJOOmgfNB0E
	 d8c8lCYiZcAlA6cfjZMlG1Q9yGMSeLFG3+IO9a4+BawYPK90qEl2fiPx/IjajukSSxJd7
	 EuYSIDgf7/M/IojszxLi7Z33GJHMmzU5yRlvtnm8ESEFbJ+Mh7cyfgsGr2sa2FYk01zhy
	 qtb40cDhZLfimRlBeB4bbzKokAS+cFaCx6GRhFPlWxRwxJrilJLmCwFyMgaFjw6byJaDf
	 vlz+ER+HNLzW8iUe1Nqf76EVzcGpsNJPCQCc9mgeaXmB0N+I7iurQoh92h+HKp9AqyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FgMTi3BF;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B459B60A383C;
	Fri, 11 Dec 2026 08:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B459B60A383C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=FgMTi3BF
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=XEkLZeHBBQgmMU1fvHEfxMe860DCQzh8wpF3PkfWzyo=;
	b=FgMTi3BFllFknfvGbr1rbzRkVkLtMdHT85qfqR8VXKSelffnI8aLuXFVnjKQkoTYMrsmdlzvz
	hbeUZBpVfxf9vVSOdqNKVBfUoR9A9T777k2ZrfP70wwp3IdHm/DBz2cJMeAXLWGRDgpfsx2mTyE
	50xtI103JqGLJtm9dVz5hPE=
Received: from mail.maildlp.com (unknown [172.19.162.223])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jm2Z371RxzcZyV;
	Fri, 11 Dec 2026 16:20:11 +0800 (CST)
Received: from dggpemr100005.china.huawei.com (unknown [7.185.36.162])
	by mail.maildlp.com (Postfix) with ESMTPS id DBDB640575;
	Fri, 11 Dec 2026 16:21:46 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100005.china.huawei.com (7.185.36.162) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 16:21:46 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 16:21:44 +0800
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
Subject: [PATCH net-next v21 4/4] hinic3: Add ethtool pause param ops
Date: Fri, 11 Dec 2026 16:21:29 +0800
Message-ID: <374e19dec39adf7cb9674a5bd213bef3c03998c7.1796977631.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796977631.git.gongfan1@huawei.com>
References: <cover.1796977631.git.gongfan1@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 whupemq100015.china.huawei.com (7.152.185.230)

Add .get_pauseparam and .set_pauseparam callbacks to support reading and
configuring port pause parameters.

Cache the last configured pause state in struct hinic3_nic_cfg and
protect it with cfg_mutex.  The getter reports the firmware values
until an explicit set has happened or pause autoneg is off, and then
uses the cached configured state so a partial "ethtool -A" does not
write a firmware value for the unchanged direction.  The setter
compares the requested autoneg with the link autoneg state, writes that
state to firmware, and rejects an explicit mismatch with -EOPNOTSUPP.

The initial PF pause query runs during hinic3_sw_init(); an error there
is logged and the cache stays zeroed.  VFs skip the query.

Mailbox errors are propagated and a non-zero firmware status is
reported as -EIO instead of -EFAULT.

The patch also keeps struct hinic3_nic_cfg with only the cached pause
state and pause_set, and drops the unused pfc fields.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_ethtool.c   | 71 +++++++++++++++++++
 .../net/ethernet/huawei/hinic3/hinic3_main.c  |  9 +++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.c   | 17 ++++-
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.h   | 10 ++-
 .../ethernet/huawei/hinic3/hinic3_nic_dev.h   |  3 +
 5 files changed, 102 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
index 7d877eedb556..6cfab7096b81 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
@@ -812,6 +812,75 @@ static void hinic3_get_pause_stats(struct net_device *netdev,
 	pause_stats->rx_pause_frames = le64_to_cpu(ps->mac_rx_pause_pkts);
 }
 
+static void hinic3_get_pauseparam(struct net_device *netdev,
+				  struct ethtool_pauseparam *pause)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_nic_pause_config nic_pause = {};
+	int err;
+
+	mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+	err = hinic3_get_pause_info(nic_dev, &nic_pause);
+	if (!err) {
+		if (nic_dev->nic_cfg.pause_set || !nic_pause.auto_neg) {
+			pause->autoneg  = !!nic_dev->nic_cfg.nic_pause.auto_neg;
+			pause->rx_pause = nic_dev->nic_cfg.nic_pause.rx_pause;
+			pause->tx_pause = nic_dev->nic_cfg.nic_pause.tx_pause;
+		} else {
+			nic_dev->nic_cfg.nic_pause = nic_pause;
+			pause->autoneg  = !!nic_pause.auto_neg;
+			pause->rx_pause = nic_pause.rx_pause;
+			pause->tx_pause = nic_pause.tx_pause;
+		}
+	} else {
+		pause->autoneg  = !!nic_dev->nic_cfg.nic_pause.auto_neg;
+		pause->rx_pause = nic_dev->nic_cfg.nic_pause.rx_pause;
+		pause->tx_pause = nic_dev->nic_cfg.nic_pause.tx_pause;
+	}
+	mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+}
+
+static int hinic3_set_pauseparam(struct net_device *netdev,
+				 struct ethtool_pauseparam *pause)
+{
+	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
+	struct hinic3_nic_pause_config nic_pause = {};
+	struct hinic3_nic_port_info port_info = {};
+	bool link_autoneg;
+	int err;
+
+	nic_pause.rx_pause = !!pause->rx_pause;
+	nic_pause.tx_pause = !!pause->tx_pause;
+
+	mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+
+	err = hinic3_get_port_info(nic_dev->hwdev, &port_info);
+	if (err)
+		goto out_unlock;
+
+	link_autoneg = port_info.autoneg_state == PORT_CFG_AN_ON;
+	/* Pause autoneg follows the link autoneg state.  Reject an
+	 * explicit mismatch instead of silently ignoring it.
+	 */
+	if (!!pause->autoneg != link_autoneg) {
+		err = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
+	nic_pause.auto_neg = link_autoneg;
+	err = hinic3_set_pause_info(nic_dev, &nic_pause);
+	if (err) {
+		netdev_err_once(netdev, "Failed to set pauseparam\n");
+	} else {
+		nic_dev->nic_cfg.nic_pause = nic_pause;
+		nic_dev->nic_cfg.pause_set = true;
+	}
+
+out_unlock:
+	mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
+	return err;
+}
+
 static const struct ethtool_ops hinic3_ethtool_ops = {
 	.supported_coalesce_params      = ETHTOOL_COALESCE_USECS |
 					  ETHTOOL_COALESCE_PKT_RATE_RX_USECS,
@@ -828,6 +897,8 @@ static const struct ethtool_ops hinic3_ethtool_ops = {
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
index e4a3fa6fb8db..27ee7eee2561 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.c
@@ -716,11 +716,17 @@ static int hinic3_cfg_hw_pause(struct hinic3_hwdev *hwdev, u8 opcode,
 	err = hinic3_send_mbox_to_mgmt(hwdev, MGMT_MOD_L2NIC,
 				       L2NIC_CMD_CFG_PAUSE_INFO, &msg_params);
 
-	if (err || pause_info.msg_head.status) {
+	if (err) {
 		dev_err(hwdev->dev, "Failed to %s pause info, err: %d, status: 0x%x\n",
 			opcode == MGMT_MSG_CMD_OP_SET ? "set" : "get",
 			err, pause_info.msg_head.status);
-		return -EFAULT;
+		return err;
+	}
+	if (pause_info.msg_head.status) {
+		dev_err(hwdev->dev, "Failed to %s pause info, err: %d, status: 0x%x\n",
+			opcode == MGMT_MSG_CMD_OP_SET ? "set" : "get",
+			err, pause_info.msg_head.status);
+		return -EIO;
 	}
 
 	if (opcode == MGMT_MSG_CMD_OP_GET) {
@@ -739,6 +745,13 @@ int hinic3_get_pause_info(struct hinic3_nic_dev *nic_dev,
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
index bcfdc8c7367d..e1cbdd8c54f4 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
@@ -268,14 +268,10 @@ struct hinic3_nic_pause_config {
 };
 
 struct hinic3_nic_cfg {
-	/* Valid when pfc is disabled */
+	/* protects the cached pause state and serializes pause updates */
+	struct mutex                   cfg_mutex;
 	bool                           pause_set;
 	struct hinic3_nic_pause_config nic_pause;
-
-	u8                             pfc_en;
-	u8                             pfc_bitmap;
-
-	struct hinic3_nic_port_info    port_info;
 };
 
 int hinic3_get_nic_feature_from_hw(struct hinic3_nic_dev *nic_dev);
@@ -318,6 +314,8 @@ int hinic3_del_vlan(struct hinic3_hwdev *hwdev, u16 vlan_id, u16 func_id);
 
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

