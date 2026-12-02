Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796208115;
	b=5muuJlIUk/kp7pzywQCSE5llpya9w19Cbq9mEIlXl5J2lvMteuLsphQ+jTahfhX8HXFB
	 k6PEnDHVzljx9FegPtrZhS7sQgacCMX/1uBgXW7i7w+RFq7dh0avJTt+u7YiCScyKsU/g
	 FhhMMKtRQ1maQeuvDmOI7J66h3wLsPPfhdGCclhRD9dqMllVY3TF7lyyyN1+Z6vo0bj0y
	 t0OIWsvvIj+PItOhSJijjporlWX1XjqK3zAQEnEyTx3927KvKv94cMPognaRkwC8MYUG7
	 q1uD6+uQ/Wnq+3FeeyPhDW3+aGPJDWoRNhfM7hBn1jeNqUz2CigTsLWCbSYsSvk7b8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208115;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-OriginalArrivalTime:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-SET-LOWER-SCL-SCANNER:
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
	bh=a4b8ztE9dYU0+QJOtiDgGlypG4ceAuHBoRxzz/NL6SU=;
	b=JRJXhyiyZ1tdnPv0qYAq/aN7VXnyxzeYJkjHFc4YITg4XtJMoaoTaKSCg4OX86oEnfKU
	 NMoyZlHltQQS2441BSDG3hzwYo6NweLZPofel9cynPu0oBIGb1rWBCl1kHhzDLQ0IFpA4
	 z5nF0UTDs6484Vqn4qbFAVD+lo8TaZ7QsHkEgs6CYvuM92SGpxGL2pjq3ag7vdgamhDfr
	 befWGLwtnk0JQVjeqFWyEWtawp1spsYbUZ7HhEEpjaMhHBQS02us6viGp6uHVKhNtsxR5
	 ftqwnZIyiqbu37PsNh8KhNqU3Qrsk9b1DMHTwbj+A3BsJF7AxIKAOnVlHrThujB9ijg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leica-geosystems.com;
	spf=fail smtp.mailfrom=leica-geosystems.com;
	dkim=pass header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=n2Xo2J0O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.40
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013040.outbound.protection.outlook.com [52.101.72.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68955606A32E;
	Wed,  2 Dec 2026 10:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68955606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=leica-geosystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=leica-geosystems.com header.i=@leica-geosystems.com header.a=rsa-sha256 header.s=selector1 header.b=n2Xo2J0O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TUxPt+25sE1+KbSl/KEnONfiOvBt9o4WyPptTFzKCRC42bebCmfmPTlb1kktaDsd5WmnpWb0ERoeay9InD/qXb8/ANVLUSJxr2zLBoWPLbQFyK5mSV/+wRqRd8n4jIxKcHdTJLShZNOOZtVzkBG84wwjbduT3IHz5Vm2XJPFctU8VTuCJsaz5o3u0fwjS3Vq82yd2rATSK5zhYk9P7vDJ5ANxlAu8nIJvDn2lPtX7hYF4+ldN/Z89pXf/6qVNAbwZksFJdN0rJvK0Dgv+ccGvBkjWD4q0NcDR57YgesCC47DVJT0ZDSMAQO1AZwzt9kP+MiyoRlTFF1N1bUAfHYa1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a4b8ztE9dYU0+QJOtiDgGlypG4ceAuHBoRxzz/NL6SU=;
 b=oqS8ogBjr9ZqHJTFpyPXH9d5vZ6MgLjVrGQsKP8zcZ1GY3+FUVC+ThlIRTw7sMwyfMLLpC0cZTCJ6W+iX+hl8k0MT8QAniiVqL77wbNDux4aycN61OMrH8zpiC+ejhjgo6b7hmP038i8xfrNQSGAVDVp+N4a+HnijvDrVkzRuv5+FPk2XoI0pcjmHNNmAA/4tvHuMyVx3IpkEKaVhzFKw1gfpiPv6eAbC64CpgNJEhDMCgeiw1r25eF6/nN6iFUsS8MrcP92pBZF79KXAvXbGDrhzLqQtDlcYBghO6DoG3enZAUEL7FfkoaU3p5ExM5XnLxBNUgI0OYBzhA7BO6/LQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 193.8.40.99) smtp.rcpttodomain=vger.kernel.org
 smtp.mailfrom=leica-geosystems.com; dmarc=pass (p=reject sp=reject pct=100)
 action=none header.from=leica-geosystems.com; dkim=none (message not signed);
 arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=leica-geosystems.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a4b8ztE9dYU0+QJOtiDgGlypG4ceAuHBoRxzz/NL6SU=;
 b=n2Xo2J0OErcBgnOEfo1CJAlptf0cIhUDg8kEoJLzYVUUyuxeeSWAG5szf38eFFeGmJDaxpdWjH93pk9+SgOtSeMonhWuQ2wUIaTxuziLE68+zXS/W9RNewUrPT8EyNe+FSp1iS5uhQ/Z19JNogJQZJu4AeIavbJtHaGws7z/26k=
