Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530230;
	b=nDWnjpL951l/Mf7eb/Tis3dmnoH+2QQKXRr1bremyCpYrUq44LT7eF6+hcqloFgsGVg+
	 irx+M47ZAgTFsNsLehKdRD+dk+nVvy5RZo4wqBqBvYX0yZBON0TnGfM5aQoI2biC7MZEh
	 oTPZbdgYCLPqunxpb0qD9n+8QufrNCGDwMMLa40GdUnrY7wLLtN9DW3eHta6axaJ7HmbD
	 8RRlHTXwaOyucevR/nO8ns9UTXhla8wzKTJTXNwa1O2qrk26JmzEjDq+ZnX7vG4z+EEwq
	 iOXPurY/ksIAjXn+xH+invrlfN0I9TUDoBJSwNRTsz2YKximGWcpA8A5odYmtHbKUGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530230;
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
	bh=jANdQEx7nJgvML7O54Wb6+Sk6vKpamvF3NWMppmToH0=;
	b=mIm4m0A6EFlWg1V7wiPYuUnc+e+3hBvqnKh91/eBngc0ScSxFVtID0Lp3Uo7wyDpcCrF
	 kbD7NUFt1BljzRlScmC2AksELy4bI1t4teFI92Q/iwF0iZnZFlIj4eHg8RkUzGN+Ni0OS
	 AL84wL8JGUnMD7jpI7TeByilYKGt2h7aH38EKTwv8Ebh1XOPJcSnX6CHGbeCgpzw+0Z0k
	 OF5dWE2ZWF5W7S72OrHxOoXtLbzSyXn0q7IYOcH+BOGXEKBuIchnuRqZZHevjxknA9VQj
	 6DjQWzUHAAV44JH4J73jcqVd7G4uFopYyg0Jnwg6yyOrcnZauck7WbNPdpGMaEWGP7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tdlzr2FB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.68
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011068.outbound.protection.outlook.com [52.101.52.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A115606A683;
	Tue, 29 Dec 2026 07:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A115606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tdlzr2FB
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ssreCOs8nwY3yqzT9Va5U87BzwlQhnM6u+/rWWu8rKxYpgE7WuBpnMwxQYTopdJPPxjBFSt4zoz35q1PHfMmHbLMSqhQMnO/0YGVxX2W8Chh2LHBFbV7K7vtn/ddYMyoqnO+teLeU4/UxpSTCq9SgjgKM3gck3rMUIFrcQ9cn9zUQ9JGoeTy0dzVTeqSk7I5NmHpSLD87pbqoKPLmhyICpA3Wy79D4gEFllv0AIpjfdfR9aK8m8rPHe0TUEy6bpvj4tIVnSg7wn0DGXy8OkWC4T/0Y+3RMqproRHJJCDS/n6OW/b3wGhBs19dBfGUinDdOymN5vx72KkoGVT3BXJTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jANdQEx7nJgvML7O54Wb6+Sk6vKpamvF3NWMppmToH0=;
 b=MlnkIr+qj0ud8hi8RHp9WQNIMWmvMoX9O048OKOKKY0n3GFdsOi/0bnge0D7uNVTQLk+6oMJsIazkKq1IjZGg+ktCedIO6CiA+zhFCiWPNTnAngF6JSTO1Cw6ET/M6bA6Zsecq0PaknhCx/rCaC49s3G95j+VfjdPvhrzL98BqdKYux44t40DzgxodtQHA+rE4fpzVtyFdVMVbN0rN0C1uoTC15DECQjSUgec/t9Kv7NDntfG2vS9/R1wrpfFNgry+OJkPh4a3tDL8OKYa4JnQm1sGxiOJAvsPxgbCjroU9NmIPlGX31Gqmzh207/jGo+bFM2hEikY5paYVVd7ds5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jANdQEx7nJgvML7O54Wb6+Sk6vKpamvF3NWMppmToH0=;
 b=tdlzr2FBq6Ue2BY6MqfeQGuahs//QM8nRsUf0FoFjv5AW9daOZFt5vuCbujNyA4Bl34gWGg0XexDyT84m0/69w2Fd9zHK9Kvmkbaw9VEFLdP1de0/6FsvYYGYyrD0fPZlHeOsMz9sOFWouLXxLsv6eod01Pqr9eRZGuQjZ5BCm4=
Received: from CH0PR03CA0346.namprd03.prod.outlook.com (2603:10b6:610:11a::32)
 by MW4PR12MB7383.namprd12.prod.outlook.com (2603:10b6:303:219::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 07:43:46 +0000
Received: from DS4PEPF000001C0.namprd21.prod.outlook.com
 (2603:10b6:610:11a:cafe::19) by CH0PR03CA0346.outlook.office365.com
 (2603:10b6:610:11a::32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7 via Frontend
 Transport; Tue, 29 Dec 2026 07:43:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 DS4PEPF000001C0.mail.protection.outlook.com (10.167.23.166) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:46 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:45 -0600
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:42 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 4/6] EDAC/versalnet: Make get_ddr_config() return errors
Date: Tue, 29 Dec 2026 13:12:45 +0530
Message-ID: <20261229074327.1526185-5-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS4PEPF000001C0:EE_|MW4PR12MB7383:EE_
X-MS-Office365-Filtering-Correlation-Id: a22800de-4ba1-45a7-b7bf-08df657f7864
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|82310400026|36860700016|23010399003|1800799024|11063799006|5023799004|56012099006|261009223027099003|6133799003|18002099003|22082099003|261022075727099003|261022113327099003|261022115727099003|261022105027099003|261102123227099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261021135927099003|261021130227099003|261021121427099003|261021133027099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XGhFq12JyZay3fNvlqav44sx6zj3SZwJLdaU9LM9q1X+Urrw0BYZLrT4Sowb+dZVD/TiaFxc5l355ZxGL8GWlzTEm/YW4I3sscRxLVcN4i9pfiZNOert5eMKZLc/h2hHr2agAyWahkWjvQNClSliElyaGB/1kBcT/wdeZ0bnQzzLDDbk+4XK+l6vHRxJRv3I2Zy9iI7oJ4C7NpaMQIYmD8VcwZRCWoW0Y+1hNDzOoIHju2GprKLIH10t1vncGDMRa0NgP3DD6DDva7qeQ5jnmDFZLmglmSzvMTNg0/2cnJU554ZbqCnc78vIJOQwH1/4czZBepzSjjYbTjLuzmVXxfxhPPaQN7ip4epKKNIsQCzTm73FLAsCM0WBi4i3v72rPYyti19DGwvT0lmSlEQFOLEHZ5C0BlKYmrnuQFi2jYNrPEK3JTdm6Ty7v2Tt43F9in+oB8bTrY3eXY4lY4if58lKNfcM/YPMSGoLDl7zrIffx6flSxjVbZ/Dim79499XjM39oOZ15dBh2SNW7tWDtigqlp6zbf6QL84DKwSC4jEcohzBuSJz8EPGmdau2ScN8kyFJjte62+YxIKNlTCQl53WLJYxkGO1b/R1D8aaiIU9vhWH7aor8EZ6eakq+1JCg1QtkaDS9Z8Uew6p8MOkvtADPL13zXEHTqUJ+tCmJQO7hSIOB0l4TRYXpqf6DR6La9s//9g//Z0/mPMhW3QQuw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(82310400026)(36860700016)(23010399003)(1800799024)(11063799006)(5023799004)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022075727099003)(261022113327099003)(261022115727099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261021135927099003)(261021130227099003)(261021121427099003)(261021133027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3bTpHQIHmFHhf4gex1vQ09efVistPXKRJomkfP9gSFxf52JJwOZzrYIYFMkAvVAYmUkDzCzX/r9yFyIegWri8cdGV0sBuX3ych7RuHXm/ISQhv/HvQHYGBdU9SJkCQRTsNYlI23kYBVZYKg9KLiKU2YLCyZjkFxEvr8jnVHGMLOjhjclsU/CvXfI6aX9Nx/XyrEuqeaT7Hh2+BYamqd7oLVkxBsh76ElyQE4w356xnKB1+tOU/0oNwKdccXCVosariqGrrG9h8yE/xxflbwLok/Q3/R+Qko/JrwDVwSCwWryvYbSY/6N5jY06yxVaE7nJJ8kXS/hLfSwUYe0QWvK2I4O3FyCzsaTqNwv3GVp8Usx+wQ33JGk8FSd3sz7CEnM9eZcJjhcQ10vc9xw1pdxhfvndYga1BqyjqmXhea70qUf0kSh3CJqzZRQe0aQISDe
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:46.3529
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a22800de-4ba1-45a7-b7bf-08df657f7864
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS4PEPF000001C0.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7383

get_ddr_config() invokes cdx_mcdi_rpc() but ignores its return value,
and proceeds even if the cdx_mcdi_rpc() returned errors. Also it
copies the data out of the response buffer without checking that
the firmware actually returned that much data.

Make get_ddr_config() return an error code on failures.

Now if the mcdi rpc fails the failure is propagated to the probe.

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v7:
Squashed one patch into another and
renumbered the remaining patches accordingly.

Changes in v6:
Add reviewed by tag
reorder patch to have the fixes early in series

Changes in v5:
Fix the error path for the when the get_ddr_config fails
Update the setup_mcdi instead of the probe

Changes in v4:
Reordered from 5/7 to 3/7

Changes in v3:
use sizeof outbuf

Changes in v2:
New patch added to bailout if the cdx_mcdi_rpc fails.

 drivers/edac/versalnet_edac.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 16d7e6081f45..e72f7a953be6 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -571,7 +571,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
 	.mcdi_request = mcdi_request,
 };
 
-static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
+static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 {
 	size_t outlen;
 	int ret;
@@ -583,9 +583,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
 
 	ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, sizeof(inbuf),
 			   outbuf, sizeof(outbuf), &outlen);
-	if (!ret)
-		memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
-		       (ADEC_NUM * 4));
+	if (ret)
+		return ret;
+
+	if (outlen < sizeof(outbuf))
+		return -EIO;
+
+	memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
+
+	return 0;
 }
 
 static int setup_mcdi(struct mc_priv *mc_priv)
@@ -1031,7 +1037,11 @@ static int mc_probe(struct platform_device *pdev)
 	priv->mcdi->r5_rproc = rp;
 
 	for (i = 0; i < NUM_CONTROLLERS; i++) {
-		get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
+		rc = get_ddr_config(i, &priv->adec[ADEC_NUM * i], priv->mcdi);
+		if (rc) {
+			dev_err(&pdev->dev, "Failed to get DDR configuration\n");
+			goto err_init;
+		}
 		dtype = get_dtype(priv, i);
 		if (dtype == DEV_UNKNOWN)
 			break;
-- 
2.44.4

