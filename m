Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828829;
	b=t7R1OShDWDck2IvRU0QvLfhBKPTr7DpQ3/F2lYayO53RsMpEEU0HFmzeiMPObgAuNCK2
	 a+DiEaQ1wS7HdzoIzgwXvDZWPy9081cXMAdr/bq/M3LmsxKaaUP59xBs0p7cPVviTX8Rb
	 qsUUs68ZOvlq2vwo0hwdVS/jb7fE2L6DKFx9e+jhycu21tJyJB8rDe8SyRAuLIgmB9vQY
	 402mLOEHmtW9AkSQSrVvZkCDHLOh0o9EVgkkL9ykDYp0B0HbCfRmsMoukavQorRubX214
	 mx++B0TXwxVOEVx8cDH6Dw/jfBwR1FFnuL/zKrFUoiUofMwFYZhFGyQXhQOqJl4ky1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828829;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=OTQRAH9Hpbw4MNweN+tBh/t6kSq6sv1jPURGose8FQk=;
	b=H2eVqlvm3OS+mQwc+DH0xY28NMDSvv6wF7VaelcGdpqq9+d+vN63BAOVNhsjtXUORLwJ
	 qfsGrH6R6zC8IZ1Wg4NvNS19cG4RwCYLoPm6QJ259N6kQQ/6JfeKcmzLR8P+Zna9I0EPL
	 YShnGt1tCqc3L84qhK0BbTNv2Ii2wRKtFSf+rBNhP1x0iu+AJjsHH6Mzgi+UUl9HbA7Cf
	 V2PLZUiijD2/gImDHAKpVHMqeH8bUgv4825JE/8mijsrKlaCW+cBAR+46hkUx9m/tzpYf
	 I/02MHELBe6HWfNNLJRVCyj5Zek39cNh8jPvZeuVIL7VMorXcow4II7yofXZGovW2VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=htecgroup.com;
	spf=pass smtp.mailfrom=htecgroup.com;
	dkim=pass header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=DBJMj6JT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.75
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11020075.outbound.protection.outlook.com [52.101.69.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A8E2606A32D;
	Wed,  9 Dec 2026 15:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A8E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=htecgroup.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=htecgroup.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=htecgroup.com header.i=@htecgroup.com header.a=rsa-sha256 header.s=selector1 header.b=DBJMj6JT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sl0ivbstnhP8LwlmQt0lFU90iyXPL3gHDJ+dVCGF6kUisjwjjSz7gVdMOdZm8vQPom7CEfMmxWNWh2RXyVjaG1USk1o46R7ppETJ+E8oTARFcPqP115hXpJPNWAIbGfsa32KCp9eSHcTcp2qmXkoUtrDfxtcFBK72FaovADQLYCKTdInX3oQDfd+KkIwWw0WE43tOoEj6WDq4LiwtoYKwduJx5HY01LGrJsQhcl5Z3HH3SLHdps7LlUcCp3V/5dncxov47qw6jo3+itDGPM3rudFiKs3DNmoH1Xinf8aQTaBVfMAti4epPVVcpco3MmKRWnhqAOhi7U8esQRvE18CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OTQRAH9Hpbw4MNweN+tBh/t6kSq6sv1jPURGose8FQk=;
 b=G90BAdqwYRhXS2IHpONgTR9QR/sIAmR5ZA88Xn0F2ejcOnecOkZtjyQkiuwShQ2XKVvbm0MRA56L4U23nQPZNtLQmepymUQpMB9CeQ6KkVzV7TgHYytJDDqSh+hl0d57lYLaPyUgpFWMKhuTE8V6tt5/hvHaM4kj829T7pBueXRihjB+atYzRp0nKJ6Wd49bKEI3KjcCfWH3qthqMja/n00CkwLloj4TM+R2hL8vVbUqIHTvbbKGxPSk/xCkon0ZFibaojXny1plGpHld9nu1xDBjH0piOd6BA1ZBaAAxAbhJjKYQ7vw8v+J39Ux9Y0L4EZhpdmajK26DhdSB8QJ8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=htecgroup.com; dmarc=pass action=none
 header.from=htecgroup.com; dkim=pass header.d=htecgroup.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=htecgroup.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OTQRAH9Hpbw4MNweN+tBh/t6kSq6sv1jPURGose8FQk=;
 b=DBJMj6JTXFMoVGOT14L4vZzWuMLPlQkSXL5UXBAuQL2QLKwLwR3QdsIsohxG7BaDi54QXkyhpjTxRXdkL/s9VXxJQcRRzm24iFE1IHSJu+lEsFQnwM379hfVIt4YIUMIhcQjz4uszllaLBsa9Qtjc+dHo4ZN5KZs0URjpBh/TnhdIO/kVRqZuPb6nr2lVvLu4/Gj3FIAyp2Y21fyk2kFSTCEd1jvTJidpAb7bCQJ2UfdfOXmCi7qSD37j6ARPqvjbROubQX826sfnNhz/qIskYf1FcKe8F4dbBtkOs0+3aMH9lRJkI0JDMhrYVGh8hfzE7T147vc9hlAMoX0FyEqzA==
Received: from MIWPR09MB510283.eurprd09.prod.outlook.com
 (2603:10a6:290:de::18) by DB8PR09MB4234.eurprd09.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 15:07:05 +0000
Received: from MIWPR09MB510283.eurprd09.prod.outlook.com
 ([fe80::b132:b89e:3800:bc14]) by MIWPR09MB510283.eurprd09.prod.outlook.com
 ([fe80::b132:b89e:3800:bc14%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:07:05 +0000
From: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
To: "devnull+aleksa.paunovic.htecgroup.com@kernel.org"
	<devnull+aleksa.paunovic.htecgroup.com@kernel.org>
CC: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, "alex@ghiti.fr"
	<alex@ghiti.fr>, "anup@brainfault.org" <anup@brainfault.org>,
	"aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>,
	"chao-ying.fu@globalfoundries.com" <chao-ying.fu@globalfoundries.com>,
	"conor+dt@kernel.org" <conor+dt@kernel.org>, "conor.dooley@microchip.com"
	<conor.dooley@microchip.com>, "conor@kernel.org" <conor@kernel.org>,
	"daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Djordje Todorovic
	<Djordje.Todorovic@htecgroup.com>, "inochiama@outlook.com"
	<inochiama@outlook.com>, "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"palmer@dabbelt.com" <palmer@dabbelt.com>, "palmer@sifive.com"
	<palmer@sifive.com>, "paul.walmsley@sifive.com" <paul.walmsley@sifive.com>,
	"pjw@kernel.org" <pjw@kernel.org>, "radu@rendec.net" <radu@rendec.net>,
	"robh@kernel.org" <robh@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>,
	"vladimir.kondratiev@mobileye.com" <vladimir.kondratiev@mobileye.com>
Subject: Re: [PATCH v5 0/8] Add support for MIPS P8700
Thread-Topic: [PATCH v5 0/8] Add support for MIPS P8700
Thread-Index: AQHdgnDauPFQ+KGSwUK33df0t+tl1rdU2P6A
Date: Wed, 9 Dec 2026 15:07:04 +0000
Message-ID: <6e9699b5-d98f-485b-9f3f-4c18ae2da053@htecgroup.com>
References: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
In-Reply-To: <20261202-p8700-dts-v5-0-9d8829ef4841@htecgroup.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=htecgroup.com;
x-ms-traffictypediagnostic: MIWPR09MB510283:EE_|DB8PR09MB4234:EE_
x-ms-publictraffictype: Email
client-request-id: 3bf69436-e976-4f90-8892-e00563a803db
request-id: 302543dc-240f-4528-8564-08df56061613
x-ms-office365-filtering-correlation-id: 302543dc-240f-4528-8564-08df56061613
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|38070700021|10067099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261028144727099003|261102123227099003|56012099006|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info:
 658nIGZLp7qFqn+wpVomWnYE6+z/WbuCe30jf/S9JAgbYy+1n+9xoDVRFaBlqMFvIrL7CP+UCBwSpAczYY0WQ7Z6T1H8fqWx4xOlsnskPhsKdKutjq6vmj1KAtzdO3oT0CgY4o3d1fGMJMH6nDUiDHpJMjH2kpIUi/SucEB0lwYx9TNyEWaShiPW38xeEN7qeVYu+5CNIONwL10BkfdvDsj0BohxfmrVrLDWCwy84cQcpQePzFtO2kDT1NLipWe1D4+7epppdB3abSkSWUNRTKGzmkVpiPaJRxbXttBiMflJbWq34CeS7/zD57srISyKY3mMPwNCKR33bHmSh6D0Fxa6VEJQQ9n5Dq19COwPk7YR5wi6AEKSvOetp3pTzJhj83P6924Wq98YYN+tm2XpqiT3g7BB+2WL0eeC8LgWiGNevl3ytXlK07w4fPtRA4W2gnCTvA8qRQqIujO2YeoV8K6Pbkw0seNXIg1k3OrWrrVb7T0u5lJFh57Q7wq6uP3r8apNI4qYSiOeYXQoPfvDPHUbB1XmghkUdfln865rbt02uO0Mw6KT72RH4Rl25KfWBgHKOTeqVzFRGOBRmyeH1rWHsFXDZAC28Ib3Khtd+UkEJIRvrHEGB0jk6DXeFteZxnpS1jKTMORTkbUHAp5b0UuorFxbL9p51IbU3KpmTKsW6msW8TyEIB79Z+CPt/J1wAAyjnJ9jAjbrxiUbEHMyRXTOVX8UTQvYHiblJzfdqY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261028144727099003)(261102123227099003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NWV0RDFBWktqclVWbFo5RmExVWgwWU1aVnBkc3lvWkxaaXdhVFNkWWtzKzJS?=
 =?utf-8?B?VTEzeGFCNDA4UUlTT3gxTEsyWnVIcUN2U0pLUzlsaHI0dHFtbnpGalc0Q3hx?=
 =?utf-8?B?WWhxY25tZWIzRittSjlyUlI5ay9jeEg1cm9hWEhFWDdSeVRKTVNtVHBYQTJL?=
 =?utf-8?B?Rkg1VXBXVVZaRGpWaG1qRTZXYmRzRGZxc3UvdUN0ODJ3WmpxODVvTC9PMUNN?=
 =?utf-8?B?OWUrU1o5N2lVMDFFdWhGaEZkN2phbXloY0lTaHArSVA0VTd6ZlM1MVd0YUtV?=
 =?utf-8?B?STlQVER1c0ZMV0o0d3AvWjI1QXBOMkd6U1ZNRjRWY3B6SWVBcWYwOHlzMFJu?=
 =?utf-8?B?cWQ1SFNLVTZVcURKN2NXQWh6UkVDdTdRaHJiRXd6OXFyaEtmWTlLRlRwZldQ?=
 =?utf-8?B?Ly9ObmltQkQxaEg0VGs0cEgzQjBjY3I3b3VIeXJSaWlCUE9tL2xyWnBrN2Qx?=
 =?utf-8?B?blpUYXUvcElxQkhQWXJiZE1XRVhPTSs2Ti9wSVpPQjYrTStJdHNScHJWcTl6?=
 =?utf-8?B?ZnpwTDBKT28vWmFuckVCamh3MlI5UTAzTm1hTDBMUTQza3hqRnpjbEp1Nzhn?=
 =?utf-8?B?SU1US05ZbDNvQ2NodG5mZWpJUHVmSUdtK1lLRURiQ2g2aHZ4YjVMbUUyYXhs?=
 =?utf-8?B?ZkZTUGRuSUJpSElRSzVrYXlwSytnR3R0VEEwTTVPelJTbTA3OHlUOXlaWUND?=
 =?utf-8?B?RkVEY3RadFYzTHkxQXRkdzdYWUp5REJURnBMM3Q3TnplM0k3OFpUM3Q5QlNK?=
 =?utf-8?B?WFBoeFBIZTFZeWRTL2pTa0kwaEgwUkVZOVUxOWVjbkxaQUJaR3gycDJKUjlZ?=
 =?utf-8?B?LzFBWFZrNVFzZk5wSStFbHhRY2gyN05PSHFEeTBrNXBIQ1pRMzFlRWpJeS9q?=
 =?utf-8?B?UDJPbGJWeS9OdGpGcXY4UFVtRitUWXVQUXlxcERLTzJsK3ZhMnZZNnh2K0g0?=
 =?utf-8?B?dVc5TmJ3WCs0WnJNdFVWeTl3b3l5M0FEMnl4ZGUwS0tlWS9hejZ6ZHpuMGlY?=
 =?utf-8?B?UTNhV3NOaHRhdVlwanczOEpTTEk2aEpwaXB6eEEvSDU4OGZCVkU1eHNVa2Ey?=
 =?utf-8?B?TGoybUI5L21oUURmQ3I1eGJCbE9DK3diYzAvRU5NZmJJSm1jalVqc3gzUWhk?=
 =?utf-8?B?SWk4NzhuU3JGZ0Y1dTNMNzR1NEUxMzBJWTM1dWZCaUFCRWRrTllZVGpKbWR2?=
 =?utf-8?B?S2I1L09NQ1RtbWdtdW0xV1V4RU1tS2dReXAydUZYMTNNMER6U01RUE1oRU1E?=
 =?utf-8?B?dVE1Nkw0dWlJSVJBckUvU0puQ1hCbDQ1TkYyalA4UEFQamYvenFsVkkrZXVx?=
 =?utf-8?B?VHdHMi81T0ljZ2VBa0lNd09FYTlWZy9EdU01NlMxS0ZjZFZPeTltQ2RrNnR2?=
 =?utf-8?B?MUtCMWlUMkFyaVRsUkxCaU9NRHFDdm9sNnBWY1ZMVVJuZHZQWk1VT3Jwbzlh?=
 =?utf-8?B?U0NicW51MmpxVlRiT3ZEbTZNOHZmZXFjY3FtTS80Vk9uUU5NTFVlZVZ6Mk1S?=
 =?utf-8?B?OHBYRkRWK2RYbHRVT3I4bTZiVW5KNmFFbXNCcHJFNG5TdFIwMXhUTTBselJn?=
 =?utf-8?B?Vkl3bUJ1bllWTmZINUVINkNZcFl2VzFZNEhIekZnZFV1T3BnWHAxVGNRMHd5?=
 =?utf-8?B?Mm53b1RkNDRHYzFjcGVhRC9OcmpLdm0zZTVNTElJSFVtN3loNEppUmo1dlBR?=
 =?utf-8?B?Y21Cd1lqcmVrbENMSTV1YkZkSTJuNmE0d2pnbkhmTmZNMHJpcEkwTVJaY0Fn?=
 =?utf-8?B?VDZrSXJOdjZtNzFBTTRiR0hvajVBM1l1Ti9nK29GakVVRXRwaXR0Z2tSRmVn?=
 =?utf-8?B?djcrOXJWeEZLRkk3NEpVaW5jcTdlSnNxMEJzMDVSK1hOMmdJeWRIM0RtVFdS?=
 =?utf-8?B?ejlUaDI1ZGpWTGpQdE1BeEJ6Ykp0cUM1Qno1K082Rk11OFBsYmYwUlpxbFhZ?=
 =?utf-8?B?clhlMElFRnMxbVJHSXU4ZlVYYm51MHl2dEwvb0NIR0s0Wk1RYUZ2dkk2NC9q?=
 =?utf-8?B?RDJrVkNQTXhYeGJ3bU9sVFNveEJ6L0NtdTNMZUhxVFQrNkZXVFlTZEhOanBU?=
 =?utf-8?B?L0hSUVNhVUQreUhoWlpGRWw4K3dXa2tSYzB3OTB5SzF4bWZHa1FFN3pCQlc4?=
 =?utf-8?B?MzdDN2llR1BsSjVJM3JDclZvTlNubFZaeW52MGlSVDJLdDdiYVR5Y25GZXRB?=
 =?utf-8?B?czIxWE5GNkVWZ0lEZmlHblFJWWtxR0l6NWhCMisvTTROWFF4bzNvWVRTekwx?=
 =?utf-8?B?ejNLdzkxQnpCVXBGNy9rcnZiaGNEempGYy9GYzJtenM0TXFyM3g4UUptb3JD?=
 =?utf-8?B?dXRqVEdBUkFaQXRqSWVYbHVmaFlqOHhrMGVrb2s2eStQbVVrVGZVdC9zSHNV?=
 =?utf-8?Q?9OC+6vVQbfpmOT9U=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <2ABBB55316D6BE4E9CEE89C6E89C599C@eurprd09.prod.outlook.com>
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
X-OriginatorOrg: htecgroup.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MIWPR09MB510283.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 302543dc-240f-4528-8564-08df56061613
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 15:07:04.9718
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 9f85665b-7efd-4776-9dfe-b6bfda2565ee
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iVluI/mkonPxq/vmocH5WNYynS+qqOxeVDTqh6T/6ycUOf8zpCp+wKH1/I952fTrwNTLiPkhweQ//6zixEifV3hTrSqDdUE/kZUQjNLAULo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR09MB4234

T24gMTIvMi8yNiAxNjoyMSwgQWxla3NhIFBhdW5vdmljIHZpYSBCNCBSZWxheSB3cm90ZToNCj4g
VGhlIE1JUFMgUDg3MDAgaXMgYSBtdWx0aS1jb3JlIFJJU0MtViBtaWNyb3Byb2Nlc3NvciBzeXN0
ZW0sIHN1cHBvcnRpbmcNCj4gYm90aCBzaW5nbGUtY2x1c3RlciBhbmQgbXVsdGktY2x1c3RlciBj
b25maWd1cmF0aW9ucy4gWzFdDQo+IFRoaXMgc2VyaWVzIGFkZHMgZnVsbCBkZXNjcmlwdGlvbiBv
ZiB0aGUgcGxhdGZvcm0sDQo+IGluY2x1ZGluZyB0aGUgQm9zdG9uIEZQR0EgYm9hcmQgY29uZmln
dXJlZCB3aXRoIGEgUDg3MDAgYml0ZmlsZS4NCj4NCj4gVGhlIFA4NzAwIGNvcmVzIHN1cHBvcnQg
dGhlIFJWNjRHQ1piYV9aYmIgKEcgPSBJTUFGRCkgU3RhbmRhcmQgSVNBLA0KPiB3aXRoIGEgY2F2
ZWF0OiB0aGUgQSBleHRlbnNpb24gaXMgb25seSBwYXJ0aWFsbHkgc3VwcG9ydGVkLCBhbmQgYWxs
IFpBQU1PDQo+IGV4dGVuc2lvbiBpbnN0cnVjdGlvbnMgYXJlIGVtdWxhdGVkIG9uIHRoZSBTQkkg
bGV2ZWwuIFRoZSBkZXZpY2UgdHJlZQ0KPiBpbnRlbnRpb25hbGx5IGRvZXMgbm90IHJlZmxlY3Qg
dGhpcyBmYWN0LiBWbGFkaW1pciBLb25kcmF0aWV2J3Mgc2VyaWVzDQo+IGltcHJvdmVzIHBlcmZv
cm1hbmNlIGJ5IGRpcmVjdGx5IHN1YnN0aXR1dGluZyBBTU8gaW5zdHJ1Y3Rpb25zIHdpdGggTFIv
U0MuIFs0XQ0KPiBUaGUgdHdvIHBhdGNoc2V0cyBkbyBub3QgZGVwZW5kIG9uIG9uZSBhbm90aGVy
Lg0KPg0KPiBUaGUgYm9hcmQgaXRzZWxmIGlzIHRoZSBzYW1lIGJvYXJkIGFzICdpbWcsYm9zdG9u
JywgY29uZmlndXJlZCB3aXRoIGEgZGlmZmVyZW50DQo+IGJpdGZpbGUgWzNdLiBUaGUgQm9zdG9u
IGJvYXJkIGhhcyBiZWVuIHN1cHBvcnRlZCBzaW5jZSBjb21taXQgNmU2MmE4ODgwMjliDQo+ICgi
TUlQUzogZ2VuZXJpYzogU3VwcG9ydCBNSVBTIEJvc3RvbiBkZXZlbG9wbWVudCBib2FyZHMiKSAo
dGhhbmtzIHRvIE1hY2llaiBmb3IgZmluZGluZyB0aGUgcmVmKS4NCj4NCj4gSSB0ZXN0ZWQgdGhp
cyBzZXJpZXMgYm90aCBvbiBRRU1VIGFuZCBhIEJvc3RvbiBib2FyZA0KPiBjb25maWd1cmVkIHdp
dGggYSBzaW5nbGUgUDg3MDAgQ1BVLA0KPiBhZnRlciBhcHBseWluZyB0aGUgbmVjZXNzYXJ5IFUt
Qm9vdCBjaGFuZ2VzLg0KPiBXZSBhcmUgcGxhbm5pbmcgb24gdXBzdHJlYW1pbmcgdGhlc2UgYXMg
d2VsbC4NCj4NCj4gRm9sbG93aW5nIHRoZSBkaXNjdXNzaW9uIGluIFsyXSwgSSBkZWNpZGVkIHRv
IGRyb3AgdGhlICdnZicgcHJlZml4IGZvciBhbGwgY29tcGF0aWJsZXMNCj4gYW5kIHRvIHJld29y
ayB0aGUgYWNsaW50LW10aW1lciBiaW5kaW5nLg0KPg0KPiBJIHBsYW4gdG8gYXBwbHkgdGhlIHdo
b2xlIHNlcmllcyB0byB0aGUgdHJlZSBpbiB0aGUgTUFJTlRBSU5FUlMgZW50cnkuDQpIaSwNCg0K
QXJlIHdlIGV4cGVjdGluZyBtb3JlIHJldmlld3Mgb24gdGhlIGR0cyBhbmQgTUFJTlRBSU5FUlMg
cGF0Y2hlcyAocGF0Y2ggNiBhbmQgNykswqANCnNpbmNlIHRob3NlIGRvbid0IGhhdmUgYW55IHRh
Z3MgeWV0PyBPciBzaG91bGQgSSBnbyBhaGVhZCBhbmQgc2VuZCBhIFBSIGFzIEkgbWVudGlvbmVk
IGFib3ZlPw0KDQpCZXN0IHJlZ2FyZHMsDQpBbGVrc2E=
