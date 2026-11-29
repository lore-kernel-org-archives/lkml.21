Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795971033;
	b=Mk7eVNnpR1xvLrcRebuhv0ve6K6wMAXZExsYDLFRr8/678M0afO1bK5910KjrDACm8UA
	 ossZZ0KolnVfrVH6jYozU9ete3hHMFDelZEKug0212sJIpvQUyfPki2jPRvwpP+ezdAhc
	 dZGrZdireBbrcg7SZNJ+nheouP535QU6rtP5SSJd/zpuRTTAjfzSrg0iSEebkIzawYFWg
	 o3CnIM2sYrGtak1dY0ZXeYsooYgAslw6VdVTuIs2aFJsRyDdBQUTJ7szriA7jaXX6DjV9
	 3dxX/eCiaKq5xqrliUnegpVCV04xmQlyoqxy5GElg8MhzNDLpkVJfDCAdSAGrT+KY5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971033;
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
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=R7UVOnyndNVNCjF5n9pi79VhiNKl2iW8a0ubXXwn/Tg=;
	b=3yxazyp1M0AFWaX6L4W7+0HWFFH79mcg+Rky83whEHWf2DZ4cqNWh1buSaiALFXiRCNq
	 wlZuD6Hf8KEJWLFjlOQHlTtKkVX8DkFheoiG7jYqIIU0Cp8tj/N3AAtcL3bWxlvkpbGqo
	 jUSnr1bxPnQhaUljphu2D5J5GdLHDB3q8ntav8zyML+8mkry7Z1KpY22sGj8+oRrEHsxg
	 eJmyEwbdszw8o5Yad0rpD7CF8zC+xcbuIQH+7JLvWluGDu/pLHM3b+Y6eu+NUKXYb3XsS
	 R4mUGWmTtSzRMXSby1bVX+ZTn7E16f/xrqd3ZaGNJONAUqsllfqwD76QBygFPSRH2EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=hvlxU819;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010055.outbound.protection.outlook.com [52.101.84.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C04606A31C;
	Sun, 29 Nov 2026 16:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C04606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=hvlxU819
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UABlpyziRkfTeCwkFpBM1g6umAjh6yZRsAj/mAAXcoXi0drJuhzE4JIIkL1NpLejvpVR4L/qilDoIGmKjbGP9mXfpYDlGzU2CgIeshF42pmyheuURZx4XjxUKvjuUQy5Q8Suv778k+qn1/N+S6bNmg87KmRMVHh7X8eGVYNgJmi24A5+j68gZrLo7sQ8wMD//7aO+Rcm2XfG+H8kjq45ropCUVqpXVSIY/6WPjhWo80Qp/jq/pnyCcv2OZTRbTsGu6Qj4Bzk4gLpogWOy9yyxSjcNPeVD/9+DtSWsOE7znVqcsq+ydYjSbMtXnrKANPPJwbd8JOCNwlmrU7XcMplVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R7UVOnyndNVNCjF5n9pi79VhiNKl2iW8a0ubXXwn/Tg=;
 b=F2WXmDePqWS5ChRnDdgQUo8uT81864tXwDpKd60xws0j/CEaDCPjjxhUmWgYCYH05QcMibLAiJ79BhVHex1eexOVnBA4bfls0C47j9dsw7jsm9UJuA/L9THpXK6k2GUdTT2D94i8/NCtBUcqf4xQNNxSZ8lqDN/GdNmXQejhjgTyE1dR8au8JwoeW/M1LKH0BR14fZP8mL6szsCR7MAUpyz3BxUGbzPuU9GscX3Z49CEzP+k9uhIU+FtX2S60haVwOxvf6Lz+DxJMmk1ieRlBxkecA3MKgTr4fo5oS1kk35pEXupzzfyXYRHcOX3tJdCa32DHexY14/JxlcF9h/BoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia-bell-labs.com; dmarc=pass action=none
 header.from=nokia-bell-labs.com; dkim=pass header.d=nokia-bell-labs.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R7UVOnyndNVNCjF5n9pi79VhiNKl2iW8a0ubXXwn/Tg=;
 b=hvlxU8197gok4BFpuCxzY51Kp28gAhcPuY5fQF+FMI2qRuqY88etSB94Kt/sXJ8GGOV5nINmmwqs/15mxdj24oOkRwJpIZwkQmTyilTnxqiNgiahZTleZ0RH6srnAM9tSBu4nGbEuN8xbSZg/no42B5BxYgnHoGFPugIbQjiowFTsmR8KoQruzv/q9ohC4M3jHvS8JvsQIR4HpW0yYD9wwfbie7zljs+Mv0XPt9v7dYkL6A1sufgTongKjZHSahB7+oxK8GD6lWTe3eZHHSwb6SJSs7dvtbrsMHPiaA8M/8jyy0uSSBnxFr2dKY4ZaSWE7gOu3i7oA3Jya42mz1jnQ==
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com (2603:10a6:20b:55a::8)
 by PAXPR07MB9604.eurprd07.prod.outlook.com with HTTP via P2P; Sun, 29 Nov
 2026 16:50:29 +0000
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106]) by AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:50:29 +0000
From: "Chia-Yu Chang (Nokia)" <chia-yu.chang@nokia-bell-labs.com>
To: Eric Dumazet <edumazet@kernel.org>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"kuba@kernel.org" <kuba@kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"davem@davemloft.net" <davem@davemloft.net>, "kuniyu@google.com"
	<kuniyu@google.com>, "ij@kernel.org" <ij@kernel.org>, "ncardwell@google.com"
	<ncardwell@google.com>, "koen0607@gmail.com" <koen0607@gmail.com>,
	"g.white@cablelabs.com" <g.white@cablelabs.com>,
	"ingemar.s.johansson@ericsson.com" <ingemar.s.johansson@ericsson.com>,
	"mirja.kuehlewind@ericsson.com" <mirja.kuehlewind@ericsson.com>,
	"cheshire@apple.com" <cheshire@apple.com>, "rs.ietf@gmx.at" <rs.ietf@gmx.at>,
	"Jason_Livingood@comcast.com" <Jason_Livingood@comcast.com>,
	"vidhi_goel@apple.com" <vidhi_goel@apple.com>, "Mike_Rudolph@comcast.com"
	<Mike_Rudolph@comcast.com>, "Jeff_Howe@comcast.com" <Jeff_Howe@comcast.com>,
	"srichard@netapp.com" <srichard@netapp.com>, "Olivier Tilmans (Nokia)"
	<olivier.tilmans@nokia.com>
