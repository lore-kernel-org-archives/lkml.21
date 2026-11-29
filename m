Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795971034;
	b=P4yrSKoqTOGu0GN53GVKpqLF4Mddstq4lpLubOWLtV56R5H9gRKkZSN4MBDPfwT9TbRd
	 3cayj0XghlAKgKtCEKSWA6mWN+paa2x9gEk72wZC/rijbHBUqyIg5InDEd0W098azNLKg
	 kw9DJUDd3eINC5d50SxmqDIrCdUeTBmfeMqIk3YSh6GGvDZ2SdXqXNAfGH5UC5EvaYSmR
	 /nC5VwnfRMvXk8HAHhfrvInI4o/g9VNjhwuE7n2xra6mZQSO7f7lWkrak6jC3TLo+8kLu
	 G0wnsycppBirRPEUUY+SjmAs1SZCcTSqFJxYW4YiQm55FPA3sQphSOO89cZHRej/VVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971034;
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
	bh=C1jCklBoTt3aDo0tkALPKSTSqtGKwTspDRE5/8Mom+0=;
	b=nyK3K70JeSTtK9Wta6LS5Yg1zElbfQYCZ/diFtVwQpWdlq9GITcoRvgNXE7JQi+2Odpu
	 5moVc+H0XDm19AHjyFawXgZOvi2EA8GVJLCuWlQpzLVYpk8X/1qxIHjm3g4Wqbx7H+QfS
	 3UxKU4c4w7RFpmrfCl7lQMtMxaKl4czzTeaasPzBzQ1OYs/k+z/cyFjFvIm8HpAIN953j
	 2hr/xffckfqoy7U54tDo6YSKOr6OlvKewO7PJ3GetLVfqJIQk3p36NHfs+DMS9WVQlZUx
	 wQI6YYAq3hJvTQqyF7EsnA5zX6/HWrCz1gd2vlDGivQ7yYnt7NDcFpS2ld0jUa2fOnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=p07emyNF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.55
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010055.outbound.protection.outlook.com [52.101.84.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E20E606A32A;
	Sun, 29 Nov 2026 16:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E20E606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=p07emyNF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NumvW6PLCR4HxHc7HsZUW/XDPCqHir7TBen/babmJWiv6e9WE3H/GfBRyTA61RrFXh0DS1Rzg5bf13k2JGM829gE2o4r10iT99QIkhDRzs1znJ3ZR+5TE+19ED9o7P23F6/WCI0+sPeBQhOtC+9VOqCG+YcjfUPGcSQ4FhBZSen2ByqnEgMFP74rsc5WWDNiqT+irq4zlIzOxXulVJjuCJZLl3GFWlgq5XWHlJOFGHLJa+P73ne/I3rEYBhkL2CgRi6vhUwk28aX247HqoMXZx1DVKK63+Uo93/kX3GjUs3AO3d6B0+QcQnn3+wyGa/+6UfZeriWdw5udlYUD/RvpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C1jCklBoTt3aDo0tkALPKSTSqtGKwTspDRE5/8Mom+0=;
 b=tbljkj97Rp0DPXmMbf7l3UQi/MZfSMG9Zv5H/Qx1PTOBXjYzQM9Hh9+wxQdpShMnHNq1nFyKFhIsmzhFuf8uq1sf4kiry2yY3/cs0ATcPLF/lNlxP0tdF1PM2xys21DnJweNXNhc0UMlDUYaKeMrbiXbKElAQ8mFasKouNKb82FpfKazOjENnBnNbs1Q4Aqp9wYEP7thZI9tBg7Apj6jMMsHpGz+bj5bS+pu+CJPR2Fs1J0OyHll16oby1kKEnZVmv1BjowqZGJO/rye7GD/kHzq3jnupyabKC0heskaH7TDBuw+v6jjadblhkMI40IBW2buXrwsgrqMhwFkMT4rCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia-bell-labs.com; dmarc=pass action=none
 header.from=nokia-bell-labs.com; dkim=pass header.d=nokia-bell-labs.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=C1jCklBoTt3aDo0tkALPKSTSqtGKwTspDRE5/8Mom+0=;
 b=p07emyNFmnDIE/ynDO4zEUFQDL96hzofj9cQu2r4oIa48yaQ4GckvvMwQbAyg2zSHazLsaF+piufynAneMw0lZ7zHRnJF+3inVBuT86lwR0FoB0997VQ0tt85tFhpkazo3XUp5M0E8lfZbVRxSLxe9LJ01H5H2VrIhoL1oPj1WMpe7XSi2HonCXP6drn762viBact7K2fgdwvD9h0AgxN/P/3RLXBlUZ5RoF8I2nD72PXPY/OcO13dnwoVrCNBYWAa5FQOnqpFp6JQMkePSPJjYaZTPXSWEKeL2Qbsy2A/9msaDYcNKW11uuxClShV9cJUmF2CzMoc8rYbWQnfDgNg==
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com (2603:10a6:20b:55a::8)
 by PAXPR07MB9604.eurprd07.prod.outlook.com with HTTP via P2P; Sun, 29 Nov
 2026 16:50:31 +0000
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106]) by AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:50:31 +0000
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
	"srichard@netapp.com" <srichard@netapp.com>
