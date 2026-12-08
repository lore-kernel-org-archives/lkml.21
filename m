Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734019;
	b=rF57ooFr/h3FijP0HiVChMJzP4VKn9WGouHC5jRqx2oKk1/tIAhn30NhtRgo/mlGQHt4
	 3h7pcLTPN9o81cE64bVw1AYkzA6sdsx6abI3LnZQIIkFOPbTnIuBbQqfEiTj19MZ/ljQn
	 63C5GI0G25YuY6kqkkyJJzDRBZkvnQI1pDlRkkDtp1KmgFOLnbNR/SWSbRtNgfZB1d9Yj
	 p8QHKo119l4DzcSGHbiQd0CB9yFzKHoQhQcAOrkQBNRVoKQZ/2o+ZIVT0Syyv+OsZPfl8
	 oHLU/RfC3nKXxVxvjIddUiOV30VguqnSacWWbd8OiATgw7fLcU4mAzKaO4thxFdWMrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734019;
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
	bh=2xhd4vhAk8TAhaTa/nV/b+qdN44v3C7lMAlvd48StK0=;
	b=4xWBWrJepVVx6RtMb0vlea9sVyYjFAq9vAu2iYDZ+6eUcGUPihAUwk/8TLzXD8FZCol2
	 Ce9K9lgIC6BgdlJBXI0MgnhV40VoHKY86M4lwk20IWgPfF6kJA/wouhk7/KBbjETIYc9+
	 XBIPsR7fLTmcYk7Q+yhC1nSTlwVXBSrwmiPZYZflE53h2nCF7B/+3Ehj5gWkQO+n2gakY
	 zRjIOvKsfSMoTomw/DaZp+rfZuPAh1KQCKQxVzRunXFRS/LC2UXjciEmIKMOIY9R/5fZb
	 Qw6wM/53B85j3x1vkkwAP4UljrBcTsNi8WVcGNRIWOoVbnYNpyORjLal5Q1d0C4s9zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xsQJwZp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.63
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010063.outbound.protection.outlook.com [52.101.85.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FC1606A6A8;
	Tue,  8 Dec 2026 12:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5FC1606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xsQJwZp1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=v9vC1cCXQFAxdXK7kgwBO99o+CkjV4jOvXffmCVgpqDKLjrRFNRY36c9xTFslqI4w5vgQ0/sOFBP9dhCd24flMQG6vtzaZmzs8YbaLspoAsPkP5/YInr/S5+yCXMuAfFWjFpvFY+EruIh7mS33cyqdzj9DUuTVCaSie5qNjsjIWkJYlOEzmSba/Sd82jmITsogeB5WFUXEq2TdIP+yuRH1q5ylEq03lIAdbg7AAYV9A1dZz/ihsLMjEO5gd90P3v7qOCf6J32UbZ/jtycxuB9JJx0aaNOmo4QsiTQOJSp4mg05cN0glBcgvBOYgsyr4tDzKfstisrbalKEvEtLmAXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2xhd4vhAk8TAhaTa/nV/b+qdN44v3C7lMAlvd48StK0=;
 b=k6IOGd+gUIp80V8dQyG3hRUFnK4hFbeySQmru+hh2grr0WgmrhYu+dbfT078voqq+Zdq9uBgCZQufykD5CA1MmLrkRmF4ZTTHZO/6Jsysxp1yZVPNVQ2P4a7OxVnZb3somIC3Yw1sScNELS+JOCRfN2dGzXhM0vYjY6UYit4e/oV7A2pH46IsqLG2ojDy40LhwlfpbS4DnK+AvttcOmNx1XrymIHShFM3G1mMnqWv2SnvBfMmgS95E1HnEp8ReO+r9HoJSLZsEQMOz4I3d89WR2+1G9u/WaX4/NrpZyKMuRFRez4qtl4eoRSc1vScd+M/zPCcVnljR+dijkgU66eBg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2xhd4vhAk8TAhaTa/nV/b+qdN44v3C7lMAlvd48StK0=;
 b=xsQJwZp1Enj5irzCwgyY0ZoOlB7yLteezixHJm/WbzvlWEIT870+SZEnJrFrQ0kAwLzwlE+W/ASYsMoIy1ZyQA/SbNof4hY5Kc+mOnU3YlrgAY2ZRswmYMZRXlwe37eLMCVIFClaxYfsDlAsbAwGeT7o1PcVKQ/5sP/BoY61qDY=
Received: from DS7PR03CA0006.namprd03.prod.outlook.com (2603:10b6:5:3b8::11)
 by IA1PR12MB6604.namprd12.prod.outlook.com (2603:10b6:208:3a0::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:46:49 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:5:3b8:cafe::53) by DS7PR03CA0006.outlook.office365.com
 (2603:10b6:5:3b8::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:46:49 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:45 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:42 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 6/7] EDAC/versalnet: Wait for RPMsg endpoint initialization
Date: Tue, 8 Dec 2026 18:15:19 +0530
Message-ID: <20261208124624.460000-7-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.44.4
In-Reply-To: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
References: <20261208124624.460000-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|IA1PR12MB6604:EE_
X-MS-Office365-Filtering-Correlation-Id: f061a76b-040d-43d2-6465-08df552953b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|23010399003|82310400026|261028144727099003|10067099003|261026140227099003|261022105027099003|261022113327099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261102123227099003|56012099006|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	mqWSqoMEf3/xcx+ubDitsNbIRXbzaTd6U5uS1ZKazn4too4P1MrLG2qPvoC3VmVnel9NLtfYgLy9kUfsasWpS9FNDsWUUJ13tbqQP9nz36ev+mt21PpiR5al2UfSytlKNMl5QyIuoM5Geka7BV+NI2H2wOkOYrZH0zHaS+suca4U2QFx7jTqj3ZYLHDDlzt1L5sfkI+2xNL6rbJH1Jv+4ibm0TUG6UTmfj4g4Lg1yXTLCIvr4FOk9VrTWM8S5kcNEZMVEDty+2F4gnzgBFH0RBUf0hFKrwz5NAaxc54gDfX3szFZgrCtp61205hKwyc0uDTYSbf+e85SBUsWwPArgVrwKpSuw/k29wFqu1rEmthYrAG6gi/B41OLdIDmzhCo2F4w2Iuptblo5rQZixbU5ZDEGeO3Oew/MHV+xs+OhQDyxY4MnUgIkcjfyIeKWuCDG0bkZ42tycln8+FIteL84+aiq3Rg97CPnFxlh9sL0Lrnaz4gJMhhFocUV5vcMtUwW1VC5mvd12lMvq/MnGbiWxe2L5U4tLXTHbbFoWwjK1V8Nlm7pUFdMBqw0tcsxUSkzPYZ+QXpETf7oKQCft3vDmKpsp0fWAeP5C9pNRry8Ntzzjx31wm6JY5aXY8aUfwycRo4BMlTBOlt3BtR7eOEW1BuFT/nHAkSakoaQT/3ee2P8uClexNZmlCdc+GRp9W4BJk1K7rjr+d8SrLd9hskJQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(23010399003)(82310400026)(261028144727099003)(10067099003)(261026140227099003)(261022105027099003)(261022113327099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261102123227099003)(56012099006)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	iTJGP1wwOgaNnSwklrUasmWljuOgHw7iUPeKjnIS09L0ORLu30aNyZJ/hNuxuGon3P101relQDsUvx0L2uA5e6Ie/6OdH2Hz0VtaZEdnnlRlYd547vIemX9ISbP7ZHsS5/U3Aj6OQfmKckeJsFjTjjJS5jUZpuqoF+o+2d5re/ovW48RcER5Uy47MGHnOg0mTcrmsS9SsCIaDxhda2gxDpBZVfJi5wcvpYQnxqYwMrtoyO5cGyVQBqkmxEcOPvEXOdQRgk4Cg5fzPVan7H2WusUmNReIeExSsTDg10uP2QrjCOBiyA0sYsyGcH1QyfuR3P01ET1xcVdLbQMbr4WfyL42mSK55f/UuaeQ1YdfYCCc38LQcFTGhvVO2HIlWUJtNP0AhKq+apPDcvM7qjSOMcw7JqOP2o17eWvwYHAlzBMUoG/SnF+ESQV7SIi/+SVX
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:49.5624
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f061a76b-040d-43d2-6465-08df552953b7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6604

From: Hayden Rinn <haydenrinn@microsoft.com>

The rpmsg endpoint can be used before rpmsg_probe() completes, and
can race with asynchronous rpmsg_remove() teardown (e.g. R5 crash
or shutdown), both leading to use of an uninitialized or freed
endpoint.

Add a completion so mc_probe() waits for the endpoint, and a
"ready" flag so rpmsg_cb() drops events until mci/adec are
set up. Add ept_lock to serialize priv->ept and priv->mcdi->ept
across mcdi_request(), rpmsg_probe(), and rpmsg_remove(), clearing
them on removal if the channel is down.

Split setup_mcdi() so that only MCDI allocation and initialization are
performed before RPMsg registration. Update the error paths to match
the new initialization order, ensuring resources are released in
reverse order of acquisition.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v4:
Move the "ready" check from rpmsg_cb() to msg_is_valid(), limited to  CE/UE
Shorten kernel-doc for @ept_lock and @rpmsg_ready

Changes in v3:
Update the kfree sequence
Squash the "EDAC/versalnet: Wait for RPMsg endpoint initialization"

Changes in v2:
Patch addition for the rpmsg endpoint race

 drivers/edac/versalnet_edac.c | 136 ++++++++++++++++++++++++++--------
 1 file changed, 106 insertions(+), 30 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index d11bb91e9b87..c61cdaa612c0 100644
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
@@ -582,18 +616,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 		return ret;
 	}
 
-	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++) {
-		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
-		if (ret) {
-			kfree(amd_mcdi);
-			mc_priv->mcdi = NULL;
-			return ret;
-		}
-	}
-
 	return 0;
 }
 
@@ -605,6 +629,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 			 const u32 *result, int len)
 {
 	u32 total, length, offset, error_id, expected;
+	bool ready;
 
 	if (len < ERROR_DATA * sizeof(u32)) {
 		dev_warn_ratelimited(&rpdev->dev,
@@ -632,6 +657,15 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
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
@@ -790,12 +824,6 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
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
@@ -803,25 +831,56 @@ static int rpmsg_probe(struct rpmsg_device *rpdev)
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
 
@@ -999,21 +1058,35 @@ static int mc_probe(struct platform_device *pdev)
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
 		dt = get_dtype(priv, i);
 		if (dt != DEV_UNKNOWN)
 			priv->num_ctrl++;
@@ -1029,15 +1102,18 @@ static int mc_probe(struct platform_device *pdev)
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

