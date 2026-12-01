Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139698;
	b=J+dFhZEht/PWUHTCIjjBWmWFovTHu2L5uSE49y/nOby6p8N3k77pE05agxpaClm5Q/GW
	 01NGEK5fwhuo+7n7I1Y+8lHJSrwR01bm0H6sZYIYLXmzlRUCd9uK207NL8ZS9bU/qjaoO
	 ue8USjijZktXfyJvSYazcW5JvUvu8RfHXZSJLbWSi0uVBfl8Ub5dL4y+cncY2NtiWFtD9
	 8wjOR4KHEdlHCyhcoK0oVMZnUWuLfAARy1Kyfnfyrq7pa2nmDrnfWy2MObWcnC86yOYmp
	 V+eIXAb5on2ljlBA+LWssb0pCj4fGNO0po08Gvj1tzcuArs7m3es3XKIlz7Y5EDPwbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139698;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-SEPP-Suspect:Received:Received:Received:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Authentication-Results-Original:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-SEPP-CCCVersion:
	 X-MS-Exchange-SkipListedInternetSender:
	 X-MS-Exchange-ExternalOriginalInternetSender:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-SM-ruleversion:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zzcxEU0PY9G6F699RGHOoSlkDmmLUBOBMUrNoKfZW1E=;
	b=CV0OZXXqLeZVux55fbLLs0ResfrmT/TYJ55N9ys4x70G72ma22m9K8/hcHcWHIWDYZey
	 v0D0HEe+342GgMNSH2YHpK8pAAsQYhW6IMpm3oSXxBeSNeJ/aZBvSZlN11Q8KcZ7VFpiC
	 aF62qKiqhr3wcXgolcDb3RIC23/KrUCVJBFe+XtfrZjzk+d/CWuQ+QriIVllTcXYo3192
	 6ugVGpAgrTGH++7ShH4R9FpP24LCJPNTt7JjIIfUlvriNXIXGpeYH1OY9eE0e9IcB4OKR
	 NqpQWmRxLgWuNu6FQw1U1WxO437mAGltRpiV6iCS4tcZ5AQLdX3G1Sn+LKqh0p/CE3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=c8eLjbqt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.77
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11021077.outbound.protection.outlook.com [40.107.167.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F172E606A31A;
	Tue,  1 Dec 2026 15:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F172E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=c8eLjbqt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hRl4igibDoTGODB8sDIpd14foEEJ77VW80hBXrQwdxdC+9aA9awhwgYDz9B3x8ZbgKm6clnwyqSZPtDhrLaROlvmeazPZIrerjnTmK7X02ExbM/3GUNQHSvkpVWPlk4/RaxQYh2cVUDpvALNKZBVr8rivyH2Uj6YlszK7aQa31sskX3boJ8Sg2e/5wMdBNGM2lfPu21tgmrVg900yTqDzxgF9lIvKaiCJIDn7s0q5RIX4qIQTqmlCkPtCr2eqggBO4k9y8ddATmrVXs7bCGaJY4O79ao/StCjz4429lRF6JScqZ3oujwks1+FT7m8Y+LiqZXkmnnWDmocZp3mQd/mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zzcxEU0PY9G6F699RGHOoSlkDmmLUBOBMUrNoKfZW1E=;
 b=daOijUDlc4YVdFQ5uTJVQQQkvpB40E2ghsFY77jD8RNHvirf+Fy3yl4A6RZJoKvwCLLIVk5Xryx6bJDiBt35b2Kr0dPBl/VjOE2VQrpUcC3BHBQWRP97pDz5Ze3LVZ0yOGrW6iwIC8LP+1FgIfRrXn0El0qW/Dii8jZeJ2QLm1kzQDBgEJrzcWrXrZNogLDqscQbcWWfO0+gE179Vcjd3a0HXum04JGzLP5DHX/Fox1NsqLKyZhKKjTfErX/ByuhaVNnBo8fdZkURrO/6n4cR5cp9+kn5bBieYX/OBsIe4qe1VkPlquaNeZ/KK9nKamlBcieI7Wln09lugzBDfsS8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.86.4) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zzcxEU0PY9G6F699RGHOoSlkDmmLUBOBMUrNoKfZW1E=;
 b=c8eLjbqtYV2fRsSc6PROAFVWPpQjMDjqxHssQdtsX15sMvupqv+0+QOMRZvaGxgPDI2FMsTpu6pDVkJs621sKzMkYlQkVhlWLQChi7VqfkV7L39NVfikMw8S0jkzCDEhSyEErbgCNhwM8Q1i2t4ka+ISv6w53rhE4Lt3QesgVEI=
