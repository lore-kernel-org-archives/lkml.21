Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797555779;
	b=YABAYYr/99t12vPfqq/ATqihPIYUzV/fnky5iuqafm/txS545DeMn82efBCIXW73lalI
	 vGsUgK6YSJ3+CtFxPLuZEhTSrw9fQkmMzbuxD1SqoC17aMK6XIMkDmifo5yJBgqQvdN8U
	 H05HbHTipNEx9zY/P8KTifrDSUeqEolYoeKNAKWSEUeMYRbZulJxC19SPKP4RzSoQlmct
	 CzfxTjAaEnZEGmrg2WigD62/S0A4bJrquZRSepR0Cl+/UcOjOb7mQFe74KIv2yW+QRaK3
	 qU77MLoO9w4dpwYz+twoDI4uEn45MTpsdmcKtJT7xi6gcNNEYlMCKsTBC+IMV/J49sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=VYZhP0YEfFVKqoY+1XPTNORTs1X9+JKxUm/t3wRIJrM=;
	b=26pRik+1x2UrxwjccGdb/lG3oC56ZgOFlO1LCXoeEpiecw9KpS9R9F5mLcLFIoREPSOZ
	 5fAQiONoevqhuMD05IIqHM5TZ9l3g6uTtuzO0UOrk44k2LTIqMO1OeGc/qjGZFyAimrAD
	 yXPQO1Q/RiAoOkSCmfmpKUgy7B5xvSLwIn/UO1qzx/DVU7a58IHLL9gmMn5jhmuDFsh8b
	 77ZZieSnGqENMbT+oiR3l4eZMciIJQmnapDSyP2yk+68sRP9ixVgkOVg3hFahRxhg+uKL
	 Z2QxKq68iMyaveq+2XKRtOKbDSsyUgHgKV04sIvKpxymn6qv/02O8H6EuGf792HAeXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=l44tshib;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b="LyMG/ANv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
