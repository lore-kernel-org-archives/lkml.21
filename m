Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797562248;
	b=m3CpOByb7aeFrUY9W2RzfP8pshYLRBQ/g3br6Nl6cdqFz9vHPHZrzdDXTwbGrWAd5JE1
	 IzQELaAwEl76ve46/bvAK/haxJKHIAvtMvHteFT4BvJbILyTQY/XQ4bdms0N84SAKCesl
	 TJA74l3FYtLdJD3AmuK1IynJ12FlDCBMWz4hLZkmaCPiiVRsV7/XRnhcG3r/2tuW3nV+2
	 4sfnlzF+5wZSsHpCkOLk+ZcFXAkA5BHVN/Ouo2nTI9Ejhnz39TXXrfgKYQpHwNCZAlQX1
	 luRbo1lwJ02ShHuTDju/CPb6AkOWNxwNUO1sYytwMiQmw2CsKKkR+u1MdkdGNxZ1X7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562248;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:X-Amp-Result:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
	b=Ii41cAsLwZ34qN02J7cUWS3QVf9SGC5LT8tJRA0IyDaIPjJ/hvkMoZMvQhB7Id7nWMDn
	 yGR/aPRmBCUr1wnQ3N6z3iKGn0P/VqE0tg26s10g/O3l04SDZTQGATVT2nIYe2BF11aID
	 jIrYBHN7bV+sRLil9RW8C2b+oU5CCZ9fHwUXvdXCwAFnUTu2S9Y9xO1jLaj1F1Ulx3ILS
	 3mDyi+Cs2+2t7rJVTh8M4lO5oiqU75qjWHrfS+vnLIF+K5qmCLgr/FacdmjU/6v9vAKyk
	 hM3WQWLEIG8U0r9xH4f9bKJyWDOEOam/6nOqpeVOwVc+TuGU4wWW1dTJekl1oHKTAFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b="MI9/Tx7X";
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b="X/58tYo1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.105
Received: from smtp11.infineon.com (smtp11.infineon.com [217.10.52.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261B1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=MI9/Tx7X;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=X/58tYo1
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797562247; x=1829098247;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
  b=MI9/Tx7XZZrOMcjy0kX+JiYb60P2jT6K7zQ7jZjh046mmeP68cp3UKHG
   IjPlzI3rvDlxku8djSpmb7EsacTZxGroOkzWGBE0T5sQlKizma7FDBAid
   h/lwLJrPEYtmiv5DeN1JgpOsRK/FLzWROFENqQ7l+1xQ82hiBSzhYfRFU
   Y=;
X-CSE-ConnectionGUID: pscXeXOUTGS3cMDZ7AIJGA==
X-CSE-MsgGUID: lRuPDr20QvyPbnzpK9JnAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="175504561"
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="175504561"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE805.infineon.com) ([172.23.29.31])
  by smtp11.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:50:45 +0100
Received: from MUCSE837.infineon.com (172.23.7.109) by MUCSE805.infineon.com
 (172.23.29.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 18 Dec
 2026 03:50:44 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE837.infineon.com
 (172.23.7.109) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Fri, 18 Dec 2026 03:50:44 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.101) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:50:44 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qEMraHy3FOlxczLmubPUJO+qFJ6dt4f3DRU9GYpTPHoQMpFs0ayrEWKBDGKjiqrcI/oGpe+mOY9ArTjE9mzUthESuuIEYagfLNO1p443IQl223cU+fXD36drvfzAyb+fDWc8MkjqwjPWuC2YOxj5eomodIl6uqvX1jCSRpsXJiscQOTH8Ksa/6ueo2bID6ABWVea3jbkAaU2VYGLWDYzIjssaK9oZtUnl+aZLYcNK+QQjLPnzhWOsnUyC4kaDEL3SxD4wnqFEsUd8GG4oQrWMCt5c900gz5w7jC1UqTIbhuIHZe/hu7HFCvq7r2+nbhTACrUeHQuoKewCo3Gn6OX1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
 b=XeTFVaVHSEhaQa3lW6JRgi0+IJAJ/6qzHm4UQd4FKaLXXMb3JeNFEAjQVJKbeiiQS5BvP6B3iBOREjs/fUA/G3Jz9WhiddHOCjSOlidYmEeK1VZXncVx1viWiYzoQ4KDf1FRR6fMpPQEr3t/lLDPUDPPq5l+Poi+auS8fl9/ckuGSfAo9Lwwma0wqFAQ7pgDAZ0usZKQTNsySCxBu+pv3uEEVBt+RaB+Cfq4PX0VhSeZg5HyoMjerJkdqwKi68wtY4RsqVfixtHdAqG9VXLqesIAsVaJwq4mkJXsDMAq1bdKmCVMKg9K67cbwZQzPM50jgUkdvz+dKAdgwtSwRTy1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qWdWJdH3j1MeW6ycEO+TqrZEMF+J9Z9bjpblnG/g9ws=;
 b=X/58tYo187OhNYNUupczO1YO+Dj5/j+U2Xr6jlKDlglJAlPHbpiYN1OUXO1+BkLpMk4PVxBK1+vEYTN0F7CIUH8Vpp3auY3gFDQroQ9bTtt7szeT33mmEKdClEqYnJr1EBl2bmdRXxvIwxxQ63xq2VL06r38cvJyqlbl2waLFsQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by WA4PR03MB968094.eurprd03.prod.outlook.com with
 HTTP via P2P; Fri, 18 Dec 2026 02:50:42 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 02:50:42 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <miquel.raynal@bootlin.com>, <tudor.ambarus@linaro.org>,
	<linux-kernel@vger.kernel.org>, <richard@nod.at>, <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
Subject: RE: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Topic: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
Thread-Index: AQHdjhNPAYnuE1LgY0KW4HmCG0l1R7diDZZw
Date: Fri, 18 Dec 2026 02:50:42 +0000
Message-ID: <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|WA4PR03MB968094:EE_
x-ms-publictraffictype: Email
client-request-id: fbb0c35a-350a-46f9-b7b0-97c88eb6cc7e
request-id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
x-ms-office365-filtering-correlation-id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|56012099006|5023799004|11063799006|4143699003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: CPCv9iyejJr7qPssT+Kf9chbHpmhi7Wd0gwlCN88/t5dR96mUVQVbP/KOx3o6OOnG9B3ZToVysZPD40Nzr5Y2V1unTIUjcmnjXyhsuthmGJM0Tza83AOwWA/letlr+2a8k7H3Okx2I4m7fmZW3IB3WNZ2OcT468QOHpUDNGMXBKHFr4HPPsK0JIr4xtfiAir3Ks/OIKehUqoIofy3NhNb7slxXUtaqkK5a6a+/Lqi0mcnNjGmP2CuadDNuyJkezILW0RcFOtXxa0MNjcf2IzBc8OD2bnfYcALUxYancAqe/EMF+dmjQdZvEN3YoUpBx573JoFGb6y4qRvRwFreGf3u9Yd8Q5fDoei9YzXhR/swILhZ+hiWleFfHStU2oPHqgOGaUMcQ5CRGB0tHxkwGcT8IIT653hC+obu3lHUemp9LkRzicO8FBJPujZ3OK+5HNemB56UBVtapHO/AVbvoVrUbGC6M1YZQC1iwp2knHwHsAT+pH30blOTeF243c1Bv7cM6oSUCVbo426xzLTRcnBWuTiNsij0Cn7H6gElecn/20OIGL4kWVHXhvx0n4wwS//9ddzTuGyJz5fXkTl6sORcZW2pyTJh9ewkWZDhZdneC7PpejZcyz+wZS8CuT+e5XCxFcfG4Yivi6DI1azRZOLgtnMJxT9w+ZhcRA2EnWGi0TFeHs7m49T/IiGdHEL823/62jhis4D7S98ZvpE3e5ubQOqB77nxcOQI04LUSWz3o=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(56012099006)(5023799004)(11063799006)(4143699003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?andQTzlWUWtERWt6MzFwc2R5dDVPVnZabUJ2VlBjMG51K3BoSlBjYno1VWE0?=
 =?utf-8?B?NkRqNDBpdnJjRUx2ODBjcXhqdlliLzdtRVE2ajdlbDV6a1pudlFqUDcxaTcy?=
 =?utf-8?B?WGI2YWlKVVM1Smt3YjhUc1phYTZuUlU0Z2xIV1VKTG85azdQRkcyN2tpTkNS?=
 =?utf-8?B?RFRqOVA2MVBOM0tlMWR5NDlFNEhxUkhCUWJlVWRLYXRpTkZTaUkxcmdBZjNW?=
 =?utf-8?B?YmpJbVZKb0krOGtZWlRYNEV5eGs2QWFYTWZqNVdoWkdZQWpIeW9qUGJBSFBC?=
 =?utf-8?B?Y3FSaUdPaXNMZWtFT2hFRmZMSDY4Nk9hKzVhN1FrR1ZlcTIvZ3NIVHluN0Q3?=
 =?utf-8?B?NDlCajNGUmFpY3JMbW9paCs0YjJCMXNIeGpjNTR3V3V4VnZZQTZUWWpVL1VG?=
 =?utf-8?B?N256ODExUi8wcDA0elRhanM5S1N4Q0ltSjFCTk9kRnhPUGlQVXE0aWh5dnZO?=
 =?utf-8?B?RWVKcW5qTXFFMjFnZkJEZWRYd0t2ZU9DVjd6TFdJcGpVeE5rOWpFMnhNdEVH?=
 =?utf-8?B?RHRrOHdlV2FnQXJ0NXc5Z0dacWJFYUk0QzBhbkd2MGNFT2MxeHJsbUFOQlg3?=
 =?utf-8?B?OWlpSTFydEFVeFpsbUxwYzhlVGxWUUoxUmhrYythbjRCa29tWUNIOTVhOUow?=
 =?utf-8?B?cG9ibGdnWlRzamxmZm5UcnUrNVdMN3FlRi9GMmJIT3B5S3RteE1BL1l1VEpS?=
 =?utf-8?B?S3NEZGdYbUR2bmk0VERWNXV1Mm9EVXFZQmRXT3p2UUI5djRCaWd0a1YraEpY?=
 =?utf-8?B?SlpOSFdtMERJTVV5VkZNdWlvbVQwR1E0Rkk3ZlBGbSt6NWZnQXhTcVVJdmpB?=
 =?utf-8?B?RHBRZnVWQWYyV1ZuVVRhVWVtc1loWE5Gb2VMYmUzWlBVOFhZSmJtM3Y5Z0Ru?=
 =?utf-8?B?elhXZWx5SEFETVNOcjZpNm5PRVZKejJyRk9McSthN1dSblVQNzA2Q0hLWG5t?=
 =?utf-8?B?ekRUUk1MVFZOY1lvYUlzVE43TzdIcStyYlVWWDhkOHhTTDNtTjJRbmRISGpa?=
 =?utf-8?B?OTRZQVRXbE5mUEREYXE1Mm5DQ0NSTXpmZlNoNERTbVdZTllqMm9waEhLa1R1?=
 =?utf-8?B?SzlrR1JjdFo5eDdNYzR3LzlPNmJlSHNzT015WW96eEhnZWxnWS9XcHZ5aW5G?=
 =?utf-8?B?MmRraUFBZUlweENkMHhEa2laV1A4ZkM3U3NkWFZqanVCdFd0QnFaMDZtVjBT?=
 =?utf-8?B?T2t6WU9VWG9iWVJCaldxMjZERFB0VjA3dFl1bmpjNkk3M2dWdnZPb3JGWXFW?=
 =?utf-8?B?MFN3SkVLaVdPRjJFSmdJT3BWeU1wTGYxemdNM21yTmxVbWNMd0o3RFFMOWE2?=
 =?utf-8?B?MDhMamdSemV6VFVZN1NnbjZ1NnRhQzhJWEQvc09DeWFydWdhMnVIekExRGs3?=
 =?utf-8?B?cm5sU21PUWsvQ1lmd0tpSnkzT2E1Z2w0OE1jdXI3aFZKWWwzZ2UxaGRqZDJV?=
 =?utf-8?B?MllmTDJaQUlRSzdISzcvM3FjdkQrSTBxeHIzK0hTRjQxekxRRTdqTEI1UTNB?=
 =?utf-8?B?SHh0WXJCYkNHNzhJUHdGOThzWHo4aGxLeU5tK2FnajBLZWw3NlRHUUFTelU4?=
 =?utf-8?B?a2xxdm8zSk9EbXVWUWhXVmxYc0VQOEphWGM4L0o1dk80WUxteENEem4zSTdT?=
 =?utf-8?B?aXNJdFBtaFdmNSt5UzZXeEFJNC9wTjVLeUsvY2ZMZC9Pb21HQVhhSW9kNXpJ?=
 =?utf-8?B?MHRGc0lOMGh1UW4zU2N6L2k1S1NQbU9qNEtRanQ3ZW5NdVlOQ1laVEJ0ME5n?=
 =?utf-8?B?cXhuS0ZMVVp5VlBkU0tnV3cwUHQrMWZMejBVc295WC9OdVA5cXBYRXB5OW5N?=
 =?utf-8?B?WEcrNllVQituUmYwaWtqNm9IS0JBTmc2cFErditySDRudFZFam1ZSXBqUDJN?=
 =?utf-8?B?VzhzQWRLOWYrNk5DU3hVbWtPSlkrMHlaLzhUdnlUNGsrYmVteEZwVVRVbElw?=
 =?utf-8?B?SkdCWW9aM1JRTldJUlZWWTYxSmVKT25DazF3Vkl4VnFzY2NLM0x2TU9QQ3VK?=
 =?utf-8?B?T0hxNWRKSjZOZHZwbk4wTmh3ZGUwTGlFSGpXbFNUY203clJ3YlJITDQ5c054?=
 =?utf-8?B?Yk1qSDI5VFh2U053NlcvYXltRnZ4TDdrNXIwbXA0dmg1YmY3N2hRR1llNlQ1?=
 =?utf-8?B?bnRlK1Q3a3pYMDErNFFJUEk0WlIyRGt5OHV4OVhCd1JLS0JycDhoK2RFbTc5?=
 =?utf-8?B?ZWpJaGo4dnVQaC9CZjVHL0tobDNhS1VUZDJ4a1JOdE13TTZienV0TFJxczNx?=
 =?utf-8?B?MTBOWis5S2RyZlU2NEF6OENONVdTbklWRHRaWXBvTkxJYzcyZU83dm1kRlZM?=
 =?utf-8?B?ZERzSS9ZOWlwZHRkTEVtNjZBVDBMdFVFMFNKRkxjaksvTkhuSmFrK28xbTVH?=
 =?utf-8?Q?gsuALUoECTua4WWg=3D?=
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
X-Exchange-RoutingPolicyChecked: Iw04pqzYw/xibKV6uia+JeyflUX5Zwy4XZS3afF7OqC41R5/h3D300O8MX1Ol3E/JyrHpMzmEltyayj7+mvdTtHzjFqZY/xi4Gfw1i7wmIIlRf+agAAjRWloVgcvowZi3TnA6Lnc+nK9IzbonuQSWCDVBb0F5W09+9r39ViJUzd146CF5XZ9T4Brcq8PPYp2iQyeglfHnLGxSC8GFHSUEGRIgtgLVBQYG/IjYNlUy2a1FE5hCQTfMOrDrwWZmXwICohNrPbsWnr62+nRFnbtTxthukPCtCtEzirJHU6UHXbxnmecMvwOKRFHoZiqVD0w6DBksOO8g/vwAPRplPAtQg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 037b3e43-a34b-4809-b1fe-08df5cb1b4e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 02:50:42.3778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ac7nNVMX7WZ5iR9NcaI0jkoTxsot97/0gYhj6/iSYqajG8nVqYkkTWuKJVbo1Vks065Y+UyckvtZyhd+LdDjQMO+aYtjjzVJb9u3yer00hw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: WA4PR03MB968094
X-OriginatorOrg: infineon.com

PiBGcm9tOiBFcmljIFl1biBMaW4gQ2hpYW5nIDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNvbT4N
Cj4gDQo+IHNwaV9ub3JfcGFyc2Vfc2Njcl9tYygpIHJlc2l6ZXMgcGFyYW1zLT52cmVnX29mZnNl
dCB0byBvbmUgZW50cnkgcGVyIGRpZQ0KPiBhbmQgZmlsbHMgZW50cmllcyAxIHRvIG5fZGljZSAt
IDEuIEVudHJ5IDAsIHRoZSBkaWUgMCBvZmZzZXQsIGNvbWVzIGZyb20NCj4gc3BpX25vcl9wYXJz
ZV9zY2NyKCkuIFdoZW4gU0ZEUCBsaXN0cyB0aGUgbXVsdGktY2hpcCBtYXAgYnV0IG5vIHVzYWJs
ZQ0KPiBTQ0NSIG1hcCAobm9uZSwgb3Igb25lIHNob3J0ZXIgdGhhbiAyMiBEV09SRHMsIHdoaWNo
IGlzIHJlamVjdGVkIGFuZA0KPiByb2xsZWQgYmFjayksIHZyZWdfb2Zmc2V0IGlzIHN0aWxsIE5V
TEwsIGRldm1fa3JlYWxsb2MoKSBhbGxvY2F0ZXMgaXQNCj4gd2l0aG91dCB6ZXJvaW5nLCBhbmQg
ZW50cnkgMCBpcyBuZXZlciB3cml0dGVuLiBUaGUgU3BhbnNpb24gZml4dXBzIHRoZW4NCj4gdXNl
IGl0IGFzIHRoZSBkaWUgMCByZWdpc3RlciBhZGRyZXNzOyB0aGVpciBjaGVjaw0KPiAoIW5fZGlj
ZSB8fCAhdnJlZ19vZmZzZXQpIGRvZXMgbm90IGNhdGNoIGl0Lg0KPiANCj4gVGhlIHBhcmFtZXRl
ciBoZWFkZXJzIGNhbiBjb21lIGluIGFueSBvcmRlciwgYW5kIHdoZW4gdGhlIG11bHRpLWNoaXAg
bWFwDQo+IGlzIGxpc3RlZCBiZWZvcmUgdGhlIFNDQ1IgbWFwLCBzcGlfbm9yX3BhcnNlX3NjY3Io
KSBsYXRlciByZXNldHMgbl9kaWNlDQo+IHRvIDEgYW5kIHRoZSBvZmZzZXRzIG9mIHRoZSBvdGhl
ciBkaWNlIGFyZSBsb3N0Lg0KDQpZZXMsIHRoaXMgbmVlZHMgdG8gYmUgZml4ZWQuDQoNCj4gDQo+
IFBhcnNlIHRoZSBtdWx0aS1jaGlwIG1hcCBhZnRlciBhbGwgb3RoZXIgcGFyYW1ldGVyIHRhYmxl
cywgc28gaXQgYWx3YXlzDQo+IGV4dGVuZHMgYSBwYXJzZWQgU0NDUiBtYXAsIGFuZCByZWplY3Qg
aXQgd2hlbiB0aGVyZSBpcyBub25lLCBzbyBpdCBpcw0KPiBkcm9wcGVkIGxpa2UgYW55IG90aGVy
IGJhZCBvcHRpb25hbCB0YWJsZS4NCj4gDQo+IEZvdW5kLCBmaXhlZCBhbmQgdGVzdGVkIHdpdGgg
YW4gQUkgY29kaW5nIGFzc2lzdGFudCAoQ2xhdWRlKTsgcmV2aWV3ZWQNCj4gYW5kIHN1Ym1pdHRl
ZCBieSB0aGUgYXV0aG9yLg0KPiANCj4gRml4ZXM6IDdhYjhiODEwNzU3YSAoIm10ZDogc3BpLW5v
cjogc2ZkcDogQWRkIHN1cHBvcnQgZm9yIFNDQ1IgbWFwIGZvciBtdWx0aS1jaGlwIGRldmljZSIp
DQo+IFNpZ25lZC1vZmYtYnk6IEVyaWMgWXVuIExpbiBDaGlhbmcgPGVyaWN5dW5saW5jaGlhbmdA
Z21haWwuY29tPg0KPiAtLS0NCj4gdjEgLT4gdjI6DQo+IC0gU3ViamVjdCB3YXMgImlnbm9yZSB0
aGUgU0NDUiBtdWx0aS1jaGlwIG1hcCB3aXRob3V0IGFuIFNDQ1IgbWFwIjogdGhlDQo+ICAgbXVs
dGktY2hpcCBtYXAgaXMgbm93IHBhcnNlZCBhZnRlciBhbGwgb3RoZXIgcGFyYW1ldGVyIHRhYmxl
cywgc28gYQ0KPiAgIG1hcCBsaXN0ZWQgYmVmb3JlIHRoZSBTQ0NSIG1hcCBrZWVwcyBpdHMgb2Zm
c2V0cyAodjEgbGVmdCB0aGF0IGNhc2UgYXMNCj4gICBpdCB3YXMpLiBBIG11bHRpLWNoaXAgbWFw
IHdpdGhvdXQgYW4gU0NDUiBtYXAgaXMgc3RpbGwgZHJvcHBlZC4NCj4gLS0tDQo+ICBkcml2ZXJz
L210ZC9zcGktbm9yL3NmZHAuYyB8IDIxICsrKysrKysrKysrKysrKysrKysrLQ0KPiAgMSBmaWxl
IGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4gDQo+IGRpZmYgLS1n
aXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivc2Zk
cC5jDQo+IGluZGV4IDRkNzczNTRlZS4uNGJhYTEyODVmIDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJz
L210ZC9zcGktbm9yL3NmZHAuYw0KPiArKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL3NmZHAuYw0K
PiBAQCAtMTQyMiw2ICsxNDIyLDE0IEBAIHN0YXRpYyBpbnQgc3BpX25vcl9wYXJzZV9zY2NyX21j
KHN0cnVjdCBzcGlfbm9yICpub3IsDQo+ICAgICAgICAgc2l6ZV90IGxlbjsNCj4gICAgICAgICBp
bnQgcmV0Ow0KPiANCj4gKyAgICAgICAvKg0KPiArICAgICAgICAqIFRoZSB0YWJsZSBvbmx5IGRl
c2NyaWJlcyB0aGUgYWRkaXRpb25hbCBkaWNlLiBEaWUgMCBjb21lcyBmcm9tIHRoZQ0KPiArICAg
ICAgICAqIFNDQ1IgbWFwLCBzbyB3aXRob3V0IGEgcGFyc2VkIFNDQ1IgbWFwIHZyZWdfb2Zmc2V0
WzBdIHdvdWxkIGJlIGxlZnQNCj4gKyAgICAgICAgKiB1bmluaXRpYWxpc2VkLg0KPiArICAgICAg
ICAqLw0KPiArICAgICAgIGlmICghcGFyYW1zLT5uX2RpY2UgfHwgIXBhcmFtcy0+dnJlZ19vZmZz
ZXQpDQo+ICsgICAgICAgICAgICAgICByZXR1cm4gLUVJTlZBTDsNCj4gKw0KDQpFdmVuIGlmIFND
Q1IgbWFwIGlzIG1pc3NpbmcsIHNob3VsZCB3ZSBjb2xsZWN0IFNDQ1IgTUMgaW5mbyBhbnl3YXkg
c28gdGhhdA0KdmVuZG9yL2NoaXAgZml4dXAgY2FuIGp1c3QgZmlsbCB0aGUgdnJlZ19vZmZzZXRb
MF0/DQoNCj4gICAgICAgICBsZW4gPSBzY2NyX21jX2hlYWRlci0+bGVuZ3RoICogc2l6ZW9mKCpk
d29yZHMpOw0KPiAgICAgICAgIGR3b3JkcyA9IGttYWxsb2MobGVuLCBHRlBfS0VSTkVMKTsNCj4g
ICAgICAgICBpZiAoIWR3b3JkcykNCj4gQEAgLTE1MzcsNiArMTU0NSw3IEBAIGludCBzcGlfbm9y
X2NoZWNrX3NmZHBfc2lnbmF0dXJlKHN0cnVjdCBzcGlfbm9yICpub3IpDQo+ICBpbnQgc3BpX25v
cl9wYXJzZV9zZmRwKHN0cnVjdCBzcGlfbm9yICpub3IpDQo+ICB7DQo+ICAgICAgICAgY29uc3Qg
c3RydWN0IHNmZHBfcGFyYW1ldGVyX2hlYWRlciAqcGFyYW1faGVhZGVyLCAqYmZwdF9oZWFkZXI7
DQo+ICsgICAgICAgY29uc3Qgc3RydWN0IHNmZHBfcGFyYW1ldGVyX2hlYWRlciAqc2Njcl9tY19o
ZWFkZXIgPSBOVUxMOw0KPiAgICAgICAgIHN0cnVjdCBzZmRwX3BhcmFtZXRlcl9oZWFkZXIgKnBh
cmFtX2hlYWRlcnMgPSBOVUxMOw0KPiAgICAgICAgIHN0cnVjdCBzcGlfbm9yX2ZsYXNoX3BhcmFt
ZXRlciAqc2F2ZV9wYXJhbXM7DQo+ICAgICAgICAgc3RydWN0IHNmZHBfaGVhZGVyIGhlYWRlcjsN
Cj4gQEAgLTE2OTUsNyArMTcwNCw4IEBAIGludCBzcGlfbm9yX3BhcnNlX3NmZHAoc3RydWN0IHNw
aV9ub3IgKm5vcikNCj4gICAgICAgICAgICAgICAgICAgICAgICAgYnJlYWs7DQo+IA0KPiAgICAg
ICAgICAgICAgICAgY2FzZSBTRkRQX1NDQ1JfTUFQX01DX0lEOg0KPiAtICAgICAgICAgICAgICAg
ICAgICAgICBlcnIgPSBzcGlfbm9yX3BhcnNlX3NjY3JfbWMobm9yLCBwYXJhbV9oZWFkZXIpOw0K
PiArICAgICAgICAgICAgICAgICAgICAgICAvKiBJdCBleHRlbmRzIHRoZSBTQ0NSIG1hcDogcGFy
c2UgaXQgYWZ0ZXIgdGhlIGxvb3AuICovDQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHNjY3Jf
bWNfaGVhZGVyID0gcGFyYW1faGVhZGVyOw0KPiAgICAgICAgICAgICAgICAgICAgICAgICBicmVh
azsNCj4gDQo+ICAgICAgICAgICAgICAgICBkZWZhdWx0Og0KPiBAQCAtMTcxNiw2ICsxNzI2LDE1
IEBAIGludCBzcGlfbm9yX3BhcnNlX3NmZHAoc3RydWN0IHNwaV9ub3IgKm5vcikNCj4gICAgICAg
ICAgICAgICAgIH0NCj4gICAgICAgICB9DQo+IA0KPiArICAgICAgIGlmIChzY2NyX21jX2hlYWRl
cikgew0KPiArICAgICAgICAgICAgICAgc2F2ZV9wYXJhbXNbMV0gPSAqbm9yLT5wYXJhbXM7DQo+
ICsgICAgICAgICAgICAgICBpZiAoc3BpX25vcl9wYXJzZV9zY2NyX21jKG5vciwgc2Njcl9tY19o
ZWFkZXIpKSB7DQo+ICsgICAgICAgICAgICAgICAgICAgICAgIGRldl93YXJuKGRldiwgIkZhaWxl
ZCB0byBwYXJzZSBvcHRpb25hbCBwYXJhbWV0ZXIgdGFibGU6ICUwNHhcbiIsDQo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIFNGRFBfUEFSQU1fSEVBREVSX0lEKHNjY3JfbWNfaGVh
ZGVyKSk7DQo+ICsgICAgICAgICAgICAgICAgICAgICAgICpub3ItPnBhcmFtcyA9IHNhdmVfcGFy
YW1zWzFdOw0KPiArICAgICAgICAgICAgICAgfQ0KPiArICAgICAgIH0NCj4gKw0KDQpJIHRoaW5r
IHRoZSBjaGFuZ2UgbGlrZSBiZWxvdyBjYW4gYWRkcmVzcyB0aGUgY2FzZSBTQ0NSIG1hcCBjb21l
cyBsYXRlcg0KdGhhbiBTQ0NNIE1DIG1hcCwgZG9lc24ndCBpdD8NCg0KQEAgLTEzODksOSArMTM4
OSwxMCBAQCBzdGF0aWMgaW50IHNwaV9ub3JfcGFyc2Vfc2NjcihzdHJ1Y3Qgc3BpX25vciAqbm9y
LA0KICAgICAgICAgICAgICAgICAgICAgICAgcmV0ID0gLUVOT01FTTsNCiAgICAgICAgICAgICAg
ICAgICAgICAgIGdvdG8gb3V0Ow0KICAgICAgICAgICAgICAgIH0NCisgICAgICAgICAgICAgICAN
CisgICAgICAgICAgICAgICBwYXJhbXMtPm5fZGljZSA9IDE7DQogICAgICAgIH0NCiAgICAgICAg
cGFyYW1zLT52cmVnX29mZnNldFswXSA9IGR3b3Jkc1tTRkRQX0RXT1JEKDEpXTsNCi0gICAgICAg
cGFyYW1zLT5uX2RpY2UgPSAxOw0KIA0KICAgICAgICBpZiAoRklFTERfR0VUKFNDQ1JfRFdPUkQy
Ml9PQ1RBTF9EVFJfRU5fVk9MQVRJTEUsDQogICAgICAgICAgICAgICAgICAgICAgZHdvcmRzW1NG
RFBfRFdPUkQoMjIpXSkpDQoNClRoYW5rcywNClRha2FoaXJvDQoNCg==
