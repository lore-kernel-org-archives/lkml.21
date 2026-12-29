Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530229;
	b=qfvN10O6Vciwjhv2ZViRcvIt0bVQmctBeJdAE0QSk4f6SJXG4QotUNqIoy/4kBSigLti
	 ccYblXApa4rnt9E/OVXeJB6yVkgsXMs+jWBzamk6c2QqdZeBwGwRmvUS4XAKsEdPLLCru
	 r1SQKzxL861dbxCbbhSWowCJcitLWHxJlRi9gN1zVRwkC6PRKvbmwcZ0mNGW4FiexQtfT
	 ZY3Zg8Qp0hGePJfDs8AiZasPLVcJFPKwXfV/DHK0f89WPmelstEaTj1E+XzXMYLLI9SGl
	 mc6tSU/8fFwVx4u26U0tDCzsM/qp5Qyg7Z+PKg9H7/324I/L/LACG+ZMQd3a8LaqMUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530229;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=wNXMKZCPKfcrtZApgRCRa5sWgAs70EdnsGhI5t/wqow=;
	b=1OAo7Do8KFrjlgeMKJDh2D7eUlWM5ipakxl2FTUfre1lUU/IQ5M2QFRkH73ZBQ+v/1Yd
	 1ojQQT72FMRrZUNSswqOMjwQtydLtR7mMfFTsmIhoIXkCAsTfSG7qkyAq9PWy2UVvTuEZ
	 /wr2pyfWOgPKfbSl2UK1DpPLq3YjqOLEmZqLLiDeruFeHeRKrjYVeNLCXLteGXNnl5C3s
	 cgrT7QDdcMmG0qHtaqHDaTuugcRw3/H5Wg4LfLXmjp1fWS7FMFhmevnIlnTOizFvgJAfF
	 /JxGnnYjMhLtwStbDgCnNxnH7sjgyYv9kf4lmUDo5/Yua+Z/c7+j4xj1YqDuR36R5jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=veJ8rpCk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.44
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013044.outbound.protection.outlook.com [40.107.201.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC395606A685;
	Tue, 29 Dec 2026 07:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC395606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=veJ8rpCk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IrBsbvgxiIjkvnRpCH7xylEvXu7UTJur5DzqQWh5vH8jXRVz/f7k8is7Py15cQcoR9oMVOASVC3eCpCbSiQPPGn57bZEfB0vfgmSw+ls9FWLr43HGBixqg0Pv0dEXnSE2iOCihN/eMHUpxlO1yMTGYnvsoIfEgjnDF4CfQ5TTkGWwTBBegO689zCcdwf88OA5WPE5A8alsf/TLXQQ4lYj7faO2CMZ2LPSFQle6RGRznARq3Ggv2BkEauiq3c6hWjnLeYAHJZjErs8QsLS6IWp5PDDGTWi6Ckd+CETQ9tjQA6tTzF9p6C0EbMFPa1gYXi11mPcrauU1hfs82HlrqW1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wNXMKZCPKfcrtZApgRCRa5sWgAs70EdnsGhI5t/wqow=;
 b=C5Cc35B91fN2jrNXIYgfRZh3F/Clx6O5nkukyBzDH7o8TTSIhDHe27L+AujdNyp0dN53Tfz+/r5Oe27vis8qIyYdr12LWJ0wDwEAYuk5Xe1CSkCTq3lpKDC1qh+9BQ8rZcol94xuxsggqnM8HREW2Cwug0g5+Bm8W8Y15WNEPVaCcWfvevLHjL3/KhOjyrMifCvfZ9mLnoue+5fku0WXbc7XKhp0Nd9L9DfjcGa3YlzfRo1ADCE9m03g48tTMkTTONy8RhNmRNB61TcpcblYlCEgMVJIJvlVG2x2SpQgWL/g001nM0c7S3uTgJcQ+JHx4Bf1ofww03Abf5oPUudDHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wNXMKZCPKfcrtZApgRCRa5sWgAs70EdnsGhI5t/wqow=;
 b=veJ8rpCkcKyNFPSdPHtaiSHl86YtxoBnfZMOOGkLyosdvykTJoQ058BySsawTAqXlrT37d339d+6Wbp9658I7jZyZ1FQFGr4EjwwgpaOEa/VVQ71BXwO3Vivkg3rJG6ecKwSR4kGzHXjeFaaespp9N/7Y0D64PiAUg+EkbvU44U=
Received: from DS1PR03CA0011.namprd03.prod.outlook.com (2603:10b6:8:450::13)
 by SJ2PR12MB8943.namprd12.prod.outlook.com (2603:10b6:a03:547::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:43:43 +0000
Received: from DS4PEPF000001BE.namprd21.prod.outlook.com
 (2603:10b6:8:450:cafe::a9) by DS1PR03CA0011.outlook.office365.com
 (2603:10b6:8:450::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Tue, 29 Dec 2026 07:43:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001BE.mail.protection.outlook.com (10.167.23.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:42 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:41 -0600
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:38 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 3/6] EDAC/versalnet: Wait for RPMsg endpoint initialization
Date: Tue, 29 Dec 2026 13:12:44 +0530
Message-ID: <20261229074327.1526185-4-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
References: <20261229074327.1526185-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001BE:EE_|SJ2PR12MB8943:EE_
X-MS-Office365-Filtering-Correlation-Id: 8176784c-51ed-4229-4696-08df657f7649
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261026121527099003|261022075727099003|261022113327099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Ro8bflVmr5XB4BxxdXwp4xOv+iz12YF565iWLA69HmuLmHQK97pT86nc73UtIIn/jDY1quus8qmZIpsYEWmdSIj/VWNbV+9oXm5vfuVeDkrlI0lxmpJF6cOBVFM8ph5DssGcy3JBHU1OTtIYdmKhK3BZlaojIgZjPGJKNY/biFZ8vbCWEUYI0zoDxA4E+Xo/eE6cAsbQpd7KunA/xF14JOKtITCljM3/93TytdCPfw2PELDmhkD4rm99nFHsGneWuTdJ9nhup0sYIl+PaOG7P+3x6VA4Nh7lot/SX1rzXNtarIhb8ltKVzmF4osQdDYR2M1IPmKrre30jtjO+BUg2SC4VbI3li4obK5V21kMMsi7xU5YG3vuNscQhV+R5LpGVbmwvxEuERAr5bP+3hsGNZVX4bGwbwNE+n4qdQ7A+ZWDp3J6PZOHI1qpwbiM4j6m0uKxpS6g2DpmNhZCuQ/eJmlM45AT9X0d/SPcrL1ua4st6whs8EMmQL0w5p5CzA2OBEpyuLrDZtPyDh7Dp2vEllQkRn1DtAf+1+aY44nO+Er46M4T4NFa1Dac23hgV5CDy8yB5q5aPPTbseI1wd/mhIuQaSPyq33ZyrQlUOkbBJH59TeKg8/bOzgKPqIJLJmcaERV9FebLRNafNLx8JFS3w3PshO28oUGg7Mema92QScUiCZvkJ6L9ruFjCWnw0rqtJNgbIli4dzSSf8ZAwy2mw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261026121527099003)(261022075727099003)(261022113327099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	37464o4VHWjT7HnRV5UlfxM9/Vr9UUWtzdvNTouptFFayZZBXqT7uBbPk99TTa2CqHVZPbMTgq/TNBK0+tA0qmCLGBnjMiV8IWh5sORMaGsaSH3yfg72jB2HpQ48JCCgUeYUig+qPJlTwwvKB+PiBVtGIPIkVbVzdm/PuNj5ehJsCxxk/jKwxLwsnIa4FuUsU/HM8daYncR/RhkKIP6ecVtpRPI2jN4P2Jymy9IxHdXIpPROnUESxbhPE0prArMyfRzx+FESOZNvgTiE3ESMKlwiUvWNaa5s90y/3XBm9Xxk2liTW3xbhmb+D6nRmYlKf5p9ycEsa55o84DaUR8v84s+O7tfLXNLnzmN6xJBnAbsLCnPFTMzvv8l6m/U911vK2Q6xztpu/1svPrx9PbOogTXJo3NBW62qwU4Op884qadgVu3WM1i/kucwjLj1mgo
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:42.8164
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8176784c-51ed-4229-4696-08df657f7649
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001BE.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8943

From: Hayden Rinn <haydenrinn@microsoft.com>

The rpmsg endpoint can be used before rpmsg_probe() completes, and
can race with asynchronous rpmsg_remove() teardown (e.g. R5 crash
or shutdown), both leading to use of an uninitialized or freed
endpoint.

Add a completion so mc_probe() waits for the endpoint, and a
"ready" flag so rpmsg_cb() drops DDRMC events until mci/adec are
set up. Add ept_lock to serialize endpoint access
across mcdi_request(), rpmsg_probe(), and rpmsg_remove(), clearing
them on removal if the channel is down.

Split setup_mcdi() so that only MCDI allocation and initialization are
performed before RPMsg registration. Update the error paths to match
the new initialization order, ensuring resources are released in
reverse order of acquisition and wait for the endpoint before
issuing any MCDI request. This fixes a  kernel crash where
mc_probe() would send on an endpoint that rpmsg_probe()
had not yet created. While at it also update a print message.

Additionally, use rpdev->ept instead of creating a second endpoint
in rpmsg_probe(). The rpmsg core already manages the lifecycle of
rpdev->ept, making explicit endpoint creation and destruction
unnecessary.

Cc: stable@vger.kernel.org
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v7:
Merge the removal of the endpoint to this patch
Use the local copy instead of re-reading
[Medium] EDAC/versalnet: DMA double-fetch between msg_is_valid() and
  rpmsg_cb()

Changes in v6:
Reordered from 6/7

Changes in v5:
Update the commit message and add the reviewed by tag

Changes in v4:
Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
Shorten kernel-doc for @ept_lock and @rpmsg_ready

Changes in v3:
Update the kfree sequence
Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"

Changes in v2:
Patch addition for the rpmsg endpoint race

 drivers/edac/versalnet_edac.c | 133 ++++++++++++++++++++++------------
 1 file changed, 86 insertions(+), 47 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index a97ad789b1ef..16d7e6081f45 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -5,8 +5,10 @@
  */
 
 #include <linux/cdx/edac_cdx_pcol.h>
+#include <linux/completion.h>
 #include <linux/edac.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of_device.h>
 #include <linux/ras.h>
 #include <linux/remoteproc.h>
@@ -148,8 +150,11 @@ struct ecc_status {
  * @regs:		The registers sent on the rpmsg.
  * @adec:		Address decode registers.
  * @mci:		Memory controller interface.
- * @ept:		rpmsg endpoint.
+ * @ept_lock:		Protects concurrent endpoint access.
+ * @rpmsg_ready:	Completion signaled once rpmsg_probe() has completed successfully.
  * @mcdi:		The mcdi handle.
+ * @dev:		Platform device backing this driver instance.
+ * @ready:		Flag set once VersalNet edac is initialised.
  */
 struct mc_priv {
 	char message[256];
@@ -162,8 +167,11 @@ struct mc_priv {
 	u32 regs[REG_MAX];
 	u32 adec[ADEC_MAX];
 	struct mem_ctl_info *mci[NUM_CONTROLLERS];
-	struct rpmsg_endpoint *ept;
+	struct mutex ept_lock; /* Protects endpoint */
+	struct completion rpmsg_ready;
 	struct cdx_mcdi *mcdi;
+	struct device *dev;
+	bool ready;
 };
 
 /*
@@ -512,6 +520,12 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
 
 #define to_mci(k) container_of(k, struct mem_ctl_info, dev)
 
+static struct rpmsg_device_id amd_rpmsg_id_table[] = {
+	{ .name = RPMSG_CHAN_NAME },
+	{ },
+};
+MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
+
 static unsigned int mcdi_rpc_timeout(struct cdx_mcdi *cdx, unsigned int cmd)
 {
 	return MCDI_RPC_TIMEOUT;
@@ -521,9 +535,23 @@ static void mcdi_request(struct cdx_mcdi *cdx,
 			 const struct cdx_dword *hdr, size_t hdr_len,
 			 const struct cdx_dword *sdu, size_t sdu_len)
 {
+	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 	void *send_buf;
 	int ret;
 
+	guard(mutex)(&mc_priv->ept_lock);
+
+	/*
+	 * The rpmsg channel can be torn down asynchronously (e.g. the R5
+	 * remote processor crashing or being shut down) by rpmsg_remove(),
+	 * which clears the endpoint under this same lock. Bail out instead
+	 * of sending on a destroyed endpoint.
+	 */
+	if (!cdx->ept) {
+		dev_err(mc_priv->dev, "Dropping rpmsg send, channel is down\n");
+		return;
+	}
+
 	send_buf = kzalloc(hdr_len + sdu_len, GFP_KERNEL);
 	if (!send_buf)
 		return;
@@ -533,7 +561,7 @@ static void mcdi_request(struct cdx_mcdi *cdx,
 
 	ret = rpmsg_send(cdx->ept, send_buf, hdr_len + sdu_len);
 	if (ret)
-		dev_err(&cdx->rpdev->dev, "Failed to send rpmsg data: %d\n", ret);
+		dev_err(mc_priv->dev, "Failed to send rpmsg data: %d\n", ret);
 
 	kfree(send_buf);
 }
@@ -563,7 +591,7 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 static int setup_mcdi(struct mc_priv *mc_priv)
 {
 	struct cdx_mcdi *amd_mcdi;
-	int ret, i;
+	int ret;
 
 	amd_mcdi = kzalloc_obj(*amd_mcdi);
 	if (!amd_mcdi)
@@ -576,12 +604,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 		return ret;
 	}
 
-	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++)
-		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
-
 	return 0;
 }
 
@@ -590,9 +614,12 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
 						 0x8c, 0x5b, 0xec);
 
 static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
-			 const u32 *result, int len)
+			 const u32 *result, int len,
+			 u32 *out_total, u32 *out_length, u32 *out_offset,
+			 u32 *out_error_id)
 {
 	u32 total, length, offset, error_id, expected;
+	bool ready;
 
 	if (len < ERROR_DATA * sizeof(u32)) {
 		dev_warn_ratelimited(&rpdev->dev,
@@ -620,6 +647,15 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 	}
 
 	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
+		/* Wait for memory controller initialization before handling CE/UE errors. */
+		ready = smp_load_acquire(&mc_priv->ready);
+		if (!ready) {
+			dev_warn_ratelimited(&rpdev->dev,
+					     "Rejecting error ID %u: memory controllers not initialized yet\n",
+					     error_id);
+			return false;
+		}
+
 		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
 		if (total < expected) {
 			dev_warn_ratelimited(&rpdev->dev,
@@ -629,15 +665,20 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 		}
 	}
 
+	*out_total    = total;
+	*out_length   = length;
+	*out_offset   = offset;
+	*out_error_id = error_id;
+
 	return true;
 }
 
 static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		    int len, void *priv, u32 src)
 {
-	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
+	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
+	u32 total, length, offset, error_id;
 	const guid_t *sec_type = &guid_null;
-	u32 length, offset, error_id;
 	u32 *result = (u32 *)data;
 	struct ecc_status *p;
 	int i, j, k, sec_sev;
@@ -655,15 +696,13 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
-	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
+	if (!msg_is_valid(rpdev, mc_priv, result, len,
+			  &total, &length, &offset, &error_id)) {
 		mc_priv->part_len = 0;
 		return 0;
 	}
 
 	sec_sev = result[ERROR_LEVEL];
-	error_id = result[ERROR_ID];
-	length = result[MSG_ERR_LENGTH];
-	offset = result[MSG_ERR_OFFSET];
 
 	/*
 	 * The data can come in two stretches. Construct the regs from two
@@ -676,13 +715,13 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		mc_priv->regs[k] = result[j];
 	}
 
-	if (result[TOTAL_ERR_LENGTH] > length) {
+	if (total > length) {
 		if (!mc_priv->part_len)
 			mc_priv->part_len = length;
 		else
 			mc_priv->part_len += length;
 
-		if (mc_priv->part_len < result[TOTAL_ERR_LENGTH])
+		if (mc_priv->part_len < total)
 			return 0;
 		mc_priv->part_len = 0;
 	}
@@ -765,46 +804,33 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		 "[VERSAL_EDAC_ERR_ID: %d] Error type: %s", error_id, err_str);
 
 	/* Convert to bytes */
-	length = result[TOTAL_ERR_LENGTH] * 4;
+	length = total * 4;
 	log_non_standard_event(sec_type, &amd_versalnet_guid, mc_priv->message,
 			       sec_sev, (void *)&mc_priv->regs, length);
 
 	return 0;
 }
 
