Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795971039;
	b=mhMbjMdIINs9zpW1t+saQtac6U2T7BEmM8TKWrA/7TtU0islSbFhBge+XzG6ThY/rsH9
	 NDQLxNQpY5hZDc7amufmncUfhRyxhqqTTPmw+9Gf/vi2l+wove4q26gGbiP2yuNXExACr
	 yYFfq4koP3pDeO8t/uzc/uQrDz21e5NCxoHaKsYALFsQn210QQxJz3ZhhfoXCE8Jl127J
	 hvmLrDUrybZ+CB0pSWPXeM7MK3x6fGbRotWUuKMZcH3/daGLO3p4dGEanoGW1Nqx0dGJi
	 X/1wyFjSraNzTzMzKYpvBAuaQc2ngV0lZrmfUkOM7XZI/dd5eiyPfHNoqRiJsiHUzZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971039;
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
	bh=/wOm/nBmVX3M2wS2U/ts+bMQ6XAuUFUUMoBftqSRJFE=;
	b=bcCnRs61OTX1t3v1hRAJg7a7Qq40pLrzJ2nm3uKNgtuDyMVY+FW2PL/8KPG04l1BEVSc
	 G85ZLWfrsqOFS1ocsNpht67QP7Qme+hEre3vaJDvXUjc1iiYQpB6vaPyiBzYC7qXErFma
	 goDRTlG1kMlGP2Fp6c/FdpGSzDnvpzR13vKRYtZcJJiIkGy5WF46hpeExiM8ceIke/8xo
	 oiU1ZOaR343KofJyYPOCELTnr/0eETN2IhqPHi2v7JG9ZuOWNtS7kNZZqdsWaQioRBFEc
	 BL9Vd0LcyCOeNEhAkFRS6yDf5eesPYX/C1avseF2mEVYGJcgdSmpasS5OIqZfyUfJWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia-bell-labs.com;
	spf=fail smtp.mailfrom=nokia-bell-labs.com;
	dkim=pass header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=SuzyUx0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.41
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010041.outbound.protection.outlook.com [52.101.69.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62618606A327;
	Sun, 29 Nov 2026 16:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62618606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia-bell-labs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia-bell-labs.com header.i=@nokia-bell-labs.com header.a=rsa-sha256 header.s=selector1 header.b=SuzyUx0q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C4GQNtrmgbgtA3EWwtuua1uJXC9EJSqbZH/wLg5iSNVigbPwNIocI6Qlc9V8OpFPvenLYC10UiGTrREISY/Kv0PjQLh6KVtWyiR0XAY1zbFMxvah8+JGgaU7zVVj6CvBzJHdcjfERF5xbxJF72tJmYu+jHpq0cjb0/ET4DHNJJQUIodcavntOHNdzIdxItZmcIpv0JL+o9oZ2DqenIL75PPTGmc6yz2qk+jkcE8jQZ3UGdvwSxtx7KEQzIkO9CJhS3pzb2s6gXqsskfnuRZJUZfV/idPB7/UfWb5d8AnGBgdVSfFs1A7LFK3rJRzzQ46YIGc0zR3WwsQRXLy/Wq7SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/wOm/nBmVX3M2wS2U/ts+bMQ6XAuUFUUMoBftqSRJFE=;
 b=pNmZu5lR85jlJumtZItz6HM4aaEUP8YZHkxgX3dg1zFY40K/4Re1YKfLdbF9+2HzTR2/H5jCkey4inJywVVZi3uNOnURVjy3FxSdWuSooGBLrvV18a0chtJ2YMOMgXQG3Nkm9/+OgyWQFlOaklhE4sImSkbSZSsO4pMxh3JozwpLI+OVpmNdtNdo7BcU4G4bZym05d8bIdqmUDBg8aATYBa3Ie8zucxmxtFVnHPYXtKPCSnWlIIRvCSkodk9HDZ64ugtECOUilqWCz5mwDaGg2iV5UUJmEahoeOCfoqDHJx0MYRw1cIO8qTvKB7lsA6ECWmsJepGlSAJSVq9+VJSOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia-bell-labs.com; dmarc=pass action=none
 header.from=nokia-bell-labs.com; dkim=pass header.d=nokia-bell-labs.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia-bell-labs.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/wOm/nBmVX3M2wS2U/ts+bMQ6XAuUFUUMoBftqSRJFE=;
 b=SuzyUx0q4m6qsXRgSXY11SrdMpFis5XVe1U8WN5DzG5pEaz1iEZjbH8e59RNOy84J29hrlpVmklLV9QUNMnT9CIbDb9KhDs7aB7A0CmujyqUNeMrwbmfATk7qQ6vVkjWtfOPaB3fZVMvaSpKVuvJTV0G0770gxV8/apQMb90v2l186oqWJKllv2WtuvvtwkdRr1rjvwXVdcy7zwLqksnFZ6RNxEaXSp9zlON8omQQ8vwT8Jvt2tMH0VieAnNM0cR3NrlpNAJFDRP7vs1xc9fsXh8RXaBzfCBM+kHEOEiaAfv0/H9TTMn8tAqIt9/Fgd/ODNvZh/zoNVI49qhN7x8Sg==
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com (2603:10a6:20b:55a::8)
 by AS5PR07MB9893.eurprd07.prod.outlook.com with HTTP via P2P; Sun, 29 Nov
 2026 16:50:34 +0000
Received: from AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106]) by AS2PR07MB9123.eurprd07.prod.outlook.com
 ([fe80::ddd6:7bad:4de5:5106%6]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 16:50:34 +0000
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
Subject: RE: [PATCH net-next v4 3/4] tcp: add TCP_ECN_SEND_ECT_1 flag for
 congestion control
Thread-Topic: [PATCH net-next v4 3/4] tcp: add TCP_ECN_SEND_ECT_1 flag for
 congestion control
Thread-Index: AQHdeFAN9dAzL+q5gkWCR73e8JCFHbc1vGCAgA+ODPA=
Date: Sun, 29 Nov 2026 16:50:34 +0000
Message-ID:
 <AS2PR07MB9123AEBAA756F332B2F93029A34F2@AS2PR07MB9123.eurprd07.prod.outlook.com>
References: <20261119180143.2912138-1-chia-yu.chang@nokia-bell-labs.com>
 <20261119180143.2912138-4-chia-yu.chang@nokia-bell-labs.com>
 <CAL4WiirxeYg37=0U0T+9jWttebQbrsTbK9GRNed0tUCw5w11sA@mail.gmail.com>
In-Reply-To:
 <CAL4WiirxeYg37=0U0T+9jWttebQbrsTbK9GRNed0tUCw5w11sA@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia-bell-labs.com;
x-ms-traffictypediagnostic: AS2PR07MB9123:EE_|AS5PR07MB9893:EE_
x-ms-publictraffictype: Email
client-request-id: af7cd5ac-1383-4993-a0c3-f1ae51d50972
request-id: c0cd3acb-c4e2-4e88-3600-08df4e38e30c
x-ms-office365-filtering-correlation-id: c0cd3acb-c4e2-4e88-3600-08df4e38e30c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|261026140227099003|261022115727099003|261022105027099003|261026130827099003|261022113327099003|10067099003|261022075727099003|261021130227099003|261021135927099003|261021123027099003|261026135527099003|261102123227099003|261026121527099003|261028144727099003|261021121427099003|261021133027099003|261009223027099003|3023799007|38070700021|22082099003|18002099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info:
 IM1GL0rF0xXOB8Etykfjk2c6WlklbggE0H4fhEzaLqfojFFVAbHGmO36PD/xSZhKb2m/mIwUw336qgqPz1zRjFMqeaS7DLN3cMIOQ0W83dbDkF1eXKk+nka5HylPv7fQYpw//yP6nhMxJTynhDu9sW8Sp1Ao8iJEjuhLiDuHZBIl0KLNfypE5wR5FusVlL5PE4xqiN1H56/Av01Fz2sMtS6SbSdpLa/OXzRYFq+lNwbTV+STDxZiFakPvtuKMyPOLi8XC+6RI/LcUsEc4Xi1q6X7OLxgQvIRxRmCTlzt3hO+8vDhl2vzRAlimrCacnPf2q7xq8JzIMV+JVWvOTzK1zgC5ZTmbYM0EyVeGdaTad6ezCMsf9dlAwCj4mgNxDLYjwsqH3ehpsdihUBsY3XaLts2B1bfqzU6DEmZ0D5DouODEUwC1MTCaUG3ATWBeCWF5EKCwlkbh3nbnfkisYUon4expBelBE++KvZFW4RKP+cxJRbVdtS5xpI0g+17rp1zDgdkZoHWbAMmE+FTDD9SJVSW2Zl8IJlRfOKf6DNDHP/ILD+o2wsn0YgDo++/HUefwyBgDkNuyDhoIO8ksHo51lNwoLUfv00JTa6l6vYUSnY2HOnUJagiIpE1289JUY9UiKiMG8DCnCYwflc7LUhvZQFoTXTzN5ZAalQ4JPD6YtX19q+FJQJv/geWEfJTwhQY
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(261026140227099003)(261022115727099003)(261022105027099003)(261026130827099003)(261022113327099003)(10067099003)(261022075727099003)(261021130227099003)(261021135927099003)(261021123027099003)(261026135527099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021133027099003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UmJJK2ZDQlV4Q2dOUlhOSGRLSzM2dE9ndXkzalJJdmFmVGI4Tk55b2ZsRkkw?=
 =?utf-8?B?K1hkWWFvVmNabVpiK0w5dCtEUXdiMWZNemxISEJ2bU9NUDMvMDBUdFhJRXZQ?=
 =?utf-8?B?Z0lySVg0UDMrNHB5ZUR3S0dTTXZzaENPbDNNZDdQMDlhMHA3czNXVXI5UVkr?=
 =?utf-8?B?Z0JXTmRXOVNibTRQa0JjdXM4UG9ZVS84NXRhdytKZkNkQTdHSEUxVDdqUnpN?=
 =?utf-8?B?REVTZUF5UmpCUkZXbFk0RlZyWkkxM3JlU3Zya29CUUlmejZPQ0lOOGNRUXRv?=
 =?utf-8?B?Snc2NkQ0WmVhcVFyY0hRMFc0SFVVZjRnbzFlRVNJVFZ4UVR1bnptQWFsRlpw?=
 =?utf-8?B?VzU1WEJpbnF2V1BLcitnQ256Y1dxcVlkT0lHQ1FldXplY1VEa2hEY0haSzd4?=
 =?utf-8?B?VzJvNzNSOXZESkVYVlV2eUV1OVExZWFUSFhyZkZxU2RwWDRzdTI0UDlTVVAr?=
 =?utf-8?B?LzdOeW5mamM4WEVPVFJNTktqajN1QVhHeFZFaGFDZ2piMjNGRHo5TlNnS2Jt?=
 =?utf-8?B?eVk3UEtiT1B5VGd4UFZPdDN0VnU0dnRPVkNCcDU0SDZObnEvL0podTROOEdE?=
 =?utf-8?B?Z2pZaHR5SEVRYzlvUUI0ZEVnZWJwZ3cvZmZOQUMvWHl1aUhWRWRHL1BrZ0VS?=
 =?utf-8?B?NlNTNkVrWTVZVGZKN0Q4RXJBWHRERjB3VmpVcXJIOTFuN2ErVXlwVTJjU3RD?=
 =?utf-8?B?dzc3RU5JUFNuQWZLM3I4YmtxL0RiazBobFozcmsyOFZrY1ZISkx5eWdkOWlU?=
 =?utf-8?B?ZzB1NnlCYXgxcjhBODNJMFlPNFRsUXdZZ0JqdXFMUXFQK1JOUGs3ZTdSeStX?=
 =?utf-8?B?clNiU1o2Q3RvMm5xdkdjYmdyNWVFaXQwazRqb3QrTEJ2bGlYQk5uUnV4ZExJ?=
 =?utf-8?B?ekNCd1daVW4zSEJGZENTVEFwNVlmemQ4QVdPUGI1TlNWbW1MV1NOdkZpSS9M?=
 =?utf-8?B?U3J5V0Y0MXlqbm41SDRnOGp2cGt6WXJFRW5VbDJxcnd3TndZSUc3R094U2VS?=
 =?utf-8?B?Y244cUEwbG1wOTFKTTZ4cm5qbmxnMlNuOVQ2YWpza2Nxb0x6bzNRUlJ3VCtv?=
 =?utf-8?B?bmF1SU1YY0p6TW5tMXBhL3ZtZ2NmS1VOd1kxWkRPMEpSZGlhdk5UR2Z1UEF0?=
 =?utf-8?B?aFF3ZU44MFRydzZMZEE3R0NzWTdYRjJSZS9aNm80TDdNRksrRjJhbzNsMmxo?=
 =?utf-8?B?bFBvY1dCcTA1L0U0bVhFREFXVEV3YTBoQWkwZ0p6SVNzSmNLUUdwS3plU1d6?=
 =?utf-8?B?UUZveDE1WjdobDZvMUV5Tkg5d1BqWHhHZVFsbG4xcnkrZnNJM2dWanFuUElR?=
 =?utf-8?B?R3hjRlJWUXNONi9hNS80dFJFc1NTWGlJdGVVdUxRazE1YTkxMmxDcDBZY0F5?=
 =?utf-8?B?YjlmT0Y0ZWZJTmhhZTgzUHhUalBKcEN2YjlJWWR5UC9WZ0kvQzF1b1AxZGlT?=
 =?utf-8?B?SDhOUDdTeFF0VG5qYXM3Szd6M3dsd3pKdmh6QldmeG1RK0RqT0Z1RDFMN3VL?=
 =?utf-8?B?WFFwZmJYajIxWDZ0VkV2S0lhWFFpRlN3SmkwL2h1bGw2UEQvK1VjZjdKNWFZ?=
 =?utf-8?B?Z0IvMVJ1WVVwcHZ2TDdRLzM5Z0ttei9JRjZmeW1UcFhTZ3A2dUp4Z243eUpi?=
 =?utf-8?B?VUlOeDFRbVNpdS9BLzFQTTJ2MmVSQkwzQmg1S0VmdU16NlZwb2ZTNCs4TlVy?=
 =?utf-8?B?aGVUbVhRNkVHM3FDTFk0cHRndzlFMFlJMHAwSkVJKzNtT1pGUVVSN0dDRzd1?=
 =?utf-8?B?MEFFQTNwNWZwUHRGajNCMklpdDg5NXQrVDBjZEU2S1lzQXE2Y2dJQis0RUxO?=
 =?utf-8?B?SGk0R2Z6VDJoaE5vUExOaTg0Sm5VOVRBL0RObGJITGd1YzVVY2tBTUZmR0Qw?=
 =?utf-8?B?MkM0bnYvZFJ6aGlRdXBxOXNCMjgyUzlOZGptOTFvaCtyQk1pRkQ3dWE3VW85?=
 =?utf-8?B?WDNWUkFwMmpqOGV4ZmxyQzZmZ3YyQ21IM2RPeStBUXpGdkJzR0hqTlFsQVkr?=
 =?utf-8?B?ZzZZTC9RSjEzRThjS3BDQWZ3UzB6OXgxUHdRRHdjK3MzT2VacjNyOGhNTW15?=
 =?utf-8?B?WHdEalh1VWZFR3NiZitDYzJZVEZNV2FQcFNaK2tZVm5MRlpNL2dreFQ3TDA5?=
 =?utf-8?B?dHhKRFZ4aEdYekFJYlZyVTUzMzFneWFYNUJxeUd2dHZFQWJKN0kweks3Q2dp?=
 =?utf-8?B?dUs5TEFPT0U0b3MxVlhjcVRyejhZNmZjQ2lQeEdTUnZKTDVCREtJdWxmZHNU?=
 =?utf-8?B?cHNteW9kREJ2Q0lwbWppbUovbUdiVkpaVUdMRjhGYTRkMXR1d0ZWWmJOWXFh?=
 =?utf-8?B?M2RSUFh3N0ZMZUVtbXVpRktvckZDRmwzdjlkNnZLSWtoWTc5b2xwOG0ydE9X?=
 =?utf-8?Q?A5G47RLUuhvtR5Jw=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c0cd3acb-c4e2-4e88-3600-08df4e38e30c
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 16:50:34.4212
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yKd1t1bU/6Oer0S3mdsUxID5331dOKmtjj51a5W+ufDJ9Fa//5CONQE6oG8CE4yvdPkoe6cT1xXFgk2yc5tXJPF6g0oI9TymAaMSt94r42SLviCiT1WGKIEloj0OLS3m
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR07MB9893

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBFcmljIER1bWF6ZXQgPGVkdW1h
emV0QGtlcm5lbC5vcmc+IA0KPiBTZW50OiBUaHVyc2RheSwgTm92ZW1iZXIgMTksIDIwMjYgNzo0
OCBQTQ0KPiBUbzogQ2hpYS1ZdSBDaGFuZyAoTm9raWEpIDxjaGlhLXl1LmNoYW5nQG5va2lhLWJl
bGwtbGFicy5jb20+DQo+IENjOiBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOyBrdWJhQGtl
cm5lbC5vcmc7IG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc7IHBhYmVuaUByZWRoYXQuY29tOyBkYXZl
bUBkYXZlbWxvZnQubmV0OyBrdW5peXVAZ29vZ2xlLmNvbTsgaWpAa2VybmVsLm9yZzsgbmNhcmR3
ZWxsQGdvb2dsZS5jb207IGtvZW4wNjA3QGdtYWlsLmNvbTsgZy53aGl0ZUBjYWJsZWxhYnMuY29t
OyBpbmdlbWFyLnMuam9oYW5zc29uQGVyaWNzc29uLmNvbTsgbWlyamEua3VlaGxld2luZEBlcmlj
c3Nvbi5jb207IGNoZXNoaXJlQGFwcGxlLmNvbTsgcnMuaWV0ZkBnbXguYXQ7IEphc29uX0xpdmlu
Z29vZEBjb21jYXN0LmNvbTsgdmlkaGlfZ29lbEBhcHBsZS5jb207IE1pa2VfUnVkb2xwaEBjb21j
YXN0LmNvbTsgSmVmZl9Ib3dlQGNvbWNhc3QuY29tOyBzcmljaGFyZEBuZXRhcHAuY29tDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggbmV0LW5leHQgdjQgMy80XSB0Y3A6IGFkZCBUQ1BfRUNOX1NFTkRf
RUNUXzEgZmxhZyBmb3IgY29uZ2VzdGlvbiBjb250cm9sDQo+IA0KPiANCj4gQ0FVVElPTjogVGhp
cyBpcyBhbiBleHRlcm5hbCBlbWFpbC4gUGxlYXNlIGJlIHZlcnkgY2FyZWZ1bCB3aGVuIGNsaWNr
aW5nIGxpbmtzIG9yIG9wZW5pbmcgYXR0YWNobWVudHMuIFNlZSB0aGUgVVJMIG5vay5pdC9leHQg
Zm9yIGFkZGl0aW9uYWwgaW5mb3JtYXRpb24uDQo+IA0KPiANCj4gDQo+IExlIGpldS4gMTkgbm92
LiAyMDI2IMOgIDE5OjAxLCA8Y2hpYS15dS5jaGFuZ0Bub2tpYS1iZWxsLWxhYnMuY29tPiBhIMOp
Y3JpdCA6DQo+ID4NCj4gPiBGcm9tOiBDaGlhLVl1IENoYW5nIDxjaGlhLXl1LmNoYW5nQG5va2lh
LWJlbGwtbGFicy5jb20+DQo+ID4NCj4gPiBUaGlzIHBhdGNoIGludHJvZHVjZXMgdGhlIG5ldyBU
Q1BfRUNOX1NFTkRfRUNUXzEgYml0LCB3aGljaCBlbmFibGVzIGEgDQo+ID4gY29uZ2VzdGlvbiBj
b250cm9sIG1vZHVsZSB0byBjb250cm9sIHdoZXRoZXIgdGhlIGNvbm5lY3Rpb24gdHJhbnNtaXRz
IA0KPiA+IHVzaW5nIEVDVCgxKSAoaWYgdGhlIGJpdCBpcyBzZXQpIG9yIEVDVCgwKSAob3RoZXJ3
aXNlKSwgd2hlbiANCj4gPiBjb25nZXN0aW9uIGNvbnRyb2wgaXMgaW5pdGlhbGl6ZWQgYWZ0ZXIg
RUNOIG5lZ290aWF0aW9uLg0KPiA+DQo+ID4gQSBjb25nZXN0aW9uIGNvbnRyb2wgbW9kdWxlLCBz
dWNoIGFzIHRoZSB1cGNvbWluZyBUQ1AgUHJhZ3VlIHVzaW5nIEw0UyANCj4gPiBFQ04sIGNhbiBz
ZXQgdGhpcyBuZXcgVENQX0VDTl9TRU5EX0VDVF8xIGJpdCBpZiBpdCB3YW50cyB0byBzZW5kIHRo
ZSANCj4gPiBFQ1QoMSkgY29kZSBwb2ludCBpbiBvdXRnb2luZyBJUCBoZWFkZXJzLg0KPiA+DQo+
ID4gU2lnbmVkLW9mZi1ieTogQ2hpYS1ZdSBDaGFuZyA8Y2hpYS15dS5jaGFuZ0Bub2tpYS1iZWxs
LWxhYnMuY29tPg0KPiA+DQo+ID4gLS0NCj4gPiB2MzoNCj4gPiAtIFVwZGF0ZSBjb21taXQgbWVz
c2FnZQ0KPiA+IC0gVXBkYXRlIGZsYWcgbmFtZSBhbmQgaGVscGVyIGZ1bmN0aW9uIG5hbWUgdG8g
ZWxpbWluYXRlIGNvbmZ1c2lvbg0KPiA+IC0tLQ0KPiA+ICBpbmNsdWRlL25ldC90Y3AuaCAgICAg
fCAxICsNCj4gPiAgaW5jbHVkZS9uZXQvdGNwX2Vjbi5oIHwgNiArKysrKysNCj4gPiAgbmV0L2lw
djQvdGNwX2NvbmcuYyAgIHwgNCArKystDQo+ID4gIG5ldC9pcHY0L3RjcF9vdXRwdXQuYyB8IDIg
Ky0NCj4gPiAgNCBmaWxlcyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygt
KQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvbmV0L3RjcC5oIGIvaW5jbHVkZS9uZXQv
dGNwLmggaW5kZXggDQo+ID4gNGIxMTU5ZTZjMTI1Li4wMjQyZmQ2YmJiMDcgMTAwNjQ0DQo+ID4g
LS0tIGEvaW5jbHVkZS9uZXQvdGNwLmgNCj4gPiArKysgYi9pbmNsdWRlL25ldC90Y3AuaA0KPiA+
IEBAIC00MjgsNiArNDI4LDcgQEAgc3RhdGljIGlubGluZSB2b2lkIHRjcF9kZWNfcXVpY2thY2tf
bW9kZShzdHJ1Y3Qgc29jayAqc2spDQo+ID4gICNkZWZpbmUgICAgICAgIFRDUF9FQ05fREVNQU5E
X0NXUiAgICAgIEJJVCgyKQ0KPiA+ICAjZGVmaW5lICAgICAgICBUQ1BfRUNOX1NFRU4gICAgICAg
ICAgICBCSVQoMykNCj4gPiAgI2RlZmluZSAgICAgICAgVENQX0VDTl9NT0RFX0FDQ0VDTiAgICAg
QklUKDQpDQo+ID4gKyNkZWZpbmUgICAgICAgIFRDUF9FQ05fU0VORF9FQ1RfMSAgICAgIEJJVCg1
KQ0KPiANCj4gV2hvIGNsZWFycyB0aGlzIGJpdCA/DQo+IA0KPiBUaGUgb25seSBwbGFjZSB3aGVy
ZSB0cC0+ZWNuX2ZsYWdzIGlzIHJlc2V0IGlzIHRjcF9lY25fc2VuZF9zeW4oKS4NCj4gDQo+IElm
IGEgbW9kdWxlIHNldHMgdGhlIGJpdCwgYW5kIHRoZSB1c2VyIGxhdGVyIHN3aXRjaGVzIHRvIGFu
b3RoZXIgY29uZ2VzdGlvbiBjb250cm9sIHdpdGggc2V0c29ja29wdChUQ1BfQ09OR0VTVElPTikg
b24gYW4gQWNjRUNOIGZsb3csIHRjcF9lY25fc2VuZCgpIHdpbGwga2VlcCBzZW5kaW5nIEVDVCgx
KSBvbiBldmVyeSBwYWNrZXQsIHdpdGggYSBjbGFzc2ljIGNvbmdlc3Rpb24gcmVzcG9uc2UuDQo+
IA0KPiBJIGRvIG5vdCB0aGluayB3ZSBzaG91bGQgcmVseSBvbiBlYWNoIG1vZHVsZSAtPnJlbGVh
c2UoKSB0byBjbGVhciBpdC4gdGNwX3JlaW5pdF9jb25nZXN0aW9uX2NvbnRyb2woKSBzaG91bGQg
ZG8gaXQuDQoNCkhpIEVyaWMsDQoNCllvdSBhcmUgcmlnaHQsIEkgd2lsbCBhZGQgdGhlIGNvcnJl
c3BvbmRpbmcgcmVzZXQgYW5kIGNvbW1lbnRzIGluIHRjcF9yZWluaXRfY29uZ2VzdGlvbl9jb250
cm9sKCkuDQo+IA0KPiA+DQo+ID4gICNkZWZpbmUgICAgICAgIFRDUF9FQ05fRElTQUJMRUQgICAg
ICAgIDANCj4gPiAgI2RlZmluZSAgICAgICAgVENQX0VDTl9NT0RFX1BFTkRJTkcgICAgKFRDUF9F
Q05fTU9ERV9SRkMzMTY4IHwgVENQX0VDTl9NT0RFX0FDQ0VDTikNCj4gPiBkaWZmIC0tZ2l0IGEv
aW5jbHVkZS9uZXQvdGNwX2Vjbi5oIGIvaW5jbHVkZS9uZXQvdGNwX2Vjbi5oIGluZGV4IA0KPiA+
IDljYTAxNmQ5ODk3Mi4uZmY0MDJjZGI5ODhkIDEwMDY0NA0KPiA+IC0tLSBhL2luY2x1ZGUvbmV0
L3RjcF9lY24uaA0KPiA+ICsrKyBiL2luY2x1ZGUvbmV0L3RjcF9lY24uaA0KPiA+IEBAIC0zOCw2
ICszOCwxMiBAQCBzdGF0aWMgaW5saW5lIHZvaWQgSU5FVF9FQ05feG1pdF9uZWdvdGlhdGlvbl9l
Y3Qoc3RydWN0IHNvY2sgKnNrKQ0KPiA+ICAgICAgICAgX19JTkVUX0VDTl94bWl0KHNrLCB0Y3Bf
Y2FfZWN0XzFfbmVnb3RpYXRpb24oc2spKTsgIH0NCj4gPg0KPiA+ICsvKiBBcHBseSBlaXRoZXIg
RUNUKDApIG9yIEVDVCgxKSBiYXNlZCBvbiBUQ1BfRUNOX1NFTkRfRUNUXzEgZmxhZyAqLyANCj4g
PiArc3RhdGljIGlubGluZSB2b2lkIElORVRfRUNOX3htaXRfZXN0YWJsaXNoZWRfZWN0KHN0cnVj
dCBzb2NrICpzaykgew0KPiA+ICsgICAgICAgX19JTkVUX0VDTl94bWl0KHNrLCB0Y3Bfc2soc2sp
LT5lY25fZmxhZ3MgJiANCj4gPiArVENQX0VDTl9TRU5EX0VDVF8xKTsgfQ0KPiA+ICsNCj4gPiAg
c3RhdGljIGlubGluZSB2b2lkIHRjcF9lY25fcXVldWVfY3dyKHN0cnVjdCB0Y3Bfc29jayAqdHAp
ICB7DQo+ID4gICAgICAgICAvKiBEbyBub3Qgc2V0IENXUiBpZiBpbiBBY2NFQ04gbW9kZSEgKi8g
ZGlmZiAtLWdpdCANCj4gPiBhL25ldC9pcHY0L3RjcF9jb25nLmMgYi9uZXQvaXB2NC90Y3BfY29u
Zy5jIGluZGV4IA0KPiA+IDMzMzE2NzljODFkNy4uNDNiMDYzNGY3NjczIDEwMDY0NA0KPiA+IC0t
LSBhL25ldC9pcHY0L3RjcF9jb25nLmMNCj4gPiArKysgYi9uZXQvaXB2NC90Y3BfY29uZy5jDQo+
ID4gQEAgLTI0MCw3ICsyNDAsOSBAQCB2b2lkIHRjcF9pbml0X2Nvbmdlc3Rpb25fY29udHJvbChz
dHJ1Y3Qgc29jayAqc2spDQo+ID4gICAgICAgICB0Y3Bfc2soc2spLT5wcmlvcl9zc3RocmVzaCA9
IDA7DQo+ID4gICAgICAgICBpZiAoaWNzay0+aWNza19jYV9vcHMtPmluaXQpDQo+ID4gICAgICAg
ICAgICAgICAgIGljc2stPmljc2tfY2Ffb3BzLT5pbml0KHNrKTsNCj4gPiAtICAgICAgIGlmICh0
Y3BfY2FfbmVlZHNfZWNuKHNrKSkNCj4gPiArICAgICAgIGlmICh0Y3BfY2FfbmVlZHNfYWNjZWNu
KHNrKSkNCj4gPiArICAgICAgICAgICAgICAgSU5FVF9FQ05feG1pdF9lc3RhYmxpc2hlZF9lY3Qo
c2spOw0KPiA+ICsgICAgICAgZWxzZSBpZiAodGNwX2NhX25lZWRzX2VjbihzaykpDQo+ID4gICAg
ICAgICAgICAgICAgIElORVRfRUNOX3htaXQoc2spOw0KPiANCj4gVGhpcyBvbmx5IGxvb2tzIGF0
IHRoZSBtb2R1bGUgZmxhZywgbm90IGF0IHdoYXQgd2FzIG5lZ290aWF0ZWQuDQo+IA0KPiBJZiBB
Y2NFQ04gbmVnb3RpYXRpb24gZmFpbGVkIChSRkMgMzE2OCBmYWxsYmFjaywgb3Igbm8gRUNOIGF0
IGFsbCksIHdlIHN0aWxsIHNldCBFQ1QoMCkvRUNUKDEpIGhlcmUuIElzIHRoZSBtb2R1bGUgZXhw
ZWN0ZWQgdG8gaGFuZGxlIGFsbCB0aGUgZmFsbGJhY2tzIGZyb20gaXRzIC0+aW5pdCgpLCBsaWtl
IERDVENQIGRvZXMgPyBJZiBzbywgcGxlYXNlIGFkZCBhIGNvbW1lbnQsIGFuZCBzYXkgaXQgaW4g
dGhlIGNoYW5nZWxvZy4NCj4gDQoNClllcywgSSBhZGQgbmV3IGNvbW1lbnRzIGFib3ZlIHRoZSBj
b2RlIHRvIGV4cGxhaW4gdGhhdCAiZWFjaCBtb2R1bGUgaXMgcmVzcG9uc2libGUgZm9yIGhhbmRs
aW5nIGZhbGxiYWNrIGNhc2VzIHdoZW4gbmVnb3RpYXRpb24gZGlkIG5vdCBzdWNjZWVkLiINCg0K
VGhhbmtzLg0KQ2hpYS1ZdQ0K
