Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181655;
	b=NXDG/cdV9t5ljX6FOh9tlkczQkZNjrR9e1qkrdQPtJd5NmrmxOhAvB3yvUcLWlqeT0I3
	 MWhVjkUMLXUC8/2U5vXSeeLhBUXbDz58hESmszDTE5+wWEgkB7zgwzYOwP0BL0VMnouuz
	 7cccYOCHFKTnuSQuGZ8+UHHP1JI1eVZi4fkYyGruxqZq07wdqOw7Lr1SuKciQ5euNjQ9C
	 5CIfHYt9eshebFujc382cVOj8B/Nzp0vIwL2QNqlOT2ZEMCVxrtBOFm4uWdaip+CDm8c8
	 exSFZmZiSdFlGitq1/QjRDJ+ZiidzOeK64rXZZ+LiSn8KRGQ1ji+gfiAzs4dG+2sW/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181655;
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
	bh=VABdJiB2kMmpdKA50UtulesdpxlDpdKB4e3ik0DjgrQ=;
	b=kwhXrrCtmcZScdoht5LOhyYVOxw03xAOARWbt3Nh6P+Jz1aDnUX86K/O0av2cAtii0m+
	 tE7Lb4+G7Bb56EfD4fI63c49TPyiwc5Vd3jQDwl2+wR++WVwfKJnFcuXqhBE8Gtdv2xxs
	 HUvGcw+EIRhDmM1guOIg36nghjKiQtJmvbYG7TPoNRxOMtgA+yz7ganT2lHzAtkN7u06s
	 1LrquS4OwufkjlyTZYf2jcsID/B7tlu+FMogr8OXZ9t6by7NmwIAsH6tHD9CnwfCiCeFw
	 qXQNxho6ZcX6SotZie41GYa/aC8eZ8qMBIchFB0j58q2rfmpkj+dvo3fkPELPBH9pNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BURUVDeq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.37
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012037.outbound.protection.outlook.com [52.101.43.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC27A606A32C;
	Fri, 25 Dec 2026 06:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC27A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BURUVDeq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e8S5WqyxZ9cTf0NE0JTdTUEPcOZpE4BLxfGKtu2UoKV0JBnMV87rJZ47l+4jrjmwZSyHVLKfsZN4DhBNdo+LzvG67iCAX5TvjARro9xNe0JaPtdRqEVyFBJgvO/TUAFXiRmEBfKkZPYasoqX34EI4IZu3oZy31HCM76Px5dr9GnXzvrccOUxyycBSWjadMmzxZ5gstUwomUdyUHPx1OxZA/vIMpahWWTfvBgGC0/zPfAoga5Hodq9GE2on7p9D67mn3zuGoHLavt1drFiQsCzOflt8C06yePaQY9N4K2vYhJMt+dpgDA3vef3J4vmnaEHUudRWhTezNF8TVMcoqQng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VABdJiB2kMmpdKA50UtulesdpxlDpdKB4e3ik0DjgrQ=;
 b=IFV/vvycvfL/eaaOMEPK3gBnqH6AXSXw7UeQRbtTaJhxhRx6IBGmFmv0uzLSSKz226ySdG9A1Eq3fN5rIfAMphPHw19cSn9ql4AFUt2uX+dTlGm8y71MqKv2ZgYCGwDo0tzpFf8YbEv9mwsG3/ONIzs36KodycCJHrZOS70Qz1ql/XdkOQrjvqQH1Fe9z+E/xXBPPUoSQiCqkZjM4Qnh0cbyC/RwsiPWFj2VMQUwisYuWvvyen5I0oxEUuO6oZONmiLQgiTajwN1I07FGrgECvxTqPFNzk30V1H4XhlAu5qst9g1aP7Pk2CgzDxkotI4TtxzOuDrKP7wM9DabtE/NA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VABdJiB2kMmpdKA50UtulesdpxlDpdKB4e3ik0DjgrQ=;
 b=BURUVDeqfWn50P7S2HwN4ZFEJi/qWIqq9XhTgqME4qHW+i6jM6RAxo4hWQHTLqY7NlU0pcXNPnKk5+xCd1owwiPFHRF3kUVPpkOi5thf3GPLVtZay0ykMrhwZQAM2ST+L5VzJod0e/YM6Wz3Irb20g/i456F2wtflfoS98HYtDg=
Received: from BYAPR07CA0058.namprd07.prod.outlook.com (2603:10b6:a03:12b::44)
 by CH2PR12MB4117.namprd12.prod.outlook.com (2603:10b6:610:ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 06:54:11 +0000
Received: from MW1PEPF00018890.namprd03.prod.outlook.com
 (2603:10b6:a03:12b:cafe::78) by BYAPR07CA0058.outlook.office365.com
 (2603:10b6:a03:12b::44) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 06:54:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018890.mail.protection.outlook.com (10.167.249.167) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:54:11 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:54:08 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 22:54:07 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:54:04 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 5/7] EDAC/versalnet: Make get_ddr_config() return errors
Date: Fri, 25 Dec 2026 12:23:37 +0530
Message-ID: <20261225065339.317471-6-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018890:EE_|CH2PR12MB4117:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ddfbf29-b8b6-4307-abb6-08df6253e14c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|261223233116899003|376014|82310400026|23010399003|22082099003|18002099003|261028144727099003|10067099003|261021135927099003|261022075727099003|261021133027099003|261022105027099003|261102123227099003|261021121427099003|261026140227099003|261022115727099003|261026130827099003|261026135527099003|261022113327099003|261026121527099003|261021123027099003|261021130227099003|6133799003|261009223027099003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	RmK2VlTzd9vywVRFX4z7mo/ybKsgdb5lW2T9qEBcBXHYsUjvA+YKg1RpH3rQMFZAk+siuomIBE8s1Fn9zdtlWVK1xVE6wRhffqJA7smqpYQRHIR6p4L4UTlz3oZ8PxEIPUJW1L68rJQm+30A1BiJWNqwdrVIM/oPfVa6ALW7wa+yYO3Z4XwiKejeVMRocY26B65lJ3vqJ1UcsjU/XpUnap2Y4H6fDk9lgO90Dzv7HsCb2JYhk6DYbT9AOmeUIlJhidIBFQsuWcqbUyc0nKaBAogOcPNESoZ5gM1FEr9NnmAJIjCRyr1okwEkD2nHPpcbi1451e1tsxStmPy736/mkC+OzEkvHF4dNN/1QfQtiNHVNRy7vHSsbH6LuADWT2tLiB6Ip/l7YuhsshcOg2WQJF/AM2ERCIapHuHfs4wOQd+g/TxOGjXRe6/K5B8QJDztonK4JgiIHkZXZZK5YfzZTlhyVYUZMxahddFw6Cy+Yz1sXiUPEuerxQ0iJadOO9Pq2lGDGWkRPcRKHHcTPoU3B2Cn+paxFyK9Suz8pqf2Nco1gqkbKszlDiuXHbDFdTPbavrt0oUzQxuNpBvsOaV8lqjBoY4Q7ANfdds6mN/ISpHQcFdRtnnIliBLJc9/aVeLtwCXQGZ0et41bYQGm/fW+j1dGSeGj/uH5BfX4Cc6yQy8ty++PNsrkfzc0OX6U4GiSbbLctfqMyFfXaKe/xm4jQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(261223233116899003)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021135927099003)(261022075727099003)(261021133027099003)(261022105027099003)(261102123227099003)(261021121427099003)(261026140227099003)(261022115727099003)(261026130827099003)(261026135527099003)(261022113327099003)(261026121527099003)(261021123027099003)(261021130227099003)(6133799003)(261009223027099003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3xtpNhbIyd8Yg+X25/OvwXNV48hEfAR1NPdp7td6a30LwkrDwCvAJ75hAs8qRWw0wNAUMZ469O42bkbv/T13s6QeT+sjrlWktqvfiqPIqaIGK66QBM7cEuKHi7Dv+hcQKDomSJdss4LKQMVMCE29S+LVO30CwEf5VlwsLKT/NVwcDu+QOqUb0Qvdl4WzF22TSkK8X78HjlXYaZuo0qkuBnS3DLD+h5CaG1CHMZl3HG+9uZV1wjlouZzEmXqq1ZRiJG240j/NuuYlg4b+YR9x0jd+gXGq5xdSzibkXbfuRNB2b+c63JSjyTHS9o7rot+V0sK5bZI4Vb/8Z8304ZwsHYwM2YTAsngb2TlsnFUvtoNbbQmkup3REtNFPkvgcOGpEc/TuCQi6PhTXCwPID48vP4xcAFbWbnLSbYQvT/i9R+oSXtZ3Hxfk4vxe1Jpeg5S
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:54:11.0268
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ddfbf29-b8b6-4307-abb6-08df6253e14c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018890.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4117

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

Changes in v6:
Add reviewed by tag
reorder patch

Changes in v5:
Fix the error path for the when the get_ddr_config fails
Update the setup_mcdi instead of the probe
Update commit message

Changes in v4:
Reordered from 5/7 to 3/7

Changes in v3:
use sizeof outbuf

Changes in v2:
New patch added to bailout if the cdx_mcdi_rpc fails.

 drivers/edac/versalnet_edac.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index b296c692c02b..301cf82909e6 100644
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
@@ -1026,7 +1032,11 @@ static int mc_probe(struct platform_device *pdev)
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
2.43.0

