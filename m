Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798530223;
	b=AgKxO83C+1j+aPrRgctxhZGSmfUytCCdCaQ4oU0Wzkz9LiZ6iJc/oEK75y3DrJD8g6uy
	 1oiU9V7XQZgGOI6Balk5rvmYB4LIR9Sr/znrjlHTVlTWLWQgw2XeZElRJ8v1Twd0Hnufb
	 DIWTpSVnWOBIp1xLJ6/oqBz8kcaMkiHuA5rU28816c5NPmptDhyRbOyCnlGWhDjaAw/E/
	 qocy1TPrBfcXjsFhOMzdLwoCYORSJfSEGSwBaHqzrogVEmR/S75/7D/UPTFGH7RJw5xvd
	 LLZlNoi025LM90qPuXFJUC0YTgjwp4YdGN6sjhFdYWyhIEjU7zvbKANxXTfYbIhr6RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530223;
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
	bh=oIHKxqlYA2eHWL8DrGCuU+gz+fcKvPPtY7Rkt31qSnk=;
	b=IbvSZxJss46K7ZAQpqq/L2043ph3AXsXugTQosLsT1+lgK9oMgUeKbxph8NwVyWOgnaN
	 XUs9i9kyT+yMWmBtU6VYd7NCDa5iAt6XkHiKCV3QAgDxi3oJ8EcGBKxRs/FdOZ1/FdIQG
	 s2NbwdLZ85lY/AWWLDAvzNh3X9+ZK7Pai/IkzdclbtCRiB29RrfBGbzSbsUAd4USY8gpb
	 5G+fwcfe/um78soD4x7uwdhqdtzzKAKhmV/S5M6VvfnSWqdQGs4TgUw6IXVX6+wzKwfAS
	 hEOL5bCDpldyTacl/Cnk6EdqS0CqMTNZ9YV8rkqRKNVyDIGpIczH2l62LHk2gMhfpwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LxeEzXzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.8
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010008.outbound.protection.outlook.com [52.101.85.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6340E606A68A;
	Tue, 29 Dec 2026 07:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6340E606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LxeEzXzy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sCPTBczdJVbY//ZkH5c3e6njlghRcOec/omAmo+gyKo4cTeru1O4HXg99gTEj7pnS7Ogd3CLMeN0Bv8ulw2oG2iBv71gzJ3AVfeJsuQDAXAv5zjsjt8kxinix1SauqjT+fFP+ApzD6SHncIkDmy1IOL3frzaPimplNxEN7uQlJ6y2PDyT0qdOCP4ZZe2rcfzzZjMWxsLCUYV+vS7rH8sAh/qGjc/IvGtd9EiCcc2xmziK5nTvsDOdn3+Sv7aHiVcgYqNBYuGj3N7xdUuvH0YqqdGjS8rhX+U4YUzN0m2ZYIiqn5bnQp0/vanJlfYckIbNshjemNhMU9sRpJwlSIeQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oIHKxqlYA2eHWL8DrGCuU+gz+fcKvPPtY7Rkt31qSnk=;
 b=nHCKJnp1kmkX5GpmPxBxFV6dGxX+nDB/X2Px6fon5sn3WGx+N4YTrcP0aHRNQNdOSa8JVDNvOa2sTtbyo+zYyrXnV0fztn5v+Avl2q75FmJrai7cVKa0KQLJVRlOomryOkHfOEVGNrs7Td9kT1mDQZNbudDT91A+LpWhCOETgLK2DdJMP9OjNvxAul8x6PT0pZHhOE5ZysJx/nshfTm1X/thDQh94Sqo4ePDcXJAy8hG0Jtka3wHOY8TWxZGuLN+J1ma+oEzIybzQ84U7b0KgMQTo6HSgs/TMPrW7bx4OGFPdQxpG5ALTTSRToeYqgrh65XQfX8r6H9GJYXGJhYwMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oIHKxqlYA2eHWL8DrGCuU+gz+fcKvPPtY7Rkt31qSnk=;
 b=LxeEzXzyFRfXFqMgFjQRT8KQ6To+vTYM6he49mNIhaUpih/sqkc+DgEjVjJTHI2FNHffiq5mHBF7oMt7z/r3RNcfToKh6xLDeNCV2UbDNAWgtQDXtZ7m/02tZZayXRgvGdRvhL6pmeGN3R1fcGJUrMimKWlSMjXdBzqyHHPSp8o=
Received: from CH01EPF000C6C2C.namprd02.prod.outlook.com
 (2603:10b6:61f:fc00::b4c) by PH8PR12MB8431.namprd12.prod.outlook.com
 (2603:10b6:510:25a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 07:43:39 +0000
Received: from CH7PEPF00000015.namprd21.prod.outlook.com
 (2603:10b6:61f:fc00::3c4) by CH01EPF000C6C2C.outlook.office365.com
 (2603:10b6:61f:fc00::b4c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8 via Frontend
 Transport; Tue, 29 Dec 2026 07:43:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH7PEPF00000015.mail.protection.outlook.com (10.167.244.164) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.0 via Frontend Transport; Tue, 29 Dec 2026 07:43:39 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 29 Dec
 2026 01:43:39 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 28 Dec
 2026 23:43:38 -0800
Received: from xhdlc190484.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 29 Dec 2026 01:43:35 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <haydenrinn@microsoft.com>, <shubhrajyoti.datta@gmail.com>,
	<ptsm@linux.microsoft.com>, <srivatsa@csail.mit.edu>, <michal.simek@amd.com>,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <linux-kernel@vger.kernel.org>
Subject: [PATCH v7 2/6] EDAC/versalnet: Add bounds validation in rpmsg_cb()
Date: Tue, 29 Dec 2026 13:12:43 +0530
Message-ID: <20261229074327.1526185-3-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH7PEPF00000015:EE_|PH8PR12MB8431:EE_
X-MS-Office365-Filtering-Correlation-Id: da2759e3-65dc-4195-bcf8-08df657f7438
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|22082099003|18002099003|10067099003|261021135927099003|261022113327099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|261026121527099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	2jTZeg+WA07ziskJVAdyOvvH+r478azok/XjZpqJ1Z6/r3mymemkQm9PMe25fCzTfLfbHgFqE7fWF7QbmxZ+K6/U92XnREsNjNNPTGQeVYg3HH5MMqIcyuNDqZqoTTC/mavsvLw6QfxW+qdB/iyhpuNHQ17SYztw6fVYJ4soypl2yRv3QqxygxYPaqrrXbADe3J1d8NXYxLCSgVmRiZhJI23ZUh4wdGjy3qJFMxvehlhhBnX5Sr1eac9iknGiR+FSks+MPT3yhzD3/yreaNgoIXCvGjK8iBWQ4726HxdjXqe0u0nw4IWQK2w6+7LZOYvgMs801Q5AQtBWNeBwYkviFlY9f9NdyOykywyrmx56h7FUNfikdYEX1sOAKxpD7Mpali5XhKGsnJyMvSV0IGnVF/xWIlyxAmNI8j7HTkOE9AW6Vw4aWSdSIZ0q3KZPXeeuvWBpEaBz/UQX3vNCw1MC/CrlMJvURlco7vV4DPb+QU7xHZ92SkYoWwlmXg9zd5u/3uKDk/nB7CJeFS90sCdQR+Wn3P/yIiixhnq83UHyWT0nTTKqL4iZ2ku+ZyIJTbp6y28N6RNHhM3BMmDzXJMImCu3rY9pgAMM5oasp5Y+HBZZUJyOwgS0J8+Poi6XiEkCyODjMPbieVYHxswJ8OHMTprolP76JGmyCAYqce3ICLQL5jn6s+ezBog2hmUk+WGiw+0NV2mNwTcH9LMWO02PA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261021135927099003)(261022113327099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YUFY5Dk3AwktG/ReKxGpFZkMAiXuXr1Gkd/MG0guIu1D0yIiHSQ2GHmIa0GVD5ZAVVPVxzAy/nJTFZLGcA0TbigFzktzxjCZBoGmRXM8Lu6JllrsY8yecGS6h0IhI+6eorqJcbao014ynpS8a2qSzB9zPani67io8Pbop6+M5KTTIX61QoCPfBuqTc9T0mldgK3G/ZW/ePJSqVC1qpl/Gr9eQoxYEfPNT8FI2gvo5TB+8OD+XXskk0VugBN/tsRKsdA6sq6wxEcygdr+SwfDHxC70w6bBwMH1EfjLmuoWYEU+eqMXlKp7949X8ZuhNNcni4s5V13+iEGFRtRaoAPC5UYqG7MIscchRemj33ftvreCHkeLd7p3TgqhYZb9oV3P00bjpe9gvLlZPJy8qq9sHgC7uRIuAC1PWInNmFFCqqjZGUiuTxq13Y+nrNvj2/C
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 07:43:39.4481
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: da2759e3-65dc-4195-bcf8-08df657f7438
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH7PEPF00000015.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8431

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

(no changes since v6)

Changes in v6:
Add reviewed by tag
reordered from 4/7

Changes in v5:
Adapt to the variable change to dtype from dt
update the return type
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
2.44.4

