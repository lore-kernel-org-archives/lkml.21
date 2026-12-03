Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796274559;
	b=z+GtiS0HyCfAXiDOijoBYQxfXlp8u2VVSjvlIUy+SeshJ6GRYSIDy8ROoTgZr5Bl3dL4
	 yEFYsZrl5XPs4nmrp5tf+mXmSK+Xz8RnducU/A6iVVoa9+S46Ll/NVWV2T6KcMeyuJ4dM
	 ylesaqYdl1cU5CVGfXza20G5qAYBVug20Ae4C6w0fhMt+Hi6nGHzHNkvX78eTyw2OC0zd
	 c9Bm4fKTl4MdNwZ1bTx47jimBXzytPxcFZitnpyT975vPVtSG/iTVrtCDvSMkXBPiZhuZ
	 I+tAo0aRlvWX1aGFnYuP6iWHu0zVceQKtg3lpTaeBbA4K3Y9CqKetjQulDyXq06lRRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796274559;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qgsZwmIcgM0LqRNoAzjWQKPOU6NodTUvilcyTHd4b0M=;
	b=2QwGVJ22DtwhKZaSO2VuoIFLv4TJPXjsdm6PhQi+wUIOhJHcNENyIEhdEadqp93rQ5HP
	 NKyGejM1/dnPGH8D7S6qIBJMQUWNf/YlfcIPKEeKT2EwPRn4980JnBtScsdfnyXT6dgzr
	 ugadKYF0W/0nY9eUEsoJkCPmnx9w2xU1SPYCw2XZOOUCpfBqdINtCz4EBtnkkNd6m63QT
	 RWTJ1RND+MzIs+Y2Akld6XIq8+wI4mftVqVrNd1TvZNS3fCSl6t0j8EeQ2nFEpdRh5TSX
	 WLn6RT3SSv0CBSlnnHwTLKmvHDNNMWx4kuqlydFLhAfetyEIRdZwnwUq5F8LV6fHRpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=dOmsHA9R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A837F606A682;
	Thu,  3 Dec 2026 05:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A837F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=dOmsHA9R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UtlxLk0K0R5/V49x7dHlNYoOj1YkXfgH3NFziR96NMgVrGcuvAPco4FbrL7qUVEDXoJswleC5JWtHPdzdA/Z+ypGxCTDPfr+TE1o1VsWfnjud7odpKQDb+eJaBixrQaf5QyKR5eO6vzZqPjrdyN4CQEC5A1J8t/2YOMAu5gUybqBn4Zkjacw0PT1lu6bBM59YtMDqeX/uGzcwwn89Cp2b8SKzMCyIGZsDO8E+BCOsN1a5G8U8qEosM0EXLhZUg7uffo9Dl3gpTAW9CSyKwvyDlUb4uk8rTeQ/sxd0KGbmVf0M21QCCfzO6z2EucO3lGxm8TodyLNyUbapnqBRHmhfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qgsZwmIcgM0LqRNoAzjWQKPOU6NodTUvilcyTHd4b0M=;
 b=AHezN5AyBXrUgjRlj+2C3UaQm6vvGLyw/O4DRbixYEucBJgiTXi046XLasAnvfQegAXBhmJVQY2JZtTc6Hb0V8u7YiwcCJHxZQnGgo/I7FzRaGw3TCKyMF9QwK/ME/3oZQiLKVykg8heg9on42soteVDlgxdr4pq8yUQ7FPWMzpSajJ2mtsDS0S2fj8hp2qNVCUp7qgLRrHTKsmPIt0XG7rGAGImGxkvvieYhHMhJukXYLQTAAGjJlLfku8ulZeXjdDOJpsITqInXklxeH/Y8s5IXcoUy573r51QutZFH90ZorTN8dQgy6PWMcswl1rII5dqooxbkITqLI10lBmVoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qgsZwmIcgM0LqRNoAzjWQKPOU6NodTUvilcyTHd4b0M=;
 b=dOmsHA9RLcycfNDA9TMwE3Wmg320mWGCa+NnjMIcPfnuJcNY0RQ2rYgT9464TsrPDJle1Vjt7gSiOKbxMQOp/UglsMidQyUtXLrMoCkjKQ1K0KnrgZWqfpsKLEOPsy7WvDfncWkwiRqiAZFN9PQzyNRcQHHqXieheLy6P6n52pISiDtOUPJd2dspQKxgvAwMq0NuiepgubbKUWWLL5mjcvlQ0j+sI9RpwK2GiFfK7n/f8z37hb6kvhkRgLQrcuIEuKr6ZvN+ZQsfaN8XSx4sBw4o/a4e0BoZuiQWtPD26vz2JSxE7hZPMqBAaL4ZuKmSO6jrZmJCa+cUjPgQ3Dm8SA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com (2603:10b6:a03:432::18)
 by IA3PR03MB7620.namprd03.prod.outlook.com (2603:10b6:208:50d::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 05:09:13 +0000
Received: from SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775]) by SJ0PR03MB6964.namprd03.prod.outlook.com
 ([fe80::b965:bfa8:58fb:e775%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 05:09:13 +0000
From: muhammad.nazim.amirul.nazle.asmade@altera.com
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Dinh Nguyen <dinguyen@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 1/2] dt-bindings: net: altr,socfpga-stmmac: Add altr,socfpga-stmmac-agilex5-tsn compatible
Date: Wed,  2 Dec 2026 21:08:59 -0800
Message-ID: <20261203050900.32211-2-muhammad.nazim.amirul.nazle.asmade@altera.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
References: <20261203050900.32211-1-muhammad.nazim.amirul.nazle.asmade@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR16CA0002.namprd16.prod.outlook.com
 (2603:10b6:a03:1a0::20) To SJ0PR03MB6964.namprd03.prod.outlook.com
 (2603:10b6:a03:432::18)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6964:EE_|IA3PR03MB7620:EE_
X-MS-Office365-Filtering-Correlation-Id: 99ec576b-d026-40be-4787-08df50fb9253
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|55112099003|56012099006|261022105027099003|11063799006|10067099003|261026140227099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	Dl97XuvcnK0gdGPioQeYi7SJy+WaRv6BpClXYmtiwcdaO2bIOl9WEfz7Er/ARLhkRwjRsT2eJrlcGhPtU6rNNeD1tRwTeBjxjRIq771pE8LSGTepQAjfHGE0sVO8NYNm96mDuVv3qYYXXLaXn+Nz0zCGKjaJZyrJ85FpxZTGi65d3WwwOI5rG/TDz0wN4pRTeH3nBkkJtj9z5suIx9pTr/G7jJU48LiHxxgdvcJNi0ZRBlXDkq7/Tz1IGI8tzNnYoafQjYa3GzDYGdFGMZVoXNXqvr6cHGJru8FICmPqveOI9zpeQV9YW8t9TlXNmr/uUwi7kAKeAXnyFpgVVoHNbE774ifaf1m13FJ0WwhSik41h+0dQyxQcrToPLjrhpEvBV3jneOHuWz8dP+w5YpWWDV16mbZY+4+IkLwZuxlaF3f8YYoYnsKdl6qCtDjdXAC2y6dujlhUBXXDt0mV3aE481qF3NOedQxGD/UkE6gJxNHMpGl90zuh7vOrli+7dR436qaKfYRE1amNgdz0VsuyJCzZdbt/Jc2Flh759yWrupcy/cCPlN+3kvWUwFcympqAlkdIUtuGeJ12dtLrgsSBqWBlcq2DieZNzh730hFAwEBpzwdGivcHg1T+RKh/Un/Tq8KtCC/T8WLs4WJaP1F1jawMTBs4sWXOV08jNbmV6A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB6964.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(55112099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ca80HXda3KMKm/FB7X8mzXHOZJA3aRccmXHxTSP6/HkzQctaPgwMynybmPaA?=
 =?us-ascii?Q?Fma4rexToFWcpsPnk9g9qR+IOjWbBwVcntsADOq+7kTd6u3w1WPDhwDoBlgB?=
 =?us-ascii?Q?q3CaDHW6Fbv2p5UkKVgbR27gUwXyeHQHc+V+Yrfi5cQSVMy82OXl92RnaU+0?=
 =?us-ascii?Q?cjfRh5rQO1nCZpZ5FsMWjEcpJahH/GAr7G8EiDXgXCFvYUXgRdKHG0PKZO1I?=
 =?us-ascii?Q?elvNVSErw8PXMHEPX8GMgx1GKJQZ0GpYsECZ6oif1dzWSgNLoEW6ZFiXdk/o?=
 =?us-ascii?Q?B8xRJsZ8e4JpvdJQlgHzttFwsLK4ooX54nNbvHWEP8GxNtQRDngf5Wp+jM8R?=
 =?us-ascii?Q?anV0+KLX8tG8ipxChQlmGX4M+YZ3whUUQd17SBNpZY+By86jSL8x9I3t0uXB?=
 =?us-ascii?Q?gPJ10Y/ph8e57zMoLtcgwAYI4THbeypzIjIxouJL66hty9ivL+9uSmxYocmv?=
 =?us-ascii?Q?R9mpGlhWdrSlL3344DLVAvA0x41uxB24A6eJnb2vxsKk8wQr0rYJ7AQt2lec?=
 =?us-ascii?Q?7RrEPNwVMglS5KR/f/kpzo9lsYPGNDMyXRm/3F4ELCg6MDiiYZw348XUj8cj?=
 =?us-ascii?Q?4+cRlmT5faD01j3s6YnCseYsNo60KurFXZgB4T9jSToKERFOuEouhjNDpciu?=
 =?us-ascii?Q?zstMLcPcj5HfhYcCvDqtil9mHk3lHqbepMNSY+qjia9G4slKGwccBtzF/xDB?=
 =?us-ascii?Q?DIKp+5b3XADNYSrnZbgVt7sBAr4+6vrIXKDgyAJJihhH4JbwfSUFVXjAy9t7?=
 =?us-ascii?Q?WnnMziht4hVO4fov4u4HG5dpG/1AAzgXUHL7VljsMpgfNcKQsFrBMHelGbxu?=
 =?us-ascii?Q?JnhRFNkCELBL3w9D8bTd1pN4Tt/b+wKPnbM6iprtnb73l3F6ru2tIVWp0nnM?=
 =?us-ascii?Q?JKICqkWUNjerFCP+loO6Icmf+2skOtPlJRLM3wbi7NI68mHjM+ZhgAPQo5dA?=
 =?us-ascii?Q?sBXlZXTf/0zEgbw9/2EFORDPx4+MNkAKjGmpB1V9Jvo0T4MJMjC8VWe7rhSw?=
 =?us-ascii?Q?b2w26o+ESnJcz0WlinPT3z+iY7FCdjUyyqGnCUeUNvzWJMGMuXuVdnSufEX0?=
 =?us-ascii?Q?gimL7oggIgG4On5L4V/XcpsvavWeEQxJepsszZtxNODo1Sl68FgxVM2pgs8Z?=
 =?us-ascii?Q?5KTu1DX10SdIpwUgLEy+0RmedxmJcY44M1qoZCvd3CVInrgcv23R8jG1dU2Q?=
 =?us-ascii?Q?tLu67JNmm2USteYkgrfW+c1knbLhJDNuGMH9BDOuDh2Te+LXMNVafJbJhc+f?=
 =?us-ascii?Q?8GvktAsvNvr+vdAJj14z/WeCG198R0MS3tHdlndR720F+Ek4Go2UMp6OkQdT?=
 =?us-ascii?Q?FLAHnmQs5gJRAexuybzVRUoDKNKjdd3/CCdamN7dreH2q+eu5o3MiKEmInda?=
 =?us-ascii?Q?HGyHFQ5WyQ0qE35qp0JkTJOrR1ZWt9KMc3iQgGuWsRT+IwnqBee2keF2Epes?=
 =?us-ascii?Q?sjHCyAXvSU3jZHY7etKEDoZEzWwUxuyAY4I3evLMKYRcQerKai7wE9iQO3Bf?=
 =?us-ascii?Q?9CGaYOIRAJHjlc8298Db68NdXJQqR0hWDkRGoEP9BcypuNW8H1bNqjHkjiug?=
 =?us-ascii?Q?WlXKTNmLxZk4q6CXK0KenkGqOUqPtx+A5o59pcjlt7IdyA6PXsy/noSsgIkm?=
 =?us-ascii?Q?tDPTCliXxOy9LBq+ufIcAT3d3/cyfWu0m53CiFKVvbotoJh9XjS2O6FWD6o5?=
 =?us-ascii?Q?hn8PO/ud3h9jVAmEUpMn2UyVZsdz9SjogFcNc4T5Qq3P8gR2C5aewR2MfCuH?=
 =?us-ascii?Q?ca6G3ZQJJBOJFwTZEguqV8p3jyHEXjTSQjX1bX3ejS8H8rOyup/Bp10s/RZ/?=
X-MS-Exchange-AntiSpam-MessageData-1: PNS8hNu36AzMcQ==
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99ec576b-d026-40be-4787-08df50fb9253
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6964.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:09:13.4514
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Akc6q3PXq7yIzIsXLAI1BvqWFk92MYQuMc1seo6EFNJ5U70SF2TKNXNgaEaFgMpiZTowPQgbUzhlpAGVSGd2RHZB3YofJv1Ec7Zg7e+tavzID6DYWubKPJSNLi5VoCp4zSLWnw7sgxwA5KIRZhxBBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7620

From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>

The Agilex5 SoCDK TSN Config2 gmac1 path includes an FPGA soft-IP
GMII-to-RGMII converter between the DWXGMAC and the PHY. The converter
provides the RGMII TX/RX delays and presents GMII toward the MAC, unlike
a plain altr,socfpga-stmmac-agilex5 port with no such converter.

Add altr,socfpga-stmmac-agilex5-tsn for that integration in the same
compatible items entry as altr,socfpga-stmmac-agilex5 (shared
snps,dwxgmac-2.10). Do not use altr,socfpga-stmmac-agilex5 as a DT
fallback for the TSN port; the converter presents GMII to the MAC and
supplies the RGMII delays, unlike a plain Agilex5 GMAC port.

The TSN port uses the same DWXGMAC-2.10 core as the plain Agilex5 port,
so extend the interrupt/interrupt-names/dma-coherent conditional to
match the new compatible as well; otherwise a TSN node would incorrectly
fall into the single-interrupt, non-coherent else branch.

Signed-off-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
Previously patch 3 of the v6 board series; split out for net-next.

v3: Add Reviewed-by from Rob Herring. No other changes.
v2: Extend the interrupt/interrupt-names/dma-coherent allOf conditional to
    match altr,socfpga-stmmac-agilex5-tsn, per Jakub Kicinski / netdev bot.
v6: Put altr,socfpga-stmmac-agilex5-tsn in the same enum as
    altr,socfpga-stmmac-agilex5, per Krzysztof Kozlowski.
v5: Drop altr,socfpga-stmmac-agilex5 fallback and rewrite commit message
    to explain hardware incompatibility, per Krzysztof Kozlowski.

 .../devicetree/bindings/net/altr,socfpga-stmmac.yaml     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
index ce1bd5f2c470..a6ffd7b98c1d 100644
--- a/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
+++ b/Documentation/devicetree/bindings/net/altr,socfpga-stmmac.yaml
@@ -22,6 +22,7 @@ select:
           - altr,socfpga-stmmac
           - altr,socfpga-stmmac-a10-s10
           - altr,socfpga-stmmac-agilex5
+          - altr,socfpga-stmmac-agilex5-tsn
 
   required:
     - compatible
@@ -42,7 +43,9 @@ properties:
           - const: snps,dwmac-3.74a
           - const: snps,dwmac
       - items:
-          - const: altr,socfpga-stmmac-agilex5
+          - enum:
+              - altr,socfpga-stmmac-agilex5
+              - altr,socfpga-stmmac-agilex5-tsn
           - const: snps,dwxgmac-2.10
 
   clocks:
@@ -178,7 +181,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: altr,socfpga-stmmac-agilex5
+            enum:
+              - altr,socfpga-stmmac-agilex5
+              - altr,socfpga-stmmac-agilex5-tsn
     then:
       properties:
         interrupts:
-- 
2.43.7

