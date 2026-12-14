Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262193;
	b=KY1gvnAHTna5SYtNW9r7TrNmzAkggG2PijW9PeC14e7S0fYajjBivv1u2FtvKc28dZ0G
	 fB149Mld5aBKfN03sH909Sv0fVZvI3LoyKpXNk7UwPVEYC1DBg4qZWULEl6J62+53WIyb
	 YitZAtaYnywM6GHzqJXXPYkeUsFHqp0HOMYPOE7iFoMoGn74JchKqMVPRENiTtvAmAABF
	 ck5lzr32FwAkm9QRoV1jJT0aKFIsCFRTVC8IHqUUBe00s9DF+xjiy0X86ty9Fm4nPXqwf
	 JU3JhTeHpoQXmwsXzcabS6D3xwdbvcXDDVIESOfGptNxFfrpSzVZGxjGFWv/x956zRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262193;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:X-SEPP-Suspect:Received:Received:Received:Received:Received:
	 Received:X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Received:Authentication-Results-Original:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=HzAWrLp0+JL6Ftkjp4cc+YOgSKMEWBNACtF9EOQXCdY=;
	b=JiSkh7oqg1lYdCSGFxF5tHxQ8VOeiGgh/p9rdvGIQCXYhH4BFp3BIaBRqNKxQpp6lp+V
	 uuqIejd3LRF5LM9zEDJcAOQRilKo6bsK0JJMm1amupZ7AagXARjVIE5PlYqkxRcej43B5
	 0VE8PiiG4e5/9BdJ2j7PSqu3p6uNZBlvznGiqscyGhMZimYYpodFSsCeihJat2ZKoSo6/
	 hFXxGDvGFPphLFSKKD9doOWFx6y8RKhQ7GLllLCYehRNlswnC4o071uvihz8nwENjCExA
	 1Un8h3N0vab+vF4EHEeCy1VF/1bsHZtMjlet9cleW0rcCByKdbslDRN5lQ8Qi5bIb+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=rIbS1juY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.86
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11022086.outbound.protection.outlook.com [40.107.168.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE5F606A693;
	Mon, 14 Dec 2026 15:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCE5F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=rIbS1juY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9XgVZ6UrSbpDC8YbyK+JAlM/uZVDPocVe/ai+DIAY2ZEbE63fbbAUAMao5RIrFEUF/uCwndon6MoTMZjMOxpjdwf32PNnrgVLOQk9mXTYmZ27WOFRQ8Ans9HkUTq9x+PpfIjabs45a1Ba4TNKuFUp9f7hbAujkaz8e2TpqvB+5xuCgQfU16b0aNRcmFU5TfK1q/+wS4T7wptxcz38w/xC9m/tvpTZP7aFCVqCKuFZfXTzcQGEIOZG1eLu1JuplNm7VtmKVhgRW46Sg0wuAKTQ++p3SKRU9f+IFDpc5zLXWnhnamXlUfS+tp31RSobbtdOkmK8PqY2jayeGFZMcSGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HzAWrLp0+JL6Ftkjp4cc+YOgSKMEWBNACtF9EOQXCdY=;
 b=WeintT2FMmMok1cVsy9SIYNJOLK9XdhNY/IDfR40AQDRc/cpFJmK7bnKS1lPcvm2TnYXfl1/67fWkhB6CwU3zwuSzKf8EzBv0dmvAPArp3rvz/tmWFi3n9SmStyfRYCyew5U72u0KIubrsPLnOeTPzEaJhTIatBPvU9QaAjvMnOo9yZ0H1K16RWymVYsxzhamGJUbPK+umhlkklQauCNk7s4+npGyQM5qaP9groH+8sTvixUVXtcEatSwSRRJvLK1Rbxt5rFk2nza91HhpPP0QH1OR91OOg2wXfTU9FkTwOsfPSvF/UOg+d3V6DrqWVmFku9VByyx9RHr8iyjxZA0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.55) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HzAWrLp0+JL6Ftkjp4cc+YOgSKMEWBNACtF9EOQXCdY=;
 b=rIbS1juY/U1D/NGX3UZ71hVm0lNT2XzwM4eUEnnNvkSsJutJanXGs/T8ItYF9CaXEuFAKzbynr6Jv5Qrn+DVqmWDRc+kLG4tPjVK7tpnhSTmfhzmtLRbvLmxElvcrjy+dBFUPpcyPBb/Lg7Pm45gOF67MDVr4xXdrJeIoq/Ss3s=
