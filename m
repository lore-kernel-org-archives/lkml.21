Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.123
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797830649;
	b=BfeL0QPponBG+fNgEzKwRtd8nbWJycYs8/mJREU9PsWPeJlr9dzdjwGdM6L9aES2rdVy
	 dmoX5oQDCJAvtkr+EGpnY+jG89hyGEE8ALNsLxDBnFxD+lkEV3713OTA6ANc5o76tqICx
	 J2YKSzh0ggMlf2bwfiIRZp4fiulpzBL6g/sSkVG8NWItfTHjPiKYabSUMU+j0/KHDgKHV
	 ZTup835L+LzbTAjoMFVqc6Vt91qDrkHze0/zhXMx87KhRLURe/JeR3CoXvXP6ZkdceGQU
	 tWIWe/oks8uZU88KINk8YHc7ldrruEkQCoAtQOOzg04ZxgW+NYs0j+pLWhU7Wrbc44g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830649;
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
	bh=FIMxR/Ccu+YixxaVlndK/Myw3ijO5Bggsl60yAIGdV0=;
	b=eGD+oTPa35xIWODwc0ivZr2rXBH+NPTLxlChFBueNh7iR/OED3gn0D2K72pBcDcUcuJD
	 1sq8kJOunXUhdhRF+xc/MpAD2p3TymHw1ujKdV0ik/LQZh6nvkGREeN80KHOMJKSde5IF
	 62FpWTfs8cw8Pl4d+rbiAtYWgtWxRERit5KpsAUAYYv3VYCLPX6npm3/kb7efnCMZgKMo
	 0uwOmBk8SF+BI3+dyOG9pFmOn4Amtm+C4mV2+UqjGiSIks5o3pkoXGgq3ZeODQK0R7/lt
	 okrxMIPxipDOZX0qwk3LiTVeMf/qKmHNWfKoCjK7ezSqx3Mlz6ZliNnHcPb5ZLgOa1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aspeedtech.com;
	spf=pass smtp.mailfrom=aspeedtech.com;
	dkim=pass header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OCKqVSxZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.123
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023123.outbound.protection.outlook.com [52.101.127.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878C4606A31A;
	Mon, 21 Dec 2026 05:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aspeedtech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aspeedtech.com header.i=@aspeedtech.com header.a=rsa-sha256 header.s=selector1 header.b=OCKqVSxZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=soYTtVs1N9LmJXNT/Rld8VXGQWTdzaVROUPxX54ETe30CjUIK648ePMMpl1a60B1q/lT9Gd604NUSfvebRqeF4aOCvB4GV9Zklva+8lIhxdPca3MWIboLD1vQdFSpqS2jt1PciGXh4G/YVbaeDbf0kl4PZAxUp+W89ZIKYJ5wZvS674pgJ96PwLtJQiBoKReJt/uxqTy5yBSt0B7d7FZIzGxqq+v9oEvPkZbp6z5xrJiknislCoVRFpweJ6vC7LOrz99urrq6yBctsmFbVN5QGHMqe2RjXwVMe8cL4x+W6ghRraYdtrrWw9D7gt8iukQzue1Yt9Lqi/oCJjLPc511w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FIMxR/Ccu+YixxaVlndK/Myw3ijO5Bggsl60yAIGdV0=;
 b=Gc1kjFvBuZrmXtp8NIfK2cwnVztu0CeT8g803+wIJLQcyOV3+ZeHRwKOVTwMF81ho8TuDfThiCSrdnKxjpPFyzb8iFG/lejBl7FoLlJserNXlcj8pvSqaktQcVB0olaaGRMq5CiMyZP6FB98MoQqQJCbmeFBuYIAZGDKjfUKgAvcq9MLtOYAabkF9TjR0TGtMLyY7v1fde8RDYBbeE8a16G3M/2Cn/e0XK3wrHNXZwSPfuo6a9uWT0EGYsoTmA1g9nijcpkhFWtG0/jkRr59lS5UoDeqTA7aA9c/j9XKlOmgBadNNjEBbifSCOAH0vnkwMjD5vQBqmA/nsRHoAQ35A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=aspeedtech.com; dmarc=pass action=none
 header.from=aspeedtech.com; dkim=pass header.d=aspeedtech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aspeedtech.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FIMxR/Ccu+YixxaVlndK/Myw3ijO5Bggsl60yAIGdV0=;
 b=OCKqVSxZs9VnKnjUqKr5phaRVk/SA7+frEzMP4+T8NmXNkLcFgLCwy+Uy+x94/fKkolC6ZYI+aCc+E3luglQUctWBx2MSfQV+nXVoN/pnQmRiN9qVKzQsQxK+bvH798QpsEzsbPkSMeOFhujwbrTFakogRbzTCuaNW5P3stDl03zvsLhRKv/jamAr1xORFQEhR/FwK2+vpR1KIYTPvyOHL149bP1FDGd9NkZ77s3XVJOfE568vglznBSeh+R8LZhb/26m1yaY+uVM4b6RV2XeImzNqB3RvYBkxdGO0+Ic4Oalu/gVTAvRP7dKhSh33Cymo8BT2I7LkCxs6anuTH8Gg==
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com (2603:1096:101:5a::12)
 by SEZPR06MB7077.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 05:24:04 +0000
Received: from SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c]) by SEYPR06MB5134.apcprd06.prod.outlook.com
 ([fe80::f53d:547a:8c11:fc6c%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 05:24:04 +0000
From: Jacky Chou <jacky_chou@aspeedtech.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "ratbert@faraday-tech.com" <ratbert@faraday-tech.com>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "hkallweit1@gmail.com"
	<hkallweit1@gmail.com>, "linux@armlinux.org.uk" <linux@armlinux.org.uk>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"conor.dooley@microchip.com" <conor.dooley@microchip.com>
Subject:
 =?utf-8?B?5Zue6KaGOiBbUEFUQ0ggUkVTRU5EIG5ldC1uZXh0IHY3IDEvN10gZHQtYmlu?=
 =?utf-8?B?ZGluZ3M6IG5ldDogZnRnbWFjMTAwOiBNYWtlIEFzcGVlZCBjb21wYXRpYmxl?=
 =?utf-8?Q?s_standalone?=
Thread-Topic: [PATCH RESEND net-next v7 1/7] dt-bindings: net: ftgmac100: Make
 Aspeed compatibles standalone
Thread-Index: AQHdhreGSW6zhtFOq0GlfLhAAFWNIrdY1wiAgA4x46A=
Date: Mon, 21 Dec 2026 05:24:04 +0000
Message-ID:
 <SEYPR06MB5134F4467F30240B80488B7F9D592@SEYPR06MB5134.apcprd06.prod.outlook.com>
References: <20261208-support_ast2700-v7-1-02c08cf464e5@aspeedtech.com>
 <179705013755.3148.16914750160507673059@kernel.org>
In-Reply-To: <179705013755.3148.16914750160507673059@kernel.org>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=aspeedtech.com;
x-ms-traffictypediagnostic: SEYPR06MB5134:EE_|SEZPR06MB7077:EE_
x-ms-publictraffictype: Email
client-request-id: 0fcccfe4-5e88-45cc-bc8f-cdb0c8e3840e
request-id: 678d5501-dc04-46a8-134d-08df5f22a11f
x-ms-office365-filtering-correlation-id: 678d5501-dc04-46a8-134d-08df5f22a11f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|4143699003|5023799004|3023799007;
x-microsoft-antispam-message-info:
 2j2tMNlmVZgEiJMEJLudrNX4NjAEu3Q48yuWDTGM5Y30auQ3wBheq1CcRV9cW7rEhHZkdNzwIBmL32EFIad4zmW7wB7VR1o5JUkU5BODbR7Ix+ygfEN3XbNHPb6HFpig2mUv8DJNswlIF9Gab9hXnQY/MIpbLReZSHJmGaX/k4gjyvM8f+qyn96GNsrU9MTxxcWjlHM7tq9+fddmZEN4OkyfxN3H8qxf1isB+QQTF5ArGyz+KIeSQKkBshe7L5VRMAKzHVYc7D0gDBVcBmX3U4fRoshuzLCRgEIKvR7rry8KWitHA0qxX1Okm1/fGkHBhDnJ4A74MALR5Z2CHrnE3oGlObI40QK7bxXXdMsNEsM9ASL1iiE5yyy4HLWXyNW9nY5WMS31miPRnbJB6Wo4d6Xf4iwZ0vlVCAwHsmEwq3onOjH8yE4YrWbxXSG6lUmvSuYyehBHsuct7ji/rpK1sGT9a7mfkl+5eHXq4XSxrLr/2ccYy+PV7tcrBUGyr19EDqC3WP/7WjcmgZLRi7ug+XZ9I/O0YhslwNatXrxRSaVQtDB/KOz87pO3rD/KNsaQ8oyZb2jxEOncR38czBvTlwwQW3Zffik247PDI0m2fcOA59/+sjpV5R6pC9aLEOE83hR+IqrnlPV7jJUnhY2PBKvpBoyQSBAHRH05Z71ZstY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(4143699003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VVhTaExPZHlXVEtCUmZQRjdDRjExTUY0NU9FMENxWnNhUWNCb3pSa25vV0tV?=
 =?utf-8?B?Mjd5YWY3N2tTUkdadUVxYmh3RjBRZ29SaC80WGZNTmxqcm50dDNBMWhwd0VZ?=
 =?utf-8?B?TVUxTGx5bHB3T1cyYmsxeHRaMEpXU0dBbndKWEJnbmxpTEFrVTRiRjZ2cHVD?=
 =?utf-8?B?ZnFIWG1CYmhDNU0vRFBRb2dFelVyZ1dmVm5QK20yc2ZyWk80ZHpJemZXQS9w?=
 =?utf-8?B?N0Jsd0tMSnJqZ3pnUHM3L2RzNjhOcHFoNXJBVGFsbERyeld0TnV0c3VJZmtx?=
 =?utf-8?B?OEduNWQyc0Vhd1R0UWE0bmQzcUs1QzJWd0JoQSttcC92emRvMnlCd0twRXk2?=
 =?utf-8?B?RE9vcXhNT21VVU1mMjZORmJ4SmZDNDhiLzBqTXJ4QlozdWdXY3NPdFROZTRz?=
 =?utf-8?B?ajB6QnkxVElQaGR2WStyWTZRZncveE52R3ZTYi9SVmlHTnpvQ1dUVmw1QTN6?=
 =?utf-8?B?MUx3UDl5d0RISGtlZko4a2R0UnYrOGF2U1R3eCtpdkRlMHY1TUhxVmlsYWJM?=
 =?utf-8?B?djBGdWh5NEFKSG9ZbWZFZnpYZm1IVHZEOHBHWE4zSzI4eHJ4TEpqTzAwclBG?=
 =?utf-8?B?ZmJuMm0vTHg4ZjI1aTJ4blVxR1A1UlYyaGxYWHZja04vVWZtUGdLRk4wcVBu?=
 =?utf-8?B?b210UGZwSWFxU3UwMXo3UitoN1JTTUQwMkxpaVcyV3lpeXhZK2JBeUJSbm4v?=
 =?utf-8?B?NmlTTUlPeXpIY2VPZnR4ekJMV25udGdjcWNaU0FVTHlyR0FEaTJRWWsxNG5a?=
 =?utf-8?B?S0tXM05vMGxUS3FVd2YwMEYrQXNjS3BuZDAyWGxnRmQ4Vms4akRLQUo4L05w?=
 =?utf-8?B?UGRMeEFVbStMUmk0NTI2R05PQkd1ejJTSG9KRnBrRW9qcjJUNW5BMW9WL0hH?=
 =?utf-8?B?Mmc2VjU2NlpVUGFiVmhtSVBGNVAza25xZGo3ZUUxNklDSHVERVhSYzVaVlRU?=
 =?utf-8?B?eHVVTzlmZmhrZ3c3SGcya2FmNkNzOTBnTnNRZHU0cTNXc2ZtYS9OUE01emFP?=
 =?utf-8?B?OXBEMFdMb09FTTQrRzBFTFFzSFFrNHpxNThzMlFpVzJnR2lLZGRMaURsNDJt?=
 =?utf-8?B?MFlpOFNqa2h1dGplZ1pUenpSZXh0cHBZTm5NOXRjV0IyOEhFQmpXNUlyQkdT?=
 =?utf-8?B?dWVCcjI2M1BqV1FZM0w3SXVoSlpleEd1S1UxcUJ2Qzc4RVdQTzNVVHRlZEFy?=
 =?utf-8?B?RFNxTzdIZzlaZlVPK2pINzlYLzM1SlVQMDUrTlN3STQ4WDIzZ256SWczbzAy?=
 =?utf-8?B?a1F6WDBBejB1UU1qSVRjNlhseGpGS0NIRlEyd25QRTV3N1FSdUNiaFlZR1NB?=
 =?utf-8?B?SjZ6b3pzOFgrZUNPalJ0d0NlandVY2s5OTMwblFtcjdKWEs5OFNHUHUyakFB?=
 =?utf-8?B?WUo1aEUxQkNPUG1GSFExQ3BrdzVIMkNnNEFNQnNkdG1LUDk2TlVwV0paMGZX?=
 =?utf-8?B?OGFJS1AvYk9MVFpWclAraUdFY3ZmaS96bFJGUm1lME4yOUJ3b3Axek9tSHhi?=
 =?utf-8?B?WGhFMms4U2p3emQ4UG1CMURPaWNzR01kZzBjSUVYbXNDc0tDbW9WeDByZUtx?=
 =?utf-8?B?Kys0anFiampLOW9uc0ZFanBZZEM0ZGdlTHUvSnlYK054Uk1nVllwTDdLL3JH?=
 =?utf-8?B?N0ZyOEhYNUlsbE1TMzRWRE9uUUs2SVJZcDBtQmJmQVVCeTJQZWpvdDZKMjNn?=
 =?utf-8?B?bnMvRHMwVG52aWxONmpVdnZSbWJRa29tVmNleWFYN00rdnJEVnRrNUp3SVBS?=
 =?utf-8?B?K2pJcWNDaW1zbzcwVG0rcUZ4b2JMOU1ySGlSeklzb2FBSnFuT0dLN1dkT0ln?=
 =?utf-8?B?QVBNYUttY2dmK2JDOWUrbFVSV2pJVjVPVnVsNk9CNjRxRWx1YlBWWlhpVmhX?=
 =?utf-8?B?clVSWndCZGt4Y01zYUx2V2xzWm9kYU0vNlA2Rmwzb0VraEFJK3Q3THJZVFIy?=
 =?utf-8?B?UDc2emh1eUJaZDZVT3hoeTB2K2tnRThNVDd3MVlaLzlEK3FDM1JrVTJ0Qzdz?=
 =?utf-8?B?ZXRISFlsR3hNUEtWb0dDSWZSQ3NNUlJFbjdJSnZlK2tDSmZEKzZhK01YclY0?=
 =?utf-8?B?VTlJQkJ1ditpd0s1d1hENStGUml1YkpLd1dQK2pBaUsvUXNGYk5MSHpuOTg3?=
 =?utf-8?B?OE5tb1FqY1lTd3RoVVlWRFhDMzZtTlJsbXVoMC9CdTdycTNEQ2FoMEFQYmNl?=
 =?utf-8?B?N2labFhWZlBwMEphNXlLSHZvYjJaN3hXanhQcHluRzB1RFkwRkV6N0ZCeHAw?=
 =?utf-8?B?QWx3L2d6MkRNTFZuRUVIMzEyUUV2ZWVNMmxpQ0c2aFdlNXF0VVpSSzJra2wr?=
 =?utf-8?B?YktNbjlxc0dNRmhORExYcjQzUWFCNUw0Slc4a2hURTJzcExRUFR2QT09?=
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
X-Exchange-RoutingPolicyChecked:
	V3Yqd11ZDpgHQvmvNV2PI1sQ9TgPpxJnk+jJvBS4z6BGC3U8rE+bJkOW3sYqZObBgAnNua63NQzSnZ0wG3qpprPOxsKgjvG4rwdSVFjCcZe4nqRHVYIT/WTS6iTTexmgZL7BzptV5NTjgMZDzmzD3ibyf7gLaEF0yld96wTXOnFGleV7EPP3HT3TXl2S02DhGn03nfqKiwV3vUd2KWBSmYMqrs6eHPcbtLR9ZzF14mBNZNxnlYawvTWz6G1SC9Eli4jSkEy7Tv0yIy2ErlgYbvFSu0GfwjXdeQ0so+UtoRsaNubkFNrd7EgmG0DyDPPVHnYRRQE7wWEUydP6qtslow==
X-OriginatorOrg: aspeedtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR06MB5134.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 678d5501-dc04-46a8-134d-08df5f22a11f
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 05:24:04.6328
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43d4aa98-e35b-4575-8939-080e90d5a249
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NDWxySezx6oMJsyZUywTfGbxbMWnuO6aS1s2qNW+ZhXPM4lAkG38g7Ejm5gG1fLXh9UE8/AgQlot2GXsRI20ELeRr82GA9JbP3LvUaRtGb0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR06MB7077

PiBbU2V2ZXJpdHk6IExvd10NCj4gV2l0aCB0aGUgZmxhdCBlbnVtLCB0aGUgdHdvLXN0cmluZyAi
YXNwZWVkLGFzdFhYWFgtbWFjIiwgImZhcmFkYXksZnRnbWFjMTAwIg0KPiBmb3JtIG5vIGxvbmdl
ciB2YWxpZGF0ZXMuIEV2ZXJ5IGluLXRyZWUgQXNwZWVkIE1BQyBub2RlIHN0aWxsIHVzZXMgdGhh
dCBmb3JtLg0KPiANCj4gYXJjaC9hcm0vYm9vdC9kdHMvYXNwZWVkL2FzcGVlZC1nNC5kdHNpICht
YWMwLCBtYWMxKToNCj4gICAgIGNvbXBhdGlibGUgPSAiYXNwZWVkLGFzdDI0MDAtbWFjIiwgImZh
cmFkYXksZnRnbWFjMTAwIjsNCj4gDQo+IGFyY2gvYXJtL2Jvb3QvZHRzL2FzcGVlZC9hc3BlZWQt
ZzUuZHRzaSAobWFjMCwgbWFjMSk6DQo+ICAgICBjb21wYXRpYmxlID0gImFzcGVlZCxhc3QyNTAw
LW1hYyIsICJmYXJhZGF5LGZ0Z21hYzEwMCI7DQo+IA0KPiBhcmNoL2FybS9ib290L2R0cy9hc3Bl
ZWQvYXNwZWVkLWc2LmR0c2kgKG1hYzAgdG8gbWFjMyk6DQo+ICAgICBjb21wYXRpYmxlID0gImFz
cGVlZCxhc3QyNjAwLW1hYyIsICJmYXJhZGF5LGZ0Z21hYzEwMCI7DQo+IA0KPiBXb24ndCBkdGJz
X2NoZWNrIG5vdyBmYWlsIGZvciBldmVyeSBBU1QyNDAwLzI1MDAvMjYwMCBib2FyZCB1bnRpbA0K
PiB0aGVzZSAuZHRzaSBmaWxlcyBhcmUgdXBkYXRlZD8NCj4gDQo+IFJ1bnRpbWUgYmluZGluZyBp
cyBub3QgYWZmZWN0ZWQsIGJlY2F1c2UgZnRnbWFjMTAwX29mX21hdGNoIHN0aWxsIGhhcw0KPiBw
ZXItU29DIGVudHJpZXMuIFRoZSBwbGFuIHRvIGZpeCB0aGUgLmR0c2kgZmlsZXMgdGhyb3VnaCB0
aGUgQXNwZWVkIHRyZWUgb25seQ0KPiBhcHBlYXJzIGluIHRoZSBub3RlIGJlbG93IHRoZSAtLS0s
IHNvIHRoZSBjb21taXQgbWVzc2FnZSBkb2VzIG5vdCByZWNvcmQgdGhpcy4NCj4gDQo+IENvdWxk
IHRoZSBjb21taXQgbWVzc2FnZSBtZW50aW9uIGl0Pw0KPiANCg0KQ29ycmVjdCwgYW5kIHRoaXMg
d2FzIGFscmVhZHkgZGlzY3Vzc2VkIHdpdGggUm9iIEhlcnJpbmcgaW4gdGhpcw0KdGhyZWFkIFsx
XTogdGhlIGJpbmRpbmcgYW5kIHRoZSAuZHRzaSBjaGFuZ2VzIGRvbid0IHNoYXJlIGEgdHJlZSwg
YnV0DQpzaG91bGQgbGFuZCBpbiB0aGUgc2FtZSBjeWNsZS4gVGhhdCBjb21wYW5pb24gc2VyaWVz
IGhhcyBub3cgYmVlbg0Kc2VudCB0byB0aGUgQXNwZWVkL2FybS1zb2MgdHJlZSBbMl0sIGRyb3Bw
aW5nIHRoZSByZWR1bmRhbnQNCiJmYXJhZGF5LGZ0Z21hYzEwMCIgZmFsbGJhY2sgZnJvbSBhc3Bl
ZWQtZzQvZzUvZzYuZHRzaS4gVmVyaWZpZWQgd2l0aA0KZHQtdmFsaWRhdGUgYWdhaW5zdCB0aGUg
dXBkYXRlZCBiaW5kaW5nIHRoYXQgYWxsIDggYWZmZWN0ZWQgTUFDIG5vZGVzDQooMnggQVNUMjQw
MCwgMnggQVNUMjUwMCwgNHggQVNUMjYwMCkgcGFzcyBjbGVhbmx5IG9uY2UgdGhhdCBzZXJpZXMN
CmFwcGxpZXMuIFdpbGwgYWxzbyB1cGRhdGUgdGhlIGNvbW1pdCBtZXNzYWdlIHRvIHJlY29yZCB0
aGlzIHBsYW4sIHBlcg0KeW91ciBzdWdnZXN0aW9uLg0KDQpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvci8yMDI2MTIwODEzNTQ1NS5HQTM3NTEyNzEtcm9iaEBrZXJuZWwub3JnLw0KWzJdIGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMjEtYjQtZml4LWZ0Z21hYzEwMC1jb21wYXQt
djEtMC1hMjkyODdmOWY3NjRAYXNwZWVkdGVjaC5jb20vDQoNCj4gDQo+IFtTZXZlcml0eTogTWVk
aXVtXQ0KPiBEb2VzIHRoaXMgbGFzdCBpZiBhbHNvIG1hdGNoIG5vZGVzIHRoYXQgaGF2ZSBubyBj
bG9ja3MgcHJvcGVydHk/IFRoZSBpZiBoYXMgbm8NCj4gcmVxdWlyZWQ6IFtjbG9ja3NdLCBhbmQg
aW4gSlNPTiBTY2hlbWEgYSBwcm9wZXJ0aWVzIGNvbmRpdGlvbiBwYXNzZXMgd2hlbiB0aGUNCj4g
cHJvcGVydHkgaXMgYWJzZW50Lg0KPiANCj4gRm9yIGEgcGxhaW4gY29tcGF0aWJsZSA9ICJmYXJh
ZGF5LGZ0Z21hYzEwMCIgbm9kZSwgdGhlIGJsb2NrIGFib3ZlIGZvcmJpZHMNCj4gY2xvY2tzIGFu
ZCBjbG9jay1uYW1lcy4gQ2xvY2tzIGlzIHRoZXJlZm9yZSBhbHdheXMgYWJzZW50LCBzbyB0aGlz
IGlmIGFsd2F5cw0KPiBtYXRjaGVzIGFuZCBtYWtlcyBjbG9jay1uYW1lcyByZXF1aXJlZC4gVGhl
IGJsb2NrIGFib3ZlIGZvcmJpZHMNCj4gY2xvY2stbmFtZXMsIHNvIHRoZSB0d28gcnVsZXMgY29u
dHJhZGljdCBlYWNoIG90aGVyLg0KPiANCj4gVGhhdCBzZWVtcyB0byBtZWFuIG5vIGZhcmFkYXks
ZnRnbWFjMTAwIG5vZGUgY2FuIHBhc3MgZHRic19jaGVjay4gVGhpcw0KPiBpbmNsdWRlcyBhIG5v
ZGUgdGhhdCBmb2xsb3dzIHRoZSBjb21taXQgbWVzc2FnZSdzICJ0aGUgcGxhaW4NCj4gZmFyYWRh
eSxmdGdtYWMxMDAgY29tcGF0aWJsZSB0YWtlcyBub25lIi4NCj4gDQo+IFRoZSBkcml2ZXIgc3Rp
bGwgYmluZHMgdGhhdCBjb21wYXRpYmxlIG9uIGl0cyBvd24gdGhyb3VnaCBmdGdtYWMxMDBfb2Zf
bWF0Y2guDQo+IGZ0Z21hYzEwMF9wcm9iZSgpIG9ubHkgY2FsbHMgZnRnbWFjMTAwX3NldHVwX2Ns
aygpIHdoZW4gcHJpdi0+aXNfYXNwZWVkIGlzDQo+IHNldCwgc28gYSBub2RlIHdpdGhvdXQgY2xv
Y2tzIGlzIHZhbGlkLg0KPiANCj4gVGhlIGV4YW1wbGVzIG9ubHkgY292ZXIgYXNwZWVkLGFzdDI1
MDAtbWFjLCBzbyBkdF9iaW5kaW5nX2NoZWNrIGRvZXNuJ3QNCj4gY2F0Y2ggdGhpcy4gVGhlIGJs
b2NrIGlzIHVuY2hhbmdlZCBhdCB0aGUgZW5kIG9mIHRoZSBzZXJpZXMsIHdoZXJlIG9ubHkNCj4g
YXNwZWVkLGFzdDI3MDAtbWFjIGlzIGFkZGVkIHRvIHRoZSBuZWlnaGJvdXJpbmcgbGlzdHMuDQo+
IA0KPiBXb3VsZCBhZGRpbmcgcmVxdWlyZWQ6IFtjbG9ja3NdIHRvIHRoZSBpZiBmaXggdGhpcz8g
cWNhLHFjYTcwMDAueWFtbCBhbmQNCj4gcWNvbSxpcGEueWFtbCBhbHJlYWR5IGRvIHRoYXQuDQo+
IA0KDQpDb25maXJtZWQsIHRoaXMgaXMgYSByZWFsIGJ1Zywgbm90IGEgZmFsc2UgcG9zaXRpdmUu
IFZlcmlmaWVkIHdpdGgNCmR0LXZhbGlkYXRlOiBhIHBsYWluICJmYXJhZGF5LGZ0Z21hYzEwMCIg
bm9kZSAobm8gY2xvY2tzIHByb3BlcnR5KQ0KZmFpbHMgd2l0aCAiJ2Nsb2NrLW5hbWVzJyBpcyBh
IHJlcXVpcmVkIHByb3BlcnR5IiB1bmRlciB0aGUgY3VycmVudA0Kc2NoZW1hLCB3aGljaCBkaXJl
Y3RseSBjb250cmFkaWN0cyB0aGUgZWFybGllciBydWxlIHRoYXQgZm9yYmlkcw0KY2xvY2tzL2Ns
b2NrLW5hbWVzIGZvciB0aGF0IHNhbWUgY29tcGF0aWJsZS4NCg0KRml4ZWQgYnkgYWRkaW5nIGBy
ZXF1aXJlZDogW2Nsb2Nrc11gIHRvIHRoYXQgaWYsIGV4YWN0bHkgYXMgc3VnZ2VzdGVkLg0KUmUt
dmVyaWZpZWQgd2l0aCBkdC12YWxpZGF0ZTogdGhlIHBsYWluIGZhcmFkYXksZnRnbWFjMTAwIG5v
ZGUgbm93DQp2YWxpZGF0ZXMgY2xlYW5seSwgYW5kIHRoZSB0d28tY2xvY2sgYXNwZWVkLGFzdDI2
MDAtbWFjIGNhc2Ugc3RpbGwNCmNvcnJlY3RseSByZXF1aXJlcyBjbG9jay1uYW1lcy4gV2lsbCBj
YXJyeSB0aGlzIGZpeCBpbnRvIHRoZSBuZXh0DQpyZXZpc2lvbiBvZiB0aGUgc2VyaWVzLg0KDQpw
dy1ib3Q6IGNyDQo=
