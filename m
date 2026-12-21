Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797818456;
	b=SDtmKFZEncV7Uj4tWs+AA59JBKyhmI2VgwKTNAOjTcNDVFgZFf8ZN7t3wQdRS1PvVC5z
	 r3z8Os8n/lk8cHoU0Bwm+4/xXKuzNxKP8oxrLdT6Vza79qHgQqb0Pwq7P6IHTKONjB4iJ
	 yGqvR5ieI9f6fUKOKRXTLzBCyLTLIq+6HWahfj7bAu9524VEJULnoRxuxvZojTeBfxD8d
	 cvbOLsK0q8CkCMKJXvSMv/QkE3C80tIVgeoQTdAEmBnjSYUj/ipVMa32qa12ZbKYgrgPk
	 ktDpsWyw076J2P1L4QBx41riXqPMm4cWqr/tEGuy1DIqinbGs96us1BFMRm6K1aV2aA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818456;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DeP+MTH27Z0vGf//NLEcy+zQECNRpXam9AoraCXlRPw=;
	b=dnBHE/GReWQlo02bzEaSjBfGyBwyRzSobv+MJCy1gUBPecCWGUn8UC8kv79kx428UCFf
	 ur1xFC2y0/HJ9SDZZdDNvx4pSRNj8lPO7Tbosa9p+gZxjXDhc8NfZrXkkZfdpgTvVbyiZ
	 39PqdzA+y6g1kg/MKQuGlWikMCbanGYY1FoAONlzZQ306r3wHTG14N8UBTn9j0B+OaOVx
	 QfQVxdpv6gHhzs/klHncTT58/w84C0w8u3mxytS7ciKmK9g2t4ek/zV+/AxaWbvvftOdY
	 PciZBtQaKNjfxvGr8Z4BqKVOtxwfZSGsdij1FWerckaa+6BmJYwh+8CqU/66RoCmoFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=FIDVDlbc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.44.138
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazon11023138.outbound.protection.outlook.com [40.107.44.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260FA606A31A;
	Mon, 21 Dec 2026 02:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=FIDVDlbc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RPtNmpnJvL1veZI34v8vprGejdieLUfo42ny44CGN9DGU5E8ltRySRc2xIkLTumVFs1BKuB4ClEIwJGZYFd5mYry+W+51RYivp7kc/q7kDvn4YzJcYPMZPxig4zGb3XsNWajUPWkOWi3vM98rDoiScbMnvCkO9kO7XyRD13ibCBpQq2aVc/Yahvd9Rcbe8J9KTx7MSPMQ8bHqbIyX10G8BjNkt5P93QSxQ6y58LiHfDr18DHrkaT35HYSH4Sc7xGKOj/O3uR5o+xMiKeQ7zUCVLReguz1ZOb56YX/5PqFDZupzqkB6AkEtFbPrTOXABqJrYf7syry1rLRmmcCrrxoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DeP+MTH27Z0vGf//NLEcy+zQECNRpXam9AoraCXlRPw=;
 b=AZqrEfhZLPpcYCiP4Dp9dSMOfM6unKB0559WrOGdZAaIEq12H+J9pMtQ+aBrX3MFRLfHypvTEIhB4do6YHLIjjPn3geT7dXGr93ZEtaU2kAXwF9uWyx3HANqAKjDAg7Rr99YK66iU9nt3TcrYKkxpJ3Vl5+5Rerh+HZZQLRt49mgPr4l2annfkPmfSFCB+4tWUw33rr0Qyo3FX1StG/9clgiJnho51h+jeum/sC5rykEhJKuFLDblwaJlA/dR2/f1GOfq/xdA/csujXmCEkIMnXDBRNXzzRnLITySG2PCSWRQJ5pj01i7U0eKOcw+35Mh2JL2Vdnl29eTn5JVlr9ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DeP+MTH27Z0vGf//NLEcy+zQECNRpXam9AoraCXlRPw=;
 b=FIDVDlbcjzGP0fBKTc4QGv7b+PxCBkVXHCjQQibYeed3R4wm6PU0aUrVLXYUYEPqghvC+2g3GEzk9Sz+YHWoFXxQ1hX/iMFvKwoCF+pXSm2gmLcLWPW5YvtA0ZP4nv/MZ0djCw4Islf6jssozYmgJImzO0ntNaHefvarbmkxjXySxexso6obZfKOTf0MJcpi7cQLUfiE+t4Xtp7h7tWaW5Mb2/COlMJgg7103+PafMhUmubVK98XSp8LQK08tvcGwpCmztCbBcHkdMh9qBko76ZHOhDtvJ5SxYriOAigjE45Mq4rjqqswFDuHGADhVElkc8hkQDcmBAn6mHPwL2lkw==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by SE3PR06MB9242.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 02:00:50 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 02:00:50 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: Jakub Kicinski <kuba@kernel.org>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, Po-Yu Chuang <ratbert@faraday-tech.com>, Eric Dumazet
	<edumazet@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
	<linux@armlinux.org.uk>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Conor Dooley
	<conor.dooley@microchip.com>, Andrew Lunn <andrew@lunn.ch>
Subject:
 =?big5?B?pl7C0DogW25ldC1uZXh0IFBBVENIIFJFU0VORCB2NyAwLzddIG5ldDogZnRnbWFj?=
 =?big5?Q?100:_Add_AST2700_support?=
Thread-Topic: [net-next PATCH RESEND v7 0/7] net: ftgmac100: Add AST2700
 support
Thread-Index: AQHdhreGMNfFBKBHzES+jWy34hdz+rdjS4+AgAOEKDA=
Date: Mon, 21 Dec 2026 02:00:50 +0000
Message-ID:
 <SEYPR06MB51347223556CC419A4B42BD89D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-0-02c08cf464e5@aspeedtech.com>
 <20261218121517.325ffff0@kernel.org>
In-Reply-To: <20261218121517.325ffff0@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|SE3PR06MB9242:EE_
x-ms-publictraffictype: Email
client-request-id: c61a8265-def7-4c8c-962a-0f1319095891
request-id: 9020d465-6649-4e6a-9310-08df5f063cf0
x-ms-office365-filtering-correlation-id: 9020d465-6649-4e6a-9310-08df5f063cf0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|4143699003|18002099003|22082099003|261028144727099003|261022105027099003|261026140227099003|38070700021|10067099003;
x-microsoft-antispam-message-info:
 cRRnoGSfyu+WTTbGLGeFU1GiKCxDMAQ2oEhBYXFtqEJgeTGoFyQ5VpS7AE4ZHTg+AasRJ8zxix73IRAMI+UO4xRBqgBOlEi2aDeWeIDX8eARaZ9jb7gY4VDxg1YV2av0zZfuiLo13xdccsYK3o1xf+XigFQHvdO/DntZMct6PYl2nkf7OpfIJOx9HBGVT3OCKgvHeflGvoNxbLoESyTEv6f0TPq6AMYvMEEaqjJOBOn52ffZbfgnOsmGz+NhsLrx2eb8tc2bZhbT5JA7PUpw94Uc5H9v3xqlLyKxuEr0ZJkAOwQTqelFMdxELjzsPr7Yf8E334UGcKPyYsI/yp++KOCU9lNBUU99T772W2dVuO3GC3CTpswkDExQaIgtITUUlAupnM0RwMMxOANEYHw5XpTqtTpfL5XSwE16S2Bm53NfC0RDNEdZ42OtkkQ+8YuaLITwitt60SKGeHQJpLH5Xgw+aT6q17u3IJBO4EKdxfGyyRtmJ1FXp2zIJQVOKeso5zhYKUiL+Y5QQU9URAIq+Q+AhE0X51kdViAHXykXmruPMhwRebJ6fhZtaGgMs8yBk1q3+NfYuWMeiunRGoU5BVrmhJZ2ZBGLLAZkmimW798wlvpLd94zGShyhiarZNsR47r8O0+HDSrNxmZlQnp4fHC/S160OHbyoRytCH/LQaCXZL7oaeU8ksG78MyMZOjnFNCpl6kzub7QbQyyT8xpXkZR9tB+PrksCJPm4ZEuPrs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261026140227099003)(38070700021)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?big5?B?dkVobHNmMTlMcXRjZHBWc2NyeEJWdTdidUxqR2VheWVhUFdmbmwwT0NFWkhlQjFp?=
 =?big5?B?UWtNOTRFSWdSSUlzQ3JqU1UyRmNKUElCcDlqRjUva05xYy8yeXVWVVI2eS90blFv?=
 =?big5?B?SmUyT3FZUWc0SjdRWG5VcFVWMVBTenE5ZmZpTnE3NVlJdUthV0wwTVF3eUJwVDY3?=
 =?big5?B?dkZOY0dNQXpOZXRIQWtDbWIrbXhoNkpRakI0allpV0l3QXBDTDl0bTR4QmZzV2NV?=
 =?big5?B?ZG1UY2xTOFcxRSs3RjBYclAxTFlRQU5kV3NKdkNmR2IzbCtZR0o0WGJUR1F3QjAw?=
 =?big5?B?Mm52cHVLa1d1dmhsZEdyaEMxa2swaDcrZEVud0UzZmc2N1N3eitOYlB3NGFMczFE?=
 =?big5?B?dnYwc1g2VjZ1cVNxMWphSjc4RnlWbzZBdmlTdzhBZFFCWFNUcGNUaXppUUNjcE1s?=
 =?big5?B?blc4ZERuM21wNEFSUGFqcUpXZ0VyNE9VMUlGVWF0dFZROWtjK1lBWmZzM0xlNWl4?=
 =?big5?B?c1J5RWttNzlIK2dtbVR3TSt4ZTF5OExJbmdNa3ZrYm05S1NjdjJZMTV4VjJnTG9k?=
 =?big5?B?QXBzZVM5RFU4aktUSGt1OWhBa3gxNjQ1N01JVU1PSm50Rlk5MmlHN3o2SlplbUZ5?=
 =?big5?B?b2I2ZE5zMlZRU3dBUHZGQVprYmZwRkhHV2RmekdRQ1EyakM1L1Nud3Q1TXhGMi9k?=
 =?big5?B?Q1p2cE1MMmxWR0pMU0xHSWVXcldneG1taXJEb3lNY3VrcVlJODhORExjS0tGaFAy?=
 =?big5?B?MTBCUXU1eWR3SFJtb05qNGEwUWZUbWUrSDF6TWlRZFBHZUlrSUJZeW01Z2JVVjhj?=
 =?big5?B?WENOaXJDb0R3bGhTMjJyOXZGN29vSXkzV3JrcXBZYkZVSDVhRUhGd1lFZGVOTXZH?=
 =?big5?B?VUJIaGFTVkVGZFdsTTcxQ0dMTU9Wdk1ialRXUmNiZC9zS3JIbzZWVVMxNHhJL1lj?=
 =?big5?B?V0FXTHdWSGo2QWRDc25XZGlhM05JeGJ1MklxQktzWThWeWN5TXZISHByQ3BkZkZL?=
 =?big5?B?T0s3MnlXSVBaclRxaDI2RDFHV0VUUFhjMW9ZODlZelBjeG1EbzljMWo1ZUNyYS9F?=
 =?big5?B?V3VKY2tOKytrMXQ3SnFsdGttNE5xRU1NZFJQUW5jb2pTa2wwL2pTYWZGdFp0U1Z5?=
 =?big5?B?czk4TnVGeUxVSjVkVytrODBRVU1Bck5YdFA5aXBUdXQ5dFhQaUp0N043K2tzQWY3?=
 =?big5?B?SXdRdzhzcHlkYXI0QUN1Wk9aV2tGNWpRL2JGamE5N25Yd0diZFp5bWhBQWdVb1ZI?=
 =?big5?B?Q0NtaFJ4WThsV2hVSDd6V2NVK1hvRlc5aWtkWDJEblUrWS8zMTZmS0xTMTE1R1Mw?=
 =?big5?B?SEsxNFhEbkU1a3N4Z1BjMmJ0VTNCZDEvR2FBSTBMa0ptQ2tWb1ZuREs3MWVVWG5X?=
 =?big5?B?VFZYRU5IU3IvRmEvWTZMVFdwTUkrbDVFbmRzZDZIWk1EMnMxTGdxUjM2NUtuRGMx?=
 =?big5?B?Qm1PSEdrUUNFTHZJYUU5OUpzRldWQWFsaU1ON2w4K3E0VWR1M1dTeVJvbnVwZ00y?=
 =?big5?B?dUVYRi9Xb3VKVGpqbGQzWmxJajJaWWI1czJQcklOOVlWWWUyRzZ0d1I5dm01MnN0?=
 =?big5?B?WnIwMmkyZEF1M1grZ2xQa0FkZEdOeHBhY2RvdGd1Ni9nUjVoQ3BtWkkvTVp4cG1X?=
 =?big5?B?RFB6R0JXbXBBMmo2bVcwV05xKzFPSWc1eks5eFRpRzB3TGNvOWFaVzdURlpMN0sx?=
 =?big5?B?MU5NSjNYZEIvODlVd05KdEZva0ZTV25KL3RreFZqYlkzT251QnZ0ZFhoMXBFcTE1?=
 =?big5?B?eXpPaEUydEZuZVc3Q0k2Q3pKTTJGdG96SE9CSEhaUUtsRVp6cWJxSWU1WVpMZWdy?=
 =?big5?B?VG0ySmtIdXMrS0hlQ2wwOTJRZWYvdktaSVFIVUsra1F6VGNWS1dtOGNSSzRVcUlh?=
 =?big5?B?d0JQL0NTcWx0YUgvTW4xejdEZERNekRFTkY2bitCUnk4dWo1RXY3eHhnKzJoUm1a?=
 =?big5?B?TGZJZDViSHcyWW5SQ1NEbXg2N09RamNqZ2tFclFlLzNZeFBWRDhtZGJNWXlnU3c4?=
 =?big5?B?bm83NDNobHIxamFvS1VRa3lJbUZja3kxai9zZkRtWW1zeUsraFVTVk4zNHY1d284?=
 =?big5?B?ZGMvd0ZmVmJ2Y2toZjdrODMxR0NXWDgvTk5RT0JTMmE3WGk2OXhhcVc4SERremdh?=
 =?big5?B?ck8ydFRLekRJU3p3b0FwWkdad3NmTVZ5dmYwWHhvSHpJSHI3cUpHMHRWSVR1YVpH?=
 =?big5?B?NkRUdUp2RUp6bFJiNnptcG42ekNXQjRSRDVCTGpXWmJsVU9nSS8rcUJRV3BFalR1?=
 =?big5?B?YnVqbFIzUG4wWmZmdGhsN0dQMXl6UT09?=
