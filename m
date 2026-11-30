Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796039114;
	b=v8t+NbIVXlM7aEaQS4rn3h4qwYGIbupU4DZQlj8mAUioEkpROVR+mXENnx/4SE8hZrbL
	 nGd3ZEDnoxSPBumjMmal81dDEqINK7OQVZmtAWK6AG66/PSum5aaD+Kbk9+upCNmYAW4R
	 dvofG/LYahqXv/8TncwdcqzMHFUw7e+p6hxu1aOI+L5Qb13YdW/PrQTeXdvhKLjql5lOK
	 +p6rVe8UNmI58oxgmdoe+ikWtG+2piA+J4dhxXeWbnI7PGppdAfeRkp/lz1AcREsJHnB9
	 tI4WDYJMvWgsBOupzI+Bc22+jqUwq8B4W1H/c6uF/8EiDXD/WqmaWBw+E0dSWKV8lGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039114;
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
	bh=I3KQEuKwVE/d4e0TW4cZK1TdS68yK9RjwD/K0i1dKc4=;
	b=OMbB6aJN/AjwdjlbftNGq/ct/3QBaqzIUNm3jYMegdiSNmNlLNkyuJ2yWkakDpq2ZHcl
	 1LtDUQN/V2mG3tPMcAQ8CVAiq+/hD5gTCbsYNOrrQGKfehYsK6BFrxY7jedA+RXSJF3pZ
	 J+mRGiTLdG0qOpyrAH2MSHSgXEZoJ6VZH6tDgL7WfLBAf+SEm7ulzc2lv7maZruRwAG0l
	 SrM+LFPbjaMvAtkC4Of+ZiPt17DMyhSHN2adTL+HG/ax85ksG+PUzOGkKXbHSrggnUopa
	 pH3p9kMR8mex7qufrESbQjxxT8FlaWu4zI4/Qj6Fn4xrRb55kZeFd/tTSW2g+Xfc/6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.134
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022134.outbound.protection.outlook.com [40.107.75.134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BF0606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BF0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D9iZ2P4IvKMLQ6RwvrstW7C5ZW0Xgom1CqVYGlG/p7vEPbdrarZ2j//H+5eEtN1srz2lbwBKkL1V229K9cDZkv+cKRQMonE46doRnaLgJrbm2vuuTSpcyING/oHTcBf8nKJewdr/JBw7meg6F7QvEWQ0OS7ZfcOGUTC13TGuIDtFGfjEjDZylMZQu6kD5qD+DpN/MSI2p7L9alAPffRSKAucBI+yoclrwGDS0VyROmsWr8dSIzlrBAjfpVtYii5NsWcIgIAKn6s0JTlEFmqGMNfDaeplnFkbCL/tTXTzIIPKBXimn+SpFYQydtfazNkfL6U3FLyACvX3HYh/i6r+wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I3KQEuKwVE/d4e0TW4cZK1TdS68yK9RjwD/K0i1dKc4=;
 b=un4iOLfoBBXXX1bd+XvIBNW/BaESn0M+gw3OB+yuTVn8kztkC0Sq6ZZgKqVl9/WDX23jaCJo+QmjWg1sG+TijcHePOE513OKyuDebzKi8hq+IGRCIdl6HzJ0rTTl5W2plu3vya2KbgbEgWX0R9sF3awZZNxzJuSKhWt75Ze57dBCwtZa7Sxu7fMc+sDkhgghi/2J/1Xi8NTV2GSnh0e7qAbLxbE2OoXzN1k4eCdnngOwaF3oG6VxcOuaGL4oVPVCi8eDzy0EoAzHOGMQVQgJYxR2CAdhIKSmCdoyqjWjYfQXHZJx6mT3uDt3NjQlfB5ZZwOi+hiGcAF7wRNr/VLZZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 TYUPR06MB6049.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 30 Nov 2026
 11:45:09 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Mon, 30 Nov 2026
 11:45:08 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Kory Maincent <kory.maincent@bootlin.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
	Russell King <linux@armlinux.org.uk>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>
CC: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
	<andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, Robert
 Foss <rfoss@kernel.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
	<luca.ceresoli@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
	<simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, cix-kernel-upstream
	<cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
	<wuyi.shen@cixtech.com>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjQgMS80XSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v4 1/4] drm/komeda: Use the bridge connector
