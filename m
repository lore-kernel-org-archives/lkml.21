Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079556;
	b=akHQaCTsFx9spSX2/HByzhz+v+wirPMhOGgZdVj76OxhjVpbeutoyE7QSLuCecR/u624
	 mbwzicBqwh77CWEjT8RRvekO/oFJmhPP/5yz6PqbpNqr9zkAPk2Ty8a9fKFT6nSqgmUpb
	 nMSrzY+HjafKc+l03eoexBdBStWsff++xSapRptzSBn3IDt99dgLCNPb0lO87cKSCoYDn
	 6QFONJ4W+prQbQwFujKrxg/F7IIht+71zTYYRQ8eYTNdoVJag2dEIFL6O5RzGpqDzMgZK
	 wXZAYwe7mzvTg3d25JGrQOeyneubaHCrf2nSKS/FTVrWIganIqQ7tgtDWlauYW8pgGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079556;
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
	bh=8nnUdShkrYci7J2pctdnBTVaEfmB+uBXeY5ddNUrhSA=;
	b=xWumI72UuLi8QXoSv31LPABgBWmtBWhSu42Uy8LNtlzq8ZEYjdRzgWEUIjn6eO5BaQDc
	 xHAVAr6aASDoCWFjlo9eU47yZdFNIgHiT7PtWTZeucNBafwg2VoE7sOtim1bQWEMCRkMx
	 E6gTWc/O8dHcWKWneaWYrGb8UiX83l3D3PFWVunvV/uvTmXBHIrfBayYGXJXXaoXLSZfi
	 5PidVrFw+qWwtTkD0CpiWIdw4oyVsP1hcPbTCxLSFoxigZxO46t10kNFZAYnzer0S5W3H
	 8HCn6vcOhmDJQX2bo9McarmMfd66JeEm+xnA0YHimJfpx+ycYPKEk3ZTxM0hzUAGzCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qod494+G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.59
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012059.outbound.protection.outlook.com [52.101.53.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C145606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C145606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Qod494+G
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uHxTLlzd4fiYpKU4nF2PxTVmGN6pPeN46fxS67zxzlPEIIgvgtUgKrP3e3zWtRsD7qdfyfHjMz+jPRpPeYcJJQo3XQFJew3BxVsNG0CQ1jqKv5kz4X7wYMwGvC61QyW9Ra3F72pI3xJC9LB04VdOwN9awBB3aG+XSEeexk8nSTVvUHDQuzmWuMReBNbzlmqkaQMuCDd/AzoLcxAQJZj7lToO8OBtT5bDabQmGcO/MgxmEy14Fu9+2sWSxZVfEU4rJqH5ZwimP8uH/FomogJm/5kpAMKvB0Yt81Pnmb8cllb2P8Sr4OnFwhzIxE5WZB6A3usrUTJqqqSsSPsQKGbBrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nnUdShkrYci7J2pctdnBTVaEfmB+uBXeY5ddNUrhSA=;
 b=DuZ4nLLlt0apX+OShl3/dsXjobNrQs6QY7C132FvnNX7H6CPT+2zYeYl1jaOUrbQaOu+iCwx/BibC7aoa1hzWu3pD1pZ2gdOckzd4aDJQMLukF8NxToY9zwtVWU5JeKbSvRCINQn90Kugq3emA3Gn3WpTzfHF+MvFo+csyFRUPEM5+muOzawSLLPAVdA2MTPQNEBl7cSi7FpZeqe5wIPn6rgqNFKKvE6hcsHTofKmhrL+Qq9dKS38XLfJGmzU5hW9vW4wpYNUzgB4ghf3IRzUeQ7CLxrQxb2ynefwvG9KdP4piEQIivR2Qry/sSv4VdlbEvMPdRivlpFOJpWh/8H+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=quicinc.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nnUdShkrYci7J2pctdnBTVaEfmB+uBXeY5ddNUrhSA=;
 b=Qod494+G7tU1KThfqZOGFnkjhH/wk6+p8Z9+eeYGtuQcgp+EwBDBvpuXZbe4SdtkzXtLhKWSvqLpuVvpxaXRXB4W8sRJYCEFGN9DfkxZHK1ojAM3Km0sE0yBefT2N0ElHDE5KypWoZ8atCugjwtoP2hz7sPUSsvev7LtYEAkNg4=
Received: from MW4P223CA0018.NAMP223.PROD.OUTLOOK.COM (2603:10b6:303:80::23)
 by LV2PR12MB023797.namprd12.prod.outlook.com (2603:10b6:404:301::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:59:11 +0000
Received: from MWH0EPF000D894F.namprd05.prod.outlook.com
 (2603:10b6:303:80:cafe::31) by MW4P223CA0018.outlook.office365.com
 (2603:10b6:303:80::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 22:59:11 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 MWH0EPF000D894F.mail.protection.outlook.com (10.167.249.215) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 22:59:11 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 16:59:09 -0600
Received: from xsjdavidzha51.xilinx.com (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 16:59:09 -0600
From: David Zhang <yidong.zhang@amd.com>
To: <quic_jhugo@quicinc.com>, <karol.wachowski@linux.intel.com>,
	<max.zhen@amd.com>, <lizhi.hou@amd.com>, <ogabbay@kernel.org>,
	<dri-devel@lists.freedesktop.org>, <linux-kernel@vger.kernel.org>
CC: David Zhang <yidong.zhang@amd.com>, <sonal.santan@amd.com>,
	<mario.limonciello@amd.com>
Subject: [PATCH V2 3/5] accel/amdxdna: Check mailbox message overflow
Date: Mon, 30 Nov 2026 14:59:02 -0800
Message-ID: <20261130225904.1103363-4-yidong.zhang@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130225904.1103363-1-yidong.zhang@amd.com>
References: <yidong.zhang@amd.com>
 <20261130225904.1103363-1-yidong.zhang@amd.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000D894F:EE_|LV2PR12MB023797:EE_
X-MS-Office365-Filtering-Correlation-Id: f8e87e72-c64c-416d-d3aa-08df4f358c4e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	AecP7h2F39bIIo9ydFcJHs9HByYQIvCEGlleQaMAHlVJ77qan88Iz76+V6C06JHL04Cn4WXcJ9P3zMAlym8QP1O4rgF+DqNaY1LCihB9avCS8pV6WUnzFqP8uI4CSXwEdT3OcJpamBKzEfstuFj+NU3Lj0CsUl0EKLcWZuJrW5mKP0DU6fv/pL5mGb4v4t/zMTPAmNGGYli3CmcJwj5OtD/rEq1HRorXgCNziWV+Ue7B9hEdvz8HD+Py0EXktBWcr8XCDFYrHSUCfyZVpaatMs6b3V8kAxRyyqL4HyFMAu2jQEQeDN7Q+6JvxXsMsdIxwq80HpKBePHPK6dGJercBlz1ticqK/7LDbO9oo0bnwtEDMsSId1sywF6yCc2gQ8gzpjWeC9PQbcUPjzG8JNa6sTdYTyFmkbgmQrTOrnDkhsRZvgt3jK3KX331M1dP+z2iAfASKVwfNirq5PF8g2MttcqSPN/x9eG6L9RXCY8WN8oibr2OJvttM1v+PGAbS4RatbKC8UgfDQjjpjQWpcLOj1qfatxvTDUywhNHogkDqoZgjf0P3wKPq4PC+MSHQKpXWLMbeWQAl08gh+5kIbnB5nBQq0KNKKysGUWUgMamBDBrGvzzIzoFTRZcHeO62NGhYRv5d2FtUQwTqUy28VtqnjlUNPqfeaNwH1jJDXNJ3BZ/bHgykHYIZY+LjMV4MfVs8tYex4u7+AH8o10HfPItw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wqHGwZrzP24iS4M56xFa13Q+4TY4+krx1xkv/kDNk+1XrVu0oyKI5vpppTDOBWLBcDDBwhjR1s3ZDsxKXaF7ckjRXfBt+BlOJCMugASVzW8uPKOmrvzFieAQJbFbUcN6yo5QxzCEzGon627fDW1+sahG9JddonQeGFIjeIOLkPl6AgrmaIq8hNRL1OJP8C7ESJgNwh8QCY28u0hWEt9YHQXlvJpElk8Mx4MvKiBSA/e0bUWasMDGzSX0SD8wL7x/gT9Kxpm8NZBhsOSWgoEZFJb5SNKl9Owp+SNNIrWljJY1FoIw8XBkte4qFI4stC8wviEXlGErtYivwgNBLu6nEpLwVZlOFG9G9rmMQw3ZZaTJqB33Pel+C9peispaIMgcwAC+VgsH3nMh43WLL50kR7duYH2es5Y9vgd1Z4xHJoeGq4rkrPRsKX0tQO572WzD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:59:11.4386
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f8e87e72-c64c-416d-d3aa-08df4f358c4e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000D894F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB023797

The message size is the firmware-supplied total_size plus the header
size, computed in a u32. A total_size near U32_MAX wraps the sum to a
small value that passes the ring buffer bounds checks, and the consumer
is then called with the unchecked total_size.

Reject the message when the addition overflows.

Signed-off-by: David Zhang <yidong.zhang@amd.com>
---
 drivers/accel/amdxdna/amdxdna_mailbox.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
index c4701b2703d7..967f6f1eb764 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.c
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
@@ -381,9 +381,9 @@ static int mailbox_get_msg(struct mailbox_channel *mb_chann)
 		MB_WARN_ONCE(mb_chann, "Invalid total size 0x%x", header.total_size);
 		return -EINVAL;
 	}
-	msg_size = sizeof(header) + header.total_size;
 
-	if (msg_size > ringbuf_size - head || msg_size > tail - head) {
+	if (check_add_overflow(sizeof(header), header.total_size, &msg_size) ||
+	    msg_size > ringbuf_size - head || msg_size > tail - head) {
 		MB_WARN_ONCE(mb_chann, "Invalid message size %d, tail %d, head %d",
 			     msg_size, tail, head);
 		return -EINVAL;
-- 
2.34.1

