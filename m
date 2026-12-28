Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798498393;
	b=DzGBeE4p9Ih+DZP+w+Ed2BJcdxI/5yR/G/AD/apPrMCqMrd0hqkvueyEhCsUh+H2nhJI
	 KwD3bXTL+agPbcjo3wuapXK69q9iuiVPEc9/nAk08fI/B5e+RoaSpIxKR5z/9hVbkw/qF
	 HZ3e9hCHCXGZzwDSB7rjwPiJJJ4X1+RwXRLuo3ybtXM+Bw4p0DNK+fQeJMeKKrWE5aSGW
	 YlwCPaFXr7lcN4O/J0tgLffJmV04jyXajH+ocJWs8u/Iiu59Juky8eApMsaXA8IWqevd+
	 YwgrfuwacuizgW7u9MkdWB7Z51++LHOdq4MmRDI4axjWFxYfRMjG7zkcQKY9JNysLbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498393;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 Authentication-Results-Original:Received:DKIM-Signature:
	 Authentication-Results-Original:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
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
	bh=SwkUQrYjtkuboBS9kdVYjibQ4y24KzADI+d60S5tf1E=;
	b=RVfxFh+Hr6KKjDJN7EMaD8JEeDdwZwCc/2qSOAQuL2z8SvpjJY7O/kncKUjdaxNFLUDh
	 qM8vlBig3oUw1+4TAon9ZpzChbNvUJ1hmm613bVNGa2TofSGWkbhmPUbvpa0tkq0+sWDO
	 BJHXouHJ2CcMelvwwq4tPpy/CN0guYY541MPojtaX008hSPIG4TiCppWOUwOdd/uY6Nlf
	 8dj8ikhEhO0fBEtSST8x79lJNZ/1GBwqex3FblLvEhkj69fKqTcDAw5omjvgLQzY8pb36
	 J/fssaE3Us7cBqwt+xJgklqeqbcouaXaG/uOszSKFFBPZKoV9FmBeEtV9QQSt2CY6MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cern.ch;
	spf=pass smtp.mailfrom=cern.ch;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=W4+8BIXy;
	dkim=pass header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=W4+8BIXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.188.102
Received: from GVAP278CU002.outbound.protection.outlook.com (mail-switzerlandwestazon11020102.outbound.protection.outlook.com [52.101.188.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8159E606A685;
	Mon, 28 Dec 2026 22:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8159E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cern.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cern.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=W4+8BIXy;
	dkim=pass (1024-bit key) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256 header.s=selector1 header.b=W4+8BIXy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vcgy06+xUlkoRwgKauUqnetXCypo5WEv7tvaVxOQPYuoR+asJbBSeOT9oqv6nr1EyVilVVzXHFLlMU+Ji3DzSpM49Oc0P1XEeC1TKm6BprVF4Nmn4z2IGqvXWpc2GXXdgJj5jVbZpjhqGHOZoD7ruDJFJpmPvFO+bsObZfy7MlQzW0MZbNQ5kq/NtDVfjQzPrn8lRPTw+d4k4JXnQ6G3gRP6WBPWmzUWekrfPfKvzjMLaf/AOfiWSsB7G2qE3zKja5xOv6hrbHLJfsbQZ1FK6JeYERp3Tu980eOiy23d7IafyGMUzsEEN2OTcvn1BV524DGYCGOpx9uXeu47ihATrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwkUQrYjtkuboBS9kdVYjibQ4y24KzADI+d60S5tf1E=;
 b=QJ2WDp39kpJTaxTN0t6ZKo5FdjlpcJ4rERw9O3UeMAxW1S90HcgUfYtOost4K0UBFD+UF9hTCiyD47wJyDlHV2sHr08/DLImqIk9/pK6cgwdh/SkQy4a2yqUiLmExnLzmKMCiS+rU4zYoFl2IKZooa/f/AwkFGInCFH8gjDVBgpE2C48O2Ql4AlqIUmNibCQytBjE1v8Wzn4TWeoqOIKMQx8nGq3veK/9wcHsE6dUfB4UzCpjcs9dt7i9HRlccgNw6cLpCVLzUwHFpp1jm8S6YHyaKcRGT2Fv1B719VacqbaZpCXb8UsGDTJ9ETYR8Kle5IpO6Jwu+Eebej0SRWnMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 51.107.2.244) smtp.rcpttodomain=antheas.dev smtp.mailfrom=cern.ch; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=cern.ch; dkim=pass
 (signature was verified) header.d=cern.ch; arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwkUQrYjtkuboBS9kdVYjibQ4y24KzADI+d60S5tf1E=;
 b=W4+8BIXy1d4NJXyuXSnPNRdL4pNMY/OCD5wpbzFv2XW6KOdWD4pKUafuAg6vFuDnq20/sctmeABH/EHtHBxd3ggg34S3bmyxb/OY7+I9q0AuOwXfliOLCYUJHArR/pijWE5Zb0FAG6MtLvFEZgVL8ICOBTw9AJ+bCwmF0XD6+NA=
Received: from AM0PR10CA0049.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:150::29)
 by GV0P278MB1048.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:4f::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 22:53:08 +0000
