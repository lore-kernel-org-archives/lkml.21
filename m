Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.115
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796139732;
	b=NjhtthFYMhsbzrbrOKbNPn4IlqHVPJf38CvwEKRqcl6Dq8IKJtMjuxv1dT+dLNPnx5rF
	 l9oEquWRommoJsUUTkj1O73NIDdp+Yy3K8RM8+k7w08aaowaXua5e4UWfNsc4dANwTVrc
	 on4nC4ym/7Wdl3s9KxgHtNdt4nozrQB91OEpNLVuUs0cwz8v2Kod/uEDEuONDZo57elTb
	 3/G1FfMH0Cnl/h/vDnJ7NYy7QFLmoLHDpedaQDdytNWKyCnywKkEJBTpSAb5xuaHp3jkg
	 xW7P7fnmHrClpQX3aNlIEJQZttFLUu2pxdqJHWUP32SWiFzhga714Al9dKY/mBwgJ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139732;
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
	bh=WwH/EfBEeCSWa/eyz9TB44egkMMymCmryywzhYOLYL0=;
	b=wru9MiINo0icPweb7w2NJnJ1MxC1G3VWl05Le20Dq7O4R1WpBlIs8D9E38UU9U3tWCfK
	 7FYh6sU3y7eLHDrg0yBzOXqrwZwXgx9UT8f4QeIeZ2KUEAkADGAYa4R66v6qIGIMdb4UB
	 fA0OtUtnI6GegN4VSNj8Zc0xXkfhVMibYmLiTBGburb9+y/JyaTvosXiYMBp6TKA857l0
	 1zKp2830KmZCAk5KSdxnWQ1UKHCFYD+aWZ+yDzSD1EgfcsYY+J9mZb9r3zHzDW/PN3Guk
	 SyIqpQ/xbBu2czrSeSEDBVvtPKsx2Z+eoqjjvDl9uTEAaIE4TB/Zj4iYlT4A6Q4aXyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=kXsQGpru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.115
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11021115.outbound.protection.outlook.com [40.107.167.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701A5606A31A;
	Tue,  1 Dec 2026 15:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 701A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=kXsQGpru
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PpStVdPW0gxDpMCuEFRu0QHhuQAZoDzkqA3NodUzyo90JyM2rCaI2xAYMIIfp/W8MwpNFIiAtH/1A9l43PMfeorD6UhaR7/gCrIITJQI95HH7/qcsYZVOQCC0ud816XtdbbyoO+eAxL41RxSv9kWTZde/xs7CrchO1g3Fw4fUzUk4yKVCCv6xoUpX59z8Pu0iThbk2rmu7j2YNgPJiT6C8MRDp3x98nP29T1uocVph86IwcOb9kj+gpO5NOWNj9b3vjkOwU4KUjOhfzk/zuYZM9b1sKk3begOZMAJVn841e5GX99tgLbl1kPC8CRLVYqqlXPZZFnbgaKOellcYKTOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WwH/EfBEeCSWa/eyz9TB44egkMMymCmryywzhYOLYL0=;
 b=WFQKlcD524V8V7ZnYi7ZHmhKE35gRHWqMus0l+r46cuwOENQMaxPzDujFW9PyBbQPxwGNzw6BZ9GsSmsmTSJTqfJg3WiG1h/xQ3koDfr3VZlb9fE/uWMRfyQnQHO30O/SzYNKuqtjGRe8JI4+SdZoynr+DP0FxSrOBqfZUe+R6eMpMCxZr2u2KT5c690hw9b775bohMgkWwS+33uT+vi+A7RY+Ig7uKca84rtsER/++q2yQcF3PTNTnPreBC7lLdlaUSiNYzkrAHroCjF2lciiQulc4PG3eMGHPcgNWQ4DWEMrKZspUOhuupP65dLtModlWMmo5v+YpqXg6AtvtE1w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.22) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WwH/EfBEeCSWa/eyz9TB44egkMMymCmryywzhYOLYL0=;
 b=kXsQGpruITMynUnIrmpkm8db89b/A289gC0IBrdeyCWsi1wpOMdwHfnXy4MX8Zhy6TpzmhpJNFHGrJeSo6NJXv2UyR+70EpJRQeji71oDV6gLdc38UqUxPa2AUJtSYcIeaMgRdDLIfbp3eCTDRfYb7LPnex6Hg6d/RvyfzoAP/0=
Received: from DU6P191CA0039.EURP191.PROD.OUTLOOK.COM (2603:10a6:10:53f::13)
 by ZR1P278MB1235.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:6d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:42:06 +0000
