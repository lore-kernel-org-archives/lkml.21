Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991020;
	b=K1AwtxsypKEQiAdY5DJw+1epZjUZ1ExYgnrp9UxWee/bXMbphyystPRW9+iwn2m3TH22
	 cTr8SNOqpcYmrlZQ6WWgoF2IPfOALSuH/N+JzUehN6GeYQLaSRBifT9uQ0VXAzDI8K2Hi
	 T9ZX8fERbxebJIRaujesdu0jQSlLZ5oMM+RzbdT/+iwBDGcoKfLyiYlVkqMh841hJ0LmQ
	 6N+2SGP3n6xpvQ8mQyesNDbhMXIpdpNVuv9T+vEQjcE/umefR6EVOnqx6WsIWtgWN5oo6
	 nlCNz0pErmiZfSkpH6G1rUczI7hQrmlq6NXXs4nfMnDcgUKcueyiNW1zlvseqsilg0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991020;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=3hZkm0a7SsunsaA/DhHQxtFaIDA+YpPCxewyEu7rgvc=;
	b=kRGeSdKX811GxbQw62L9+W4NFwagr4ecVsWT07hFdGCm0HQJOV1FrpEua357yVJlzYMz
	 l2C0AZN/vue5rhZeEq9eFPMi7/P0AFN/KX2Ogv26X0Beg0oiW/2sQcNX6S0oKCdjFRFN2
	 3gxaJcbF7gZb1YoSabI1S4gTq97FBfyu+aT4xFKToanNwP76sqxtymPFepwdCcg45QwQP
	 9co/Isso2pOFRJTYC0DUoCLqOcS3FyT1scTfbp9Oomny9Xyiwr6SFKAxHyosDIEmVm6D4
	 4+WncrY7Jmvn0Umwsi7ZRvKQTxZ2GdbIGfuALYJy0tK6Fl7o4HI7o2gGs18SknqO5zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cDgdh1Ge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.14
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011014.outbound.protection.outlook.com [52.101.52.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBE8606A31A;
	Fri, 11 Dec 2026 12:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cDgdh1Ge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gO/IT0C7LUi86DzguRrbH1OYmCxjLtntLSFCKPUGOm8BSYSy+Hwq8dcE48jK/mTov6elKC60nJK2g+vDq1VqypM3uv29GYPizCO2JApO6fh0Av8g5+iz7VO1tsV4XHp/Ezm9fJjwKx3cQ/UasLUOzxDxTllLSK4cBOawg428P19kiAjmn7VG1RALSxLl9WTJGDYuHkyqyq859msi4rp8oZptWEBTnBWbxKVoSbw1OYnotvFw43bgpy805A+M3WMSCIq9uyfpuclXPxwXOuvQjKdbHgIUw+sVuD6pVQbKWwpMGugYEQTMFr/W9SbwAhD9OybLaz6R96KWuzk74E9z6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3hZkm0a7SsunsaA/DhHQxtFaIDA+YpPCxewyEu7rgvc=;
 b=WzYvWAj4/a7BrJxJ29D/rJ3BiERV4+5UUSgXBf602Nb6715THAMcNVqYD0gca3y6iCzvbLxI9N4k2su8yVlOSaCL/Gd2d4DEgPXJj9ao2eGXFYbcZJHkWiv7+cLj+zGvZO2PeWcMDYwv84O4UwtFafa5AsSR8QL+9qUyloGmygU8oTXNZDC8b18K2qd0RSwckZZbmBsMmEKzjvJegIOVBMn/N9EmboWPPl+wlkq62DTqEaElEmZSx6DIdqkbefjCgnm9AnVK7iTb5cHIUG9GKjZgiXSpnwB9ZJwhRDG8c5H5ruK5yTS6EQcvBooLhhh98L9rO7+NGvWKFNIfGEPZHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3hZkm0a7SsunsaA/DhHQxtFaIDA+YpPCxewyEu7rgvc=;
 b=cDgdh1GeyjzyydGvr7H42TENT/loJPT4BRLMAEkpGC2h/fgy9D9kBsvqrNzvVmaIZBri59zHXND0jPuM6fFE5yqMVpKd4qRCSH3b61SvaMqFIbWgpZ/cifQbw1VfDg5v7qZi8LidEzijDdL74cVZEWp2QQwPZL7Yj9omE2iiiu4=
Received: from BL1PR13CA0287.namprd13.prod.outlook.com (2603:10b6:208:2bc::22)
 by SA3PR12MB7999.namprd12.prod.outlook.com (2603:10b6:806:312::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 12:10:13 +0000
Received: from MN7PEPF00000150.namprd04.prod.outlook.com
 (2603:10b6:208:2bc:cafe::10) by BL1PR13CA0287.outlook.office365.com
 (2603:10b6:208:2bc::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Fri, 11
 Dec 2026 12:10:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF00000150.mail.protection.outlook.com (10.167.254.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:10:13 +0000
Received: from satlexmb10.amd.com (10.181.42.219) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:10:00 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:59 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:56 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 6/7] EDAC/versalnet: Wait for RPMsg endpoint initialization
Date: Fri, 11 Dec 2026 17:38:12 +0530
Message-ID: <20261211120936.1762656-7-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF00000150:EE_|SA3PR12MB7999:EE_
X-MS-Office365-Filtering-Correlation-Id: b68ce8a3-4893-4397-5a89-08df577fb623
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|18002099003|6133799003|261026140227099003|22082099003|261028144727099003|261022113327099003|261021121427099003|261009223027099003|261022105027099003|10067099003|261022075727099003|261021123027099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ofNu4f4VPpR7bnpFwzg+4JQqVRefN6uucc2/FBwhXadyZy1syjzTO1Ym/xIf1EOGnZDuHOTXY+Y14xrZDcBkL+G+vI8NoUOgQkUYPQqEyqZU2Rg2jfoNfx8/tp3ud9EbdFh1hgL4JM8dULq6pF7zrtPONMjVc2W7/50XWzT8cgnmMaQv6TLEa/hiKIagWJNWjdtJ3D8MlEeJTpB4cPz9efShymdUmVDdnk8vLFyX4WhwTWdHEJMgdY/olZ0uLikyZTbL5gwn2xGSKlmxzkAnE7k+8jxtizCEvuZmVKmEbp4PT9evY8Js38jDJs//teDJLrP6xrX1cnDSEj3Nn04DMfqRWLjDSxM83NU/RL0Cn+AFV5utZoU9pWQG/vOlqUcpY/RujqbzQKnn9OGx5+CqQNOhIZvKy/mIg1jywE+c07UZf749AF46TN7wP1OCJxX8p5FZk/zCiRleTJagLucKH5J0ka8Z3XoQdXmMidpIuhDmkm8jf3KT8TyCdijVhEdg68Rm2f5dv5aJL0E86TRJuBQDz29POTajL/HHU1TLNkXFP66A2EhAdu6KSuq1RdJWYFbM89sytODjegjRKBhAXQgGImmCgUc6nZ0NViy7TgaeCvAjIU2DyjimluiVDJarALd8LpMc0cZ2O476fdM0VAX13kiyMlWIqUWrk8aeLv9yX4TYcPBfrC1fXfhNwHRp0TtIHwdgiHfYY0xUeM0bdQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(18002099003)(6133799003)(261026140227099003)(22082099003)(261028144727099003)(261022113327099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003)(261022075727099003)(261021123027099003)(261102123227099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dwFjFlMFkt+WEsgFHFZQJMdWz+O3Upj0sP+8uvMfd1Xt7CWI3aF3F+7rhZ4FKZoM6+K+nE8ykb//HY6pJAS2R8wiS6yB94Yn/ZrKN3a/m2aYKnKzvtkyBOtG2pugP06CIQcusAdiCB9repNDN3Brw0W30uIFTlysbKc+SiBOljs0XMFofCZpKPAz9xz9gSxxMULFEnicvRDLRH2I3EVpTaM9qX32hQ7TVbRc+Fuqd68EqBAH9/qPuVL1M8Q5D6m0++NEVJXd6WzQEc7ge5OLRp/1Hmxnoh7pdbMIx3t8ISgdiYJFPIKVEUldEi6hjJIbv2p/zUlDv3OdG3FLK/CAcVMcRBMQfBY7XHLKySZSOQMqmppGss3R5fsTvgvcMneR59U6c60Fjq8kBbDjLaTbyDbNCEXpZytqajd3kr47vM9aUGBgofrEunbtheojVnjV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:10:13.7684
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b68ce8a3-4893-4397-5a89-08df577fb623
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF00000150.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7999

From: Hayden Rinn <haydenrinn@microsoft.com>

The rpmsg endpoint can be used before rpmsg_probe() completes, and
can race with asynchronous rpmsg_remove() teardown (e.g. R5 crash
or shutdown), both leading to use of an uninitialized or freed
endpoint.

Add a completion so mc_probe() waits for the endpoint, and a
"ready" flag so rpmsg_cb() drops DDRMC events until mci/adec are
set up. Add ept_lock to serialize priv->ept and priv->mcdi->ept
across mcdi_request(), rpmsg_probe(), and rpmsg_remove(), clearing
them on removal if the channel is down.

Split setup_mcdi() so that only MCDI allocation and initialization are
performed before RPMsg registration. Update the error paths to match
the new initialization order, ensuring resources are released in reverse
order of acquisition and wait for the endpoint before issuing any MCDI
request. This fixes a kernel crash where mc_probe() would send on an
endpoint that rpmsg_probe() had not yet created.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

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

 drivers/edac/versalnet_edac.c | 137 ++++++++++++++++++++++++++--------
 1 file changed, 106 insertions(+), 31 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index e436aea12a44..614d8c149ddd 100644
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
@@ -149,7 +151,11 @@ struct ecc_status {
  * @adec:		Address decode registers.
  * @mci:		Memory controller interface.
  * @ept:		rpmsg endpoint.
+ * @ept_lock:		Protects concurrent endpoint access.
+ * @rpmsg_ready:	Completion signaled once rpmsg_probe() has completed successfully.
  * @mcdi:		The mcdi handle.
+ * @dev:		Platform device backing this driver instance.
+ * @ready:		Flag set once VersalNet edac is initialised.
  */
 struct mc_priv {
 	char message[256];
@@ -163,7 +169,11 @@ struct mc_priv {
 	u32 adec[ADEC_MAX];
 	struct mem_ctl_info *mci[NUM_CONTROLLERS];
 	struct rpmsg_endpoint *ept;
+	struct mutex ept_lock; /* Protects endpoint */
+	struct completion rpmsg_ready;
 	struct cdx_mcdi *mcdi;
+	struct device *dev;
+	bool ready;
 };
 
 /*
@@ -512,6 +522,12 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev,
 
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
@@ -521,9 +537,27 @@ static void mcdi_request(struct cdx_mcdi *cdx,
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
+	 * which clears both @cdx->ept and @mc_priv->ept under this same
+	 * lock. Bail out instead of sending on a destroyed endpoint.
+	 *
+	 * @cdx->rpdev is cleared by rpmsg_remove() together with @cdx->ept,
+	 * so it cannot be used for logging here; use the stable platform
+	 * device instead.
+	 */
+	if (!cdx->ept) {
+		dev_err(mc_priv->dev, "Dropping rpmsg send, channel is down\n");
+		return;
+	}
+
 	send_buf = kzalloc(hdr_len + sdu_len, GFP_KERNEL);
 	if (!send_buf)
 		return;
@@ -569,7 +603,7 @@ static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 static int setup_mcdi(struct mc_priv *mc_priv)
 {
 	struct cdx_mcdi *amd_mcdi;
-	int ret, i;
+	int ret;
 
 	amd_mcdi = kzalloc_obj(*amd_mcdi);
 	if (!amd_mcdi)
@@ -582,19 +616,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 		return ret;
 	}
 
-	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++) {
-		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
-		if (ret) {
-			cdx_mcdi_finish(amd_mcdi);
-			kfree(amd_mcdi);
-			mc_priv->mcdi = NULL;
-			return ret;
-		}
-	}
-
 	return 0;
 }
 
@@ -606,6 +629,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 			 const u32 *result, int len)
 {
 	u32 total, length, offset, error_id, expected;
+	bool ready;
 
 	if (len < ERROR_DATA * sizeof(u32)) {
 		dev_warn_ratelimited(&rpdev->dev,
@@ -633,6 +657,15 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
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
@@ -791,12 +824,6 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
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
 	struct rpmsg_channel_info chinfo = {
@@ -804,25 +831,56 @@ static int rpmsg_probe(struct rpmsg_device *rpdev)
 		.dst	= rpdev->dst,
 		.name	= RPMSG_CHAN_NAME,
 	};
+	struct rpmsg_endpoint *ept;
 	struct mc_priv *pg;
 
 	pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 
-	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
-	if (!pg->ept)
-		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
-				     chinfo.name);
-
 	dev_set_drvdata(&rpdev->dev, pg);
 
+	ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
+	if (!ept) {
+		return dev_err_probe(&rpdev->dev, -ENXIO,
+				      "Failed to create ept for channel %s\n",
+				      chinfo.name);
+	}
+
+	/*
+	 * Link the new endpoint in under the lock. This also re-syncs
+	 * mcdi->ept on reconnection after the remote processor recovers
+	 * from a crash/shutdown, which previously only happened once,
+	 * during the initial mc_probe().
+	 */
+	scoped_guard(mutex, &pg->ept_lock) {
+		pg->ept = ept;
+		pg->mcdi->ept = ept;
+		pg->mcdi->rpdev = rpdev;
+	}
+
+	complete_all(&pg->rpmsg_ready);
+
 	return 0;
 }
 
 static void rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
+	struct rpmsg_endpoint *ept;
 
-	rpmsg_destroy_ept(mc_priv->ept);
+	/*
+	 * Clear the shared endpoint pointers before destroying the
+	 * endpoint, so that mcdi_request() (serialised on the same lock)
+	 * cannot observe or send on a stale/freed endpoint if the remote
+	 * processor goes down concurrently.
+	 */
+	scoped_guard(mutex, &mc_priv->ept_lock) {
+		ept = mc_priv->ept;
+		mc_priv->ept = NULL;
+		mc_priv->mcdi->ept = NULL;
+		mc_priv->mcdi->rpdev = NULL;
+	}
+
+	rpmsg_destroy_ept(ept);
 	dev_set_drvdata(&rpdev->dev, NULL);
 }
 
@@ -1000,21 +1058,35 @@ static int mc_probe(struct platform_device *pdev)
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
+		rc = get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
+		if (rc) {
+			dev_err(&pdev->dev, "Failed to get DDR configuration\n");
+			goto err_init;
+		}
 		dtype = get_dtype(priv, i);
 		if (dtype == DEV_UNKNOWN)
 			break;
@@ -1031,15 +1103,18 @@ static int mc_probe(struct platform_device *pdev)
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
2.43.0

