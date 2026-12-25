Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181649;
	b=SKFHnvLFb1vXQXDByYP17eLovYe47RWzOcGhQ5ibqF3VO/EeYlXtbFQ7kY2XHII3ev95
	 0Ph2h2Z7OxN05O1LiFIzjNTHtAf9h8qqn3Cl/v6CIGsnaS++iMH8bhRxRVH+/o7NfoZWf
	 J+I4PWsjVEWce68YSXt6T57rNwGMv1zPM+H/M1+FIqOARUuDXnnLVVWdzFWLM8Fx/oR53
	 sfA29fZv9+XetStEbmyOFXe9U5sL/EEJXHP3LWSPob5gkxTAXecSGOpkhhv0S5yOqkM0P
	 WyAxVCW6aoyxhVN2QuEtxV7pews3sviByAE433Z5JfbJK011aIJfl47m6iEMnPucCXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181649;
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
	bh=nyIa9Pawg9pCjjLoZECf02FT7T5cRc2oG0Va7e0Ag1o=;
	b=M2kKxS2ph6OT0m5A3ghn1FHlQcW6GDO6W8tRu8s3gklNal/VtY9RiBPRhhbM2MwPRpxK
	 WfsAzNISVrB+CMIU0Gs/9nCyBGUAj3XNmKsqcoNJkMzcl7gAy16fvrKhewmyFeUJhvkRh
	 KS66jEu9MzioEaq2Z4yhXKUdhp/joAfh0/nhl4AiBWY6k29JCMg04fEi6fWOC7T31RxNH
	 65oevWlXbFE1I2HGShQnB+IrYIh2Av2jTmgEkYFCmwVnqe9VKxISleChdYRO/ETF+YI2/
	 0e/Dxzy+fV7+CpVGVkWKY3O46pKHRaTKUH3u38CAGmM8Sw2+Qg9P8xHs3jW27yWJD0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aoymOsLd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.1
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010001.outbound.protection.outlook.com [52.101.85.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BDD606A320;
	Fri, 25 Dec 2026 06:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77BDD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aoymOsLd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PN7e5CE1LvBOJovSLLEvorTygraMIYq863Zq5EXYPA9QxyCQ9gfOX3hJBSl9K4UN7ExHVrPimmBK05AIuKCHUM2am9mRQpO1un1ijPDSoRxg7ldbdvk8qdvPAvBK52mNmF33gwx2PrxDMSshWrm5myeDKAq3inE4lkE4+knktKbFg+mtFvDlbD7VroWAS8aLP+0clcmAyXTtO25hhxYC7dtQrR3owiyoQPHQ9TFN4+PuLhso/SbzIpIwODo4VVqPDOrXjzjUQ8FEjSypZDsUKqtyciF51LBhuHY3wFrlQB0VkVUyB7eT9PptUojU/gVQdkIpKT8/OGMLb7UwNf4how==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nyIa9Pawg9pCjjLoZECf02FT7T5cRc2oG0Va7e0Ag1o=;
 b=VpZ7sc2Cqv3X+vY4Lzzc+9yevuIEFYCGSLvQp892ZLSGwL5l2MRMdOFsmmGOaiMSisQqq7QSg1Qzt2GZDXvz300ZmbdUvaYDOZqlomDtAO1CK1ZxXPAHsuhtVDVPEVv30oQNXESIY6I9oUfQs3F3wxtgoVqt7wG39zLdE2cYioGBmrGYJjFvT+QxljjlG2l+hiVsbSwXIqmGN5Vygtz8TdjcwVZIquwz/R7g2NqLpV4RprGQbOjWNQGPvOMzRRMcN5NsSpINMzqD7XdUu1W1ojKSe2BCBw1Dgi8uU7ibMt8Y6Afrc6ygnB6/22jpb0rP3d5wkgs0aRcBhg5e1D4E6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nyIa9Pawg9pCjjLoZECf02FT7T5cRc2oG0Va7e0Ag1o=;
 b=aoymOsLdydsz7W0b1DlqAghuBsL8hTTq0JFOERQ+M66FMV95r+aqTut+gmDe4z0sQ8RhXvAsQoAoi9itwNMCJZApQTgf12XLRmO+0Frh13c3as/w9PvcOCg/oFIaJzT14ePzXwBb7w/fFf76QK60ZcGLWdqgLZFeoIP1HPUHIfo=
Received: from BYAPR06CA0026.namprd06.prod.outlook.com (2603:10b6:a03:14b::47)
 by MN2PR12MB4342.namprd12.prod.outlook.com (2603:10b6:208:264::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 06:54:02 +0000
Received: from MW1PEPF00018891.namprd03.prod.outlook.com
 (2603:10b6:a03:14b:cafe::27) by BYAPR06CA0026.outlook.office365.com
 (2603:10b6:a03:14b::47) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Fri,
 25 Dec 2026 06:54:01 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018891.mail.protection.outlook.com (10.167.249.168) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:54:01 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:54:01 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:54:00 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:53:56 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 3/7] EDAC/versalnet: Wait for RPMsg endpoint initialization
Date: Fri, 25 Dec 2026 12:23:35 +0530
Message-ID: <20261225065339.317471-4-shubhrajyoti.datta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
References: <20261225065339.317471-1-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018891:EE_|MN2PR12MB4342:EE_
X-MS-Office365-Filtering-Correlation-Id: 1c767b8e-65ff-4ab0-9745-08df6253dbbc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261022113327099003|261022075727099003|261009223027099003|261022105027099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	i9deGCoLGjhydUvQ4HVhBhVojbK3saIZCK3KVZVVplBaTBRHdI3hBz4RqFcVQ9sSqKxrjYPidXYlouuFuHEmGDN5DSzW2FsPx/UXLWsNFL2J1+HK5d/eTN9AgwLHUMnGarFX6YBan1ezly2daMRo+EFrKLEBIRhxpQaz/IOla1UcOQj2JUgScIEIzvS2VOwy3WeWxSrfG388cB7qqtuhZe0iZV5RQiV+V3X+z3/TOK1ypLZj2nNCGlQ2q8QhX8RdwHWsFpjW+1pfLCkDNX8K0LtpFIMKkl1YF0wQhysdqP/xb1UUiyj4OEcVKjQYNolgf7RiOHRLJWyZd6DnimHVqdLZongKEcO38Ut0HzSwDVOcV6VEPaoAy+Uuk/sjn/rw5GDI8PX2HU1btvTB4kM/HzWLczyrgkwRi/n7w3PLiW/XPJOG3496DUmHzsinE0a/jphfZYfx3t7GoHdwysmsjrLbenANpfECjgGIayfhaiajjbEbK8s7YMd/P1fZxVnX3R0IcS7ZqmDMbU7fzKKyTkpUMfgEzge2qYtpwr9XpnmyqTWFEubdcA/qcYcdZzJIo5UgFWiWg2MF85zAZR25qP50sWUJDBjMEySorDc/2EPn8K8Mg7MiZo8XGmN6kKHk/+UaTkfE/TI/aQQXL0nySTiWrvGm5cwnJkk1RHTo0cDZ7aym32X5LRvR3ZKblYlg+5oUNM2EdJn6KBK8P++1gw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261022113327099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Qp0EGCKIM2krhL3sC1nqrDrUmyhy0N6JR37ZCGFR7WoPHyZIhlbWHUTiby5TyP6RtHSG9bNj2gmsDsCntIRxiJhcSIFiZppFxiGlFRjoe3w+4SGkwCLMFCXWFBFkaYFxVMYYLPlBhYB6t1dC2l/3J08y63pV+ltYMEYzTyD8HWdTu2j9KJ2Y+rNxVeI+ghylzyUmvjkJJk2LESwMhs5oqE3VpoB2BBeQnTFGZ9PglnwkWiPOcg+WaRm6RpbonjAlvfgJJoG32t7487339GZKMWlPuwnlIb7qwuMbcMy0IMr4/eLfM8ZSZao7vxSG5e5XfIbElk01vI4CGJhILDI3Qw8xxrk0h5OJT5yjLTYWwQklfGYKc6Yn4IIbMlF/ni39u+ogVkpgOSsACsHpjMd6S8X79skvOX7gs34dBiOuhxmJb78jOEq5TYLiaGyi//7w
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:54:01.6932
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c767b8e-65ff-4ab0-9745-08df6253dbbc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018891.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4342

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

Cc: stable@vger.kernel.org
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Hayden Rinn <haydenrinn@microsoft.com>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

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

 drivers/edac/versalnet_edac.c | 93 +++++++++++++++++++++++++++--------
 1 file changed, 72 insertions(+), 21 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index a97ad789b1ef..baf2e3ea717b 100644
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
@@ -512,6 +522,12 @@ static void mc_init(struct mem_ctl_info *mci, struct device *dev)
 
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
@@ -521,9 +537,23 @@ static void mcdi_request(struct cdx_mcdi *cdx,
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
@@ -533,7 +563,7 @@ static void mcdi_request(struct cdx_mcdi *cdx,
 
 	ret = rpmsg_send(cdx->ept, send_buf, hdr_len + sdu_len);
 	if (ret)
-		dev_err(&cdx->rpdev->dev, "Failed to send rpmsg data: %d\n", ret);
+		dev_err(mc_priv->dev, "Failed to send rpmsg data: %d\n", ret);
 
 	kfree(send_buf);
 }
@@ -563,7 +593,7 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 static int setup_mcdi(struct mc_priv *mc_priv)
 {
 	struct cdx_mcdi *amd_mcdi;
-	int ret, i;
+	int ret;
 
 	amd_mcdi = kzalloc_obj(*amd_mcdi);
 	if (!amd_mcdi)
@@ -576,12 +606,8 @@ static int setup_mcdi(struct mc_priv *mc_priv)
 		return ret;
 	}
 
-	amd_mcdi->ept = mc_priv->ept;
 	mc_priv->mcdi = amd_mcdi;
 
-	for (i = 0; i < NUM_CONTROLLERS; i++)
-		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
-
 	return 0;
 }
 
@@ -593,6 +619,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 			 const u32 *result, int len)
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
@@ -772,12 +808,6 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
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
@@ -794,8 +824,13 @@ static int rpmsg_probe(struct rpmsg_device *rpdev)
 		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
 				     chinfo.name);
 
+	scoped_guard(mutex, &pg->ept_lock) {
+		pg->mcdi->ept = pg->ept;
+	}
 	dev_set_drvdata(&rpdev->dev, pg);
 
+	complete_all(&pg->rpmsg_ready);
+
 	return 0;
 }
 
@@ -803,8 +838,11 @@ static void rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
 
-	rpmsg_destroy_ept(mc_priv->ept);
-	dev_set_drvdata(&rpdev->dev, NULL);
+	scoped_guard(mutex, &mc_priv->ept_lock) {
+		rpmsg_destroy_ept(mc_priv->ept);
+		dev_set_drvdata(&rpdev->dev, NULL);
+		mc_priv->mcdi->ept = NULL;
+	}
 }
 
 static struct rpmsg_driver amd_rpmsg_driver = {
@@ -981,21 +1019,31 @@ static int mc_probe(struct platform_device *pdev)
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
@@ -1012,15 +1060,18 @@ static int mc_probe(struct platform_device *pdev)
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

