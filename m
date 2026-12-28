Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498392;
	b=AFBH53XlVfJXZs+mAnaCtL65S42ZZXpRwShsjhIAlNAZ648CVYkVY4fXuUcnQVofDkdw
	 KxYl2nJ1/9kY+BA9cEtdHLE3O0XpPmuf1qyQV29tAZjI+Z4WbaXKYShWs20gajytsVP42
	 Y5U1QXMmxY//IAENCWmQVMTzXk2hchJj9VMrSMsCp8TCIQQJtpB32n6SE/xQqsaEC7IwC
	 mxDws+VvIDJUp+M07UwYzKru54op1PPMW2V5iQPjrPD3U5YKhSItAoVamy0fBFaSWu4CM
	 Q9AzO5U6VHhaZW7iZ4iZ68e+ECyUC5PLWKvAF+FSM4zoFMscEN7+D5qXRWrp6roZPLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498392;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Authentication-Results-Original:Received:DKIM-Signature:
	 Authentication-Results-Original:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=9xBHYiUpyPfWypaYhNwrP/EfRFo0Yr+PL7yYeKnYUhI=;
	b=NmaaB1VKJJokU6jhYLaxtlVwfU5M1EU1Ijd8aYYUPUejhWhRWJ1CHeHqqBNaayAoVdk/
	 5n2VGDbRnmFueUvWTAkBrLzaRGtuDkd3Sjhqpy3Nn+aDTZOpAnpyL2xkkG9UY2ghdJA4A
	 +c3FewO1np1tL2hvZ2YkVZlMVfGa8S5Z53RZ9qYIhPa6oX0h6Sz7TJSeYDB7U28p32O3H
	 VX4ZUyPs1+6YK8w+oGCRY+5NdFJSkD4krJ4POG7M4RSmSoZgWn9P4nlJaNOYLHqdU1bCz
	 +MAYd/8vO88BKUO5J8FCeEK9ALTSe0wGf4Rfr1AfPrF6C+7MWD9Es9ou6HURsSV5yAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cern.ch;
	spf=pass smtp.mailfrom=cern.ch;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=Hm2pVEFq;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=Hm2pVEFq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.167.122
Received: from ZRZP278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazon11021122.outbound.protection.outlook.com [40.107.167.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A22606A31F;
	Mon, 28 Dec 2026 22:53:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cern.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cern.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=Hm2pVEFq;
	dkim=pass (1024-bit key) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=Hm2pVEFq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PKri8e7GKGM1T33T1otz5250k+B8AhgmdsmQX8u+3ffdjlPc1LMu/3OvfU2oe859cvaKsrPudkOCF8/6ZVvX2SJV3mKgr+B8KELew2Rl+9E9Qilb/YOv9z7MxWE52GbDd3Oset75jvghVZTrM3PXMsujR1CGD/7E0GgfFsRgs8YnX7H1bcRhbF7O+Q+UNGtji92C+zawze3Ojrm52ZknQVJMnyPA1YVeyvW3oHHhnz0hzCCGI+WmxEysG2iE0DSCMfx43V1ey/H9Mixevi1MHcizXQcCOIeht/94ohFBWj5xNsY8r9RQrwWIFEY6tiTzncoIkE8B4E+43LmBQXAs2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9xBHYiUpyPfWypaYhNwrP/EfRFo0Yr+PL7yYeKnYUhI=;
 b=IeVyJ/tYOqW34SbO4sCKK1ur6XPi2ZwV4jR1bIP9lq98mGkPBF5cl4HTKBQjjSnumrGA5nbNoOJ3H7WsN66LEo6hQiaQOXO9W+J8qJHS0Ovh573gCDBpaeOWdAwGoFIMDD0dPSKhOgZSh+0TWMEN66r1MWksDZvj0/Sp46X6qNdhghbrhzHNmu7F1Bd7b+xiLroBK7NASYs3R+ZUm8fM9aQ12qGkqD4/euH0zHsnq/VQm6QmINfWpRc3NZnvYhJh2hWr5ioe7FhS2+lHb/3xjXWkHIBtrCFJqSb186snrVGSkHwcsbCL/sEpNPL8rc1E2NiVP/8YCPPPZp+xEQMApg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 20.208.138.155) smtp.rcpttodomain=antheas.dev smtp.mailfrom=cern.ch;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=cern.ch;
 dkim=pass (signature was verified) header.d=cern.ch; arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9xBHYiUpyPfWypaYhNwrP/EfRFo0Yr+PL7yYeKnYUhI=;
 b=Hm2pVEFqgYcd5wyLaXVH4wtq6FkDV3G0EEz5TuCF/fpkMngbvA8IsDMJyKrsqgE+Eg4jXi2vVIot5goMizIF3aRZmChmu9rHdg7VGxEQod4W3coEpZ+x+Cd9OYqF3vW1cvK9yDB2A6dq6YvwmoxGpo89KSDJAcUqnREYzQB973A=