Received: from DUZP191CA0042.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:4f8::6) by
 PA6PR06MB10533.eurprd06.prod.outlook.com (2603:10a6:102:51a::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:41:46 +0000
Received: from DU2PEPF00028D09.eurprd03.prod.outlook.com
 (2603:10a6:10:4f8:cafe::7) by DUZP191CA0042.outlook.office365.com
 (2603:10a6:10:4f8::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 10:41:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 193.8.40.99) smtp.mailfrom=leica-geosystems.com; dkim=none (message not
 signed) header.d=none;dmarc=pass action=none
 header.from=leica-geosystems.com;
Received-SPF: Pass (protection.outlook.com: domain of leica-geosystems.com
 designates 193.8.40.99 as permitted sender) receiver=protection.outlook.com;
 client-ip=193.8.40.99; helo=hexagon.com; pr=C
Received: from hexagon.com (193.8.40.99) by
 DU2PEPF00028D09.mail.protection.outlook.com (10.167.242.169) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 10:41:46 +0000
Received: from aherlnxbspsrv01.lgs-net.com ([10.61.228.61]) by hexagon.com with Microsoft SMTPSVC(10.0.17763.1697);
	 Wed, 2 Dec 2026 11:41:46 +0100
From: Jie Gu <jie.gu@leica-geosystems.com>
To: Johannes Berg <johannes@sipsolutions.net>,
	Catalin Popescu <catalin.popescu@leica-geosystems.com>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jie Gu <jie.gu@leica-geosystems.com>
Subject: [PATCH v2] rfkill: gpio: initialize GPIOs according to default-blocked
Date: Wed,  2 Dec 2026 10:41:43 +0000
Message-ID: <20261202104143.2801921-1-jie.gu@leica-geosystems.com>
X-Mailer: git-send-email 2.43.0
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
X-OriginalArrivalTime: 02 Dec 2026 10:41:46.0291 (UTC) FILETIME=[BA6CF830:01DD8249]
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DU2PEPF00028D09:EE_|PA6PR06MB10533:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 6e85123b-7aba-41f7-869a-08df5060dd22
X-SET-LOWER-SCL-SCANNER: YES
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|42112799006|82310400026|376014|261102123227099003|260925021911599003|56012099006|10067099003|260925022911599003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261028144727099003|261021121427099003|261026140227099003|5023799004|260925021311599003|261009223027099003|11063799006|18002099003|16102099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nM9u74tOJ/KwHhrt1w77oMyc4a8Ynfaog6f3jIzVtyc7wWwkgCat8MqDsXr0+3YqpwDTG7YDHa9NosTrYJVW8KsMx2qk7DpwuDwclEYQAYGMmPurOHPu1fU1ROLVWRVz6eYn09sVLOLCjAXDiZuf+uWQPcgKJVtd1D0hZoJWazwb/Wl+ZAvpUpSwgO4/7ieOgwMxSuj6n3xSyAmQUOB/jmZxqhFYhlbrWlk8Uba/6oNLP1N+dpPPB5tBHTP2FZ2BBED2NYMWOY+wNCcTVNGRot3YppsKd8XcwyeGqQUhFw/8z0yp+LQMaFN/SoSwOhwd/X2qQmcThJPG8TAcg3rzr+nTgzhShYBfXwuPTnXRjH4eqgxf3R8Z6W+2s9R5YpAAP09PzE5Vd/YvR6HfetjXmAymKIaXMC2d+PjgAbE02JOfKiG6M5YKOOr4fPiIzzMF57guCASsiaUpcXoLsWA3J5zbS6idDxTa7ONC90MFITHrW9X6KRYgO2T+9z6cUokRNsW28dNDkvnhlWmOqZhWRmbcSAup3UqsLEoolfJvhQrU0yQDor2M0gQnb2K+S4MjVTIFaIifRSGTDSx/rDnmTXZCHnfMR8RwYqT7nPhhPU+rz31eCFOQmCYBMlYmCPsE0mewDuguI0ERJAevS83QeFdEZ1VHg9Cvp+V8M/EsDFM=
X-Forefront-Antispam-Report:
	CIP:193.8.40.99;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:hexagon.com;PTR:ahersrvdom51.leica-geosystems.com;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(42112799006)(82310400026)(376014)(261102123227099003)(260925021911599003)(56012099006)(10067099003)(260925022911599003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261028144727099003)(261021121427099003)(261026140227099003)(5023799004)(260925021311599003)(261009223027099003)(11063799006)(18002099003)(16102099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FQGXwjUV/DbIRhvAYZEpABRdVq44wkkVYahHKjDjhxS2rk/vVCWIAN4E6jtRQ4vqS3iOw3riJfaxgzuWhAc/eSiwjTa8QlrrIAMMKqle3kDUjz2hJMbyY3uyEMILRa4DXTq0tHFzolz7V2UtdZ2gguzf2LoTaztxSxAGVIXKx33ozvh8SP8muRTEg84LHZmtYJISnLDd6p7qZYrwqtmTz0n6VggZgTD+2N2XFQFaDbLMWNGpI/BkUKKiq4DG7GXCxpw17vdtu+hTRigXFf11xj4OGRBXfw8kzp+IiVYeiDeF3dvNovj8x2huPs92Md4LWINDv3RyNA7tu7lMkm0qXm3LYNpToMJPDHYAJ+h0SFtylflJuAt2+KbqvBs/KmRfP6bRlK6YPWuEJHtCc7XgbZHH/F7KpS/5Y+vubmgu5emChP7tc65TwIQi4dMZwDcv
X-OriginatorOrg: leica-geosystems.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:41:46.5566
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e85123b-7aba-41f7-869a-08df5060dd22
X-MS-Exchange-CrossTenant-Id: 1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=1b16ab3e-b8f6-4fe3-9f3e-2db7fe549f6a;Ip=[193.8.40.99];Helo=[hexagon.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D09.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA6PR06MB10533

When default-blocked is present, rfkill_gpio_probe() initializes the
software state to blocked but configures the GPIOs to the unblocked
level.

rfkill_init_sw_state() does not invoke the set_block callback and marks
the state as persistent, so registration does not normally synchronize
the GPIOs. The radio can therefore remain enabled while rfkill reports
it as blocked, until userspace toggles the state.

Initialize both GPIOs using !blocked, matching the existing set_block
callback and the initial software state. Preserve the existing behavior
when default-blocked is absent.

Fixes: 2882bf7dd4f5 ("net: rfkill: gpio: allow booting in blocked state")
Signed-off-by: Jie Gu <jie.gu@leica-geosystems.com>
---
Changes in v2:
- Use the author's full name.
- Add the Fixes tag.
- Add testing details. No code changes.

Tested on our product board running 6.16.12:
- With default-blocked, verified that the radio remains disabled
  after boot and rfkill reports it as soft-blocked.
- Verified that unblocking and blocking toggles the radio correctly.
- Without default-blocked, verified unchanged boot behavior.

v1: https://lore.kernel.org/all/20261117032059.3946777-1-jie.gu@leica-geosystems.com/
 net/rfkill/rfkill-gpio.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/rfkill/rfkill-gpio.c b/net/rfkill/rfkill-gpio.c
index 20cb432dfb85..0951554046df 100644
--- a/net/rfkill/rfkill-gpio.c
+++ b/net/rfkill/rfkill-gpio.c
@@ -97,6 +97,7 @@ static int rfkill_gpio_probe(struct platform_device *pdev)
 	const char *name_property;
 	const char *type_property;
 	struct gpio_desc *gpio;
+	bool blocked;
 	int ret;
 
 	if (dmi_check_system(rfkill_gpio_deny_table))
@@ -147,11 +148,13 @@ static int rfkill_gpio_probe(struct platform_device *pdev)
 		return -EINVAL;
 	}
 
-	ret = gpiod_direction_output(rfkill->reset_gpio, true);
+	blocked = device_property_present(&pdev->dev, "default-blocked");
+
+	ret = gpiod_direction_output(rfkill->reset_gpio, !blocked);
 	if (ret)
 		return ret;
 
-	ret = gpiod_direction_output(rfkill->shutdown_gpio, true);
+	ret = gpiod_direction_output(rfkill->shutdown_gpio, !blocked);
 	if (ret)
 		return ret;
 
@@ -161,7 +164,7 @@ static int rfkill_gpio_probe(struct platform_device *pdev)
 	if (!rfkill->rfkill_dev)
 		return -ENOMEM;
 
-	if (device_property_present(&pdev->dev, "default-blocked"))
+	if (blocked)
 		rfkill_init_sw_state(rfkill->rfkill_dev, true);
 
 	ret = rfkill_register(rfkill->rfkill_dev);
-- 
2.43.0

