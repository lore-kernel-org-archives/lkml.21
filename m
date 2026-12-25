Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181651;
	b=dIvaiM1OQavbQw6Q0A4tV+whljl+8ka7CvDMl5IvdwUeEwQZ+t2qttkTx3NkmxNLforW
	 6DrT42x4fMVY7CUt1BzOzHiMLVxItAAl3XGFfl8kNN1jCcDGHQQZFpwvU7/yNegNM7VwF
	 WJQuMQeyKZvplzP3ZuHBPHBskuB04cPa1pfoW9txL5cyPpI9ixtTL13BiERNIsRFbY1ba
	 yBNj5qB14t0CWBauOYEPW41ad4nOL9M8AoLshSjzhhXN97iECaX2SGZlUoeqjhgoL0o/2
	 RQZQEU1BHtqLJgzPrpHgGJwsb6vtKeXymQF+UP4H2a4kF1jdQh4pmB+y3GUENOmFBRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181651;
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
	bh=nnDM/a0JqWeLoFHUGPc/MVdB7BSUYhGgqzgF7FXhJ24=;
	b=C1pGD+i0fS2mqLPDCcKGNv6ZnEXD66uTyWf1OJd3ycw/wGl9u4SfTBIVZprVmGTtB1wF
	 06MfDrRdfE0JFIPepE6XeK1Do6NH7mN/It7hogxdJ9vYlwymgSbWyaH0kOT+x3b47vf+1
	 xjUG5aAKLiIIzyHhoAhndX4XRnpAhh9UD/fs04hbHyqv7Qq5brqYFEBQU5GWfVRsCA6At
	 MMo1/yDHROl3TxEB7jOPE8kNuRmEsOohkGjFiCKPWoR7WV58cS9r3lPoHlP8mLJaNfam/
	 8hBl68vwzCMq/Sw3R5lBjw1dVCPaktUIDZe+E8sDpm17wAscBzBwblgqjIJTFdCqmaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HEHaHUbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF67606A336;
	Fri, 25 Dec 2026 06:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF67606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=HEHaHUbL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bkLrHH6972alsQCu85TLk1S+49oTaMRGTBVXvkpl82Y6X8YW37mzcGjGdQJX185FGzKv9wwoh/NYD6DsXRbGqTKtdGdRjr6YNaRGLbkO06mSupO6sFUvv8xDC8bmS8N5+glZclw5JJipjFJ9MNAmYw1WzNW1K8978rrVhhaCmaOAUuoV3da70mHmyxd95U6kqe/z0b7uEznanu2VA3QcG7c7s+monyw/KOc6V5yY7+5GjH9B4Xr9XVMRz81ptxQLZfLyO9AAdJF8F0ygPqTbP43rjP9L8Vc7HevD/qVIkI9u7abVQXybqOfAHi5bJ3SMkXhNPniN1GxpH1D0E3tFLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nnDM/a0JqWeLoFHUGPc/MVdB7BSUYhGgqzgF7FXhJ24=;
 b=o497lNPt3QbxiDWsmaWUlfwd1Ku0J9iurLx7h9ZvCluMSoTALjIoiwncofH58XPeY7sz72ywvA/sDhci6feCIsXucMhQ1kWDsbdmmFJyPgXAr7/sXLO05omToDdYbyxB1TTszvclD8uVHBsMiyGAY8BJDggTIJwqKaDpcaBngi3c+BtwzB5lS+DVVG0npFq68PzPBZdjBeqlErFX2fEz3PWZ9BOXdMqowcN7a1Wdh0+0YqJ98dlyVBCWkAPv2cX9PHTVWuRvDunhrrVaszw/HC1NgmRq11x5n0fh4ikUkSan2PjNBcEBHn+7YZ8iY2f362nT7j8YVC0i+r5xkkYJdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nnDM/a0JqWeLoFHUGPc/MVdB7BSUYhGgqzgF7FXhJ24=;
 b=HEHaHUbLdjAuzD7hOGH/e5pdSoFINBXKQzs37u776ZeHCS74CUQTI1qgy9XwkmUHgQ5woo/fxGyD61t4BLc51gVvw+DZuzPL5skxlNpY3D51a1oFohYlvALkSdjHKnTsIB9rcQ5oBBlCNSzhiBXFW/I4jf6rCJGYBlq9BczL3wI=
