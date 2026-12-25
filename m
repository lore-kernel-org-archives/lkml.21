Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798181641;
	b=kaEdqFWGOsmvlcczPCOB2m0bwNyP5QGWOYBDmqQgTqC+2WAFJho8tWGQLlPrDfNf5l04
	 H7ZFy4Ut3ubZSDzSiVZLzYoBvzbOL+QcnSjjI6tXLHs2Oz67QEdmFUNJz8YMU4EwGz7G7
	 oSURaduWNPoUy5VPAkdH9Peg5WY2ienPMj9ZDSOL+AHiPQ0x+SYlv5UQVhcySg4Q8ws0I
	 Cigw6oPA4BCFV3WtSpbaEfcvaOoClotLgRzwIJWJBlN1RGPIPbt4ERZiMaiSSwJfaXkAI
	 YmuKfaCZJBBS0XFOXFCLY9M3RdakCScq/OTbTHMyphy1MB+7i/5CbMa+ZVzCA3uuK5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798181641;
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
	bh=V+ezjwiG1MUomyeGDGagug3/TEGGEHurFNCo1uXZKqw=;
	b=YmMDACmJ8FR/Q/QohfKvheSOPii4K1xwSwGd+0FkGykXixpnv/+H/EHMJKn5AyjqyxHJ
	 lKaMD0B3CHlqBdUosMFlZURH9ZhFV2u/foyJ6Ng3KBDVYObZjV0+D79+QNaKztxkcLbM+
	 5Kg7RWFy7WnWqdUHKzSMj+nl7WBuHm0mycu4VuAsGRF44HHTNIFSYCWbiBSpon28RLk+6
	 /pIOV+eJP5UQLG1PGFA8MdrY6obt9sWQ9eQAH0N9JjhExHc9hPfHrAHnshob8Mk/Wocd5
	 KCmnFaQQnrqN6sC/CILi2JtJfQlyPJuDoZpz4iyUZuc/sLmsvw5Hro/CtSMbIpRrz8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kb8Gnhxk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.41
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011041.outbound.protection.outlook.com [52.101.52.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15364606A33F;
	Fri, 25 Dec 2026 06:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15364606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kb8Gnhxk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hucN9lD734UCp4erVqS9EVJwrlYIOF9PpKIi7JCH6QK71EZhTy2gTngSB4KhndYit2pDGqigeumszKxpsY8SHXaQIj++pJsz7PKeUSg7vvSA+N5im0YkKtVl9vTnhvTflZY/BoF2wvH6fIq7tywGNYN5qFR7YoVt8oYtjiWSWSertfZCRDU5Ch8Fs1lVmsmuV38vuWtl3PMO/BirUDsK4CLEL+TRTssIN+Avt/HDg7PTMAbI2oz3h+YTe1aNgzp7sSUq9PT07RhK0LnSEAoYnJqLf2Zyy6cNrszoNDdd8+YovdFapMcBkt8+eL7zuEgNt4sexEScKXjcZ7xy/RkTvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V+ezjwiG1MUomyeGDGagug3/TEGGEHurFNCo1uXZKqw=;
 b=OfTidwgVt2zcJyck3jNk2uIvKxY+n9tud8uloYM/pIKIMiSWwBMNFfvhRp5s/qa4Eqby1hzdxXUTS/72gh4PBEugdPYhNKVeM0fA0z/iIppzCnRpUtFSxnr4NdCrrlNRAa97n/SZxfvEtIWqwDISWpbAU9rJp7P71QL9EQIvfZMnqi7OI5QTWmpEYyjjg8mEzzS7XPnKOzmc7CD3ZUMEmyYLsEBmDMzC9sCT4yGbMgMSh/S0slG7iG8BLfExYJ9H0DsZVDDEzj6DzpFj4MVAR9CNA/N4R8uRrR3+MZ/AtoQfMGgXegHWww9wcaLOsOefDNMvMfvHcDImKcpi7oR0yg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V+ezjwiG1MUomyeGDGagug3/TEGGEHurFNCo1uXZKqw=;
 b=kb8GnhxkyCGeMNXLn7Ano3gaq4th5KYKL/OM5ggkT/G2tTR0G/L5UhOnd/TSh5Yo/GRS62hKtosXCVILz7PmRrdv4spSHb6iHI1pGxAviwNh3jgoGc71LF04PLIAZObdOdMxGu/RNYfk1al/sZLcGoU1p7uzTZuPlO65MgxMCHk=
Received: from SJ0PR13CA0006.namprd13.prod.outlook.com (2603:10b6:a03:2c0::11)
 by LV9PR12MB9757.namprd12.prod.outlook.com (2603:10b6:408:2ed::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 06:53:58 +0000
Received: from MW1PEPF00018893.namprd03.prod.outlook.com
 (2603:10b6:a03:2c0:cafe::23) by SJ0PR13CA0006.outlook.office365.com
 (2603:10b6:a03:2c0::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.5 via Frontend Transport; Fri, 25
 Dec 2026 06:53:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 MW1PEPF00018893.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Fri, 25 Dec 2026 06:53:57 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 25 Dec
 2026 00:53:56 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Fri, 25 Dec 2026 00:53:53 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>
Subject: [PATCH v6 2/7] EDAC/versalnet: Add bounds validation in rpmsg_cb()
Date: Fri, 25 Dec 2026 12:23:34 +0530
Message-ID: <20261225065339.317471-3-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: MW1PEPF00018893:EE_|LV9PR12MB9757:EE_
X-MS-Office365-Filtering-Correlation-Id: bb2a7e86-f65d-48f2-65fc-08df6253d960
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261022113327099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261026121527099003|261021135927099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	Q7SX7AyXVNSHFoN3EXwNOelY11CAT5V3Xk7MzFYSfo9hXQCwMFsWgFt0TvCjJsIiFIMNvNOvQykGIuCnfdJ2UeRebFyY0ghIu/CoxyGTeCJEOCRXmq5AjlVVYeqL4kVHvEIM3DsPyMNhSPDxJ5/k0M1Emc8d+QTRZonVTKaQ4GrOKXau89VCOWJiD+YV6PjvCzp1TA16jtWfdH/69u77Hy/EsCa3FXBYlOwKriKbVqXvMuLCBEV14RQT6LICuOB7CWTxfDkI2j8kZPeRpXbqgn1M1SZ6X+lUfBLBOTH0CCn5sLNGpG/NVoALYjawEYd4e5E3bfOsevZ81GcbFamPHgaLse73wGLdaZ4xLOAKUT+DeJAAoBf/V/ymi0b8lT5ppgTu6ws6wLnBO+tzUe19bI19fP69H3pgZbKCsZXpFqwBhqHLrY5c2/7AfMWSZJz4jjUI1PjemYvA/0LY1qv0eELvlWGBEHSpw1bcxoq5mhAFjD9tTl181T1+38B2rX+tJFlFfrUFrMpTMdkXfEDaiawbt51x9uoaIKKnMXwXFzuVwQ2nNSX9WwBLy1+Dks34J+HHNBrcO81vSqgXvR7B5UxpaHIeR7h6vDwIDKbjrgEae3SQJOcM9eLr/LL5ioWTr7XGxAKwHZ45Ce+pY6NfEYjEpUCpSV7/0jkDLiBVyU/2l3hFRpxzqQjyUI9tcxXlQXhnIALyBnlx400Dsci1+A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021135927099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	d408ysAitCO8yURCK19ncBjoexwBOmH1pKECbVhPZ2X5TFyI1/KpaIYceu4FOhOMLcqIoLGQbuTywQ8o437pPmnNaDQ1JwHUhjdYGYYlUgUwRPOEzSXkNpJYNOLTmoYyH1aFElpynXz1Kk4APVg1sXO/u6cWy6U6AU9PrlaMeSV/BUiljRHw1Kp544bupZcScZjKbEp6lGMy9kiK1ee+01p8LMo3ytmi/jfnsg5aJNkR7kavrMLepijxSuexaPYnj2E/iqmcuW24mIZiDsncwTC9QLtL0YNf587M6UAFLulW0SyKSilMWEI8it+S7Nl3AjHPghtRwKZOEjZpIfbwTcVTsUJSnXHCkOxY3eJ/kRJEBnCakqk7AI5xOYhl1kpUDMaUz+SGzCpMi+RNNHT1zY1O/5N3kdPNoB3TQ0RhbgLumICO8wZ3Fco/rHbLDj5/
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 06:53:57.7330
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb2a7e86-f65d-48f2-65fc-08df6253d960
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018893.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9757

Add bounds checks on the firmware-supplied offset, length and
total length before rpmsg_cb() uses them to index mc_priv->regs[]. It also
requires the offset to match the data accumulated so far in a split
message, and discards the whole message when validation fails.

Reject messages shorter than the fixed-size header fields
(ERROR_LEVEL, ERROR_ID, TOTAL_ERR_LENGTH, MSG_ERR_OFFSET,
MSG_ERR_LENGTH) before any of them are read.

Reject messages shorter than cdx_dword size and check for the
minimum size for DDR errors.

Cc: stable@vger.kernel.org
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v6:
Add reviewed by tag
reordered from 4/7 to keep the fixes early in the series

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
index 9b1e1b38c032..a97ad789b1ef 100644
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
@@ -587,6 +589,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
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
@@ -599,11 +644,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	const char *err_str;
 	u32 *adec_data;
 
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
@@ -644,7 +700,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	case 16:	err_str = "HNICX Correctable error"; break;
 	case 17:	err_str = "HNICX Non-Correctable error"; break;
 
-	case 18:
+	case MC5_ERR_ID_CE:
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
@@ -655,7 +711,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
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

