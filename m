Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.87
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797262200;
	b=Fgg7wvwyhHraBShGtyoQv5BatrFfRJHIPNJf7VxJsg/hP1skMbn0hN7/m644EB0jyUru
	 QzZKtsbv4VPyCwgLomUtzi6rkr1qyusEdwk+gwUglqy5/ABnsu1OQC8yrT8TTV8iDdQmI
	 kD1Tei3lSbkLn2ev+DOeYZwk7nIfdU1soRsJdf7eM38wd6UVXgKtO+7zylfKHELO28+PW
	 rI2QqnA19Ia9Zb8QNxYabHYalNIK37r7jt6qbQzvL7ONl7yylKGMttYPJEE/FFNlrj6ls
	 KTjam56Kon5KnincDqC8xoEj1CEIHov5TDQYB+yKm5QPRw5vbyTZhRvwffp+qChyiqQ==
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
	bh=b3xSWIIGz3XW321wCRnRLFbBbQN53x8iRmzDmTPavW4=;
	b=voLROYWHokSE3k8QacFynVOqoaG9PVNOx9hYX2oYdyoiqlKZC/MaSpUAGztWx6zMvhsx
	 p0sJvgt9lWY/iL+MTj9US8aAW1lkD5REsT817b6jrZsK6oa7lZwYFrNW3hHnkhyAaEgN2
	 E4cWPHSQzMDlMqGgPTszQLZT2FccdUS7e/uYfExAbG7+IzYlUcP8uRBL2KtRAXUZeZnmU
	 DQnW+eikvmhYfV2v9TysJYQCEI5BafRRQoOwdojpeqTp/8l/0oVxKP432LqYIY8J7/Ynp
	 yi/y1WMVlYz4x2zylM4JK7m5JPO+HCbAiWfFGgVupxJJUKijrvXx6duqwRhy1ixigDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=duagon.com;
	spf=pass smtp.mailfrom=duagon.com;
	dkim=pass header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=IIZJK3+w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.168.87
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11022087.outbound.protection.outlook.com [40.107.168.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B4C606A681;
	Mon, 14 Dec 2026 15:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03B4C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=duagon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=duagon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=duagon.com header.i=@duagon.com header.a=rsa-sha256 header.s=selector1 header.b=IIZJK3+w
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EWPZydhk+eN6ub0ZnuzvNBNLut5csiRoUQmuNArCmJX5D84ipMgP5HkH4mf66Qz7jN4TF/lD+UJkzl8UxLsYCli+tiOkdYpBwZlqLugwkY0WOL8SIeQJLMNTiCpuFrFKq7/WbPXltjvUBQc9e+bZ5SrHkOsdNFmZIKPKxdAV65QRYWL0tuXwfVQMM+MN5UM7nLm3z9oJEI8OFry2s6lDBPdKGv8dZiCS7OMJtpc//ZfG53tURIVm4ZMB1KqGpc1XymImaDIIzcbTEDC3zLAuevPDR9p3/7yoE2jGRtVYXjXCVcbzKm8IsG4N4Zn5x3MuE2dBAch1gEVk8eenIMaxHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=b3xSWIIGz3XW321wCRnRLFbBbQN53x8iRmzDmTPavW4=;
 b=d6syPWeY0uJ6nizhlb4fFVBWobwSRBv8cXdGjBs1kY80e2BdsH4K5DGn7DumABNCmddrHM0NZPdLVdUNKq7GV8Z0cFxPN7ATP+ZwzUO+JyZCqzDrlX0/3+XbPVz7eKhN3KW0yv8od9mX8XO9psmK4UZKrsJ12IcBlHOVzGnRFODeiWRzJyIDg3XZkaPvXzu6GOJQ2e4NEtwC+oGjVRaj5IAWtrTOSdFvW65yPFGPT4omT0M/ufijd1RFYHDsV9ECvdd3Z1Pj5l54RR8KbnoTTunUf6N5U2BCXTs8ZnFptZn1AsIp5QArffpw7LONu5WZupp0PvguYb4D1NIA5Q5yFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 40.93.85.48) smtp.rcpttodomain=davemloft.net smtp.mailfrom=duagon.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=duagon.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=duagon.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=b3xSWIIGz3XW321wCRnRLFbBbQN53x8iRmzDmTPavW4=;
 b=IIZJK3+wxTQmozDeSQIMuclOr9Sls48P6Zr5gkWx2eZZxwFdHKeKeEKhFaHHR/SY5ecVYMWyzK0bMj9sTUKag5pipocVVo5QyKrdPtWwN42Tlc/b/tL2gsjtkgsUUnrckYa5kYcOO65ZRq8xbW1MjAAgVUeZWaFMCY7e1tdVCeA=
