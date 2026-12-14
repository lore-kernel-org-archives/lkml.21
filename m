Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.132
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262185;
	b=z4bgbDjquncC71fzgt21BwmUsRXZwvCYSZR8iNQTPh9UuH1lTR0NEyWLss7Ce8DL4lpX
	 6evUWsEcYprXGvPf4p4zdSOjptKsKt72+lFxUdjnzPERPyQwExPL4GgXAQLcVWjZQTTDp
	 2cxdLqqZtfeGLDGW/TbAp9MMPGBrijKPPRT4HCwOKWn0REHidhF3kPD2a0VucSEMlSIu6
	 0o6KP7ecNvI0xTEFQHJc29Ro1NHv8Ae0qwHP/NNTwTolQoGBAeVyudkQj2JL6ltGkQaKg
	 LshaYxLRaWfZJMFfkcNIKfdDUMGjjYvUhmkmETfXG9xSvKO2o72arTUCX97G/17JanQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262185;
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
	bh=OAvq6Q+CrXO+Y2lsMj6otSfPBJeVwo4u4HIbpxf9lIo=;
	b=sYw7IxL9BNHHoAtVSmt0HSHpvhJSsJ2go3eSDejuse2NLaV+w5iP021bv3FS2fy6KC55
	 09WyS4MA85y82WilgLcI654VN2paUHRU7iulDm/+/pdcQeTWN+Q9VTGS8G9sKNjL1qQyh
	 Kex8ZyYZIHrmUqQsUzPUqbksIiED6KaQG8g/E7vm7frvoVTrT8EFJZYID8qmwnIxOYzke
	 puDCWIe6mVsQ/hzXaVvXV5c7CZiOsFfeT2b5Lwdn0v+hqsUNCt08d8HI4uHGWygmBsu2F
	 S3giK4wVh8zkHTWMSy1np2w/Kr7hKR/Ewd+Ixuuab3TiVfY1HRHp7pcjhTwLmWRwyxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=HKQhAhXA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.132
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11021132.outbound.protection.outlook.com [40.107.167.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEDF606A32F;
	Mon, 14 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEDF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=HKQhAhXA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lNbdAy/ciOX/misFvf4qxjMJowSnYHRf577SFDm/9UAHixFkOVkoMXzd/VBNLXOYLLFj/K/qxYobVcvHzzJr9C5PBlUZ/Q6wOmUKSJRSAwE+BMctEx2FMJixZp1KurEKFBL9Ei8vNV82cS+kdjcN+STHmar+2FNrNdPl8aHUMkCdtEyThRBKGm+PkIK/5OaRfsEUxLL9jVsietyTxeBcmpY9aDdRfNIzXIZ6LlcFOVy7TEzrdgNcydFH4AF+OyjvoIDOkUoKfz4lSMfinyAr2FkpPKMNDECzCidqR8lJavtrzgl4qIMZMd4g/151gYjBTRw7Y/EWm3q+qUIsGYo01g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OAvq6Q+CrXO+Y2lsMj6otSfPBJeVwo4u4HIbpxf9lIo=;
 b=Mq+qRRLhf2XPRQ3fio5kBRH8h+mZ6kal4iClWa4eco6TbXS9O/h4M4D/8/7KhO/6nji1tKG4VrwdsIwggFRps8Cf+aqOA5ZuIhxKlvOing8s2R12kWDhNGeqbPQZnStCTmw4eUOv+mn+0cMvmXrhzV1C89ISt2GfRbOfSWcU2pFuI3Dt+8+qFKVpOBhIjstcCnw3dsS3CJ4+2qTAZyfAItbX64JOUmRK50gUuEsIOpQFlPYDXf7lG2anRj4noBSjaYHzkSJqQGvgSUnu4V3ixKtWpaRKrfLwYw6VzNqszW9b/f4bYBafxlFnAcy5CP7ooN8RAuIhG/EMhQ5+0TRONA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.86.5) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OAvq6Q+CrXO+Y2lsMj6otSfPBJeVwo4u4HIbpxf9lIo=;
 b=HKQhAhXAmO0q95Q/sF9N96tPoxE6f1N/7qR3fJT1y5EqO/Vtm6T1EvAGgEgym9T6iwVMio1Y23HtEW/DQcExMXB9qsmEWRCuMHg3UYtFQ8RB3x9SlIfOpmKZXrvP8HzeWFY8HOsUSOK6mfAc+eGmZyfYivd3A3oT/Q15h36T+b4=
Received: from FR3P281CA0158.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a2::8) by
 GV0P278MB0066.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:1d::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:37 +0000
Received: from ZR1PEPF0000077D.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2:cafe::32) by FR3P281CA0158.outlook.office365.com
 (2603:10a6:d10:a2::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 15:29:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.86.5) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.86.5 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.86.5; helo=GVAP278CU002.outbound.protection.outlook.com; pr=C