Received: from DU7P189CA0020.EURP189.PROD.OUTLOOK.COM (2603:10a6:10:552::30)
 by ZR4P278MB364135.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:300::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:41:31 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:10:552:cafe::50) by DU7P189CA0020.outlook.office365.com
 (2603:10a6:10:552::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:41:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.86.4) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.86.4 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.86.4; helo=GVAP278CU002.outbound.protection.outlook.com; pr=C
Received: from sy-deliver01.de.seppmail.cloud (37.49.152.138) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 15:41:30 +0000
Received: from hz-glue06.de.seppmail.cloud (unknown [10.11.0.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4qs4sTxz2ygR;
	Tue,  1 Dec 2026 16:41:29 +0100 (CET)
Received: from hz-glue06.de.seppmail.cloud (unknown [172.18.0.4])
	by hz-glue06.de.seppmail.cloud (Postfix) with SMTP id 4jf4qs3y9Rz20lR;
	Tue,  1 Dec 2026 16:41:29 +0100 (CET)
X-SEPP-Suspect: ccb62a1316b94727b4fbd088f7df49f2
Received: from hz-scan06.de.seppmail.cloud (unknown [10.11.0.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue06.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4qs3JQQz20lN;
	Tue,  1 Dec 2026 16:41:29 +0100 (CET)
Received: from hz-scan06 (localhost [127.0.0.1])
	by hz-scan06.de.seppmail.cloud (Postfix) with SMTP id 4jf4qs2qBRz1lVt;
	Tue, 01 Dec 2026 16:41:29 +0100 (CET)
Received: from hz-m365gate04.de.seppmail.cloud (unknown [10.11.0.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan06.de.seppmail.cloud (Postfix) with ESMTPS;
	Tue, 01 Dec 2026 16:41:28 +0100 (CET)
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazlp17010004.outbound.protection.outlook.com [40.93.86.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate04.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4qq1P7gz1xn8;
	Tue,  1 Dec 2026 16:41:27 +0100 (CET)
Received: from DU2P250CA0004.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::9) by
 ZR3P278MB1378.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9d::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 15:41:15 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:10:231:cafe::85) by DU2P250CA0004.outlook.office365.com
 (2603:10a6:10:231::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 15:41:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.222.204) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.222.204 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.222.204; helo=de2-emailsignatures-cloud.codetwo.com; pr=C
Received: from de2-emailsignatures-cloud.codetwo.com (20.79.222.204) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 15:41:15 +0000
Received: from GVAP278CU002.outbound.protection.outlook.com (40.93.86.0) by de2-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Tue, 01 Dec 2026 15:41:14 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 GV0P278MB1606.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:69::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 15:41:11 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:41:11 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Subject: [RFC net-next 0/2] net: ethernet: add MEN Z087 driver
Date: Tue, 1 Dec 2026 16:40:07 +0100
Message-ID: <20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0160.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:55::11) To ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:34::6)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	ZR0P278MB0523:EE_|GV0P278MB1606:EE_|DB3PEPF0000885F:EE_|ZR3P278MB1378:EE_|MAD0EPF000008B1:EE_|ZR4P278MB364135:EE_
X-MS-Office365-Filtering-Correlation-Id: 1238ed31-4b8a-4aa8-0506-08df4fc191d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|38350700014|10067099003|56012099006|11063799006|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261028144727099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info-Original:
 VYoxZt5hmUxitx92uKcDUcKg3Lg2jxo7Nbc25HoUDrmnALUnz8FaEveQKT+KGlB17CRpP6cwKQGUWinuC4nPpujzn3EdiadZSEy942/vKC/nD8Wngrd8FOZg/C36gnZIcaImOQ8aA8UvPAIjdq3tJ1fCvmhPFysTd3xvYTF74LuEvv/4Lg0TEByT7gNUg0MI8HWr+cVtKZZVeuP86KDDqg8SrxWxxW3jNfN3xQkBbwNmhFQ2MpIUp5wq5jjpYvyCoZxllwQdfKNeyL3oikMt3AWYtWSHMJiNaqYxmuVhUlSMpwSz2949j79oodhDQZGbxG0h+44ypqygJbeIrIQKXET2qxYlRbf2EK5QLNo4FaJGLh01OY4oMYeAk+wM7OtNE78VBC7YyuyytrtOQOWUoBU9FpiQhprdW2+HyRbDLBTtdraOoI5RlNcHrlpxOAQpjbFYXJbdwvGalKuN66edwy9DyIQT0pjN6X+anIP2iZYiOehw1HwfTsyT35/dBZ8kJIGCqVelKW3RBp4crx/FHKAixzpTOTocxkyE0rSBtyPdjX8YmaADYhAAz28MpYsEtkeHDaHkLjRMdmmaMH5CFYj/R48bdRvP0EYoHU7c2HRI3++dzssgO8YFXycM69lgKaSZZRzbjAz2AbmMWcPowm/JGP3D5xCQ7xQU39MCF32nCFqgKW/4GgSjcZYNQSGUbI97ezZ9vdCKRN5hlG3MHekEMkor0YoS/9ze8Y1PKLM=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(38350700014)(10067099003)(56012099006)(11063799006)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261028144727099003)(18002099003)(6133799003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: a7XaOf9GoX54/03JQEqTdPg5tBfq8xhEHe0lN8SQmgq3uDVk5IWjZcNuJf+RtmQO2mj5x3JQ7waaKitsmjieu5j7BC6Ev//2UBGO1r0P0lWq9MHDiHy4y9YaTgRazby8hbyaDmF6zv4gtV1xMFljPIvpNVSvcc1rxUKYTQFAl1NlpbVTOH+yE2Ix6zjIJm0MDYS4f2f0FH2N4GrYUF/vT8PlXabCT8qftDrmh6BdMsn7BfG06vBTP8HSpx6gEJQeBM2lJkI/Cj30xBcr8en7R2dxPQe8PKkEUHzg9SUNMiGLR+hYlfBAs8guaxTHcMScBEYF6yrTXcbZGnKZRjJV1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1606
X-CodeTwo-MessageID: 0ec8939d-8efa-4c59-979d-fc766d47d948.20261201154114@de2-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 9145516c-863d-41cf-668a-08df4fc1866f
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|14060799003|23010399003|82310400026|36860700016|1800799024|35042699022|376014|261009223027099003|18002099003|6133799003|261022105027099003|10067099003|11063799006|56012099006|261022075727099003|261102123227099003|261021121427099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info-Original:
 mTsJfM1KcCbvNXN03M9xs9hQX3bwg/HNblI7XPoDs2B9NWxu02U5LyOTiYqjmckzrV+v0gimih6hePGMc3cbrJZS/jNnysRx3hyJNxKKVM4pVbi4WQv72pFcItnesa/jdJppTfWRnbVdssRPUIK9SiXwGnOFgDz01H8o39vk5kVc1dPU0t+N55OpRXf1rLCTj8OVDiYkbMTzcYp/LKqzBPNFz+t2IXhP1WTJr4WfvtkhsfgxQ7KbDKwDVVh6A7EwVrQln86WiQhwXOai5ZQbURpF/9tJnViIvoQF1GBwxGfYnKGpnSuqxMpaXyLtU0QT4oSdnL29s81wfTCXBbyotKxtquJff157dnMXzLdvN33aaX4LBfo2YR9q2inz1ZfXu3JMD5MwUmT9oNxEemWD2sRccvmW2bEPrfFKSQwOkmJ8qVlXM/BMcXWZ8wEZyn4h6CWSjF81/mS9yG0rR/HQIpJlT+cjGeuxs+wQS+rWOoU7R8YHlc94YoXHdbfk+CpjRslLjJmt4Tm1Mh8SftpZKxbpsdHf7rKrPp+bfgl+/3dFBD+6pcUm2UN+rdT9pcF7jWlNuuXgW7jHXECvrQoN1woaKBV/SegNaQYEIY84v8vM8G8hP+261KUhpXMa7jBh7nTROoHPFaDQ2u+59AFiHLGzgtyctHaO46IOPhTRYoP+yvJpT3hhUDMvdLjRE+NzLz/BRGkiUhC4QDe6VkC/kg==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.222.204;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:de2-emailsignatures-cloud.codetwo.com;PTR:de2-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(14060799003)(23010399003)(82310400026)(36860700016)(1800799024)(35042699022)(376014)(261009223027099003)(18002099003)(6133799003)(261022105027099003)(10067099003)(11063799006)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1378
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.86.4];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.86.4];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	d807538c-27c6-425b-c481-08df4fc18918
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|35042699022|376014|156008|82310400026|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|18002099003|56012099006|10067099003|5063699009|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	pnqOKGOULDeVGUGzTI35gYmc4gtb4CVOXoQufTqXbbaOZgpWrzZKuGIbbm/QktReW/gzSgg/vYKfVfMbyffY3jiC2cVV0jR+RPV2+XnG8GMdo5eeUXe1ltfWGG/2aadh6ew6BeQiLvv2i1j/udO/9lNU7Tr7Y8VIwlkN3DhRhR8gQzFNklXzYQPZgcixDeKjc/4tIfMaWvE2kQn5MQPzIQLAeN2LL5XWv68nMMHos5jKQXkGa6dOEAeQc+f7hmD3gWiSXx8ZPwaE16pXf7HrLJV648tz6aZHElH1d+nyowBcD6p1Cx3NcMDJKSa3LzYQHurMKsiLxqmurbdF3k5dTL4L0jZNK8wNduuqAm+xEjFQEGw1Xny3HTrwpfyr/sO/dbMliCQYmxpWKMgLwAwjXzrxS12+E9RLtGKTtPnHN35PFGnhSQ/581SnODw88GA1itfIEkOdF3WInnKPBFpESy3JaZXAyzhHD1BwEFjkFeo6IAiP+FLpyMc4udm91TZrCGKUlq/YRz8q0Fwr8097n9i4UkDUpqWj+Fp766hJzTC105OosFRQ8wVw60r7c5GTENtAR+A+zgfy8hi6nu/5gKT9NMJTR5hB2SOgLTV3V+EXLsbF15qlHNrPKQKnpv+1LVQ0T4fXuZ8D0yukCoYjoq/KPNB1Jf5YJfEL1F+WNcpu+sLZBi8KaXKTkaGrp2WSVMhFPS2ssEuFu7q1nFh+//nzfvKkcMDdjbznbCnXlsy93FsH8//ZBGgAAjYGmuqZHvQRACGnlO6Z+ePQdqK3I1K4QnzntVRFvFM13ylm3WuKaB2bSuGXgSY2YhFGgArm36nmnKTtWsCAgDtbywi4XpZU4/OGkrVEA4e14Iuu8VMbTcSiBlNaE0qYI/c+Be/jQ5SSGHOCCSEVts/AxL5gAQ==
X-Forefront-Antispam-Report:
	CIP:37.49.152.138;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandwestazlp17010004.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(35042699022)(376014)(156008)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(5063699009)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	+uQBuWw+O97TA4TR7GlPntbSQcySJxR3bOHYzd8KEoHzKmPGSuru2zJ1fuPHiXO0MTZFA63iPHLUVZ75yOIS9MX2ggs6hSwn3eEQpi6ifd2U1rtVAlBQBYfm0QOYVZeKP0z4Hf/ge7d3r1TjuNkEF8EUCj9uZ4nQWwo5Xl8ZliJ0puFTDwunfFiTQ4X2BXAaKk4JIp+6Z6brNEBUhsU9SD5meAYECa7tQlBw4xpVxawIvR9RFDqjb0b2seHimQ2iZWgINy8ci/v1pkEOx9UZTq7PFyoiuFYHY/slJGjBq0VrE5zuw6gr873HJbY9PspP3QF0V7PHD3uxhXl/us30T6mDF96Hl9gfL2TIuIClMx3ljievn2BNllDjV+0mh4+OQ+riUkC7Lpr7Lla+y65fVrhcPIyd+q3iCTu0haMcoindRZU2qt1frP91G/8PVmyN
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:41:30.2901
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1238ed31-4b8a-4aa8-0506-08df4fc191d7
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[37.49.152.138];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR4P278MB364135

This series introduces an Ethernet driver for the MEN 16Z087 IP core
integrated in MCB FPGA devices.

The MAC implementation is inspired by the OpenCores Ethernet design and
connects to the external PHY through an MII interface. The driver
supports 10/100 Mbps operation and half- or full-duplex modes, subject
to the capabilities reported by the MAC. PHY access, link management,
and autonegotiation are handled through phylib.

The driver also retrieves the interface MAC address from EEPROM
over I2C, supports board-specific PHY configuration, and provides
ethtool link settings.

This is my first huge contribution so all comments/suggestions are
welcome.

Regards,

Jose Javier Rodriguez Barbarin (2):
  net: ethernet: add MEN Z87 driver
  net: ethernet: add build support for MEN Z87 driver

 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/Kconfig                  |    1 +
 drivers/net/ethernet/Makefile                 |    1 +
 drivers/net/ethernet/men/Kconfig              |   33 +
 drivers/net/ethernet/men/Makefile             |    5 +
 drivers/net/ethernet/men/z87/Makefile         |    7 +
 .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
 drivers/net/ethernet/men/z87/men_z87_hw.h     |  227 +++
 drivers/net/ethernet/men/z87/men_z87_i2c.c    |  240 +++
 drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_main.c   | 1539 +++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_main.h   |  133 ++
 drivers/net/ethernet/men/z87/men_z87_phy.c    |  673 +++++++
 drivers/net/ethernet/men/z87/men_z87_phy.h    |   27 +
 drivers/net/ethernet/men/z87/men_z87_regs.h   |   98 ++
 15 files changed, 3073 insertions(+)
 create mode 100644 drivers/net/ethernet/men/Kconfig
 create mode 100644 drivers/net/ethernet/men/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_ethtool.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h

--=20
2.56.1