Received: from FR0P281CA0215.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ac::19)
 by GV0P278MB0829.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:50::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:46 +0000
Received: from ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:d10:ac:cafe::a4) by FR0P281CA0215.outlook.office365.com
 (2603:10a6:d10:ac::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 15:29:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.55) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.55 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.55; helo=ZR1P278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 ZR2PEPF0000012E.mail.protection.outlook.com (2603:10a6:918::126) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:45 +0000
Received: from sy-glue03.de.seppmail.cloud (unknown [10.80.0.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yK1FKtz2ygL;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
Received: from sy-glue03.de.seppmail.cloud (unknown [172.18.0.4])
	by sy-glue03.de.seppmail.cloud (Postfix) with SMTP id 4jp3yK14sVz3wn1;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
X-SEPP-Suspect: 265188a9e2ba4d3792bc5f4609e658b7
Received: from sy-scan05.de.seppmail.cloud (unknown [10.80.0.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by sy-glue03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yK0q8sz3wmp;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
Received: from sy-scan05 (localhost [127.0.0.1])
	by sy-scan05.de.seppmail.cloud (Postfix) with SMTP id 4jp3yK0L9cz1XjQ;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
Received: from sy-m365gate03.de.seppmail.cloud (unknown [10.80.0.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-scan05.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:44 +0100 (CET)
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012055.outbound.protection.outlook.com [40.93.85.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by sy-m365gate03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yG02wmz3wfY;
	Mon, 14 Dec 2026 16:29:41 +0100 (CET)
Received: from DUZPR01CA0236.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::15) by ZR5P278MB1909.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:b0::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 15:29:36 +0000
Received: from DB1PEPF000509FB.eurprd03.prod.outlook.com
 (2603:10a6:10:4b5:cafe::4b) by DUZPR01CA0236.outlook.office365.com
 (2603:10a6:10:4b5::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:36 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 20.79.220.33)
 smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=bestguesspass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 DB1PEPF000509FB.mail.protection.outlook.com (10.167.242.37) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:34 +0000
Received: from ZR1P278CU001.outbound.protection.outlook.com (40.93.85.54) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:32 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:31 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:31 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: dev-Felipe.Jensen@duagon.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mohsin.bashr@gmail.com,
	linux-kernel@vger.kernel.org,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
Subject: [net-next v3 3/7] net: z87: add hardware access helpers
Date: Mon, 14 Dec 2026 16:28:51 +0100
Message-ID: <20261214152855.68066-4-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0073.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::6) To ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|DB1PEPF000509FB:EE_|ZR5P278MB1909:EE_|ZR2PEPF0000012E:EE_|GV0P278MB0829:EE_
X-MS-Office365-Filtering-Correlation-Id: a92f8934-eb4c-4f92-0850-08df59f71501
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 SYkQgfRqnmAKYu/Nc0QC4On1AHxhAXc4bNY8h0uO4KMWbmGoMXgfDq0mSWYIdtUa5fXvLQCTvcEOk+v5TCvjDdyaiZ1C8StKu+A8usVJLBFlEiE6muNkAI1kRwYgzLHRBi8cfyhqDpOPqgfwYAdKR2Uvr7zdb5x7lYVZ0OHNOA0JhUq/6Vf+bPrw/Zs8CM7qQelfIG+xRvQ6S0WKr8m8ula5lX1Klh8BZeuaASLWO4X0Pw//3wo5UEEgSaYm+ZEF8rF0YpHiHLmjGlU+c7b8iGbvMvpsCJ/Cn+t9dz4Wz2E1+33IK9Zby5rdN87b5HzmN0dE20ciq+6uLi0R5oh5IO7pG6WG4jzDZYHgu924wPYQzKWVJrjMEm+yw/BnJp+vPuW5RVPU98+jTHoUsinKUgGdknuWDZ4dRSFXuqSnBmOoPH0CTZwiveZkDn51DWjhU97DV59mcBeKTdJIFZZbg+6/xtm7LdeDqu7DCJtk1BQBPNv6JJwPmwncE0EkTu28vU6Ihory4aN+rU4r8eNjaWhuNAALYLmsv1OwvHhtYzJZFmCo+8FiWW5WS8THcHlZVSNS4RJWsQFp5RGJXYKnAPg6IIzyLjzMSrd0z1WwPCY5saGXHUDFvNC98NhnkG5PUNUQxLHTdEi+pI/HVS6gTuUYIOYhzUA9omTfEUWyYsizaRdNKYnF5omO1j8FJUqqOXqMPTspfSV9NQHNdRUJIOpyQE4BYnMhIXQkkVOIxgA=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: Vvth5z7FmtQ4uQYcIEQCuX6IVF3Ucz3OesWfU2Wk4Pmhop4U+PeodPPV0tOzlEz9h5zS1OYKuxhfgqkkMrxNOxlI1CCWY/96WEixE0gkGXj41GsmmrbZKjh0uq4+ckEiZDbOPdetv+zwJZRjgRNFHZOLHpS8ayYo8DQ7Xpp/EeFLl+VsiE0aVoejGm1Osl3jUjEdW2KX2TSzAgHSWD1/PSHp6v9TBirBI7aarKKL6ffjat2KIqE3fAIflsphogwP1EKBOh2kEwRiU1BjjD/DKAtUOj+oJEJleePgMvHo4XDrArO/oOQAeb0OaV7jCXiP8NYFFXz1J1M6V1srjbtM8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: ae509294-1a55-489c-b94d-75bbc6cb6976.20261214152932@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB1PEPF000509FB.eurprd03.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 a0105448-c41e-43e8-16a6-08df59f70c45
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|35042699022|82310400026|36860700016|1800799024|14060799003|23010399003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 MXIkxOXY9tBU3FqO9sS6ANmJjPte1uMs9bleDVwNhB5Ez/tEIx6+CwIHfFTXx557gB+ydqc+edFwBOXG1NyAR+v6/gZLaF5W3B3FkRMArDnmrwOOwCTxqJbGM6naeinMPHqrnk+mmcYIXGbEAu6oERdO7KzoWqtyiYAbNFpvQbr41AP07hDgehurKYBkzi/1RIOMa4mZGX/weHJLOJItiYxyEDEnCa2cI3FGV1YumhUCFwWlmTOR36fNMg9a25j0K5EZcXvKbegH9tkMEAAEczb99rkfbMUAh2rVxVAVYpjg5VzRj+Ao/9Z2lpxcFyiq9pUxq5DeUAZ8K/02CieiKuT0sxVHrFtZhsPxlASVWrfRvAC3nXBV48OHmm7xn4glsiHROUok5VfmE6Myy4toUGpAZYdgMelG5PD+/zI7P6YVlViO63Ng3m3lIJ+0KCh35SN7+Mm+BMlA6Vm1CJ52xKvOREyR6Cr6oBKirJNo9zIV+d/5N8sHyks/ZuUYAD9eFW/TLq0izjerE/nzl8uczla20j1vcvM0s3up7+8Ub+0vJ4SXclcLYJRNa+4kH2pNb9MB3rDRvpFgSzwh64LM2omvooWyh0aeVQzhYtRZNIxalyg7err+rVGx7Hqn4/7oWzEh4ge/goXJNGC1xCaBmgzzFMsHEjNuX8/uG3ag1BuQwjAlcvJnrVVQHNY+9gbLUEpCv1HvLS4uDUr3G/A/Gw==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(376014)(35042699022)(82310400026)(36860700016)(1800799024)(14060799003)(23010399003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR5P278MB1909
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.55];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.55];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	6a76303c-e4e4-442b-dc2b-08df59f70e9c
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|35042699022|376014|36860700016|82310400026|1800799024|23010399003|56012099006|5063699009|11063799006|261009223027099003|18002099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?9K7E/qzu7CxVZoJpw0Ei901Ge0LPYH8etE1+DbJ4XVsE2bzaQjtCjCqeiRCs?=
 =?us-ascii?Q?WSXY2WL9Zr1CkTamawMDDRHuyPDb7YijsiuCCsWC7IC005WKMI97a79p4fcy?=
 =?us-ascii?Q?zEFldq+iWrFZlWuzlcpK6jqyXFE5Wi7Cj5muGhPnxC8dn8RsWzIh2+qO0fmE?=
 =?us-ascii?Q?4HA1vrJLqeeK92+379b1L8ujS0te1ys6TgABduNkvReEGkJi3gyEOor0RGXa?=
 =?us-ascii?Q?AJHjaOcbh8nAQVh4sIAPhW6XH8gEuLHB8VDrk4PAq21SIwl2pzeZ9VEyDsn3?=
 =?us-ascii?Q?57VzSiSu1r8fmYXhKOycQr+ySZqt0m0SdznTvxP1i6Za6qsyL9o6aiJTiEMv?=
 =?us-ascii?Q?S/u/QYLBCfNS3AsW2oHQSHXQC1KNLHDmBehGX/JzWc1UgeITJAGrqLoPnWBO?=
 =?us-ascii?Q?X/hAwI44hkfKhhkS8RxWrbCFtUzG/tB1ngeBmX378HFf7+8u4NCkexCG7Yb9?=
 =?us-ascii?Q?OtUSmXEtdCxp6bUH8Va/duh20VZBYL3lIvwaQMXPgM57JxpmmOW4brVXsBYy?=
 =?us-ascii?Q?AWhGqTtHO7vRXZuGdMtc2JoyBtojemmPKNkxy0wO0XFIXGBZ2HuGIqhbKNtj?=
 =?us-ascii?Q?++1/aqw1jB+s3OjMG+xZGF9TOHQ/2CfNKShRSCIQOWgOfUSMjHmLejN0AzjU?=
 =?us-ascii?Q?XAh5OqgNCfbUrZM/oKN0L6TqV06F1ZXhQqx3PNpHHbvdeJhrSaA/5L9aa0Tk?=
 =?us-ascii?Q?n/jPGCPA6TWHGpaIg74p7AipoptJA7DQHve3a5784Hmp12qSucrOCBNQGDpA?=
 =?us-ascii?Q?J1zLNTvOyTbLClOgwtt1ARMEwYym0GIIMyz1OvwL9zUUIgDsapmi9O6weEAt?=
 =?us-ascii?Q?iT/XW1agtwBUHs+UjiM8vFSC7M0c/k/b0sXLqF1QUjf6smliyWCpfdk2v3gk?=
 =?us-ascii?Q?ovnLIucMyXzLk6tA7xdzywqYiY5rBDzDhkdouajLOCEwfDv/RceHj8WJbr2a?=
 =?us-ascii?Q?N1E8BIILLTXUGSzI+hYhGyvYEebIx3IWWu/Z4WpZKImsRHwb2OeE4UpFyXdn?=
 =?us-ascii?Q?XIy4ZkLnVim2DdyxJt99R7PCxS6mWcnCF8ZRMlf9sIKCfYE=3D?=
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR1P278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17012055.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(10070799003)(35042699022)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(56012099006)(5063699009)(11063799006)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xLPzGMUoZg34a5v16Yg4OIPCiJfH5FcE0jMRLNUEauasyqfa8KX+ZCFYDeDE2YyB30FVVEsTmSFNWzrh+XBP2SXlG2GdAHvBQD4k1qmWzrblqaNyD9E3s2oX79uZIi78u4znH1yQ8j3o+dY7MJ7GytDL6z62wjyuEwOELfUkrYnt88qCvUyX329shTbDBXvaiX+VYXXLLnsX4OEn5cvTdAcBhcIJyUVb6u629esiWY+Wahgh7Si9HBT2OmWPgnU7iFaeii5sttL2X/MsTy4izlTdBp4Xsa3IzYd5FShOiLMrgkDsYuTBhtinlUt7UEBDuL/SMYZr8TC8qjTokg0QCJ/P9ejSfHt4A8qzaq2QF2waPMkXGlCsqMjTFxTAwWF43GX/A0pIdmq4DWn/FRaUUd5HDsXt2SEKW+qBly0ffYmmJIs1/JL2w8srqK3WIQPx
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:45.3340
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a92f8934-eb4c-4f92-0850-08df59f71501
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0829

Add helpers to read and write the Z87 hardware registers and
to access the transmit and receive buffer descriptors.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/men/z87/men_z87_hw.h | 217 ++++++++++++++++++++++
 1 file changed, 217 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_hw.h

diff --git a/drivers/net/ethernet/men/z87/men_z87_hw.h b/drivers/net/ethern=
et/men/z87/men_z87_hw.h
new file mode 100644
index 000000000000..b52a6068ac7a
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_hw.h
@@ -0,0 +1,217 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_HW_H_
+#define _MEN_Z87_HW_H_
+
+#include <linux/io.h>
+#include <linux/netdevice.h>
+#include <linux/bitfield.h>
+
+#include "men_z87_regs.h"
+#include "men_z87_main.h"
+
+#define Z087_TBD_FLAGS_MASK   GENMASK(15, 0)
+#define Z087_TBD_LEN_MASK     GENMASK(31, 16)
+#define Z087_TBD_LEN_SHIFT    16
+
+static inline u32 z87_mmio_read32(unsigned long base, u32 reg)
+{
+	return readl((void __iomem *)(base + reg));
+}
+
+static inline void z87_mmio_write32(unsigned long base, u32 reg, u32 val)
+{
+	writel(val, (void __iomem *)(base + reg));
+}
+
+static inline u32 z87_read32(const struct net_device *dev, u32 reg)
+{
+	return z87_mmio_read32(dev->base_addr, reg);
+}
+
+static inline void z87_write32(const struct net_device *dev, u32 reg, u32 =
val)
+{
+	z87_mmio_write32(dev->base_addr, reg, val);
+}
+
+static inline void z87_set_mode_flags(const struct net_device *dev, u32 fl=
ags)
+{
+	z87_write32(dev, Z087_REG_MODER,
+		    z87_read32(dev, Z087_REG_MODER) | flags);
+}
+
+static inline void z87_clear_mode_flags(const struct net_device *dev, u32 =
flags)
+{
+	z87_write32(dev, Z087_REG_MODER,
+		    z87_read32(dev, Z087_REG_MODER) & ~flags);
+}
+
+static inline void z87_enable_irqs(const struct net_device *dev, u32 mask)
+{
+	z87_write32(dev, Z087_REG_INT_MASK,
+		    z87_read32(dev, Z087_REG_INT_MASK) | mask);
+}
+
+static inline void z87_disable_irqs(const struct net_device *dev, u32 mask=
)
+{
+	z87_write32(dev, Z087_REG_INT_MASK,
+		    z87_read32(dev, Z087_REG_INT_MASK) & ~mask);
+}
+
+/* Generic BD accessors */
+
+static inline void z87_bd_set_addr(const struct z87_private *np, struct z8=
7_desc *desc, u32 addr)
+{
+	WRITE_ONCE(desc->addr, cpu_to_le32(addr));
+}
+
+static inline u32 z87_bd_get_addr(const struct z87_private *np, struct z87=
_desc *desc)
+{
+	return le32_to_cpu(READ_ONCE(desc->addr));
+}
+
+static inline void z87_bd_set_flags(const struct z87_private *np, struct z=
87_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	flags |=3D FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
+}
+
+static inline u16 z87_bd_get_flags(const struct z87_private *np, struct z8=
7_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	return FIELD_GET(Z087_TBD_FLAGS_MASK, flags) & f;
+}
+
+static inline void z87_bd_clear_flags(const struct z87_private *np, struct=
 z87_desc *desc, u16 f)
+{
+	u32 flags =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	flags &=3D ~FIELD_PREP(Z087_TBD_FLAGS_MASK, f);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(flags));
+}
+
+static inline void z87_bd_set_len(const struct z87_private *np, struct z87=
_desc *desc, u16 l)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	len &=3D ~Z087_TBD_LEN_MASK;
+	len |=3D FIELD_PREP(Z087_TBD_LEN_MASK, l);
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(len));
+}
+
+static inline u16 z87_bd_get_len(const struct z87_private *np, struct z87_=
desc *desc)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	return FIELD_GET(Z087_TBD_LEN_MASK, len);
+}
+
+static inline void z87_bd_clear_len(const struct z87_private *np, struct z=
87_desc *desc)
+{
+	u32 len =3D le32_to_cpu(READ_ONCE(desc->flags));
+
+	len &=3D ~Z087_TBD_LEN_MASK;
+
+	WRITE_ONCE(desc->flags, cpu_to_le32(len));
+}
+
+/* BD offset helpers */
+static inline struct z87_desc *z87_tbd_base(const struct z87_private *np, =
u32 n)
+{
+	return np->tx_desc + n;
+}
+
+static inline struct z87_desc *z87_rbd_base(const struct z87_private *np, =
u32 n)
+{
+	return np->rx_desc + n;
+}
+
+/* TBD accessors */
+static inline void z87_tbd_set_addr(const struct z87_private *np, u32 n, u=
32 addr)
+{
+	z87_bd_set_addr(np, z87_tbd_base(np, n), addr);
+}
+
+static inline u32 z87_tbd_get_addr(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_addr(np, z87_tbd_base(np, n));
+}
+
+static inline void z87_tbd_set_flags(const struct z87_private *np, u32 n, =
u16 f)
+{
+	z87_bd_set_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline void z87_tbd_clear_flags(const struct z87_private *np, u32 n=
, u16 f)
+{
+	z87_bd_clear_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline u16 z87_tbd_get_flags(const struct z87_private *np, u32 n, u=
16 f)
+{
+	return z87_bd_get_flags(np, z87_tbd_base(np, n), f);
+}
+
+static inline void z87_tbd_set_len(const struct z87_private *np, u32 n, u1=
6 l)
+{
+	z87_bd_set_len(np, z87_tbd_base(np, n), l);
+}
+
+static inline u16 z87_tbd_get_len(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_len(np, z87_tbd_base(np, n));
+}
+
+/* RBD accessors */
+static inline void z87_rbd_set_addr(const struct z87_private *np, u32 n, u=
32 addr)
+{
+	z87_bd_set_addr(np, z87_rbd_base(np, n), addr);
+}
+
+static inline u32 z87_rbd_get_addr(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_addr(np, z87_rbd_base(np, n));
+}
+
+static inline void z87_rbd_set_flags(const struct z87_private *np, u32 n, =
u16 f)
+{
+	z87_bd_set_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline void z87_rbd_clear_flags(const struct z87_private *np, u32 n=
, u16 f)
+{
+	z87_bd_clear_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline u16 z87_rbd_get_flags(const struct z87_private *np, u32 n, u=
16 f)
+{
+	return z87_bd_get_flags(np, z87_rbd_base(np, n), f);
+}
+
+static inline u16 z87_rbd_get_len(const struct z87_private *np, u32 n)
+{
+	return z87_bd_get_len(np, z87_rbd_base(np, n));
+}
+
+static inline void z87_rbd_clear_len(const struct z87_private *np, u32 n)
+{
+	z87_bd_set_len(np, z87_rbd_base(np, n), 0);
+}
+
+static inline bool z87_rbd_is_empty(const struct z87_private *np, u32 n)
+{
+	return z87_rbd_get_flags(np, n, OETH_RX_BD_EMPTY) !=3D 0;
+}
+
+#endif /* _MEN_Z87_HW_H_ */
--=20
2.56.1