Received: from AM1PEPF000C1AD7.eurprd02.prod.outlook.com
 (2603:10a6:20b:150:cafe::49) by AM0PR10CA0049.outlook.office365.com
 (2603:10a6:20b:150::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 22:53:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 51.107.2.244) smtp.mailfrom=cern.ch; dkim=pass (signature was verified)
 header.d=cern.ch;dmarc=pass action=none header.from=cern.ch;
Received-SPF: Pass (protection.outlook.com: domain of cern.ch designates
 51.107.2.244 as permitted sender) receiver=protection.outlook.com;
 client-ip=51.107.2.244; helo=mx2.crn.activeguard.cloud; pr=C
Received: from mx2.crn.activeguard.cloud (51.107.2.244) by
 AM1PEPF000C1AD7.mail.protection.outlook.com (10.167.242.102) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.779.7
 via Frontend Transport; Mon, 28 Dec 2026 22:53:07 +0000
Authentication-Results-Original: auth.opendkim.xorlab.com;	dkim=pass (1024-bit
 key; unprotected) header.d=cern.ch header.i=@cern.ch header.a=rsa-sha256
 header.s=selector1 header.b=W4+8BIXy
Received: from ZR1P278CU001.outbound.protection.outlook.com (mail-switzerlandnorthazlp17012050.outbound.protection.outlook.com [40.93.85.50])
	by mx2.crn.activeguard.cloud (Postfix) with ESMTPS id 4480A7E102;
	Mon, 28 Dec 2026 23:53:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cern.ch; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwkUQrYjtkuboBS9kdVYjibQ4y24KzADI+d60S5tf1E=;
 b=W4+8BIXy1d4NJXyuXSnPNRdL4pNMY/OCD5wpbzFv2XW6KOdWD4pKUafuAg6vFuDnq20/sctmeABH/EHtHBxd3ggg34S3bmyxb/OY7+I9q0AuOwXfliOLCYUJHArR/pijWE5Zb0FAG6MtLvFEZgVL8ICOBTw9AJ+bCwmF0XD6+NA=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=cern.ch;
Received: from GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM (2603:10a6:710:22::8) by
 ZR1P278MB2200.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:be::13) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.14; Mon, 28 Dec 2026 22:53:05 +0000