Received: from PAWP194CA0008.EURP194.PROD.OUTLOOK.COM (2603:10a6:102:4c5::31)
 by ZR4P278MB1852.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:b4::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 22:53:07 +0000
Received: from ZR1PEPF0000E6B9.eurprd07.prod.outlook.com
 (2603:10a6:102:4c5:cafe::15) by PAWP194CA0008.outlook.office365.com
 (2603:10a6:102:4c5::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 22:53:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.208.138.155) smtp.mailfrom=cern.ch; dkim=pass (signature was verified)
 header.d=cern.ch;dmarc=pass action=none header.from=cern.ch;
Received-SPF: Pass (protection.outlook.com: domain of cern.ch designates
 20.208.138.155 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.208.138.155; helo=mx3.crn.activeguard.cloud; pr=C
Received: from mx3.crn.activeguard.cloud (20.208.138.155) by
 ZR1PEPF0000E6B9.mail.protection.outlook.com (10.167.241.72) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7
 via Frontend Transport; Mon, 28 Dec 2026 22:53:06 +0000
Authentication-Results-Original: auth.opendkim.xorlab.com;	dkim=pass (1024-bit
 key; unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256
 header.s=selector1 header.b=Hm2pVEFq
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012048.outbound.protection.outlook.com [40.93.85.48])
	by mx3.crn.activeguard.cloud (Postfix) with ESMTPS id 921C382BF3;
	Mon, 28 Dec 2026 23:53:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9xBHYiUpyPfWypaYhNwrP/EfRFo0Yr+PL7yYeKnYUhI=;
 b=Hm2pVEFqgYcd5wyLaXVH4wtq6FkDV3G0EEz5TuCF/fpkMngbvA8IsDMJyKrsqgE+Eg4jXi2vVIot5goMizIF3aRZmChmu9rHdg7VGxEQod4W3coEpZ+x+Cd9OYqF3vW1cvK9yDB2A6dq6YvwmoxGpo89KSDJAcUqnREYzQB973A=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=cern.ch;
Received: from GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:22::8) by
 ZR1P278MB2200.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:be::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 22:53:04 +0000
Received: from GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM
 ([fe80::29de:97bf:5b0:49f8]) by GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM
 ([fe80::29de:97bf:5b0:49f8%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 22:53:03 +0000
From: Maxim Storetvedt <mstoretv@cern.ch>
To: andersson@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: lkml@antheas.dev,
	marcus@nazgul.ch,
	marijn.suijten@somainline.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	abel.vesa@oss.qualcomm.com,
	johan@kernel.org,
	konradybcio@kernel.org,
	kirill@korins.ky
Subject: [PATCH v10 0/2] Add initial DTS for Samsung Galaxy Book4 Edge
Date: Mon, 28 Dec 2026 23:52:49 +0100
Message-ID: <20261228225255.16660-1-mstoretv@cern.ch>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS6P279CA0027.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:33::12) To GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:710:22::8)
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
	GVAP278MB0007:EE_|ZR1P278MB2200:EE_|ZR1PEPF0000E6B9:EE_|ZR4P278MB1852:EE_
