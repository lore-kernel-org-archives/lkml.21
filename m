Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286771;
	b=Rk+MDUZPe+cJo5XaMpSNFlByqdmEtZGKwyTq2+wA0Y2+2CZNVBWiy3rUVR3UT9MER3nu
	 mua2SdG0cF3/UllcKmpHRz7r2f1u30dz/0UV/Y8YnPLmAchiR35G5gC/sVzD3n/f9MA2i
	 xddezF3Zu/et+gzA4/gTzw9RoNzlDiu1QE8nAXJg4Hnrjf0YLklLnCFCi2v7eJBemjENZ
	 lktqa3t+0MnDC5SSG0QSpvcVcGRb5D9jF0O3MCZdXUXo5RPBdsKf3Dq9/HMo6jsu9bJ52
	 42hCaVQrlBoqfQoCOPcJ+3Bzj47z2rNsTy9YpmWBLp9kGXTNxxPSmCL82BR4fenGwug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286771;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=JsnCSHX36Q3PEchyIARaNiJhYleKtJouPFLxii71EKA=;
	b=sTFIsVeOZhmQ2bbZJeJmu9ASPP7Ry2AA1W4RnP5sf3+yJfOu2YVnL7D6uBMlzm2Gg6S+
	 xgdvtmI9KZin3pvEIrjI75Fd0iU4vjkc8ie1fNK2Ww5wgboX00UI+6inR4DxHB6+8r0eM
	 Y2biv3Lj5ITjm/HMwLx5abu9x68tHFs7CY/Hq6T0y2uaCpR3mk9Q8A7OxWgVO2q7wVmPy
	 MHIWulaSJFsCPHqjDis7If2H9rHCCI7Mig71/MFetuSHkW/7hZByQbF/9FnGSA09LcF9a
	 365r7FZlZrS8JdQlE3ZVMKreYZSAKL8vom8mqO/ImlgNxLyglBbskaZh7joTTChAmGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uTMRXJgK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.35
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013035.outbound.protection.outlook.com [40.93.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C420E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C420E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uTMRXJgK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q8zyu7onVA4iEB7gfbXgAnQm2w8u8J69vzAs+/cQzgMBTo5DPDV3naDTV1NX0n7ZWjGMcXO747yn9bzm85j2dDvsOUDA9g1F29RZ3FTdH/S0DIL53pF/SjzCM1ITkJcI25WWoCMT2CiE44oa+v0mN6fN+bv2LS8sgoz71nSsaJ9cSo9sAN0yoFGrWPopp6mgAjvHr0BjD8KdANBWaXdd1OZSqvkIt7q3wce4U8G3YeJ89z4+YVNMZdzCYsxOY/r1fUQw5w2G4LUVE4TLzn1hmTkukx7Zr6a4p3Ce0B7/zA4hvOSdJM7ensNK+PuKFKiIgGwRlILsyLo7TsY9nHv21w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JsnCSHX36Q3PEchyIARaNiJhYleKtJouPFLxii71EKA=;
 b=tE56RgfFV+wPKKjNukxiCV3DApXwSaavgwRrSygPhwLAvLEZcHnMDa4vMnECsbal8/x5YYCrtcToKa5viP9xGbhFIxqHCu+CzSB+19clO85FsaboPTha1AqBcHWN5IsQ3m4/P84IGYjKkG7sG16C9z8e2aHx06HS50Gs5j4SF1LPti2alEfkCUQx2IBwB55KH84+ziqYN5RBGTV88oaSqZdyd1RQDd8YAZq1Bu/8BuZoV7i0tab6JYY6RLF1XG5uAE0x9Nm996TEDLdWjbRM8M6uhlqwAejYmwCV0YecIEGqzNRFs6P10U/aipKh9HPSQPiTKpDCdXVatONCwSFEiA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=kernel.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JsnCSHX36Q3PEchyIARaNiJhYleKtJouPFLxii71EKA=;
 b=uTMRXJgKknYNDJQzmMLwep4Donjcs+jGd+7KlkMEMyFIGM9KIvi6I4HM1ZeBYQep1O3NsouUbz25rsYS9ISW09CfLq/uQHE3wDgS6EAcgSlJ9p3pl1Yv4iE0sxC1nP3+S73WE1mB1/nxhjvJtuGWtz2u05Lk0WHSNeAEConNs74=
Received: from DM6PR02CA0127.namprd02.prod.outlook.com (2603:10b6:5:1b4::29)
 by MN0PR12MB5762.namprd12.prod.outlook.com (2603:10b6:208:375::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 22:19:26 +0000
Received: from DSM2EPF0000000C.namprd02.prod.outlook.com
 (2603:10b6:5:1b4:cafe::11) by DM6PR02CA0127.outlook.office365.com
 (2603:10b6:5:1b4::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 22:19:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DSM2EPF0000000C.mail.protection.outlook.com (10.167.23.6) with Microsoft SMTP
 Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 22:19:26 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 14 Dec
 2026 16:19:25 -0600
Received: from xsjlizhih51.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 14 Dec 2026 16:19:25 -0600
From: Lizhi Hou <lizhi.hou@amd.com>
To: <ogabbay@kernel.org>, <quic_jhugo@quicinc.com>,
	<dri-devel@lists.freedesktop.org>, <mario.limonciello@amd.com>,
	<karol.wachowski@linux.intel.com>, <max.zhen@amd.com>
CC: Lizhi Hou <lizhi.hou@amd.com>, <linux-kernel@vger.kernel.org>,
	<sonal.santan@amd.com>
Subject: [PATCH V1] accel/amdxdna: Abort in-flight jobs after the firmware context is gone
Date: Mon, 14 Dec 2026 14:19:22 -0800
Message-ID: <20261214221922.1317222-1-lizhi.hou@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM2EPF0000000C:EE_|MN0PR12MB5762:EE_
X-MS-Office365-Filtering-Correlation-Id: ccc5004d-6fe5-438a-a0ca-08df5a305065
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|376014|1800799024|23010399003|11063799006|56012099006|18002099003|3023799007|10067099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	DRK/xuXai7o2xXrM0eUn9wwp592GTUI6xvqmjNGhQZxvYMeLv9EHAPpESinbVNpeetkoFlDVzdZk5Gm+FwtOjUD21pi8DHEMKH/hEqnSBfXepaDKOazkONz/+8QsntQNGEY5INR66xRA4GEgJV+vFd/Edra7Ov9vs7kseZI6Qy6UMlLEKMHenbb6eNYNJwNZ3GQl8O/WJ8o0M9KVh7pICMODl3KUk6ikplzIdO1TvJO7y0YQN2ZQstZTKTB8TyJ0x2+9+22pg9xiFr3RIwhuypOE4/d5OXPTcB8MXH0WOLCPck6zapB5KPIBbmApWJKtyRB6sAvQ23typU7cJ5X88lCBM4msQvISXlhuRGAv5XW7giHTTQwM8ZPz7WnCK+ShRCXe7cKsnrlQ5vl9p7LvhMgMu3QlYV6reu7XG4w8R98SqCf0J2Arv1NXiexMUJYmwn1G8p2NN8AmEKo6pV9RlQbYuKm5/QfZHp13Qey69MMNI7qNWTy3am2U/0UINx7l9JZf1DjLKtCJhIJtP+fjqxoS9VEwAMmzulHUxmxH1cL2XiF107IU0hIpc3bBG1qK9g6aXUEluLxINjpm8Z86pjnbWl/ELZvjHwFVn0zg0uSMuK2fwtFUzbZ8jnuFHuZ7OqUWLlIuDM3NdpL0s0AbOY0EGw/KfEf0bu9lvOhBnwTHl4dYX0Kemiwzms3O9nkxKERBG/VZFVb00/Cpvj3FFQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(18002099003)(3023799007)(10067099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	13x9gk8h+nZn+ygkYjSKXxC5IY+2vwA4ejbOrXjEFuKitCrbGjk4oN8DT4hQOYIjZQ8x4RqS7pOPV30rRqYH6TFc0bxzeVhmOA21oEN2Yw4QbaoE5sqKXrX3RFM5AWpsxjCeLEZpZGx+irdjtKcVVBNlbBU0JCX9mqAND9bs2W9JtRKkMEIVJXYpbVA07VEe4RAhrD56qpkyMElmX+MJnxlJRvBuYv2dPKEuyzCIlULhh1eJgWmVTOqdQM9MN1iguf8kbPvhWLKcQ7t0+3pvW6KLUy9sJDaDkXtwd/Z/HpQg6p1q08Ht/vtUJ1cQ2ptpZ6pYvnHKZP1Awe7cMzv/IDijaW4YUG4opU/iCg857wW2AT6lSvsnzw8sUbVicyu/DgTtmrqq/zLJPXAh/rlIS90OOMskV86Bf6u82rg1x27HObz5lMTQCfEb/wd4ozR9
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 22:19:26.2867
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccc5004d-6fe5-438a-a0ca-08df5a305065
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DSM2EPF0000000C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5762

aie2_destroy_context() stops the context mailbox channel before it sends
the DESTROY_CONTEXT message. Stopping the channel completes every message
still in flight with no data, which makes the scheduler mark the commands
aborted, signal their fences and drop the last reference to the jobs. The
buffers those jobs own are released at that point, while the firmware
context is still alive and may still be executing the very same commands.

Split the channel stop into a quiesce step, which releases the irq and
drains the RX worker, and an abort step, which completes the messages that
are left pending. xdna_mailbox_stop_channel() keeps its behaviour by
calling both, so the management channel users are unchanged.

Destroy the context between the two steps. The responses the firmware had
already posted are consumed before DESTROY_CONTEXT is sent, so jobs that
did complete still report their real status, and the jobs that did not are
only aborted once the firmware can no longer touch their buffers. The
abort runs even when DESTROY_CONTEXT fails, since the channel is going
away either way and the jobs must not be left pending.

Fixes: d5b8b0347fa8 ("accel/amdxdna: Split mailbox channel create function")
Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>
---
 drivers/accel/amdxdna/aie2_message.c    |  3 ++-
 drivers/accel/amdxdna/amdxdna_mailbox.c | 25 +++++++++++++++++++++----
 drivers/accel/amdxdna/amdxdna_mailbox.h | 23 +++++++++++++++++++++++
 3 files changed, 46 insertions(+), 5 deletions(-)

diff --git a/drivers/accel/amdxdna/aie2_message.c b/drivers/accel/amdxdna/aie2_message.c
index 078a53586e84..0feee7578354 100644
--- a/drivers/accel/amdxdna/aie2_message.c
+++ b/drivers/accel/amdxdna/aie2_message.c
@@ -292,8 +292,9 @@ int aie2_destroy_context(struct amdxdna_dev_hdl *ndev, struct amdxdna_hwctx *hwc
 	if (!hwctx->priv->mbox_chann)
 		return 0;
 
-	xdna_mailbox_stop_channel(hwctx->priv->mbox_chann);
+	xdna_mailbox_quiesce_channel(hwctx->priv->mbox_chann);
 	ret = aie2_destroy_context_req(ndev, hwctx->fw_ctx_id);
+	xdna_mailbox_abort_msgs(hwctx->priv->mbox_chann);
 	xdna_mailbox_free_channel(hwctx->priv->mbox_chann);
 	XDNA_DBG(xdna, "Destroyed fw ctx %d", hwctx->fw_ctx_id);
 	hwctx->priv->mbox_chann = NULL;
diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
index cd65ca74077b..35773478f790 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.c
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
@@ -628,11 +628,8 @@ xdna_mailbox_start_channel(struct mailbox_channel *mb_chann,
 	return 0;
 }
 
-void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
+void xdna_mailbox_quiesce_channel(struct mailbox_channel *mb_chann)
 {
-	struct mailbox_msg *mb_msg;
-	u32 i;
-
 	if (!mb_chann)
 		return;
 
@@ -642,6 +639,17 @@ void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
 	/* Cancel RX work and wait for it to finish */
 	drain_workqueue(mb_chann->work_q);
 
+	MB_DBG(mb_chann, "Mailbox channel quiesced, irq: %d", mb_chann->msix_irq);
+}
+
+void xdna_mailbox_abort_msgs(struct mailbox_channel *mb_chann)
+{
+	struct mailbox_msg *mb_msg;
+	u32 i;
+
+	if (!mb_chann)
+		return;
+
 	/* Release any in-flight messages in the pool
 	 *
 	 * Drain in submission order: next_slot points to the slot after
@@ -658,6 +666,15 @@ void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
 		       mb_msg->pkg.header.id, mb_msg->pkg.header.opcode);
 		mailbox_msg_done(mb_msg, NULL, 0);
 	}
+}
+
+void xdna_mailbox_stop_channel(struct mailbox_channel *mb_chann)
+{
+	if (!mb_chann)
+		return;
+
+	xdna_mailbox_quiesce_channel(mb_chann);
+	xdna_mailbox_abort_msgs(mb_chann);
 
 	MB_DBG(mb_chann, "Mailbox channel stopped, irq: %d", mb_chann->msix_irq);
 }
diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.h b/drivers/accel/amdxdna/amdxdna_mailbox.h
index cf06bc8c6c09..8aad934bddff 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.h
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.h
@@ -126,10 +126,33 @@ void xdna_mailbox_set_async_cb(struct mailbox_channel *mb_chann, void *async_han
  */
 void xdna_mailbox_free_channel(struct mailbox_channel *mailbox_chann);
 
+/*
+ * xdna_mailbox_quiesce_channel() -- shut down the receive path of a channel
+ *
+ * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
+ *
+ * Release the irq and drain the RX worker, so that no more responses are
+ * consumed from the channel. Messages that are still in flight are left
+ * pending; use xdna_mailbox_abort_msgs() to complete them.
+ */
+void xdna_mailbox_quiesce_channel(struct mailbox_channel *mailbox_chann);
+
+/*
+ * xdna_mailbox_abort_msgs() -- complete the messages still in flight
+ *
+ * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
+ *
+ * Call each pending message's notify_cb with no data, which tells the caller
+ * that the message was aborted. The channel must be quiesced first.
+ */
+void xdna_mailbox_abort_msgs(struct mailbox_channel *mailbox_chann);
+
 /*
  * xdna_mailbox_stop_channel() -- stop mailbox channel
  *
  * @mailbox_chann: the handle return from xdna_mailbox_create_channel()
+ *
+ * Quiesce the channel and abort the messages still in flight.
  */
 void xdna_mailbox_stop_channel(struct mailbox_channel *mailbox_chann);
 
-- 
2.34.1

