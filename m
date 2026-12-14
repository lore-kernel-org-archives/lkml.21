Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262185;
	b=D95+NqZLNzmwSmr3napgiUv4lg3qosRyUDdJZESMyw2UyGodAR32pax3ak2MT0ILAxdR
	 STrxHTrGWxVmFcQINH5UZb2udXwgpnj46dOJNE5FqocnHU5/WTUpt3eGCzg2VThqaoWJC
	 McwzksGtZ07itblMulaOe6I38+tb89/MP6FdAYaqGLtvKjcmo8JbrDlEsoxu+2A3mOkKE
	 nrvyru44eMPiCr9tvr+uu8Q22qyvF3MvlCM5ttt7X54XzfjTjXIezWNnLATO0quogfns6
	 ZiCRBVTToi+O5a9zOV14s5CaetO4HBQZIO9aCsYLw4QLl6f5xqBT36eC+m8F7JTGu8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262185;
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
	bh=bzbYsiqhWZtydKXJzDriKhra5kKZkYFVNUiRQTltKJQ=;
	b=snuTMejbBdmjgM+TJdGbP3+5TfbpJn4PdmMjr4YFYQggEfNd6lmE3vRXescoATi3PmnF
	 h+HdJQnqpzoG03C1gn3ii2NkihqHu7M5kbBaDeQqHqtPCN349GTAmYvZjRpf2aKoc9sIg
	 xDrPjv8bGhcG1H4f5GNRLPZbZRPNLRxgxsUj4MIaAqBTqAMelE+2WsAsPBc8G3Hs24FNr
	 Vl3ZzPQNnD79fxi3g6NLTNVNEXxT5a5hkItsMp22yhYkVhWk5ngOA9KINmTFWtu4vvY2F
	 zz7cNUJfPs6v7u4bGN7/mgmQPAt8fXH4Aaexj14YMR2eNQGt7Hrdog/o2obBraUXnFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=CAAkDB4t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.98
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11022098.outbound.protection.outlook.com [40.107.168.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA7606A330;
	Mon, 14 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BA7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=CAAkDB4t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qtYUqahJZvNMvhmjRyw4nWXX2xplDK7yAUx5Hui6/Inypr8vvi8chvTcmcpm9yqHckHxAEqIC4aZAhr8J4EvVpmJ6Eeg0TA0A8UeSRWMyZpVMPeKVAZOmrvZjYSjQzbHXAeERADIg/oRLyWto9Mv8ofZJoIjx1NyxTtF66fr+M6BV/Lw/2Qxl1dO1Id6tMJiD/KSw56RbcsfEYfqbzOfG2mh/YIovMNOr/HfWM+RJxq2SIr1RBOqAsaBGNUo5B2IgDVyE/JihbEIFMstASRXgVrwNqq9YbctVi/nNGXO01yNASdlSVAtXK8NyCshIlCzjzARlHblD+mUEGLo/HDmsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bzbYsiqhWZtydKXJzDriKhra5kKZkYFVNUiRQTltKJQ=;
 b=roa2Sk5VLnzbZvx322SJ4yYn8Lr+lmCMbVUREW4iY4GQBqPeW31nIvSLezVtOFKSpfLsvpS/VNkv/TEoEhNuEnmJ1YhdNjq3IkIbuY1EeMTomzvRpi/+tj+0oZQiwEhWhnhRcM1zqbcCC/HrZfxRJtPIvFDkddef1nAig8qDbwsb5xMPrmIVBf4ugPUkDZfTkr7eTml8irdUFl+0KPM6wMamGTQ47iYheBj9xd4mGdP9h4ac4lQErr/RFdv6z823ajvg4MCsgyYuJsdU4b6cbweoCdpfN2nh2jBObYcKK2zqJE7LIaP08QazHODkbm7j05JufivAEa2exxEZIWfv8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.21) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bzbYsiqhWZtydKXJzDriKhra5kKZkYFVNUiRQTltKJQ=;
 b=CAAkDB4tdwlnRSP28HU6UQuU9yu4yVgI7GImKJk/Wdoc7xLUGw9HLD5F6ce1AO4RzZ8YoDhszBXoxyJENPPi5haYVguc9Cs1lLb83sHkmSyMQ4muUyWlVwFjR5Ry8ur+pP7WMXBKx2m4aPhno9CS9KbbvVy5zQA9F9FsnfC5AzA=
