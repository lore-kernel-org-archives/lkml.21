Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357346;
	b=RCxWrPK7FnpfJb4+3zQrh503Y54X8c15Pkul4RASnpmkkgrBW99zmVeyLhZX2nbhAm1s
	 0SEsa1bFng9mTkMSQvJ2YdKOpN+NIA18sS/AagL+GTSqgFu3LrD/pswycNfhY9xxBzvoE
	 ur44Tcgg2y0cJLJt/IFXzLAO63taCQCBb6r4kzXhgxEsgLAQzyVwKmhazeSdLs4R/tVkb
	 BkcprqhsHSeI0NdbuWJnmWwFR/tCvSjle1/rToo+i7dQisbJN3YTF/GfrtvyOzyKAPLBe
	 sNlt3ikF6RUVE+n36dFgTw4G6uRtpBdxjX6q0QDmO0I0ZvlZ5q3yVbhxQFLZlfiRplg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357346;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Received:From:
	 To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=pTJ6v32aoxvp4JNhPA+r9mRynzZUdPAj2jw9vmIH6tE=;
	b=RdlxOHHRm/Igmj0JXEAFgCo/FEpU/f9zqL8meh6FWOBMQMn+kt8xcTWDVkgPw0c0u8su
	 wSaJHatZua/TUxk9sUl2zmEGManL4D6SPDE/i0xMwPT1VWZgRPIvkMNLI080X4+6kD3gM
	 DVODqJbSJlyaK4i1lxye8HU+NDaJ8xwNFDfu42/HEVrJN85NW9oRnVmx1dg378rbcFvHW
	 SW9U0JmKu6GVOpVxC/ji8bFV4Mz2SX4mABTvDqH2JeSqbBqxJsSM2jECxgHWZYb0sQVRB
	 hEpC6gdrUP5KA8syfzwurd/tzS8yOeK7F6S3ZH92TmM3/ijDwjPWEsfUXZkvmURy+Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=weL570zE;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B55606A322;
	Fri,  4 Dec 2026 04:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=weL570zE
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=pTJ6v32aoxvp4JNhPA+r9mRynzZUdPAj2jw9vmIH6tE=;
	b=weL570zEOFfc6j2gdfiMWoN+fvkibFHS8vGoJbLIhg4894ih9V2ph+qgZuQXfz3jhCCU4Ms6d
	CA1HSqaOjYoV8KUVuLmRqE6DCYeSsd2PYx/bW/6Hh6WVMcZbvbqA25U59srqyPTzpfyx1IkFuRg
	QtAkKuhFzK5pts5N2IMKLNM=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jgdHr4881zcZyK;
	Fri,  4 Dec 2026 12:07:36 +0800 (CST)
Received: from dggpemr100018.china.huawei.com (unknown [7.185.36.64])
	by mail.maildlp.com (Postfix) with ESMTPS id 4149220333;
	Fri,  4 Dec 2026 12:08:58 +0800 (CST)
Received: from whupemq100015.china.huawei.com (7.152.185.230) by
 dggpemr100018.china.huawei.com (7.185.36.64) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 12:08:57 +0800
Received: from DESKTOP-62GVMTR.china.huawei.com (10.174.174.76) by
 whupemq100015.china.huawei.com (7.152.185.230) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 4 Dec 2026 12:08:55 +0800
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
Subject: [PATCH net-next v19 4/4] hinic3: Add ethtool pause param ops
Date: Fri, 4 Dec 2026 12:08:35 +0800
Message-ID: <e6517f439af43958005e92eac1422d9872aa6a3e.1796348433.git.gongfan1@huawei.com>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <cover.1796348433.git.gongfan1@huawei.com>
References: <cover.1796348433.git.gongfan1@huawei.com>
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

Also initialize nic_cfg.cfg_mutex and use it to protect the cached pause
state, and skip the pause query for VF during probe.

The getter reports the firmware values whenever the query succeeds and
falls back to the cached state on error.  The setter preserves the
existing auto_neg because pause autonegotiation is not user
configurable.

Co-developed-by: Wu Di <wudi234@huawei.com>
Signed-off-by: Wu Di <wudi234@huawei.com>
Co-developed-by: Teng Peisen <tengpeisen@huawei.com>
Signed-off-by: Teng Peisen <tengpeisen@huawei.com>
Co-developed-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Mingfa Kang <kangmingfa1@huawei.com>
Signed-off-by: Fan Gong <gongfan1@huawei.com>
---
 .../ethernet/huawei/hinic3/hinic3_ethtool.c   | 61 +++++++++++++++++++
 .../net/ethernet/huawei/hinic3/hinic3_main.c  |  8 +++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.c   |  7 +++
 .../ethernet/huawei/hinic3/hinic3_nic_cfg.h   |  6 +-
 .../ethernet/huawei/hinic3/hinic3_nic_dev.h   |  3 +
 5 files changed, 83 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
index 1a62668a65f7..f27cd0b2d9ac 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
@@ -856,6 +856,65 @@ static void hinic3_get_pause_stats(struct net_device *netdev,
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
+		pause->autoneg  = nic_pause.auto_neg;
+		pause->rx_pause = nic_pause.rx_pause;
+		pause->tx_pause = nic_pause.tx_pause;
+	} else {
+		mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
+		pause->autoneg  = nic_dev->nic_cfg.nic_pause.auto_neg;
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
+	if (!hinic3_get_pause_info(nic_dev, &cur))
+		nic_pause.auto_neg = cur.auto_neg;
+	else
+		nic_pause.auto_neg = nic_dev->nic_cfg.nic_pause.auto_neg;
+	/* Pause autoneg is not user-configurable.  Reject an explicit
+	 * change instead of silently ignoring it.
+	 */
+	if (pause->autoneg != nic_pause.auto_neg) {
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
@@ -872,6 +931,8 @@ static const struct ethtool_ops hinic3_ethtool_ops = {
 	.get_eth_ctrl_stats             = hinic3_get_eth_ctrl_stats,
 	.get_rmon_stats                 = hinic3_get_rmon_stats,
 	.get_pause_stats                = hinic3_get_pause_stats,
+	.get_pauseparam                 = hinic3_get_pauseparam,
+	.set_pauseparam                 = hinic3_set_pauseparam,
 };
 
 static const struct ethtool_ops hinic3vf_ethtool_ops = {
diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
index a288957a9412..d1469d67b55d 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_main.c
@@ -240,10 +240,18 @@ static int hinic3_sw_init(struct net_device *netdev)
 	int err;
 
 	mutex_init(&nic_dev->port_state_mutex);
+	mutex_init(&nic_dev->nic_cfg.cfg_mutex);
 
 	nic_dev->q_params.sq_depth = HINIC3_SQ_DEPTH;
 	nic_dev->q_params.rq_depth = HINIC3_RQ_DEPTH;
 
+	if (!HINIC3_IS_VF(hwdev)) {
+		err = hinic3_get_pause_info(nic_dev,
+					    &nic_dev->nic_cfg.nic_pause);
+		if (err)
+			return err;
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
index bcfdc8c7367d..9b498a539f81 100644
--- a/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
+++ b/drivers/net/ethernet/huawei/hinic3/hinic3_nic_cfg.h
@@ -268,8 +268,8 @@ struct hinic3_nic_pause_config {
 };
 
 struct hinic3_nic_cfg {
-	/* Valid when pfc is disabled */
-	bool                           pause_set;
+	/* lock for getting nic cfg */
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

