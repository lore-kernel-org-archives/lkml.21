Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796991012;
	b=OIWEJv6CdQq7HatitRIa2FA0+8aFXHr1L6f+YSyysBQshTbqf0t96nJ/HSZQLZfEh/iP
	 aehQlZWfPYNFdYkI62Mu689MN0eQODeEZ+b69m8uuy5xX8LUYBAmV3522ntDT4JtSPEdh
	 PG3Bx1OIVyYrt41cFw2Poi4lwZw/s3dtKWkdlxnYKA+F5jlvUt5lxPOCjDMWDAzPhUSr5
	 9+4TdXkO1Pc3ohwH6egq6wlWbe9X6c6si6vCwnBOOQz/5ru3+BctUhd5Qgfgg0r2w2qrE
	 9vgAFK4hjdIMutZ8DWWau18Arp4UAaHcWCQ+0zxWB3ipyZdnpLzGVM2vSqSxutd1tzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991012;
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
	bh=GUar2yR5+Us4Jq4G3BwhJfH99tSKVjmRlpN7h8A28jk=;
	b=DijS7ZyFgwhclXwcmljHI+Qq1vIQnVkJ6YCeNgLSoXC8T8VSCPHQVTUTClg0xsQLHUoy
	 HrlcbZah4atNDwN3mQEwRoQEExgXDajo5exYHbL8yPGVQN7kmxtrBRLwZBEeH7M6CDQ4E
	 bmyWIQoCcewuwOLh+2O4uldr3NQD5hQPXIYu5iX64BRpM+qsY2/DfZEOjBdsoAMx47s9g
	 fyPzhp/Tu4fBCzZpfX3U9KysFJSQyfRgg5PGQJBXlg9jOosO0lhLBhxJgw615mZeyjmWV
	 eWGzRQ1EMFY9hV7GXI1KC/FcUxtDM48M8kV3LrQEdIVM6qJ8wegnVlssPc2RCXwIQ0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1ilwvkEi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010027.outbound.protection.outlook.com [52.101.46.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FC2606A33B;
	Fri, 11 Dec 2026 12:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82FC2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=1ilwvkEi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YPWMIXYd41O3TfAZ+t/JnA+xUWuTxKdIAcoNsLDAYKUnHuWl99J+FT5kHZv8XpMGpjkwoOUXOh4EZtwT5cyyicJHLvlzbbOFPXVgKMr2cdTfjWXDk7oWFXr2hvuXpBC1yWn+PVRkYZWZilti4OOxM8KNoV26eER0wc6FmC6mrHCIV7BFj8cvz/NVLl/RTYlPAc8mU+F07BJoXJueOqroioeIRv+4F/MQb8wuSvjA+vyXB/Y2zLl+BEDadMb/+499mD7yM9vEC3ZrTaJB1RU+GeG0iBCU6kCtoWafRhC4hzuD94ucN4s8a7wD7OL6vQnIoeUu2mjjw8l6xTa/v8CV0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GUar2yR5+Us4Jq4G3BwhJfH99tSKVjmRlpN7h8A28jk=;
 b=Y/sVkyCqEKvrYEH7ZCJj1NbDwhaHRYh2a/Xm5KxjDd/NxgllQJpz+CWXaVLkVg0/3DkA6SjH/ITm9KoHrqv8cKfnXsalzu8xQ0PP5sOwFmpzV/pQbiGYUq5AMz3JMPUdYkViKO6z5ICHX0CWK8KJdF+dlZJw8FK8twrfrwzxakZSaxRLvEwlVykdfEoyWhlTxLyxzuFwFVfZtSvPH4MXbUDK8bk56/+saeOZsrKFFZ7+fDO62oOEfJxS1GSxUDXGDOisJxdRvlxQc2x282fibjd8yIei63/twCl5GK7i3HOwU1iArSTYTtgjxvlQztTp7XH5yYWPrfqOjeYgnZYxXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GUar2yR5+Us4Jq4G3BwhJfH99tSKVjmRlpN7h8A28jk=;
 b=1ilwvkEiR1A1oiQnSwqGf6B35NILOXix9qruPszNAOXO1G1kGb21vC2DDjsf3qjvvbg/PoVynSQ607+hCCRCpyyG6mP8rq90XxeofvEHZkGwaTSCABSSaMD6uSMv2ntGy7tRMhqeV2t6iAeRq5PLEiIoEfPCcAJ1aHaH61UmoXo=
Received: from BL1PR13CA0012.namprd13.prod.outlook.com (2603:10b6:208:256::17)
 by DS0PR12MB7535.namprd12.prod.outlook.com (2603:10b6:8:13a::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 12:10:07 +0000
Received: from MN7PEPF0000014D.namprd04.prod.outlook.com
 (2603:10b6:208:256:cafe::6c) by BL1PR13CA0012.outlook.office365.com
 (2603:10b6:208:256::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.5 via Frontend Transport; Fri, 11
 Dec 2026 12:10:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MN7PEPF0000014D.mail.protection.outlook.com (10.167.254.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 11 Dec 2026 12:10:07 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:53 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 11 Dec
 2026 06:09:52 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 11 Dec 2026 06:09:50 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<michal.simek@amd.com>, Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>, Borislav Petkov
	<bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>
Subject: [PATCH v5 4/7] EDAC/versalnet: Add bounds validation in rpmsg_cb()
Date: Fri, 11 Dec 2026 17:38:10 +0530
Message-ID: <20261211120936.1762656-5-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MN7PEPF0000014D:EE_|DS0PR12MB7535:EE_
X-MS-Office365-Filtering-Correlation-Id: e69d73f0-1687-4f71-ab2e-08df577fb26b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|23010399003|376014|56012099006|11063799006|22082099003|18002099003|261026121527099003|10067099003|261028144727099003|261022105027099003|261022113327099003|261021135927099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261009223027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	UvJCoj+RgquL32LKymNLESFz9IGuus4ZPubCt5UjqlhfJb0y015bFz39aCsvKQ4ocHR91wYlH/Jx8/DICHUnlt5ea0jTjtUrIskhBQcWYzkND+FqgaIaEdpFOTIUh7/FLsEREDiFG5EJFvyxVWU9mNM5KIabTrpRsaxLeXi4xVulU7/lHaxSlSPxbN8CXY5r17hgI/KW2pAgOt0XT4ZP4jjYN+ZstZ6ABElIOJMh/rfrQjFLlOpb92geF+OgE8rsRHFzB3i0R+++lUhB0IO+1Uviur1+LxRNroThu10H03z4NiYultwFWl2SGX5McwX1mmsuO3nUJUd3Ee/B7hSdz6N7GqolT9v/OEkAG95CZyBTujMKwH+yl2oswoYnGngjj+4EO9uai3jg/v8/1ncBFgGdFIEBMS8+wSdwHKSvLVAurakISlfx31O5dtgYKBu8FPXri+g1CnYNz025OMPvCMZY4BcVR5h4ukVG8mJJu7cjKFaZ8PGpOUtL80A6ttNWffu0PvBWpYHhNeqF3gPcEj2wJfmpZIaHCxoezsczM3raTRTJ+jS8LCFtD80aWsj02LEhY7ELCxSIN6Vo+GlFsqKnnkt3SA4c/+HF6tgoFmEKrvZ5OLGH4ll6UIZvnWKV08aOnOaDuYGqqNL1mhKWpT+MQsBqE6mWI5BOKOIf1bpA7+KsVXOsWQ90EP7W/oAnWyHUH93GLSgZn5O4tvIimw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(22082099003)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021135927099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261009223027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Pa6NL0TOT6WWpDGajdpx/wtgl9jshx2NuHH3uf5o47YU/jXshRsIKoO64zORuz5e74E4wKYF6r505ovnpBqZA5pHbw4ic6R9VL7+pIdTKmNpRgG9Q8hy0LtuvpA8RoiVenRKiS8x5VudQ87LnT99wn3hKNWsdXS1ZZFeAQrygoA/dWuAKGhM+B4Hs6LSGgdH3fggO2ToJavVONadMY/coVIm1YgglX0a0z0yfSyzmfk16emsmdNzI6xVDooL4wmar3oGl7kwpvTLnGkHzKfqASjjAq8oI8V3MMGEgEr645pInAG90SbCsFQzhaUEh3hH/JmIcSXJPvK+knZlLDq3DXt2bG1UiNMZNJjpc0lT9FZwkU/L5JaoeSF9s8d7YAdgmJlXKvXOeOMV7HE8TitxOXoR5kLeZEIne115BS+KfIivRiVJu6bHRw3uyckHPDzV
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:10:07.5428
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e69d73f0-1687-4f71-ab2e-08df577fb26b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN7PEPF0000014D.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7535

Add bounds checks on the firmware-supplied offset, length and
total length before rpmsg_cb() uses them to index mc_priv->regs[]. It also
requires the offset to match the data accumulated so far in a split
message, and discards the whole message when validation fails.

Reject messages shorter than the fixed-size header fields
(ERROR_LEVEL, ERROR_ID, TOTAL_ERR_LENGTH, MSG_ERR_OFFSET,
MSG_ERR_LENGTH) before any of them are read.

Reject messages shorter than cdx_dword size and check for the
minimum size for DDR errors.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v5:
Adapt to the variable change to dtype from dt
return 0 on rpmsg_cb errors
Add a typecast for the len check

Changes in v4:
Reorder to 4/7.
Check the received length against the RPMsg buffer (header and payload).
Check offset + length against total.
Treat offset 0 as the start of a new message and reset part_len, so
one lost fragment does not cause the next valid message to be dropped.
Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.

Changes in v3:
If it is a split message then discard both the messages

Changes in v2:
Sashiko comment
"This is a pre-existing issue, but are offset and length validated before
being used as indices?"

 drivers/edac/versalnet_edac.c | 60 +++++++++++++++++++++++++++++++++--
 1 file changed, 58 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 19a7163e6eba..f39fdbfbd720 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -64,6 +64,8 @@
 #define NUM_CONTROLLERS			8
 #define REGS_PER_CONTROLLER		19
 #define ADEC_NUM			19
+#define MC5_ERR_ID_CE			18
+#define MC5_ERR_ID_UE			19
 #define BUFFER_SZ			80
 
 #define XDDR5_BUS_WIDTH_64		0
@@ -600,6 +602,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
 						 0xb8, 0xb4, 0x45, 0x56, 0x2e,
 						 0x8c, 0x5b, 0xec);
 
+static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
+			 const u32 *result, int len)
+{
+	u32 total, length, offset, error_id, expected;
+
+	if (len < ERROR_DATA * sizeof(u32)) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Rejecting message shorter than header: %d bytes\n",
+				     len);
+		return false;
+	}
+
+	total    = result[TOTAL_ERR_LENGTH];
+	length   = result[MSG_ERR_LENGTH];
+	offset   = result[MSG_ERR_OFFSET];
+	error_id = result[ERROR_ID];
+
+	if (!offset)
+		mc_priv->part_len = 0;
+
+	if (length > REG_MAX || offset > REG_MAX - length ||
+	    offset + length > total || total > REG_MAX ||
+	    offset != mc_priv->part_len ||
+	    len < (ERROR_DATA + length) * sizeof(u32)) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Rejecting message: offset %u length %u total %u len %d\n",
+				     offset, length, total, len);
+		return false;
+	}
+
+	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
+		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
+		if (total < expected) {
+			dev_warn_ratelimited(&rpdev->dev,
+					     "Rejecting short report for error ID %u: %u registers, expected %u\n",
+					     error_id, total, expected);
+			return false;
+		}
+	}
+
+	return true;
+}
+
 static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		    int len, void *priv, u32 src)
 {
@@ -618,11 +663,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
+	if (len < (int)sizeof(struct cdx_dword)) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Message too short (%d bytes)\n", len);
+		return 0;
+	}
+
 	if (*(u8 *)data == MCDI_RESPONSE) {
 		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
 		return 0;
 	}
 
+	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
+		mc_priv->part_len = 0;
+		return 0;
+	}
+
 	sec_sev = result[ERROR_LEVEL];
 	error_id = result[ERROR_ID];
 	length = result[MSG_ERR_LENGTH];
@@ -663,7 +719,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	case 16:	err_str = "HNICX Correctable error"; break;
 	case 17:	err_str = "HNICX Non-Correctable error"; break;
 
-	case 18:
+	case MC5_ERR_ID_CE:
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
@@ -674,7 +730,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 			}
 		}
 		return 0;
-	case 19:
+	case MC5_ERR_ID_UE:
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_UE;
-- 
2.43.0

