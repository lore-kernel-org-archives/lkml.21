Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797773827;
	b=4/GDEsGKQdDrqMwh8+r6jSpJOiijD6uyrG55K8yS5akdLeLdtnUEO0EMCZTheNrbK+j+
	 XcTl9pOzIOttm4euiqwblRv7vQcfyg4DbSLPh8h3MSoRDGayGRcCw+oWvp2sPI5K/doOM
	 5lzqnDGzSf8kERGYtb0lYh0Kgzg3D75gEapGZxCdkCVgUuhe7ZI6UMdkC9XIAlf2Fni7S
	 +GK4VxhUVsRNfLikIvnVsv01VAiI2mr+pVgBg6k64tcKGKuMop/pgFOjx3jUlzaegEwhv
	 Ctg9J77YjjXTRCvzi5xwKrBljLdflseTftnVvSA2Xm9nU0ymEcgRO6YiwcOUmRTqX7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773827;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=qJ2H0SGcDoo0Txi6VZ+WQ4mAu7zqiMwKvLd7vU7DBQw=;
	b=UvbXvwEauDInMZZYTtxHkSLD2Pdznbk3SG9c3cCDIRfeevwi/HlL1c9t3Ke2/0Hz1MdG
	 poZ3S8Dr8gi4pAR5PnPott97l5HGIaCusZJ3S8zSGy0yh98RNn9lVGRPAwhuo0HfEjk5i
	 lD/SN1GUUVYwUht5UshM72iIf9mNtkA590PNGgp0MFZDgacPvKXZVlc+zZmYGE5OdtuNH
	 kx4ONF4Kc/OB51Yr1m/Eboe4GiqdRzPQCVKQHt7CYoPM7dexXZthnU6BpgjT09FTrCSP1
	 /y3YuIgj4sco+2oUkFe5y6LjjAlvyb47QSx2OvaE2iz4ADxkh/NjMGmjqQWZzG2+Njw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dwtVcsL9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.56
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011056.outbound.protection.outlook.com [40.107.74.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF92F606A31A;
	Sun, 20 Dec 2026 13:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF92F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dwtVcsL9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+m+UblxxuRCGYpNsrAtzCOeS6oYshI3i1m5NY6axijiN5CYrVaZ0t516A7FS5p6yvl1/pbFs60B2Q9GldCKY4xtr8j3aZ+p83RNW/YP2nVpQci+QCPSoEI94Ue2mmJGOo5xLjkEK2rxsVFhZl+VEXTozsDpz9HMcx1qt4vfUg1rWjcHhBCrh8u5A7KjOUY09RIACBU1ZTH+Qzibtk5cMlwNLVEbMglinqKb+O3ZpWA3arLXVCNCfVFxLUfGMvBJje1xc+kXVVVBcnM6X8ii3ZBHPv4FQkk/QRqaRqjm2pF5OXdYKKcQn2AhTuBtfeZna6cpUqGUI+YvaQf6SPL+ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qJ2H0SGcDoo0Txi6VZ+WQ4mAu7zqiMwKvLd7vU7DBQw=;
 b=VpulOrllReLUhrIX48+8RvCC/QVBH+UX6LIrv/MoB8AzMOw3I0Kf9KUh/EpaOQkZF7C7USyXmjxG4oR79urkqvuxE0yt7ke1g+49Smlod0yaq9by2gq0gLMJS9oiHYSh283gIXiGJAz8pOncIVWP4LTtudhf4InQCZdCibxqOj3Hs9TvdImMJqgrJqaSKNLTdbjMvlMeP4w2GjKONi1nDWt8/TKJYJvJqtBEBdGmVdo1nOD6CAzNPRR13dGoBTqaOm4PKdCPnIzVXA/ZMq3V5ZPWifDAhXNLxs1F3FDqoJqYl0C5VkCRuZTBojPjK41GOFE1t4PIwxMdWzs0+MwdJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qJ2H0SGcDoo0Txi6VZ+WQ4mAu7zqiMwKvLd7vU7DBQw=;
 b=dwtVcsL91+8ljVttonTeMjXj85V7shaWtm4x0j33SU772fzoFll4hwcbmalwiL/Lw4h8Nfg/ti9PfCyXVwm9+Aibk55q++287Xe94PJX8Vrd2PEu6C4LCyWpAkbSAzQ8Nr6P1mHq5Ailz1Ps8rKb2+EUQMuLoLSGn5ZBkzwTC8Y=
Received: from OSZPR01MB6600.jpnprd01.prod.outlook.com (2603:1096:604:fc::6)
 by TY6PR01MB17476.jpnprd01.prod.outlook.com (2603:1096:405:360::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Sun, 20 Dec
 2026 13:37:03 +0000
Received: from OSZPR01MB6600.jpnprd01.prod.outlook.com
 ([fe80::51b1:d25f:dd38:52a9]) by OSZPR01MB6600.jpnprd01.prod.outlook.com
 ([fe80::51b1:d25f:dd38:52a9%5]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 13:36:57 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Igor Velkov <iav@iav.lv>
CC: Andrew Lunn <andrew@lunn.ch>, Russell King <linux@armlinux.org.uk>, Heiner
 Kallweit <hkallweit1@gmail.com>, "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, geert renesas
	<geert+renesas@glider.be>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	Chris Paterson <Chris.Paterson2@renesas.com>, Ovidiu Panait
	<ovidiu.panait.rb@renesas.com>
Subject: RE: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from
 phy_resume() to __phy_resume()
Thread-Topic: [PATCH net-next v3 5/5] net: phy: Move phy_init_hw() from
 phy_resume() to __phy_resume()
Thread-Index: AQHcyoTCwk/y+FOuVk2TB1SqOfN5wrXeu0yAgAAsRFCAAP1L0IGE70EAgAKkHsA=
Date: Sun, 20 Dec 2026 13:36:56 +0000
Message-ID:
 <OSZPR01MB6600327E9F971ABDDDBB70E6865A2@OSZPR01MB6600.jpnprd01.prod.outlook.com>
References: <20260412140032.122841-1-biju.das.jz@bp.renesas.com>
 <20260412140032.122841-6-biju.das.jz@bp.renesas.com>
 <b3521be0-c5da-45ef-b6bd-64e4a7b97966@lunn.ch>
 <TY3PR01MB113462DBCD0E25184E2B1630186252@TY3PR01MB11346.jpnprd01.prod.outlook.com>
 <TY3PR01MB113463FB20FC50C03F10A6FD186222@TY3PR01MB11346.jpnprd01.prod.outlook.com>
 <20261218-230435-re-607e91e0@iav.lv>
In-Reply-To: <20261218-230435-re-607e91e0@iav.lv>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OSZPR01MB6600:EE_|TY6PR01MB17476:EE_
x-ms-office365-filtering-correlation-id: 315f50a9-82c6-4ce4-d40c-08df5e9e5131
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|38070700021|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|261026140227099003|261009223027099003|4143699003|56012099006|11063799006;
x-microsoft-antispam-message-info:
 37USoaG/ptYBYWt6IB81nNG80bxxf05mQYfnpoeIXo69ahYAEK21lrIHvrGdYTMvYAsxlL4OifYuV4HcSc4szRMiZCg644Ew2qiHWXqAnFjrhL+n14324I6U4hYnzyMqLU8fibUyMTauP4oxz4wkIqNNfVLJARJwZBsUGZEiVSDr1U3lxR4MB/Sdojx0R1DIWLiF9JW+8zjJjtK2AoNWbs3sDJcrmvYlar/3nNjN9qKFhB4VNQokvi1rnNMbNZndmYYdd2VjpsLBME6+yxDxh9uVvbwmaHEu+eAoBe5izkb4IeSTHsJ3jJo9qP48U3bs4jtG/G2Oc9kapAnD8+LbA/VWGhhYrmT5Q+K+UO0KTDQ4p+MrPCob/IxsnXj452+IANrueLDZdPWXjKSoZFmUaJghagAg1amDrujQqtXCjv0vef/I3/ebiFanGzDUEwFU/K8jTp8YAFFcxTwLfe+3JDFE938Q/r9tAeF7Tr8Y73lThIgUmVw7yK0sXMr23u+aiTj4N/a9wDJssDB50jJb8ZveoD5fgDm6vCSqIPI+/J9HeXqkYaYb4AiXsEMJL8+qqv0mTTam7T1lsmmIxn2DtAI1sxNMABuqfIq0MvXfxICCzIYJE25LSAaxW3B0bdmmzv7pWl0SN7yUti6Zsbc+snnuxmp6od6k7S/oyio2XfRQrKBCFU9uV/J7xPH1psG5
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSZPR01MB6600.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(38070700021)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?a1hZSURDZmh2TkdvYnN4NzhFUEhza1MrTEJVK0Yyd3FWbWRjNDdraTlYdEU5?=
 =?utf-8?B?N0wyYTZBclE1RVJRUzBHM04wRktuVFlMZjZnbHVDZGlnQytZeVVGVE9VZS9l?=
 =?utf-8?B?NkwxdUxld1BRcG93TFMvRzdFVjlSbVdldytGZzlTYVJ1TXo2ajREaFM2S2FI?=
 =?utf-8?B?K2hIQm1OYW1RTmFjVTVWajJxc0NSc09rT3gwUlR0cmd2d0NQOHFjdVlyNndE?=
 =?utf-8?B?cDlDUlcyNVpWSTRGdTd2Q29qTlNKTmpEc0ZwazRoMzJPamxXWWY2MWJPM1M2?=
 =?utf-8?B?WHlSZnZYQ2NHWStjekdwcUVyYkVhTGREWkpXUUdwV282YWlCQll3Zk84QU5v?=
 =?utf-8?B?blplQkFsekdvYzBCb3hKeUVvWWVObVVCZzBxYmlTUnhrNVlycVlUUnNuMEVu?=
 =?utf-8?B?ZVlTWHpKNmlkU08xQ0dUaldVWms5a051U1h2UmFNV1VEcFllNmpDSXl0alk3?=
 =?utf-8?B?eTEraUx4TlB6aDRJbXE0TEtTMFRKMWZVSVdOZE1aWm5nQUdGNFNFSW1SU2Jn?=
 =?utf-8?B?b1ZSLzV4OHpSWEo3M1c2UEpabUpyVitwaHRCL3pwZ1NvbnJTbDNaVGs5dnpq?=
 =?utf-8?B?Q2oyYmd6SjhVTEhJV3F5cmhmbTJhWFVvOGtyL29pc09xZVR6Z1Y0WmpiOWQw?=
 =?utf-8?B?WjU0VkhpZVhsU08wMmpnMVZuSWpDbjhVc2tWa3RDN2FOT2pKU1RWejNrbmUv?=
 =?utf-8?B?SWZwdGJkWXd5bWhJNHZsVnlKUEQ3UllYWmhJcitsTS9EV2NUM0JsR0UvbVdr?=
 =?utf-8?B?RTNHZmRvcm5vMytiQmt6UUhPUmNvNGFOdGN6UFY5MHBnU2xWT1RjU0gzUDN0?=
 =?utf-8?B?WWNKbXA3Q2Q2eWlpRS9XMnpKWStjU0RNaDNSczBCeVQ4ZENJRkhVdzI1bzRP?=
 =?utf-8?B?bWtWL1NlNWJDY1hNZkN2aTJhQ2QvbjVzQWpablI0UXh5cTNTYlhFWUtUQ29j?=
 =?utf-8?B?WHFLblp1bGs5Lzgzdjc2clZZblJNcHhyM01FWENiamVMai9HdWNDZm04RFpE?=
 =?utf-8?B?UTVBa2RESkRRZkZlSkFHWHU5b2NMenJZaTNqb0MxNjF0VWQzdms0Ry9IUS94?=
 =?utf-8?B?LzhIaFRSU1ZxWU80RFovUVEzQ2tKKzFjS0llam05M2d4TmhtMWVZbjVUdW9K?=
 =?utf-8?B?Qk5ldUdiSVRLSmFPaTE1VFNVMUNGVmpuOGtVbjRxTFZxRENab1pLamVFUnZW?=
 =?utf-8?B?c3Z3TFRkWE4vb1AwUGp6eER5ZmhZdjJIWjhCNzBDaGI1NjBiMVo1RjBVUXNy?=
 =?utf-8?B?K01SZkFLcmhZSXJuQVU4RzJOcmdXYTdvN2IxU0x4ZEgwVWgzZG5CRmIwY1dB?=
 =?utf-8?B?Q3JCZ0RCRUFZVjRxSWJHbk5oNGlTV1BZTHF2SkI0akpMQWdoS1dEejZJSFhi?=
 =?utf-8?B?TkVLdHJwQ0ZBclR3SkRPK3g3c2FlTXJ5TlhXVExoUGYwVUhCQzBKT2s4Wk8y?=
 =?utf-8?B?Tm9wUWd5dnpVYUc0bmMxemZzeERTQTdGZGJ0VkdaeG80c1IxZGRtQ2I3K2lj?=
 =?utf-8?B?cWx3Y3N4YXZNdkFxMVd0R3IzcWtBLytSeDEwV1FDUGtCMi93M2JBWTdtSlJJ?=
 =?utf-8?B?Y0NCV0w5NjdyUXdDSDNUekJ2aEV0YjFqc08vL0FkQ0RRaWkxdHBjUUU2dDYv?=
 =?utf-8?B?T2E2MC9jRklxSmlScDdicW5zS2d1OElhbk93TFRyV0VNekRVOXNQVlZrcWVn?=
 =?utf-8?B?RGUvcTUxNFYxVCtMNWhLSThNZVFrMFdZZDNGK1JDUTkwL1pxZnB0dFFxWEFn?=
 =?utf-8?B?a1JrN0hva0d6M1BQcmRmNDluMkhxNUNYK25jQ1FvRUdtaTZTd0dIZjZ2eGZ4?=
 =?utf-8?B?L0tkT3pjZTNDSlpLelF0NVljbDNuMGJZVm5HQjJSVU5ERzllQUVaL1FqRERU?=
 =?utf-8?B?ZnZUWDZwR3dlTnk2RzhHRlBWejRUT1NTZE1XcHdhd0M4SkV0NThFa3E3Wjcw?=
 =?utf-8?B?eUhNbkE3UGt1VkJqaVNJWXZxZWxNcng2bmVUWWdOL3B3M0JSTXEzOEwzbll6?=
 =?utf-8?B?MzVxT2FDRm0wNUd6NGpnNDlreW1sODVXQWowTEhzYlZFZGZqUGhjaEV6SUFP?=
 =?utf-8?B?TFpHNVZCQlZTREJQYTdUbml3RlBTckxCMTZLeVRCWE81bEJidGhvMzlFNkMr?=
 =?utf-8?B?YU9iUVlXdmFOUDlkdjJ0WjhveDdKOW94Rnh0STI2eUxmTWtzR0FPYWoyQ0JP?=
 =?utf-8?B?cm42Ynk4dngwZlQ1bUZQeTVuajdoaEl4ZFo1bjI4OWNRYXZwUkFTazYzQVQy?=
 =?utf-8?B?WU9rSGVHTVVUMjlNdit1NGFTbFkvV2dtL1VCOThheDZKQVJwVXQ1RWVEWi9u?=
 =?utf-8?B?ay8xTDhCRWtXMlI3OU42L29IQmJYZTVxdTRENVVYQ0JreTk1anRSQT09?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSZPR01MB6600.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 315f50a9-82c6-4ce4-d40c-08df5e9e5131
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 13:36:56.9840
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Eww40DYgNjcuz6k2z5ML7lX+j/iB0K2nH6LbYIVrjisOOEGDTfFUdGy8VSHyDUp2fvhAIpgBbKl4KhkJ1IX5cpQQLqNrm22fKC/KrCvkN5k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6PR01MB17476

SGkgSWdvciwNCg0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJZ29yIFZl
bGtvdiA8aWF2QGlhdi5sdj4NCj4gU2VudDogMTggRGVjZW1iZXIgMjAyNiAyMToxMw0KPiBUbzog
QmlqdSBEYXMgPGJpanUuZGFzLmp6QGJwLnJlbmVzYXMuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BB
VENIIG5ldC1uZXh0IHYzIDUvNV0gbmV0OiBwaHk6IE1vdmUgcGh5X2luaXRfaHcoKSBmcm9tIHBo
eV9yZXN1bWUoKSB0bw0KPiBfX3BoeV9yZXN1bWUoKQ0KPiANCj4gT24gV2VkLCBBcHIgMTUsIDIw
MjYgYXQgMTA6MDAgKzAwMDAsIEJpanUgRGFzIHdyb3RlOg0KPiA+IFRoaXMga2luZCBvZiBjbGVh
bnVwL2ZpeGluZyB3aWxsIGJlIGluIDcuMiBjeWNsZSwgcmlnaHQ/DQo+IA0KPiBJcyBhIHY0IHBs
YW5uZWQ/IHN0bW1hYyB3aXRoIGFuIFJUTDgyMTFGIGxvc2VzIHRoZSBQSFkgaW50ZXJydXB0IGVu
YWJsZSBhZnRlciBoaWJlcm5hdGlvbiBmb3IgdGhlDQo+IHNhbWUgcmVhc29uIChPRFJPSUQtSEM0
KTsgSSBjYW4gdGVzdCBhIHY0IHRoZXJlLg0KDQpJIGFtIHdhaXRpbmcgZm9yIE1hcnZlbGwgZm9s
a3MgdG8gY29tbWVudCBvbiB0aGUgaXNzdWUgbWVudGlvbmVkIGluIFsxXSwgDQpvciBpZiBhbnlv
bmUgaGF2ZSBiYW5kd2lkdGgsIHBsZWFzZSB0YWtlIG92ZXIsIEkgYW0gaGFwcHkgZm9yIHRoYXQu
DQoNClsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvVFkzUFIwMU1CMTEzNDYzRkIyMEZD
NTBDMDNGMTBBNkZEMTg2MjIyQFRZM1BSMDFNQjExMzQ2LmpwbnByZDAxLnByb2Qub3V0bG9vay5j
b20vDQoNCkNoZWVycywNCkJpanUNCg==
