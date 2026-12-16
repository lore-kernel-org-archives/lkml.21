Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797387941;
	b=m5EgAWaMqUdKYCh31DZ/7DnaoDYIxf2dSQqSrQRu193TmoykerDJrnhrVlXG/ymYYiWm
	 qhU8s9XklG4Qz7uPu+f+j13BWrr8SlgKM8w+GflD9Kzh6jhq2bdKWHitw8FHcARA8Ka+X
	 PM+BdjPeetyFTvEQ6awhrpHi9AaOar3XFKZmZk5nIt24934kw2M7NSsSZE6fBZgi2M+AC
	 UMMg7auocQJF5w7mJDiFw1KuV+R43Q8tYWpvtGR4jvY9uIVTPygvLojdOeghdiXnfAZ/M
	 JASH5t3lRA7a8zzRTIQrC77hif8ejTgffp/P3yf5APD42PW+Qb1adHXwNpWcO8H3Arw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387941;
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
	bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
	b=Rnm0AmruMbd6hzRIRKSnopM0iwyEDVScDSNfPE9eLPykJXEUOAtP65XQcJZAYcmlgDx4
	 CnhsuHCoUB8wRy1w/XjmLFkV9W3NkSz9qK4G+64+Zj3ptC0jakPKOBQtAoMtBCeeeHDul
	 t7KqjaAUP7WmLnjgTz8Ojnc4FV0JQGXp84VcCnMGRaG8oyfShZ7E1RpCUUY0ZxeIUN0H4
	 Q39MGHgoer5KirVgZTK0JmhCELrAyeUYui1IeV15xgSvFxDKAX5LPdL8HDqaSVN9Tw7GJ
	 4fNI+dMzOidIhRfXRN7rH2og38dVOz/WQfjGZqZqsv84wQslT+nypD+7J2QikfsQqYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infineon.com;
	spf=pass smtp.mailfrom=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=MOdTpMZf;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=iuVOUMYQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=217.10.52.160
