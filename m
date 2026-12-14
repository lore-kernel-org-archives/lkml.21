Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262199;
	b=Uirr9lhGDOcRWaUTp0N9UB9ZGAihXFygxy4v3raa6V2fBxBiJtZKTkVkE5rhYgJ53eQ6
	 iYMFbE4TIcBi0OP3U+THaBl8vuCDbm2e3vTnflgFDTTUqHVYfjtCC4y/mK+AbUaeUlBiH
	 F9Ae9m49FXyvw/1a0NImrq3rKZY9eTl7CmI0RfiGfgJ7hObyGQCMzhHSqJFN3rQUynIPo
	 9j5HKu9z2ukIrQ2IHj/BL9Eg2GyyVgRtlHP3+Q0oukQwoPmqnfc2XiQ5BIjjXxWK3p6Z2
	 zrvEBdvcbFv4i3KVKMEtPJS5sITiaNJhDM43Ijsji4aSFMFVELCzKKcCeUxqSoGd2tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262199;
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
	bh=1itUIWmmuIdHVWh9Jbeo7YPthz204xZMGrohN4WzZFs=;
	b=3xkR9/gDl6tzIRDOvRH/VhcrYCEyqc4OZj9YcZ7XQn+ikc36S/wLw6293Gdk9lGdhSLY
	 9hvXpjYYSokQYEIgmO5zGboIb4CiQCakEoPkEKc1vBUOaC5eB2Mb27gLKMVusM8g5UKJ4
	 UeCJ+KLiB/TtBMvumR2M/OTRZRaTMhMHjoYjpcp5Ss7KNz1lTrc0aEDgOUQ4hspJEyIAq
	 KlF3R1bP7U2YqiX/uw8LVO1oRwaAePhhQX8vMtxRTlnlvdh0Pi7q2Fz2kxJjreTbfsrDa
	 QzrzlzgASiM0A1UbY1bD4gg3ZiNagieToANg61d82k6mnfD9I5zKZ7WDE2gS/Uj3pNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=gmFWZWm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.93
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazon11020093.outbound.protection.outlook.com [52.101.188.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3556260A260C;
	Mon, 14 Dec 2026 15:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3556260A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=gmFWZWm8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hRd553Nux4FnKjSVggp+YpXbX0s1hw1KKPidAwYpRlWC2Nbe9vZUtbN4Of/Xi2Hvm+rTo51TpQWMEk87q4FKS7SqjXZklXG25CDd1hnAHEWzSXNvgzBx7PO3RXTOmC8LhpCyPBd5ueKeIFHwMSWThgqIxgkaPxCjg5H9UwHnNrWJO4mpRJu2gJmD9tff1XTHOt+cl1ZIbKNP9xgtuitl7VGH3WsBeduE1XhxlAiW9P0p9UDnrbSkzOzFRh7GlM3Z75umHgXYIxDLfwRiZY+aYch/NEMOsImSO33zSSWNR7OIBu43Bwn2FsAeBM5mBcikOlxvCBhia4/1R/QF+VAUDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1itUIWmmuIdHVWh9Jbeo7YPthz204xZMGrohN4WzZFs=;
 b=CA6Yq1ihOv8kZwzg63FuXPNlvFnIC1g3lDKkOgxRy9MIGfaWAl+X7Pip9+TAo0vtKiKicb1IBB2TxFE3Nl7SPjWvMZ5Myn3/pv36ONAhsohCDbOEgLSSYUh2emJMoWCLt9brQhkvaqQzQvHrC+GfrnoiFRqYBGg+uUQuMu0FLz8u4mDjbxW/cg2fr5O9xg98+GfiMXRE4w0g8nXBuKyvF1CNpfBxr2WJ5kyggdTORz4AYexbD2QxyjyEAYdNn1TXq2Hq8Uy7RJsAiTZwh1GmMwOGsc93T5FbWeQCdDVuogjd+bhRz/bZwlFaNCZVgUmRThy0YPSeDHBT8e3B3+EUBw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.54) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1itUIWmmuIdHVWh9Jbeo7YPthz204xZMGrohN4WzZFs=;
 b=gmFWZWm8ZXPQ8tjdhf7PB69Cikp74GxEAns5/ByR48ffhcM2VTExi7I2DDFUlrq2TqokeAOqsIFgww+I5sBoJT+MrQjdYlnaP+OOsaQyNgAHo1oMMDMyXRcDgiSeNVJ18Fv1TqpRcVk1cwZywq/OKbwZQk2V7rkvSZKR99yDZsA=
Received: from FR0P281CA0220.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:ac::15)
 by ZR3P278MB008848.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:bd::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 15:29:52 +0000
Received: from ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:d10:ac:cafe::1d) by FR0P281CA0220.outlook.office365.com
 (2603:10a6:d10:ac::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.4 via Frontend Transport; Mon, 14
 Dec 2026 15:29:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.54) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.54 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.54; helo=ZR1P278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 ZR2PEPF0000012E.mail.protection.outlook.com (2603:10a6:918::126) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:51 +0000