Received: from DUZP195CA0014.EURP195.PROD.OUTLOOK.COM (2603:10a6:10:5bb::35)
 by ZR5P278MB502593.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:104::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:39 +0000
Received: from DB3PEPF0000885D.eurprd02.prod.outlook.com
 (2603:10a6:10:5bb:cafe::10) by DUZP195CA0014.outlook.office365.com
 (2603:10a6:10:5bb::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:37 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 40.93.85.21)
 smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.21 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.21; helo=ZRAP278CU002.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud (37.49.152.138) by
 DB3PEPF0000885D.mail.protection.outlook.com (10.167.242.8) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:29:36 +0000
Received: from hz-glue03.de.seppmail.cloud (unknown [10.11.0.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y81xm8z2ygy;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
Received: from hz-glue03.de.seppmail.cloud (unknown [172.18.0.8])
	by hz-glue03.de.seppmail.cloud (Postfix) with SMTP id 4jp3y81FGbz1xsw;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
X-SEPP-Suspect: 4d3499eb9fb84a69b0d39b2ea8c4e290
Received: from hz-scan05.de.seppmail.cloud (unknown [10.11.0.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y80cy6z22yt;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
Received: from hz-scan05 (localhost [127.0.0.1])
	by hz-scan05.de.seppmail.cloud (Postfix) with SMTP id 4jp3y773Kdz8nYT;
	Mon, 14 Dec 2026 16:29:35 +0100 (CET)
Received: from hz-m365gate03.de.seppmail.cloud (unknown [10.11.0.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan05.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:34 +0100 (CET)
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazlp17010021.outbound.protection.outlook.com [40.93.85.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y45l0Lz1yx6;
	Mon, 14 Dec 2026 16:29:32 +0100 (CET)
Received: from GV0P278CA0069.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:2a::20)
 by ZR5P278MB1794.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:ad::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:30 +0000
Received: from GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:2a:cafe::64) by GV0P278CA0069.outlook.office365.com
 (2603:10a6:710:2a::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 15:29:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 GV1PEPF000006FA.mail.protection.outlook.com (10.167.240.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:29 +0000
Received: from ZR1P278CU001.outbound.protection.outlook.com (40.93.85.51) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:29 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:28 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:28 +0000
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
Subject: [net-next v3 2/7] net: z87: add register and buffer descriptor definitions
Date: Mon, 14 Dec 2026 16:28:50 +0100
Message-ID: <20261214152855.68066-3-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|GV1PEPF000006FA:EE_|ZR5P278MB1794:EE_|DB3PEPF0000885D:EE_|ZR5P278MB502593:EE_
X-MS-Office365-Filtering-Correlation-Id: e3cfbf96-7cb1-40cd-fe5a-08df59f70fd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021135927099003|261022075727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 +QB/C176BgyXXki+w8+PTdbSLk7tf8H68B4e+Nk2LlrncYRX+me6lIfZ4r9MiKt+9Kt/hov+gH1UZfXaXzfHbITnhzBmCGSH/wBoOQNwIY61y96bKt7k8TwFfOWeI+WRhQnAP/Q7BtKCgPirQ58gXANHch8DYAP/KbUKhas79i0PtO7rXCFnn/VVKwdBn9bk4CMawbUUukS4fLNhjk4DdYcnVBXLLVLstxSModFwLbSPKBYgt523682qXEGtJTlKFuERqt4zRIcwWFqr4dJPK2EJ7ERLYqFlkGR/cWBWrGOTxELAp6/FiZXe52npTTK5ShicfNQxfSAqEkI/Ouezaknbo+0v+WQzoghAbYQ4dy1k3xpqX0XBUbr1epphwFNgnX3dZldKXeDCAEcNzMjB3ddATcOuDHbiflIvCXXzTGDQzzSmOD6UPqJVARYLAjuqO8qLd6rQK1YTOkwaYiiEaKtDRuv0q0BJz3RuFHYEpaXiqXIPvozZadMXEG1fVqarECkd2aRpMY0CIX9L5KyU3OGmnZ9ysqPxPI/T6cC/C2z+ztCQKhrL/5+53b979kn/ozKRn6squBkbcgW3vy3nMpr6QLB2i3Drb9VoRGINrS6OMp+krbJKlj1Ft2dQ4Nss38ASkbwuAcMxC2ry/cxRpTSe4yM/ULdDFRHA1BtJ17fTSJ4ZRKjwiuzXR4sXZVVeqzy0QNzRNOsx2vZXDUwdd01ALeg/N9+ywAraWpogwEM=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: aYp2JGOBGu1zsg7BLe4mAiIA4F/zX7EGmMVXAvi4NtZECmrkeCyJxeMpVQWL4yfNItH1KdwSAfNdVkI9+wOEIHpWWJtZQIRnd6gaATXS6o/he6Vt1DdCFsBnfH91Iv8JBrVaFdm7xIcy2Ei+r6JdSf2ewC9HeEOorWv5uupMu5IIeL6O7YhXEElC8R6t0C0UomLNSGeRHSbsi6hGeBhv6YW7cqNkVASQS3Hp6J0+3WmBwBWeA/+XT9TtXJSp9ZIrVDAk5QPZbh5eoqGpVNSD0538+IdhRx8hnFZ//90XE/Tg4S0LkFnFExYa7cr87oa0fF6eGIT0CNAaeJ5N3FcSFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: 7ea0ebfd-cf4d-4a83-8541-0f27f6fe9af9.20261214152929@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 b6061a3c-882d-4e28-0271-08df59f70a90
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|36860700016|82310400026|23010399003|376014|35042699022|1800799024|14060799003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261022075727099003|261028144727099003|261102123227099003|261021135927099003|261022105027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 QYlSTIRFEXhe1OpPowi7tKekXp9qRXhCqzDan4KpP5S0ZwtoAXZNLbqinq1F04BZm+aiQfyr3XfgHYaDRIv7wx2ujYi1bk/nGsFx4T2xjQs2bKysFIxIznZpb6lKBK125+DsMNDk/x7IhlEWoZNWVv16kOgke4NYglWuv2zwl+l672aB90/8dtKoLtqwOz9z4CCa9+kSzXFunpK9VNl15wKYFlxSjuvbYNiY6nr/XjYI9VeJBpWaeVXwY+xvOVyCozM90DSFQcxdtRZgP36ZzHsklWTmKHxHU+4WrYspn9cnqeSXaL9NeFuTO/mXXMl6R0nh9Oc1tgx+87BuDSXw1msV3RtMuZMab8FjtiuhPjShgkh9dv3nGoqAxfyqnEQU6BReeN0AytIt4SeyZGszq2cpw1j7dnxBEqC890CRuNLLCJVtSw6H9d7uQg2+9Fhs77IJjcN6MkmMyF0byQoPY4Wy/VBJ14CcflIySKcPkAw+UNc0xkoZyh9gSoIszYnNaNhkO4RGj5gncG+nzaGPmQs4ZzFatnUdIpY3xl+SDJWNdBREnyUKn7Gb1etZMk2hNJvq0GStE/ONl30MY5/AO5penGVO9wzDB3ord5Yiq7fJYO00l7fxSM577/WPeDujZ8jK/oshibvf6F68Mn+njMu+MGi2NOZfyXT1lNuj3XkScMRTAdZk/0UDF1cLUyBUMijgQm71HapmMrB+iSuzvw==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(376014)(35042699022)(1800799024)(14060799003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022075727099003)(261028144727099003)(261102123227099003)(261021135927099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR5P278MB1794
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.21];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.21];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	58ec7311-42bd-4153-a18a-08df59f70bd7
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|156008|376014|35042699022|82310400026|36860700016|23010399003|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|5063699009|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261022105027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?o4cnypYLKOCuVKQQEFTHnItT8yWoEiHoDiYtjtQ4+9cIYZsSu8VdSUUKflyw?=
 =?us-ascii?Q?T+ebXIxRBM1wU01OuXb6BiALHdmyzb5ryQoWBvqjOllX1MFaG8MpqTFM/ZLT?=
 =?us-ascii?Q?m+Q4St/1JvHzPP2b4UXdw07ni3q3KmXgigGOvtOSkBjOcUWlAT47RM6sVt+i?=
 =?us-ascii?Q?RT4j6foDZllvgOwcf6/iabK5XQY+YKC1RdsrzkJqkXlXbTR9GHz6ff9EHiTZ?=
 =?us-ascii?Q?Jv6eZQE/wrMQSguY5noHULs8kWYb/oxjF5TTERh/xsdQaYeDFKC5dVYhhbk7?=
 =?us-ascii?Q?90GYYKaN9ZbEO8or5j8zOoWDcyV6XpllR9ZJ+XwtHVv27bhJdzx5E3vU0wVx?=
 =?us-ascii?Q?AJMsz+PmVSlnaQLI/nBzvQFFqkqOlLs9dWfsq6FyDbmLUtoam8tZBcGHv1mM?=
 =?us-ascii?Q?duiAMVkqo6I2w6Eq00FYXIskOXBMMfU8l5r4fwEMDYbvIFw4egN3ApZXQ6+U?=
 =?us-ascii?Q?qwrjh5IpwE/erntU1E9Y4NcSPKzMaClAOHoOPfvDofZI1dK7GjQO1eDtwybZ?=
 =?us-ascii?Q?7sVnfWTTUFry3cAatUM0qgIqukG97m7WarhiQfZEsU44z01F4FziRaF12SLa?=
 =?us-ascii?Q?W+Gi9LrKRFULMh/C9ecgo66BqQpU40vJappXNzVG+VuctJN8oCT2eSkPzU1q?=
 =?us-ascii?Q?S3bvfuOlPFMh05aOxFMt8TJYW1N9ZlS+wlV1M+HCuQ7IgXR9WbqRjjnTFAiy?=
 =?us-ascii?Q?MTxHj/tPjYRK0AtQc8qkehopsEfPhgHbdPO3zKwwS55RYXRE4fx83EsV+WO5?=
 =?us-ascii?Q?dhBJVKjiSjwMH6+CIoKu0H3ld+jpbqmW0PVWW6GiDk1eKd9tOljBtY6Pnsp2?=
 =?us-ascii?Q?K0V1U98Bx5b4SIAb0HR7NynjzevJ0/SrXszYyDdy6XT0Z90ktva0GbJmszy6?=
 =?us-ascii?Q?B2/PTBLb3cGtDPswBzsaoOxUQik9uw0Dj8sb6NGeid/NyDjm3F+RusHGOngl?=
 =?us-ascii?Q?2T13qj9W+/EJpLdkGrgJ0P7fhVgMt3u5tMWq+5DhoWRBjKN/kE9Ba1yyKacu?=
 =?us-ascii?Q?bLgR7b3bb0cBtGxqkESEVI+hiYRynMWxZB7qmimEbgeVxBs=3D?=
X-Forefront-Antispam-Report:
	CIP:37.49.152.138;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17010021.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(156008)(376014)(35042699022)(82310400026)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(5063699009)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	57SsvsQ2Mm9JT99g0/wuHBLYpe37JsuN3USlaCUQ8BoIYrVKeqpfmV7whIscd7OSa+WDT2vF+OWXMbk/69Q3U5DPjwPauoitfu3TmEyF0mDR41KHC/m14jMOioSu9cJ6EeaRf0djqTi83XGR/Tk9XXIxC2WMBo36Nm8NZMIfC3CLLMdbsOFrurBWKNV8D72m/5DqN0bikbNk+DMeKPhLxUPiTFVGCaKVJkxxj4KPHdh6n2yqjhdAEZI0tIRqlI6mxgmXQWGsH0k6kAu9QM+qiWU8IuelUgQ8346EM6W96H3EqrU4X7T4COG03dR9NqcWebG4bvDDxYmY6QjSKMdlvKANyYwGNEN+/b9Ih1vorJu5ESWocpFUYSMUCl8olu2pg4i5an0SNdKROE7fXq9lxti2DAJqvSVyxd8XNUlfuoDp9qtWSUvCfk5Nh4Rl9wmr
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:36.6330
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3cfbf96-7cb1-40cd-fe5a-08df59f70fd6
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[37.49.152.138];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885D.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR5P278MB502593

Define the Z87 register offsets and bit masks used for communicating
with hardware registers and the buffer descriptors.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/men/z87/men_z87_regs.h | 94 +++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_regs.h

diff --git a/drivers/net/ethernet/men/z87/men_z87_regs.h b/drivers/net/ethe=
rnet/men/z87/men_z87_regs.h
new file mode 100644
index 000000000000..8f5b50c2ef0a
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_regs.h
@@ -0,0 +1,94 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_REGS_H_
+#define _MEN_Z87_REGS_H_
+
+#include <linux/bits.h>
+
+/* Z087_REGISTERS */
+#define Z087_REG_MODER		0x00	        /* Mode control */
+#define Z087_REG_INT_SRC	0x04	        /* IRQ source */
+#define Z087_REG_INT_MASK	0x08	        /* IRQ Masking */
+#define Z087_REG_PACKLEN	0x18	        /* Packet Len (min/max) */
+#define Z087_REG_COLLCONF	0x1c	        /* Collision/Retry Conf */
+#define Z087_REG_CTRLMODER	0x24	        /* Control Module Mode */
+#define Z087_REG_MIIMODER	0x28	        /* MII Mode Register */
+#define Z087_REG_MIICMD		0x2c	        /* MII command */
+#define Z087_REG_MIIADR		0x30	        /* MII Address */
+#define Z087_REG_MIITX_DATA	0x34	        /* MII Transmit Data */
+#define Z087_REG_MIIRX_DATA	0x38	        /* MII Receive Data */
+#define Z087_REG_MIISTATUS	0x3c	        /* MII Status */
+#define Z087_REG_MAC_ADDR0	0x40	        /* MAC Addr[0-3] */
+#define Z087_REG_MAC_ADDR1	0x44	        /* MAC Addr[4-5] */
+#define Z087_REG_HASH_ADDR0	0x48	        /* Hash Reg 0 */
+#define Z087_REG_HASH_ADDR1	0x4c	        /* Hash Reg 1 */
+#define Z087_REG_TXCTRL		0x50	        /* TX control */
+#define Z087_REG_BDSTART	0x5c	        /* Startaddr of TxRx BDs */
+#define Z087_REG_RXEMPTY0	0x60	        /* RxBD[31:0] empty Flag */
+#define Z087_REG_RXEMPTY1	0x64	        /* RxBD[63:32]empty Flag */
+#define Z087_REG_TXEMPTY0	0x68	        /* TxBD[31:0] empty Flag */
+#define Z087_REG_TXEMPTY1	0x6c	        /* TxBD[63:32]empty Flag */
+#define Z087_REG_RXBDSTAT	0x70	        /* RxBD count and status */
+#define Z087_REG_SMBCTRL	0x74	        /* SMBus bitbang interface */
+#define Z087_REG_COREREV	0x78	        /* core revision register */
+#define Z087_REG_RXERRCNT1	0x7c	        /* Symbol/CRC errors count */
+#define Z087_REG_RXERRCNT2	0x80	        /* # of rcvd Frames/busy Err count=
 */
+#define Z087_REG_TXERRCNT1	0x84	        /* FIFO underrun/Late coll. count =
*/
+#define Z087_REG_TXERRCNT2	0x88	        /* # of sent frames/TxBD full coun=
t */
+
+/* TXDB Tx Buffer Descriptor Bits */
+#define OETH_TX_BD_UNDERRUN	BIT(8)		/* Tx BD Underrun Status */
+#define OETH_TX_BD_RETRY	GENMASK(7, 4)	/* Tx BD Retry Status */
+#define OETH_TX_BD_RETLIM	BIT(3)		/* Tx BD Retransm Limit Stat */
+#define OETH_TX_BD_LATECOL	BIT(2)		/* Tx BD Late Collision Stat */
+#define OETH_TX_BD_DEFER	BIT(1)		/* Tx BD Defer Status */
+#define OETH_TX_BD_CARRIER	BIT(0)		/* Tx BD Carrier Sense Lost Status */
+
+/* RXDB Rx Buffer Descriptor Bits */
+#define OETH_RX_BD_EMPTY	BIT(15)		/* Rx BD Empty */
+#define OETH_RX_BD_OVERRUN	BIT(6)		/* Rx BD Overrun Status */
+#define OETH_RX_BD_INVSYMB	BIT(5)		/* Rx BD Invalid Symbol Status */
+#define OETH_RX_BD_DRIBBLE	BIT(4)		/* Rx BD Dribble Nibble Status */
+#define OETH_RX_BD_TOOLONG	BIT(3)		/* Rx BD Too Long Status */
+#define OETH_RX_BD_SHORT	BIT(2)		/* Rx BD Too Short Frame Status */
+#define OETH_RX_BD_CRCERR	BIT(1)		/* Rx BD CRC Error Status */
+#define OETH_RX_BD_LATECOL	BIT(0)		/* Rx BD Late Collision Status */
+
+/* COREREV Core Revision Bits */
+#define REG_COREREV_IRQNEWEN	BIT(8)		/* Enable new interrupt behavior */
+
+/* MODER Register bits description */
+#define OETH_MODER_RXEN		BIT(0)		/* Receive Enable */
+#define OETH_MODER_TXEN		BIT(1)		/* Transmit Enable */
+#define OETH_MODER_BRO		BIT(3)		/* Broadcast Enable*/
+#define OETH_MODER_IAM		BIT(4)		/* Use Individual Hash */
+#define OETH_MODER_PRO		BIT(5)		/* Promisc Mode */
+#define OETH_MODER_IFG		BIT(6)		/* Min. IFG not required  REV01:NA */
+#define OETH_MODER_EXDFREN	BIT(9)		/* Excess Defer REV01:NA	*/
+#define OETH_MODER_FULLD	BIT(10)		/* Full Duplex */
+#define OETH_MODER_CRCEN	BIT(13)		/* CRC Enable */
+#define OETH_MODER_PAD		BIT(15)		/* Pad Enable */
+#define OETH_MODER_RECSMALL	BIT(16)		/* Receive Small REV01:NA */
+#define OETH_MODER_RX_IDLE	BIT(17)		/* RX Idle Status */
+#define OETH_MODER_TX_IDLE	BIT(18)		/* TX Idle Status */
+#define OETH_MODER_HD_AVAL	BIT(19)		/* Half duplex available */
+
+/* INTS Interrupt Source Register bits description */
+#define OETH_INT_TXF            BIT(0)          /* Transmit Frame IRQ */
+#define OETH_INT_TXE		BIT(1)		/* Transmit Error IRQ */
+#define OETH_INT_RXF		BIT(2)		/* Receive Frame IRQ */
+#define OETH_INT_RXE		BIT(3)		/* Receive Error IRQ */
+
+/* CMDR MII Command Register */
+#define OETH_MIICMD_RSTAT	BIT(1)		/* Read Status */
+#define OETH_MIICMD_WCTRLDATA	BIT(2)		/* Write Control Data */
+
+/* MIISR MII Status Register */
+#define OETH_MIISTATUS_BUSY	BIT(1)		/* MII Busy */
+
+#endif /* _MEN_Z87_REGS_H_ */
--=20
2.56.1