-static struct rpmsg_device_id amd_rpmsg_id_table[] = {
-	{ .name = RPMSG_CHAN_NAME },
-	{ },
-};
-MODULE_DEVICE_TABLE(rpmsg, amd_rpmsg_id_table);
-
 static int rpmsg_probe(struct rpmsg_device *rpdev)
 {
-	struct rpmsg_channel_info chinfo = {
-		.src	= RPMSG_ADDR_ANY,
-		.dst	= rpdev->dst,
-		.name	= RPMSG_CHAN_NAME,
-	};
-	struct mc_priv *pg;
-
-	pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
+	struct mc_priv *pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 
-	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
-	if (!pg->ept)
-		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
-				     chinfo.name);
+	scoped_guard(mutex, &pg->ept_lock) {
+		pg->mcdi->ept = rpdev->ept;
+	}
 
-	dev_set_drvdata(&rpdev->dev, pg);
+	complete_all(&pg->rpmsg_ready);
 
 	return 0;
 }
 
 static void rpmsg_remove(struct rpmsg_device *rpdev)
 {
-	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
+	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 
-	rpmsg_destroy_ept(mc_priv->ept);
-	dev_set_drvdata(&rpdev->dev, NULL);
+	scoped_guard(mutex, &mc_priv->ept_lock) {
+		mc_priv->mcdi->ept = NULL;
+	}
 }
 
 static struct rpmsg_driver amd_rpmsg_driver = {
@@ -981,21 +1007,31 @@ static int mc_probe(struct platform_device *pdev)
 		goto err_alloc;
 	}
 
