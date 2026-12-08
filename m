Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796734009;
	b=WvK3aEuNg/Z7pHZN+GfmANaq9DAf/aB67lLwuMlOqpDtdrlM4ZQfb7Oky/8GPduJ2/Ue
	 tKW9r+gMXU7MYKrGKnGNzoKdi0WLKNwJOStIMkJ2rD/LDt9BRwsA4b9ee3ew7nG1OUi77
	 RlsmrjFumM2FIl1pUcJFhQJjsQ9Dr96NZAR3TU2Cmec3gjYd4hQa1xBZmdqN1gAKhK81G
	 4cnqzcXYHmAvswhq86Ga5T7iNALiuGBES1Uy9Wugl29p+9yZ7/S9pTpMj+tjAl/D5HDTh
	 ZEYPWAppdmxjYf+b91uRfU6zQVwINnnhWF6J/yX1wGnj0nEgP+g/NQn5qEgFHyMi/KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734009;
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
	bh=zDgxsVjX5iHcjbPK1VYMKZlkP982KUUq1iAyGQAePHQ=;
	b=K6ruIenepSOJv6cwlIsRIZ7jYlpgH38mqjnkbWfVYY5e7ugAOdIHNs7F3I9al872DXw/
	 geA+AH+pJR3YdeDU2znu5qmuocdG17FRRevgvcCI8P5ksmpIzY8XIvoOkiUC1Vb99XfjJ
	 /IdOtVW6pQVdP/RqcutY5pXRfoqql9ZCobGiGPFguj8LaBL3UJ/h5RzEWYf4DlSENDqDA
	 XOif7v0xteOCmyv4Gsb/1wtalUJI5Uy6d1Rekk8k4kIlKVF4NswbSTHKnA6qT6uU9fF8m
	 1bLjcihjGAjRgpqL674uZNlfb2nCVVMiNJqtsYpoB85WIhdIVBxA+cMFYPH3aHotq+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=njNzV3DC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.25
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011025.outbound.protection.outlook.com [52.101.52.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA11606A6BF;
	Tue,  8 Dec 2026 12:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA11606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=njNzV3DC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yHLNiktnehNzQ8vqVuE8+L0h03SGLqO9uSG9pl7ve54KMN8g/dpUBjiWNx/Lbt1tN5TuRmI8ypEVs6KH1BAoqPRWJJsejxBeAikOnPCu35M65w2rt0X00sb+Xvv7D3yuQhfMUOgFBwuGPZsdJ5EBcuDeubtCMor7qPYYm9eOE0R0k+1fk8tVF33wrg1jwa7rK1tuCU3XQ7vgrdoE5VI1yS8NGbSTYOdUkwadwgkWi/AjmVZLDYQ8T9IG3Bkz740NUg8DbVvmc/yPr/cyebPqMi3mpixb9YcNC4EArJoC2lmbo1Nh0hMAh4QEmFoRffCp9FnrBciGgMIo3TEY8aIOLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zDgxsVjX5iHcjbPK1VYMKZlkP982KUUq1iAyGQAePHQ=;
 b=KW7UbBqdrmM5ePVJfbga8KwirShzefrSFLQKto0oF39Wf+dg2DbfNtlj50LgR5B1xAZNKKzWwXP4oXLwXC4t+pbMtXjcHbfx90sb0L6rI+hjxqEvUClK1wOZnYlBsHBPU0actxj6t331CPUoi6k/TYINvKLxnHYUYDi1LvDTWQt6WQWF3gDxqKyC6m/8uj+BmGfdZ7m35KF7SIdTvkHM0WXwCwZuwOAxapNDoHv8oaK0nxTlS52fsjliux4Tk/gP8SyUz+mAi0Znn7u23S0j/FD3CZP2+SJgp5sG5WUWvegIyskW3qwXZCLuQLHAf0+bvPCk9tkKfj05U7hkdeq90w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zDgxsVjX5iHcjbPK1VYMKZlkP982KUUq1iAyGQAePHQ=;
 b=njNzV3DCoDJ+eZwnqBvfs2GtjVF3hwEfrLr+DggX0STUVVSfdCbei0kIq5mWinXiN+oPuOt/NukPXcYHQJzJHQdClIwSyTM+MLRz4nRxhaPGxY9I/1Nycax6SUVW8iWHpYnmIkFNu3BjlRuMxoGxuu2FLjN258jl5clR347jGWI=
Received: from DS7PR03CA0006.namprd03.prod.outlook.com (2603:10b6:5:3b8::11)
 by DSVPR12MB999309.namprd12.prod.outlook.com (2603:10b6:8:41f::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 12:46:41 +0000
Received: from DS8PEPF000000E0.namprd05.prod.outlook.com
 (2603:10b6:5:3b8:cafe::a) by DS7PR03CA0006.outlook.office365.com
 (2603:10b6:5:3b8::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E0.mail.protection.outlook.com (10.167.23.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:46:40 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:39 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:36 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 4/7] EDAC/versalnet: Add bounds validation in rpmsg_cb()
Date: Tue, 8 Dec 2026 18:15:17 +0530
Message-ID: <20261208124624.460000-5-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E0:EE_|DSVPR12MB999309:EE_
X-MS-Office365-Filtering-Correlation-Id: 940bee8a-727c-4d8c-1242-08df55294e7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|82310400026|1800799024|376014|261028144727099003|261026140227099003|261026121527099003|261102123227099003|56012099006|261009223027099003|11063799006|10067099003|261022113327099003|261022105027099003|261022075727099003|22082099003|18002099003|261021135927099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	39CXR8h5PQpf7pwUTQPTvDSwsRMIjdVU1HmbVsmqOmCwGuUfM1VcBzIrhZK796LRb5QE/cq42k1BvOh3HM7AUgLojbO7cTgxG666Lcs7UqG/evPEIdVwtkjGQVJi9l93EpvBSZGmDF56lo8hOihF8jJCYwm6xkxRyn0/14hegp+FwkfSpDYhv0RevoVSVU0T/xcnqKZS8DMo+cLo36R/YCh+euFOJm/FbSvVZX93dAhH+qRJrDayLUygls/Z2VVizHk3wOcJX8tFe00LL4wOqVXmt1VX43dbR1dTAyJ17BJtenqBym692LnQWQTOHa9wdhgQiPSvRpjJMnZ3Wt1/PO83zcUjC8pXl3fYd7AAarBmUmBE2HNC34CRw0AYzwN6Hbd06TQJcmnZk4yMmK0jI57kWNsdSq+dgvJF5ktn3R8PPyi44ATyRxMQLQEjl2L/aScQ4Jo1edNJebFUhDgJ902XbuqaepdWjor4OJEaooXBg62OoNPOhtRE/3oSMt4Am0R0KKMyN2h7kxE6CLc68B58nmpI8gzuzQ6FCWlvBbiYPxRV5JNFssVrIXbDBGpO6ldjUrEVXSY2mwhwVk63W40FgLMWkDdEojVd8Xs7NTvJ/pmPoaor65IC2SpshGXiB4ly0dWJBCSk5Djrn5sdcMkXStDZn+zlHTLBg/YAT+zURrPpyB11YSKGO+A4Lur+pjXmT/R+/0tbW71YD92moQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(82310400026)(1800799024)(376014)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(261009223027099003)(11063799006)(10067099003)(261022113327099003)(261022105027099003)(261022075727099003)(22082099003)(18002099003)(261021135927099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	GcO9CPvEluhdU5SRDPnFYkCZpTAC7Swr8FYVarAXLNxmG0BbZyPbY2FKGb3lMJGAaATM2HQcqNrlZGu9Yd6lKUOQ1fsLYTnhxhDWMjVM9Gwhe+dpfzUQwTEKZMIsmi53Jl9oHE96W6Zxr9qZH6TbZnJ9GvewMdlI94dLhkt6vYjGQdSI6scG9CCReiwUeAwpeDKeagWZqCCkWcM7OCGgCD8TiLGjz8GGBkEsrrIBA9yozUQoKaEUd4PtMXU1Ccn4yMQyxSXLf+U/tPWYtlQPpZM8OyzElzJ7LyaX71c2qJrSLhyhA3/g8m8HrdZ+bctG7gNWlxM1nEwBAO3UMxsOd2fQYmnjP5FWqj20nTYaccm5gzGa1RjAPo4iE/dbpGmhgYl2RmjLzxRNdmVKXBVcYRlTT5m/51b2Xoltmgzk4o/GFVEp/qQGNgTxRYCxo7Q+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:40.7804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 940bee8a-727c-4d8c-1242-08df55294e7b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSVPR12MB999309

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
index 1b95b3448f48..a988c4294b01 100644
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
@@ -599,6 +601,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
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
@@ -617,11 +662,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 		return 0;
 	}
 
+	if (len < sizeof(struct cdx_dword)) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Message too short (%d bytes)\n", len);
+		return -EINVAL;
+	}
+
 	if (*(u8 *)data == MCDI_RESPONSE) {
 		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
 		return 0;
 	}
 
+	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
+		mc_priv->part_len = 0;
+		return -EINVAL;
+	}
+
 	sec_sev = result[ERROR_LEVEL];
 	error_id = result[ERROR_ID];
 	length = result[MSG_ERR_LENGTH];
@@ -662,7 +718,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	case 16:	err_str = "HNICX Correctable error"; break;
 	case 17:	err_str = "HNICX Non-Correctable error"; break;
 
-	case 18:
+	case MC5_ERR_ID_CE:
 		p = &mc_priv->stat;
 		memset(p, 0, sizeof(struct ecc_status));
 		p->error_type = MC5_ERR_TYPE_CE;
@@ -673,7 +729,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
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