Received: from hz-glue04.de.seppmail.cloud (unknown [10.11.0.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yR1wByz2yh6;
	Mon, 14 Dec 2026 16:29:51 +0100 (CET)
Received: from hz-glue04.de.seppmail.cloud (unknown [172.18.0.7])
	by hz-glue04.de.seppmail.cloud (Postfix) with SMTP id 4jp3yR15TVz1wMg;
	Mon, 14 Dec 2026 16:29:51 +0100 (CET)
X-SEPP-Suspect: bcbe5784c9b946a28ed5af192dff63ea
Received: from hz-scan10.de.seppmail.cloud (unknown [10.11.0.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue06.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yR0FXJz1yRB;
	Mon, 14 Dec 2026 16:29:51 +0100 (CET)
Received: from hz-scan10 (localhost [127.0.0.1])
	by hz-scan10.de.seppmail.cloud (Postfix) with SMTP id 4jp3yQ6l1dz4hDN;
	Mon, 14 Dec 2026 16:29:50 +0100 (CET)
Received: from hz-m365gate02.de.seppmail.cloud (unknown [10.11.0.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan10.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012054.outbound.protection.outlook.com [40.93.85.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate02.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yN5f6Jz2sf0;
	Mon, 14 Dec 2026 16:29:48 +0100 (CET)
Received: from ZR1PEPF000077C3.CHEP278.PROD.OUTLOOK.COM (2603:10a6:918::467)
 by ZR2P278MB1147.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:5f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:41 +0000
Received: from ZR1PEPF0000077C.CHEP278.PROD.OUTLOOK.COM (2603:10a6:918::106)
 by ZR1PEPF000077C3.outlook.office365.com (2603:10a6:918::467) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Mon, 14 Dec 2026 15:29:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 ZR1PEPF0000077C.mail.protection.outlook.com (10.167.241.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:41 +0000
Received: from GVAP278CU002.outbound.protection.outlook.com (40.93.86.4) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:41 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:39 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:39 +0000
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
Subject: [net-next v3 7/7] net: z87: introduce the MEN Z87 ethernet driver
Date: Mon, 14 Dec 2026 16:28:55 +0100
Message-ID: <20261214152855.68066-8-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|ZR1PEPF0000077C:EE_|ZR2P278MB1147:EE_|ZR2PEPF0000012E:EE_|ZR3P278MB008848:EE_
X-MS-Office365-Filtering-Correlation-Id: 0694d2a0-edd9-4af5-dade-08df59f718a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021130227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261022115727099003|261022105027099003|261026121527099003|261021133027099003|261028144727099003|261026130827099003|261021135927099003|261026135527099003|261022075727099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 RBo6DSi7auAYMctdU5FIhTwwafHDmO2bb6cQmnjigEiJPeUjY63s1l+D1CcFUI1rDjy5wjvyBYmF/6AkiPMnyHdB6vihFvrRpS5Tr8/vLORrCStI83EG51WJf66X9cOjkna2bA323E9tpr9/n2bMbleu6YIDxT0GTiHniOw8E+8izKBFZbhGFdNoC/tIaK4+OPg/kaTgXM6Io/9Sbyusg0DQIVDN4c5kzypi0KIORomh3Fbm63RlErJXkJWI/MeNAFPEQ1lA4tZDAmJdc8ykilmUNK7KpMs0RzRu41GtG1y2edIqjDG6WwHWF8ZjRyERVw82LHBHL9e1PkhNv7SHTot0FKAwjxN/nsnQtnI2x2JIj32CLtY43sCCg0j4yYjidSYzdQEXjMqVZno19MHV/998MdLPF5aKreAPWqXQw53jrJybwZPZhZ24ivmqnR4xyzXdqo+19QkWMy41QnZx2SF6/7ypmDlKhOlOh2sShE2VHKY7LsCLUhcvpb1iELkrcOtMohZGu7XID7iIUhCZ0xZ2pIf+QiY8Om0dqRe4q75YygwgvL8YDrSG9eK+pb9wRFUjO/epPVjOwfHZWmYIV8FUB/w2qf5f8AwRWZBMWUcchwntYuhYtmW/cSXhYwziNLDxYRQkdNjXbNfQXMFqyUnJvk91MVMKz0Fe3ebDaqsB0m6Z6W57DVLukqRnL6GKr9FkL81/XdouUI+aeNXyWLZm9OpSExYWN8Cs5BnsE1w=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021130227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022115727099003)(261022105027099003)(261026121527099003)(261021133027099003)(261028144727099003)(261026130827099003)(261021135927099003)(261026135527099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: XWU1ee80dWsnfDrNcNsctAYXLMdixD698MJfflBCM8WFnJNbJvM8r2v9XGbQL661GNNm/qlXvQuzaFhim9wliCqcWppcc9OncoBLrosWFZcSQW9J8qZrYogWKxFqbzYHghEQf0LUyHMg8G4/bn+4+a0cI+Ysv+BOjRCOtH02X9oqRQ9ilUPt4UdlLbwNRrVkvLKLaX3/fNqz3jiZr4QGY3L42s0rbzzvjPtNWr4aFa7yl12m/52SizmMQD87raBvQSZENKC6yyFpuI+yhCMgrty87TEnhNF2RxY+39bFCztT8LjnlayyN5rz7JXCI0GHIZErIoe6JQt098Aez8X6zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: a7cb1f0b-8b23-4762-917b-7f3d761156de.20261214152941@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000077C.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 0cf44478-b05c-483f-a593-08df59f710e9
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|35042699022|376014|36860700016|82310400026|1800799024|14060799003|23010399003|56012099006|11063799006|261009223027099003|6133799003|3023799007|18002099003|22082099003|261022115727099003|261028144727099003|261102123227099003|261022105027099003|261026135527099003|261021121427099003|261022075727099003|261021123027099003|261021133027099003|261022113327099003|261021130227099003|261021135927099003|261026121527099003|261026130827099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 wBWecKfNcwGtqG2NM1w8GY5TyUnqm+Jz4IlU1B+Ko9bYjzsMi4bSQSRVto4MV4A/8pW8Cd1shG6J+VR50KwHJXEBJQoBMUjZKNHDPJ1fcX9TCks3iDTT1/wkTvNnIeV5mF4D/iw3nzlnhGt6sd1cVTV9CSHK0ovbelIqihjkDFqx164MoKzQkfy5tcmN5WbVhVWmZcuw038m23dKPA0i3x2jFbTK5UqJB77VrOICPBN6DaVif44/M6b99HhtVRqpzOwwR3WO/AS0XfT8ikUCnlHOPQxvzN8rBtSshcvkWCuJIfkLdvO3yVgcZcejaHTWD6NY3hx5YrBBIYX1FABfTyyGR2tWR2tseIhVR7iEExOhk+kqwROAxQZ/sUlsJo7eVrUcwA1Y34p17Fkrhlar9pQAShzSjCvx+vH5LlzJ8RKFHH9z2UuRrKKr0a9kQQv3Rd1lkJBNZtTJv0hRPqyQA5aeuF8MiP+POcHDJKnRjXJkbAHtTuK0eHqQWcl8Xe0L0gzBGLf7nn4JpXHrTnSU5jWTZuflrgyj1Vocqa6KHRD40EmMKGe3BhGFVNRxMypHgeMKCYPiEmku0zq47k36GO7FGsF6TaDB2wGWTJe+ifwFZOLp/yAawVad9V5CuR3A8j8WGtPalYewJM5D05LPntrgUpb03Wme7UzuOrrU9fsnlzVbfie+pfzLoACL8andAb72bmyk2bbSg3c60b3NIQ==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(35042699022)(376014)(36860700016)(82310400026)(1800799024)(14060799003)(23010399003)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261021133027099003)(261022113327099003)(261021130227099003)(261021135927099003)(261026121527099003)(261026130827099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR2P278MB1147
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.54];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.54];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	a5c06f72-c799-4e74-abc4-08df59f712d1
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|35042699022|82310400026|36860700016|23010399003|376014|1800799024|10070799003|11063799006|6133799003|261022113327099003|261022105027099003|261022115727099003|261022075727099003|261021123027099003|261009223027099003|261021133027099003|261021121427099003|261021135927099003|261021130227099003|3023799007|22082099003|18002099003|5063699009|56012099006|261026135527099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?OZseE+VZtO5Z7veHu4zxAGW/Zww5kC5QRfwMk2Ymgzivnilo32vjCgImhZ5Q?=
 =?us-ascii?Q?JUTlPDbtSM5GGSXqVlvaFUkUX9U8SbTkbCKwG82jSmQX586eHL8hUbztqBlJ?=
 =?us-ascii?Q?IM39Edtt36IxdTudKiLB1MC+SLIrxqt/iA8Wq1Zs3SNge1eqwco4TTibOPWS?=
 =?us-ascii?Q?JoU2wwxue4SytKoBFPe2U8Pt0b5ib9UKlNgJ0Nc/YhTbpEx6eaGAOYKQZtJP?=
 =?us-ascii?Q?SiDcipn62akkMXq81lZCRMwm2UAzlwDTPyl+WNh4nYq1HEq7ef+NC3d4WA7T?=
 =?us-ascii?Q?SUnnlGIaJJviKNBDBIoRgR99WtISaVYSZn74b8lB52PIIii6obACBtR4fFXm?=
 =?us-ascii?Q?bQD/NeO8YEo9F3PhP8ue6UMrKzSTvWeqjWYs0fzKTn6ooNjiOMz0MYUxlbyP?=
 =?us-ascii?Q?5g4vwSpzWzNKbGjiraCVD/pdMTiQifQDomC0XAQsP14yOmobqGvaVOE+Z76/?=
 =?us-ascii?Q?GpD2hA7vjSpKWIZVk+WCSjRpEDRKagEStNxQt1XhZU+6zwfhf3y7VpRYEbk8?=
 =?us-ascii?Q?WIdQxlzDJUY/WGqZo/8hxr3zoH2S472KncTlVLWd15S1JfOSHwK6497GGmoD?=
 =?us-ascii?Q?zdmXQOpWRKQr8vH1Z5bUOkJAYmY/kVnjlcMBuuUqCD9/Yz1UH80Zph5xQ721?=
 =?us-ascii?Q?tFhE4un7we3BLMZLR4s8kp8Y3y+PHDP2cx2X7a83yR4X/YkrMwH5yYNl4Oq5?=
 =?us-ascii?Q?10Xw69LaHRlIE4woIWApHVWicDZhjdRGdgX+/ne9WQ5QKULamnZ9gWlXt9Vp?=
 =?us-ascii?Q?X+qtsHg1GXFIyzQDKbNGeoa9hqhos00QIhfmlIM33qDg+Oi/fwXSFKJl3Aaj?=
 =?us-ascii?Q?BEUlLHo9R3J6kRtmmtanr+A6W8fbWrG2qWti8ql41uTzvJuEfuRJT+lelWsP?=
 =?us-ascii?Q?+1FoFRM4oq7tGhh0TrnNG+zanzpUqHd9E9tvlVa5kS/+IZWcSswi8N5x5E24?=
 =?us-ascii?Q?P8nIEYVocMSiYj9km8ahM4UOlizvGKOEYiCfAXp0VCI=3D?=
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR1P278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17012054.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(35042699022)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(10070799003)(11063799006)(6133799003)(261022113327099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021123027099003)(261009223027099003)(261021133027099003)(261021121427099003)(261021135927099003)(261021130227099003)(3023799007)(22082099003)(18002099003)(5063699009)(56012099006)(261026135527099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261026130827099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HjCcDTNnVtuTwWuHFNMNlhHBRRIKjCPYYuhag1hX4vLSqwSX+Pt6NYU1qWyId+Dmmcnj87VIoRNYrCri1pPbHoQ8WNwH3m1M9ZkfUJawiDA6C/ApATAA1o7VgN60QR+BOshGlFCgvWzluNDvVm3ZAVSRQ+f8G7T01IpbcGQS2sccj2k5P7R/ATZmCP3XltElhDASnpgpiT9x81joKdA6Tr6qwoHOCybb2DrXcDaffAiSGy9d6P7xIHsnUawscVKjv96WL+PKXy5q61po/t8/kGmIQAXqFJoYbe5MNziTo8y1JXvOXrtLmLpnf3F5aF7GgD2/Y8VJNZ/oXuuxP//Mv/2Gf6DpNaBpelF2GOLUwxoZSBMSTQgFDs1k1UOg3gGyOy5qaBqf0u7m86jAD/D8SmkuDDQVuHshcEAKDJpOSAkMr/jKwLWQoda1/LnfF90w
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:51.4663
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0694d2a0-edd9-4af5-dade-08df59f718a8
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: ZR2PEPF0000012E.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB008848

Add the driver for the duagon (formerly MEN) Z87 ethernet IP core. The
core is based on the OpenCores 10/100 Mbps ethernet MAC and is exposed
to the host through the MEN Chameleon Bus (MCB).

Implement the driver core logic on top of the previous patches in the
series and add the Kconfig, Makefile and MAINTAINERS entries. The driver
is built as the men_z87_eth module when CONFIG_NET_MEN_Z087=3Dm.

The IP core supports half and full duplex. It uses separate TX and RX
rings, each with 64 DMA buffer descriptors.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 MAINTAINERS                                 |    9 +
 drivers/net/ethernet/Kconfig                |    1 +
 drivers/net/ethernet/Makefile               |    1 +
 drivers/net/ethernet/men/Kconfig            |   34 +
 drivers/net/ethernet/men/Makefile           |    6 +
 drivers/net/ethernet/men/z87/Makefile       |    7 +
 drivers/net/ethernet/men/z87/men_z87_main.c | 1231 +++++++++++++++++++
 7 files changed, 1289 insertions(+)
 create mode 100644 drivers/net/ethernet/men/Kconfig
 create mode 100644 drivers/net/ethernet/men/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/Makefile
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..bed68ccc8a49 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -18071,6 +18071,15 @@ L:	linux-watchdog@vger.kernel.org
 S:	Maintained
 F:	drivers/watchdog/menz69_wdt.c
=20
+MEN Z087 ETHERNET ADAPTER DRIVER
+M:	Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@duagon.com>
+R:	Filip Jensen <dev-Felipe.Jensen@duagon.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	drivers/net/ethernet/men/Kconfig
+F:	drivers/net/ethernet/men/Makefile
+F:	drivers/net/ethernet/men/z87/*
+
 MESON AO CEC DRIVER FOR AMLOGIC SOCS
 M:	Neil Armstrong <neil.armstrong@linaro.org>
 L:	linux-media@vger.kernel.org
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
diff --git a/drivers/net/ethernet/men/Kconfig b/drivers/net/ethernet/men/Kc=
onfig
new file mode 100644
index 000000000000..c4c94f5036f8
--- /dev/null
+++ b/drivers/net/ethernet/men/Kconfig
@@ -0,0 +1,34 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# MEN MCB network device configuration
+#
+
+config NET_VENDOR_MEN
+	bool "MEN MCB ethernet devices"
+	depends on I2C && MCB
+	help
+	  If you have a network (Ethernet) chipset belonging to this class,
+	  say Y.
+
+	  Note that the answer to this question does not directly affect
+	  the kernel: saying N will just cause the configurator to skip all
+	  the questions regarding MEN ip cores. If you say Y, you will be asked
+	  for your specific ip core/driver in the following questions.
+
+if NET_VENDOR_MEN
+
+config NET_MEN_Z087
+	tristate "Z087 ethernet devices"
+	depends on I2C
+	depends on MCB
+	select PHYLINK
+	select MII
+	select I2C_ALGOBIT
+	help
+	  If you have a Z087 ethernet network (Ethernet) card,
+	  answer Y here.
+
+	  To compile this driver as a module, choose M here. The module
+	  will be called men_z87_eth.
+
+endif #NET_VENDOR_MEN
diff --git a/drivers/net/ethernet/men/Makefile b/drivers/net/ethernet/men/M=
akefile
new file mode 100644
index 000000000000..328fc8485f71
--- /dev/null
+++ b/drivers/net/ethernet/men/Makefile
@@ -0,0 +1,6 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Makefile for the MEN MCB network device drivers.
+#
+
+obj-$(CONFIG_NET_MEN_Z087) +=3D z87/
diff --git a/drivers/net/ethernet/men/z87/Makefile b/drivers/net/ethernet/m=
en/z87/Makefile
new file mode 100644
index 000000000000..2f8a864abf0a
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/Makefile
@@ -0,0 +1,7 @@
+# SPDX-License-Identifier: GPL-2.0-only
+# Makefile for the MEN Z087 network device driver.
+#
+
+obj-$(CONFIG_NET_MEN_Z087) +=3D men_z87_eth.o
+
+men_z87_eth-y :=3D men_z87_phy.o men_z87_ethtool.o men_z87_i2c.o men_z87_m=
ain.o
diff --git a/drivers/net/ethernet/men/z87/men_z87_main.c b/drivers/net/ethe=
rnet/men/z87/men_z87_main.c
new file mode 100644
index 000000000000..eef533710a88
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_main.c
@@ -0,0 +1,1231 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* men_z87_main.c: MEN Z087 ethernet driver.
+ *
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/mcb.h>
+#include <linux/dma-mapping.h>
+#include <linux/device.h>
+#include <linux/etherdevice.h>
+#include <linux/netdevice.h>
+#include <linux/workqueue.h>
+#include <linux/interrupt.h>
+#include <linux/spinlock.h>
+#include <linux/if_ether.h>
+#include <linux/if_vlan.h>
+#include <linux/version.h>
+#include <linux/module.h>
+#include <linux/kernel.h>
+
+#include <linux/skbuff.h>
+#include <linux/types.h>
+#include <linux/fcntl.h>
+#include <linux/delay.h>
+#include <linux/errno.h>
+#include <linux/sched.h>
+#include <linux/i2c.h>
+#include <linux/pci.h>
+#include <asm/page.h>
+#include <linux/io.h>
+#include <linux/iopoll.h>
+#include <linux/crc32.h>
+#include <net/netdev_queues.h>
+
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_i2c.h"
+#include "men_z87_phy.h"
+
+/* common driver defines */
+#define MEN_ETH_ID_Z087		0x57
+#define Z087_IDLE_POLL_US	10
+#define Z087_IDLE_TIMEOUT_US	10000
+#define Z087_ETHBUF_SIZE	0x1000		/* size of 1 BD, PAGESZ aligned */
+#define Z087_CFGREG_SIZE	0x800		/* all from MODER to last Rx BD */
+#define Z087_WD_TX_TIMEOUT		(5 * HZ)	/* 5 seconds TX wait timeout */
+#define Z087_PACKLEN_DEFAULT	0x003c05fc	/* packet length defaults (without=
 FCS) */
+
+#define Z87_DEF_MSG_ENABLE	  \
+	(NETIF_MSG_DRV		| \
+	 NETIF_MSG_PROBE	| \
+	 NETIF_MSG_LINK		| \
+	 NETIF_MSG_TIMER	| \
+	 NETIF_MSG_IFDOWN	| \
+	 NETIF_MSG_IFUP		| \
+	 NETIF_MSG_RX_ERR	| \
+	 NETIF_MSG_TX_ERR)
+
+/* MCAST defines */
+#define MCAST_MULT_SHFT		26	/* bit shift to calculate hash bin */
+#define MCAST_HASH_MASK		0x3f	/* pass up only lower 6 bit */
+
+/* IRQ defines */
+#define Z087_IRQ_TX		(OETH_INT_TXF | OETH_INT_TXE)
+#define Z087_IRQ_RX		(OETH_INT_RXF | OETH_INT_RXE)
+#define Z087_IRQ_ALL		(Z087_IRQ_TX | Z087_IRQ_RX)
+
+static void z87_save_mac(struct net_device *dev, const u8 *mac)
+{
+	z87_write32(dev, Z087_REG_MAC_ADDR0,
+		    mac[2] << 24 |
+		    mac[3] << 16 |
+		    mac[4] << 8 |
+		    mac[5]
+	);
+
+	z87_write32(dev, Z087_REG_MAC_ADDR1, mac[0] << 8 | mac[1]);
+}
+
+static void z87_load_mac(struct net_device *dev, u8 *mac)
+{
+	u32 mac0_reg =3D 0, mac1_reg =3D 0;
+
+	mac0_reg =3D z87_read32(dev, Z087_REG_MAC_ADDR0);
+	mac1_reg =3D z87_read32(dev, Z087_REG_MAC_ADDR1);
+
+	mac[0] =3D (mac1_reg >> 8) & 0xff;
+	mac[1] =3D (mac1_reg >> 0) & 0xff;
+	mac[2] =3D (mac0_reg >> 24) & 0xff;
+	mac[3] =3D (mac0_reg >> 16) & 0xff;
+	mac[4] =3D (mac0_reg >> 8) & 0xff;
+	mac[5] =3D (mac0_reg >> 0) & 0xff;
+}
+
+static void z87_hash_table_setup(struct net_device *dev)
+{
+	struct netdev_hw_addr *ha =3D NULL;
+	u32 bin_pos =3D 0;
+	u32 hash0 =3D 0;
+	u32 hash1 =3D 0;
+	u32 crc;
+
+	if (dev->flags & IFF_ALLMULTI) {
+		/* Every multicast hash bin must match in all-multicast mode. */
+		hash0 =3D 0xffffffff;
+		hash1 =3D 0xffffffff;
+	} else {
+		netdev_for_each_mc_addr(ha, dev) {
+			crc =3D ether_crc(ETH_ALEN, ha->addr);
+			bin_pos =3D ((crc >> MCAST_MULT_SHFT) & MCAST_HASH_MASK);
+
+			if (bin_pos > 31)
+				hash1 |=3D BIT(bin_pos - 32);
+			else
+				hash0 |=3D BIT(bin_pos);
+		}
+	}
+
+	z87_write32(dev, Z087_REG_HASH_ADDR0, hash0);
+	z87_write32(dev, Z087_REG_HASH_ADDR1, hash1);
+}
+
+static void z87_set_rx_mode(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	if (dev->flags & IFF_PROMISC) {
+		if (!(z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO))
+			z87_set_mode_flags(dev, OETH_MODER_PRO);
+	} else {
+		if (z87_read32(dev, Z087_REG_MODER) & OETH_MODER_PRO)
+			z87_clear_mode_flags(dev, OETH_MODER_PRO);
+	}
+
+	z87_hash_table_setup(dev);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+}
+
+static inline int z87_tx_full(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		return ~z87_read32(dev, Z087_REG_TXEMPTY0) & (BIT(idx));
+	else
+		return ~z87_read32(dev, Z087_REG_TXEMPTY1) & (BIT(idx - 32));
+}
+
+static inline void z87_tx_doorbell(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		z87_write32(dev, Z087_REG_TXEMPTY0, BIT(idx));
+	else
+		z87_write32(dev, Z087_REG_TXEMPTY1, BIT(idx - 32));
+}
+
+static inline void z87_rx_complete(struct net_device *dev, int idx)
+{
+	if (idx < 32)
+		z87_write32(dev, Z087_REG_RXEMPTY0, BIT(idx));
+	else
+		z87_write32(dev, Z087_REG_RXEMPTY1, BIT(idx - 32));
+}
+
+static int z87_set_mac_address(struct net_device *dev, void *p)
+{
+	struct sockaddr *addr =3D p;
+	int res;
+
+	res =3D eth_prepare_mac_addr_change(dev, p);
+	if (res < 0) {
+		netdev_err(dev, "Failed to prepare MAC address change\n");
+		return res;
+	}
+
+	z87_save_mac(dev, addr->sa_data);
+
+	eth_commit_mac_addr_change(dev, p);
+
+	return 0;
+}
+
+static int z87_alloc_rx_bd(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 i =3D 0, failed_idx =3D 0;
+	dma_addr_t mem_hw_dma =3D 0;
+	void *mem_virt_dma =3D NULL;
+
+	for (i =3D 0; i < Z087_RBD_NUM; i++) {
+		mem_virt_dma =3D dma_alloc_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+						  &mem_hw_dma, GFP_KERNEL);
+		if (!mem_virt_dma) {
+			failed_idx =3D i;
+			netdev_err(dev, "Failed to allocate Rx buffer %d\n", i);
+			goto free_previous_rx_bd;
+		}
+
+		np->rx_bd[i].addr =3D mem_virt_dma;
+		np->rx_bd[i].dma =3D mem_hw_dma;
+
+		z87_rbd_set_addr(np, i, mem_hw_dma);
+	}
+
+	return 0;
+
+free_previous_rx_bd:
+	for (i =3D 0; i < failed_idx; i++) {
+		if (np->rx_bd[i].addr) {
+			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
+			np->rx_bd[i].addr =3D NULL;
+			np->rx_bd[i].dma =3D 0;
+		}
+	}
+
+	return -ENOMEM;
+}
+
+static void z87_free_rx_bd(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 i =3D 0;
+
+	for (i =3D 0; i < Z087_RBD_NUM; i++) {
+		/* Complete any pending RX for this BD */
+		z87_rx_complete(dev, i);
+		z87_rbd_set_addr(np, i, 0);
+
+		if (np->rx_bd[i].addr) {
+			dma_free_coherent(np->dma_dev, Z087_ETHBUF_SIZE,
+					  (void *)np->rx_bd[i].addr, np->rx_bd[i].dma);
+			np->rx_bd[i].addr =3D NULL;
+			np->rx_bd[i].dma =3D 0;
+		}
+	}
+}
+
+static int z87_bd_setup(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	memset((char *)np->bd_base, 0x00, Z087_BD_AREA_SIZE);
+
+	/* Alloc Receive BDs */
+	res =3D z87_alloc_rx_bd(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to allocate Rx BDs\n");
+		return res;
+	}
+
+	return 0;
+}
+
+static int z87_dev_register(struct net_device *dev)
+{
+	int res;
+
+	/* Tell the stack that the hardware handles the FCS */
+	dev->hw_features |=3D NETIF_F_RXFCS;
+
+	/* Tell explicitly the stack not support SG, FRAGLIST, and GSO */
+	dev->hw_features &=3D ~(NETIF_F_SG | NETIF_F_FRAGLIST | NETIF_F_GSO_MASK)=
;
+	dev->vlan_features |=3D dev->hw_features;
+	dev->features |=3D (dev->hw_features & ~NETIF_F_RXFCS);
+
+	dev->watchdog_timeo =3D Z087_WD_TX_TIMEOUT;
+
+	/* Tell the stack the maximum number of segments for TSO */
+	netif_set_tso_max_segs(dev, 1);
+
+	res =3D register_netdev(dev);
+	if (res < 0)
+		return res;
+
+	return 0;
+}
+
+static bool z87_rx_bd_errors(struct net_device *dev, unsigned int idx)
+{
+	const u16 rx_err_mask =3D OETH_RX_BD_OVERRUN | OETH_RX_BD_INVSYMB |
+		OETH_RX_BD_DRIBBLE | OETH_RX_BD_TOOLONG |
+		OETH_RX_BD_SHORT | OETH_RX_BD_CRCERR |
+		OETH_RX_BD_LATECOL;
+	struct z87_private *np =3D netdev_priv(dev);
+	u16 rx_err_flags;
+
+	rx_err_flags =3D z87_rbd_get_flags(np, idx, rx_err_mask);
+	if (!rx_err_flags)
+		return false;
+
+	if (rx_err_flags & OETH_RX_BD_OVERRUN)
+		DEV_STATS_INC(dev, rx_over_errors);
+
+	if (rx_err_flags & OETH_RX_BD_INVSYMB)
+		DEV_STATS_INC(dev, rx_frame_errors);
+
+	if (rx_err_flags & OETH_RX_BD_DRIBBLE)
+		DEV_STATS_INC(dev, rx_frame_errors);
+
+	if (rx_err_flags & OETH_RX_BD_TOOLONG)
+		DEV_STATS_INC(dev, rx_length_errors);
+
+	if (rx_err_flags & OETH_RX_BD_SHORT)
+		DEV_STATS_INC(dev, rx_length_errors);
+
+	if (rx_err_flags & OETH_RX_BD_CRCERR)
+		DEV_STATS_INC(dev, rx_crc_errors);
+
+	if (rx_err_flags & OETH_RX_BD_LATECOL)
+		DEV_STATS_INC(dev, collisions);
+
+	DEV_STATS_INC(dev, rx_errors);
+
+	z87_rbd_clear_flags(np, idx, rx_err_mask);
+
+	return true;
+}
+
+static void z87_tx_bd_errors(struct net_device *dev, int idx)
+{
+	const u16 tx_err_mask =3D OETH_TX_BD_DEFER | OETH_TX_BD_CARRIER |
+		OETH_TX_BD_UNDERRUN | OETH_TX_BD_RETLIM |
+		OETH_TX_BD_LATECOL | OETH_TX_BD_RETRY;
+	struct z87_private *np =3D netdev_priv(dev);
+	u16 tx_bd_flags;
+
+	tx_bd_flags =3D z87_tbd_get_flags(np, idx, tx_err_mask);
+	if (!tx_bd_flags)
+		return;
+
+	if (tx_bd_flags & OETH_TX_BD_CARRIER)
+		DEV_STATS_INC(dev, tx_carrier_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_UNDERRUN)
+		DEV_STATS_INC(dev, tx_fifo_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_RETLIM)
+		DEV_STATS_INC(dev, tx_aborted_errors);
+
+	if (tx_bd_flags & OETH_TX_BD_LATECOL)
+		DEV_STATS_INC(dev, tx_window_errors);
+
+	DEV_STATS_INC(dev, tx_errors);
+	DEV_STATS_ADD(dev, collisions, (tx_bd_flags & OETH_TX_BD_RETRY) >> 4);
+
+	z87_tbd_clear_flags(np, idx, tx_err_mask);
+}
+
+static int z87_wait_core_idle(struct net_device *dev)
+{
+	const u32 idle_mask =3D OETH_MODER_RX_IDLE | OETH_MODER_TX_IDLE;
+	u32 status;
+	int res;
+
+	res =3D read_poll_timeout(z87_read32, status,
+				(status & idle_mask) =3D=3D idle_mask,
+				Z087_IDLE_POLL_US, Z087_IDLE_TIMEOUT_US,
+				false, dev, Z087_REG_MODER);
+	if (res)
+		netdev_err(dev, "Core idle timeout: MODER=3D0x%08x\n", status);
+
+	return res;
+}
+
+static int z87_core_reset(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	/*
+	 * Clearing RXEN/TXEN resets the RX/TX areas. Both IDLE bits must
+	 * be set before the Wishbone area can safely be reconfigured.
+	 * Pending descriptors need not be consumed while reset is asserted.
+	 */
+	raw_spin_lock_irqsave(&np->lock, flags);
+	z87_clear_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	res =3D z87_wait_core_idle(dev);
+	if (res < 0)
+		return res;
+
+	z87_write32(dev, Z087_REG_BDSTART, 0);
+
+	/* Flush the descriptor-table detach before releasing DMA memory. */
+	z87_read32(dev, Z087_REG_BDSTART);
+
+	/* Confirm both engines are still idle after the table detach. */
+	return z87_wait_core_idle(dev);
+}
+
+static void z87_clean_tx_ring(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int i;
+
+	spin_lock_bh(&np->tx_lock);
+
+	for (i =3D 0; i < Z087_TBD_NUM; i++) {
+		if (np->tx_bd[i].skb) {
+			dma_unmap_single(np->dma_dev, np->tx_bd[i].dma,
+					 (size_t)np->tx_bd[i].skb->len, DMA_TO_DEVICE);
+			dev_kfree_skb_any(np->tx_bd[i].skb);
+			np->tx_bd[i].skb =3D NULL;
+			np->tx_bd[i].dma =3D 0;
+			DEV_STATS_INC(dev, tx_dropped);
+		}
+	}
+
+	np->cur_tx =3D 0;
+	np->dty_tx =3D 0;
+
+	netdev_reset_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static int z87_chipset_init(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to reset core\n");
+		return res;
+	}
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	z87_set_mode_flags(dev, np->features);
+
+	z87_write32(dev, Z087_REG_PACKLEN, Z087_PACKLEN_DEFAULT);
+
+	/* attach BD desc table address to hardware */
+	z87_write32(dev, Z087_REG_BDSTART, np->bd_hw);
+
+	/* initialize all 64 Rx BDs as empty (ready for hardware) */
+	z87_write32(dev, Z087_REG_RXEMPTY0, 0xffffffff);
+	z87_write32(dev, Z087_REG_RXEMPTY1, 0xffffffff);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	/* set management indices */
+	np->cur_tx =3D 0;
+	np->dty_tx =3D 0;
+	np->cur_rx =3D 0;
+
+	return 0;
+}
+
+/* Retry quiescing a core that failed to stop; release retained DMA buffer=
s on success */
+static int z87_hw_recover(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	if (!test_bit(__Z87_HW_DEAD, &np->state))
+		return 0;
+
+	res =3D z87_core_reset(dev);
+	if (res < 0)
+		return res;
+
+	z87_clean_tx_ring(dev);
+	z87_free_rx_bd(dev);
+
+	clear_bit(__Z87_HW_DEAD, &np->state);
+
+	return 0;
+}
+
+static int z87_release_tx(struct net_device *dev, int idx, int budget)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct sk_buff *skb;
+	int bytes =3D 0;
+
+	z87_tx_bd_errors(dev, idx);
+
+	skb =3D np->tx_bd[idx].skb;
+
+	if (likely(skb)) {
+		dma_unmap_single(np->dma_dev, np->tx_bd[idx].dma,
+				 (size_t)skb->len, DMA_TO_DEVICE);
+		bytes =3D skb->len;
+		np->tx_bd[idx].skb =3D NULL;
+		napi_consume_skb(skb, budget);
+	}
+
+	return bytes;
+}
+
+static void z87_reclaim_tx(struct net_device *dev, int budget)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned int tx0, tx1;
+	int released =3D 0;
+	int bytes =3D 0;
+	u64 tx_reg;
+
+	spin_lock_bh(&np->tx_lock);
+
+	tx0 =3D z87_read32(dev, Z087_REG_TXEMPTY0);
+	tx1 =3D z87_read32(dev, Z087_REG_TXEMPTY1);
+
+	tx_reg =3D ((u64)tx1 << 32) | tx0;
+
+	while (np->dty_tx !=3D np->cur_tx) {
+		unsigned int entry =3D np->dty_tx & (Z087_TBD_NUM - 1);
+
+		if (!(tx_reg & BIT_ULL(entry)))
+			break;
+
+		bytes +=3D z87_release_tx(dev, entry, budget);
+		released++;
+		np->dty_tx++;
+	}
+
+	if (released)
+		netdev_completed_queue(dev, released, bytes);
+
+	if (!test_bit(__Z87_DOWN, &np->state) && netif_queue_stopped(dev) &&
+	    (np->cur_tx - np->dty_tx) <=3D (Z087_TBD_NUM / 2))
+		netif_wake_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static int z87_hw_start(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	res =3D z87_hw_recover(dev);
+	if (res < 0) {
+		netdev_err(dev, "Hardware still not idle, refusing to start\n");
+		return res;
+	}
+
+	res =3D z87_chipset_init(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to initialize chipset\n");
+		return res;
+	}
+
+	/* setup the Tx/Rx buffer descriptors */
+	res =3D z87_bd_setup(dev);
+	if (res < 0) {
+		netdev_err(dev, "Failed to setup BDs\n");
+		return res;
+	}
+
+	napi_enable(&np->napi);
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+	clear_bit(__Z87_DOWN, &np->state);
+
+	/* clear any pending spurious IRQs */
+	z87_write32(dev, Z087_REG_INT_SRC, Z087_IRQ_ALL);
+	z87_enable_irqs(dev, Z087_IRQ_ALL);
+
+	/* tell hardware we are ready */
+	z87_set_mode_flags(dev, OETH_MODER_RXEN | OETH_MODER_TXEN);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	phylink_start(np->phy.phylink);
+
+	return 0;
+}
+
+static int z87_hw_stop(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	unsigned long flags;
+	int res;
+
+	/* already stopped by a previous failed attempt (napi disabled, phy stopp=
ed) */
+	if (test_bit(__Z87_HW_DEAD, &np->state))
+		return -EIO;
+
+	spin_lock_bh(&np->tx_lock);
+	set_bit(__Z87_DOWN, &np->state);
+	spin_unlock_bh(&np->tx_lock);
+	netif_tx_disable(dev);
+
+	phylink_stop(np->phy.phylink);
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+
+	/* disable all IRQs */
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+	z87_read32(dev, Z087_REG_INT_MASK);
+
+	/* clean spurious left IRQs */
+	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
+
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	synchronize_irq(dev->irq);
+	napi_disable(&np->napi);
+
+	/* reset the core, leave DMA engine idle prior to freeing buffers */
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		set_bit(__Z87_HW_DEAD, &np->state);
+
+		/* Do not free DMA memory: hardware might still be accessing it */
+		return res;
+	}
+
+	/* reclaim any completed Tx BDs */
+	z87_reclaim_tx(dev, 0);
+
+	/* clean and free any uncompleted Tx BDs */
+	z87_clean_tx_ring(dev);
+
+	/* free all Rx buffers */
+	z87_free_rx_bd(dev);
+
+	return 0;
+}
+
+static void z87_reset_task(struct work_struct *work)
+{
+	struct z87_private *np =3D container_of(work,
+					      struct z87_private,
+					      reset_task);
+	struct net_device *dev =3D np->dev;
+	bool queue_stopped, tx_full;
+
+	/* On contention, the next watchdog timeout calls us again */
+	if (!rtnl_trylock())
+		return;
+
+	if (!netif_running(dev) || !netif_carrier_ok(dev))
+		goto unlock;
+
+	spin_lock_bh(&np->tx_lock);
+	queue_stopped =3D netif_queue_stopped(dev);
+	tx_full =3D z87_tx_full(dev, np->cur_tx & (Z087_TBD_NUM - 1));
+	spin_unlock_bh(&np->tx_lock);
+
+	netdev_err(dev, "%s: NETDEV WATCHDOG timeout! (queue %s, %s)\n",
+		   dev->name,
+		   queue_stopped ? "stopped" : "running",
+		   tx_full ? "full" : "empty");
+
+	if (z87_hw_stop(dev) < 0)
+		goto unlock;
+	if (z87_hw_start(dev) < 0)
+		goto unlock;
+
+	spin_lock_bh(&np->tx_lock);
+	DEV_STATS_INC(dev, tx_errors);
+	spin_unlock_bh(&np->tx_lock);
+
+	if (netif_queue_stopped(dev))
+		netif_wake_queue(dev);
+
+unlock:
+	rtnl_unlock();
+}
+
+static void z87_tx_timeout(struct net_device *dev, unsigned int txqueue)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	schedule_work(&np->reset_task);
+}
+
+static inline bool z87_rx_bd_is_full(u32 rx0, u32 rx1, unsigned int pos)
+{
+	return (pos < 32) ? !!(rx0 & BIT(pos)) : !!(rx1 & BIT(pos - 32));
+}
+
+static inline int z87_next_bd(int pos, int width)
+{
+	return (pos + 1) % width;
+}
+
+static void z87_pass_packet(struct napi_struct *napi, unsigned int idx)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	struct net_device *dev =3D np->dev;
+	struct sk_buff *skb =3D NULL;
+	u32 pkt_len =3D 0;
+
+	if (unlikely(z87_rx_bd_errors(dev, idx)))
+		goto out_err;
+
+	pkt_len	=3D z87_rbd_get_len(np, idx);
+
+	if (unlikely(!np->rx_bd[idx].addr)) {
+		DEV_STATS_INC(dev, rx_errors);
+		goto out_err;
+	}
+
+	if (likely(!(dev->features & NETIF_F_RXFCS))) {
+		if (unlikely(pkt_len <=3D ETH_FCS_LEN)) {
+			DEV_STATS_INC(dev, rx_length_errors);
+			DEV_STATS_INC(dev, rx_errors);
+			goto out_err;
+		}
+		pkt_len -=3D ETH_FCS_LEN;
+	}
+
+	if (unlikely(pkt_len < ETH_HLEN) ||
+	    unlikely(pkt_len > Z087_ETHBUF_SIZE)) {
+		DEV_STATS_INC(dev, rx_length_errors);
+		DEV_STATS_INC(dev, rx_errors);
+		goto out_err;
+	}
+
+	skb =3D dev_alloc_skb(pkt_len + NET_IP_ALIGN);
+
+	if (unlikely(!skb)) {
+		DEV_STATS_INC(dev, rx_dropped);
+		goto out_err;
+	}
+
+	skb->dev =3D dev;
+
+	/* 16 byte align the IP fields. */
+	skb_reserve(skb, NET_IP_ALIGN);
+	skb_copy_to_linear_data(skb, (np->rx_bd[idx].addr), pkt_len);
+
+	skb_put(skb, pkt_len);
+	skb->protocol =3D eth_type_trans(skb, dev);
+
+	/* tell network stack... */
+	dev_sw_netstats_rx_add(dev, pkt_len);
+	napi_gro_receive(napi, skb);
+
+out_err:
+	/* clean processed Rx BD nonempty Flag */
+	z87_rx_complete(dev, idx);
+}
+
+static int z87_process_rx(struct napi_struct *napi, int weight)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	u32 cur_rx =3D np->cur_rx;
+	struct net_device *dev =3D np->dev;
+	unsigned int rx0, rx1;
+	int i, frames =3D 0;
+	u64 rx_reg;
+
+	rx0 =3D z87_read32(dev, Z087_REG_RXEMPTY0);
+	rx1 =3D z87_read32(dev, Z087_REG_RXEMPTY1);
+	rx_reg =3D ((u64)rx1 << 32) | rx0;
+
+	if (rx_reg & BIT_ULL(cur_rx))
+		return 0;
+
+	for (i =3D 0; i < weight; i++) {
+		z87_pass_packet(napi, cur_rx);
+		frames++;
+
+		cur_rx =3D z87_next_bd(cur_rx, Z087_RBD_NUM);
+		np->cur_rx =3D cur_rx;
+
+		/* are we done ? */
+		if (rx_reg & BIT_ULL(cur_rx))
+			break;
+	}
+
+	return frames;
+}
+
+static int z87_poll(struct napi_struct *napi, int budget)
+{
+	struct z87_private *np =3D container_of(napi, struct z87_private, napi);
+	struct net_device *dev =3D np->dev;
+	unsigned long flags;
+	int npackets =3D 0;
+
+	z87_reclaim_tx(dev, budget);
+
+	npackets =3D z87_process_rx(napi, budget);
+
+	if (npackets < budget && napi_complete_done(napi, npackets)) {
+		raw_spin_lock_irqsave(&np->lock, flags);
+		if (!test_bit(__Z87_DOWN, &np->state))
+			z87_enable_irqs(dev, Z087_IRQ_ALL);
+		raw_spin_unlock_irqrestore(&np->lock, flags);
+	}
+
+	return npackets;
+}
+
+static irqreturn_t z87_irq(int irq, void *dev_id)
+{
+	struct net_device *dev =3D (struct net_device *)dev_id;
+	struct z87_private *np =3D netdev_priv(dev);
+	u32 status, mask;
+
+	raw_spin_lock(&np->lock);
+
+	status =3D z87_read32(dev, Z087_REG_INT_SRC) & Z087_IRQ_ALL;
+	mask =3D z87_read32(dev, Z087_REG_INT_MASK);
+
+	status &=3D mask;
+
+	if (unlikely(!status)) {
+		raw_spin_unlock(&np->lock);
+		return IRQ_NONE;
+	}
+
+	/* acknowledge interrupts */
+	z87_write32(dev, Z087_REG_INT_SRC, status);
+
+	/* disable interrupts */
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+
+	if (likely(!test_bit(__Z87_DOWN, &np->state) &&
+		   napi_schedule_prep(&np->napi)))
+		__napi_schedule(&np->napi);
+
+	raw_spin_unlock(&np->lock);
+
+	return IRQ_HANDLED;
+}
+
+static int z87_open(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	int res;
+
+	res =3D phylink_connect_phy(np->phy.phylink, np->phy.phydev);
+	if (res < 0) {
+		netdev_err(dev, "unable to connect PHY: %d\n", res);
+		return res;
+	}
+
+	res =3D request_irq(dev->irq, z87_irq, IRQF_SHARED, dev->name, dev);
+	if (res < 0) {
+		netdev_err(dev, "*** unable to get IRQ %d.\n", dev->irq);
+		goto disconnect_phy;
+	}
+
+	res =3D z87_hw_start(dev);
+	if (res < 0) {
+		netdev_err(dev, "*** hardware start failed!\n");
+		goto release_irq;
+	}
+
+	return 0;
+
+release_irq:
+	free_irq(dev->irq, dev);
+disconnect_phy:
+	phylink_disconnect_phy(np->phy.phylink);
+	return res;
+}
+
+static int z87_close(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	cancel_work_sync(&np->reset_task);
+
+	z87_hw_stop(dev);
+
+	free_irq(dev->irq, dev);
+
+	phylink_disconnect_phy(np->phy.phylink);
+
+	return 0;
+}
+
+static int z87_start_xmit(struct sk_buff *skb, struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	dma_addr_t dma_hndler =3D 0;
+	unsigned int tx_idx =3D 0;
+
+	spin_lock_bh(&np->tx_lock);
+
+	if (unlikely(test_bit(__Z87_DOWN, &np->state))) {
+		netif_stop_queue(dev);
+		spin_unlock_bh(&np->tx_lock);
+		return NETDEV_TX_BUSY;
+	}
+
+	if (unlikely(np->cur_tx - np->dty_tx >=3D Z087_TBD_NUM)) {
+		netdev_warn(dev, "tx ring full, stopping queue\n");
+		netif_stop_queue(dev);
+		spin_unlock_bh(&np->tx_lock);
+		return NETDEV_TX_BUSY;
+	}
+
+	tx_idx =3D np->cur_tx & (Z087_TBD_NUM - 1);
+
+	if (unlikely(skb->len > Z087_ETHBUF_SIZE)) {
+		netdev_warn(dev, "tx frame too long (%d bytes)\n", skb->len);
+		goto drop;
+	}
+
+	if (skb_put_padto(skb, ETH_ZLEN))
+		goto unlock;
+
+	dma_hndler =3D dma_map_single(np->dma_dev, skb->data, skb->len, DMA_TO_DE=
VICE);
+	if (unlikely(dma_mapping_error(np->dma_dev, dma_hndler))) {
+		netdev_err(dev, "DMA mapping error for tx buffer %d\n", tx_idx);
+		goto drop;
+	}
+
+	z87_tbd_set_addr(np, tx_idx, dma_hndler);
+	z87_tbd_set_len(np, tx_idx, skb->len);
+
+	skb_tx_timestamp(skb);
+
+	z87_tx_doorbell(dev, tx_idx);
+
+	/* Update net statistics */
+	dev_sw_netstats_tx_add(dev, 1, skb->len);
+
+	np->tx_bd[tx_idx].skb =3D skb;
+	np->tx_bd[tx_idx].dma =3D dma_hndler;
+
+	netdev_sent_queue(dev, skb->len);
+
+	np->cur_tx++;
+
+	/* congestion: is tx ring full now? */
+	if (unlikely(np->cur_tx - np->dty_tx >=3D Z087_TBD_NUM))
+		netif_stop_queue(dev);
+
+	spin_unlock_bh(&np->tx_lock);
+
+	return NETDEV_TX_OK;
+
+drop:
+	dev_kfree_skb_any(skb);
+unlock:
+	DEV_STATS_INC(dev, tx_dropped);
+	spin_unlock_bh(&np->tx_lock);
+	return NETDEV_TX_OK;
+}
+
+static int z87_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+{
+	switch (cmd) {
+	case SIOCGMIIPHY:
+	case SIOCGMIIREG:
+	case SIOCSMIIREG:
+		return z87_phy_ioctl(dev, ifr, cmd);
+	default:
+		break;
+	}
+
+	return -EOPNOTSUPP;
+}
+
+static const struct net_device_ops z87_netdev_ops =3D {
+	.ndo_open		=3D z87_open,
+	.ndo_stop		=3D z87_close,
+	.ndo_start_xmit		=3D z87_start_xmit,
+	.ndo_eth_ioctl		=3D z87_ioctl,
+	.ndo_tx_timeout		=3D z87_tx_timeout,
+	.ndo_set_rx_mode	=3D z87_set_rx_mode,
+	.ndo_validate_addr	=3D eth_validate_addr,
+	.ndo_set_mac_address	=3D z87_set_mac_address,
+	.ndo_get_stats64	=3D dev_get_tstats64,
+};
+
+static void z87_load_mac_addr(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	u8 mac[ETH_ALEN] =3D {0, 0, 0, 0, 0, 0};
+	struct sockaddr addr;
+	int res;
+
+	z87_load_mac(dev, mac);
+
+	if (is_valid_ether_addr(mac)) {
+		memcpy(addr.sa_data, mac, ETH_ALEN);
+		goto end;
+	}
+
+	res =3D z87_i2c_load_mac_from_eeprom(np->i2c, mac);
+	if (!res && is_valid_ether_addr(mac)) {
+		memcpy(addr.sa_data, mac, ETH_ALEN);
+		goto end;
+	}
+
+	eth_hw_addr_random(dev);
+	memcpy(addr.sa_data, dev->dev_addr, ETH_ALEN);
+end:
+	z87_set_mac_address(dev, &addr);
+}
+
+static int z87_probe(struct mcb_device *mdev,
+		     const struct mcb_device_id *id)
+{
+	struct net_device *dev =3D NULL;
+	struct z87_private *np =3D NULL;
+	void *mem_virt_dma =3D NULL;
+	dma_addr_t mem_hw_dma;
+	struct resource *mem;
+	int res =3D -ENXIO;
+
+	mem =3D mcb_request_mem(mdev, dev_name(&mdev->dev));
+	if (IS_ERR(mem))
+		return PTR_ERR(mem);
+
+	dev =3D devm_alloc_etherdev(&mdev->dev, sizeof(struct z87_private));
+	if (!dev) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->tstats =3D devm_netdev_alloc_pcpu_stats(&mdev->dev, struct pcpu_sw_n=
etstats);
+	if (!dev->tstats) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	if (dma_set_mask_and_coherent(mdev->dma_dev, DMA_BIT_MASK(32))) {
+		netdev_err(dev, "can't set 32bit DMA mask, aborting\n");
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->base_addr =3D (unsigned long)devm_ioremap(&mdev->dev, mem->start, Z0=
87_CFGREG_SIZE);
+	if (!dev->base_addr) {
+		res =3D -ENOMEM;
+		goto err_mem;
+	}
+
+	dev->irq =3D mcb_get_irq(mdev);
+
+	SET_NETDEV_DEV(dev, &mdev->dev);
+
+	dev->netdev_ops =3D &z87_netdev_ops;
+	dev->ethtool_ops =3D &men_z87_ethtool_ops;
+	dev->min_mtu =3D ETH_MIN_MTU;
+	dev->max_mtu =3D ETH_DATA_LEN;
+
+	np =3D netdev_priv(dev);
+	np->parent =3D &mdev->dev;
+	np->mem =3D mem;
+	np->dma_dev =3D mdev->dma_dev;
+
+	raw_spin_lock_init(&np->lock);
+	spin_lock_init(&np->tx_lock);
+	set_bit(__Z87_DOWN, &np->state);
+
+	/* Ensure core is in a quiescent state and IRQs disabled from the start *=
/
+	z87_disable_irqs(dev, Z087_IRQ_ALL);
+	z87_write32(dev, Z087_REG_INT_SRC, 0x7f);
+
+	res =3D z87_core_reset(dev);
+	if (res < 0) {
+		netdev_err(dev, "unable to perform core reset on probe: %d\n", res);
+		goto err_mem;
+	}
+
+	mcb_set_drvdata(mdev, dev);
+
+	netif_napi_add(dev, &np->napi, z87_poll);
+
+	np->dev =3D dev;
+
+	/* set the default features for the Z87 device */
+	np->features =3D OETH_MODER_IFG | OETH_MODER_EXDFREN | OETH_MODER_CRCEN |
+		       OETH_MODER_BRO | OETH_MODER_PAD | OETH_MODER_RECSMALL;
+
+	np->phy.hf_supported =3D z87_read32(dev, Z087_REG_MODER) & OETH_MODER_HD_=
AVAL;
+
+	np->msg_enable =3D netif_msg_init(-1, Z87_DEF_MSG_ENABLE);
+
+	/*
+	 * get a coherent DMAable memory region for the BDs to have
+	 * the 64 Rx/Tx BD static in sync with IP core
+	 */
+	mem_virt_dma =3D dma_alloc_coherent(mdev->dma_dev,
+					  Z087_BD_AREA_SIZE, &mem_hw_dma, GFP_KERNEL);
+	if (!mem_virt_dma) {
+		res =3D -ENOMEM;
+		goto err_napi;
+	}
+
+	/* store for dma_free_coherent at module remove */
+	np->bd_base =3D (unsigned long)mem_virt_dma;
+	np->rx_desc =3D (struct z87_desc *)np->bd_base;
+	np->tx_desc =3D np->rx_desc + Z087_RBD_NUM;
+	np->bd_hw =3D mem_hw_dma;
+
+	/* clean BD Area */
+	memset((void *)np->bd_base, 0, Z087_BD_AREA_SIZE);
+
+	/* force new interrupt behavior */
+	z87_write32(dev, Z087_REG_COREREV,
+		    z87_read32(dev, Z087_REG_COREREV) | REG_COREREV_IRQNEWEN);
+
+	if (!(z87_read32(dev, Z087_REG_COREREV)
+		  & REG_COREREV_IRQNEWEN)) {
+		netdev_warn(dev, "%s: Couldn't set to new IRQ behavior\n", __func__);
+	}
+
+	/* init the process context work queue function to restart Z87 */
+	INIT_WORK(&np->reset_task, z87_reset_task);
+
+	/* Initialize i2c core */
+	np->i2c =3D z87_i2c_alloc(&mdev->dev, dev->base_addr);
+	if (IS_ERR(np->i2c)) {
+		res =3D PTR_ERR(np->i2c);
+		goto err_dma;
+	}
+
+	z87_load_mac_addr(dev);
+
+	res =3D z87_phy_register_mdio(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register MDIO bus\n");
+		goto err_i2c;
+	}
+
+	res =3D z87_phy_register(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register PHY\n");
+		goto err_unregister_mdio;
+	}
+
+	res =3D z87_dev_register(dev);
+	if (res < 0) {
+		netdev_err(dev, "Unable to register netdev\n");
+		goto err_phy_unregister;
+	}
+
+	netdev_info(dev, "MEN 16Z087 10/100 Ethernet controller (%pM)\n", dev->de=
v_addr);
+
+	return 0;
+
+err_phy_unregister:
+	z87_phy_unregister(dev);
+err_unregister_mdio:
+	z87_phy_unregister_mdio(dev);
+err_i2c:
+	z87_i2c_free(np->i2c);
+err_dma:
+	dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE, (void *)np->bd_base, =
np->bd_hw);
+err_napi:
+	netif_napi_del(&np->napi);
+err_mem:
+	mcb_set_drvdata(mdev, NULL);
+	mcb_release_mem(mem);
+
+	return res;
+}
+
+static void z87_remove(struct mcb_device *mdev)
+{
+	struct net_device *dev =3D mcb_get_drvdata(mdev);
+	struct z87_private *np =3D netdev_priv(dev);
+
+	/* disable reset task first */
+	cancel_work_sync(&np->reset_task);
+	unregister_netdev(dev);
+	z87_phy_unregister(dev);
+	z87_phy_unregister_mdio(dev);
+	netif_napi_del(&np->napi);
+	z87_i2c_free(np->i2c);
+	mcb_set_drvdata(mdev, NULL);
+
+	if (z87_hw_recover(dev) < 0) {
+		/*
+		 * The reset could not be confirmed and no hardware reset
+		 * mechanism is available through MCB. DMA may still be active,
+		 * so intentionally leak the DMA allocations until reboot.
+		 * Release the MMIO reservation so a later probe can retry
+		 * quiescing the core before allocating new DMA memory.
+		 */
+		dev_err(&mdev->dev, "Hardware still not idle, leaking DMA buffers\n");
+	} else {
+		dma_free_coherent(mdev->dma_dev, Z087_BD_AREA_SIZE,
+				  (void *)np->bd_base, np->bd_hw);
+	}
+
+	mcb_release_mem(np->mem);
+}
+
+static void z87_shutdown(struct mcb_device *mdev)
+{
+	struct net_device *dev =3D mcb_get_drvdata(mdev);
+	struct z87_private *np =3D netdev_priv(dev);
+
+	cancel_work_sync(&np->reset_task);
+
+	rtnl_lock();
+	netif_device_detach(dev);
+	dev_close(dev);
+	if (z87_hw_recover(dev) < 0)
+		netdev_err(dev, "Hardware still not idle at shutdown, retaining DMA buff=
ers\n");
+	rtnl_unlock();
+}
+
+static const struct mcb_device_id men_z87_ids[] =3D {
+	{ .device =3D MEN_ETH_ID_Z087 },
+	{ }
+};
+MODULE_DEVICE_TABLE(mcb, men_z87_ids);
+
+static struct mcb_driver mcb_driver =3D {
+	.driver =3D {
+		.name =3D "z087-eth",
+	},
+	.probe =3D z87_probe,
+	.remove =3D z87_remove,
+	.shutdown =3D z87_shutdown,
+	.id_table =3D men_z87_ids,
+};
+module_mcb_driver(mcb_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("duagon Ethernet IP Core driver");
+MODULE_AUTHOR("Thomas Schnuerer");
+MODULE_AUTHOR("Javier Rodriguez");
+MODULE_IMPORT_NS("MCB");
--=20
2.56.1