Received: from smtp14.infineon.com (smtp14.infineon.com [217.10.52.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B81A8606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B81A8606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=infineon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infineon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=MOdTpMZf;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=iuVOUMYQ
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
  t=1797387940; x=1828923940;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
  b=MOdTpMZfc2iQzmHqSvUy15xU/sxuiudIX4HGSEY/AUyRRt5+FApgopqa
   OUZ7VHNg57NlGiHA7tBbNWYc+IH1+3ObvoWSJzyybY7OwqCBgio4iQI9v
   bi2WiJYOSYqx92O0MVRQbFYZnWGTLdV7mhv1hXQWHNgoDd6wz3QVwYD5W
   s=;
X-CSE-ConnectionGUID: 8eDg/X97Q/+OJWbVQVDY4A==
X-CSE-MsgGUID: sLlPK3yyQlWOm0TgXG8rxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="160820692"
X-IronPort-AV: E=Sophos;i="6.29,104,1794870000"; 
   d="scan'208";a="160820692"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
  by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 03:25:32 +0100
Received: from MUCSE813.infineon.com (172.23.29.39) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:25:32 +0100
Received: from MUCSE801.infineon.com (172.23.29.27) by MUCSE813.infineon.com
 (172.23.29.39) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 16 Dec
 2026 03:25:31 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE801.infineon.com
 (172.23.29.27) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 16 Dec 2026 03:25:31 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.97) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 03:25:31 +0100
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UuPZ8GcMMfVCbGmGgO97yke8cSlowgYZ237P9Tz7ms6PjVfjESI1aX+ZZEstjhgbgcI6sYYK8K/sQ8XN9/0Dz3vCeGxePgGPKpeputtNcNSUe97+7/KeNMcpv0ENN7Lkai4zbxXJHGaAhxZOMhIX/5PJ/IYlmpmT4L/D7Z913WznR+cz+Bm9jFYKdKxfWxL4ejH8wecGjWcRYPWw+VtdNxg7h9DZiLPh+sdl3LFOIF40N80xscVOlSsrqVQhWaPFtkg0ACWdaAagJLGSTLxl3ttoy0w5PpcA95+KwMsr+vdzVuWGYOSV3/uyO2+vDzflmfdqwDqDogib8l/u3ve7sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
 b=ZAzZbXUG1w9vSl5xMup62aXQAbI4SJNfQ9i1vbOiBiAGw7WlClKywC2pxgB/CJZED8t8voZ1fPE9e2lSlx8t3EBKsfSpsBovbSuQFQBBrTckv/9U7y8lkP2a0DihxwhSiJI0mAUfRT+Qw0eT7PEuyX56/1HCv8dgw9U7XCSQKQo85dvX8pLxBIle22Y/2pEWiPDNDMltdcD9SMqRgycEPLiPGt1NVwm3a1yfMT+6z+MX7q5eb4vSfHOYgNE5s/6LlGKoA/5GGx85oh5/Nol0Ss0lbALCpPj3H2tEs8OiMAEJaEcVNHaKPR7QZqlSinN3bVvzmxX+P5pYjjprtA6sFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=infineon.com; dmarc=pass action=none header.from=infineon.com;
 dkim=pass header.d=infineon.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q4ZoQwsMgpqrm7HW+xkaabxhmvXAcs81SQkMVjAylIc=;
 b=iuVOUMYQ5aA9aRTUe3QXr+UJZrIPbPSjxZRB6g/slw8+ILWYRTDOg0mfp/5JO6+Jrao9zogmE4gxaLe36BAAgfeunsmFjEU1wi5mmAkknA7jFAK61Jc/8MwuxOpPn08SkSeY/dyTwmWqiZKz5zVN+GY5/G+8yTredCxWRc22TWQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by GV1PR03MB9870.eurprd03.prod.outlook.com with HTTP
 via P2P; Wed, 16 Dec 2026 02:25:22 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 02:25:21 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <ericyunlinchiang@gmail.com>, <pratyush@kernel.org>, <mwalle@kernel.org>
CC: <tudor.ambarus@linaro.org>, <miquel.raynal@bootlin.com>, <richard@nod.at>,
	<vigneshr@ti.com>, <linux-mtd@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2
 Gb parts
Thread-Topic: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of
 2 Gb parts
Thread-Index: AQHdiQfKFr9ToDgb3UiIxOqc0ogiRbde8tfg
Date: Wed, 16 Dec 2026 02:25:21 +0000
Message-ID: <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com>
 <20261211003619.178630-2-ericyunlinchiang@gmail.com>
In-Reply-To: <20261211003619.178630-2-ericyunlinchiang@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|GV1PR03MB9870:EE_
x-ms-publictraffictype: Email
client-request-id: 0a1f46a4-86fd-4dcc-b55a-5c028f01c581
request-id: 7614d0df-0133-4a45-d186-08df5b1bd56f
x-ms-office365-filtering-correlation-id: 7614d0df-0133-4a45-d186-08df5b1bd56f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|5023799004|56012099006|11063799006|4143699003|3023799007|38070700021|22082099003|18002099003|261026121527099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: rr26KyKC9PMWOdj3IF40y138x8IYphfq9azx/rNTJGaQ9TFijMIlDUC1391VBtI6NxDb5jmiF5uvzAbW3t+yFWMCczZ/DB+7quWwpP3PC9iXhNTLMEe1jEefn6j+QqllYpAak7QyQP3VpTNk9xURK0HMFFyhJAshAAAtD2jxIQlP8ivATeCC2ZMHndlnMW4NiOASWnqg+Ads0KjZ69W3cQZV1hUN9zXFuAMnx+TJnpk99YYyL/tVPMroRPQnVCkIwJUadjf3UkY+pawapBWPkbqzzt56lHJ2dL6lSZxIRmeIBoWdOGZvdgWhlcDrm8/e73nJ7Xt3QQ1qgIr8FLmaLWR/7alu0iet2OqOIlejSkYSkWXC36fyPnzDLCzq3pkFmrz8rpvvAKnFRR4Ugx/O7Bse9Krevd78uS6le9pnd8ng6t/Wh+QfA2XXGbcWuJYxuySFXNIQg/tSNk8HLUm7ClFC+Ah25VKdFdNUp6e+JsR3r69HGHSf0HZyS4cIU4VycAhCOY3SJDOHsIXhLFGqf3rkiyxFv07Z3Yv0H89vk3ei6bOh65lG+tLxEkXHW69y4Xps/FV+rGC99QDNGeQ6RMWrHlHPydRQEP4Cp4r8cudiKVbAFMyPe32s9vTEvCDeLdKZ1POHqfZj3m1IcRtWqKzzO61lXgW/4EQrB0pT+jL3RNZ2g3/Wa1YMx6iFvsPDFc6vhDuAdEGgJK1N2illp8IZiTG+x8GrNJ8EsW2RlIQ=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(56012099006)(11063799006)(4143699003)(3023799007)(38070700021)(22082099003)(18002099003)(261026121527099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ftEzV7bAbttSUowuMTGXpRTjszNozdNt62WEbDJg7hFk1o7KtRP8RuzAWJxm?=
 =?us-ascii?Q?SW8fcnXBGeeuPkwOWnwWhw64mViSyPuP2WILQUL1yiAegdn3gHd0vF3qLgah?=
 =?us-ascii?Q?LJ4iBf8uq6JJd+q8puBKlKjfBboK2j3rbycBeWnzRzKlfh7r+BbX+PTDu407?=
 =?us-ascii?Q?YEbctcnp7AbbFq8vHxt8ehkpS61Aze9rsNRpas+IkUDfLa1gqlAf6iqUXRX1?=
 =?us-ascii?Q?KR5bD5nI64J5HA2I63Kxl9c6EwC0a+IYJXMF6N7ThdkZyyaIBXyEOcUMYnZg?=
 =?us-ascii?Q?CnhHjFoDlyCluWhZnUqPhy0iovLXTOEA1aTIYZVJ+I+S4Of5LB5OK3nDNXAL?=
 =?us-ascii?Q?y7b97ju+flb39MOnPAKOtwSptG6VDVWcQ8CVX0g4mqhQ1euLdz5uyvu5m7S+?=
 =?us-ascii?Q?oRkpRxPJDnrp4wN1BtQAeeAoSIWw2BnqhNUgtyi0ui+WXkehkOi6gBsdMP8Y?=
 =?us-ascii?Q?aTnTNbAt0pQUGOt/dKCfmGwm8uenJf9tC709ug89Q49pZ70/9HDSU58pBNbD?=
 =?us-ascii?Q?7gr/cxlZK/FwnMWmOUz/F2nhxjD6hDu6VmqCSrzcI8/jSRVBoPOXY/XwnOEq?=
 =?us-ascii?Q?oNveDxfIQ8+qZWiLL8OHSUFJ0AkOpgngbZI009dyY1kwOm9FCz1oeocp1ajB?=
 =?us-ascii?Q?o2HanM3iIPViXr0RYHb5iNEP5F3f4MO9s5fdpkUgUEw1ZFa5dGMrjCKoV9bf?=
 =?us-ascii?Q?NN+YyZ2RK4VTKxmSxQPlpf8CqWZi0tZXSwdeXBHPl27r35U9mIfIebKemZfi?=
 =?us-ascii?Q?RJ57hrI257oezAo2Cwx3CnFmMZQWVnwlpmwOm4KjJX1Jy2bd0HRz4F74mQjG?=
 =?us-ascii?Q?VZl81jbitkL5tL4CbOWYnQZXDuyb9jtfvkGLavBzmgfJoA1eiRREH59hFtrZ?=
 =?us-ascii?Q?z8JESERbnkRNJzUnNzEBUKMVu4p1XQq3fcBKcv2StX5uZQoUVnFXyiMO65X4?=
 =?us-ascii?Q?GxFIJAZj109Mfpkhw8V/Uy0sMuYj6T3WfRgm2CKOMz6rFHIX/sgV9/7RwdpG?=
 =?us-ascii?Q?PtQhO4krwcYhRAoGdFfTc1rCblXVcmWe+IQFp+vro7N6k8inTZXVAR50/SNF?=
 =?us-ascii?Q?nF9e9I7IhExuz8YC9bpdoX+DRxbpHuyahjZHgFcgFqr/ACvIXUDz8wc0D7GP?=
 =?us-ascii?Q?UZP/F0ZjZMi1kh4PaMXfW4u9FGx7+8KZ0JRtW7eyKc1cZx+w4l8eAA/6Of2g?=
 =?us-ascii?Q?7K2VYqH3pkE1EIP5aoYc9VWHiGpLEOaKf8RNjIc7MDx8HfawKRpX0kVcqkhB?=
 =?us-ascii?Q?X4hDdMMurpy7IPK6YSdfUCLnBOkbdZADAqfrMknAkbJ6h6c7BGPYji1oTpNL?=
 =?us-ascii?Q?eXSQclNgJOwQ7qz/t77l4NiTWSq675FrkPUqXMHCHpOTfDpjB/ZrRi4mvqyZ?=
 =?us-ascii?Q?Hjuuyx9L26A54ZRrJugaIjJ1SRVgCqm7sBKmm+tVlzN1AewTD8v/OinJUTkq?=
 =?us-ascii?Q?tKbBgmdeLd7iwYXv1CKoJWCGJPEDsIk5fu0AdHMTAoR4RipnX+f/oV3j4ne7?=
 =?us-ascii?Q?bx3Zm4h4IPQ7UUGoz4jPorngBMGcKdRxfbDoxPhujiuE1IQ4HFDtMBBBw72H?=
 =?us-ascii?Q?OFb7pNCpwSkHHQhN+pS20nVkApaTfrUT0fJP5f75V/Hxjey1KQxz2cKHHzGt?=
 =?us-ascii?Q?xyLdX8pK+NriWhir8XvgR7csm8yR1QKv/xoBhQsjLR0ecmLnDHjQCfLBMS2A?=
 =?us-ascii?Q?whceiD6QrO3IpwbSnbfxzuAYiI2XLFv3bQ5gOa8zqc26TKZ473Fl4928il5W?=
 =?us-ascii?Q?PgvXomEz0w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n3f6mh01rdYlfsVCOj1cxU7RQExyxNFXrHM6f/EFLVYwO07VQOReFXBuTrkDzSMYVaITEvBMDJg0s3CbyoiD65h9l1MhzgJ5oDOKvmw4F1UGDf8R73blmwOBn/W9PY0eKEe+qF7qMo589ADpav6WmjJellXVAknHvSXcEWEXLIP01wGYwkBr1BgtP9iNPR6wl6ki+QA3AVfhFdFSjEoByZqOQLiWvnO6OQBh4p98Cu92cX9CmMCcU4Br/Yfn5HLvzkBIMpFE0fZgPLTt52ep7KU6oIawzTkDGq2GTmrdibV4GSL7C46yjQWLpBbQkJtgHaEHut36XiMP5SfiXYfFqA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7614d0df-0133-4a45-d186-08df5b1bd56f
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 02:25:21.2647
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DI7TgMU4JI7Ehta7SFSjs1l9hT8hfFedXiIO75HwuwHFKGWDD56kMAjbVFy05+jjDwUj4ufrRvUt9LVB9RJ31pcZSeh9BL4UXFQbxt2QbLc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR03MB9870
X-OriginatorOrg: infineon.com

Hi,

> The post_sfdp fixups of the s25hx_t and s28hx_t families set n_dice to 2
> on 2 Gb parts, because those parts advertise four dice in SFDP. The
> assignment also raises the count when SFDP describes fewer dice, for

In s25hx_t and S28hx_t families, 2Gb parts are dual-die stacks.
If SFDP reports fewer than two dice, it should also be overridden with
n_dice =3D 2, although we are not aware of any such devices.

> example a table with an SCCR map but no SCCR multi-chip map. Then
> vreg_offset holds a single entry, and the per-die loops (page size
> detection and status checks) read vreg_offset[1], which was never
> written, and use it as a register address. The volatile quad enable and
> octal DTR setup loops use the same entry (from reading the code).
>=20
> Only apply the override when it lowers the count.
>=20
> devres rounds the allocation up to the kmalloc bucket, so the read stays
> inside the object: KASAN does not report it, KMSAN does.
>=20
> The problem was found with an AI coding assistant reviewing the SPI NOR
> code.
>=20
> Fixes: df6def86b9dc ("mtd: spi-nor: spansion: Add support for s25hl02gt a=
nd s25hs02gt")
> Fixes: 68a86d183390 ("mtd: spi-nor: spansion: add support for S28HS02GT")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
> ---

Thanks,
Takahiro