Received: from CH2PR04CA0002.namprd04.prod.outlook.com (2603:10b6:610:52::12)
 by PH8PR12MB7159.namprd12.prod.outlook.com (2603:10b6:510:229::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 06:54:05 +0000
Received: from CH1PEPF0005BD62.namprd02.prod.outlook.com
 (2603:10b6:610:52:cafe::73) by CH2PR04CA0002.outlook.office365.com
 (2603:10b6:610:52::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 06:54:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 CH1PEPF0005BD62.mail.protection.outlook.com (10.167.244.251) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:54:04 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:54:03 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:54:00 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 4/7] EDAC/versalnet: Fix potential NULL pointer dereference in RPMsg callback
Date: Fri, 25 Dec 2026 12:23:36 +0530
Message-ID: <20261225065339.317471-5-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH1PEPF0005BD62:EE_|PH8PR12MB7159:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b8dee20-af1c-4152-51d9-08df6253dd96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|56012099006|11063799006|5023799004|6133799003|261009223027099003|18002099003|22082099003|261102123227099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	nvYX8Z4gJS5TZfRrVO55FWQfpN4esgjDMXNdDawTaLQ3rWRzMPlZh/qiiL0CemF/Fsk0NpJFrGg+rlyJnPTjteLiOzsvS5Fd+VuSJayRpxrvU7DcyluRn6Esb9gg6tVeNB4h3vJRwk/JlS3gPs+3B87NBQF7fjQc20gf0K2yUc/0A65OnpkOxFn7npdJ2lLh0rEY9t0KA+EV/54Wjijmz7CAezwzsSxv3C3+EyO1mFkaU7Yf6SpWY+57vRLBmPdh0Mmd+JR3hmxJghnyhELRPgqf2pQ8zJ+Bz1tymiRy+qZ2p2VG3VE+MhhZj86A7QfmnK/hULpDg5ASWi2L8evtwNXCXW4vRGY++R6KybmGqjYaO2Q9dhdly51lyOQRs4z8lbJ93EQp++OR0ztApxK5kLEB9YLPItL8fu5/53jY1lCQYXY0YV7eDM4EedQO1xfpVWu3SrTr+cxis0AwIGiCdZG/LXIcWUbqQos+1QznUV0VmcttQcMa4YeASzhSG1LOxZMU6ZLHzafrWff4FqzQT6Wn6aGn0d0aYhUSUPPC81iFYqZEDxSoFaJtvolfRmROl6/iJ2zzu7J2yIgV1/8wre6eCRsnfJr50fXblGO0vvxmATX6euwDvEY+unBmCmOJBHZNo1jilE2Fi87BGSmVPKR+YlQKeb/I+q/prnG/EU/29EGlKtpgHv9JaCx7ZhWi9x6g/wH1mTgZ3OlQaw5Aug==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(6133799003)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mS7i5c7HdFdMQ4A8WfpB9Yi0Jw8E5NJ4Ob1SONJEJ0pSEfWS2kU+5wQTtOKia+EJXqcFbjQQibXamXTmyfr/QE0L7y4xWv1w/42kOsUVrh7i6Jaz+DL9FeDGH+sfrfOZlPgi2RL9K/zN/gdgBr3hwdXElEcPvs4YCGgkdzuN/HuHzkCUt2waoIy+85N/FjrRgzP/hKqpHmCJhOqNFCCZygqxI5kT8IAXWaMHUyTfgA7mV/ma0EIIhVHGS+1Kn9hmGPqPW5pvPn5Qxzy4f6U/b6zB7tu5QwPwkpVqksgsOmCxPm6kxtyk3DrWwtoF2dK7sFM217j+1lGG4eskRtaQONtuUKKW+muH/VdQ+jNaxJBTyefFYRmUOUumzWztBLJpweTYA+UyVYk7cG6DrqymCXmi1r8onNi1LwWdD14vhekd5ZOCrN07OD6gYDvyfGBa
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:54:04.8771
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b8dee20-af1c-4152-51d9-08df6253dd96
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH1PEPF0005BD62.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7159

The rpmsg core creates rpdev->ept before invoking the driver's probe
callback. Since amd_rpmsg_driver registers rpmsg_cb() as its callback,
rpmsg_cb() may be invoked before rpmsg_probe() sets the driver data.
This can lead to a NULL pointer dereference when the callback accesses
mc_priv through dev_get_drvdata().

Use the driver data initialized during platform probe to avoid this
race.

Additionally, use rpdev->ept instead of creating a second endpoint
in rpmsg_probe(). The rpmsg core already manages the lifecycle of
rpdev->ept, making explicit endpoint creation and destruction
unnecessary.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---
This was reported by a shashiko report

Changes in v6:
Patch addition

 drivers/edac/versalnet_edac.c | 25 ++++---------------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index baf2e3ea717b..b296c692c02b 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -150,7 +150,6 @@ struct ecc_status {
  * @regs:		The registers sent on the rpmsg.
  * @adec:		Address decode registers.
  * @mci:		Memory controller interface.
- * @ept:		rpmsg endpoint.
  * @ept_lock:		Protects concurrent endpoint access.
  * @rpmsg_ready:	Completion signaled once rpmsg_probe() has completed successfully.
  * @mcdi:		The mcdi handle.
@@ -168,7 +167,6 @@ struct mc_priv {
 	u32 regs[REG_MAX];
 	u32 adec[ADEC_MAX];
 	struct mem_ctl_info *mci[NUM_CONTROLLERS];
-	struct rpmsg_endpoint *ept;
 	struct mutex ept_lock; /* Protects endpoint */
 	struct completion rpmsg_ready;
 	struct cdx_mcdi *mcdi;
@@ -671,7 +669,7 @@ static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
 static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		    int len, void *priv, u32 src)
 {
-	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
+	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 	const guid_t *sec_type = &guid_null;
 	u32 length, offset, error_id;
 	u32 *result = (u32 *)data;
@@ -810,24 +808,11 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 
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
-
-	pg->ept = rpmsg_create_ept(rpdev, rpmsg_cb, NULL, chinfo);
-	if (!pg->ept)
-		return dev_err_probe(&rpdev->dev, -ENXIO, "Failed to create ept for channel %s\n",
-				     chinfo.name);
+	struct mc_priv *pg = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 
 	scoped_guard(mutex, &pg->ept_lock) {
-		pg->mcdi->ept = pg->ept;
+		pg->mcdi->ept = rpdev->ept;
 	}
-	dev_set_drvdata(&rpdev->dev, pg);
 
 	complete_all(&pg->rpmsg_ready);
 
@@ -836,11 +821,9 @@ static int rpmsg_probe(struct rpmsg_device *rpdev)
 
 static void rpmsg_remove(struct rpmsg_device *rpdev)
 {
-	struct mc_priv *mc_priv = dev_get_drvdata(&rpdev->dev);
+	struct mc_priv *mc_priv = (struct mc_priv *)amd_rpmsg_id_table[0].driver_data;
 
 	scoped_guard(mutex, &mc_priv->ept_lock) {
-		rpmsg_destroy_ept(mc_priv->ept);
-		dev_set_drvdata(&rpdev->dev, NULL);
 		mc_priv->mcdi->ept = NULL;
 	}
 }
-- 
2.43.0

