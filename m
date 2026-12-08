Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733996;
	b=M+27dAg/chWXjEb1MwzGf7H8Kr6wQLkg79WWhpF1fRzeCiRsjRYTYclGvf9j7OIvrV5R
	 o2+gBGiu4VFivq1QAtGXfAw21H+u2/GksvVnU0YiBdkInJ6I+acT8A+dXCsAVjx+kZbuR
	 t4l4sVd9CNa6uaMGDpLCW7argmxNCSqqds6wsbgecTFISOd0dHC1M0hvAMHRBLm4hB3KC
	 +rQvzFrLGrsLS80THur5ipnMgMBwiOhQ0TSA7p5JpQjQY3LKSnqFzuKmsg85/5avjbDJz
	 8T2dgPqsgn+v5yN7b4C7w/C4UF34COPxISb9K237Wp91rDMUBKiS95jnTJNLs0bdPKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733996;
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
	bh=/0Z+RkhvkCwNzrez7cIwdtGvqiOhoDhs+BXsrBEV3lU=;
	b=jLEka2GBwGQGGMlRm/o7YXYEsVWTePNlEpzvVIYWaJYcuxN0NYtdDqEDEnUjDIpxFyTC
	 ne984F5evffwj4r35/s2UInMFIwlOhogyEdAqUNHk0o4KaXVsCpJiTeHtE/vCki1SYvJE
	 sc4olEmdDVX0aUdyyPHwZ72u5/HsR8s6q2qrza8kbpWxBFFcJ6uSr8FWZH7nwA0A8iA3K
	 ypqlu4TPbyW/4KPMx0db/008hXjjjs41k9+vumdQ3njnzjvCbflV9EuXeyBmcbtoRe8Xr
	 Y1+r0PzK1KnpLW924E3LqgqpYut6+LJZv1a2tITvfHGDhtYFZUizOVGLCCRs547MXbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="mN4Ixm/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.68
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010068.outbound.protection.outlook.com [52.101.46.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0CC1606A336;
	Tue,  8 Dec 2026 12:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0CC1606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mN4Ixm/R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=msrPOwDczOUYm0U7kXDdbpal+EBNUmkmbzjIO0XvIL4w6W8MgXzyei8nJIc+eDvJPlNXsDUsYd3QRXNseqoNnFNO4vEAInE6iJ9GwGxfC+3+vvOGCPgm8YeuWwAFKTmZbyxHCuivkjuIPbZduXVyha87QYHdsBsx8zukfXsIqGWzxXtSitfrsc6WF0QXciz1sQyxJtVly3FvhEsZCSwJocFjV0VrGe0vQ5Vda8THWeTd/2VsXWONjpm2WZn0QFjL6KyoE0f9LHzgIvl9TKbbMZg2otL3TVvXnEoySFnnQDRXMS86nSOu294FVcdgullggaSfo5ZQi4c3ndzz0A2rew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/0Z+RkhvkCwNzrez7cIwdtGvqiOhoDhs+BXsrBEV3lU=;
 b=k0nLG+u96/SGVEmEd9MDlbCQ0Q4AkI4uR7Wh70FlUTqIM9OeMlxIFgQA1LZg0/jXgI+Odbr+WQAAtv6K8hYeV9Ap3VddwoDoWOltp5jzh8gs6zq8RKeT0zgWx4uCf9Q1puA2yUoMcAqx+5ZVeQ/yxokF3ygtVywqN7tVftBrdHEcx64vQJ6P/XyvLukaFEsVY6OlENl1uPW3LBHqklL3+GzbqxW470QYDbYfnEBqzJUUYuuzjxwREoFxfsKGmmUVE1JZJTpgeqKmMGLSmmPPE1C3/DUNVr2AlmPEn8hGMooweKI2xRCD6g7sIIKobLptZgGwnYjajOBVA+fU2xPuhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/0Z+RkhvkCwNzrez7cIwdtGvqiOhoDhs+BXsrBEV3lU=;
 b=mN4Ixm/R4ICjoIEZuvuU46ZvWIP7rVQzuL2p5QTkNsmfUPkJ6YwHn4AuPhXy6yHtiiXh5gkH6SlZwJh7YMl12DyCasDpIqtAsla+hGS24x2WfeQhgbrNpevLPJoinJ1ouRd1jM47eaVZV8nF9yp2VxRsGV/MaBv2gsGKRzk18U0=
Received: from CH0PR03CA0289.namprd03.prod.outlook.com (2603:10b6:610:e6::24)
 by CH8PR12MB720963.namprd12.prod.outlook.com (2603:10b6:610:702::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Tue, 8 Dec
 2026 12:46:32 +0000
Received: from DS8PEPF000000E3.namprd05.prod.outlook.com
 (2603:10b6:610:e6:cafe::88) by CH0PR03CA0289.outlook.office365.com
 (2603:10b6:610:e6::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 12:46:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 DS8PEPF000000E3.mail.protection.outlook.com (10.167.23.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 12:46:31 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 8 Dec
 2026 06:46:30 -0600
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 8 Dec 2026 06:46:28 -0600
From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
To: <linux-kernel@vger.kernel.org>, <linux-edac@vger.kernel.org>
CC: <git@amd.com>, <shubhrajyoti.datta@gmail.com>, Radhey Shyam Pandey
	<radhey.shyam.pandey@amd.com>, Borislav Petkov <bp@alien8.de>, Tony Luck
	<tony.luck@intel.com>, <haydenrinn@microsoft.com>, Shubhrajyoti Datta
	<shubhrajyoti.datta@amd.com>
Subject: [PATCH v4 1/7] EDAC/versalnet: Guard against NULL drvdata in rpmsg_cb()
Date: Tue, 8 Dec 2026 18:15:14 +0530
Message-ID: <20261208124624.460000-2-shubhrajyoti.datta@amd.com>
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
X-MS-TrafficTypeDiagnostic: DS8PEPF000000E3:EE_|CH8PR12MB720963:EE_
X-MS-Office365-Filtering-Correlation-Id: 3892f411-2859-4daa-dd5d-08df55294921
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|22082099003|18002099003|261022113327099003|56012099006|261021121427099003|261022075727099003|261102123227099003|10067099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	d9PU9KMhpfHA0j4XpkAv10gk/+BTkPRN0otXUFZfOCJFv4bgPQeJbbNHQfXCm8cMQzSl+dqsmTjv+l7MDPLwhxtqxVd65A5XZKBWTo/jWUuYoKztCjn8FEgfFL55OPsMnZQvR3gb5On+Lalgk4rUppN7iBq/qxG0TEM+6LAjJjcSQekUNpsk7Rk8t71Zu0sG2suex5H1OZMQBrOOu4aP1lHXPjmJiF5BO4ah80mOCKZ+8azKM2WkgrlHAS5WdTV0zdjU2XoIfaDdNhbsack3HUs7wPnwJlR4ekdaDt491JB42VTz9OUheP+IA20owGAZFYGCTOTTzaKWJGEIT+Awwo/jfotYt8totdmG9t/BSJjZhJ4cK/q/LEtS70zEfMivZ/aeVyEXuT7dbhglHMh7iQm6eHWVy6XoLgCSR/DJc3r+X9iRwC+2xloeGyOjz8t+RXoiQMFqGWBxpSyhGLBjNm68NCUi/Va1ylP6SSS2renUe3bG8+k0rlpMKKBfkSV1zbYeRzrpHoXymXzlQfbicdAMuHnFKCnIH6xrXu1LimitrDNZMT3vLtnl3Nu9x8Te+VwPWrGQuaX7bGLQr3dehQfuAg+tIh231HpDc+BxPuSF8HbnkdFBfzmCHrTlnnQG3Ly6y80FIPZayvcLXlrwEu8NpPJN1B8MXkzT5xakWAt1LO8mNV3BqS7JIC/wtuSkdR5Nit/NP1fdFhSUVivzCQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(22082099003)(18002099003)(261022113327099003)(56012099006)(261021121427099003)(261022075727099003)(261102123227099003)(10067099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vhn/zFXtHZLTy/yzmKuBpStmnsaCE6HUB/7VVSsxys0ynooQhIw1FGelzRj4uyjZOz/t48i+ygto1oasA0BmRvKnhk4lCfHA3hKXvciejQoIf/mCktGP0ZdOoHnyePTsZQLi9aKWm2doi2uLnssphVFWobXCoStxzcRG6JLF19bNqlQ4lWCLEwjk0WrrTBtq57lvm8ra0EDqa9oZnqxFWC9d5xR8iUaiR6SnJ/MmmiTHeON47UqTiOmktb5FIBMq8c8VTxkd7SbCno+wdqZsq/AYZpTnFe2XmGPs5zLb1rIuEUHzGxAkXLL4o8uR39TzxUtt1BJ6JmemCMa+30C/hqf457x9JU49ErDs1kovl5p7pJ5d7hgRZNzJKBj2t+zBPWnLmxUO1byNxj/InJ9v+6Tk55tN/sF2rqUzFGVvwpIgVqA9ozgQcWgzJOvUSX0H
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:46:31.8078
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3892f411-2859-4daa-dd5d-08df55294921
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS8PEPF000000E3.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB720963

The rpmsg core creates its own endpoint bound to rpmsg_cb() in
rpmsg_dev_probe(), before rpmsg_probe() runs and attaches mc_priv via
dev_set_drvdata(). A message dispatched to that endpoint in that
window would dereference a NULL mc_priv and crash.

The same race exists on the teardown side: rpmsg_dev_remove() calls
rpmsg_remove() first, which clears drvdata back to NULL, and only
destroys the core's default endpoint afterwards. A message arriving
in that window reaches rpmsg_cb() with drvdata already NULL.

Check for a NULL mc_priv in rpmsg_cb() and drop the message instead
of crashing, in either window.

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
---

Changes in v4:
Reordered to 1/7 from 4/7

Changes in v3:
Add reviewed by tag

Changes in v2:
Patch addition for the rpmsg drvdata race

 drivers/edac/versalnet_edac.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index 729cf66c5c79..6965c7bdc919 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -597,6 +597,12 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
 	const char *err_str;
 	u32 *adec_data;
 
+	if (!mc_priv) {
+		dev_warn_ratelimited(&rpdev->dev,
+				     "Dropping rpmsg message, driver not ready or being removed\n");
+		return 0;
+	}
+
 	if (*(u8 *)data == MCDI_RESPONSE) {
 		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
 		return 0;
-- 
2.43.0