Subject: RE: [PATCH net-next v4 2/4] tcp: rename ECN transmit helper function
Thread-Topic: [PATCH net-next v4 2/4] tcp: rename ECN transmit helper function
Thread-Index: AQHdeFANLnYSmEQEwk+dUokQBwdJf7c1v6yAgA+J3oA=
Date: Sun, 29 Nov 2026 16:50:31 +0000
Message-ID:
 <AS2PR07MB91235EDFAAF930ACB746BBA6A34F2@AS2PR07MB9123.eurprd07.prod.outlook.com>
References: <20261119180143.2912138-1-chia-yu.chang@nokia-bell-labs.com>
 <20261119180143.2912138-3-chia-yu.chang@nokia-bell-labs.com>
 <CAL4WiiqgAmakzRozSD8RvieAyriXJQSJ57kpD35ja6Tz5BB8BQ@mail.gmail.com>
In-Reply-To:
 <CAL4WiiqgAmakzRozSD8RvieAyriXJQSJ57kpD35ja6Tz5BB8BQ@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia-bell-labs.com;
x-ms-traffictypediagnostic: AS2PR07MB9123:EE_|PAXPR07MB9604:EE_
x-ms-publictraffictype: Email
client-request-id: 37f0aeef-4dae-44f7-a3ad-a0e71b8e744f
request-id: f7227ec2-fe62-4247-e6d5-08df4e38e140
x-ms-office365-filtering-correlation-id: f7227ec2-fe62-4247-e6d5-08df4e38e140
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|5023799004|261102123227099003|261026130827099003|261021133027099003|261021121427099003|261026121527099003|261026135527099003|261026140227099003|261028144727099003|261022113327099003|261021130227099003|261021135927099003|261021123027099003|261022115727099003|261022105027099003|11063799006|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 4cyKPsRNEoL+rkbrKdCXipsjPsfVHe1eQlXCP9oYOjAiEMIeG7YUre1CESvcoDIM+9D0QPl+65s4GdfngpXs5sFwUnq30R3U/y8nwCXkgPcGwz1+7dWD0p/NixHzlpxcxV8AEaOvPEEweQr/0I6ZetB4EWcBtnWnWgenY2fzM3wcYD0Pws4QOM+DkWveKdGGB57O8J80tRIt2fycM3FX4Y9lZNGd00Fl5M1CydD6pkQn+iebGUAbFljdcSva9NW7NdjifLI0566/nMU+fV5r8MA9J1iaHVshGaguSW6SFZyr85q4Os8vgaBy8zJrA7G9Wz2TjP3eUVWMHQkMGaBJ7LwEWZApHiGtvAw9QcR5gsnlrPDuPK9+9+Be7cjxwkcnI2GD99WW9587HhZ40MTMNY1+TNpI4od5uyh/dLhsw4ykX17RhIHRUjZdv4kkhTFZFwDBnDiQU2eiLykN43pX+ddxAIT5cRzkRswTuc85tnMvXHBIe6elsCh+Hseff4zvKh7o3daqpbxSju6UBeMZpUG2Xy6Uohe6XB6QExhuOGwpRhjDg16XKrJrXyevpmuWlLJ5E4pQUOqsMdCwegUP/OYVYwjHYTsrCee4/0ljQ1W1KQU70F9CkRhLS56fWzpl/dOEc8HTgKanKF8jz0qj9GJk7D9aM+4KTDkNgBMqqIyMPw4VXWgA6ONdU8KsVYsi
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(5023799004)(261102123227099003)(261026130827099003)(261021133027099003)(261021121427099003)(261026121527099003)(261026135527099003)(261026140227099003)(261028144727099003)(261022113327099003)(261021130227099003)(261021135927099003)(261021123027099003)(261022115727099003)(261022105027099003)(11063799006)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MTNnMFczOStpZTdhTHYzMytreHowY0w5VUZmZEVGM05oU2tkMHQ0QkhzUk9H?=
 =?utf-8?B?c0lqazhENTJPdURHNzNGbTdwTzdlMmdmSCt5R1pqYU1YL0wvU2kxV0l0RVo4?=
 =?utf-8?B?VGZ4MncrbGNRTDhhNUJZK1Zhek1ydkc1TU8yZDdTcCtsYS8yNmQvWGNlZUZv?=
 =?utf-8?B?RzNzUGNqOUtDcmxudzd3Tll1OUVKaDI4MmJYeXJqbGlvMW1SYUlHc1FLenZT?=
 =?utf-8?B?YS9tWTVKUFpEazhCWkxtTFhJN2dzdGRrY2ZzMjJjWXh1ZzZFbm50ZGp6Nlpo?=
 =?utf-8?B?Y0J5MmdscEs0SitKZk5za2RqU2RReWtzdjI3aHRSd3g1UUxDallONFZMSFpn?=
 =?utf-8?B?MzYxM2pHaWd1TThrNjhnWFpJUmE3V3ZoR01kK01qaVd1c1BoTmh2MGxsZ2ty?=
 =?utf-8?B?VC8xMW94djNhNEhNMk5RaWVKZkVrKzFkNWZnZGU2Y2xDa2lQVFpnOEZ2V3h4?=
 =?utf-8?B?RjhOUkFjeVE3VGErcTg0MnFkQlBycTQ0VThwcHhTbExUUGdqMmFaUGp5SnhR?=
 =?utf-8?B?K3FFNjA3VUVGYks3dDFqcWprSTZLUDRpSGNkYW1uelcwc1dPbW12cnVJK3VO?=
 =?utf-8?B?dmdvY0VTWVlnaDFwRUo1WkdHTno2ZE9oVDVLUzBmMU5CN0VwbnpXOVNTUUVa?=
 =?utf-8?B?RDVabG5mZW1QdTdWQmx5WlExdW14enV4cGVxYk9vVE1ZcDloRjZ0YWgvMGpu?=
 =?utf-8?B?TmpBamZDQ25tK0I3MWtCekpEQkJTREh3TGYxNDNPbmhmZTJxeGFZTHA4T2V6?=
 =?utf-8?B?c200L21OTUozeTNoR2ZReFlRVGRHNk5TbXdySFRHVXhyU0pFeDBZcHhNUnov?=
 =?utf-8?B?a0xyK00rMFcwZ2RYZlNMUTZJMDBqVUxUa0NIRWwwY29LSkw1aUJkaGRjYnFr?=
 =?utf-8?B?YmU5c05ZNXorVXg2WHlHd3AxZDJ4Ky9meElnbGUzWWNpeUk2dFZwZFl2d0Vk?=
 =?utf-8?B?K0laYlV0SlBJd2xVcTc3R0N5aHdmanJLdU53ZGFienJRaHNkMUlmR3lJcEJU?=
 =?utf-8?B?ZzZlNVJlTUJJbGpRemVCRjVKWmtVMStIZjFmNGx2TVNYd2FPVGdhNG4yYUIr?=
 =?utf-8?B?czlBMUVCK3pnL0V2ZSs2dHcvNkFueU56NUx6N3ZiMDlyd29DOExwbEcwNCs3?=
 =?utf-8?B?M0xRUDFIN2VOZS82bGtROENUQWw5ZS80R1kxdlBNRXltUTBzTm9BalBqNUh6?=
 =?utf-8?B?cmd6amRxTkdQTlpLQzRCbmJUYno1YldRYWQ0Y003ZGlQMEFieE5mTG1sUGtj?=
 =?utf-8?B?L2R2NmU4ZTlmSUJwUVlBTHduQ3NXVEw2R0ZNaC9nS1JYVXlKNC9UYkh2OGFC?=
 =?utf-8?B?YXJuVEhrTGoxNkJsQXMzaTdNQ1NJV2VCNWw0K3pDYyttQk9CVE1wWm5XM3No?=
 =?utf-8?B?QmhKSS8xR3d4RFhzVDcvWTRSY3h6d1ZsY1d2YS9aRnVGMW5kZXVEOVMwa3hQ?=
 =?utf-8?B?WExqVHRZcEVTNEttQldnZUJXbStQZ0p2UWZKaFJUbTBER3NQSVN2RmpDYUM0?=
 =?utf-8?B?c1FVbldnSHhqbExkYjlBZXlZMHZuTXJqVEhaUWwrbGgzK1ZTR0NiY1VsWUth?=
 =?utf-8?B?cExDOVpJK2hJY3NoWXpuSC9sMDVLUWtVTFlDVFhUTTNoS2NQUDVidlBrdDE5?=
 =?utf-8?B?NFI1NWp3VFhUcWduOXJ1cGx6d3FBQUpnbUZCSHhBOXFrU2d3eWl5T0pmSk1t?=
 =?utf-8?B?OHovME1EWVkyNG9uOEllREtUYUFHTTlEQnVleGhIbTBrblBkMDJ4TmN2K2dT?=
 =?utf-8?B?cEVXQkMzdCtodCtOdys3N0VlRHBQOFhpcnhsYXRLQW0yRHZFTzBPdnlVVStQ?=
 =?utf-8?B?MVNENlhORnpjc2w2bVFtVm5DUHFKeEk4Y3FsaEVyQndWVTdMdmNJdWJKazU5?=
 =?utf-8?B?V2JBWkZ5VHhPUTgyNCtaRFR1RVF5U1FyQzk1UmR2NlZ1TGdmZHd1elJwOElo?=
 =?utf-8?B?TGdRT2Jua2tCajUxbXVkY1JTYlRLY2I3ei8rS1lMRE5pUkp4WmJlaCthNDky?=
 =?utf-8?B?NVJoVm4xVDl1ZlRIRUJrdjhpOTdxNjZUOTRKSVpNcXRJWC9kdVdjQWk3Q2Iz?=
 =?utf-8?B?cVYyeWlPZWhrc3VCVW13Ujk3bHVvalhlbGswWkRVVGU4NVpZQU01MkduWlZn?=
 =?utf-8?B?QTlOaHpUQnRQU0pGWjBGcjhiNlkwNlJjSmxkRHlXOXpxMlVsZFJ0S1JuVHdr?=
 =?utf-8?B?Qm8vNTgvelByNEowTlVWTDN1ZFZKNUlOQWdYaksvNFRkZ3I4MGVWREZhcFJV?=
 =?utf-8?B?OHdyRXJ6bEhiY2JRS0VBcGwyU2Y4YnI3Q2xEN3IxYjJ6NjZ1cGJUaDdReVlM?=
 =?utf-8?B?VjUwUGV2U1BnTVdHWVdUTkJyUjFzSm1rU3B0d2dUWlczRlpFZ1EvQllSNFdk?=
 =?utf-8?Q?CtdwjFUVX1mx7psQ=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: f7227ec2-fe62-4247-e6d5-08df4e38e140
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 16:50:31.3877
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Vm03bDp9QVXobGAU5Rv50ek+xiqp8a2q0b0ZXBlGI1C966DBvbiDUwHnbrwhUpqdrFFKJsdKcw97lJBIizqxugK5VUzTXf4fqkMjmKAg802bDRlNzQg1G0dS0w/GhwU/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR07MB9604

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBFcmljIER1bWF6ZXQgPGVkdW1h
emV0QGtlcm5lbC5vcmc+IA0KPiBTZW50OiBUaHVyc2RheSwgTm92ZW1iZXIgMTksIDIwMjYgODow
MCBQTQ0KPiBUbzogQ2hpYS1ZdSBDaGFuZyAoTm9raWEpIDxjaGlhLXl1LmNoYW5nQG5va2lhLWJl
bGwtbGFicy5jb20+DQo+IENjOiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBrdWJhQGtl
cm5lbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc7IHBhYmVuaUByZWRoYXQuY29tOyBkYXZl
bUBkYXZlbWxvZnQubmV0OyBrdW5peXVAZ29vZ2xlLmNvbTsgaWpAa2VybmVsLm9yZzsgbmNhcmR3
ZWxsQGdvb2dsZS5jb207IGtvZW4wNjA3QGdtYWlsLmNvbTsgZy53aGl0ZUBjYWJsZWxhYnMuY29t
OyBpbmdlbWFyLnMuam9oYW5zc29uQGVyaWNzc29uLmNvbTsgbWlyamEua3VlaGxld2luZEBlcmlj
c3Nvbi5jb207IGNoZXNoaXJlQGFwcGxlLmNvbTsgcnMuaWV0ZkBnbXguYXQ7IEphc29uX0xpdmlu
Z29vZEBjb21jYXN0LmNvbTsgdmlkaGlfZ29lbEBhcHBsZS5jb207IE1pa2VfUnVkb2xwaEBjb21j
YXN0LmNvbTsgSmVmZl9Ib3dlQGNvbWNhc3QuY29tOyBzcmljaGFyZEBuZXRhcHAuY29tDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggbmV0LW5leHQgdjQgMi80XSB0Y3A6IHJlbmFtZSBFQ04gdHJhbnNt
aXQgaGVscGVyIGZ1bmN0aW9uDQo+IA0KPiANCj4gQ0FVVElPTjogVGhpcyBpcyBhbiBleHRlcm5h
bCBlbWFpbC4gUGxlYXNlIGJlIHZlcnkgY2FyZWZ1bCB3aGVuIGNsaWNraW5nIGxpbmtzIG9yIG9w
ZW5pbmcgYXR0YWNobWVudHMuIFNlZSB0aGUgVVJMIG5vay5pdC9leHQgZm9yIGFkZGl0aW9uYWwg
aW5mb3JtYXRpb24uDQo+IA0KPiANCj4gDQo+IExlIGpldS4gMTkgbm92LiAyMDI2IMOgIDE5OjAx
LCA8Y2hpYS15dS5jaGFuZ0Bub2tpYS1iZWxsLWxhYnMuY29tPiBhIMOpY3JpdCA6DQo+ID4NCj4g
PiBGcm9tOiBDaGlhLVl1IENoYW5nIDxjaGlhLXl1LmNoYW5nQG5va2lhLWJlbGwtbGFicy5jb20+
DQo+ID4NCj4gPiBSZW5hbWUgSU5FVF9FQ05feG1pdF9lY3RfMV9uZWdvdGlhdGlvbigpIHRvIA0K
PiA+IElORVRfRUNOX3htaXRfbmVnb3RpYXRpb25fZWN0KCkuIFRoZSBwcmV2aW91cyBuYW1lIHN1
Z2dlc3RzIHRoYXQgdGhlIA0KPiA+IGhlbHBlciBhbHdheXMgdXNlcyBFQ1QoMSksIHdoaWxlIGl0
IGFjdHVhbGx5IGNob29zZXMgdGhlIEVDVCBjb2RlcG9pbnQgDQo+ID4gdG8gYmUgdXNlZCBkdXJp
bmcgdGhlIEVDTiBuZWdvdGlhdGlvbi4NCj4gPg0KPiA+IFRoaXMgcmVuYW1pbmcgYWxzbyBwcmVw
YXJlcyBmb3IgdGhlIGludHJvZHVjdGlvbiBvZiBhIHNpbWlsYXJseSBuYW1lZCANCj4gPiBoZWxw
ZXIgZnVuY3Rpb24gZm9yIGVzdGFibGlzaGVkIGNvbm5lY3Rpb25zIGluIHRoZSBmb2xsb3d1cCBw
YXRjaC4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IENoaWEtWXUgQ2hhbmcgPGNoaWEteXUuY2hh
bmdAbm9raWEtYmVsbC1sYWJzLmNvbT4NCj4gPg0KPiA+IC0tDQo+ID4gdjM6DQo+ID4gLSBSZW5h
bWUgaGVscGVyIHRvIGJldHRlciByZWZsZWN0IGl0cyBiZWhhdmlvcg0KPiA+IC0tLQ0KPiA+ICBp
bmNsdWRlL25ldC90Y3BfZWNuLmggfCA2ICsrKy0tLQ0KPiA+ICBuZXQvaXB2NC90Y3BfY29uZy5j
ICAgfCA0ICsrLS0NCj4gPiAgMiBmaWxlcyBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDUgZGVs
ZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9uZXQvdGNwX2Vjbi5oIGIv
aW5jbHVkZS9uZXQvdGNwX2Vjbi5oIGluZGV4IA0KPiA+IDg2NWQ1YzVhNzcxOC4uOWNhMDE2ZDk4
OTcyIDEwMDY0NA0KPiA+IC0tLSBhL2luY2x1ZGUvbmV0L3RjcF9lY24uaA0KPiA+ICsrKyBiL2lu
Y2x1ZGUvbmV0L3RjcF9lY24uaA0KPiA+IEBAIC0zMyw3ICszMyw3IEBAIGVudW0gdGNwX2FjY2Vj
bl9vcHRpb24geyAgfTsNCj4gPg0KPiA+ICAvKiBBcHBseSBlaXRoZXIgRUNUKDApIG9yIEVDVCgx
KSBiYXNlZCBvbiBUQ1BfQ09OR19FQ1RfMV9ORUdPVElBVElPTiANCj4gPiBmbGFnICovDQo+IA0K
PiBXaGlsZSB5b3UgYXJlIHJlbmFtaW5nIGl0LCBwbGVhc2UgZXhwYW5kIHRoaXMgY29tbWVudCwg
aXQgaXMgcmF0aGVyIGNyeXB0aWMuIFNvbWV0aGluZyBsaWtlIDoNCj4gDQo+IC8qKg0KPiAgKiBJ
TkVUX0VDTl94bWl0X25lZ290aWF0aW9uX2VjdCAtIHNldCB0aGUgRUNUIGNvZGVwb2ludCB1c2Vk
IGJlZm9yZSBDQSBpbml0DQo+ICAqIEBzazogVENQIHNvY2tldA0KPiAgKg0KPiAgKiBNYXJrIHRo
ZSBzb2NrZXQgRUNOLWNhcGFibGUgZm9yIHRoZSBwYWNrZXRzIHNlbnQgd2hpbGUgRUNOIGlzIHN0
aWxsIGJlaW5nDQo+ICAqIG5lZ290aWF0ZWQgKFNZTiwgU1lOLUFDSyksIGkuZS4gYmVmb3JlIHRj
cF9pbml0X2Nvbmdlc3Rpb25fY29udHJvbCgpIHJ1bnMuDQo+ICAqDQo+ICAqIFRoZSBjb2RlcG9p
bnQgaXMgY2hvc2VuIGJ5IHRoZSBjb25nZXN0aW9uIGNvbnRyb2wgbW9kdWxlOg0KPiAgKiBFQ1Qo
MSkgaWYgaXQgc2V0cyBUQ1BfQ09OR19FQ1RfMV9ORUdPVElBVElPTiwgRUNUKDApIG90aGVyd2lz
ZS4NCj4gICoNCj4gICogVGhpcyBkb2VzIG5vdCBkZWNpZGUgd2hldGhlciBFQ1Qgc2hvdWxkIGJl
IHNlbnQgYXQgYWxsOiBjYWxsZXJzIG9ubHkgdXNlDQo+ICAqIGl0IHdoZW4gdGhlIG1vZHVsZSAo
VENQX0NPTkdfTkVFRFNfRUNOKSBvciBhIEJQRiBwcm9ncmFtIGFza2VkIGZvciBFQ1QNCj4gICog
b24gdGhlc2UgcGFja2V0cy4NCj4gICoNCj4gICogVGhpcyBjaGFuZ2VzIHRoZSBzb2NrZXQgVE9T
L3RjbGFzcywgbm90IGEgc2luZ2xlIHBhY2tldCwgc28gdGhlIGNvZGVwb2ludA0KPiAgKiBzdGF5
cyBpbiBlZmZlY3QgdW50aWwgdGNwX2luaXRfY29uZ2VzdGlvbl9jb250cm9sKCkgb3IgdGNwX2Vj
bl9zZW5kKCkNCj4gICogc2VsZWN0cyB0aGUgb25lIHVzZWQgZm9yIHRoZSBlc3RhYmxpc2hlZCBm
bG93Lg0KPiAgKi8NCj4gDQo+IFRoZSBoZWxwZXIgYWRkZWQgaW4gcGF0Y2ggMyAoSU5FVF9FQ05f
eG1pdF9lc3RhYmxpc2hlZF9lY3QoKSkgd291bGQgZGVzZXJ2ZSB0aGUgc2FtZSB0cmVhdG1lbnQs
IHNvIHRoYXQgdGhlIHNwbGl0IGJldHdlZW4gdGhlIHR3byBpcyBjbGVhci4NCg0KWWVzLCB0aGlz
IHdpbGwgYmUgYWRkZWQgaW4gdGhlIG5leHQgdmVyc2lvbi4NCg0KVGhhbmtzLg0KQ2hpYS1ZdQ0K