Received: from DU2PEPF00028D05.eurprd03.prod.outlook.com
 (2603:10a6:10:53f:cafe::1) by DU6P191CA0039.outlook.office365.com
 (2603:10a6:10:53f::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 15:42:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.22) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.22 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.22; helo=ZRAP278CU002.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 DU2PEPF00028D05.mail.protection.outlook.com (2603:10a6:18:3::6a5) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Tue, 1 Dec 2026 15:42:05 +0000
Received: from hz-glue03.de.seppmail.cloud (unknown [10.11.0.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4rX6szTz2yfW;
	Tue,  1 Dec 2026 16:42:04 +0100 (CET)
Received: from hz-glue03.de.seppmail.cloud (unknown [172.18.0.3])
	by hz-glue03.de.seppmail.cloud (Postfix) with SMTP id 4jf4rX6D3mz246c;
	Tue,  1 Dec 2026 16:42:04 +0100 (CET)
X-SEPP-Suspect: 211fe2ea30a3490a9f85a818e5ac9f84
Received: from hz-scan05.de.seppmail.cloud (unknown [10.11.0.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue05.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4rX5ddMz20f3;
	Tue,  1 Dec 2026 16:42:04 +0100 (CET)
Received: from hz-scan05 (localhost [127.0.0.1])
	by hz-scan05.de.seppmail.cloud (Postfix) with SMTP id 4jf4rX4j2Kz8nYY;
	Tue, 01 Dec 2026 16:42:04 +0100 (CET)
Received: from hz-m365gate01.de.seppmail.cloud (unknown [10.11.0.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan05.de.seppmail.cloud (Postfix) with ESMTPS;
	Tue, 01 Dec 2026 16:42:03 +0100 (CET)
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazlp17010022.outbound.protection.outlook.com [40.93.85.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate01.de.seppmail.cloud (Postfix) with ESMTPS id 4jf4qv5Vplz2y2s;
	Tue,  1 Dec 2026 16:41:31 +0100 (CET)
Received: from DU2P250CA0011.EURP250.PROD.OUTLOOK.COM (2603:10a6:10:231::16)
 by GV0P278MB1980.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:6e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 15:41:27 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:10:231:cafe::2c) by DU2P250CA0011.outlook.office365.com
 (2603:10a6:10:231::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 15:41:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.222.204) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.222.204 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.222.204; helo=de2-emailsignatures-cloud.codetwo.com; pr=C
Received: from de2-emailsignatures-cloud.codetwo.com (20.79.222.204) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 15:41:27 +0000
Received: from ZR1P278CU001.outbound.protection.outlook.com (40.93.85.53) by de2-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Tue, 01 Dec 2026 15:41:25 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 GV0P278MB1606.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:69::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 15:41:23 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:41:23 +0000
From: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
To: netdev@vger.kernel.org
CC: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-kernel@vger.kernel.org,
	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>,
	Filip Jensen <dev-Felipe.Jensen@duagon.com>
Subject: [RFC net-next 2/2] net: ethernet: add build support for MEN Z87 driver
Date: Tue, 1 Dec 2026 16:40:09 +0100
Message-ID: <20261201154009.83819-3-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com>
References: <20261201154009.83819-1-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|GV0P278MB1606:EE_|DB3PEPF0000885F:EE_|GV0P278MB1980:EE_|DU2PEPF00028D05:EE_|ZR1P278MB1235:EE_
X-MS-Office365-Filtering-Correlation-Id: 89dd2d61-bcd6-46c7-8218-08df4fc1a6c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|52116014|376014|366016|1800799024|23010399003|38350700014|10067099003|56012099006|11063799006|261022075727099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 oBMrQds+ixl1Ly8cxBotXysEf/Adg/USEeZov2DLTEASQyOK7COuDkM44eGcShFiyGSt/5m944Gj94ISYS0vRcTXbsOnJeIqVmjE8Ci27D8reZYzKw+zOPweaRjaRHCUGlsoZHTQY6KiAe+A8nia/5uuQRSBhzt8Jx5/OwKS+WJKVINsuOPnz7SMhKnwsDywQ5cKNtjiT81r1EJYj3DVexCrvZ1i6j9gtntHB02tetYKp/3Fvid386xgPxIE6VYQ+9DoDL0lDpXW7b166XmoAnX65dkARgkk1ZOTLV+B/Ol1w357kEk4fJffSM6T7kMhCk5w3SaQS5XmXxXKjLwAuv62BwBXoMC4l4rnC5dAV9/o9xaoNZyjdYpLuRsUXtP56y6Rj4mJ7/nEBkHnnIkMJ2vMRdrOV/W8JVNksqy531w6CkG4d4g6Hfacr3X8boeGLy9ClRkeemWZxddx7Z/2BTfEFgFH0SdBrXRS3WzvmJW0QcABllPxdUP7yqe/yWjg4R8y0VHiz/T/64FjC1w8rxhn9ip8aOMKrQtslGG8sCmwHCQQaDTwXV8DHTSjquuSy5QJ0TtLSaBkOF/1Av01BI3obb8BoHy0+Ch8uGJ1zt4pJT/MWyPvt2SUXnnr8F2JvxINcRz+4ebxVhpmREFNY+TlknOmfKGcr8TuhithlkNWt2tg5HiOggjoaEPxOUthcPxfz7+/6qZNSFwMj02ArinrCUUVIalhCn3KtCJZgjE=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(366016)(1800799024)(23010399003)(38350700014)(10067099003)(56012099006)(11063799006)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: Szb0nj7XAlRQzafG9WjJzn3YoE2D36EcQ6//AEO6OiAhgL80FIBO3uwJY1imVzbXJ/1c+T/NiGmBYiaAAyy/gHF8SNeDRTHUfbwXN7/vid9bKx+FYeZLBvXW8y0Y10gq9EvhmreLwR3sETD7p+wapTz45Eexqnx7VQjRWIKAOj0WR2TR6NQAVC5xttWk7MgERUyPI8sgKrhaj4bsYpd7FHwZVHeuyFpfoWEWtjP5pDcabG4zy4xx7igQYUi55xvvF/Q/vlX4EpTr9qYhPbYT/ERxHRATfbQ+yZ5Ha6M1dbJEmE6EUGGCkBe1MpGBQwmV/AsnQ4U/tYxZRXLx0MmUAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1606
X-CodeTwo-MessageID: 42e91a52-7110-44f0-99e2-be3279f32da4.20261201154125@de2-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 108170ce-981e-485b-a8b7-08df4fc18d9b
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|36860700016|23010399003|1800799024|14060799003|82310400026|35042699022|376014|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 TjTY1StYBKBU6/o/jbZA8zvb5BvUsA+vkRGLW+c+q6dPRf2sydl+s9U6QwBGtB5w+B2/cWrpMjgS+M0YyRrf2MPxBuClYcPh5ZlniqhoEMpHpUEdFnEQMFcEq51sKz3ro68hd71xKP7yLqSU/W2u8hAfznAaH/yV/1VwmXye9gy8p0IfW+kP791Sr61T3KJzDjLy+FbdW5bFNmDP+aUUJ7rs+0oUf/NDDSOcVipC18R02FdEklWY74UXK+LgLtXmzqXokbDYUM2F4l8yledeGrwVFZq4mIvmY3yBBoAGC2lrKq392AEzoFiAlUVdPnagFOWSqwkzIZsj1natUgN+BVcLzCs37IIk+kzFZmrlNPdzxhV0ZKkAZISOsEQzL7DsB2fglMKU32rJDSZ97JTSBdU3tdv/uB2I6okTz7ZtLZCC03+/2mhbNnB2XwWW4SnRVfR/CfrlCje0NyAgKotzaki2HIWPsbHAhKJ/zJEGxd1B1caqF5tyrGCZrgXhLhMMxas1Whwyv8O3cYpMzuZmHdPwPVMziPw5vEJYAqM1m5l8XLYRhgkZ4CC1StKRiVE0erKwHRip7CyVEegxOAsovJVPJmvYykuie9IuIvpOR7/VMy1zXwaduzbKXEE42ADMxeN/igiknn8hzWwBl0gJ2rB/3yY9Z+PAjI5jIsNGylcDIQoMWPyCLQR5S+CnQVuisstDPHVBGzEGlQYcsPBn/A==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.222.204;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:de2-emailsignatures-cloud.codetwo.com;PTR:de2-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(14060799003)(82310400026)(35042699022)(376014)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1980
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.22];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.22];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D05.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	a1798f48-9cdb-43e2-2ed5-08df4fc1901c
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|82310400026|36860700016|35042699022|10070799003|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|5063699009|261102123227099003|261026121527099003|261021121427099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	tczklzVcvuo74jIfE3jFDVdSCJJu+aJRRaOEBCJLCRHOa7tHdNEn4BMxwbQfvbcb8o39fS+U8YluEsPaxW+0eBfHo6GE7mEnIjxCQj7f1veLKZfBeqEM93bTj2mhN99w2AZLYs0TdCHmMx//L+gVnE9leuVlV8jMUxA1cmynfG7P1qxQ3LK/jXCBoTRbGAl2lJfDk1HdVBN88jq5jHl44hxQ+2aD2gKHskRqOF/CTd7Kt0+Lp89TKLgR5WXCkYIwoBR2Cra2UOsCdYVMThBNYZcS3jdiUdAxtu/mWfH3bu0DxvVelWb4t8W3w9PhedLvda5uT4Bdx5WgY4KO9Jyqa4pjPMfYPqURRqt25rXU1iMvEd7m6EjAgfY4/J9FF+effVkqgPAhIdcT+wHBvyHrB78IE9CvIqUKbkkmOKUI0KVnvBQyaYA0H43Xan0o08hIBJZxXKNctPvtQrzAg9KxKxQlrQlaJ57Pp8a2m4TrqPPEEVAD3fYDSo8/63Fca26F8xcpgNspUeXLE+KMkcx8w7Nzw5fR3SWFR/S0eZQTQamiq1BByxswmFLSPltOqNph1RpkmeBiMwYtrWElLSzzFVbu0JLR8onSEJS2sdsvGkP+j9dOk8RLQywWKk+0dVdKRtiMEqWn/bpkTsQLuz3tz0Myet85jY/RJmX1LsglbE3J3r+lm2h+BxAGmDbDzpOsm4l5zitVqKhCaDlEqA3AgJvdOgK1fFFb3cfcQcsTxi5MG2Ivn0RO7sB2ka4KbXNiLeEkiZ/IOxsSYx8dmSM41KnkWVaxUa3D8Y+8r0+zxQN90S0gi215c/PidtCyvAQZoWg6b+yXj9OoNQOIzbmvIvdtuIm4ElJCs76FR5LVraZ1gyJToQzX5GA66or7+3GPDpKA4OnkbpLQG/gYC41lRnrbc+y9We6Vj4USp41DH1MC7yJy6cUS4jNl9R7tKHUp
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17010022.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(82310400026)(36860700016)(35042699022)(10070799003)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(5063699009)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	n+2Yu6R3rJFyXmOvpMh63bXgPrY+CB88HHB97JjCQoaMW2UcBEAGFlOjZlbBZScDWVzcE3CBTpD14A3VaFZvmWcSpz/aMaBkBMx+uS/ru48sv3uohyfosoiWWE4Jaiqg449/wSbwCI2Nm3pUYMrpgLqwhOX+A3ZqAsbZEu/P7r5bvCMeNXbEiJMw41LbHhfz3Z+NRqEkuhsYCNCJAC+RHUeGB4FrUX6X/lxm9PbJvDI0irkgI5EixIfzC2ofbCtUZF18gy6MNzvZQvPNPw8VcLcpUpgV2siAsFHnP7bcuBYMDO4UwvCtvNzxHvRlJf7WNT1gT0sA7wwJdJMmA6D9qTfa0vhrEISyNUza5bgONgGQNmiF8TvBrDYodfTFZk8cg34EwsHweTQJqa4GF9Hx6zh+sEL63onQaRz0mBvBW/2gEGk+NAMLj2lIKKUk3MUy
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:42:05.4300
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 89dd2d61-bcd6-46c7-8218-08df4fc1a6c6
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D05.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB1235

Add the MEN Ethernet Kconfig and Makefile entries and hook them into
the top-level ethernet build system.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/Kconfig  | 1 +
 drivers/net/ethernet/Makefile | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/Kconfig b/drivers/net/ethernet/Kconfig
index c2b0161d0bec..15ccaa66a3d4 100644
--- a/drivers/net/ethernet/Kconfig
+++ b/drivers/net/ethernet/Kconfig
@@ -110,6 +110,7 @@ source "drivers/net/ethernet/litex/Kconfig"
 source "drivers/net/ethernet/marvell/Kconfig"
 source "drivers/net/ethernet/mediatek/Kconfig"
 source "drivers/net/ethernet/mellanox/Kconfig"
+source "drivers/net/ethernet/men/Kconfig"
 source "drivers/net/ethernet/meta/Kconfig"
 source "drivers/net/ethernet/micrel/Kconfig"
 source "drivers/net/ethernet/microchip/Kconfig"
diff --git a/drivers/net/ethernet/Makefile b/drivers/net/ethernet/Makefile
index a306dae23bcb..84cdd52cb1eb 100644
--- a/drivers/net/ethernet/Makefile
+++ b/drivers/net/ethernet/Makefile
@@ -58,6 +58,7 @@ obj-$(CONFIG_NET_VENDOR_LITEX) +=3D litex/
 obj-$(CONFIG_NET_VENDOR_MARVELL) +=3D marvell/
 obj-$(CONFIG_NET_VENDOR_MEDIATEK) +=3D mediatek/
 obj-$(CONFIG_NET_VENDOR_MELLANOX) +=3D mellanox/
+obj-$(CONFIG_NET_VENDOR_MEN) +=3D men/
 obj-$(CONFIG_NET_VENDOR_META) +=3D meta/
 obj-$(CONFIG_NET_VENDOR_MICREL) +=3D micrel/
 obj-$(CONFIG_NET_VENDOR_MICROCHIP) +=3D microchip/
--=20
2.56.1

