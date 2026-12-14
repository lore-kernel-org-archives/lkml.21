Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262200;
	b=X1NIkc1WZ7rrzhYz7HOjBGkdzmbrqRlEU0GfURBGVp3vT0KW8HwuOgUKO2ZdVIKdQjTq
	 rF+XiLzbFDprI5Nuq1exPQhJxnKsHB26WuL0V+OO1n4IXX3+lxq7Lpl5riGklm+DutOTR
	 rtoQU2ZBtXPWIAJee8t6z9wJjx4Qw86UHkgN56XieiSTSbkIOkD86rKpSXex3rI807b+K
	 /mvzo73vF3rqQLc06pxOjFLw/JRVsa0PKDWJ/HwEYKjmu99813+1JClfFSJRFoZccBwP6
	 Il3VszKUT6jZIcmmIpjzA8thHioP2nhwuiuW2+9k05y1s9Ij3toMnM/XpzmR2KxpPWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262200;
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
	bh=CF5Z6vHp48725J5xno0ya7qH/QCDNH+Fzcj+6LhLVvY=;
	b=mKLRFnnKoCjPhMwhZKnsYERdVxHN4FF3K58nqFbcPV1acOicnTCVDjXBFUcytMHyGvXb
	 4ehP3v0yva7p6Bxp9q41302NlkMPlD0WmZnAjmTpHSzPrQ91GYo+ptWGbUR9DoYgRBBal
	 B1ViGXFjsxlk8sTqlgVrQJv8kn82qTbnM6YoullVYIA3NIotjlPJSDCaRHxzyICULHvSc
	 9oNZV0kP+n4t8KDH35ywg6oRm7Qv+wsxvk8bU3zfY/t5ybt42ILpUbWa0pnhSJX2rLwcj
	 zIiW17O9c3mwewU44Mgc6CLGvXmVBRocd+ra3zr5aTrycnHQ//gLLYuUpc09m0m99Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=ggbaBx0M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.186.134
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazon11020134.outbound.protection.outlook.com [52.101.186.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DB7606A338;
	Mon, 14 Dec 2026 15:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DB7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=ggbaBx0M
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W8K5jbjgFIRQ+lFTs+VtLJDEtzpe+ReUFoxYRcDTV7kJCGP0ZdqRyaO4Bh7PW+5lgnOoe0R4bMhCtaGui3euq+z2xob2NlHTZr3shop36sZXFRmHx+edmUxmktYpKdUG4y+h2p6iOjkHCBhn0HatVfoODeLfzIwYGB2lzy53W6xZE8B7HQcEC0W3emUcTHEXnEwn1xoTJN2mr3EzkZJrPXdD0y0/CrH36E2K8oFEq4Q7Xcgx68rBL6DtKwPhjp7OH1DEx5BbSgZxa3xp54dl4c9swZmmfB3cLxJC0qerjfIlqsJxgk+tdu0Yg1cPBYXO9LFISyMVg9SCWH9aR1mYeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CF5Z6vHp48725J5xno0ya7qH/QCDNH+Fzcj+6LhLVvY=;
 b=jrij/tgoVB273/fxDBhb6HOnqwBNGSlC9SsKi3/+IRlEyjLqBhfT6H1+/yaPo3M7j7vkUiQtDEOcML9Up38+cKWbDK0WqOYKKDWZ8DAOMKO6BvadY2SK3iCLNkCx0BE3eIR2Wh9gls07p/XEhbpH5Eq+7js+9AydQHVmqS5p4SWRNAwtSkLVZKfXC2F4tjy0gs3w1TzHAVT02fcLgtd/O6SRx4Xdw6osRRMN9F81dAwOYFHYzCoJT9jedg8ihlVNMvRo+IL91aR6BiiTQeFfaJkV+UvroRfRTkbO+Imw/lP+qvS420b7EaoJYSqmjtKcxO6N0vUILxJZXW6FdaNLTw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.22) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CF5Z6vHp48725J5xno0ya7qH/QCDNH+Fzcj+6LhLVvY=;
 b=ggbaBx0MHe8jvrX6+rBtWygubknpiHx7BN8A8MxdkVDQLdwckiAWSfkrDU5rObWRn25YoVhZMMEE7eDncDW9Wf/+TnZdtAt/G6yyxgMeWFcYFl0OBmyirkXeqHkpI2sEwxL+/wlfZAmcvqOeHrGRaFG8PvDB0JcTFEuDHaQT+AM=