Received: from hz-deliver01.de.seppmail.cloud (2a01:4f8:a0:13df::219) by
 ZR1PEPF0000077D.mail.protection.outlook.com (2603:10a6:918::107) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:36 +0000
Received: from hz-glue01.de.seppmail.cloud (unknown [10.11.0.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y82W5rz4x6M;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
Received: from hz-glue01.de.seppmail.cloud (unknown [172.18.0.6])
	by hz-glue01.de.seppmail.cloud (Postfix) with SMTP id 4jp3y821kNz22yt;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
X-SEPP-Suspect: 13f45f3458784d6385e543fae72bf203
Received: from hz-scan01.de.seppmail.cloud (unknown [10.11.0.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y81DGmz231G;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
Received: from hz-scan01 (localhost [127.0.0.1])
	by hz-scan01.de.seppmail.cloud (Postfix) with SMTP id 4jp3y80cSSz4JYQ;
	Mon, 14 Dec 2026 16:29:36 +0100 (CET)
Received: from hz-m365gate01.de.seppmail.cloud (unknown [10.11.0.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan01.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:34 +0100 (CET)
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazlp17010005.outbound.protection.outlook.com [40.93.86.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y41KRRz2yBV;
	Mon, 14 Dec 2026 16:29:32 +0100 (CET)
Received: from FR0P281CA0221.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ac::17)
 by ZR0P278MB1061.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:56::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 15:29:28 +0000
Received: from ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:d10:ac:cafe::66) by FR0P281CA0221.outlook.office365.com
 (2603:10a6:d10:ac::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 15:29:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 ZR2PEPF0000012E.mail.protection.outlook.com (10.167.241.38) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:28 +0000
Received: from ZRAP278CU002.outbound.protection.outlook.com (40.93.85.20) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:27 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:24 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:22 +0000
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
Subject: [net-next v3 0/7] net: z87: add MEN 16Z087 ethernet driver
Date: Mon, 14 Dec 2026 16:28:48 +0100
Message-ID: <20261214152855.68066-1-dev-josejavier.rodriguez@duagon.com>
X-Mailer: git-send-email 2.56.1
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|ZR2PEPF0000012E:EE_|ZR0P278MB1061:EE_|ZR1PEPF0000077D:EE_|GV0P278MB0066:EE_
X-MS-Office365-Filtering-Correlation-Id: 96f5b22e-66dd-4ba7-3fe0-08df59f70fcf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|38350700014|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|6133799003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 6XEGeO8tjYdl7SYwp8NNifttD3fGuXd6Ww5XHlo3mgVkrO2PeDc7mc0nvhNPPAJN/BPjmk5J4bc+XiIi4ENZJedTBjpBKvFHI/D7P70qkVag3s6SZ+HcN73H3P/qIV69QUjoy6n6bKZQwZcEiDR8qwg17fcUNxXMInBPrtRyJyHI0GO/My4Pb6AXfHoeX5XL7AYVMVkUI3EVDn9oqtf0ob8FDAjeBbYukRFieQijZh3SijKMv7QOYQGy9Y+8QO1BWfHPMgluSXPJJzbTKK+bnlEuRNXkfuZctyNFQT7KYODj+N8sgGm7JGTdBqoUKyWUYjvIKLlMjxOflD6NUR7ooTd4Sv7szx6GPYyZmYkmfakZHsniirFN1PWlKaeZKWLHt2R04OiKPYw5a5sW9PeJdmhnG3T6ZMLQGgvvZQ2nJyhcJmF7lkF4C8OfRMqJQkzltpIv5wth0FAMpbulUB045eEPqknXYaRO23q1vNplwP4fwmLFNyVomFSvyfQTnCz+8tygZpj2XOpPMILDm+4JZGucRsA0QPdL8AJuWeoydt7y5PuH0jCkvro4Z5qsqf4CGBN7g0hZ9t3qM5eQPHrEdGqC82KMJws9acP8x3FPNauWmWm1vacpqor8VXA8qdDPANrirQ4yzXyk4DWGJIdUOJ5DCgOM0Hx8burba/+7ZuA=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(38350700014)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: PBvxVepRCCEy3/34+oIy9E82fQR/V3cCG+/MbktdVSWEa0W3X4jNKzaiJKT2uWGcFLpmDEFm0a6PscRXJ8n0vUBDC1dWKcwris0E+2BUSpH9uozmf1H2FWhCFmjbv3TmXRxXAu9APWEFmd1tfYYb3wAP3eRs4fvoe3KvXtgpQ9cIjIkCQITXRg0wSP9/FMFggHzR071j8Z+MEDpqIElPaE8lCm5E565s/FqjRiwN4oqBrtYdQj4Fmj+8mmrwISPVvFV+YPpJBvH+Ns4Cckskbs6wOdnaGbLFtNijWl/8/hDLJ3DkEbMa+Vcf92QEJhdu18wnCtY48owGK3FcmbjQqw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: cacb1506-6dbb-445d-854c-775edbfc3fe1.20261214152927@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 40c75a64-7fcd-419f-5820-08df59f706f6
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|82310400026|376014|35042699022|1800799024|36860700016|14060799003|56012099006|5023799004|11063799006|261009223027099003|6133799003|13003099007|18002099003|261022075727099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 op9cxLpPZxMbDbrvzoO6DPAw8Ft4YMiNFnq73RjretuOUoevvrbALM5TFrWuvb122oS86gnqAo7ScmNI1a7EN6ffYKwDHEhz46fqWaF5VLdGqHy5gyWFvoQenwy+98gSAJg7NcHUq/Rx5xGFAC/fzSIB3irvQ/C09t6DjQJh7VOxeyTd9xLZbVFd1NZ+0iPfQ7t23QAMcoUSVyvIN5/or27QUVTkIQ/nt0lGCHF08i7b/zhHlb0sUEo4cmO5oONzSncVSjSxqJll+70Rx9N1YPHw3nMYOBquA52VATvmI2impyO733WptUg3UdbyCxx3EoLyce7TMKXyQifYVOEnmNCRK0wyyzcihvs3C2BzvAZ2Sf6j+mV84IPs5SsgVrVvOzd9JieObU46CYt2NOJR0mU7GyCAFaNTUFownJ+GYnSuJsghf5cBMwUR7bBLeqMXepN4/8iJIODLH/3ZPu+/mGer/QFfztcibGhy/V6P8JKUO/iFB0NZyTTRcEIbHM036nodSH/6IXUN2FzlzzwfRcNUb6JYjppaAMhCCH522VwmCs5w7SxLAA721r+JlJUsuoFI3RMN8LzRh9bKJ5MrsX9bZQ6DibqPA0MlWdbA0bk0tzqgd+Z6s6Fp36fLGpy21Vru+A+ACiED9+JxvHTobkV7Ebwtu6aOKBh6k9MyUFM=
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(376014)(35042699022)(1800799024)(36860700016)(14060799003)(56012099006)(5023799004)(11063799006)(261009223027099003)(6133799003)(13003099007)(18002099003)(261022075727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB1061
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.86.5];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.86.5];domain=GVAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000077D.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b1c4a283-93f8-49cc-db07-08df59f70ac7
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|35042699022|376014|36860700016|82310400026|1800799024|23010399003|11063799006|5023799004|5063699009|56012099006|261009223027099003|6133799003|18002099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GxNS3vm6S0R4X0a/CZqJakSwZFnbUN820+0/lT218ajf698Qms8zALvNu+YhAJxi1T5YiF21uUXKeTdF61ZR7SWKJLsVFykqw1H8wX0RlYm4jHOUF5nGCCOYE8bL1g6AXiALXW9Q87Lbjewf9qhQlwmVvvWQOSXhCwpqx6z9qFHjUd/iWM5Cze3ryWJa4c7zJ+QCJ2OHkYCSoF9bOL4Ap1Qmv3GQVnEekX8F/9+qNC5XH7obGB9Zl/yTvzrsQuxPX6UJsofNxS0IPUT9wQGxgtP3Zoh8bEBDcIxrIi8eEanpbCmSXf3rZ8l9NYDBBKWLkYuYqGzwdA0t2Kt6hnG8kmHJ+agV8KGMxTrd9jj54kVMR30zOPASdeyEGZFEcUlT4NXc4qyaZzx0ASjF4EKVlqDbCU3DKYJ/uUDUDRZPoSxLFlUlvd02GF6f92YF0Wqm3fwf38tDRObxxsTHwUdmoaveJHagqMPHK2X+5tt/y0ZjFWgnM2jes0XFR6lnIilfr1dzEVInWvAoB5lnPLzWeP10P2maQIwjNf6zLPlnnFBtJkeiB9rOyCtRBA5GOQWcY/GwacjfPby7SdoEwIhyNVkUO/AW3VIy+WeGdrZVEKlDPQEzcG28xi09HNJCn+O0Ollsd5hVDRTeITn4XSN1e6NnnzWLoz6VpIm5YO4+6yQbko2OEtoUXLIViHdtXysVx3LsslYNraF+LapfDhgAS+GajD0pIouxrxG4kVvzMiWMuPzR1kH7pQ4Iy+Ff5S9v/CEnQGSCQEkOoqXGBI+8ko4WdtRHh3v6RF+nTgauAmFv8DQ2XpEtnmGHS2aJN0iKf1q0/cor7HZNnEmsZZw3qxPJkGMRDW44ftQrELSXwkAPBHDIxKCnoIq4Z/cr8X3NSViXSv13mh8GeD6mNZgFbg==
X-Forefront-Antispam-Report:
	CIP:2a01:4f8:a0:13df::219;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandwestazlp17010005.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(10070799003)(35042699022)(376014)(36860700016)(82310400026)(1800799024)(23010399003)(11063799006)(5023799004)(5063699009)(56012099006)(261009223027099003)(6133799003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W8WT4PYJeIifAG/2n2cjhY9EMYKJWxlFvQ7ZDV8/gVIVd9VBP5D53pe3NhQjXwLi1bFVMu6owSD915UpIBuJBqVGbzz5uUQMFAXe1WVc8m35E8S2B4wG4pTCBJvDCMe7mvESr/JDfotcGT6M/eEMxBKBJChSNIWp2/fv6EtRL+5Ert2P+6E23N0dIqd/GQT9iJOckOzTgLLJXCRriA71w9C0moECZRUKVaiv5gvSArvaGX6HhFs4GC5sOXfg5ImPWTLGxpB3s2xSOHUpFZ0o47b3skpJs3V/f6FCrnpyBWNFNEhOV9wogcAZi/O338iJ43VZ8UgxhoyTasbn/iBTJT4pej1erAyDoPT0oa5gi9qAk1P+5z8GwAkrt5h5Cqi48uAkqjdfnV2nMBA05sq/S9u6cU44sYdyHVX83SUQOpOttMmOMEU05jWiJmaQjscg
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:36.6219
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 96f5b22e-66dd-4ba7-3fe0-08df59f70fcf
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a01:4f8:a0:13df::219];Helo=[hz-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000077D.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0066

This series adds a driver for the MEN 16Z087 ethernet IP core, found in
FPGAs exposed to the host through the MEN Chameleon Bus (MCB).

The MAC is based on the OpenCores ethernet design and connects to an
external PHY over MII. It supports 10/100 Mbps in full duplex, and in
half duplex when the IP core is configured for it. PHY and link
management is handled by phylink. The MAC address is read from the
board EEPROM through a bit-banged I2C adapter.

The driver is split into several patches to ease review. The files are
not built until the last patch, which adds the Kconfig and Makefile
entries.

Tested on duagon F614N and F218 boards over MII, using the DP83822 and
the Generic PHY drivers respectively.

Thanks to Andrew Lunn for the helpful and constructive review of v1.

LED support has been dropped since v1. I plan to describe the LEDs
using software nodes, which needs some changes in phylib that I am
working on separately.

Changes in v3:
- Drop RFC tag
- Split the driver into smaller patches
- Fix several error messages (swapped arguments, missing newlines)
- Fix GPL-2.0-only on all files
- Link to v2: https://lore.kernel.org/netdev/20261210135423.51961-1-dev-jos=
ejavier.rodriguez@duagon.com/

Changes in v2:
- Reduce driver verbosity to a single line on probe
- Remove the supported board dependency
- Move PHY management from phylib to phylink
- Remove PHY register dumps to dmesg
- Remove PHY specific accesses from the driver
- Remove unneeded memory barriers
- Remove unneeded defensive code
- Drop LED support
- Link to v1: https://lore.kernel.org/netdev/20261201154009.83819-1-dev-jos=
ejavier.rodriguez@duagon.com/

Regards,

Jose Javier Rodriguez Barbarin (7):
  net: z87: add the driver header
  net: z87: add register and buffer descriptor definitions
  net: z87: add hardware access helpers
  net: z87: read the MAC address from EEPROM over I2C
  net: z87: add PHY support using phylink
  net: z87: add ethtool support
  net: z87: introduce the MEN Z87 ethernet driver

 MAINTAINERS                                   |    9 +
 drivers/net/ethernet/Kconfig                  |    1 +
 drivers/net/ethernet/Makefile                 |    1 +
 drivers/net/ethernet/men/Kconfig              |   34 +
 drivers/net/ethernet/men/Makefile             |    6 +
 drivers/net/ethernet/men/z87/Makefile         |    8 +
 .../net/ethernet/men/z87/men_z87_ethtool.c    |   63 +
 drivers/net/ethernet/men/z87/men_z87_hw.h     |  217 +++
 drivers/net/ethernet/men/z87/men_z87_i2c.c    |  233 ++++
 drivers/net/ethernet/men/z87/men_z87_i2c.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_main.c   | 1231 +++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_main.h   |  108 ++
 drivers/net/ethernet/men/z87/men_z87_phy.c    |  229 +++
 drivers/net/ethernet/men/z87/men_z87_phy.h    |   17 +
 drivers/net/ethernet/men/z87/men_z87_regs.h   |   94 ++
 15 files changed, 2268 insertions(+)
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

