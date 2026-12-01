Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796091152;
	b=OokCe8xisvAVy5nx1EA+fQ7sbWcJ0KuZ0IJevyfPo7phNg678KvYwjeeggcOdLdhVYP6
	 3/Z9YRr6enJkToTIWjKMT01cuRYQWVkPo9+yudVvxO4UEpM0QI1NhHsvvISRxZbeS+IL+
	 l3v/OmQ4FqRSKEM41uOJw3ip8oMucNt0rzladfNYONtST/etXSov8YgAR5gbUHumtXPpj
	 f0YB93RQDNLVlaEu+tyzHZDFV37PEJzZb6rasV1NVVZw5k3roqnNliRamk2ya90fTKqjn
	 +UHsXuxVr8+/+ItHnNQGNYT4pVQez/vJxcpvoJXg9tDmWTknq0e2TX/ElRWmalj9AOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091152;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=Q78MBhDI220EbknyNB7faxbjJ+aTYnNz/DXD+5M2rWM=;
	b=fufv0r3ttAt9jTkne4bwMJuB3Bv+dlsTA5g9x/OyMs6e1D2nVtPG675fOe7kFp21RWqD
	 +aUs1wmx0coiNZNUUeqHulIR3LWGlkdWvBC0+EVXiUm+2qg0aS0EufXW4wjBf0khD5pbi
	 oaoFfjtGYIfpYv8wKZMMBwCzUp4FCky7HuaGTmpKM8/SWL1GMYrGi6rNFkiE6NNVGOIG1
	 QJDXu689hVdOxdaCmDw9Ur3r283NGgPsnw2PLdPfRoGZeqbteklLymaE0nQZ356IomKMp
	 9wMpKAcsQGPtA2xmIYu5ZZzVG1rxZA/M1qU2rBR5yobFfNf18+tugqCYhgQZ3JtVJUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.128
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022128.outbound.protection.outlook.com [40.107.75.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64CE606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D64CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u3byBDS/n9pOWKAzHqdvOQGmiSh3BN7tSbcjPUGUGDqK2Gz1LbL1aDDoO7nL7F/LDEXn6jpi+GEPV3p4TPq/JqO7NQBlg9px0UPm31BLEZ6AmilVCSNkvjJwE0hfLFhaPp1qmUrgH/A8/u1ZUtVXf+HJGCxJHvkiIExHND3Ghd73ublgD65tJrhPMYGGU1mxLBEg2o8HmhrXQ/Z7Ev5K9EnIuUcqaLw6/iEvnmZx+R5IU2bmLMIv9xcLtAK/pwklqPAKzIA8cIm3YwG4UT161aeDnNq4cIYT05OOnG1ykZXQ+TXPEbKHvMpFfMqahXdAI/LRJF+t8W+eMgPjg/yBZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q78MBhDI220EbknyNB7faxbjJ+aTYnNz/DXD+5M2rWM=;
 b=aJVaKrxyVSHDEJMkYXldq9h+VvwCBvjwWwPKJVKexNwq4ROC2ZzlC9Sl4TxEa1OMkqPpoLklZxghOqB2MhF7v/B2Gjfd/7NpeoqYA6ULd2gyCY+zueo7GwHKcdVXWVS2pVKgYL5oMsG7/dbN2OYRN++qaBQ6UdymW9qxdZvlOUCLyve+yBYssV0/ib+SaWnHpTT3CEwi89TAN06LbjcCjMJ0+YEhOn+JuVAEPM2Tsb5/3POjgaG4cw9BJEDEqEkmkwSJfs97oSPOg/MeMdctfLnHNYhUSmefbRu9L1+B6BC2FMrbeg0ZXYWaAYcW0a5pM3ILRsNy0vQ0O6hIE37g0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYSPR06MB6502.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 02:12:24 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:12:23 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
CC: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau
	<liviu.dudau@arm.com>, Russell King <linux@armlinux.org.uk>,
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, Ayan
 Halder <Ayan.Halder@arm.com>, Andrzej Hajda <andrzej.hajda@intel.com>, Neil
 Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Jonas Karlman
	<jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
	<kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
	<simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, cix-kernel-upstream
	<cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
	<wuyi.shen@cixtech.com>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjUgMS8yXSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v5 1/2] drm/komeda: Use the bridge connector
