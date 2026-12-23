Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798026622;
	b=pg/zGq8VvR+2oFPzZ3CXQtwEVC6h8bJ0VpRv+aCdEeuDB0LKOgaLd79b9/Nlt5rLVQqJ
	 WHdwx6kHxvmPxgALjWWR3vnZtTaaBVoZTggOTPRJIruoDNXEhdDwbY6sVEreAh3QrfcQ/
	 /HZPRghkC0Qagt3li1udwzocV8GiTrySrY1P4t+9mKRNz2C8jP31O9icoS6/KI8xJylLH
	 bEV9LUShEdYebjXL/n5UgzuKUa9hj46O2KIlCpYArecI56QJqocYYc/JvR8cs13gvP8nI
	 zqQdR6lpPsCtXfY1A3tV6GZcTeokdYWL4/xoziV8HxAXWlTwl1MIoVSHdVZCxXz+tzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026622;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=ztL2bDjK3/iB1OOUM5pyJ/6+o02PEVKXfLQM1+TXUpk=;
	b=S0fbeCVLWxyyOAgVenH8lz7OpbyZHCuEdeWeRaC0yRx0fsB/XWy1lm0OWS3r908rWSsX
	 e1jl9J9Y00W78gWTJIppBkrRLA4aPiV3wIuvswWx/mlszQbHsH7rwDiok9BmQt72MiXDO
	 gSY/W6UvL1+Zhm1VTfaxNzvqO4vgBUyacWs4YM3FgiTzth/IHnPFU049AueIdgsy3oRda
	 0lz656MqLOS4cEVoneQIvMp07F0PM9ThMBQcptAu2gq9SGMZaWD7+X3jEkgbO5QfGOC8h
	 OaqrZBNfBu5V8bjoJcC3olJla6ykQ3JVwgdXO7JKug/+dh775Zca+tHAcV/bS2KkbyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XvM8lXEc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.26
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazolkn19011026.outbound.protection.outlook.com [52.103.13.26])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86908606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86908606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=XvM8lXEc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L/F+3yAvsDQH//RlS8/TyI7FwnAp0z+22xJhvMofAvbv38/ZI/iVjTiUg8jduRpH7aomrTH7UU01w0oLnKe7NIOykoHqoULr6K3ALMxaMhHYIGwTf191o8Ib6hDc0PWX1kgnaD/7L1zQSMiLB5nhaKO3M+2xJOGFHHs4uj3rtpaTyi6iUdB2lWROxdpccnC/jG+PyYDW+zWceqDCo7TTyVaf3PpuNFWAgtXp/qqqEeO68YLRUks12uwJnFokZweG4ZEQqttg1JIoygtKC6AIZs2A8sNb5vs3Pbtu41+WJ4BHh1PBO3BswW1LOCvCQOmOXzp9rcPZVPGWR7gLsT/F9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ztL2bDjK3/iB1OOUM5pyJ/6+o02PEVKXfLQM1+TXUpk=;
 b=kgp4oNCjrsY8eOWF9QkLEWBnkioRDKLAjeo0hn1DozsvcEZ7uxoAQZCefpLV07eKzP94urvQQqDmHMtVH5+RuUNtYtxksRTvMqnMk3nuDU2oIZLcEnCeoH3d0nmXGnFRxMxec/UrjMOhU07oLjpgQIsg0Jo7G8aHbgnUoP15fEt3bAVRWyC7GkY7JXfKqng722EwMUEjbEw8ZOSa6pJw0O5P+yUBCupCqmEZl/SOn/o686k5RJ4Hv548OJLhGz0Rw7vijyd0eMMagWHf4gG0naEiDlGxSiEAgI/nSdWevOjiY8NQdwHSYehFj5TVeeyjdE6SNlbe/B5hQhwvuloEZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ztL2bDjK3/iB1OOUM5pyJ/6+o02PEVKXfLQM1+TXUpk=;
 b=XvM8lXEcVI9hrfMXsD+YWwcfjBLe+D3jZ0FEy1F43SS9TasWuZALKSk3MrmmECXS3lOqyzhhc9W0GykHSJixaygBFrl5GLFxAxXgPg9XYg6x6qJJhBFgm8HMzKzSRpmk1G0IGI+HqOy2Vagi6Rh805WiDe94ovK5SzJ95cal8kY+1tvuqSWUYSH4dG7mcUxa+It3feo2dF7NbH/Yh3LQ0elGwHZtkCZv/HA4FLCuCYd9icU21zLYgp6+oISX8UooOtGyTrv2p+2SdH+bwBjP14hQqs0BNi04Q4pe51A3Xk4PpHXxbQnm1ZkxQSX8g80TfKW57jErQdzxiFP3oZ/Ojw==
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM (2603:10b6:930:29::14)
 by BN0P221MB0622.NAMP221.PROD.OUTLOOK.COM (2603:10b6:408:148::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 11:50:18 +0000
Received: from CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2]) by CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
 ([fe80::bde4:f456:ea01:16a2%5]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 11:50:18 +0000
From: James Buck <jbuck2005.linux@outlook.com>
To: Yiwei Lin <s921975628@gmail.com>, Chen Yu <yu.c.chen@intel.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, K
 Prateek Nayak <kprateek.nayak@amd.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Andrea Righi <arighi@nvidia.com>, Christian
 Loehle <christian.loehle@arm.com>, Usama Arif <usama.arif@linux.dev>, Tim
 Chen <tim.c.chen@intel.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Thread-Topic: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Thread-Index: AQHdgKScGqb5hZsMBkmXRI1+ZcdjtLdpcvkAgAEynnE=
Date: Wed, 23 Dec 2026 11:50:18 +0000
Message-ID:
 <CY5P221MB0926805181AD86B48BBAC17EBD27A@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <20261222173026.53806-1-s921975628@gmail.com>
In-Reply-To: <20261222173026.53806-1-s921975628@gmail.com>
Accept-Language: en-CA, en-US
Content-Language: en-CA
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5P221MB0926:EE_|BN0P221MB0622:EE_
x-ms-office365-filtering-correlation-id: 3542ce07-7bc3-4ff0-1410-08df60eaeabd
x-ms-exchange-slblob-mailprops:
 Z9TzpHVL8qo66q/I2BQDGqmFnMul9MvFfcVpog93oSySvvrHXHAODiOo17MC4eWSijvC2RwLJgzRuYeaa6bJ6imcSoFvw4Y9p1PdSeiqfiYkI0Qv8P2SaJ96k7fJKHiL4BexQQEZOEz7L9mMkk8jM3Przi1ex1MO3IYBfzV+SNfN+QTnRfmrWdP8PVT4q92Ftlt4Ox6Unz/qGfQwVGQFUEMdV9D59Hr2GgOu8WS3OQUfmGR7c/ORn0CxsOC02Zgcavl1eqalhnfdtJ7aUtLY9jCBEA5wyf549umYj184g0xaAHw0u1PecSnKeSfUvBPfHgZy41hzhyQtLijoEfwu0st8XBNpjvT1TWJwMVLK4OmxEvX9ryGsm8M1T0lQrKmg/pyMsRBQspK55uO/dGxKRFtYdFksLKn8uTxlkQ1AZKJgA161PN06bDWlKFPOdAlGKYFlEqCqZDFhiAgxEWyCLRCmY3hKUBrupBlzt8FX6PhDRao40Yb7R7Cn/IyxK11NVztv11dA86gH1cc/1sGoEgD/S+k4r0/A4ElZ0S9Gw/gtGn97VciOO6E5+gIdGHQDWsyTT8SxGugOY/fuvYTU9Oh+zR/KKXhy/J3ypJ2HcrGeH9KB/xolgkScEkRVTOwKHQ0JQnKO4SX9QmRZqNRyRX6NNK3iCHCY4o018411YN6rHria3wlmTN5jywNMLLQ09aBdHQl8Hb3ck6c0WfqScwnjjKSBAn9Ue6uzIMsGRW/cvgzHgz6Yh21kz4rhPMgE3j5VAmg5eJRq5juK02xFvPFN7XSrSZkOJ+/f8ji2b5exlopV/fGbSCXEIh1yazunbVq7qhsohnAxfmSe2Vmwwv5+0vj2DX6Ew5pq8tykn6tV4T/pvHLa+Q==
x-microsoft-antispam:
 BCL:0;ARA:14566002|37011999003|15030799006|24021099003|25010399006|51005399006|15080799012|4140399003|19110799012|8062599012|31061999003|8060799015|56899033|4302099013|10035399007|440099028|3412199025|102099032|1602099012|12091999003|40105399003;
x-microsoft-antispam-message-info:
 =?iso-8859-1?Q?NT9wa5CxDUeHPzm0HRe/pk7HSWzCEUysORyz8xbZ+rBRhjEc0N1ffznIVL?=
 =?iso-8859-1?Q?fMkASWF3N63LfNIDioO/cUB7Vymgz59CbLvox0D+o8CS0ehHYE/emZZn+h?=
 =?iso-8859-1?Q?CclulCoR+6Qk4LUQ7oa8B4+AcNePeLcWNjri2aUBScP7niseMEjRTisUUy?=
 =?iso-8859-1?Q?l2fHUeDk3Gl62R39ZMOSCF5i609EDIdBMBD3XHWnJdy0oewwMgPeN9WMxo?=
 =?iso-8859-1?Q?CJMdN3NGoZd09r/d175dBu/zT0sgMeGZO1pmtRYEQZaemIBLP0DHCZKcOi?=
 =?iso-8859-1?Q?qNjpm/JKlwKuI7iiH7eBsphRJ9iXBYmzhdkxsn6D5Z4pyPhR7KLTOLkiuL?=
 =?iso-8859-1?Q?L+8Iu756fJ54kJZZX1tf8FTNqTZQh+shsON1JwfoP3Kq06ItJPIoISLYHz?=
 =?iso-8859-1?Q?zJBhcu2kXEPvQOxrwnjPx2SjH7hVCo4RbhORHf16wNvaOe9i9aiQa9UC4Z?=
 =?iso-8859-1?Q?j+0dRf9dqH9dGNIdPVcDKlm95cPj/kyEJ+btBeNVzpfyskkiPjWL/UJ6if?=
 =?iso-8859-1?Q?5hCei/YItf1XkaKk9j10Q3jsdcwXjIa5ocoMqkm6LAaVbTrqdSHPZHvDlA?=
 =?iso-8859-1?Q?IGYsh0pFm5/vE2XM4yhXZEnaPjwi01dBltDK0SFwwxFXLvVaoRuzpi7+c/?=
 =?iso-8859-1?Q?rt6O5bSUfhI1uHxkWq1HDQvzbNItr1W5UgZnV1P2HOYdcdyUen/kqx1JMG?=
 =?iso-8859-1?Q?3PaksL3q8yfenpEvQT6d1OT37p5NUgGx0JvEqPhTEua/0AdTx0p1HPwd9C?=
 =?iso-8859-1?Q?riq+zr4Qbog9GXj1z/b3rgVoLBjWIbWCtrhXLsT6zKGqxh8R2F5L+C8AQm?=
 =?iso-8859-1?Q?DXqw/7MVWQpzKdFrSBluW6NqgNtQR3h6m/34y1ajd51PYw+dbiN7DeNhz+?=
 =?iso-8859-1?Q?eq+KyV9Fa+Z6x5u1i5860wWgHMpVmbUjYXqaPqdwi33L850BZo069MyRpM?=
 =?iso-8859-1?Q?5BlB2p276sJ1jxSGo2GZjSc7yM6qttCmyLYmCNS8ZkdTNyBuywKbWY36w6?=
 =?iso-8859-1?Q?aEkztvsqpka73X7Zca5L2UCmUNwc7xaHqI93iLSmnVVE1htisYxdoKmGOR?=
 =?iso-8859-1?Q?FSmfhRvhcjIYOhbWrVpfCUdicK2waQIjur5qtj/Yrnel6fHvgSN7sRVIow?=
 =?iso-8859-1?Q?U7cV1D5w=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?T+ZpB9oyhjfwuUULUhMQweMouRdgwz27J8E2itU4c5259Zu0rDCv6pIHTY?=
 =?iso-8859-1?Q?L6pKLzaQi+VF2sXu3LBXWt8dG792aLTw1q6mMg/OlHDeKrUesqSt303Csv?=
 =?iso-8859-1?Q?hdX+IP9/uujEjAa4yQ23QdxdnF2It9cYLjukv04e/pm+d1JvRjTzU9pdyL?=
 =?iso-8859-1?Q?/aQ9xXvN9Z7Uio++pgvsUFYo8Ak1VT43kNiwAsnAPde/KYSi8EomdEieNJ?=
 =?iso-8859-1?Q?O/UlNX+pot/3W3vU6bFSDrc2HLQX7R5y32KW5y+yE+XII/eLcMzXwmDNgS?=
 =?iso-8859-1?Q?EK7bwEI1Uw6ysQBsjwWAzH7f4Wj3CJnhFd2BYwflE79XInSJ+mvmy9QFSK?=
 =?iso-8859-1?Q?F3Q3FiZv1aipDNJIjvL31nlzwZ6Q+23QcHmoG0QoqQYc/4QLLko51fcSJZ?=
 =?iso-8859-1?Q?3QuJyh+g1MtFQ+Y63AJRdregXl8e2zELWuQ/mx8yB+J+V0KZXftTdcHVe6?=
 =?iso-8859-1?Q?/5fTRPfFOs+nq9Ob4yEWEp1SSUAI32rWO8PH0VYM+WFOW5aLgIsnlRlPCW?=
 =?iso-8859-1?Q?SHhClvWoIYO/EDz3B5EuDfknF122pjhc218Jsn2SvKFigpXKhrNfN/JS2U?=
 =?iso-8859-1?Q?D2nD7I1Ddp+AOMlGjB3GbVZsRbfPEV3hodiGwfhxbJ+l48U1c2jGa9z5Ga?=
 =?iso-8859-1?Q?2sFoxEW37WE9poI4D/RmjliOIdZeYGY576QQJFuhpvlhmDr4rfpYdOpDB6?=
 =?iso-8859-1?Q?FKhHOPeuUdq5eosc5FbYD64Y8gEk01B+eG4jFMEkNPrexirlc4TBrzBKzb?=
 =?iso-8859-1?Q?dIs/geOroSFgJmP5w8rhaxVyufqYKxOPzhVdYzbvwg5SY5vlvsQpV1FCeW?=
 =?iso-8859-1?Q?3ti07dIuxk8OdGt8uZKNremN4EbFLSFvR1cstBetCZ5k8t/ScUW+Ot61Zd?=
 =?iso-8859-1?Q?H5E6nzdP97t+IOoYyDK3FoBL53zNBidMmp+aAMgpmgLaKrjVhWEKSBTpOa?=
 =?iso-8859-1?Q?mjDJPjciCqG6+oLRionkoNXLlQYvj/ffpSs8hYvtlozPkiGXtfK3RIBFeT?=
 =?iso-8859-1?Q?y/c1CvxfhnL+rzh1bHpu4wNVQU4D6eY2spbXueCLMKwLUdh50uaZbAh7Qr?=
 =?iso-8859-1?Q?d1rjjeQsQmSUPvvCYR1bDkbAuuSmWrDQe6YnZ5JapyFqfWLwQwr/3GioLh?=
 =?iso-8859-1?Q?6290deQAFFLnbObcBKQHGux9Am2I2lDEbCkdkASvdQ98xqMYHrD7eW038U?=
 =?iso-8859-1?Q?C+07n3PYlnkeriKAfixvF+Gyiy7ZnLfZss5/BHr6uVS5CSrS7FUxvl6zYo?=
 =?iso-8859-1?Q?e7U3Eo2i31YeP0Pr7bUS+XTzwygRCmvRi3hVQcwR2r79uQJy1ZkW9yYOzo?=
 =?iso-8859-1?Q?4BFJICAPvQ7AG+gFogF4PsJrlvMKG2icgrKADqZIOQhhXn8dSdcXbFVGui?=
 =?iso-8859-1?Q?1WyzXpFGd0tljY5+W97Nsg0mLo5kwa4tX5FE3TAsEs3W3pL+K6yLc=3D?=
Content-Type: text/plain; charset="iso-8859-1"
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 3542ce07-7bc3-4ff0-1410-08df60eaeabd
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 11:50:18.6415
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN0P221MB0622

Hi Yiwei, hi Chen Yu,

Another data point, from a non-RT kernel this time. The board is an
Orange Pi 6 (CIX P1, 12 CPUs, no SMT, asymmetric capacities), running
v7.4 with schedutil. A is plain v7.4, B is v7.4 with only this patch
reverted. I ran A, B, A, B on an idle board:

  perf bench epoll wait, ops/s, median [range]
    default, 20 runs   A: 48,301 [46,116-49,611]
                       B: 45,025 [43,460-48,901]
                       B: 44,762 [43,685-46,030]
    -n, 10 runs        A: 44,758 [42,122-45,571]
                       B: 45,477 [43,839-47,789]
                       B: 45,789 [44,453-48,199]

  hackbench -g 8 -l 10000, s, median [range]
    process            A: 11.81 [11.59-12.03]   11.76 [11.43-11.86]
                       B: 11.61 [11.30-11.73]   11.53
    thread (-T)        A: 11.76 [11.57-11.87]   11.68 [11.61-11.80]
                       B: 11.44 [11.40-11.60]   11.53

  llama-bench, 8 threads, t/s
    pp512              A: 135.6   135.9     B: 121.6   122.4
    tg128              A: 33.95   33.86     B: 28.91   28.93

My first A run has no epoll numbers, so epoll has only one run with
the patch against two without it. Take the epoll part with that in mind.

With that caveat, I don't see the epoll loss here. With the patch the
default mode is about 7.5% faster and -n is about 2% slower, but the
patched range overlaps at least one reverted range in both modes.

Hackbench does pay for the deeper scan: with the patch it is about 2%
slower in both modes (1.3-2.4% in process mode, 1.3-2.8% with threads,
depending on which runs are paired). That's the same direction as Li
kunyu's report, just smaller on this 12-CPU LLC.

llama.cpp gains clearly with the patch: about 11% on pp512 and 17% on
tg128, and both reverted runs agree. Every run used schedutil, all
clusters stayed at their maximum frequency during llama-bench, and the
CPU sat at about 60-65 C, so this isn't throttling.

One perf stat run during epoll wait showed 887 migrations and 40,479
context switches with the patch against 1,290 and 61,589 without it.

So on this board the patch costs about 2% in hackbench, doesn't hurt
epoll, and helps llama.cpp a lot. Yiwei's -13% may come from
PREEMPT_RT or from the 4-CPU LLC; I can't tell which from my numbers.

Thanks,
James


________________________________________
From: Yiwei Lin <s921975628@gmail.com>
Sent: December 22, 2026 12:30 PM
To: Chen Yu <yu.c.chen@intel.com>
Cc: Peter Zijlstra <peterz@infradead.org>; Ingo Molnar <mingo@redhat.com>; =
K Prateek Nayak <kprateek.nayak@amd.com>; Vincent Guittot <vincent.guittot@=
linaro.org>; Andrea Righi <arighi@nvidia.com>; Christian Loehle <christian.=
loehle@arm.com>; James Buck <jbuck2005.linux@outlook.com>; Usama Arif <usam=
a.arif@linux.dev>; Tim Chen <tim.c.chen@intel.com>; linux-kernel@vger.kerne=
l.org <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC s=
ystem

On 2026/11/30 16:16, Chen Yu wrote:

> It was reported that scanning more CPUs on a system with a small LLC
> benefits the workload more than limiting the scan depth, because
> scanning more CPUs does not cost much and work conservation is
> preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> to select_idle_capacity()"), James reported that one CPU-bound
> multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> impacted a little bit.
>
> Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> behave like a 32-CPU system. This way, the scan number can be scaled up
> for such small systems.
>
> The effect is as below:
> nr_idle_scan before -> after the patch
> (LLC =3D 8, 12 and 16 CPUs for example)
> Cell format: util_sum : nr_scan before -> after
> Util% =3D util_sum / (llc_weight * 1024)
>
>   Util% | LLC=3D8            | LLC=3D12           | LLC=3D16
>   ------+------------------+------------------+------------------
>    10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
>    20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
>    30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
>    40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
>    50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
>    55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
>    60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
>    65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
>    70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
>    75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
>    80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
>    82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
>    84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
>    85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
>    86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0
>
> With this change, the regression was gone on Orange Pi 6 and Radxa O6.
> However, this change can not deal with the performance regression on
> Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> be carried out for the large asymmetric CPU system [1], considering the
> number of idle CPUs besides the utilization in SIS_UTIL, e.g.
>
> Since Intel servers usually have >=3D 32 CPUs per LLC, this change does
> not impact Intel servers much. AMD servers have 16 CPUs per CCX, testing
> on AMD Milan showed no significant difference on redis/mysql, and a sligh=
t
> improvement on hackbench/schbench:
>
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>   hackbench threads+pipe
>     num_runs:      5
>     host:          AMD-Milan
>     kernel:        7.4.0-rc4-sis-patched+
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>   G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
>   ------------------------------------------------------------------
>   1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
>   1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
>   1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
>   1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
>   1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
>   1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
>   2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
>   2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
>   2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
>   2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
>   2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
>   2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
>   4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
>   4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
>   4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
>   4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
>   4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
>   4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
>   8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
>   8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
>   8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
>   8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
>   8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
>   8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
>   16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
>   16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
>   16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
>   16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
>   16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
>   16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED
>
>   redis (redis-benchmark -t set)
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>   THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESU=
LT
>   -----------------------------------------------------------------------
>   4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
>   8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
>   16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
>   32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise
>
>   mysql
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>   THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESU=
LT
>   -----------------------------------------------------------------------
>   8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
>   16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
>   32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
>   64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
>   128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
>   256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise
>
>   schbench
>   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>   T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
>   -----------------------------------------------------------------------
>   2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
>   2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
>   2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
>   4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
>   4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
>   8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
>   8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
>   16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
>   16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
>   16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
>   24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
>   24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
>   24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
>   32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVE=
D
>   32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVE=
D
>   32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise
>
> Link: https://lore.kernel.org/all/20261113153157.2495664-1-usama.arif@lin=
ux.dev/ #1
>
> Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_cap=
acity()")
> Reported-by: James Buck <jbuck2005.linux@outlook.com>
> Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD4=
42@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
> Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> Tested-by: James Buck <jbuck2005.linux@outlook.com>
> Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
> Tested-by: Christian Loehle <christian.loehle@arm.com>
> Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> ---
>  kernel/sched/fair.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index da0d9e19c457..15ddfce49cb7 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -12936,9 +12936,16 @@ static void update_idle_cpu_scan(struct lb_env *=
env,
>        tmp =3D min_t(long, tmp, SCHED_CAPACITY_SCALE);
>        y =3D SCHED_CAPACITY_SCALE - tmp;
>
> -     /* equation [2] */
> -     y *=3D llc_weight;
> +     /*
> +      * equation [2]
> +      * Scanning a small LLC is cheap, work conservation is
> +      * preferred over limiting the scan depth. Treat a small
> +      * LLC as if it had 32 CPUs, then the number of CPUs suggested
> +      * by SIS_UTIL is scaled up for small LLCs.
> +      */
> +     y *=3D max(llc_weight, 32);
>        do_div(y, SCHED_CAPACITY_SCALE);
> +     y =3D min_t(u64, y, llc_weight);
>        if ((int)y !=3D sd_share->nr_idle_scan)
>                WRITE_ONCE(sd_share->nr_idle_scan, (int)y);
>  }
> --
> 2.25.1
>

Hi Chen Yu,

A data point from a small PREEMPT_RT system: on a Raspberry Pi 4
(4x Cortex-A72, one LLC, no SMT), this patch reduces "perf bench epoll
wait" throughput by about 13%.

  ops/sec, higher is better   runs  median  range
  v7.4-rc7                      22   37093  36566-40874
  v7.4-rc7 + revert             12   42789  41471-45187

On v7.4-rc3, which does not have this patch, NO_SIS_UTIL gives a similar
drop (43222 -> 37586), with about 19% more CPU migrations.

My guess is that the benchmark pins its waiters but not the writer.
On RT, ep->lock is a sleeping lock, so the writer can
block on it and go through wakeup CPU selection often. With the deeper
scan it is then migrated more, which costs more than it gains because it
only runs briefly between wakeups.

Li kunyu reported a hackbench regression with this patch as well [1].
Should this one be considered part of the same trade-off?

[1] https://lore.kernel.org/lkml/9f423d1d-e55a-a516-754a-ce3d57766eb0@open-=
hieco.net/

Thanks,
Yiwei Lin