Thread-Index: AQHdgHY/g0IOhJwjDkSMLf+sxehB1rdGYGQAgAAW/3A=
Date: Mon, 30 Nov 2026 11:45:08 +0000
Message-ID:
 <JH0SPRMB0074A5D7AA847DC2648EDC88F54E2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
In-Reply-To: <80f86f05-c12c-445d-a7ad-e75888562081@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|TYUPR06MB6049:EE_
x-ms-publictraffictype: Email
client-request-id: aedbb8c0-40f9-4ef1-bcea-b593739596ca
request-id: c37e41fe-2386-40b2-dd52-08df4ed7626b
x-ms-office365-filtering-correlation-id: c37e41fe-2386-40b2-dd52-08df4ed7626b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|42112799006|1800799024|366016|23010399003|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 Y58y9HV4tIOPgpjwTqobS/oRLEHyJxMVdNGm7Fxqigjbb1EZ9SZv4Hx62ZgVw1dwkPxGWZyylXOXXKSjfzbEstOiM3mW9/EbLFPOs7SJFdDLFRhcjQVumttkzbMZ4iOAa8vF+Ixazg43oJkc/7alAW+9DOm7TnIhfZfBI2KN5H0WM3JXeE/g24323FNvmd66slR3x0iNPLBoq00yoGhtAJoQ+353fSuzYW6B6uTnoM9uahtT7N159j06OeOlAkd/GI9CW8Ggg2vbUwyyJYAt5LFWNq3wC8fUlODN10EYjvKRD41BRGQgae+D9NdwzTY2dqZSf3FRzuYUPxN4emOL8NSbEL1qJZH7GwgpDvktVd0pIMvuaG+Ko0U7AgGR7CZO9MsXQE1lmRHExx/1KuGNSRphOQRxtF/OizT+iA8CmAkTBpwVRbTQ3+mqXO2SuLkLTU+pZ6qH3DLu5FuJV84nJ3qATgc3/9SkMULzfhe9TlPbccIT8UvbG2JkpykF7DgmMpI7cPNrE6I453IIL/QAIeu27vsBUcyuQ7H/r0JBM0jidnkkMAqHgBEQlgc4wbon/S4Tw3dWjMbF80xVGlLvikXTLnTF6cYrfZ/dPeauSJNN3Cdbs8WQNHyh9K2ZEZYaAlaOii4XtrBRkIqs759SbLydpKBdUNnkuYNsUNg0zNM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(42112799006)(1800799024)(366016)(23010399003)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?cTFWSVRjbGwzVlVrRGdTYXdyTGNJM2VobVVQcnMwbUE1ZnQxODdqWWhmRXVX?=
 =?utf-8?B?M2NMM0Y4TjByZDI0NmFPMXRpWVg4eFZFNys1Ny9vdUtBZXpNellkY2FwUzN4?=
 =?utf-8?B?N3dzTmhkVlI0L2llSExZUUoyM0NkdWtYcXVrRkM2eE1ULzRadVVaVmhNckpX?=
 =?utf-8?B?ZS85a1U3WDErajFGTy9JZHRJeUVySW1STlArdUVGcExVZVhuNTlQYmJGdkln?=
 =?utf-8?B?Zlh2ZVI1Q1lMeFMxVGZQRng0eUVGNUIyV0NsMGxTbEZjWWJEY3Z4aFZsVUpF?=
 =?utf-8?B?dHh5Y29MVENFUDJIZmd2MGpFekNHOWpFc0MzSlh6aVpZeVFWRDg3ZVNISGVF?=
 =?utf-8?B?V2V3MWJBYXRZTjh3MHRoMWl6a3RnUm0rVnJIUTNpZFRuU0JqZ1NIN2cySzYr?=
 =?utf-8?B?SDZycmp3TWc4a2dNTGhpSENLYlFKREx6S3JKaFhxeGdESXViQVJ5b1hQazN2?=
 =?utf-8?B?cG5MZU9VZVVHS3U2QXlKVzBmbm5xMDlSQkhkS2txQXFCOFRRYWpVMUFYMk90?=
 =?utf-8?B?ZWszc2w4Q0hhYUtlakIyQ0hlTk4wSHlUcXpQZlAveUhlekxuTjJuUHd0NTVO?=
 =?utf-8?B?TjQ0cFkwcmplbGw3S2VSNVlpUk43L2t6K2xKUWM4eGdwL1B5S2hxQyt2elpN?=
 =?utf-8?B?dkZXaGRBbXhCaG9vTWhvc3lmcTRqUUQ3TTREYVNoYmFndVRuYjk5MU16Q0lz?=
 =?utf-8?B?blBuYlhoeWQwR1R0dUswQThUK25yS1A2T2s5SzVadGxSNnBHQTIva0NPT3hW?=
 =?utf-8?B?WXpvMll3VG05c2J3ZS9mRTE5L3JYSnB0ZkI4Nzl0bGZXeXlDcnJsT3dWeVJ6?=
 =?utf-8?B?SGF5b3dQTHBEKytNQXpGWDF4MUEvYVBnYTgvVDZuVVdVVHo1OHpHMWYyNmkv?=
 =?utf-8?B?TERUVC9Eb2hQYmxzM1NrMEFVcjlvSFpFeDFycXg2MGRLUjUyUEpobnAzbXJM?=
 =?utf-8?B?akQ2M0M4YkZIM2pBSlhndDhGaW9wc2NTVEhGT0dDcTU2bE5MTndCeDA5TWZp?=
 =?utf-8?B?MExuNWxxdURWbnZzRTI5bWI0U29lbG9aNTI1Q0J5OXU0Wkh4U1VReTlldGVa?=
 =?utf-8?B?SmNSSUdGYlVxRjhrcGtPVjdUL3N3Tnk2czVWam1KUUdYNHJsTUhLRWZYMFVL?=
 =?utf-8?B?SFF4V255cnhKMkJvY0JBRzZMdUdEa0M5ZEpmSGl3akRVbTNhMGYvTUgxOXFh?=
 =?utf-8?B?WmlZR24wNzhMb09hU1V3ZzBJWVJBVi9wQlVUNno1ZDBvZVNQemVyNU5kVHd0?=
 =?utf-8?B?OEJIbDFQNVF6UGdSekpudDNZV0pUR1k1RVpYbGNYdmFQUUtMTFVyY3J6Ni8x?=
 =?utf-8?B?YS83OEQ2dFU5SVpCcVNxN0U1MVJLSUo1Z2VkN3JzRHFXeForQWZPQ3JUVzIr?=
 =?utf-8?B?OFhUSWdCZmJQUTlnQW5pUW1na0JMeTJISWxUbnNYKzVEVDMwNDJZUW5hQmJi?=
 =?utf-8?B?VnorZTg2d1I0ODROdkJKMmNCVmZQb3lSeDB6aWxFOEx0Y1FFTE4xZ085NGdU?=
 =?utf-8?B?UU5yL1FVaExsOE4rSCtaUXhRRzczSGdRTlB0dDg1TjZ2TktLdkFMTVdRbXNJ?=
 =?utf-8?B?TzJITys0c01YVEl2aGhBUlZjQnczRkZucXhQeVFvTFpRUGltM1k3dWxWWi93?=
 =?utf-8?B?OUZtT21HdTJYSGRrREFTT0kvNng2aTJCbUVoT3U1UGZZbUYxNEgrQ0ZHUXp6?=
 =?utf-8?B?SW5lNzFVK2h1T2E3ckt5eDUvTGMyNWZUT1JCTG9KckdaL1lOSzJsZHV4Yk9V?=
 =?utf-8?B?b3F3Q0IrOXpQNWw2eXJDYkhOakNkdjg2RGx0ZzYxd08zK0ZmcXRlMS80eWVI?=
 =?utf-8?B?d2RxRmY4d05UZ0RtVmFwOVFPYTQzMDBURlY4ZkdXNlN1eWtWNjk5dStldEth?=
 =?utf-8?B?eHBDUnNvL2xJOHFsd0ZsYzdyV0kyaENja2Y4WmFQTUxpK0UycElXQWFTbHNU?=
 =?utf-8?B?MUlncnFaTm9HajVQZmYyWExzdkwvN282ZkozY2txeEM1UXgvN1luYmo1WkRR?=
 =?utf-8?B?bmt1RWQ3QSsxZ2JmMjZFRjBEblpYaEtDWjhiYW8xZ0dPc1c3UkVJdFNsQU9v?=
 =?utf-8?B?ZnFHcWhiR3YrWnk1SDJTWmdxd1R1ZGpWb2NPVEtZUUpxQnROVDRicmZJQ0VN?=
 =?utf-8?B?cUkxTUdubzhYN1hPZitXcHdENXpxcGdwYjdLUVlFZEY5MXRQYWcwR0NLN2pH?=
 =?utf-8?B?THM0YzdJSFp1Y1VQbkN6RkpWQncyQksvMkZPVE1NRHV4cDZ5UGx6QWFVbFNJ?=
 =?utf-8?B?WXRRb2NWV2cyZmU5ZndzdWN3LzQwS0xJb0NjaHVIQmw1czJFa09rTGFmSmxV?=
 =?utf-8?Q?arMVafKXXN8WQTR69n?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: c37e41fe-2386-40b2-dd52-08df4ed7626b
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 11:45:08.5462
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BtOPjdQkj7H9oyxST/Z8yYGkfOrREmtWFIPV3GWw59FSjV70RNnl1H0fFY4Ez4CM6/frz+Y1cfnH5Qx9fVmkWg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR06MB6049