Thread-Index: AQHdgMFCeCFQXckvckGgjbv8zY2curdG32gAgACOg4A=
Date: Tue, 1 Dec 2026 02:12:23 +0000
Message-ID:
 <JH0SPRMB00747EB784CB7EFCF887E1CBF54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-2-Luo.Liu@cixtech.com>
 <179605981489.15431.7423904477627385419.b4-review@b4>
In-Reply-To: <179605981489.15431.7423904477627385419.b4-review@b4>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYSPR06MB6502:EE_
x-ms-publictraffictype: Email
client-request-id: 54e0a3a1-4ce0-4b3a-8905-72a098ec4f75
request-id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
x-ms-office365-filtering-correlation-id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|42112799006|38070700021|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|261022075727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 VSCqo7DO+jsKDT+CJB3Jxt6bnugFhI3oJ0ef/XoEBjOMhngQF51tZ2LZnVgyfvgCPohcsQTVaPyjOIOg1ItnAml5ZwDUyAb3L+rl/2m25+/RjISfsBVJkXPTX8Es/J5+jOMOdrkFLTgftwNtkyAVeMJq8R0es5Ubf1afMaVCh3ddK3/6oQhmJLJKUiS2He1lb+woWfgjX3dio1c/1nYouSkttgY4Vq9+nB+QgegzVmNB8r4wjVqUehGMHl0umwVtev+oWeZcY2jjmavWwMk3q91hUUml4CMuVNfISuoDGcuBjJccsd1Gs0cDIXTS3EiaTwBR/MuZ+L35L17XbLbpIrXAKDWJx7yNIlYhxyv1wYDfl+KIM4DXshioyKs+fm4g9tcyHqEvc4Xx3fqMaBdFPl8QWJ8V7ZkawzV7wFicA6irZGfI1Pl9qGuMb6OL1cubV0LYvgE17TUXyBfhpNaQDCjdcbreG2vpOMVQC4ZfxCoKDH89/UNXxlZsDAMi8coiomlOWsq/F6X6nbTCCzTc4EK1Il9uhp+Vl4/0bWqC1yxEHPD/PQJ2f6e1URFhooctlADErtR34nxIxp4zey/eHGPD3g7BA3Y8xWJE/TpI8kOq3ahZt8B3mRFIVFwujTY72nRB/1mcRSBGvRHXUFezqi2KfNzdSMaEhvd6ddFYiDk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(42112799006)(38070700021)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(261022075727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SVhlWWk5R3dhZnRmZ2pSajNtWS9oVE1rQkZqblhyZ0NXQm9yNUZQcTg1ZjRh?=
 =?utf-8?B?ZXR2RWdEL2ZIYlY4OEFLTzYwZHdnOXpIU0JVUldJTGNncTYva2VISGsyWHBU?=
 =?utf-8?B?a0c3NDNRbk9DanhNeE5LTTErR0d4TXRZTHFzdlZoc1hsYStnZ0g5YXR4b2RP?=
 =?utf-8?B?aWp2NHlqTDNHc3BZWHdxY3J4dUxrVkQ0UFVGQmxCOXh4dDBpQjVlQkJ0KzBs?=
 =?utf-8?B?clpaYWs0LzdqY0JyQlYzdU1tdjZ1UzFDYklybERTd3VBSlJrUHl2S01OMGVG?=
 =?utf-8?B?bURFdnRtdUluaEErRW5WQ3VpNCtkeTk4RG1tR05SVTNVTTArdmxKWC9ScDd1?=
 =?utf-8?B?MDNGZmp5UlpOTStrVkN2ZkVYc3AyMUZKeDRsaXFiT3JwV3p3eS96WDFLZnhM?=
 =?utf-8?B?QTl3TW80aEU2YW9YNnBrS1FudDdhNHpMbVlsZWM0UXJDbjZDZTd6dTMwQitZ?=
 =?utf-8?B?djN4dVZ6WmNVUWpNWnM0cGU3N3k0Smc3dThmOURIcmN5WHhObkRGZEtSVnRR?=
 =?utf-8?B?ZU5ZRDdZNFQ0aFBkWHlFZTBscWFZYmVnR01FMzBlTjcrRSt3UnRmVS9KdmVQ?=
 =?utf-8?B?VXV2UjIxeElMOUJyb0dnejlkQjZLM1RIMU93MjIrd1dJWVIyckUvUWNCNGVZ?=
 =?utf-8?B?Z2FYU0FjOVZmbHlxYmRGemVaOXlJSE5ISHN0VERvREJJeGZmRHl3cGJyMU1a?=
 =?utf-8?B?WjkveXN0MFNSQlIzYk9xbFJ0ODZBdzZiQ0dwbS9sQmp6UW9rTjByUFNvRnho?=
 =?utf-8?B?ZG96czVMeHh0RmpOMWJoZyt1Y1JOa050b0xKWVJ4M25IUm10T1U2OWhyUVcz?=
 =?utf-8?B?bjdWUlZuOUZlNkZKaTdmdWJhaXZCZWo2TlhWemJsK2dON2RGaElwTmdlZ09C?=
 =?utf-8?B?UnBURllkYUNaV2FGbjA1UzFxOVovRkxXTFh6czd0eUF3RnllcjdBWWgvUVpP?=
 =?utf-8?B?L01nV0hqVHc0RXo4NjhLV3dwSFVjRkZLRnIzK1BVMGwzajJNYzg4c1JXVlM3?=
 =?utf-8?B?YVpvcFVpck95ZEwxZXlYZUNzdUR0STVMdFdWVXg3NUpLcitxRFJPME1TL1NZ?=
 =?utf-8?B?cjBMdkRnbUJIV3ZLUDloWHRLS1JBcnBjUjErSFVLLzBSOVR0aVJLYjNZQk9z?=
 =?utf-8?B?YTgzb3ppNzlGUjZSQjNlWHNUUjhiMU8vMU1FdCtCQU5uQ2ZTOUczYXBrUE10?=
 =?utf-8?B?UEl3dHBMdXhPZndhalZFNWNFaTE3ejdXcFFOb1p5cHliSkxsWWpsUU53TEFF?=
 =?utf-8?B?ZDNzdy8xcWVsNU1JQUhFaUdZaFRGUTBrdGdDcW5ScTI2TzlMSXN6eWZCYlhm?=
 =?utf-8?B?dXh1RWhVTWx6UTdIZmJiMXM2cFZLOFVNWmk4TVhZK0xEZ2JvYUJCa1QwRjla?=
 =?utf-8?B?b1Q3bHFnMkpmZm1DcUszaytiWHI4RFIvbjkwblJJSDZjMXF2Sm9PaTc3U2h6?=
 =?utf-8?B?bUd4RXR5MXE1N0lJZUNMVEFkYUY2VGcxaWlmNzlHVnFqYUxDK2ZVS1F6Vkgz?=
 =?utf-8?B?RVRvdzNxdXQxY1ZyazU5VkNZSS9ZaHo5TFdCOUFhZmJQRWtIWUNLNXdFeWNY?=
 =?utf-8?B?Mm00VzZEcFpwOHlNVHVOSDJpcmlQUmZvb2VNZm5TQkVyZjJ1SWFjelFiSzVB?=
 =?utf-8?B?eFpBSzNCdUswK2hXeS9rNGhyVVJBdVZPTitvdFN0cDZPNFg2UVpjc2IzWEhr?=
 =?utf-8?B?UTNBaWlFTnZ6YjE1OXRYRyttUW5OZGxWZEp0Z2FTalk5eGtac2o0OUN1UE1l?=
 =?utf-8?B?QUwwTGoxQy9KYmt0VjJneUhwdmtYazQ0RGtWb2VwSTAyYWkvVFc5bTl2Wjda?=
 =?utf-8?B?R1FuMlFPOVY5YjNBMlJ0V3lqU3NkYVlmVytaekh6NkxyVTAvcUR1bG9XR1Zs?=
 =?utf-8?B?TkxESXM2NWhXUUUxRXdhZDZzdVpSK1RmNWFsaVJXVm9IcTNqUUF2T3A3b1Av?=
 =?utf-8?B?MGQ1ZU41a0dSTEU3Z2ZucUY2VE16OGJVb2tOcFF2b3ozT2NBa0YxdGluKzNE?=
 =?utf-8?B?L2F5S3VuM25VaHA3cm9HTDFvV25INHlHQ0NONmRkZkx6TXZ1RGNCb08zK3pR?=
 =?utf-8?B?ajdsT20wcTZGYnE5ZGRTUml2RDd0Y1FoU3NtaHplblBNR0NGeDA3RDJZQmZn?=
 =?utf-8?B?ck9rMEpsRFBvYkhEYy9XbDhSK0hJRzIyVi9sTnErRUgzQmVYaTkzcXZ3Umt1?=
 =?utf-8?B?UFVSUTNFWWk0SE9lZitzcHZKcW1iMkhQTGtiTC9IaTk4M1A1Yk5TenhHMTIr?=
 =?utf-8?B?dmIxenNJUGovSUNwcWg3T0NwZU4zRmp5NXhOd0krOEcxNUMwZUdLL2h1L3VN?=
 =?utf-8?Q?189uXen31027HW0OLF?=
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
X-OriginatorOrg: cixtech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: JH0SPRMB0074.apcprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 116f6a81-fad6-4515-6d1a-08df4f5089b7
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:12:23.5856
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hW0rwrvz2AEMPhGCLxXsJASG/yRb7OpwnquuepapZ/hpf3t8fjTdLGZMfft0x64tmz7Uh4/UK9cgIAJ3Mg7YNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYSPR06MB6502

SGVsbG8gTHVjYSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBz
dWdnZXN0aW9ucy4NCg0KPiAtLS0tLemCruS7tuWOn+S7ti0tLS0tDQo+IOWPkeS7tuS6ujogTHVj
YSBDZXJlc29saSA8bHVjYS5jZXJlc29saUBib290bGluLmNvbT4NCj4g5Y+R6YCB5pe26Ze0OiAy
MDI25bm0MTLmnIgx5pelIDE6MzANCj4g5pS25Lu25Lq6OiBMdW8gTGl1IDxMdW8uTGl1QGNpeHRl
Y2guY29tPg0KPiDmioTpgIE6IE1hYXJ0ZW4gTGFua2hvcnN0IDxtYWFydGVuLmxhbmtob3JzdEBs
aW51eC5pbnRlbC5jb20+OyBNYXhpbWUNCj4gUmlwYXJkIDxtcmlwYXJkQGtlcm5lbC5vcmc+OyBU
aG9tYXMgWmltbWVybWFubg0KPiA8dHppbW1lcm1hbm5Ac3VzZS5kZT47IExpdml1IER1ZGF1IDxs
aXZpdS5kdWRhdUBhcm0uY29tPjsgUnVzc2VsbCBLaW5nDQo+IDxsaW51eEBhcm1saW51eC5vcmcu
dWs+OyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBBeWFuIEhhbGRlcg0KPiA8QXlh
bi5IYWxkZXJAYXJtLmNvbT47IEFuZHJ6ZWogSGFqZGEgPGFuZHJ6ZWouaGFqZGFAaW50ZWwuY29t
PjsgTmVpbA0KPiBBcm1zdHJvbmcgPG5laWwuYXJtc3Ryb25nQGxpbmFyby5vcmc+OyBSb2JlcnQg
Rm9zcyA8cmZvc3NAa2VybmVsLm9yZz47DQo+IExhdXJlbnQgUGluY2hhcnQgPGxhdXJlbnQucGlu
Y2hhcnRAaWRlYXNvbmJvYXJkLmNvbT47IEpvbmFzIEthcmxtYW4NCj4gPGpvbmFzQGt3aWJvby5z
ZT47IEplcm5laiBTa3JhYmVjIDxqZXJuZWouc2tyYWJlY0BnbWFpbC5jb20+OyBLb3J5DQo+IE1h
aW5jZW50IDxrb3J5Lm1haW5jZW50QGJvb3RsaW4uY29tPjsgTHVjYSBDZXJlc29saQ0KPiA8bHVj
YS5jZXJlc29saUBib290bGluLmNvbT47IERhdmlkIEFpcmxpZSA8YWlybGllZEBnbWFpbC5jb20+
OyBTaW1vbmEgVmV0dGVyDQo+IDxzaW1vbmFAZmZ3bGwuY2g+OyBsaW51eC1rZXJuZWxAdmdlci5r
ZXJuZWwub3JnOyBjaXgta2VybmVsLXVwc3RyZWFtDQo+IDxjaXgta2VybmVsLXVwc3RyZWFtQGNp
eHRlY2guY29tPjsgV3V5aSBTaGVuICjmsojmrabkuYkpDQo+IDxXdXlpLlNoZW5AY2l4dGVjaC5j
b20+DQo+IOS4u+mimDogUmU6IFtQQVRDSCB2NSAxLzJdIGRybS9rb21lZGE6IFVzZSB0aGUgYnJp
ZGdlIGNvbm5lY3Rvcg0KPiANCj4gW1NvbWUgcGVvcGxlIHdobyByZWNlaXZlZCB0aGlzIG1lc3Nh
Z2UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20NCj4gbHVjYS5jZXJlc29saUBib290bGluLmNv
bS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0DQo+IGh0dHBzOi8vYWthLm1zL0xlYXJu
QWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+IA0KPiBFWFRFUk5BTCBFTUFJTA0KPiANCj4g
SGVsbG8gTHVvLA0KPiANCj4gPiBCcmlkZ2VzIGZvbGxvd2luZyB0aGUgbmV3IERSTSBicmlkZ2Ug
bW9kZWwgbm8gbG9uZ2VyIGNyZWF0ZSBhDQo+ID4gY29ubmVjdG9yDQo+ID4gdGhlbXNlbHZlczog
dGhlIGRpc3BsYXkgZHJpdmVyIGhhcyB0byBhdHRhY2ggdGhlbSB3aXRoDQo+ID4gRFJNX0JSSURH
RV9BVFRBQ0hfTk9fQ09OTkVDVE9SIGFuZCBjcmVhdGUgb25lIGNvbm5lY3RvciBmb3IgdGhlDQo+
IHdob2xlDQo+ID4gY2hhaW4gd2l0aCBkcm1fYnJpZGdlX2Nvbm5lY3Rvcl9pbml0KCkuDQo+ID4N
Cj4gPiBDb252ZXJ0IGtvbWVkYSB0byB0aGF0IG1vZGVsLCBzbyBpdCBrZWVwcyB3b3JraW5nIHdp
dGggYnJpZGdlcyB0aGF0DQo+ID4gaGF2ZSBtb3ZlZCB0byB0aGUgbmV3IG9uZS4gVGhlIGJyaWRn
ZXMga29tZWRhIGJpbmRzIHRvIGluIG1haW5saW5lDQo+ID4gc3VwcG9ydCBjb25uZWN0b3ItbGVz
cyBhdHRhY2gsIHNvIGJvYXJkcyB1c2luZyB0aGVtIGFyZSB1bmFmZmVjdGVkLg0KPiANCj4gWW91
IHNheSBhbGwgdGhvc2UgYnJpZGdlcyBzdXBwb3J0IGNvbm5lY3Rvci1sZXNzIGF0dGFjaC4gQnV0
IEkgb25seSBmb3VuZCBvbmUgc3VjaA0KPiBicmlkZ2UgYm91bmQgaW4gbWFpbmxpbmUgZHRzIGZp
bGVzLCB0aGF0J3MgdGhlIHRkYTk5OHgsIGFuZCB2NCBwYXRjaCA0ICh3aGljaCB5b3UNCj4gYXJl
IGNvcnJlY3RseSBzZW5kaW5nIHNlcGFyYXRlbHkgbm93KSBpcyAidGRhOTk4eDogZml4DQo+IERS
TV9CUklER0VfQVRUQUNIX05PX0NPTk5FQ1RPUiBzdXBwb3J0Ii4gU28gZG9lcyB0aGlzIHBhdGNo
IGRlcGVuZA0KPiBvbiB0aGUgdGRhOTk4eCBmaXggcGF0Y2g/DQo+IA0KDQprb21lZGEgaXMgdGhl
IERQVSwgdGhlIHVwc3RyZWFtIGVuZCBvZiB0aGUgZGlzcGxheSBjaGFpbjsgb3VyIERQDQpjb250
cm9sbGVyLCB3aGljaCBpcyBiZWluZyB1cHN0cmVhbWVkIG9uIHRoZSBuZXcgRFJNIGJyaWRnZSBt
b2RlbCwgYW5kDQp0aGUgdGRhOTk4eCBIRE1JIHRyYW5zbWl0dGVyIGFyZSBib3RoIGRvd25zdHJl
YW0gb2YgaXQuIGtvbWVkYSB0aGVyZWZvcmUNCmhhcyB0byBiZSBjb252ZXJ0ZWQgZmlyc3QsIGFu
ZCB0aGF0IGlzIHdoYXQgdGhpcyBzZXJpZXMgZG9lcy4NCg0KWW91IGFyZSByaWdodCB0aGF0IHRo
ZSBNb3JlbGxvIFNEUCBib2FyZCBhbHNvIG5lZWRzIHRoZSB0ZGE5OTh4IGZpeC4NClRoYXQgZml4
IGlzIGluZGVwZW5kZW50IG9mIHRoaXMgY29udmVyc2lvbjsgSSB3aWxsIHBvc3QgaXQgYXMgYSBz
ZXBhcmF0ZSB0ZGE5OTh4IHBhdGNoLg0KDQo+ID4gU2VsZWN0IERSTV9CUklER0VfQ09OTkVDVE9S
IGZvciBkcm1fYnJpZGdlX2Nvbm5lY3Rvcl9pbml0KCkgYW5kDQo+ID4gRFJNX0RJU1BMQVlfSEVM
UEVSLCBhcyB0aGUgYnJpZGdlIGNvbm5lY3RvciBpcyBvbmx5IHZpc2libGUgd2hlbiB0aGUNCj4g
PiBkaXNwbGF5IGhlbHBlciBpcyBlbmFibGVkLg0KPiA+DQo+ID4gU2lnbmVkLW9mZi1ieTogTHVv
IExpdSA8THVvLkxpdUBjaXh0ZWNoLmNvbT4NCj4gDQo+IC4uLg0KPiANCj4gPiAtLS0gYS9kcml2
ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tvbWVkYV9jcnRjLmMNCj4gPiArKysgYi9k
cml2ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tvbWVkYV9jcnRjLmMNCj4gPiBAQCAt
MTUsNiArMTUsNyBAQA0KPiA+ICAjaW5jbHVkZSA8ZHJtL2RybV9wcmludC5oPg0KPiA+ICAjaW5j
bHVkZSA8ZHJtL2RybV92YmxhbmsuaD4NCj4gPiAgI2luY2x1ZGUgPGRybS9kcm1fYnJpZGdlLmg+
DQo+ID4gKyNpbmNsdWRlIDxkcm0vZHJtX2JyaWRnZV9jb25uZWN0b3IuaD4NCj4gPiAgI2luY2x1
ZGUgPGRybS9kcm1fcGFuZWwuaD4NCj4gPg0KPiA+ICAjaW5jbHVkZSAia29tZWRhX2Rldi5oIg0K
PiA+IEBAIC02MTcsNiArNjE4LDcgQEAgc3RhdGljIGludCBrb21lZGFfYXR0YWNoX2JyaWRnZShz
dHJ1Y3QgZGV2aWNlICpkZXYsDQo+ID4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Ry
dWN0IGRybV9lbmNvZGVyICplbmNvZGVyKSAgew0KPiA+ICAgICAgIHN0cnVjdCBkcm1fZGV2aWNl
ICpkcm0gPSBlbmNvZGVyLT5kZXY7DQo+ID4gKyAgICAgc3RydWN0IGRybV9jb25uZWN0b3IgKmNv
bm5lY3RvcjsNCj4gPiAgICAgICBzdHJ1Y3QgZHJtX2JyaWRnZSAqYnJpZGdlOw0KPiA+ICAgICAg
IGludCBlcnI7DQo+ID4NCj4gPiBAQCAtNjI2LDEyICs2MjgsMjIgQEAgc3RhdGljIGludCBrb21l
ZGFfYXR0YWNoX2JyaWRnZShzdHJ1Y3QgZGV2aWNlICpkZXYsDQo+ID4gICAgICAgICAgICAgICBy
ZXR1cm4gZGV2X2Vycl9wcm9iZShkZXYsIFBUUl9FUlIoYnJpZGdlKSwgInJlbW90ZQ0KPiBicmlk
Z2Ugbm90IGZvdW5kIGZvciBwaXBlOiAlc1xuIiwNCj4gPg0KPiBvZl9ub2RlX2Z1bGxfbmFtZShw
aXBlLT5vZl9ub2RlKSk7DQo+ID4NCj4gPiAtICAgICBlcnIgPSBkcm1fYnJpZGdlX2F0dGFjaChl
bmNvZGVyLCBicmlkZ2UsIE5VTEwsIDApOw0KPiA+IC0gICAgIGlmIChlcnIpDQo+ID4gKyAgICAg
ZXJyID0gZHJtX2JyaWRnZV9hdHRhY2goZW5jb2RlciwgYnJpZGdlLCBOVUxMLA0KPiA+ICsNCj4g
RFJNX0JSSURHRV9BVFRBQ0hfTk9fQ09OTkVDVE9SKTsNCj4gPiArICAgICBpZiAoZXJyKSB7DQo+
ID4gICAgICAgICAgICAgICBkcm1fZXJyKGRybSwgImJyaWRnZV9hdHRhY2goKSBmYWlsZWQgZm9y
IHBpcGU6ICVzXG4iLA0KPiA+ICAgICAgICAgICAgICAgICAgICAgICBvZl9ub2RlX2Z1bGxfbmFt
ZShwaXBlLT5vZl9ub2RlKSk7DQo+ID4gKyAgICAgICAgICAgICByZXR1cm4gZXJyOw0KPiA+ICsg
ICAgIH0NCj4gDQo+IFBsZWFzZSBhZGQgYSBwYXRjaCB0byBzd2l0Y2ggdG8gZGV2X2Vycl9wcm9i
ZSgpIGJlZm9yZSB0aGlzIG9uZSwgaW4gdGhlIHNhbWUNCj4gc2VyaWVzLiBBcyBJIHNlZSB0aGlz
IGZ1bmN0aW9uIGlzIG9ubHkgY2FsbGVkIGJ5IHRoZSBwcm9iZSBmdW5jdGlvbiwgdGhyb3VnaCBh
IGZhaXJseQ0KPiBsb25nIGNhbGwgY2hhaW4uDQo+IA0KPiA+ICsgICAgICAgY29ubmVjdG9yID0g
ZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdChkcm0sIGVuY29kZXIpOw0KPiA+ICsgICAgICAgaWYg
KElTX0VSUihjb25uZWN0b3IpKSB7DQo+ID4gKyAgICAgICAgICAgICAgIGRybV9lcnIoZHJtLCAi
YnJpZGdlIGNvbm5lY3RvciBpbml0IGZhaWxlZCBmb3IgcGlwZTogJXNcbiIsDQo+ID4gKyAgICAg
ICAgICAgICAgICAgICAgICAgb2Zfbm9kZV9mdWxsX25hbWUocGlwZS0+b2Zfbm9kZSkpOw0KPiA+
ICsgICAgICAgICAgICAgICByZXR1cm4gUFRSX0VSUihjb25uZWN0b3IpOw0KPiA+ICsgICAgICAg
fQ0KPiANCj4gSGVyZSB0b28sIHVzZSBkZXZfZXJyX3Byb2JlKCkuDQo+IA0KPiBPdGhlcndpc2Ug
bG9va3MgZ29vZC4NCg0KDQpUaGFua3MgYSBsb3QgZm9yIHRoZSByZXZpZXcuIFRoYXQgaXMgYSB2
ZXJ5IGdvb2Qgc3VnZ2VzdGlvbi4NCg0KU2luY2UgdGhpcyBzZXJpZXMgaXMgYWJvdXQgdGhlIGNv
bnZlcnNpb24gdG8gdGhlIG5ldyBEUk0gYnJpZGdlIG1vZGVsLA0KYW5kIHRvIGtlZXAgdGhlIGNv
bnZlcnNpb24gcGF0Y2ggYWxpZ25lZCB3aXRoIHRoZSB2ZXJzaW9ucyBhbHJlYWR5DQpyZXZpZXdl
ZCwgd291bGQgaXQgYmUgYmV0dGVyIHRvIGFkZCB0aGUgZGV2X2Vycl9wcm9iZSgpIGNvbnZlcnNp
b24gYXMgYQ0Kc2VwYXJhdGUgcGF0Y2ggYXQgdGhlIGVuZCBvZiB0aGUgc2VyaWVzIGluc3RlYWQg
b2YgYmVmb3JlIGl0PyBJIHdpbGwgb2YNCmNvdXJzZSB1c2UgZGV2X2Vycl9wcm9iZSgpIGluIHRo
ZSBuZXcgZXJyb3IgcGF0aHMgdGhpcyBzZXJpZXMgYWRkcy4NCg0KDQpCZXN0IHJlZ2FyZHMsDQpM
dW8NCg0KPiANCj4gTHVjYQ0KPiANCj4gLS0NCj4gTHVjYSBDZXJlc29saSwgQm9vdGxpbg0KPiBF
bWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nDQo+IGh0dHBzOi8vYm9vdGxpbi5j
b20NCg0K