Content-Type: text/plain; charset="big5"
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
X-Exchange-RoutingPolicyChecked:
	mFip//S8pZhkDUA0P4lYRWlGLW6foIcW+wCWvay78oqF8rAOukHEQNnIg0S0zp47j55Cj52r4jZQf5XPeX+RebtyqaDpD5RFqWTqDtQowpnIH6wzlGKHYoQE5S6n4V+X2HbcfMTxXBxu4R/7EtiMwhUGa7t6RsAvtnkX5Qdr+JgJ2hR87PyXO1lLmPlPtGKluGz8k8kGuasVy0ikPiYf8z+fHIzfdHbFdelh6Tcz9yW5/fYAvvOBkJa5r1MVPwtCuLXqvQXpDLCt/nO2gLAW1buxCM+OoVaCGNEHHkb0vWtO8BtSfXrtOWHvL9jJP1uRmWkEizrOu3dG81Ua86CE2g==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9020d465-6649-4e6a-9310-08df5f063cf0
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 02:00:50.6349
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iAp0XMAxbNN2ofLaY7P8lB2LXTtginPd3Axy25oC2v11BWGxuuNtaPc6dA/EJOBOvSNTdGes3pAhrrCKARgqJBr8qK7qiUxeo/bMp0mnUPY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SE3PR06MB9242

SGkgSmFrdWIsDQoNCj4gWW91IG5lZWQgdG8gcmVzcG9uZCAvIGV4cGxhaW4gYXdheSBhbGwgU2Fz
aGlrbyBmaW5kaW5ncyA+PU1lZGl1bQ0KPiAtLQ0KDQpUaGFua3MgZm9yIHRoZSBmZWVkYmFjay4N
Cg0KSSdsbCByZXNwb25kIHRvIGVhY2ggU2FzaGlrbyBmaW5kaW5nIG9mIE1lZGl1bSBzZXZlcml0
eSBvciBoaWdoZXIgYW5kIGFkZHJlc3MgYW55IHZhbGlkIGlzc3VlcyBpbiB2OC4NCg0KVGhhbmtz
LA0KSmFja3kNCg==