Subject: RE: [PATCH net-next v4 1/4] tcp: export CE count in rate_sample
Thread-Topic: [PATCH net-next v4 1/4] tcp: export CE count in rate_sample
Thread-Index: AQHdeFANksY71MBEkUmhX5vlSpdJD7c1u/yAgA+MwlA=
Date: Sun, 29 Nov 2026 16:50:28 +0000
Message-ID:
 <AS2PR07MB9123233B04C50C00BE23040CA34F2@AS2PR07MB9123.eurprd07.prod.outlook.com>
References: <20261119180143.2912138-1-chia-yu.chang@nokia-bell-labs.com>
 <20261119180143.2912138-2-chia-yu.chang@nokia-bell-labs.com>
 <CAL4WiirdYsiR9a2BtHO4MtPtJX3st48mtfAwTvzft5JuQXT59g@mail.gmail.com>
In-Reply-To:
 <CAL4WiirdYsiR9a2BtHO4MtPtJX3st48mtfAwTvzft5JuQXT59g@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia-bell-labs.com;
x-ms-traffictypediagnostic: AS2PR07MB9123:EE_|PAXPR07MB9604:EE_
x-ms-publictraffictype: Email
client-request-id: 796a23e9-f630-4f3d-8be0-612aa327c714
request-id: 3fbac7a8-6e8e-4712-8b9b-08df4e38dfcc
x-ms-office365-filtering-correlation-id: 3fbac7a8-6e8e-4712-8b9b-08df4e38dfcc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261102130727099003|261102123227099003|261026130827099003|261021133027099003|261021121427099003|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261022113327099003|261021130227099003|261021135927099003|261021123027099003|261022115727099003|261022105027099003|11063799006|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 StA9YLwH4ReVxcmpl1ZNCc2z98PWJnLlNdUAVkQfecSaUaorhrrAvCKIhLH8l5OHmVlGgxA0nwZ+P5ayepypxnRnKpXsXvDqLbx3EQRJ0lNgmNslFDGR/rjF/T5b9gNfiL623Gm+WWTXfTE42fZuNn5j3BD1pbhGgSpRBwOk1iGTBsixNGHqLTISkEVBmNDGWNhgJFmsWzNtTqpF+jsLQOhZknD0ZrtCmtjGRW15QA6fYy8JOIxF+62coFRZNI3EvlCb28i4+1ZqqCh/uKYqxHSoCl2htVPOBdq4P1pNbug/6G5WaSsZ0W9022huarhIIVxgZk4CZgMmNr/56pHIoe+0H/04pHspvQxzQjd0ne7TXnN/m5WyIJOBqO/FEWwTLj490LYvfIZ58Ephap8y0SiI4b5QNTkB0XyFlMea3Ysj4t8cikgZZskyMdU8x42FOWwm8OGaMUFr6ZS7LM8Cu8a856NZkwahafADn1YR2ts0Uy7II2aeXdXbv/CKiFaHQUlX0aO/8Jv3N9fv1TOZlYvfTx9WUeWgckO7YBpupIbLAGwugs+WckZ82QUMMhYVTsl0SI8lu9wmlJRnvR1WJ5hBjMJA/YAhOROWLRX+QVDGmfiaEjf/uNeY8k8BQBlqO3zyqOwfJXe5Ccs41XvXEkOAfs8wKbFGP8o7q/pUV3iUqQXPrlaCoHDs/IJzv07X
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261102130727099003)(261102123227099003)(261026130827099003)(261021133027099003)(261021121427099003)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261021130227099003)(261021135927099003)(261021123027099003)(261022115727099003)(261022105027099003)(11063799006)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dWM0Z1J4c2JJdjJQVFM5OVE2aTc1TEhoSXJ4eDN4QlJPa2d0bmc2WlZNaEFS?=
 =?utf-8?B?cHcvVlBuSGxraFVacmJtQmNWY2xwRUVkUjViZmlGTWtBQlFQcUZpeXVCTXEr?=
 =?utf-8?B?dU10dERXeno5ZTBPb0dMS3QyVFRQQ3NLb3htY29seGdGS0lCWk1wZWtHS3dR?=
 =?utf-8?B?bUhqQVJYWWZGbWJpcXFidUVwSC9JOUhGTU1yWUNjTHRKN2hoVHBLQk9NVHY3?=
 =?utf-8?B?emVXaFBwZU4wMGtjclYxSFVqbklPZTZqN0NBZ2pHOXJwa3hpY3Q2QXRoVW1X?=
 =?utf-8?B?ekxGdi95YS8wbHA1WVNWakhZY3h3NUVVNlMzTFNkbkVJQkhUMFdWSUxxUDR1?=
 =?utf-8?B?VHVUVGRTcERqamx1dWs4VG1qbGFLNFVQOE1GdEx6dFRNUlJGQ0J2MXRMWnE3?=
 =?utf-8?B?YU9pUjE4Vk83ZVBuLzJCVmluRlFrZmpzTEJjY0xuYjJaVGVPMURpTEZ5SjRW?=
 =?utf-8?B?Nm9KdzRKMFFXUXBKY01HTitHM3RvS0VKVVc5MUt3dndDU3kxSjJnbVplT29k?=
 =?utf-8?B?WWYvcmFtMHdqaS8zajdLUzYvb1FPcU9wWFNQTzFnVU1kSDV3Sk1ucHduZ25E?=
 =?utf-8?B?SG1UNG1aN2VsQ29ldngrYjIrNmptRngxNlppakh4QXduYUpVd29tYWRIV3Vs?=
 =?utf-8?B?MUk4bk01YkRXNlJMcXpXL1JReG9BYndKc3JiUU5McEJmZnFYN1ZGQThYZDBW?=
 =?utf-8?B?Vlp5alZ2R0xuY2IzdU12eUZZQXI2eFZkOVBUQlRyemtrM2dDQmhtV1Avd1VK?=
 =?utf-8?B?Y1JBNnAxbzN6cjBKT0pwZDNpMk1kbWZnYXR2a0R5akxjTUJEcUhka3VTYi9X?=
 =?utf-8?B?aFBTZFJjQUZzclgrb0t4TXBDQ1hQOThubS9vbjdWOWlvUDNwV3IwaS84Tmxw?=
 =?utf-8?B?VVh0ZWhYRG54ekh4SjlqbTU4dE1kcUQ4ejdnSk5taW1kT29XQ2YyLy8zWENp?=
 =?utf-8?B?bWFhcTl5eGlhVEx6aFNRNFlCejJIMUpvWVdDVThDQUg3akRBQ0F0MXZOQ1ZP?=
 =?utf-8?B?TU10TFN2ZTcvU2J5RFJCNHV3TEVwQ0cyVnlLanQxaGhVMnlFNFlxWllPMnRz?=
 =?utf-8?B?OWlvSUhLL0ZEQ2dhNFdXKzhhWnBLZlBqWmc2Q3BtMmhFNE52ckVBMHkyWVdp?=
 =?utf-8?B?NlEvOGpoZU1xbFhKWXNmcUJvemh3THA4OHpHbEhiVmZGUWlCQ1VnTHRmRHQ3?=
 =?utf-8?B?eVFNY291TkhyT0RZQ1c2aXNXQUJNd1JMMjJpUFhpRXV2QmNZS21TcUNXenRp?=
 =?utf-8?B?Vk9OcUhzbVdhWDBCZ3hoUFJaMEowMEhYM3RhVEV0UWdTWjVoZkZyK25EQ1d3?=
 =?utf-8?B?QmJpcm03dFFDQS80TEtJZGYxSkQweDRKdCtjWndTcHNSTStMcG5OSHJpV1R1?=
 =?utf-8?B?V2xsZDJHdjJzODFaTlFTQzBzRkJlUDg5cjhjeFlROEo2bFNjYmszdSs3dk1p?=
 =?utf-8?B?L09QSmgzbVRNL0liVmRad2x4TnpPVUJvbzdGN1ZSRlNWblE2Ylg1UDhka0JT?=
 =?utf-8?B?aUdBYlkvNi95bnBWM2dGdzVnUFk4WXFrdUc0elFGa3RWa0MycXd4dW4zMFJF?=
 =?utf-8?B?TkxZdWhpZ3JQTEFhQ0srUmplcmtQOERhZE1PS3JRZEJnUlhkZVA0emVYVmw5?=
 =?utf-8?B?WlI2V0pPSVlsL0xZcE1HUVA3V1p4bVZZMU9hbGlLR3AzWUlKMzZWOGJFZjFz?=
 =?utf-8?B?TDVXZFl1WkIvY0s1QzZFOGVxbWZRK2lnR3RaQnZLRDZqVXFkckNiSUliWjRC?=
 =?utf-8?B?OE9vaDFha1l5QnlFSjFYWXVGWVdJeHNocTZDRkFTSFRaOUpaM1hBOVBHREVz?=
 =?utf-8?B?LzF1WmFQYlB3OVQ1R29zRURkd0pFUTdDZEtFYTZlc1oraVRGUlVvMTAweXdu?=
 =?utf-8?B?QmZyaDZVakxLZThCa0Uzb0IyQjVFZW9MNi9KemV5QS9QRXpSVlByYk9VWnQr?=
 =?utf-8?B?OU1vN2JZT1VrNm8xUTdXWXJva0ZuOGhmSWhUbVV6WlExWm54VXhuTm52NWhq?=
 =?utf-8?B?akp1RWF5SWxueDh4U01ZRmRMSENzVnV2RXlObXhtS1FRdHdOd1NIQ1dQVHF5?=
 =?utf-8?B?aDlVREs0SWMzUWRNazlSNXExNGNuQ0lPUTNuTmFBRnAyVW9MSWdRVmRCcGQ5?=
 =?utf-8?B?L1R1aXo3RXN5T3dLK0JSMS9VMTV0YTFMMno1OUZDNG5idTFBNEVVUFVmYjgv?=
 =?utf-8?B?bnBaQlkrYysxcnZiVk42L2s4K3BLd3Z6aGFhWSsyUzB1Z1NKYnBRSzg5ZVlu?=
 =?utf-8?B?R0laR1lVUSs0YU5GRWhoQmloZTZMWTNsTmRIY3ZNVlJCTGxHZzE3NnFWZzhB?=
 =?utf-8?B?dWlpaUVSWFNQQ21ETGZEeUJHamJ4enV0d25LQnJGR0ZScVJETTJBSGNmSTFt?=
 =?utf-8?Q?lhl6aa56twQKexA0=3D?=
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
X-OriginatorOrg: nokia-bell-labs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR07MB9123.eurprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fbac7a8-6e8e-4712-8b9b-08df4e38dfcc
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 16:50:28.9202
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GyjA11ugnYaw2KVUZ/u6RMQJ++/yVqNy9/ndhYDiYUHdkFfVxeOiGXqs9yj1/FsSiKIRpLpbxW5C20G98f70uwFwI0lvbwKMgutIcQUDLBkXWlW4taUrNa/aYqB+ML+D
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR07MB9604

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBFcmljIER1bWF6ZXQgPGVkdW1h
emV0QGtlcm5lbC5vcmc+IA0KPiBTZW50OiBUaHVyc2RheSwgTm92ZW1iZXIgMTksIDIwMjYgNzo0
NyBQTQ0KPiBUbzogQ2hpYS1ZdSBDaGFuZyAoTm9raWEpIDxjaGlhLXl1LmNoYW5nQG5va2lhLWJl
bGwtbGFicy5jb20+DQo+IENjOiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBrdWJhQGtl
cm5lbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc7IHBhYmVuaUByZWRoYXQuY29tOyBkYXZl
bUBkYXZlbWxvZnQubmV0OyBrdW5peXVAZ29vZ2xlLmNvbTsgaWpAa2VybmVsLm9yZzsgbmNhcmR3
ZWxsQGdvb2dsZS5jb207IGtvZW4wNjA3QGdtYWlsLmNvbTsgZy53aGl0ZUBjYWJsZWxhYnMuY29t
OyBpbmdlbWFyLnMuam9oYW5zc29uQGVyaWNzc29uLmNvbTsgbWlyamEua3VlaGxld2luZEBlcmlj
c3Nvbi5jb207IGNoZXNoaXJlQGFwcGxlLmNvbTsgcnMuaWV0ZkBnbXguYXQ7IEphc29uX0xpdmlu
Z29vZEBjb21jYXN0LmNvbTsgdmlkaGlfZ29lbEBhcHBsZS5jb207IE1pa2VfUnVkb2xwaEBjb21j
YXN0LmNvbTsgSmVmZl9Ib3dlQGNvbWNhc3QuY29tOyBzcmljaGFyZEBuZXRhcHAuY29tOyBPbGl2
aWVyIFRpbG1hbnMgKE5va2lhKSA8b2xpdmllci50aWxtYW5zQG5va2lhLmNvbT4NCj4gU3ViamVj
dDogUmU6IFtQQVRDSCBuZXQtbmV4dCB2NCAxLzRdIHRjcDogZXhwb3J0IENFIGNvdW50IGluIHJh
dGVfc2FtcGxlDQo+IA0KPiANCj4gQ0FVVElPTjogVGhpcyBpcyBhbiBleHRlcm5hbCBlbWFpbC4g
UGxlYXNlIGJlIHZlcnkgY2FyZWZ1bCB3aGVuIGNsaWNraW5nIGxpbmtzIG9yIG9wZW5pbmcgYXR0
YWNobWVudHMuIFNlZSB0aGUgVVJMIG5vay5pdC9leHQgZm9yIGFkZGl0aW9uYWwgaW5mb3JtYXRp
b24uDQo+IA0KPiANCj4gDQo+IExlIGpldS4gMTkgbm92LiAyMDI2IMOgIDE5OjAxLCA8Y2hpYS15
dS5jaGFuZ0Bub2tpYS1iZWxsLWxhYnMuY29tPiBhIMOpY3JpdCA6DQo+ID4NCj4gPiBGcm9tOiBJ
bHBvIErDpHJ2aW5lbiA8aWpAa2VybmVsLm9yZz4NCj4gPg0KPiA+IFN0b3JlIHRoZSBudW1iZXIg
b2YgbmV3bHkgQUNLZWQvU0FDS2VkIENFLW1hcmtlZCBwYWNrZXRzIGluIHJhdGVfc2FtcGxlLg0K
PiA+IFRoaXMgd2lsbCBiZSB1c2VkIGJ5IHVwY29taW5nIGNvbmdlc3Rpb24gY29udHJvbCBhbGdv
cml0aG1zLCBlLmcuLCBUQ1AgDQo+ID4gUHJhZ3VlLCB0aGF0IG5lZWQgYWNjZXNzIHRvIEFjY0VD
Ti1kZXJpdmVkIGNvbmdlc3Rpb24gaW5mby4NCj4gPg0KPiA+IEZvciBSRkMzMTY4IEVDTiBtb2Rl
LCBhY2tlZF9zYWNrZWRfY2UgZXF1YWxzIGRlbGl2ZXJlZCB3aGVuIEZMQUdfRUNFIA0KPiA+IGlz
IHByZXNlbnQuIEZvciBBY2NFQ04gbW9kZSwgaXQgY2FycmllcyB0aGUgZGVyaXZlZCBDRS1tYXJr
ZWQgcGFja2V0cyANCj4gPiBmcm9tIEFjY0VDTiBvcHRpb25zIG9yIEFDRSBmaWVsZCBiYXNlZCBv
biBSRkM5NzY4Lg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogSWxwbyBKw6RydmluZW4gPGlqQGtl
cm5lbC5vcmc+DQo+ID4gQ28tZGV2ZWxvcGVkLWJ5OiBPbGl2aWVyIFRpbG1hbnMgPG9saXZpZXIu
dGlsbWFuc0Bub2tpYS5jb20+DQo+ID4gU2lnbmVkLW9mZi1ieTogT2xpdmllciBUaWxtYW5zIDxv
bGl2aWVyLnRpbG1hbnNAbm9raWEuY29tPg0KPiA+IENvLWRldmVsb3BlZC1ieTogQ2hpYS1ZdSBD
aGFuZyA8Y2hpYS15dS5jaGFuZ0Bub2tpYS1iZWxsLWxhYnMuY29tPg0KPiA+IFNpZ25lZC1vZmYt
Ynk6IENoaWEtWXUgQ2hhbmcgPGNoaWEteXUuY2hhbmdAbm9raWEtYmVsbC1sYWJzLmNvbT4NCj4g
Pg0KPiA+IC0tDQo+ID4gdjM6DQo+ID4gLSBJbXByb3ZlIGNvbW1pdCBtZXNzYWdlDQo+ID4gLSBS
ZW5hbWUgZWNlX2RlbHRhIHRvIGFja2VkX3NhY2tlZF9jZQ0KPiA+IC0gUmVtb3ZlIHJlZHVuZGFu
dCByYXRlX3NhbXBsZSBpbml0aWFsaXplcg0KPiA+IC0tLQ0KPiA+ICBpbmNsdWRlL25ldC90Y3Au
aCAgICB8ICAxICsNCj4gPiAgbmV0L2lwdjQvdGNwX2lucHV0LmMgfCA0MCArKysrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0tLS0tLS0tDQo+ID4gIDIgZmlsZXMgY2hhbmdlZCwgMjAgaW5z
ZXJ0aW9ucygrKSwgMjEgZGVsZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVk
ZS9uZXQvdGNwLmggYi9pbmNsdWRlL25ldC90Y3AuaCBpbmRleCANCj4gPiAyNWQxMWZhYjFiMDMu
LjRiMTE1OWU2YzEyNSAxMDA2NDQNCj4gPiAtLS0gYS9pbmNsdWRlL25ldC90Y3AuaA0KPiA+ICsr
KyBiL2luY2x1ZGUvbmV0L3RjcC5oDQo+ID4gQEAgLTEzNTMsNiArMTM1Myw3IEBAIHN0cnVjdCBy
YXRlX3NhbXBsZSB7DQo+ID4gICAgICAgICBsb25nIHJ0dF91czsgICAgICAgICAgICAvKiBSVFQg
b2YgbGFzdCAoUylBQ0tlZCBwYWNrZXQgKG9yIC0xKSAqLw0KPiA+ICAgICAgICAgaW50ICBsb3Nz
ZXM7ICAgICAgICAgICAgLyogbnVtYmVyIG9mIHBhY2tldHMgbWFya2VkIGxvc3QgdXBvbiBBQ0sg
Ki8NCj4gPiAgICAgICAgIHUzMiAgYWNrZWRfc2Fja2VkOyAgICAgIC8qIG51bWJlciBvZiBwYWNr
ZXRzIG5ld2x5IChTKUFDS2VkIHVwb24gQUNLICovDQo+ID4gKyAgICAgICB1MzIgIGFja2VkX3Nh
Y2tlZF9jZTsgICAvKiBudW1iZXIgb2YgcGFja2V0cyBFQ0UtbWFya2VkIHVwb24gQUNLICovDQo+
IA0KPiBJIHByZXN1bWUgeW91IG1lYW50ICJDRS1tYXJrZWQiIGluc3RlYWQgb2YgIkVDRS1tYXJr
ZWQiDQoNClllcywgSSB3aWxsIGNsYXJpZnkgaW4gdGhlIGNvbW1lbnQgb3ZlciBoZXJlIGJ5IHNh
eWluZyB0aGlzIGZpbGVkIGlzIGRpZmZlcmVudCBiZXR3ZWVuIEFjY0VDTiBhbmQgUkZDMzE2OCBF
Q04gaW4gdGhlIG5leHQgdmVyc2lvbi4NCg0KVGhhbmtzLg0KQ2hpYS1ZdQ0K
