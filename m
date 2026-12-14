Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.96
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262185;
	b=eboAolBWd3a6vqL8Cdi1K6kY/Bzs9P1sQ9hkVHYQHHzyoF7MuCFE9oMzTPiU9n17cGYb
	 VNZ5muG5gc7D7NXHCZAW+EbFnBCR7zJx6vOKlrBAUbQhgH/GSVnWCOpH7UMXsIF1sMNYK
	 thOfYjC1rPDn1lvBxGvWlQiCI5DUdCnRaRwW6B68vi+0xoD4KxdM1RnmdDuIjeaxxXdc3
	 kccNUwUdaip6r8swfSHuzelgIMpynnemdQ3FIfHr4f+8xqa7WRnDEX6uX9fKcidkz2XH+
	 6cDm2hrxPVSTaqhbOFRk1/qXMAbc8zTj3r01vn64I490VLJ+nuH0qd76oItbXeYghjQ==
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
	bh=ptkwhCs7Uo/O7ZFeSxpEpr7XWGoKrcdCyqFRgue+dXo=;
	b=U4FhLV+OLJKPaQblOES31eYaZaAaEZ/0Nq+8QNJEvvNu8QxCLw85lAHy8dgQA4922LkW
	 SmXkojidC3vA9Nw01rxXrfCNBv2S7r+ogzgUomIAU8Dpf7Zn54b4w7vHe2QCQ5lq0Di+H
	 tuROi9cf7PZEaJJiQykiohuTTx4zXenMpDREAx2l5Bx+PCYhTljYJkAg5imcz3H3TGQIl
	 2pMxMM/ujXGZLQwEX4HJ8HgKJOwpnOUuuef2LbDj5K1z5TDM2vW4LZDQ9l4vYJo+0MTh1
	 bATO7yaFRSaXcwMQ0dCjz+vz+97xwX1U7hxoXefhxJhZVixTwpV8HJjnui4ifY2m+/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=w+vnHUD+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.96
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazon11020096.outbound.protection.outlook.com [52.101.188.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079E9606A32D;
	Mon, 14 Dec 2026 15:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079E9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=w+vnHUD+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sEvKzoLWAcd5FiPzggMkkyAqvHo3y/ATTpPXVaxjPGZTZpSryLZrGgg3/wLzZIhVA+iHZzmOVLr6lQJJF/kcbue6urUlMrmpBIuOmOErIgXicmDhEfpcOi3FS4t/KDq/KtLVHnqT5KxhTtczHvuCsU9eztnYOg0R8EeUMFiQ+hudoKBQ0bLO2CB+CrcY5Ef1lZ3YRsB4bu+v56Q3lwGLrUdiJ6txDcWYXRlNq8u7g5WlxBm3roK3fRdsNlX33ZnQUE3wtNaVDCUQ5N9G9vWzs4iKCnybV0YBQBAd5dHFNeVAQWVYwFRimLTJebmko+G4gPYuEt9nzpNsnEkn7nARWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ptkwhCs7Uo/O7ZFeSxpEpr7XWGoKrcdCyqFRgue+dXo=;
 b=PphJF4Ysx3a0ORIm2eSvtvopkFcwd90tQVd/N+VbnrAQiyvr/faxwd5g0UZX+DGkwuGaoc2kyuLxQtXzhK6ZknDd7WuL/VbUxwdNdxwLXyhN/GJqybB8wE7IP4tukSyk7n09mJ48+H8BfZIeGYGxH7o8ks18pNjoCSFEjr4t896xRV+P0dhAdDowZ9rOL1LQS59Evwzaf3WLmTxzIMVwUXGhPEOBG+5Y+EipUvim7Mx6djmgmT3DTEoiJx1mAbDgRd/0j+sPd+tCZOs/0JBML4+L8prcAW+22NrF0M2wK/2Mfv6ujacAre54UEiPttC40iGVV5uZwQY8DD5DmqPQBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.53) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ptkwhCs7Uo/O7ZFeSxpEpr7XWGoKrcdCyqFRgue+dXo=;
 b=w+vnHUD+V8NCL0hvN9uio1DbfHB6IdF9ePvcM8KoQHJ9v8HarJcM/gkB+XAXScqtuFLVAaWCZpg+t8bgQaEK79ZwnZBECdhTYtdbxV92aXY6BLaWkPvElB6COw/Bnv5j3NLp5V8RAV43M0wC9kKVc/4xrojC2Oo3M6t5J+IPuO0=