+	priv->dev = &pdev->dev;
+	mutex_init(&priv->ept_lock);
+	init_completion(&priv->rpmsg_ready);
 	amd_rpmsg_id_table[0].driver_data = (kernel_ulong_t)priv;
 
+	rc = setup_mcdi(priv);
+	if (rc)
+		goto err_alloc;
+
 	rc = register_rpmsg_driver(&amd_rpmsg_driver);
 	if (rc) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed to register RPMsg driver: %d\n", rc);
-		goto err_alloc;
+		goto err_reg;
 	}
 
-	rc = setup_mcdi(priv);
-	if (rc)
-		goto err_unreg;
+	if (!wait_for_completion_timeout(&priv->rpmsg_ready, MCDI_RPC_TIMEOUT)) {
+		dev_err(&pdev->dev, "Timed out waiting for RPMsg endpoint\n");
+		rc = -ENODEV;
+		goto err_init;
+	}
 
 	priv->mcdi->r5_rproc = rp;
 
 	for (i = 0; i < NUM_CONTROLLERS; i++) {
+		get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
 		dtype = get_dtype(priv, i);
 		if (dtype == DEV_UNKNOWN)
 			break;
@@ -1012,15 +1048,18 @@ static int mc_probe(struct platform_device *pdev)
 	if (rc)
 		goto err_init;
 
+	/* Flag the driver is initialised and ready to process DDR events */
+	smp_store_release(&priv->ready, true);
+
 	return 0;
 
 err_init:
+	unregister_rpmsg_driver(&amd_rpmsg_driver);
+
+err_reg:
 	cdx_mcdi_finish(priv->mcdi);
 	kfree(priv->mcdi);
 
-err_unreg:
-	unregister_rpmsg_driver(&amd_rpmsg_driver);
-
 err_alloc:
 	rproc_shutdown(rp);
 
-- 
2.44.4