Received: from ZR0P278CA0025.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:1c::12)
 by GVAP278MB0085.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:21::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:51 +0000
Received: from ZR2PEPF0000012F.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:1c:cafe::3b) by ZR0P278CA0025.outlook.office365.com
 (2603:10a6:910:1c::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.22) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.22 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.22; helo=ZRAP278CU002.outbound.protection.outlook.com;
 pr=C
Received: from hz-deliver01.de.seppmail.cloud (2a01:4f8:a0:13df::219) by
 ZR2PEPF0000012F.mail.protection.outlook.com (2603:10a6:918::127) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:50 +0000
Received: from hz-glue05.de.seppmail.cloud (unknown [10.11.0.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yP6jwLz4x6M;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from hz-glue05.de.seppmail.cloud (unknown [172.18.0.7])
	by hz-glue05.de.seppmail.cloud (Postfix) with SMTP id 4jp3yP6HBnz1yFt;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
X-SEPP-Suspect: d9b4b1105e7342b3bd0c719823547a2a
Received: from hz-scan07.de.seppmail.cloud (unknown [10.11.0.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by hz-glue03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yP5WFXz1wcB;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from hz-scan07 (localhost [127.0.0.1])
	by hz-scan07.de.seppmail.cloud (Postfix) with SMTP id 4jp3yP4v7Jzmt6;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from hz-m365gate01.de.seppmail.cloud (unknown [10.11.0.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by hz-scan07.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:48 +0100 (CET)
Received: from ZRAP278CU002.outbound.protection.outlook.com (mail-switzerlandnorthazlp17010022.outbound.protection.outlook.com [40.93.85.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by hz-m365gate01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yK1tJHz2yBV;
	Mon, 14 Dec 2026 16:29:45 +0100 (CET)
Received: from DB9PR06CA0023.eurprd06.prod.outlook.com (2603:10a6:10:1db::28)
 by ZR3P278MB1469.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9f::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:36 +0000
Received: from MAD0EPF000008B1.eurprd04.prod.outlook.com
 (2603:10a6:10:1db:cafe::33) by DB9PR06CA0023.outlook.office365.com
 (2603:10a6:10:1db::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Mon, 14
 Dec 2026 15:29:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 MAD0EPF000008B1.mail.protection.outlook.com (10.167.241.133) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:35 +0000
Received: from GVAP278CU002.outbound.protection.outlook.com (40.93.86.4) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:34 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:32 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:32 +0000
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
Subject: [net-next v3 4/7] net: z87: read the MAC address from EEPROM over I2C
Date: Mon, 14 Dec 2026 16:28:52 +0100
Message-ID: <20261214152855.68066-5-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|MAD0EPF000008B1:EE_|ZR3P278MB1469:EE_|ZR2PEPF0000012F:EE_|GVAP278MB0085:EE_
X-MS-Office365-Filtering-Correlation-Id: d4290e78-47c6-4ecc-ffdc-08df59f717da
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261021130227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261022115727099003|261022105027099003|261026121527099003|261021133027099003|261028144727099003|261026130827099003|261021135927099003|261026135527099003|261022075727099003|261026140227099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 LQY9PxQeddGk3fmRuHapafF1+GbigdihNT7WvhmSn30d4HQ3jBdzTwuwX6gbNET/ByARZWS8w1tYMtveUSqUotSH8ui0uA8dYgythg1m+rNTIZXrEzyc5w5CNQRujQpdLt8vv6etsf67z6BM3LpPDc/oeezrRkrkNl8iXafKaD4LqHkjYtuZaT2Uo99e3Kpef4Joe6PqC7Bxo5RAh+Fl+dDR22C26OsQJbqtxhjf8xSqi2VZyvgg/Yas8HplRI/aMp+yEOhuaL0R8HScrpuq7MKOm11reDFSRC2NngzAbVJ7pN/s6bFss2M9UNY0K2Nqo/62NMzmPUA1GNYH1DtB8uLmkLEoxBlXvsvL1Ll/fEvbEsKjhF5NgtnJB8xP4/9KJ9fpY/vQDn0x2+KADE0SOCv7+a2/BHb2sx6FxD4LaiO1RLYXbchZ2C5cC09iGAd9pneGAS8BjYV31PUjdoC7w6hrP1asOLcsQTazYY1nwJAXKC6tf58nvkatQF/HrYXx+AuElUCWt839uSf8vIvwX3rqb9IE4a0sTG6cwF3zvvZsx1S3L8dmqRJvd3RGJjvwcmNXqY7Z5io8s8ps/5mV6l+8KBLpoAtiV2WJWNkj6M75SHeusZBxNedpLjHzZHvmdRyHpqNopXRnm/4dsv1WfF3H2lQPni1K02N35ealYRSEeh9s8WH+jDF7+svdkIYgvg61ttv93cSUrwgFvVi6uKSKZgGT2Rsr8tXB0PkzqLQ=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261021130227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022115727099003)(261022105027099003)(261026121527099003)(261021133027099003)(261028144727099003)(261026130827099003)(261021135927099003)(261026135527099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: Z5bRzZ701SKWJh2yj9n4wjsmi/xB1tqNGopjek7uDeTat0UBbYefgGEt5+zVDEYn2w73C7GUZgIjcuDcURFxTIXW57u+n1F9QjAHNq4TnDeToz9Ca7Qyr9NY23iqEZ2uAZxHpYRwSGA9CsqYqz940X5NwVOGsGH5oyWL3wNIHVGOXxCR+dX/fu8C9kjjE/yy7N8PLIRDwbe/6/6/QzSQgbh7fRvd/x8HdvzgCZJeXFxPwrcmCa3F+FQNKybunhnS2F8cwkCQxbuBRQCL3oVQWAO7Ko3rkQ1MSlpsHu4P/AIOLO4tmq4Pp0MOWEmSA+Cy0rTl1wy2rbc7C0z8hrIYzw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: 0d8c3045-e71d-4cd1-af4e-51351925c255.20261214152934@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B1.eurprd04.prod.outlook.com
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 637fadbb-e1ff-43db-d618-08df59f70d47
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|376014|35042699022|1800799024|36860700016|14060799003|23010399003|82310400026|22082099003|18002099003|10067099003|261028144727099003|261026135527099003|261026121527099003|261026140227099003|261026130827099003|261102123227099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|261022115727099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 O+BJHyESFaZDjM837cyObFHu0lLfhRI4NGxoL2dApYA01k9nj2rrwxqfHAg1EiAeSSNTHiQIiJweV/VGWrMylvVoQoUyVpKMZIvClubzNMhQMEae75rgdAuMvx7dPWuV7gUcRnoMWkpVy5q1a5j0jRPMcGietIt6pRSHT5v85mdtFbEwdX344tzgPnPAzaeJbZqcm88XklOWip6cGBD5bdpEkFEfBlxZ1zdcxC+Df0q7l5qVNc9qmsV4TLXedp0MCNN5G3F1Lkd20KhcSgtA2gQhCve9BWvgHTUfgGG9/T92L+TLRmfD2QgzaAbkZ9AdcldAecAxmsFcktK8FRsIzL90HPoUNYPtXV5a8wu9Ts3hjvjFy4QP5nhOEObkKMrOcop4rWxjnoSWIp5rUrifx3ynsqVhHYFjA04RJEKlbtZvXLC2GMW3etaekhZN5twidrpxc8CIeSRyVFQILCcclxJiq6DFYXhDLrTTuhUUaEDqywla72A378OM/LKctObuhNN1JfqNbjf/0pnHj3H4oHeDvnn+Um3KoBMgdR3Ckqose+kBlb7w1i66FcfPN/u9ZmfKqxUAz2IMQcykDHxIt+2EHw85ic9BpUbE5v3yo9y3DwpCU+kLEgto06/D/Hxh7wKMLjp7oqW8XCYxpPISO+/1UiAwJBTjNIqlwoCAbICHUro7RCiBZxjoOxHIzaLpGC6RaSUGBBXn6bvGDIyM9g==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(376014)(35042699022)(1800799024)(36860700016)(14060799003)(23010399003)(82310400026)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026140227099003)(261026130827099003)(261102123227099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1469
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.22];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.22];domain=ZRAP278CU002.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR2PEPF0000012F.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	44a97fe4-9264-4ba1-409c-08df59f70f20
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|10070799003|376014|82310400026|35042699022|22082099003|18002099003|10067099003|5063699009|261026130827099003|261026121527099003|261028144727099003|261026140227099003|261026135527099003|261102123227099003|261022113327099003|261022115727099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|261021135927099003|261022105027099003|261022075727099003|261009223027099003|6133799003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?mEAnqWU0YABhmzyv8GR+Ssa6RnH3SyHjmGFPkxRn6S8JFBhFpkYYodC8kubw?=
 =?us-ascii?Q?JUjKIJ/8PnDLYv5+bYLR9JOduQAba7rZnF4d1pY6w56QvsrXAgZosRigU+HR?=
 =?us-ascii?Q?afJ+x1PXxfrS4waGk61/7/avUNdUnG6bjyTpRkAAyxCkgw+dl0npVjpO0/N2?=
 =?us-ascii?Q?6guWenU7EvF1T/dKqNOW2u+lw8bIyuxVvEhIZiAR/QSU6vNwPeuCTeZntlLE?=
 =?us-ascii?Q?ornW3O+2nciENQ0bm+ZepCF73yu8BDam7XZWJL+VbGEhFywryqGuxUWs4tRL?=
 =?us-ascii?Q?Cn2+H+TTjNOSj3XNO0mpRL5LTyJcxsJA+iPse1ZtYH/EsTpIUgwK24mvzW8U?=
 =?us-ascii?Q?NHiTsAC6/kfwKRm5NEW/2iVDWbK3Ng1Dh3qf7i2u2DmwuO4TbnoVn2dzrKp6?=
 =?us-ascii?Q?CPIvrrbKmS96yfUcHUT2oOILGwxxqBXqrSofXRMFtVaihfpGHxLUwGRNvqhB?=
 =?us-ascii?Q?cE/fnX8EnG3qaUvgbkUyR9oXqI/qqhMS5przp69fBgtE3TZMcaAXjpTZStet?=
 =?us-ascii?Q?jkRDr9vFjYrobkU2wd+yVrppTbWmCuFZmOemhBOwFFbDyd6tTPromVwTXMLr?=
 =?us-ascii?Q?1cufyWIbW611fHmgcMK0jtCWiO1FpAbkHA80oNTNa9G2s/eqfKsQp+k26QxO?=
 =?us-ascii?Q?5L3JVYl+iYv+SM4FIod7zP2ehaNdBNL4t0DX4VxRbnffLM9773YIwB5B9p7I?=
 =?us-ascii?Q?nVcb26X9DXYFjQKNBAvGlBz9eqfjQMdHgCPKQtzpcvzeiJeyoOo5butTLZju?=
 =?us-ascii?Q?ma+fBh/eOclFv4mEwbuluHabhiGVJDDZbWyLqrMfCXLGXHkkv/Pn44l/6KLt?=
 =?us-ascii?Q?W6OiL6x8YN4uP3zYKHr79jFNZ3lrV8oXsdWYx8aAzxBtTsbWDqvxM+61UI1f?=
 =?us-ascii?Q?pncVMiRD5e64Eo4hTOA9aE1/rrj2Zi1m5aYhZCS5p6HcDpqxM5W/zGJb6e1e?=
 =?us-ascii?Q?qKKzaZ8kQAYRKgI8i4sLIDLrQQXqT3gxcIaIaaXEwEPrCka+jT6Z7qpcei/R?=
 =?us-ascii?Q?grnB?=
X-Forefront-Antispam-Report:
	CIP:2a01:4f8:a0:13df::219;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZRAP278CU002.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17010022.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(10070799003)(376014)(82310400026)(35042699022)(22082099003)(18002099003)(10067099003)(5063699009)(261026130827099003)(261026121527099003)(261028144727099003)(261026140227099003)(261026135527099003)(261102123227099003)(261022113327099003)(261022115727099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261021135927099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Y2joldYB/Vk7xtwUGeW3bbwfelbj6mEFVEdn4ABgSiklsAp6uho2luqB2aTqd9Cu2eaoYNVpgr4/1MOJOPaUlXmByN/1sCd2lmGVy8LbjciXtB8oO+Piut8gK3VRgeBDo/DRPT8fK9flJROgx+edBptc46U6aq+OlsjFLPc8bDXU6XdID1uih8c97eCm+PDGztWJl7GaACoNYLZ5Eg4KcsTcUBHRS1nqPO9fIAiNPmPqdPOGuaZ4DVgO7AkRQkNhSX2RqJ+PcIufAeE6ra5r84a9HMsEcrc231OLRD1aZgyzXDmwnsAn3ldFfQM5nEJaMTlDd9YAVEG/1tNG9O/sRsWMWnjhUlQn5pkOfoskTwbajCl0cxoMuLkClHlJo3tZvl6xoGJ9tPS3D84Ekm2oqI08PbQ5jj1mZ1swihYlRXlwh/cnmxZ65xJ9nzjPtqaw
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:50.1222
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d4290e78-47c6-4ecc-ffdc-08df59f717da
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a01:4f8:a0:13df::219];Helo=[hz-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: ZR2PEPF0000012F.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVAP278MB0085

The Z87 IP core exposes the I2C lines of the board EEPROM through its
SMBus control register, with no I2C controller behind it. Register a
bit-banged I2C adapter on top of that register using i2c-algo-bit.

The MAC address is stored at offset 0 of the EEPROM at address 0x50,
preceded by a byte that holds a magic number in the upper nibble and a
parity of the address in the lower nibble. Validate both before using
the address. A legacy parity value used by older boards is also
accepted.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/men/z87/men_z87_i2c.c | 233 +++++++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_i2c.h |  17 ++
 2 files changed, 250 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_i2c.h

diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.c b/drivers/net/ether=
net/men/z87/men_z87_i2c.c
new file mode 100644
index 000000000000..16862b244919
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_i2c.c
@@ -0,0 +1,233 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/i2c.h>
+#include <linux/pci.h>
+#include <linux/bitops.h>
+
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_i2c.h"
+
+#define BRDID_EE_I2C_ADDR	0x57	/* CPU EEPROM I2C address */
+#define BRDID_EE_NAME_OFFSET	9	/* board name offset in ID EEPROM */
+#define BRDID_EE_MAC_OFFSET	0x90	/* begin of MAC(s) in Board ID EEPROM */
+#define MAC_EE_MAGIC_NUM	0xB0	/* MAC EEPROM MAGIC number */
+#define MAC_EE_BUF_SIZE		7	/* MAC EEPROM buffer size (6 + 1 for MAGIC Numb=
er) */
+#define MAC_EE_I2C_ADDR		0x50	/* Device MAC EEPROM I2C address */
+#define MAC_EE_ADDR_OFFSET	0x00	/* Device MAC EEPROM I2C address offset */
+#define MAC_ADDR_SIZE		6	/* MAC address size (in bytes) */
+#define ID_EE_NAME_LEN		6	/* length of name in ID EEPROM */
+
+#define SMB_REG_SCL		0x01
+#define SMB_REG_SDA		0x02
+#define MAC_EE_LEGACY_PARITY	0x00
+
+static void z87_set_sda(void *i2c_priv, int pinval)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp;
+
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	if (pinval)
+		tmp |=3D SMB_REG_SDA;
+	else
+		tmp &=3D ~SMB_REG_SDA;
+
+	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
+}
+
+static int z87_get_sda(void *i2c_priv)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp =3D 0;
+
+	/* Read SDA */
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	return (tmp & SMB_REG_SDA) ? 1 : 0;
+}
+
+static void z87_set_scl(void *i2c_priv, int pinval)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp;
+
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	if (pinval)
+		tmp |=3D SMB_REG_SCL;
+	else
+		tmp &=3D ~SMB_REG_SCL;
+
+	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
+
+	/**
+	 * Seems to be a bug on certain hardware while trying to read
+	 * the byte on i2c_inb() placed on i2c_algo_bit.c
+	 *
+	 * The solution found on other driver also works here and
+	 * consists on moving SDA line to high after the transition
+	 * of SCL from high to low immediately. This only happens during
+	 * the bit reading cycle.
+	 *
+	 * The workaround:
+	 * drivers/media/pci/pluto2/pluto2.c#L171
+	 */
+	if (pinval && i2c->i2c_bug =3D=3D 0) {
+		i2c->i2c_bug =3D 1;
+	} else {
+		if (!pinval && i2c->i2c_bug =3D=3D 1)
+			z87_set_sda(i2c, 1);
+
+		i2c->i2c_bug =3D 0;
+	}
+}
+
+static int z87_get_scl(void *i2c_priv)
+{
+	struct z87_i2c *i2c =3D i2c_priv;
+	unsigned int tmp =3D 0;
+
+	/* Read SCL */
+	tmp =3D z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
+
+	return (tmp & SMB_REG_SCL) ? 1 : 0;
+}
+
+static u8 z87_calc_mac_parity(u8 *ptr)
+{
+	u32 len =3D ETH_ALEN;
+	u8 parity =3D 0xF;
+
+	while (len--) {
+		parity ^=3D (*ptr >> 4);
+		parity ^=3D (*ptr & 0xf);
+		ptr++;
+	}
+
+	return parity;
+}
+
+struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr)
+{
+	struct z87_i2c *i2c;
+	int ret;
+
+	i2c =3D kzalloc_obj(struct z87_i2c);
+
+	if (!i2c)
+		return ERR_PTR(-ENOMEM);
+
+	// Initialize z87_i2c stuff
+	i2c->base_addr =3D addr;
+	i2c->i2c_bug =3D 0;
+
+	// Prepare i2c adapter
+	i2c->adapter.owner =3D THIS_MODULE;
+	i2c->adapter.dev.parent =3D dev;
+	i2c->adapter.algo_data =3D &i2c->algo_bit;
+	snprintf(i2c->adapter.name, sizeof(i2c->adapter.name),
+		 "I2C adapter at %s", dev_name(dev));
+
+	// Prepare i2c bit-banging functions, parameters and private data.
+	i2c->algo_bit.setsda =3D z87_set_sda;
+	i2c->algo_bit.setscl =3D z87_set_scl;
+	i2c->algo_bit.getsda =3D z87_get_sda;
+	i2c->algo_bit.getscl =3D z87_get_scl;
+	i2c->algo_bit.udelay =3D 10; /* Recommended for SMBus */
+	i2c->algo_bit.timeout =3D usecs_to_jiffies(1000);
+	i2c->algo_bit.data =3D i2c;
+
+	i2c_set_adapdata(&i2c->adapter, i2c);
+
+	ret =3D i2c_bit_add_bus(&i2c->adapter);
+	if (ret < 0) {
+		dev_err(dev, "unable to create i2c adapter error: %d\n", ret);
+		goto end_free;
+	}
+
+	return i2c;
+
+end_free:
+	kfree(i2c);
+	return ERR_PTR(ret);
+}
+
+void z87_i2c_free(struct z87_i2c *priv_data)
+{
+	struct z87_i2c *i2c =3D priv_data;
+
+	i2c_del_adapter(&i2c->adapter);
+	kfree(i2c);
+}
+
+int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac)
+{
+	u8 msgbuf[MAC_EE_BUF_SIZE] =3D {0};
+	bool legacy_parity =3D false;
+	struct i2c_msg i2cmes[2];
+	u8 parity;
+	int res;
+
+	if (!i2c || !mac)
+		return -EINVAL;
+
+	msgbuf[0] =3D MAC_EE_ADDR_OFFSET;
+
+	// Write offset in the EEPROM
+	i2cmes[0].addr =3D MAC_EE_I2C_ADDR;
+	i2cmes[0].buf =3D msgbuf;
+	i2cmes[0].flags =3D 0;
+	i2cmes[0].len =3D 1;
+
+	// Read magic/parity + 6 Byte MAC
+	i2cmes[1].addr =3D MAC_EE_I2C_ADDR;
+	i2cmes[1].buf =3D msgbuf;
+	i2cmes[1].flags =3D I2C_M_RD;
+	i2cmes[1].len =3D MAC_EE_BUF_SIZE;
+
+	res =3D i2c_transfer(&i2c->adapter, i2cmes, ARRAY_SIZE(i2cmes));
+	if (res !=3D ARRAY_SIZE(i2cmes)) {
+		dev_err(&i2c->adapter.dev,
+			"unable to load MAC address from EEPROM. result: %d\n", res);
+		return -EIO;
+	}
+
+	dev_dbg(&i2c->adapter.dev,
+		"Read from i2c. Magic [%02x] MAC [%02x:%02x:%02x:%02x:%02x:%02x]\n",
+		msgbuf[0], msgbuf[1], msgbuf[2], msgbuf[3], msgbuf[4], msgbuf[5], msgbuf=
[6]);
+
+	/*
+	 * Check the data read is actually the MAC.
+	 * So check in offset =3D 0 the magic number.
+	 */
+	if ((msgbuf[0] & 0xF0) !=3D MAC_EE_MAGIC_NUM) {
+		dev_err(&i2c->adapter.dev,
+			"Incorrect magic number. expected: 0x%02X found: 0x%02X",
+			MAC_EE_MAGIC_NUM, msgbuf[0] & 0xF0);
+		return -EINVAL;
+	}
+
+	parity =3D z87_calc_mac_parity(((u8 *)msgbuf) + 1);
+	if ((msgbuf[0] & 0x0F) !=3D parity) {
+		if ((msgbuf[0] & 0x0F) =3D=3D MAC_EE_LEGACY_PARITY) {
+			legacy_parity =3D true;
+		} else {
+			dev_err(&i2c->adapter.dev,
+				"Incorrect MAC parity. expected: 0x%01x found: 0x%01x\n",
+				parity, msgbuf[0] & 0x0F);
+			return -EINVAL;
+		}
+	}
+
+	/* Accept legacy parity without rewriting EEPROM; the caller validates th=
e MAC. */
+	memcpy(mac, ((u8 *)msgbuf) + 1, MAC_ADDR_SIZE);
+
+	return 0;
+}
diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.h b/drivers/net/ether=
net/men/z87/men_z87_i2c.h
new file mode 100644
index 000000000000..691ac3c96f86
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_i2c.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_ETH_I2C_
+#define _MEN_Z87_ETH_I2C_
+
+#include <linux/types.h>
+
+struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr);
+void z87_i2c_free(struct z87_i2c *priv_data);
+int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac);
+
+#endif //_MEN_Z87_ETH_I2C_
--=20
2.56.1

