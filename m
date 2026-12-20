Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.59
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797798061;
	b=nRSUd5JMrTYYLyk7Iv3pPFVeas3upNQnK7JY0hHPzHuMANJOXSvkJAcv3OTukdpc6tI9
	 z2zOE0V7IC6hBcmO5S8tSEVvcB4nyKul3HL4l+eAAFftG3IJKRW6GEZGHxysQvgFpYPmt
	 xCGqoXQHAQYih6B7uyERjwofbxvi3mckwHbiC+X62B7P5QeZzE8y9rQbNJyy7ptVaTXZd
	 3wdl6hue4mS9u1tWkzsCRNp/qFd29JSK4SP0qWhu2LSCET3ecDFiP/THMpnfk+im7nn7Z
	 QEP0DXR8d4UIPX4dRZQSJ0s/4xOwim+Pxz/vemNYSYzbbxmG1dOuFQ55GbhW6v2qplQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797798061;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oKAt5UbtSSxB9/9D77TPl30N3WrEySXKSe/FRk62ZxU=;
	b=bxhnARwIKByI5GQfQrEsm6g/Kak5lpjy92uArSiv0SpoIiDoXLkLxmKIhGOjKBDk0OJd
	 qxodQHgu6mpfL4QxzhbE4goFVy/T51k/VuxdTUlafEEGvVAnRGVoMIu/pO8TQkd2vHl7D
	 /seGn0FSYP58vmdgr5FrG89slzRK4IuZjWWNQ8lYzbr30u78ylg10C78ZL6fOOvp2OWRO
	 sn4zWx1euNtdHDQRy0LhdmFR9y09l5UcQi0vA1rqKIKUQ2UvThZkEqkcSck7mvIW/YtfE
	 hx17dRO+F6chn/+L+CgpaF1x4nV3Q9DVAb5QqSkUI9AufR/wBwwQSwgdPmpLVWkqLCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=m0LvXzqd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.72.59