Received: from smtp14.infineon.com (smtp14.infineon.com [217.10.52.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53E1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A53E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=l44tshib;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=LyMG/ANv
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797555779; x=1829091779;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=VYZhP0YEfFVKqoY+1XPTNORTs1X9+JKxUm/t3wRIJrM=;
  b=l44tshibvG5n8zI9B+ZICHbMGu3hywtMQIyF9++qrSJ3ZG0mIHfcENt+
   Xtyx9Pp+M8S0udiOwaFLsqx5oxwC6xyS7XH4GMhZSpor7ismm/1umXupG
   AUNc5StXfrygBqNRfEFlK9g2tN2juXyS3RReeyGbyKWz4+srz5oyTu+4P
   Y=;
X-CSE-ConnectionGUID: g+VFo5R+Qki5LQvBaI3wxw==
X-CSE-MsgGUID: klrHY5OTTYGRWxQf9Vcyng==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="161165928"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="161165928"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
  by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 02:02:51 +0100
Received: from MUCSE832.infineon.com (172.23.7.104) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 02:02:50 +0100
Received: from MUCSE821.infineon.com (172.23.29.47) by MUCSE832.infineon.com
 (172.23.7.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 02:02:50 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE821.infineon.com
 (172.23.29.47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 02:02:50 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.101) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:02:50 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UO3qPPFjhuLHBYQlX64VtTJHxvWSlrRyi3T9sMXlhz9yBkUgAJTz81qwCPD0X/Qm4ngQV1TuG3MxzuThzXRQnPPNUtn8kkiOn4COX1CTonZpxVNxd4/SV4DadOPbZnlgvYfRa8tgLfr3ePEkcCN/P9d0Gy0U7XgOEP+bkVPrMm9eyWgkiV70rnQ5tcnui57sJX2g8YejhJw2b5ya0YD4cAfkK4AT378k/z3OJ8fbgGXc2AjrZoZdUS0VldcAJrbwt1x58nP+Ux7rhUaEnfsQ8bkcRGbxnDY7FIY1t5MFtaaTnu/pQQ7OkIJHN9a5ZVaZOkzgnrkReZAXhuar14lohA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VYZhP0YEfFVKqoY+1XPTNORTs1X9+JKxUm/t3wRIJrM=;
 b=w5LNyqx3+zl7kNTzeaNIWBIBqbzmilKSk2WRwzRmwKzZktOmNoWiN2AdzaktWYkgXNLw5N9Yq/XLR93X2zQRZkvegRKuT+b/3HcreEF7TQ7SkdIm0tQinkil+/IxAcYG8dQ/9qCG4J5gNGj6kLTFN1V1M6A6R44ocKEbhlBxEXo9OZtMdainnuV8ySF1OclV3YeLeo07KJx5LDtvp9VxNwfo31t8LjpZ7/blFh/XVC7N6u1nQtsmZLT862OINNKRamD/KIaX2X8N3SE9sIAfgryGOXLsF9ijNpsZwM+hExUg8abv+1EcdISj8G+dUCGAWNztd5ymQyvw8xRqCaJQkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VYZhP0YEfFVKqoY+1XPTNORTs1X9+JKxUm/t3wRIJrM=;
 b=LyMG/ANviXemM6CavzjK+PszVWvDkFxZoZYEYsp4uxQNXN8EE1DO9fmJkmxuJpRoZrxr1neI2z/Cj0nSKCsHRSdXJemKd6IDkKL/7cWBntrVWoK/IUjdX29To4itZx4lTIj2oFex03zNqZT7SBE1QzFQ2Frc4KesXdZ3MB6BvRQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by PAWPR03MB8915.eurprd03.prod.outlook.com with HTTP
 via P2P; Fri, 18 Dec 2026 01:02:48 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 01:02:48 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <tudor.ambarus@linaro.org>,
	<linux-kernel@vger.kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 1/3] mtd: spi-nor: spansion: fix the die count of 2 Gb
 parts
Thread-Topic: [PATCH v2 1/3] mtd: spi-nor: spansion: fix the die count of 2 Gb
 parts
Thread-Index: AQHdjhNGyh5M7puGhEuYmeIeEag/4bdh96pw
Date: Fri, 18 Dec 2026 01:02:48 +0000
Message-ID: <MA9PR03MB672438CCA26CEB062FFE291D9F935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-1-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-1-c3c9f1ade589@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|PAWPR03MB8915:EE_
x-ms-publictraffictype: Email
client-request-id: e4c0ac0a-b9ed-4011-b385-fd510f206815
request-id: 5ceab4b0-9bba-4a20-c4c2-08df5ca2a233
x-ms-office365-filtering-correlation-id: 5ceab4b0-9bba-4a20-c4c2-08df5ca2a233
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|38070700021|261026121527099003|261022105027099003|10067099003|261022075727099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: bKzVjXPan3lf49WeaG4KwqaxIuPBAvFQ3nrlRCJI7ajY9v544Ng542eNhmwMlITSlgvBYBCaEKmRmvKNuVgQoK12F7p8KwwuZ9rYVLOUmxPdXBvhgHGyY2b2AADiFvMNAXFqP9weXL9/Xf4pxIM/Nf5OhBVNOHRhcFzkwiUgtBD2ATg5d5ZuW2AWXxgkY/fpG8GgOwmsn6bNSORjaTqkAknmNWy87vjYLZ2ndGiV3MO3Lwxov/NsjLZMq4aiczoR/nXJqHKdEyOfCgdjVYOc39cXH2m0aE+8orIGeiYhrfSZ8c2Wu3k7HpCGYj+kr5bcIuNcJtEtAJdQIrjkVF0KQhCRURWcty0O2Y7sopj+ZrkQXa70aYSj5sNKn6SdxlqUxIhzYxnkEXgEpdtCh954Bx+Dl+s4cDTU+RyyIAyXrg/BcTWe9lznxZ3VR627CZLPuIoJWf3Aebhq1PxX53yvPX7x+ZgOQRYU5/T8mT7CF09a5c+dEY0Ve57+Tl09lXqFQGzt3PT2HbHOmLR2weJNaU6T4NoOXM1yc3jdL41R/SvWw/OASR5fVrMVLshxsbSvC9ENZtYmbbe4sZxm0QdS7bosQCa78zKwwfV01/Ais/Hso7xOJuwtc3Uo4/iK9y6BTkZ1W5BGNPX5YKacfLe3vbSAKnEGpUxfin3EFe2+xUXN5wt/uH3bBmJ4ISay5ZZPS2+KG8owVzK6HUha+9W/yazC/EkDt/corKcN7jLhlxU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(261026121527099003)(261022105027099003)(10067099003)(261022075727099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a0ZDUjJMbjlBMnM0YktaZlJPc0I3aHlBMSt1MDAvRGQ5Y3VMTy9yOUU5U2R3?=
 =?utf-8?B?NXRQZXZ0Z0hPNkJ6aGVvSG1SeTluY3RyMzRvK25DOUUyWVB5R0JqaXBEcVpK?=
 =?utf-8?B?Y0VIbFZaYytTTW8yVXhSRjN3K203dVZ5cVRPUDJlVUp6bUNvQXlyOTdnaE00?=
 =?utf-8?B?MkM0bC9jREUxK2pVRnFBSjBRYjA1Nkxkc3ZiK3l0T3ZkaG84VDVKRjZBMGht?=
 =?utf-8?B?OHZESVBCMnZVSkhpdjJpOFBjOVJXdFA3NVptd2h0WWd1ZHRkYXl1UDduODlu?=
 =?utf-8?B?bGZ1QlN1VmJwQVNxaHlaTVRyVkhiRk1PeHU3d0lDbDIrZ2NVYTZLMGR2amRP?=
 =?utf-8?B?a0tsaGVXMmR1UVkzeW9VNm83SWtTRXBjY09tVys1WW9OWDhlVHVDdWlVV0lB?=
 =?utf-8?B?WG90QjFKamg2VC9YMjF0N1c1MGhyTkcvWVJQOXgxR1d0UW5YRER1M2VOc0Rl?=
 =?utf-8?B?MU5PV2lNY1gyOG1hOE8yRjZ5aStDeFVIWStYdHVUZEE3bEpWVDRpVGkzWW1k?=
 =?utf-8?B?bG5aUWZXY014V2NIQjEzVkRraWU0bjU5YjRiVzVQWndZSSs4enVoNWdmdHgw?=
 =?utf-8?B?QVRRcVViMHkzaFN1b0dlYjUrLzN3RmtpTUpWdU1OalpPMjBGalFULzErWG0r?=
 =?utf-8?B?UGlOQmpkM2s2TEthMW9Qd2dsaU1PSlZNVTQxWTRiSjBVV29oL0x4WG53b3ZY?=
 =?utf-8?B?dVRLZ3FMUmVtWUs2elBJazd4Zmo5T2RaMW1MWEZKdHdqUGRwandmN25SVUpi?=
 =?utf-8?B?TGk1WXcvV2dPblJyTzNUdStralgxOHY5VlluRnc4RGZXanFyZFl0UlBsOE16?=
 =?utf-8?B?bU5CNDNReDk4Mk1ZcUdQT3RScU5lWWc3VVhlUlFTNHdQdzFQZU00cmNzK3Bv?=
 =?utf-8?B?REdzTjlpc200TFB0SWdubVJkL1Vja1BLdE45dm05NW5jUzZRaDlmS3RUOXpx?=
 =?utf-8?B?SVU5QXB2SUVDSXNyUHBKZTdQNzVwai9sZ2h3Q0x1YXBvczFDdkFZRC9zZ2ND?=
 =?utf-8?B?NDlxcWtOcnhtWFNmcUc0MW5oZE8xWStLMUZLdkpjZWlhd2N2UEF1b1hTMDM3?=
 =?utf-8?B?ZFk3cFpUQmdBQjRoa3FQemJRTE9Bd0F4SUxMZmg3R1RkMlZWOURScXU4T29B?=
 =?utf-8?B?ZFd6UTliellQb2tUSEN0ejlzNGZlaTBxN25HOS9qdlA1ZWIzK3FYdWxTaG5y?=
 =?utf-8?B?YW4yaXRqKzlPOFdQYVhSVW1BTWhSRnNyeFo4WEJLanowcnFJbE9zdEdrK0VI?=
 =?utf-8?B?SWJhTkczMW5aVlVYRkdJREVpTENGOEo0WkZWOHdLSGt3QmUzTVB5TVc0QTBI?=
 =?utf-8?B?b3pzSUFhWEFoT3NZaGpBeE1CU0E1SWlCKzJjWU9MWmJtZmxFOC9KYU9pSSt4?=
 =?utf-8?B?UndreFU0L1hoMEV2SFdTT1R2cXdrbHc2dm1VWGV6RlRNd1IvcmxrcjhETlpi?=
 =?utf-8?B?RTlRSTFsYzBibDdTRVp0SXFCdy9yN0R6bFdjYXhEazNpZlVLdFV5emFwQ1hq?=
 =?utf-8?B?bTlWWEVueVNZWVlyVTlHV1dxTGhNRzB0YU1PR0xZUzc2cjFyNzRWc3o5aEZh?=
 =?utf-8?B?RWs2emRPaGplYnYxemhWdWQzYUUyK3FSRVR6TExFVGtFY25QYVNFT0U4cG5G?=
 =?utf-8?B?YkNDdWptMkZIaTZYTVVBWTYzaXp6OGZWUkJCK3VxUlB5M3h1Ty9ZazZxL3ho?=
 =?utf-8?B?cWNtK2NmMjFUeGZoc3NOSFk3VWROd25QYzZkZzcxNHVWRG5vc2tnbWdKMVJH?=
 =?utf-8?B?K2U5TnlPNVNaSUM0bGwwOHVkajEwdUJzcFB4b2NyRFBaRVhYRGZsOVRDbWV1?=
 =?utf-8?B?WlQyelljcllRcXFNK3AvVDZlYmErNUdmVVBrZ1hNMTh5b1BsMGlsbXFKSnNv?=
 =?utf-8?B?ODVUNmY2bm1zV1dMYnlNZ01oL0Q0dXZTc2pQa1hWcnBpa3VjdHpWb240a1h1?=
 =?utf-8?B?ZDZ6eTgxQzdJM2F5MXl5L1pnNVkwWmVVTmt5RHk0NDVBa2RjUzNGQ01xYjgr?=
 =?utf-8?B?SXJDOG80N2w2QmphUGcxNlFGNmtxTUJ4RUdvazh5d0ZqK2szZTJuYzFxOXZ5?=
 =?utf-8?B?SUhNNnlzUXhjL09XTmhhQXhIRTBOYUlPemZzWTAydlUwZkR1enRlRGZYUXF0?=
 =?utf-8?B?WUNYeXdUMkRCTjJVRWNOSFpaWWVza0U1SCtLdWpsM25meTJrUy9HU3AvZWNQ?=
 =?utf-8?B?aXI3TG5pVjF1dWtHN1o3eVFiQ0JyeS9YSFZac1luVmNjczM4SENSQTBjSFFx?=
 =?utf-8?B?V1dQaGtzVHZtbHFKZ1JzYWxGZk9PNXVSVGVRdHQ4WkFhRW40RHl1ekFxOW1v?=
 =?utf-8?B?aXNRbmJ5eEdaQ0IrTVh5NFQrZUJydThvb2hiM0g5azJWM2xzaG1UV2JTOGNN?=
 =?utf-8?Q?5e7sN3l9jMamjhwU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dEbLouwijy/xMKQriOlwbt9sS8EgQ+foAonO8OluK9vQjVshvDM6NbyxTkPaYheTH8WRGUUzead1/J0pt67OO5RzQQ8TMqX5apeaDL4zsl+SIis1+46MvSartzKBwsodeNWCgKidrvqhQpYHUeFPkMhHnUrEuXXmaNQHdVaZZ+1zrIXeo2fRmIi9AiZI1cRhrsLeQNYt9vL4QLtIWDzZGpTd833WPN9gUOFbof4+8VyevmgNG1IxziXNn6iFOgfCCjTxd2H5nNVnwNybcArGy4OokxZOTfBNh5uCyi/vBojCrKr4zpFuW4teFEjZgAbXNAKRhIWr8V0gsMQ6GeDswg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ceab4b0-9bba-4a20-c4c2-08df5ca2a233
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 01:02:48.4794
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ovg2W/+pWJE2leS6ItJ0Bq2cEaI/8/oOi/z68CS+vEFEYXKEQJ3SL2n6rEPu+MEEhPoVW/4PQBy9XNIyNe8L5kYr1/abq03bbg/9UupC4Hc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB8915
X-OriginatorOrg: infineon.com

SGkgRXJpYywNCg0KPiBGcm9tOiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5n
QGdtYWlsLmNvbT4NCj4gDQo+IFRoZSBwb3N0X3NmZHAgZml4dXBzIG9mIHRoZSBzMjVoeF90IGFu
ZCBzMjhoeF90IGZhbWlsaWVzIHNldCBuX2RpY2UgdG8gMg0KPiBvbiAyIEdiIHBhcnRzOyB0aGUg
Y29kZSBjb21tZW50IHNheXMgc29tZSBTRkRQIHRhYmxlcyBhZHZlcnRpc2UgZm91cg0KPiBkaWNl
LiBUaGUgYXNzaWdubWVudCBhbHNvIHJhaXNlcyB0aGUgY291bnQgd2hlbiBTRkRQIGRlc2NyaWJl
cyBhDQo+IHNpbmdsZSBkaWUsIGZvciBleGFtcGxlIGFuIFNDQ1IgbWFwIHdpdGhvdXQgYW4gU0ND
UiBtdWx0aS1jaGlwIG1hcDoNCj4gc3BpX25vcl9wYXJzZV9zY2NyKCkgYWxsb2NhdGVzIG9uZSB2
cmVnX29mZnNldCBlbnRyeSBhbmQgc2V0cyBuX2RpY2UgdG8NCj4gMS4gVGhlIHBlci1kaWUgbG9v
cHMgKHBhZ2Ugc2l6ZSBkZXRlY3Rpb24gYW5kIHN0YXR1cyBjaGVja3MpIHRoZW4gcmVhZA0KPiB2
cmVnX29mZnNldFsxXSwgd2hpY2ggd2FzIG5ldmVyIHdyaXR0ZW4sIGFzIGEgcmVnaXN0ZXIgYWRk
cmVzcy4gVGhlDQo+IHZvbGF0aWxlIHF1YWQgZW5hYmxlIGFuZCBvY3RhbCBEVFIgc2V0dXAgbG9v
cHMgdXNlIHRoZSBzYW1lIGVudHJ5Lg0KPiANCj4gVGhlIHBhcnRzIGFyZSBkdWFsLWRpZSwgc28g
a2VlcCBhdCBtb3N0IHR3byBvZiB0aGUgU0ZEUCBkaWNlLiBXaGVuIFNGRFANCj4gZGVzY3JpYmVz
IGEgc2luZ2xlIGRpZToNCj4gDQpBcyBJIHJlcGxpZWQgdG8gdjEsIHdlIGRvbid0IGhhdmUgMkdi
IHBhcnRzIHRoYXQgU0ZEUCBkZXNjcmliZSBhIHNpbmdsZQ0KZGllLiBUaGlzIGlzIG5vdCBhIHJl
YWwgcHJvYmxlbS4NCg0KVGhhbmtzLA0KVGFrYWhpcm8NCg0K