Received: from OS6P279CA0098.NORP279.PROD.OUTLOOK.COM (2603:10a6:e10:3d::7) by
 ZR0P278MB1730.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:a1::9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:40 +0000
Received: from CPH1EPF0000051B.eurprd04.prod.outlook.com
 (2603:10a6:e10:3d:cafe::59) by OS6P279CA0098.outlook.office365.com
 (2603:10a6:e10:3d::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:40 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.53) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.53 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.53; helo=ZR1P278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud (37.49.152.138) by
 CPH1EPF0000051B.mail.protection.outlook.com (10.167.241.230) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:29:39 +0000
Received: from sy-glue01.de.seppmail.cloud (unknown [10.80.0.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yB6Qtsz2ylj;
	Mon, 14 Dec 2026 16:29:38 +0100 (CET)
Received: from sy-glue01.de.seppmail.cloud (unknown [172.18.0.6])
	by sy-glue01.de.seppmail.cloud (Postfix) with SMTP id 4jp3yB6FyKz3wt8;
	Mon, 14 Dec 2026 16:29:38 +0100 (CET)
X-SEPP-Suspect: 430482162da84b8f9bcee0fc682a4307
Received: from sy-scan07.de.seppmail.cloud (unknown [10.80.0.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by sy-glue05.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yB5y5Bz3x2n;
	Mon, 14 Dec 2026 16:29:38 +0100 (CET)
Received: from sy-scan07 (localhost [127.0.0.1])
	by sy-scan07.de.seppmail.cloud (Postfix) with SMTP id 4jp3yB5PM0z3VMG;
	Mon, 14 Dec 2026 16:29:38 +0100 (CET)
Received: from sy-m365gate03.de.seppmail.cloud (unknown [10.80.0.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-scan07.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:37 +0100 (CET)
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012053.outbound.protection.outlook.com [40.93.85.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by sy-m365gate03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3y60Gzrz3w7m;
	Mon, 14 Dec 2026 16:29:33 +0100 (CET)
Received: from FR3P281CA0156.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:a2::17)
 by GVAP278MB900068.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:105::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:28 +0000
Received: from ZR1PEPF0000077D.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2:cafe::43) by FR3P281CA0156.outlook.office365.com
 (2603:10a6:d10:a2::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.3 via Frontend Transport; Mon, 14
 Dec 2026 15:29:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 ZR1PEPF0000077D.mail.protection.outlook.com (10.167.241.7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:28 +0000
Received: from ZRAP278CU002.outbound.protection.outlook.com (40.93.85.20) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:27 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:25 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:25 +0000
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
Subject: [net-next v3 1/7] net: z87: add the driver header
Date: Mon, 14 Dec 2026 16:28:49 +0100
Message-ID: <20261214152855.68066-2-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|ZR1PEPF0000077D:EE_|GVAP278MB900068:EE_|CPH1EPF0000051B:EE_|ZR0P278MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: 3852e24c-6ee8-4a3c-f41b-08df59f71152
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 rp8Wqa7AfAFpYRdU3NLeM67TyLwck0zK47TfCFkWHn5TwndlHAOh1xuZzTraPkSCNqnW9Y35J08UOp3HtFTGUIacAZCPUPc6/Oswr0AOQVAj0n3YiuvxTCzb+/6z4AuOSTd7FFbsgo61+FCyxHUEqK7R3j+f2X09UvqmSW334LGY1OTSGJk69tjJR+5JqFN8Sy9AgLJwIktwjhuFAntgfC45xNVGBYMqnb0eP51x/S5cxVkzdm9t5O5GvDViH8ut4zo1Y58Gcr2TLQmHWAU4e+2HOYqXccsmY++Pt8SM3WPbr68ukxZPhlqvZ0y7yZBrYnsuRwljO0sQzrGoz+Og26LLRvgdXJ1Ve6ZgdB26PWxHisng8HPK/cKPgHMzfBkdfP+bF4Or18fXJqqPV9oETsmvuM+y5lF6EiFx3v2r0f/47h5a/UOiecAQUoFsgdg1gQIh4pWAFF/gNxTXD+02ipvlP2pYN/yR18WVBctniWd1b518Wjg7pFP9YXxbA5UpQ3DKn4RCU0v62X8nhSIc0L6kO90e4oLieyVoUzgx/nmdKteAatkigONuyjNVuYsU8FSvKH2CTt+XkR2Ph3L6gJSNDX9NoQO6+9QkhgaxUJqZhnQVwpkraSshemzEtj94Im3uEbGICwFhN2tgJrAvmbqeozPMl5vz/+yyDChFfV7gTWxnVPIX+XTG9lCITasmy24wz27kVYs/l6TpDeB41POwckMJbm8q57lbuloqWCo=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: hwJ1w12iZlytCR7p2fay6AflPlnlTdAfd6oQoX6wzqtc+52vJHJ/YZkad5K6lDOsNYSwkYc5YTBYY1ISxArdIb6JkodNURctrAfT+i7ktnxNcuoYmnuGWfSf2WydJQBoTLi93YX0279ZjmH3ougCje7fHc+y283MOBQw+QL5psjqugEL8bmF5zAgW8zEDN/5BDfufiie4C5Hl/rqMTjlgwlhwsSXivUYnEuvCXjUW4m11yjVWmjTzYrU9x5pFs0uhE0+AA/RBF/VasqNgI1ahQllljuLHDM2BUkJmZoPvnZeo7Dvnl7SNwSWSRUl+cGErcGtXxxxgCdmH658pgqX/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: 11622509-7719-48a0-8fb2-ad961f7e6d02.20261214152927@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000077D.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 c63aaa77-0b97-4e38-b077-08df59f708b2
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|14060799003|376014|35042699022|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 5wAVmL9YbLmIGiknSD4uE7IkUXODZSHGx1ssLHosYckDTNbDeTGeJmeiVWWGugy3hpwiKX5K7nC1kgVZsLGbCBptFpnPr9ga7ADyZa4UQ0JgigpOQ9/tuLvAEDQVn8f/9mD+pfduuaAPHDwlMqPWpYxuhT+rFph9xnIWhHV1gYu07dIBRf3M/+5/XK5z/kHTkdFJxC/M1FbLmYcNXgLlzoINjExPs6HO1NjaiDI1HRD17WJsZaoi3Tp1N7qahtJhnWLIkgkuVhlrlY4JT8aZnwK/YOM/oRrskr23XQjV43/2dX7px3OdjjuUMDBCBJC2vCcogmgPDoXtZZ5NdxGb9PKVxlzAPpkObr4guXCxb3bcCGRfa6yoI+328ykfMgqv+JAmEfwDATCXCZdufYDNya3RFOaodrjrhXRvueSOwsVA6u8Ey5E6zdt9f1ZIK73+ZOHw24c3rWnsruVdjcDWCKzDlVfmSwwQDPqHNVf+ARbtret3DixJAqmPbJU82TtIFyP1Zp/+qUwKh8ND50soVqAQhNhj3PvIp327tTw4cotNdmjviU2EXRWw3pM17KWq8LjbL5dNbMIewhCs3F3HfnSampVnWhxiZnL09qwGYIuaJyHy18fm4RGwpaLpLVrTPpAWCeI6ZgfApZsJxOV5Pejk8e+c5YeZ9ONoh02i9qhulcVHCz5uyTE9KENIz4rmTRK5FVMcQ15nNv8v1V+JDg==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(14060799003)(376014)(35042699022)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVAP278MB900068
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.53];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.53];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	e8e490a7-c245-4243-e601-08df59f70ad3
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|1800799024|376014|156008|35042699022|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|11063799006|56012099006|5063699009;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?DiBxxyd90h3t2Z564CRtl2o2F6T2lFRzVb8YSHIrmOcd3orFEN+pJGiLqEBh?=
 =?us-ascii?Q?sxlbRsl1v6LyRu5yV/sBesf/Yq19APq38UKNe+ho6KTxbAFKPV7UTwi7btJ+?=
 =?us-ascii?Q?W/agz0IuWQQ1TnhBmMOb4RPPzxZqTynIyXZgRkW9QS3XLEramRNd9We7vwJv?=
 =?us-ascii?Q?KKg6zy2SFVHLTnLNGNbkCxUQgZl0FqPvq0YUTBdnKww8GgFI18NtAWEBRtIW?=
 =?us-ascii?Q?94iIBOcmAJX5qEAweWPTV5drRjIkKgBNTdZiwC/JbzW+ZeCesJWuZMmHpDUX?=
 =?us-ascii?Q?covpajQCKCEDATwfKfNBaRGB+uxWsJUTgMZyp9bIWfXIX/Z0IH+KRFi6Qvb3?=
 =?us-ascii?Q?f3rR3WmegKBf23RTXOXDUUy56IfTB47ZfzwSvGkfaco6S1cieZyS49BgBhL1?=
 =?us-ascii?Q?raBZxvmLmeuQl49x/jKrzVTVcP7jkBzp6R0XJagAkfnQI3nXgb+s6b9L/WWe?=
 =?us-ascii?Q?0ldffCATUuv5iafr+yEhDxXTfIrzpuI6o+it4IsULeHwPFsvpP4C+mai22zb?=
 =?us-ascii?Q?sfdh9k5Gi0yZgUEwNZg2kwX4FVamjWJeW/P0Go7dN9NQ4hSk6dVQ9rAAPcyZ?=
 =?us-ascii?Q?itcrCibcYpe4ZBRehadpEi+TwAacquyNR9RVtqsHvXIyVxuNWLcmydXWLzCI?=
 =?us-ascii?Q?aYxQZ5z7mPU2pfh4sjE0Bni2PdDXzxJwaHR1iHOVNJxr9IHgHnY6pFRGAj/4?=
 =?us-ascii?Q?oCimWMRq8VP//0NZGzCq+TxfuXEr0D43S+Z0Q1uOOfwRVgEj4PuScGl+SZwy?=
 =?us-ascii?Q?sRK8a9XNvzuqEg0dHMCqnKCe/d2hXUM3ztyMSSBnoXXHIigYz2dfjhRc6Os8?=
 =?us-ascii?Q?I+H7v/vNhwgXuNngjj5OtPH8zEkQH1T1uPe/SYENzu6dGwp45/FMtQkgavp+?=
 =?us-ascii?Q?ieWNvuKbe2FkYPnfTQbF9aYmIWX++UzL3yBLoFSo/cDLDrw5T9spXWQLDxZs?=
 =?us-ascii?Q?WFDme7fyGTblVh1//WHcKhMbLkCNmXn8YlyAuDPHqDhequOvnk2yuZmILlQJ?=
 =?us-ascii?Q?grQ8i+7GlUnBEIkDl5/TRd62aLiC2yQ9Bck8hnszwUDQM3o=3D?=
X-Forefront-Antispam-Report:
	CIP:37.49.152.138;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR1P278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17012053.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(1800799024)(376014)(156008)(35042699022)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(11063799006)(56012099006)(5063699009);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uWdzPJhOfEEPr59P3Ez7Y94x9rq2Wy+DE8z2d76vot9cuGjT3PIyyfaHRLAwpGdSRaF4f6TQm/0O3V5qlrgXpeO5OnlkfRX0Hk9qlrpLOV937frT7U6026uA95mXGAA4t8nPXYRtQbGojwGcrNThXh5UeFZD8SLmzphjFqSieHjeGRK67vBABqU9IsLT1x34AFyOWNfGgR7jlVSVofRXAmyFP7cfXp1iGXy8licXpdcys5n00SAzV4ECNPcYbg2Nfij90vJ9KfvhwiNZpy1n+tRTFv6fWOBk4Tzdr/yruRmo3pwWfbirM4NKEk5/qZtNgAS3g5vewA2lmsHvRRzfw8VZlFRjTG1coUBtoE3dRusTYwC3/9LDjXrMQwwntJkFq5nv4G5WmLargylPV3mQR/Cv7YTPgML8xd40wKzGM8cmCsMkg2iXcryUPzzPb9Vb
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:39.1434
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3852e24c-6ee8-4a3c-f41b-08df59f71152
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[37.49.152.138];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	CPH1EPF0000051B.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR0P278MB1730

Define the data structures that will be used across the driver
source files introduced in the following patches.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/men/z87/men_z87_main.h | 108 ++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_main.h

diff --git a/drivers/net/ethernet/men/z87/men_z87_main.h b/drivers/net/ethe=
rnet/men/z87/men_z87_main.h
new file mode 100644
index 000000000000..d4c859a2a5ac
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_main.h
@@ -0,0 +1,108 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/* men_z87_main.h: MEN Z087 ethernet driver.
+ *
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_MAIN_
+#define _MEN_Z87_MAIN_
+
+#include <linux/netdevice.h>
+#include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/skbuff.h>
+#include <linux/mii.h>
+#include <linux/phy.h>
+#include <linux/phylink.h>
+#include <linux/i2c.h>
+#include <linux/bits.h>
+#include <linux/bitops.h>
+#include <linux/i2c-algo-bit.h>
+
+/* BDDEF Buffer Descriptor defines
+ * Buffer Descriptor defines. ETH MAC can maintain up to 128 BDs in total.
+ * (0x80) BD location =3D base + 0x400 - base + 0x7ff ( =3D0x400 )
+ */
+#define Z087_TBD_NUM		0x40		/* default number of TBDs */
+#define Z087_RBD_NUM		0x40		/* Z087_TBD_NUM make both equal	*/
+
+enum z87_state {
+	__Z87_DOWN,	/* block TX and NAPI IRQ rearming while down */
+	__Z87_HW_DEAD,	/* core failed to idle, DMA buffers retained */
+};
+
+/*
+ * TX/RX Buffer Descriptors
+ * located between z87_base+0x400 and z87_base+0x800
+ */
+struct z87_bd {
+	void *addr;		/* pointer to buffer (cpu addr) */
+	dma_addr_t dma;		/* dma handle from dma_map_single or dma_alloc_coherent =
*/
+	struct sk_buff *skb;	/* pointer to skb for this BD */
+};
+
+/*
+ * z87_i2c: structure for i2c core
+ */
+struct z87_i2c {
+	unsigned long base_addr;
+	struct i2c_adapter adapter;
+	struct i2c_algo_bit_data algo_bit;
+	unsigned int i2c_bug;
+};
+
+/*
+ * z87_desc: structure for a single buffer descriptor used by the hardware=
.
+ * They are located between z87_base+0x400 and z87_base+0x800.
+ * This structure represents a single buffer descriptor used by the Z87 ha=
rdware.
+ * It contains the flags and the address of the buffer associated with thi=
s descriptor.
+ * It is used by the driver to manage the transmission and reception of ne=
twork packets.
+ */
+struct z87_desc {
+	__le32 flags;	/* flags for the buffer descriptor */
+	__le32 addr;	/* address of the buffer */
+};
+
+#define Z087_BD_AREA_SIZE	((Z087_TBD_NUM + Z087_RBD_NUM) * sizeof(struct z=
87_desc))
+
+struct z87_phy {
+	struct mii_bus *mdiobus;
+	struct phy_device *phydev;
+	struct phylink *phylink;
+	struct phylink_config phylink_config;
+	bool hf_supported;		/* half/full duplex capability */
+};
+
+/*
+ * z087_private: main data struct for the driver
+ */
+struct z87_private {
+	u32 cur_rx;				/* current position of the Rx Bd */
+	u32 cur_tx;				/* next Tx BD to be filled */
+	u32 dty_tx;				/* oldest dirty Tx BD */
+	unsigned long bd_base;			/* start address of BDs in RAM */
+	dma_addr_t bd_hw;			/* DMA address of BDs in RAM */
+	u32 features;				/* feature flags for the driver */
+	struct work_struct reset_task;		/* process context resetting (ndo_tx_time=
out) */
+	struct z87_bd tx_bd[Z087_TBD_NUM];	/* Tx Buffer Descriptor address */
+	struct z87_bd rx_bd[Z087_RBD_NUM];	/* Rx Buffer Descriptor address */
+	struct z87_desc *tx_desc;		/* pointer to Tx descriptors */
+	struct z87_desc *rx_desc;		/* pointer to Rx descriptors */
+	raw_spinlock_t lock;			/* main lock, taken in hardirq */
+	spinlock_t tx_lock;			/* lock for TX */
+	struct device *dma_dev;			/* the device we belong to */
+	struct device *parent;			/* parent device */
+	struct z87_phy phy;			/* PHY device information */
+	u32 msg_enable;				/* debug message level */
+	struct napi_struct napi;		/* NAPI struct */
+	struct net_device *dev;			/* net device */
+	struct z87_i2c *i2c;			/* i2c private data */
+	struct resource *mem;			/* memory resource */
+	unsigned long state;
+};
+
+extern const struct ethtool_ops men_z87_ethtool_ops;
+
+#endif /* _MEN_Z87_MAIN_ */
--=20
2.56.1