Received: from GV0P278CA0061.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:2a::12)
 by ZR4P278MB1852.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:b4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 15:29:49 +0000
Received: from GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:2a:cafe::43) by GV0P278CA0061.outlook.office365.com
 (2603:10a6:710:2a::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 15:29:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 40.93.85.48) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 40.93.85.48 as permitted sender) receiver=protection.outlook.com;
 client-ip=40.93.85.48; helo=ZR1P278CU001.outbound.protection.outlook.com;
 pr=C
Received: from sy-deliver01.de.seppmail.cloud
 (2a04:d480:4400:11:f816:3eff:fe57:da56) by
 GV1PEPF000006FA.mail.protection.outlook.com (2603:10a6:718::6) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 15:29:49 +0000
Received: from sy-glue01.de.seppmail.cloud (unknown [10.80.0.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-deliver01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yP1fVgz2yG1;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from sy-glue01.de.seppmail.cloud (unknown [172.18.0.6])
	by sy-glue01.de.seppmail.cloud (Postfix) with SMTP id 4jp3yP1Ws1z3xJk;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
X-SEPP-Suspect: 98671cde63b1404593c6504b425420c0
Received: from sy-scan07.de.seppmail.cloud (unknown [10.80.0.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits))
	(No client certificate requested)
	by sy-glue03.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yP1GZlz3wmn;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from sy-scan07 (localhost [127.0.0.1])
	by sy-scan07.de.seppmail.cloud (Postfix) with SMTP id 4jp3yP0lBpz3VMH;
	Mon, 14 Dec 2026 16:29:49 +0100 (CET)
Received: from sy-m365gate01.de.seppmail.cloud (unknown [10.80.0.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by sy-scan07.de.seppmail.cloud (Postfix) with ESMTPS;
	Mon, 14 Dec 2026 16:29:47 +0100 (CET)
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012048.outbound.protection.outlook.com [40.93.85.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature RSA-PSS (4096 bits) server-digest SHA256
	 client-signature RSA-PSS (2048 bits) client-digest SHA256)
	(Client CN "mail.protection.outlook.com", Issuer "DigiCert SHA2 Secure Server CA" (not verified))
	by sy-m365gate01.de.seppmail.cloud (Postfix) with ESMTPS id 4jp3yG0yx9z3whr;
	Mon, 14 Dec 2026 16:29:41 +0100 (CET)
Received: from GVAP278CA0012.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:20::22)
 by GV0P278MB0854.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:51::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 15:29:37 +0000
Received: from GV1PEPF000006F8.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:20:cafe::9d) by GVAP278CA0012.outlook.office365.com
 (2603:10a6:710:20::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.13 via Frontend Transport; Mon,
 14 Dec 2026 15:29:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.79.220.33) smtp.mailfrom=duagon.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=duagon.com;
Received-SPF: Pass (protection.outlook.com: domain of duagon.com designates
 20.79.220.33 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.79.220.33; helo=de1-emailsignatures-cloud.codetwo.com; pr=C
Received: from de1-emailsignatures-cloud.codetwo.com (20.79.220.33) by
 GV1PEPF000006F8.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 14 Dec 2026 15:29:37 +0000
Received: from GVAP278CU002.outbound.protection.outlook.com (40.93.86.1) by de1-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12) via SMTP; Mon, 14 Dec 2026 15:29:36 +0000
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=duagon.com;
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:34::6) by
 ZR3P278MB1586.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:9e::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 15:29:35 +0000
Received: from ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354]) by ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM
 ([fe80::30b2:3be9:48ab:c354%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:29:35 +0000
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
Subject: [net-next v3 5/7] net: z87: add PHY support using phylink
Date: Mon, 14 Dec 2026 16:28:53 +0100
Message-ID: <20261214152855.68066-6-dev-josejavier.rodriguez@duagon.com>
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
	ZR0P278MB0523:EE_|ZR3P278MB1586:EE_|GV1PEPF000006F8:EE_|GV0P278MB0854:EE_|GV1PEPF000006FA:EE_|ZR4P278MB1852:EE_
X-MS-Office365-Filtering-Correlation-Id: 58cd3fc6-16dc-49f7-55a2-08df59f71771
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|52116014|18002099003|22082099003|38350700014|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261026140227099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 wPVVGxdoLJB2sMEIz1ehr1nBiaCNw7iy5iHDpHqfv8uY8rA7x7h/wbHB6k/2pobtZg+SpzvLqLsFQNoQQOpJqetIskhVOzpHN2NNMTqrE6VzHWjQBbrP6qkCEstDQrms2kzKSxVNt12WGzNJCG8ITaZppg0mGMH6ItclkyOHPeNDGp5BbtoAj5ZV2e1mcYBvzCFyzs63qIV00gP+STI27vK5yYa3dWsNkchH4Hes23Xulc4Yg4qbLI8cRNfi/ApNcWDvQ4whjfKwxZYwCUEl3GbpvVZS7cEzMmxTgZ8kDZEP0I26Kh66rhgus/bLsv58we+WH/rb9RyWkw2HeyLhW0wvTtL00I7f6lBaTmwg/bh9l/XpACgrHTp8FkZsWbIOTRsoLkPa6uT6XV/5d+iu6oO7oRqQhPsy1koFhQIaGq/7HPNnUjbOtBS82lvAXKNnycxiMvvxufQTAR/Co1WK2u2RqS8IV5f5f8HPhMmIMraIWo3XekEHHZBVxcIp7O9X6xOjFPp5q9suP12klqM2XpSK/7kaYGCZ8afDmP5ps7P5vmMB5Tulv7ZRzSLhtFKObKswNqEdoFC4zMimBN9dZBocqk3r0cn3kz5fZHogpuVBZN+iCUxnJdOT66yykLF62lUZXJoVnrKIDk1mwkjO5v3eDPIqATe1Zn07RmcClMPl0mA+plWPJFZaNp5RNuiYI6z42jXilCQKMhcj0UwIzo9bZ5SYgnVLBq+nOeYDdZU=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR0P278MB0523.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(52116014)(18002099003)(22082099003)(38350700014)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked: SGk6JQkWShsl2IEJai8UAfFmCkIR3C3lX/M2ti0cZnIIjrh0fJSXEG4+br/h/wIvt5PP3hsXJAAM1diOoPrfW9Jpacbac2xzn+XalMjAnRV+xQJoe52cEUkCPnVyjQAY2Ned1q84AHJ44zTRzx1ZPiU5bRrAgzE1XU9auk7aNheZDHl4lil2nrLglSkAbr8hgp3h51cz5MOrywWBf22UBvU17nXBKEjd4q3W7Rd98PrqkGL9TtzAewJNnHIRkircv4cdqop4mZ+0BUk00fniRT2zW1oEbB/JyZFLeHKtV2BPZt3uStyxW1AfO2PsLmAyPxIDdf4f5tkjENG1S0GE5Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR3P278MB1586
X-CodeTwo-MessageID: 8265f4a5-8b52-4cd6-aadb-637e78ad5efe.20261214152936@de1-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 1
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 GV1PEPF000006F8.CHEP278.PROD.OUTLOOK.COM
X-MS-Office365-Filtering-Correlation-Id-Prvs:
 72193a8b-00e0-4465-513f-08df59f70e8d
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|35042699022|14060799003|23010399003|82310400026|36860700016|376014|18002099003|22082099003|10067099003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info-Original:
 rz/mbPljEEfTWO3lR76iVYNWYiHDggBwPujI2xMY3WWnvzNUwvTrdwYjm3wVZ4zKk2ztrcFlf3TkH12YnmfVblkRYDR0LJGcbOrWPLHxDyqP1tsDp42+HuEDhMG5+jeWisv/1jaXx2Gf9XzU+lWX6TY+v5PFyVj4o8PhQF2Ell4j60d5QY3ptai3FAC3DrVWYHjJ5TeUyaIxxTtc2iuVRtnf20ySkFTt0ImM93HNTEvhYqcfsrOyAhbR18+vhwTn66y4fyMA6Foq98mvN96Si7kHaecHkt/l7FO3mOSAg/2VbI58+mzBr7piUmDRm7W3IZPIa3rf2VUpvG1Tf5FyLjATKJSda6FFcofSNJRsaEREOrD5pobqTAExhJQR+ce0InIcIA05mlpdt1fuNyM3MQhMD0SNuzbca6qQzo+AqV/clc/AZOwj2GOvvo7XFjG5KF4upP0G2ottV86Pb43ciIZRDeus7gfAW6A3C04qTBJZr766pSrhGaVVGPG4sgqIK7NHANWPOpzAciEHOq/JoUSXofvUjTCJsjtzmZ+EHXOqFeOcSz8qPBzyaNNPYkxesepZpi1A87CZe0yHlMZ16JFpDy5djcJGJQA+gtjJWsJ6pflAO3IYrM03F82FaGds2OS3Ur0FdcYe6zdBTOxMxunVaKhFPyRldTJu3yT5MdDHhCkbt1z8ubBvCideTsxUOpOdor5vw14lZrm2MtHIiA==
X-Forefront-Antispam-Report-Untrusted:
 CIP:20.79.220.33;CTRY:DE;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:de1-emailsignatures-cloud.codetwo.com;PTR:de1-emailsignatures-cloud.codetwo.com;CAT:NONE;SFS:(13230040)(1800799024)(35042699022)(14060799003)(23010399003)(82310400026)(36860700016)(376014)(18002099003)(22082099003)(10067099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB0854
X-SEPP-CCCVersion: 2026-11-17T09:39:28+01:00 93ee4c03
X-MS-Exchange-SkipListedInternetSender:
 ip=[40.93.85.48];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-ExternalOriginalInternetSender:
 ip=[40.93.85.48];domain=ZR1P278CU001.outbound.protection.outlook.com
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	b03258fa-4644-4bc7-5712-08df59f7106c
X-SM-ruleversion: 2.1.0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|35042699022|10070799003|23010399003|82310400026|36860700016|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261028144727099003|261102123227099003|261026121527099003|261009223027099003|6133799003|5063699009|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?y5xX0plleb8bBQskivoc0mIh+fI7lHPE9oZdxNB7CPGTjB00n7zYFnjrN1EL?=
 =?us-ascii?Q?GjCro8Ec+/95ocBWvlyUSz3J2qwA46EZCjCJvT8JZxoEpVl4nMEm+SHHZ5wy?=
 =?us-ascii?Q?k+il53MX8e6a9GKBkO5wkL3IHGeOFuvV3IU7Ypo2jnXmCxE/cb1xTsy50Fkh?=
 =?us-ascii?Q?e3Oul3hNo22xOI3G/gOnud6H+FexL6FaWVrj5+sLpswclBrFFBLvoOQnRpG7?=
 =?us-ascii?Q?tCDHODFQpOEeGiOXTsZdNvxSwSYJBuh7JexP90pMdhqwlK/eRwn2yCh/Qopz?=
 =?us-ascii?Q?zfnMhIIdWM2+89/08dhLcDkPNZ66AcklXA5F98RK3BIBR6s0qdmN5hF8AN6K?=
 =?us-ascii?Q?hGtep9+OHYoBhriCFabUVN3UUphyRN32lzw4t3QghAIna3VzJHUVrgWAniZF?=
 =?us-ascii?Q?1Ia0TYYIKaojor9pbhlr+986c2s2NgG0gbAb3+cUVUPyMwwHugL2RR/RSLnl?=
 =?us-ascii?Q?ZC5d485HrLiea9TrQQlXLpOvScwK+WAtfbei82RDIE2WDfEwhFBG/76VD4l4?=
 =?us-ascii?Q?02hnv18zR/FE11+TmD/Ja5RFoXuJA6Pa5GcUJYy5pzux3kpQ0GYIDmkErebj?=
 =?us-ascii?Q?Id3t8Z1DmOjmKsxjWqZbGY4b7tk+y5yF+Q9jWJA/oJW3NMEtipA8sNosYn6q?=
 =?us-ascii?Q?e2t7+t4pKoFNPWOmuN+czIUoXvyv2BAG3yTm8n1MQn6t+51jhhmH0nqiUIjZ?=
 =?us-ascii?Q?9g0kEtEByvbhZExcfzAjE+NuYmnR6LaLjcr10pmEJWA6A3tqVCV0gBrPy1WZ?=
 =?us-ascii?Q?Ey5nyGm69hT5AtUJEZbEmUrzmSSzehRvzdRLbfPT4+4rIPAkzA840z0QeouC?=
 =?us-ascii?Q?GgQ4F7w/9zubaZrABipZy4SEA4V8ayPnKoTZpbyE6yJ+ubtX2LfHetG7CDUx?=
 =?us-ascii?Q?8TW8Ytn2pjRj3z7bW/uLz11c/KwyJPVpJ7xA5lDUm9L8PHf+GkPIVioRNrD2?=
 =?us-ascii?Q?af39EHAiwWO8z6uQt1dHdRYbLnpWu4kZ5ZvD5qlJga3Z2dqHK7k9eZFxSkTk?=
 =?us-ascii?Q?+I+UShrn5xJogClWBuJehiXZQw=3D=3D?=
X-Forefront-Antispam-Report:
	CIP:2a04:d480:4400:11:f816:3eff:fe57:da56;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR1P278CU001.outbound.protection.outlook.com;PTR:mail-switzerlandnorthazlp17012048.outbound.protection.outlook.com;CAT:NONE;SFS:(13230040)(1800799024)(376014)(35042699022)(10070799003)(23010399003)(82310400026)(36860700016)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(5063699009)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	3ey8AyEsVV22yXUzCLJw/4Zm1IbLdLg2AVBvpyoC5+xYq6oEnspmKC5DNKavK43MqstXU+iRMWiIfGeYcHcY3CDsxNUFLVxIjodt7I7AKg4ufD2CYaB9ZH8S9gvXnM+5qW95f91GiNveQFj8FEo1zgAHmQ1/fALV+o6dFM8HppqVb9qkmbofDQkAxrZi2US5ycFJgy3/t6DhBKHiauaBw7lDgORdRQAVu68lDGyPQMrdRq7oqrqbjVCsRR1So0PrhixOwgRG3+sh25AsYMr4lpHkostShYH+zfhgDCWSC2qZjHTID1cwixBYgonkkgU+xcp3c4Q6kg+IemiGtvOqYbXXvxQImk6KY621rNW97SJmq6XYfyQgBuTGFJtB1Awnfglsbt10bFzoIGpjzLuBWprBWH5oz0yt/cwhSj1Omtf10qnO1I6SHwmEZF3MS+WB
X-OriginatorOrg: duagon.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:29:49.4181
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 58cd3fc6-16dc-49f7-55a2-08df59f71771
X-MS-Exchange-CrossTenant-Id: e5e7e96e-8a28-45d6-9093-a40dd5b51a57
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5e7e96e-8a28-45d6-9093-a40dd5b51a57;Ip=[2a04:d480:4400:11:f816:3eff:fe57:da56];Helo=[sy-deliver01.de.seppmail.cloud]
X-MS-Exchange-CrossTenant-AuthSource: GV1PEPF000006FA.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR4P278MB1852

Register an MDIO bus whose read and write callbacks access the PHY
registers through the Z87 MII management interface. Each IP core in
the FPGA has its own MDIO bus, so the bus is never shared.

The PHY address depends on the board and is not described by firmware.
Find it by scanning the bus. Skip address 0 when another PHY is found,
since some PHYs answer at 0 as a broadcast alias that their driver may
disable at attach time.

Use phylink for link management. The MAC is connected over MII and
supports 10/100 Mbps full duplex, and half duplex when the IP core
reports it.

Reviewed-by: Filip Jensen <dev-Felipe.Jensen@duagon.com>
Signed-off-by: Jose Javier Rodriguez Barbarin <dev-josejavier.rodriguez@dua=
gon.com>
---
 drivers/net/ethernet/men/z87/men_z87_phy.c | 229 +++++++++++++++++++++
 drivers/net/ethernet/men/z87/men_z87_phy.h |  17 ++
 2 files changed, 246 insertions(+)
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.c
 create mode 100644 drivers/net/ethernet/men/z87/men_z87_phy.h

diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.c b/drivers/net/ether=
net/men/z87/men_z87_phy.c
new file mode 100644
index 000000000000..9e968b70b4c8
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_phy.c
@@ -0,0 +1,229 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#include <linux/mii.h>
+#include "men_z87_main.h"
+#include "men_z87_hw.h"
+#include "men_z87_phy.h"
+
+/* timeout to wait for reply from MII */
+#define MII_ACCESS_TIMEOUT	10000
+
+#define Z087_PHY_IDLE_POLL_US	10
+#define Z087_PHY_IDLE_TOUT_US	10000
+
+static int z87_wait_status_busy_change(struct net_device *dev)
+{
+	u32 miival;
+	int res;
+
+	res =3D read_poll_timeout_atomic(z87_read32, miival,
+				       !(miival & OETH_MIISTATUS_BUSY),
+				       Z087_PHY_IDLE_POLL_US, Z087_PHY_IDLE_TOUT_US,
+				       false, dev, Z087_REG_MIISTATUS);
+	if (res) {
+		netdev_err(dev, "*** MII Read timeout!\n");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
+static int z87_mdio_read(struct mii_bus *bus, int addr, int regnum)
+{
+	struct net_device *dev =3D bus->priv;
+	int res;
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_read_out;
+
+	/*
+	 * set up combined PHY and Register within Phy,
+	 * then kick off read cmd
+	 */
+	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
+	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_RSTAT);
+
+	/* wait until the PHY finished */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_read_out;
+
+	/* fetch read Value from MIIRX_DATA */
+	res =3D z87_read32(dev, Z087_REG_MIIRX_DATA);
+
+mdio_read_out:
+	return res;
+}
+
+static int z87_mdio_write(struct mii_bus *bus, int addr, int regnum, u16 v=
al)
+{
+	struct net_device *dev =3D bus->priv;
+	int res;
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+	if (res < 0)
+		goto mdio_write_out;
+
+	z87_write32(dev, Z087_REG_MIIADR, (regnum & 0xff) << 8 | addr);
+	z87_write32(dev, Z087_REG_MIITX_DATA, val);
+	z87_write32(dev, Z087_REG_MIICMD, OETH_MIICMD_WCTRLDATA);
+
+	/* wait until a previous BUSY disappears */
+	res =3D z87_wait_status_busy_change(dev);
+
+mdio_write_out:
+	return res;
+}
+
+static struct z87_private *z87_config_to_priv(struct phylink_config *confi=
g)
+{
+	return container_of(config, struct z87_private, phy.phylink_config);
+}
+
+static void z87_mac_config(struct phylink_config *config, unsigned int mod=
e,
+			   const struct phylink_link_state *state)
+{
+}
+
+static void z87_mac_link_up(struct phylink_config *config,
+			    struct phy_device *phy, unsigned int mode,
+			    phy_interface_t interface, int speed, int duplex,
+			    bool tx_pause, bool rx_pause)
+{
+	struct z87_private *np =3D z87_config_to_priv(config);
+	struct net_device *dev =3D np->dev;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&np->lock, flags);
+	if (duplex =3D=3D DUPLEX_FULL)
+		z87_set_mode_flags(dev, OETH_MODER_FULLD);
+	else
+		z87_clear_mode_flags(dev, OETH_MODER_FULLD);
+	raw_spin_unlock_irqrestore(&np->lock, flags);
+
+	spin_lock_bh(&np->tx_lock);
+	if (!test_bit(__Z87_DOWN, &np->state))
+		netif_wake_queue(dev);
+	spin_unlock_bh(&np->tx_lock);
+}
+
+static void z87_mac_link_down(struct phylink_config *config, unsigned int =
mode,
+			      phy_interface_t interface)
+{
+	struct z87_private *np =3D z87_config_to_priv(config);
+
+	netif_stop_queue(np->dev);
+}
+
+static const struct phylink_mac_ops z87_phylink_mac_ops =3D {
+	.mac_config	=3D z87_mac_config,
+	.mac_link_up	=3D z87_mac_link_up,
+	.mac_link_down	=3D z87_mac_link_down,
+};
+
+int z87_phy_register_mdio(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct mii_bus *bus;
+	int ret;
+
+	bus =3D mdiobus_alloc();
+	if (!bus)
+		return -ENOMEM;
+
+	bus->name =3D "men-z87-mdio";
+	bus->read =3D z87_mdio_read;
+	bus->write =3D z87_mdio_write;
+	bus->parent =3D np->parent;
+	bus->priv =3D dev;
+
+	snprintf(bus->id, MII_BUS_ID_SIZE, "phy-%s", dev_name(np->parent));
+
+	ret =3D mdiobus_register(bus);
+	if (ret) {
+		mdiobus_free(bus);
+		return ret;
+	}
+
+	np->phy.mdiobus =3D bus;
+
+	return 0;
+}
+
+int z87_phy_unregister_mdio(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	mdiobus_unregister(np->phy.mdiobus);
+	mdiobus_free(np->phy.mdiobus);
+	np->phy.mdiobus =3D NULL;
+
+	return 0;
+}
+
+int z87_phy_register(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+	struct phylink_config *config;
+	struct phylink *phylink;
+	struct phy_device *phydev;
+
+	phydev =3D phy_find_first(np->phy.mdiobus);
+	if (!phydev) {
+		netdev_err(dev, "no PHY found on MDIO bus\n");
+		return -ENODEV;
+	}
+
+	/*
+	 * Address 0 may be a broadcast alias of the PHY, which its driver can
+	 * disable at attach time. Prefer the PHY's own address when present.
+	 */
+	if (phydev->mdio.addr =3D=3D 0) {
+		struct phy_device *next =3D phy_find_next(np->phy.mdiobus, phydev);
+
+		if (next)
+			phydev =3D next;
+	}
+
+	config =3D &np->phy.phylink_config;
+	config->dev =3D &dev->dev;
+	config->type =3D PHYLINK_NETDEV;
+	config->mac_capabilities =3D MAC_10FD | MAC_100FD;
+	if (np->phy.hf_supported)
+		config->mac_capabilities |=3D MAC_10HD | MAC_100HD;
+	__set_bit(PHY_INTERFACE_MODE_MII, config->supported_interfaces);
+
+	phylink =3D phylink_create(config, NULL, PHY_INTERFACE_MODE_MII,
+				 &z87_phylink_mac_ops);
+	if (IS_ERR(phylink))
+		return PTR_ERR(phylink);
+
+	np->phy.phydev =3D phydev;
+	np->phy.phylink =3D phylink;
+
+	return 0;
+}
+
+void z87_phy_unregister(struct net_device *dev)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	phylink_destroy(np->phy.phylink);
+	np->phy.phylink =3D NULL;
+	np->phy.phydev =3D NULL;
+}
+
+int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd)
+{
+	struct z87_private *np =3D netdev_priv(dev);
+
+	return phylink_mii_ioctl(np->phy.phylink, ifr, cmd);
+}
diff --git a/drivers/net/ethernet/men/z87/men_z87_phy.h b/drivers/net/ether=
net/men/z87/men_z87_phy.h
new file mode 100644
index 000000000000..7e172679dfad
--- /dev/null
+++ b/drivers/net/ethernet/men/z87/men_z87_phy.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) 2026 duagon Germany GmbH
+ *
+ * See MAINTAINERS file for support contact information.
+ */
+
+#ifndef _MEN_Z87_PHY_
+#define _MEN_Z87_PHY_
+
+int z87_phy_register_mdio(struct net_device *dev);
+int z87_phy_unregister_mdio(struct net_device *dev);
+int z87_phy_register(struct net_device *dev);
+void z87_phy_unregister(struct net_device *dev);
+int z87_phy_ioctl(struct net_device *dev, struct ifreq *ifr, int cmd);
+
+#endif /* _MEN_Z87_PHY_ */
--=20
2.56.1