SGkgS29yeSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBzdWdn
ZXN0aW9ucy4NCg0KPiAtLS0tLemCruS7tuWOn+S7ti0tLS0tDQo+IOWPkeS7tuS6ujogS29yeSBN
YWluY2VudCA8a29yeS5tYWluY2VudEBib290bGluLmNvbT4NCj4g5Y+R6YCB5pe26Ze0OiAyMDI2
5bm0MTHmnIgzMOaXpSAxNzo1NA0KPiDmlLbku7bkuro6IEx1byBMaXUgPEx1by5MaXVAY2l4dGVj
aC5jb20+OyBNYWFydGVuIExhbmtob3JzdA0KPiA8bWFhcnRlbi5sYW5raG9yc3RAbGludXguaW50
ZWwuY29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsNCj4gVGhvbWFzIFpp
bW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBMaXZpdSBEdWRhdQ0KPiA8bGl2aXUuZHVk
YXVAYXJtLmNvbT47IFJ1c3NlbGwgS2luZyA8bGludXhAYXJtbGludXgub3JnLnVrPjsNCj4gZHJp
LWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiDmioTpgIE6IEF5YW4gSGFsZGVyIDxBeWFu
LkhhbGRlckBhcm0uY29tPjsgQW5kcnplaiBIYWpkYQ0KPiA8YW5kcnplai5oYWpkYUBpbnRlbC5j
b20+OyBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZz47DQo+IFJvYmVy
dCBGb3NzIDxyZm9zc0BrZXJuZWwub3JnPjsgTGF1cmVudCBQaW5jaGFydA0KPiA8bGF1cmVudC5w
aW5jaGFydEBpZGVhc29uYm9hcmQuY29tPjsgSm9uYXMgS2FybG1hbiA8am9uYXNAa3dpYm9vLnNl
PjsNCj4gSmVybmVqIFNrcmFiZWMgPGplcm5lai5za3JhYmVjQGdtYWlsLmNvbT47IEx1Y2EgQ2Vy
ZXNvbGkNCj4gPGx1Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+OyBEYXZpZCBBaXJsaWUgPGFpcmxp
ZWRAZ21haWwuY29tPjsgU2ltb25hIFZldHRlcg0KPiA8c2ltb25hQGZmd2xsLmNoPjsgbGludXgt
a2VybmVsQHZnZXIua2VybmVsLm9yZzsgY2l4LWtlcm5lbC11cHN0cmVhbQ0KPiA8Y2l4LWtlcm5l
bC11cHN0cmVhbUBjaXh0ZWNoLmNvbT47IFd1eWkgU2hlbiAo5rKI5q2m5LmJKQ0KPiA8V3V5aS5T
aGVuQGNpeHRlY2guY29tPg0KPiDkuLvpopg6IFJlOiBbUEFUQ0ggdjQgMS80XSBkcm0va29tZWRh
OiBVc2UgdGhlIGJyaWRnZSBjb25uZWN0b3INCj4gDQo+IEVYVEVSTkFMIEVNQUlMDQo+IA0KPiBN
aXNzaW5nIHRoZSBjb3ZlciBsZXR0ZXI/DQo+IEFsc28gcGxlYXNlIHNlbmQgZml4ZXMgc2VwYXJh
dGUgZnJvbSBuZXcgZmVhdHVyZXMuIFRoaXMgd29uJ3QgYmUgbWVyZ2VkIGluIHRoZQ0KPiBzYW1l
IHRyZWUuDQoNCkkgaGF2ZSBzcGxpdCB0aGUgc2VyaWVzIGFzIHlvdSBzdWdnZXN0ZWQuIHY1IG9u
bHkgY29udGFpbnMgdGhlIGNvbnZlcnNpb24NCm9mIGtvbWVkYSB0byB0aGUgbmV3IGJyaWRnZSBj
b25uZWN0b3IgbW9kZWw6IHRoZSBicmlkZ2UgY29ubmVjdG9yIHBhdGNoDQphbmQgdGhlIGRybW1f
bW9kZV9jb25maWdfaW5pdCgpIGNoYW5nZSB0aGF0IHRoZSBjb25uZWN0b3IgbmVlZHMuDQoNClRo
ZSB0aGUga29tZWRhIGRldGFjaC9jbGVhbnVwIGZpeGVzIGFuZCB0aGUgdGRhOTk4eCBEUk1fQlJJ
REdFX0FUVEFDSF9OT19DT05ORUNUT1IgZml4DQphcmUgaW5kZXBlbmRlbnQgY2hhbmdlcw0KDQpC
ZXN0IHJlZ2FyZHMsDQpMdW8NCg0KPiANCj4gT24gMTEvMzAvMjYgMDM6NTUsIEx1byBMaXUgd3Jv
dGU6DQo+ID4gQnJpZGdlcyBmb2xsb3dpbmcgdGhlIG5ldyBEUk0gYnJpZGdlIG1vZGVsIG5vIGxv
bmdlciBjcmVhdGUgYQ0KPiA+IGNvbm5lY3Rvcg0KPiA+IHRoZW1zZWx2ZXM6IHRoZSBkaXNwbGF5
IGRyaXZlciBoYXMgdG8gYXR0YWNoIHRoZW0gd2l0aA0KPiA+IERSTV9CUklER0VfQVRUQUNIX05P
X0NPTk5FQ1RPUiBhbmQgY3JlYXRlIG9uZSBjb25uZWN0b3IgZm9yIHRoZQ0KPiB3aG9sZQ0KPiA+
IGNoYWluIHdpdGggZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpLg0KPiA+DQo+ID4gQ29udmVy
dCBrb21lZGEgdG8gdGhhdCBtb2RlbCwgc28gaXQga2VlcHMgd29ya2luZyB3aXRoIGJyaWRnZXMg
dGhhdA0KPiA+IGhhdmUgbW92ZWQgdG8gdGhlIG5ldyBvbmUuIFRoZSBicmlkZ2VzIGtvbWVkYSBi
aW5kcyB0byBpbiBtYWlubGluZQ0KPiA+IHN1cHBvcnQgY29ubmVjdG9yLWxlc3MgYXR0YWNoLCBz
byBib2FyZHMgdXNpbmcgdGhlbSBhcmUgdW5hZmZlY3RlZC4NCj4gPg0KPiA+IFNlbGVjdCBEUk1f
QlJJREdFX0NPTk5FQ1RPUiBmb3IgZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpIGFuZA0KPiA+
IERSTV9ESVNQTEFZX0hFTFBFUiwgYXMgdGhlIGJyaWRnZSBjb25uZWN0b3IgaXMgb25seSB2aXNp
YmxlIHdoZW4gdGhlDQo+ID4gZGlzcGxheSBoZWxwZXIgaXMgZW5hYmxlZC4NCj4gDQo+IFJldmll
d2VkLWJ5OiBLb3J5IE1haW5jZW50IDxrb3J5Lm1haW5jZW50QGJvb3RsaW4uY29tPg0KPiANCj4g
VGhhbmsgeW91IQ0KPiAtLQ0KPiBLw7ZyeSBNYWluY2VudCwgQm9vdGxpbg0KPiBFbWJlZGRlZCBM
aW51eCBhbmQga2VybmVsIGVuZ2luZWVyaW5nDQo+IGh0dHBzOi8vYm9vdGxpbi5jb20NCg0K