X-MS-Office365-Filtering-Correlation-Id: a3964b2d-61d2-45a4-d614-08df65355684
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|786006|261223233116899003|376014|7416014|23010399003|366016|19092799006|1800799024|18002099003|10067099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 7oLceI2FoxqcCQsifzOuyJtc2DEeaFJ2FGNDKPF0Zi2d95DEN+YOGAwjr0ocKYx1Awau/8wcrVlFefYtKQbaBbRhf/R6LP/4WmpmJiovtm0TYnfwvoOH9i/35+dQYvnw+Ti8EQCKBAlHSxpLl4m3Z8Gf0kb/GWqrCiK8zIGApDq0pCQpyoh4I2q2lo/n+vRbUZ1JZOdYbrZ/U8F2gWCPPi+/TIlHJWQzfCeSqjIXCqUYSuzMtOGjbcIxJ390cejSyKh8xllDCoRR0Ypn0GKnTLHLW8MjzIqWEwpnpyYXZZvuXsKuxrQkXFJtcanTqzL2Un6hodENaqg60ya9qqP4IximAGXsgb2g6RsOJM7EWKbZRMVR/a+uAZsfKRzHOYQQs6BCLiq/ul/PHbHzkt2NSyC/WVPzUwZWXMRrTCMblFuRGrsiIOe1wGuSwzuxwYuLuaduzDc42FgJUIF9s+ZQ9POF3zSZ4R4GsUm7hEn/Uqm+/oz0tvfMuq5SqNCEB2I2Qv/fu/QdcYw27EK/5cCXqsrJbCak82rpuSrxdKF0y/slIrZgap57D4n+0IkP76OugadrFaFX7rWWlPRsN7UtgnIzaDqXHtV6vxV0as3Rlnw/kGwoYtCxQEgupONGSZnm
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(261223233116899003)(376014)(7416014)(23010399003)(366016)(19092799006)(1800799024)(18002099003)(10067099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 InzstVBPEBIXIx9rbQHNymnNLbTZe1A5jleyIjzZ6RKyGx/j/xFU3Avt78RkJjKy7hiI3mQz6B0M5vBJGqgI/U4iZMrG8SBFfCF591xP07htdSTiw1mpdCx2RDSyxNeeiwN6kzfHVnVbuFXZuGQh8OT3FRVlhA1e0ZtpIXQ3xqK/1Lf/8Va7YyHIGTkofnptaEvqOj3BKXS2VFLaggRWZEx2rzQBX6emxpW1JWzuDJDLZPHm5yJj4N0O66EkzRutD0O1MhN3+CBPyTpinW/JKm7QvCJ+syFY6z60pYYVaTjEQjwA6ekWkD83lR97FY0H5HUKMIge6O6xPQjz/IsBpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB2200
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 ZR1PEPF0000E6B9.eurprd07.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	76aaf313-1465-4626-cd77-08df653554a7
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|376014|7416014|35042699022|82310400026|1800799024|36860700016|30052699003|19092799006|786006|14060799003|11063799006|56012099006|13003099007|18002099003|261021121427099003|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261026121527099003|261022075727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	MZR8vpxFrqRMs9wiaqkSKluYw5xw6TF/0wUM2AEUGX4nrgh+aUS+J0Zk7i9hhlpMOleoLm7OdA6+Pox8F12plYwVtDzvrIfxHFEyvbOmRh2t7OLjDC29oZnJ1RInHTdUVMreRYW8Sy8h9jf5Xd8g6Cuwo1PXDYwASndQ4N1IZXhXUIu81CINKJHeZtSsVv3uZM704RW8pkC4jBsE7EvgJWX9wiBUbMjpN11xarts4KuvSTFHMJDa7FEOzeweQZVnzYHkMGdeCvJDIpnUbgSGVl3gX/ubybvig91/BIdAPcoiOrisjMxCpiAgz79rTyynEwPg3QZeR4TN4P3Rd48Wfm0w9HQ+hC9Zj1uWUkVR24xqHw/sxHnAFwOcC8rgJHxGS6aoU3JnMBzbvsyRr7zda3ZEH92E7zRkg5vtIiTMZQa9sbBXXbR3zntwi4hSKeHsZhZW78A3lcYNPllgZ4LGgTyt5mqLIFHcjbr0ByCs/YaI8T+0LG3QpeU5F0GzLQqMawmjMUsQhqsg4Y/FXQSPqckpc6JA4RFxLGxXOpbxHWFz+ipjmTiaCwCzmtbi47P/vViWmJP6YmC+RrW05SX6UxwY/DIRXptknUGCPbkR/9kl0L19Whf43c7ICj0vk+pidNYsVdLAr66ayOBwjG+/tizqycPGM73lZ9KNiFNo1Hg=
X-Forefront-Antispam-Report:
	CIP:20.208.138.155;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:mx3.crn.activeguard.cloud;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(7416014)(35042699022)(82310400026)(1800799024)(36860700016)(30052699003)(19092799006)(786006)(14060799003)(11063799006)(56012099006)(13003099007)(18002099003)(261021121427099003)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261022075727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Rs3OcRYTUxUQAToRJRHwsoiz1jWTSaCcOSOECH/qRTtCcs7Lk5+pHECl6V/8qkx58s223WfjZEXMcnSUc3CWiVeSTOZGEeUMqBbAkX9FELU1wgZyp3XZw/KEePx8HDNES42n72S6urkoFQrGTtVEeEHwMuR/RWQlyWJ8jFGiW37lM3UgWDO/CKgMLOGErd5vRjJewbuaJErvHHYAzNGB2A7+rcg5q3/ZyrRF95BGaGQiKcHpNR5tAtpjT41SY8ZKVsqZZz+vgZ2994nTLJ6WPrMCOmDdgWNtu1Z38Z6c2n1wIB6XzCRDH91kLqbNXgcybToxsDDyHy61DXVPVEj3mQvN8WzpDXtQ66Q/nhuSPo6gjGeZIX4yRQl9Mm0HqCkkGAk6v0aXskTIH7GjFGfRvASDqPpCAd6mlWzs3WzHOlb9t19tovsDh66sxJAyKIVT
X-OriginatorOrg: cern.ch
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:53:06.8688
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a3964b2d-61d2-45a4-d614-08df65355684
X-MS-Exchange-CrossTenant-Id: c80d3499-4a40-4a8c-986e-abce017d6b19
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=c80d3499-4a40-4a8c-986e-abce017d6b19;Ip=[20.208.138.155];Helo=[mx3.crn.activeguard.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B9.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR4P278MB1852

This patch introduces devicetrees to support the hamoa Samsung Galaxy Book4
Edge, and includes the X1E80100 14-inch SKU and X1E84100 16-inch SKU.

It continues the earlier patch series started by Marcus Glocker, and the
previously submitted v9 [1].

Supported:
- Keyboard
- Touchpad
- USB C (as init by firmware only)
- USB A (on 16 inch)
- Display
- HDMI
- WiFi
- Bluetooth
- ADSP / CDSP
- GPU
- UFS
- Suspend
- Touchscreen

Other features (such as camera) are also confirmed working,
but for now need patches/changes out of scope for this submission.

Changed from v9:
- Remove merged patches
- Document the two missing Samsung 14/16inch atna panels
- Fix sashiko / required property warnings

Changed from v8:
- Move USB-A related nodes to 16inch dts
- Remove speaker nodes carried over from initial dts/dtsi
- Add updated dt-bindings changelog and re-review request

Changed from v7:
- Fix sashiko warnings
- Add touchscreen
- Add proper tags

Changed from v6:
- Updated to match current linux-next
- Use 14 inch SKU as base for the dtsi

Changed from v5:
- Reworked DTS/DTSI for both 14- & 16-inch SKUs
- Added Galaxy Book4 Edge to QSEECOM
- Removed UFS node from the patch

Changed from v4:
* Fix previously missed commits:
- Improved commit messages.
- Added missing clock line for ufs.
- Removed invalid microamp lines for ufs.

Changed from v3:
- Improved commit messages.
- Added missing clock line for ufs.
- Removed invalid microamp lines for ufs.

Changed from v2:
- Squash Makefile patch to new DTS file patch.

Changed from v1:
- Provide the patch in the expected format.
- Added missing bindings.
- Removed sound node.
- Changed regulator syntax to be consistent.
- Changed touchscreen node comment, and removed false pin definition.
- Rename ufshc@ to ufs@.

[1] https://lore.kernel.org/all/20261122184337.6551-1-mstoretv@cern.ch/

Maxim Storetvedt (2):
  dt-bindings: display: panel: samsung,atna33xc20: Document ATNA40CU07
    and ATNA60CL07
  arm64: dts: qcom: Add hamoa Samsung Galaxy Book4 Edge devicetrees

 .../display/panel/samsung,atna33xc20.yaml     |    4 +
 arch/arm64/boot/dts/qcom/Makefile             |    4 +
 .../qcom/x1-samsung-galaxy-book4-edge.dtsi    | 1380 +++++++++++++++++
 .../x1e80100-samsung-galaxy-book4-edge-14.dts |   28 +
 .../x1e84100-samsung-galaxy-book4-edge-16.dts |   82 +
 5 files changed, 1498 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi
 create mode 100644 arch/arm64/boot/dts/qcom/x1e80100-samsung-galaxy-book4-edge-14.dts
 create mode 100644 arch/arm64/boot/dts/qcom/x1e84100-samsung-galaxy-book4-edge-16.dts


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