Received: from SY2PR01CU004.outbound.protection.outlook.com (mail-australiaeastazolkn19011059.outbound.protection.outlook.com [52.103.72.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A734606A31A;
	Sun, 20 Dec 2026 20:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A734606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=m0LvXzqd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CuHpx+OIvC4+AJ1BMBNlyw7JV6u/O/YHMgE0lnSZ4nulxpIaQ9UVYfZ3CMAWpv0OCLJFENNtpUGJf69sqkQEHysS2mhlvmMJz9dETAlxHDNYdMWuIEJiA6U5dZHTGN3HL/G6JAY8w7CZR8DqCaEQlTPa5ShwxZZuzKyaGh687IEA+FOC8O1JyQiygiDgmVh3Jib3rATJoAM5CLkFbqmO9y7YCOG575QXlntAh7sp1BXlYakwSe2dfEmmH4Ybu5JzWTAQEzcC32o7E0j4nXJjWrpRi5CEiz9N7Ng2C2umxloG8a9isBPzb7pqBFma3uzkqmWTkxTohX8eI/bG6wH+1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oKAt5UbtSSxB9/9D77TPl30N3WrEySXKSe/FRk62ZxU=;
 b=bGrAUH37cgbAxcg89t01vtUt6o8qk9ook9VlCfleS4oP8uanVRZ4n/zp7CBZd+0fIqasa+s0gzSpMb8GjrolwkAQ0rItB+vPCJ+dpPPphn3/qMEwkS6I7F9kIbwudDAYbytpY3rN5DlztKpYzzklgFAgt9AEoDeRav8JIxL9hb1QIA6lEpFh+9ZZvIbtLEpGRPF/t3RjTi2Pg1nBaX+nIgHp+yAFmO2y7R69eGDlna2b3OF/ERzgtcT1U/ZYppPnrSPR9+s8oWZhfsj58A+9K4iGE0SSvDWQnmOUgj3tALUzavMSsG4WnT3OXj2IS0ufBcBwMXtRyJhyaIvrYW2/kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oKAt5UbtSSxB9/9D77TPl30N3WrEySXKSe/FRk62ZxU=;
 b=m0LvXzqd0cfGOGzpvSjAj8netAu/ZXt1hkAIrp41+RkMNhsa989bR+BDzQ4UQrTRFfKV69/1HtLv6ETlDDNLLKQrqVEFdZNtVYwsWhm4RHgf2Atd05MyZksVmdwKZ76k6xUou7Oj9jN+flpjH11k40VVF7jo+CPG7tWme2sdiEQAAJ6hdPfanMfNuB9NxpGuc/kAsEQzZ80RLHASppq3vixrYSeu2Gs/sJzWzc5Px6hni/c5fcSeCaBQfFVjGFJT0JHlbJHsSougLv/tnXxPQGV9ZgYvp0gi1kPGbtCPlaRz8rm0gSZqlbfH2jkn1y5oubF7PxgVITSx6x5/Moc8qA==
Received: from SY5PR01MB10600.ausprd01.prod.outlook.com (2603:10c6:10:32c::14)
 by SY7PR01MB11162.ausprd01.prod.outlook.com (2603:10c6:10:333::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Sun, 20 Dec
 2026 20:20:55 +0000
Received: from SY5PR01MB10600.ausprd01.prod.outlook.com
 ([fe80::db5f:2818:b791:cc19]) by SY5PR01MB10600.ausprd01.prod.outlook.com
 ([fe80::db5f:2818:b791:cc19%3]) with mapi id 15.21.0731.009; Sun, 20 Dec 2026
 20:20:55 +0000
From: Zhang Jiaxi <Z1529105815@outlook.com>
To: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio
	<konrad.dybcio@oss.qualcomm.com>
CC: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH v4 RESEND 1/2] dt-bindings: arm: qcom: Add Xiaomi Warsaw
Thread-Topic: [PATCH v4 RESEND 1/2] dt-bindings: arm: qcom: Add Xiaomi Warsaw
Thread-Index: AQHdkL+eCJy1+o9ahU6kzPKFDYYzEw==
Date: Sun, 20 Dec 2026 20:20:55 +0000
Message-ID: <20261220-b4-warsaw-minimal-usb2-v4-1-85beb82cf1b6@outlook.com>
References: <20261220-b4-warsaw-minimal-usb2-v4-0-85beb82cf1b6@outlook.com>
In-Reply-To: <20261220-b4-warsaw-minimal-usb2-v4-0-85beb82cf1b6@outlook.com>
Reply-To: Zhang Jiaxi <Z1529105815@outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SY5PR01MB10600:EE_|SY7PR01MB11162:EE_
x-ms-office365-filtering-correlation-id: 9da91abc-d9ea-486c-3797-08df5ed6c0af
x-microsoft-antispam:
 BCL:0;ARA:14566002|22091999003|25031999004|24121999003|15080799012|24021099003|39105399006|25010399006|31061999003|38102599003|22121099003|8062599012|19110799012|8060799015|4140399003|26104999009|3412199025|440099028|102099032|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?aC9CckYwT3MxSFh5Rk1QMHE0QzB4d3I1VmRhVWVUcVIrWGFYYzVkQ24vU0pC?=
 =?utf-8?B?TlBUVmRWUHVvYnlRSWVHS3VNMSthN3E3ZzFXbHZRQkg3MEplYy85bUlJNzVw?=
 =?utf-8?B?dXRLV0lwalRmaVZhdmowbm5lNEVjajRoRTh2eUpjL0ozWTdzTCs3bERFSDJG?=
 =?utf-8?B?ZWkxVXhhbE9yeVBSdVIvaUxCdDdUYXdhTkliaHI1Mi81c0lQSW5jcU5xOTg0?=
 =?utf-8?B?NVNBMHMzSk1YMG0ybHBoaDJsNnVqR0lsakJvUldhbEJEUFJYc0ZtWnRzdk1V?=
 =?utf-8?B?dGF0VmxxNEVWSjJkYWovL2N4UUVMQlNVWlZCcFBZYVVKQmtRQmxMazhvd2Y4?=
 =?utf-8?B?ekRwL3d0L3FYemgxTkg4Vy9INlFndW1lUHpEeENaNE00SEx4d0Y4ZnBIWU5M?=
 =?utf-8?B?akFNSjdXQUxIaUpCaXpJQWRiTWZua0RrOGYyWjdHWktGd29GWGRZVXBHVlBi?=
 =?utf-8?B?UTNMQUwwNU5ueVNxcFlYZjJlUkg0MHdpQ2txL2MyaTdmRElaWDJkdlptTFUx?=
 =?utf-8?B?UElkcm5uTGpvRllHNlFzWUdZSlRxYVFnTVhpNTg0WFlHZkxkN0grQUJBYlIy?=
 =?utf-8?B?VjRLYncyS1Q4dHVuNUJaWUMzZnA2U0VGUG41UVVsdE5QeWlYLytoNHNzRGlp?=
 =?utf-8?B?c0lWcCttZkFsQ2svdVkzZ3NnTDJqdkExZjU3NWJ1TUtOYXJ2SjlXQlJBalFB?=
 =?utf-8?B?cldBaW1HVUxCbmVQLy9iaU9NdllFNHk4Yzl1SXJjTHJRdU9zVWdOTExDQk9k?=
 =?utf-8?B?SWt2dVBIWGVuYjFFOVQ0QkRBMEYrcTJVZTY3d1o5bWlobnlEQWVuYjZuVDAr?=
 =?utf-8?B?Rmt4VFVHaTVlMXV5NG1CUTdJUUdaQVJIZmVRdU52M3BpeXlOMzdGdURHeUF5?=
 =?utf-8?B?c1M2amJBd05NS3RSVUhtUFU5RkJXRzFaNFZCZHNpZkpmRmRkb1VsQ1NER3E1?=
 =?utf-8?B?c2lzQVlsK3FhM2tvWTF2d3Z0QlU4U3psaEIveWRMeDZwdnlraXh1eitZRFZ4?=
 =?utf-8?B?UDdFZ3BaemxNR1lUS3RqS295ZjZwc0FmMzlBZVU5TjdlMTlzN3BvM241K2hG?=
 =?utf-8?B?VUJ3emtld3FmVGNSeWpscktrUFluODNXYkNzbFIwNmJXTFYxc2VDN05mcVpw?=
 =?utf-8?B?VStqTHdDcmRqandnaFA2UFNnNElvWStNR1pCTW94RURtdDZsdE0rMEZ3Qm5O?=
 =?utf-8?B?clJDV2hHLzJaNHE3UWkrSzBISTYxMk5xZHYyZUVQQk1HdEZQV1ZOeDV5Y3lV?=
 =?utf-8?B?L3libllhZUJxS2hzSUIydkEvRm12NjVBTHNLL3l4SG9xdzNaNjNtUHhHckFQ?=
 =?utf-8?B?M3hMaHNzNjFFUUFCMkdTcFNiTFdtd1h0QTlvVVFNaG9Za1lDa28zZUNYOTMz?=
 =?utf-8?B?QXd4RHgyRHNra0hUSldEcE1RNW0xTk9YMnA4ZnE2ZVgzT05lSlJBYWtBbVdD?=
 =?utf-8?B?Nm1CWjJBRk90Y3VUVi9lRUxHN3RkRlpCUzBnQzZMNjFjVGpzekk3K1B5Q0du?=
 =?utf-8?Q?aWpUEU=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SDYzUStrcjQxcUdraUQ3UmxuU1BLYm1OSzJ0dm1zSkk3UFF6ODl5RERqelJ5?=
 =?utf-8?B?K3FrMmMySUJQaHVVRi91cktrSjYyb2J3QzhSc0FCY1FJQ1ZMeGZIWHlJTDgw?=
 =?utf-8?B?MEgvVHh0TkNCSlkxak1ucllHYVBBbzBselhLenc4MGZ5MnRsZVdiQ0xoZ2RU?=
 =?utf-8?B?WnZZU0F0OWFCKzIrTGpRZEJQQnhGbEZ1UWt2L09pQjFOdE1jOVRyemlZajNS?=
 =?utf-8?B?V1RJZWxmaTQ1QzRraHd5cmJuL1BtU2cwSGZYdXRMd05jbVIwQ1pzNUlObVgr?=
 =?utf-8?B?Y2VLZ1JYZDRNZ3pmdmNjMGJLaTN5ZXhzOS9OV3RHcEpmYy9SSGFsM0xrdzFy?=
 =?utf-8?B?MjNQZDRHeFprNVZDK1NXQjVaNHd6OCtGWURNQmZrOHhZdGlPUkc0L3lvVFZJ?=
 =?utf-8?B?VjhBbHBEbDdmaWVOQ1BLTTQzUEpmUzJySFlxaWtwNXowVy9iN3JNNWtBbjBa?=
 =?utf-8?B?U0RzL2E3YytFcnZYTHpiQ2E5bWRTN244c0RMVjA4K2xaN2pwQ3FZL1U3aHJL?=
 =?utf-8?B?RVRCNmNLblRtbUFJOXJYWHMvOGNCNGlhTUdtU0dpVTJNMUhJV01YTFpOWGUr?=
 =?utf-8?B?L1VyMnh1TUM1YWpyY0NNY3lQSGxnMVRBMDRUTWNlVVczb3VnUzFvZXIrbXVL?=
 =?utf-8?B?dHBuc0oyY0NOY1R6Q1QwY3hldnV4cmN1Si8ySUo5NGRHV0crME1ZaU1tN0c0?=
 =?utf-8?B?andlUkxHK1FqekNtK0s4WmREdURKVGNvUXQvSkM0cEJnNXVoSGxZekt1SDg5?=
 =?utf-8?B?TGNEbEZNRTlSU0FhLzBZeElXSFUvSmVQNWsrN1laSHh6S2diVHVSeldxb2F0?=
 =?utf-8?B?bFQrVHJIR3VwRjErR1FsNFJkN0xMR0FuazkvOFIwTFFKaEkwTGFuYnZrVWVz?=
 =?utf-8?B?dTY4ZHRCZ1VlSXIwbzBwSVpUSklJWm1hdDdiS2ZtbFV5VmdMNzVqbnUzNHFM?=
 =?utf-8?B?YVpoVE5RdEluQ1RUUm1EbCt5R09PQzh4eEhUalhjakFLY3VXemhpQk0zRGh0?=
 =?utf-8?B?Wm9MN3pUWXNTU3JmVDRvVG9CVHh5REV3c1NadkEzeURCSDZrQWhnMXJZSkN0?=
 =?utf-8?B?cytpaVQ0YWMweHVlZzI0Q1V3MmhEUitrUExBQjQ5TVBOWmNZMmtUZXR6bHZp?=
 =?utf-8?B?cW1rZ0YrVWs4T1NTdjc5NGhaQkJoYS9VSXQ4Z0Y0eW1vaWRJVnhhZUJCMzBx?=
 =?utf-8?B?bnpqUGpVdC8zT24wNlFtUHdYMVViNUVtMXZWZzRxUnA5dTJZUysxM0loRk5j?=
 =?utf-8?B?RWJPMFVxZ0J4SndPS3d5b0ZOdjFlSXVtelA4T1RmV0NoN0J2WkNGTkFMdWNa?=
 =?utf-8?B?YmRjVUlNMGdweDJ4QVQyYWo2TEtoTzV5YnJnbHNWM09lSllnRzBXVlJzOTYv?=
 =?utf-8?B?UldGaVlxRm96dmNHUmtNTVNIYTFOTVlOVk9DZXNwV0VwU200eXBYN2p4eTFz?=
 =?utf-8?B?L2tMYWk0ZmRFbWtlWkZMQU1va2FmeGNQcFV1UTdyMG9LV3pFdVRUZ0Fxc0Jy?=
 =?utf-8?B?RXZ4NjR2dmZ5UTlIc3FJSURmNHhrOHpldnJ4SzhJbWVkbElHSWxraTVOV2Jm?=
 =?utf-8?B?MmdMdUU1MVJWYUlWU3I4RWZGcEZERkpOZkdxa3dKcW1lS0JQNDdZejFsYXVV?=
 =?utf-8?B?L0lsVlpYVVFaaDZoVmlqUmV4Tm5zeHVhVkdqdWx3eURMOW9HeWdmUHlFZldp?=
 =?utf-8?B?d0k5LzNybDRlVnF5QUMzTEV6V1l2Z3hraGdEV1paWEF5bDZROGJvSjREWFJL?=
 =?utf-8?B?d3RHa3k3U21tT2xxNldBMERpZW85eFBlWW5YZXUvZjNuaVVLVy9kc3VHVGdp?=
 =?utf-8?Q?dvwF3tdHUJS+w0xeuPDpW4uMqTua2LlEW7lHA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8A8B97AD67CAD640819ABA03286D2C87@ausprd01.prod.outlook.com>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SY5PR01MB10600.ausprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9da91abc-d9ea-486c-3797-08df5ed6c0af
X-MS-Exchange-CrossTenant-originalarrivaltime: 20 Dec 2026 20:20:55.7906
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY7PR01MB11162

RnJvbTogSmlheGkgWmhhbmcgPHoxNTI5MTA1ODE1QG91dGxvb2suY29tPg0KDQpEb2N1bWVudCB0
aGUgWGlhb21pIFdhcnNhdyBTTTg3NTAgaGFuZHNldCBjb21wYXRpYmxlLg0KDQpTaWduZWQtb2Zm
LWJ5OiBKaWF4aSBaaGFuZyA8ejE1MjkxMDU4MTVAb3V0bG9vay5jb20+DQotLS0NCiBEb2N1bWVu
dGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvYXJtL3Fjb20ueWFtbCB8IDEgKw0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKQ0KDQpkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZp
Y2V0cmVlL2JpbmRpbmdzL2FybS9xY29tLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUv
YmluZGluZ3MvYXJtL3Fjb20ueWFtbA0KaW5kZXggYTcxNTc3OTU4Li5kZDlhMmNkODkgMTAwNjQ0
DQotLS0gYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvYXJtL3Fjb20ueWFtbA0K
KysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2FybS9xY29tLnlhbWwNCkBA
IC0xMjY1LDYgKzEyNjUsNyBAQCBwcm9wZXJ0aWVzOg0KICAgICAgICAgICAtIGVudW06DQogICAg
ICAgICAgICAgICAtIHFjb20sc204NzUwLW10cA0KICAgICAgICAgICAgICAgLSBxY29tLHNtODc1
MC1xcmQNCisgICAgICAgICAgICAgIC0geGlhb21pLHdhcnNhdw0KICAgICAgICAgICAtIGNvbnN0
OiBxY29tLHNtODc1MA0KIA0KICAgICAgIC0gaXRlbXM6DQoNCi0tIA0KMi41Ni4wDQoNCg==