Received: from GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM
 ([fe80::29de:97bf:5b0:49f8]) by GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM
 ([fe80::29de:97bf:5b0:49f8%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 22:53:05 +0000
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
Subject: [PATCH v10 1/2] dt-bindings: display: panel: samsung,atna33xc20: Document ATNA40CU07 and ATNA60CL07
Date: Mon, 28 Dec 2026 23:52:50 +0100
Message-ID: <20261228225255.16660-2-mstoretv@cern.ch>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228225255.16660-1-mstoretv@cern.ch>
References: <20261228225255.16660-1-mstoretv@cern.ch>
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
	GVAP278MB0007:EE_|ZR1P278MB2200:EE_|AM1PEPF000C1AD7:EE_|GV0P278MB1048:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ce5dcf1-7c00-43d5-b08b-08df6535571c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|786006|261223233116899003|376014|7416014|23010399003|366016|19092799006|1800799024|22082099003|18002099003|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original:
 eVSlCWR64nBNZpv9aeaycnwVUbK/iVQ+hdsrAx2ihq9NSigxfYycGJqCRi1SpbeHCJT9zLJLTfIaXJ14jgRlwkD0qtxfRhJLioapftrL/Ic0VRanDLBZ1pxB7UIGDFoz0qz+LNg0P/6m/YFoCy6EZoeyjLyixxoaeKrNoKG4cd0CzG5XyLidjftNJs9NaHCjSmi6pQcO1V2/P0uKSsfWwHnNFTsOVFQFS7E9wUZf8ar4jz5IaWQkrgmij5AMvQDwzpBSlWNeHtJwvHAwQqdpCY2DVLSQtigGs8OBqpEicY7Wol4ANdPZMWk5syMJRDrnF7h7TFxPg8HCu3p/x6+Xmve9ZAwTn991+b9Na6vXGKel1liUeQ1+YlC+aqdykrdgOYqzY8kXRw4lrT7RTcj0MKseF6GsN8vOY+lAmmp/RyOoGRjPfhkqh9lW2GFgSbx0kezQeG3rgJ784XDuL37UjGhBGciHB3y9LCBd1guJc9r5D6YhYNaJ0FsQZxSqqHEoJIKm1/5NuoMN1mxDBr76jn25UHfJ+Sj76qncc7dDlhM+1WrmmUpRfoHx84LpjtKBpfReLhExAnvUEG8CtkWV86LRi4XgTVvm479n2c376gGdiPxzqMDRzvsHCcXMF/nC9M0sRgEo202Hb7wy+n5TYChX0E/iVXe+aO68de7LB7Y=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:GVAP278MB0007.CHEP278.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(261223233116899003)(376014)(7416014)(23010399003)(366016)(19092799006)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-Exchange-RoutingPolicyChecked:
 HJv/0VohvbvE12kd5GTrfSMvlDSV5y/syP+/TR5a8Sqged3IERw9b2pGgbBA8Xn/OL6kl3nSBDq6pJ2WTJCFgL7ahZnK1SCGZ6jpPp3iLpxhVq72wEBUf+CDp4ukIzDoTM6OXNoa1LTQIlaVqIkfPuk3cDpJ1nlejta/ycHGCZjsFWRwFmTI4yIswdLxhRzpvpBv41UDPjOwF6oKwMt1kP4mwnL06cWOPQT7CECieAPwrIcsz9zLsqtVYgMX9zE60lfLr1CIbFFNf3qMrVWzglgSbc1GUPcvr2kdfURkdKCkg0p88aiDhn0fFjoYyMjokmAWynA/yuiszFA/D2kGAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB2200
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	7704414e-15be-4e32-5b4b-08df65355587
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|376014|7416014|35042699022|82310400026|1800799024|36860700016|30052699003|19092799006|786006|14060799003|11063799006|56012099006|18002099003|22082099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	rAGPZOu3MqyecUSZgp5rDHNGrimp9+2UyNQx1TeP6JBfOltBB15A5Hjl9daR1mHHajosmlxPViRaMlsKtrt9gE6jTHYmkdzVUD5KRs87gJL9MVPgkKWwmjCKildfRM9ybEGg4m05SlC4IW+vQUUhPVp8QybXfSdae7QoaYpcwnmMcfd7+UsYfFYVCQdIGK/pQvj8Ioh6YfzriE5CQ4wOvfjHPlBE7IrnDagzYWjzM5uql0MeT69v1vjo/OyuFHSL5I8RLhMbBt+zQk2RuwsvDiyPDoxT2KrGw7Wx3VsqygJ2js3pVuIIe8SGyfp/6f2acGbBBYfy9hfWuqSO1MKV1nnKaZq7nJNdwuPXbqAopSXwlnGNEjynxDZmOeyzt9PKGdBF2gA4hRDbxIBA5nJiwJDOkxzoL/aLWay6gsNmGv//aBRGCxdiB2GeaJjABt8UyFqzRhj1ryvz0veMnmsvt9ZUZUpVS8DfvtbMKJN9Tlo0ol7UXq51jsAZWuqAZPIszF2jdrXr72xmOsv6gv4XZu59YkwRrTqP1E4DgwP6eJ5ywopccoyyqa5Xt9SaOngqr8Q6w6RPilKmxCkAqnXX+VkGE9y1gupeESGVKVRD9K4IJZ4uebAIHyBphZ5k5zDY220fHkxe1ybkX51z1PqQd/J98aBQulvykNIuJJI7Kz/Qv0PSPnyT3+kLg4UOBlyx168xUmOdM3rJUPk6cIcepQ==
X-Forefront-Antispam-Report:
	CIP:51.107.2.244;CTRY:CH;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:mx2.crn.activeguard.cloud;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(376014)(7416014)(35042699022)(82310400026)(1800799024)(36860700016)(30052699003)(19092799006)(786006)(14060799003)(11063799006)(56012099006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	VDaPlCiXBYbaYEH5lDfAHu8vd0L6xIPrUr3DflFcQD3WGTWQ/VN9f/fV6cJ8XtysjdQEh0a64EPhLuxcV85szOSln8wTErXp2iqCRTD63h1otYwimZRGm/1/GarVsugMQ+69HqYZr86MwXqnWptblPfHGjekNT4wytVtKbVNrF5S1zSPI+OhqAHg/WHVyKdMF99MD4jm8e5LUWYHmzCfYXTB1D/84i+GVCTsTjUXzwYeMnKKaBExPH+80GH7r2IPwXu7nymXoFCY0rVasIAekoVu8ztij7Y2fTfFJWlSkEoTisfsNauBBFAdT/goOrsLEPtoAm6TAqa3J0qKhhc+Wnw3QeWveByk+TFxJbIuttA0XPOVVR49lWGqSJ39rriptzuCAVH3l89OLZojXmz+CgDmNg9tU+jdf1v5jfw4izqhDBWdg5CA8+5hFuHHcMqJ
X-OriginatorOrg: cern.ch
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 22:53:07.8206
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ce5dcf1-7c00-43d5-b08b-08df6535571c
X-MS-Exchange-CrossTenant-Id: c80d3499-4a40-4a8c-986e-abce017d6b19
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=c80d3499-4a40-4a8c-986e-abce017d6b19;Ip=[51.107.2.244];Helo=[mx2.crn.activeguard.cloud]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD7.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV0P278MB1048

Panels are 2880x1800p eDP panels used by the 14inch Samsung Galaxy
Book4 Edge (ATNA40CU07) and the 16inch Samsung Galaxy Book4 Edge (ATNA60CL07)

Signed-off-by: Maxim Storetvedt <mstoretv@cern.ch>
---
 .../devicetree/bindings/display/panel/samsung,atna33xc20.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
index 27536eeae..506b07bd3 100644
--- a/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
+++ b/Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml
@@ -24,6 +24,8 @@ properties:
               # Samsung 14" FHD+ (1920x1200 pixels) eDP AMOLED panel
               - samsung,atna40ct06
               # Samsung 14" WQXGA+ (2880x1800 pixels) eDP AMOLED panel
+              - samsung,atna40cu07
+              # Samsung 14" WQXGA+ (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna40cu11
               # Samsung 14" WQXGA+ (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna40hq08
@@ -36,6 +38,8 @@ properties:
               # Samsung 15.6" 3K (2880x1620 pixels) eDP AMOLED panel
               - samsung,atna56ac03
               # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
+              - samsung,atna60cl07
+              # Samsung 16.0" 3K (2880x1800 pixels) eDP AMOLED panel
               - samsung,atna60cl08
           - const: samsung,atna33xc20
 
-- 
2.43.0

