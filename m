Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.93
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005914;
	b=PEfMw4w1qhDo2AXSIYp/q0jRdaQMsoqqN98A8vwF2joZdCAQZRDikVLWfJGGqJVFeCdc
	 JfIdYLOwgMVavhG5JazeiGa3wPd5FccczJpIerZPvh8Us+Aub56x8R5FXEk4sUE6UuSDP
	 rKca4HNMqOjXPESRgI5DTugwRjhzHN0NPv53seq9SrIUXeIRi+/N3EWZKiG0qqOs6NclQ
	 XM2JPrNsn8GhfeOKrtsvMzegmGb9GxWWTMz9USFx4+NMG5nE7/Bh2QF/lu6Cj2X53bYW3
	 K/0wFzbgQ7WfdICjpBznhsEvZ0YD4us9iS5yJaK99eYFpKroklftvMH2fT/4MX41hUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005914;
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
	bh=urMK8CR6+Uruo9aTveA2sgRd1tptzr5EJCqCALjahYI=;
	b=lTTzNZh2su1mZVwnKpmUJk8uiVpj/Pwd2T5J+83wEjt+YqoMwV/5KBOYszuyDX+d3/cK
	 1Upc3lDM3BoyBELO4R12gHIjkcK0vSSpd+UOZHkYIFjLdpxuJdVPULx+b3nQmTfuIh49n
	 8eGlModnwMWj3Jl3LgJAHdCLs/BbFjhAfEPI6lUh1PWilGsgKp+IQk0GYlp7/QtVwaaMN
	 A6vsl6H388qAGWmKFcUjOyQwzvAIUIk3vca8/oqlO3DykPKkpigUsSbkBweo7sdP34oUU
	 D4ilt6ZrPH9EIrVRyz5f19fbkHa+o2/epz6gDhaRWYO0izkUfGMmzOwKDdCNN6wkVMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.75.93
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazon11022093.outbound.protection.outlook.com [40.107.75.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29873606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29873606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x/sUiCoRDWO/Zbgrhb/WaSa45V0mFl8VWUwXgPCjdl2Yz8oRX1YhEqSr+Ug15Gua4I8A9XuAb2CKvCNE754rhGEU6JF7gkGFQiVV60tA71QPLMpqHharp9uX6Xy+ycgLmGYoLATH7jTibpIYaYxS5jy4KPMETS+KvutvYHq65VathnyYkqTwr7va77xraEcdulw59thEx+IcbSQT/bvWU/BbYhSVDgUedc1Z5eoLnVIl6U+TV8Hsza/jip0n9Vihm+WutT07B1DjGIhPcIvMMu49/DR1NtXsVcda7OUsY7uVW5YWQYQ9jY3k4SrmYwjUvUEWiNUFWctgQILK/cMl/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=urMK8CR6+Uruo9aTveA2sgRd1tptzr5EJCqCALjahYI=;
 b=F15/b/MRuHqimZPC2RRpXSzf02S9GasLZJLWUTHcx8spH0E3uC960HgLAnWJlJgXXqEHKX0pjkcr8Eqy85APjAB2FyIx4cAu7/UjZdj0Ds63BGAPjRQXo0tNwOxq1gaYatxGp2YvkSyIsCABb/GJT1FoVHHTN29z0m2K8CyCpxA/RJ0VZjtXCdp972fQ7Xy4kWty5wL6OgerPUYGsSlMmlJxThwwY4R3JLmjS2JSkbAi5SR7t97p1SC8GrM74JkX0uCdaNYZdE76ivOOmX9+3wlltA9y4fOvsFfmrM0sYpMqgoWqAHTec3Tb2yploeW6k2v2HwNItlrsFRU94kWLGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 SI2PR06MB5290.apcprd06.prod.outlook.com with HTTP via P2P; Mon, 30 Nov 2026
 02:31:50 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Mon, 30 Nov 2026
 02:31:50 +0000
From: Luo Liu <Luo.Liu@cixtech.com>
To: Luca Ceresoli <luca.ceresoli@bootlin.com>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, Liviu Dudau <liviu.dudau@arm.com>,
	Russell King <linux@armlinux.org.uk>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>
CC: Ayan Halder <Ayan.Halder@arm.com>, Andrzej Hajda
	<andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, Robert
 Foss <rfoss@kernel.org>, Laurent Pinchart
	<laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Kory Maincent
	<kory.maincent@bootlin.com>, David Airlie <airlied@gmail.com>, Simona Vetter
	<simona@ffwll.ch>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, cix-kernel-upstream
	<cix-kernel-upstream@cixtech.com>, =?utf-8?B?V3V5aSBTaGVuICjmsojmrabkuYkp?=
	<wuyi.shen@cixtech.com>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjMgMC80XSBkcm0va29tZWRhOiBVc2UgdGhlIGJy?=
 =?utf-8?Q?idge_connector?=
Thread-Topic: [PATCH v3 0/4] drm/komeda: Use the bridge connector
Thread-Index: AQHde/f4EKEubNShYU27xrEVLmt/f7dCKw+AgAPBvTA=
Date: Mon, 30 Nov 2026 02:31:50 +0000
Message-ID:
 <JH0SPRMB0074E30AD276C4A41789DEBBF54E2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261124094119.3220267-1-Luo.Liu@cixtech.com>
 <DN65NU9ZTJQH.1GRA0TZTLGY0I@bootlin.com>
In-Reply-To: <DN65NU9ZTJQH.1GRA0TZTLGY0I@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|SI2PR06MB5290:EE_
x-ms-publictraffictype: Email
client-request-id: ff765cc9-019e-4ca5-b386-6aa8d2ee101b
request-id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
x-ms-office365-filtering-correlation-id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|42112799006|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 K8QlgpEobQNRhOvxWEjR+BHx9ujObqLIdD3h1I1uqc28P7vgAXCquSwmSSwkmlAoHnNTUbUCbsYprIx2Bcu36Aw3AzM6xAXV6PjRcjl101GhMHs1AvP59pJJO3Aw6c9gIJtKgKRqwfsNlEvEZGjXa2rzuA3AzzsEmJ0mQYwRWTsrbDUaGKSmPQ8lRD8pS5zXVG0YtE9t32ytV6KeUG3RAS3gSwcHHEyQgTzK/3xk1R9huV8nCj8W4I8d2ATzOlM3DX6GGMjhTUVHXo+H6dBUce4MFrCYXFJ5VgYCsJZMlcBo71c97+E+4NUpFN00W4/C8dVERq3zUZnSFvv+EyN5mSOuS8yxNMzbS2my7X5VDZywYrtvLu9/zKkjnXKDXIig+KUw+5U7eFUGP9v837Oxsk1dpbfetGlB0MMgGDm45qu5JXo1jhvGj0dXuXJiBBWF7uT1hDSxog7nHf+KHI1ADtSldCTRUhUJoMdjtK8kN5N0pyW0ocA9lgMUKVcpM+y+h/a75KoY6A5m5KZ0AMd4Sdl08TNGfaEJTwnduRSFjOc0IIrzUSs1R+XxmrjKgazyZJCPVCERrxUS1uahMYCSBax2rO3HM2/9DSXpofZInvF3O7pK+1beGzVZbOIjPjZi3bLegiTuW8SAxPaVRkd2Dbqo56YXYxVsueuKb/i+3b4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(42112799006)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VjFCT2RTSmk4QjFjY0N4L0FGblN4YzhTZHVjS0hKVWZ4VHR5YnptbkJJYlNC?=
 =?utf-8?B?NjFKMnRhdVJMVlZQZUpLTFdRMnJZSUhaVXMyM3NXWHp0dm9NbEpRM1ZQUXB4?=
 =?utf-8?B?eEJGaHlIdFRRbEYzbHJWZU54b0VSNjBJdDJydWgxRjhjeUIyZ3JkakRKS1dt?=
 =?utf-8?B?RXlLaGJ1VFJIWHBlZU1kY283ZU9PQ3RXMU9CZnkvRVFrSXRQaVNJdUQ3OFlF?=
 =?utf-8?B?Rnp1WE1xYUNyYVFIaE9TNXZLTkdrYWJSSVdmNW5nOW9YeUczSjFrOGlPOUt1?=
 =?utf-8?B?MlphQ1pRSWVOWHdIdm4xMzg2TmhDQWFNLzgwbVhUUEk0cVJhVGY2dSs3TTV2?=
 =?utf-8?B?ZVJvVnV5TFhSVGRxT2tSam9MY2x4RXRacTlwVUU4WHd5Ry9IZm1jTWNhMmJn?=
 =?utf-8?B?eGhPTHJTLzgySDJlckZ6R3ZzRXJEN1BMSU1HTjQrRzRlOXlnZE4yYWprS3ZM?=
 =?utf-8?B?V0o1VEtVT2lSSTlJa09iWUliMHdjcUlZMWZzdUNOWUtrVGREQzJ3czNvcWR2?=
 =?utf-8?B?RzhjU1g4T1ZqbXRaUkc1MHFXV0JYQTJuMzNiVnFPQnF3US9Rc1gyNHVRbUhp?=
 =?utf-8?B?VS9xaTFRMzlPcmJXZXNuU1F6c0lZNGpCNlZxdlZPV3lQb05TUGVWRHpqVTBL?=
 =?utf-8?B?T1EwUStkNHE5ZUxWQlRuY2FJa2RkRFBwTVVPdjR1cEJ3VHpDRDlXR1prbWlO?=
 =?utf-8?B?TjQ1enh0RTRXSjJTQVprSUJTUFdsdkJkOEdiK2trWHlxVkJDWkkwYnB6cVpO?=
 =?utf-8?B?aFFmcGw0NVRlY1Ixd3RNajlwZHJpSWVhVnM0SkJMcnowN2lmUXJodWJGcllX?=
 =?utf-8?B?eTRQc3ZXRi9QcVNyREVNT1U4QTdhYU4vQ3c2Y2dJUDNoeEdjVVNsaTRoVm9U?=
 =?utf-8?B?NkI0c1JjTndZejE4UzZXZTVBQ00xODZpbDEva1h0TG80TmVZdkNQSHh0bEtv?=
 =?utf-8?B?WXhtMnhINWJkUURqTUFjVHRnVTY3ZDEweGZBekIvQndDc21PMmJkcHphSEVD?=
 =?utf-8?B?NVAxOFdHbVFzanFMTEdpY0g5VWNJZnhNNmV3OXV2Rlh4c3lsZEV6clpreisr?=
 =?utf-8?B?WE5VY3pSUE0reCtrOG91a2hCZnZSVWNJdkVQU1R6S1pJV3F2SnlXWDZTa0Vi?=
 =?utf-8?B?dExNVnpsQTh0NzkrZDB5UVJCNk9XaVRFNEpPS3dsWUlOQnh2b0pKVmx2UWZm?=
 =?utf-8?B?RUtXTVEycDF1N0NFQ2RwdFp6VVdUMXhlZ3lPZk9BcS9EcU01aXFrbHhCY0py?=
 =?utf-8?B?aXY3R0g1QVJtT1RNQ1hTTWp4SCtXR0Y5ZWFmRzRyekY0ZzhsSWIwSWs3WUFE?=
 =?utf-8?B?NGduck9sWVBzZUtnUitWZWM0bVFTSEZsUWl0V2Rqa1FRY05QY2VHM01JVGtx?=
 =?utf-8?B?VXBWdCtPRnl3QUcvSVJQNU42Y25kd1RWSzNhTFIyM08zSHpEWG5RSHpFZVZL?=
 =?utf-8?B?NlRlc2VTUHN0SDFRa0ZTeXNDWWNvMUFYVWZKSE5NRFZwTTN5UlhJNkp1djVV?=
 =?utf-8?B?Vm5GVkxLMXhIVkN6cFIrcFJQZVpUN3FkNzN2MjFmVjNVQ3pydVpyejJtZGNG?=
 =?utf-8?B?NVRVZkpxdnRBQU1BZFRVeFhlMS9ySy9xeWVXbWNRc1d4RzBDcFRNdUY1RGxu?=
 =?utf-8?B?bStkNnRPTm1DV2FzSysxZS9ZSm9BWFVrdG1SMmVSRWdLV3pMNjd6VytlOWVy?=
 =?utf-8?B?Zm1Pb2VNRERHTUhMbDhpcVRvU3V4dVd6N1lUcy84UlhZb25iMnFub2U0dUhu?=
 =?utf-8?B?MXp1ZWxUcHI5cVlCcjJvWVRrVnllQW52eVN4aW5DM2pKNjIrUDZKSWVrOGdV?=
 =?utf-8?B?SG4zTzliTGQ1TXJqSEpLUUZadUJ6RzcvR0FyZW42aXU2dmI3aG5OZjNDWS9x?=
 =?utf-8?B?bU9sd0Q3enp6ZDFtL3hBRklQcnNrY2NaRnJCKzYwSGJ1RSs5WGkwTjVJMnpj?=
 =?utf-8?B?azgram5FV1FaSTV6R25oYlYvQ2hHSlRxYVNrSFRtUE9OdFBkN1ZOZjhxREpJ?=
 =?utf-8?B?NFZWVUNQbmZqeWdhaGpDcUVLNkZ3Q0JVTEM3djV2VjBUMmJaRkVhRTdicHNL?=
 =?utf-8?B?cUpUY05DTXVGS3gxNUhDS09JYW5mTFdsZHJ6eEVMS1YwT3MrcGtBZTV6N2VD?=
 =?utf-8?B?dmVsekdmYWJpUnZnSHY2aGdxa3lxZDRneDVENTBkNmcza0N3ejJEdG0vR2to?=
 =?utf-8?B?Z2w5dk15M2l4dUhiV3Zkd0dHOCt3UWRNS2FnS1hDMFJqM044OGRncHdvQ3B2?=
 =?utf-8?B?bzRVdnZ1SnkxNEgra0oxYnZhMUZ4YXFUUGxCQnJpaFZXb0dBQ28wUHlkMDVs?=
 =?utf-8?Q?jxEJh2iyel23cUcFxa?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: aabcf235-4a55-44b0-4af8-08df4e8a16c3
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 02:31:50.3722
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vjCeJs9bSK2q/CgtkoqZblDx8htC2N5g9oRA/V8u4Nuxgv2CBx9p27zqtlL3yU7Wyt2EB1ttRPuJ/SY4vqb8AQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SI2PR06MB5290

SGVsbG8gTHVjYSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBz
dWdnZXN0aW9ucy4NCg0KPiAtLS0tLemCruS7tuWOn+S7ti0tLS0tDQo+IOWPkeS7tuS6ujogTHVj
YSBDZXJlc29saSA8bHVjYS5jZXJlc29saUBib290bGluLmNvbT4NCj4g5Y+R6YCB5pe26Ze0OiAy
MDI25bm0MTHmnIgyOOaXpSAxOjA1DQo+IOaUtuS7tuS6ujogTHVvIExpdSA8THVvLkxpdUBjaXh0
ZWNoLmNvbT47IE1hYXJ0ZW4gTGFua2hvcnN0DQo+IDxtYWFydGVuLmxhbmtob3JzdEBsaW51eC5p
bnRlbC5jb20+OyBNYXhpbWUgUmlwYXJkIDxtcmlwYXJkQGtlcm5lbC5vcmc+Ow0KPiBUaG9tYXMg
WmltbWVybWFubiA8dHppbW1lcm1hbm5Ac3VzZS5kZT47IExpdml1IER1ZGF1DQo+IDxsaXZpdS5k
dWRhdUBhcm0uY29tPjsgUnVzc2VsbCBLaW5nIDxsaW51eEBhcm1saW51eC5vcmcudWs+Ow0KPiBk
cmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IOaKhOmAgTogQXlhbiBIYWxkZXIgPEF5
YW4uSGFsZGVyQGFybS5jb20+OyBBbmRyemVqIEhhamRhDQo+IDxhbmRyemVqLmhhamRhQGludGVs
LmNvbT47IE5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPjsNCj4gUm9i
ZXJ0IEZvc3MgPHJmb3NzQGtlcm5lbC5vcmc+OyBMYXVyZW50IFBpbmNoYXJ0DQo+IDxsYXVyZW50
LnBpbmNoYXJ0QGlkZWFzb25ib2FyZC5jb20+OyBKb25hcyBLYXJsbWFuIDxqb25hc0Brd2lib28u
c2U+Ow0KPiBKZXJuZWogU2tyYWJlYyA8amVybmVqLnNrcmFiZWNAZ21haWwuY29tPjsgS29yeSBN
YWluY2VudA0KPiA8a29yeS5tYWluY2VudEBib290bGluLmNvbT47IEx1Y2EgQ2VyZXNvbGkgPGx1
Y2EuY2VyZXNvbGlAYm9vdGxpbi5jb20+Ow0KPiBEYXZpZCBBaXJsaWUgPGFpcmxpZWRAZ21haWwu
Y29tPjsgU2ltb25hIFZldHRlciA8c2ltb25hQGZmd2xsLmNoPjsNCj4gbGludXgta2VybmVsQHZn
ZXIua2VybmVsLm9yZzsgY2l4LWtlcm5lbC11cHN0cmVhbQ0KPiA8Y2l4LWtlcm5lbC11cHN0cmVh
bUBjaXh0ZWNoLmNvbT47IFd1eWkgU2hlbiAo5rKI5q2m5LmJKQ0KPiA8V3V5aS5TaGVuQGNpeHRl
Y2guY29tPg0KPiDkuLvpopg6IFJlOiBbUEFUQ0ggdjMgMC80XSBkcm0va29tZWRhOiBVc2UgdGhl
IGJyaWRnZSBjb25uZWN0b3INCj4gDQo+IEVYVEVSTkFMIEVNQUlMDQo+IA0KPiBIZWxsbyBMdW8s
DQo+IA0KPiBPbiBUdWUgTm92IDI0LCAyMDI2IGF0IDEwOjQxIEFNIENFVCwgTHVvIExpdSB3cm90
ZToNCj4gPiBUaGUgZmlyc3QgcGF0Y2ggY29udmVydHMga29tZWRhIHRvIHRoZSBuZXcgRFJNIGJy
aWRnZSBtb2RlbC4gQnJpZGdlcw0KPiA+IGZvbGxvd2luZyB0aGF0IG1vZGVsIG5vIGxvbmdlciBj
cmVhdGUgYSBjb25uZWN0b3IgdGhlbXNlbHZlcywgc28gdGhlDQo+ID4gZGlzcGxheSBkcml2ZXIg
YXR0YWNoZXMgdGhlbSB3aXRoIERSTV9CUklER0VfQVRUQUNIX05PX0NPTk5FQ1RPUg0KPiBhbmQN
Cj4gPiBjcmVhdGVzIG9uZSBjb25uZWN0b3IgZm9yIHRoZSB3aG9sZSBjaGFpbiB3aXRoDQo+ID4g
ZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpLg0KPiA+DQo+ID4gVGhlIHNlY29uZCBwYXRjaCBm
aXhlcyB0aGUgdGVhcmRvd24gcGF0aCB0aGF0IHRoZSBjb252ZXJzaW9uIGV4cG9zZXMuDQo+ID4g
ZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5pdCgpIGNyZWF0ZXMgdGhlIGNvbm5lY3RvciB3aXRoDQo+
ID4gZHJtbV9jb25uZWN0b3JfaW5pdCgpLCB3aGljaCBwcm92aWRlcyBubyAtPmRlc3Ryb3kgaG9v
ayBhbmQgbGVhdmVzIHRoZQ0KPiA+IGNsZWFudXAgdG8gYSBtYW5hZ2VkIGFjdGlvbi4gVGhlIGRy
bV9tb2RlX2NvbmZpZ19jbGVhbnVwKCkgY2FsbCBpbg0KPiA+IGtvbWVkYV9rbXNfZGV0YWNoKCks
IGFuZCBpbiB0aGUga29tZWRhX2ttc19hdHRhY2goKSBlcnJvciBwYXRocywgZHJvcHMNCj4gPiB0
aGUgY29ubmVjdG9yIHJlZmVyZW5jZXMgZGlyZWN0bHksIHNvIGRybV9jb25uZWN0b3JfZnJlZSgp
IGVuZHMgdXANCj4gPiBjYWxsaW5nIHRoZSBOVUxMIC0+ZGVzdHJveSBwb2ludGVyLg0KPiA+DQo+
ID4gU3dpdGNoaW5nIHRvIGRybW1fbW9kZV9jb25maWdfaW5pdCgpIGxldHMgdGhlIGNvcmUgcmVs
ZWFzZSB0aGUgbW9kZQ0KPiA+IGNvbmZpZ3VyYXRpb24gYWZ0ZXIgdGhlIGNvbm5lY3RvciBjbGVh
bnVwIGFjdGlvbnMgaGF2ZSBydW4uIFRoZSBrb21lZGENCj4gPiBwcml2YXRlIG9iamVjdHMgYXJl
IHRoZW4gZmluYWxpemVkIGJ5IHdhbGtpbmcgdGhlIHBpcGVsaW5lcyBpbnN0ZWFkIG9mDQo+ID4g
bW9kZV9jb25maWcucHJpdm9ial9saXN0LCB3aGljaCBhbHNvIGhvbGRzIHRoZSBicmlkZ2VzIHRo
YXQgdGhlDQo+ID4gZW5jb2RlciBjbGVhbnVwIHJlbGVhc2VzLg0KPiA+DQo+ID4gVGhlIHRoaXJk
IHBhdGNoIGZpeGVzIGEgbGF0ZW50IGludGVycnVwdCByYWNlIGZvdW5kIGluIHJldmlldy4gVGhl
IElSUQ0KPiA+IGlzIHN0aWxsIHJlZ2lzdGVyZWQgYWZ0ZXIga29tZWRhX2ttc19kZXRhY2goKSwg
YW5kIHRoZQ0KPiA+IGtvbWVkYV9rbXNfYXR0YWNoKCkgZXJyb3IgcGF0aCwgY2xlYXIgZHJtLT5k
ZXZfcHJpdmF0ZSwgc28gYSBzaGFyZWQNCj4gPiBpbnRlcnJ1cHQgY2FuIHJlYWNoIGtvbWVkYV9r
bXNfaXJxX2hhbmRsZXIoKSBhbmQgZGVyZWZlcmVuY2UgYSBOVUxMDQo+ID4gbWRldi4gSXQgaXMg
aW5kZXBlbmRlbnQgb2YgdGhlIGNvbnZlcnNpb24uDQo+ID4NCj4gPiBUaGUgZm91cnRoIHBhdGNo
IGZpeGVzIHRoZSB0ZGE5OTh4IGJyaWRnZSwgd2hpY2ggYWNjZXB0cyB0aGUNCj4gPiBjb25uZWN0
b3ItbGVzcyBhdHRhY2ggZmxhZyBidXQga2VlcHMgdXNpbmcgaXRzIG93biBjb25uZWN0b3IuIElu
IHRoYXQNCj4gPiBtb2RlIHRoZSBjb25uZWN0b3IgaXMgbmV2ZXIgaW5pdGlhbGlzZWQsIHNvIHRo
ZSBicmlkZ2UgcmVhZHMgYW4gZW1wdHkNCj4gPiBkaXNwbGF5X2luZm8gYW5kIEVMRCBhbmQgc3Rh
eXMgaW4gRFZJIG1vZGUgd2l0aG91dCBzZW5kaW5nIGhvdHBsdWcNCj4gPiBldmVudHMuIFVzZSB0
aGUgY29ubmVjdG9yIHByb3ZpZGVkIHRvIHRoZSBkZXRlY3QgYW5kIEVESUQgcmVhZA0KPiA+IG9w
ZXJhdGlvbnMsIHJlcG9ydCBob3RwbHVnIHRocm91Z2ggZHJtX2JyaWRnZV9ocGRfbm90aWZ5KCkg
YW5kDQo+ID4gYWR2ZXJ0aXNlIGludGVybGFjZWQgbW9kZSBzdXBwb3J0IHRocm91Z2ggdGhlIGJy
aWRnZS4NCj4gPg0KPiA+IENoYW5nZXMgaW4gdjM6DQo+ID4gLSBBZGQgYSBmaXggZm9yIHRoZSB0
ZGE5OTh4IGJyaWRnZSwgd2hpY2ggYWNjZXB0cw0KPiA+ICAgRFJNX0JSSURHRV9BVFRBQ0hfTk9f
Q09OTkVDVE9SIGJ1dCBrZWVwcyB1c2luZyBpdHMgb3duDQo+IGNvbm5lY3Rvci4NCj4gDQo+IFRo
ZXJlIGFyZSB0d28gdjMgc2VyaWVzIHlvdSd2ZSBzZW50IHRoZSBzYW1lIGRheS4gV2hpY2ggaXMg
dGhlIHJpZ2h0IG9uZSB0bw0KPiByZXZpZXc/DQo+IA0KPiBQbGVhc2UgcmVwbHkgdG8gb25lIG9m
IHRoZW0gc2F5aW5nICJpZ25vcmUgdGhpcyBzZXJpZXMsIGl0IHdhcyBzZW50IGJ5IG1pc3Rha2Ui
IG9yDQo+IHNpbWlsYXIuDQoNCg0KU29ycnkgZm9yIHRoZSBkdXBsaWNhdGUgcG9zdGluZywgdGhh
dCBvbmUgd2FzIHNlbnQgYnkgbWlzdGFrZSBhbmQgY2FuIGJlDQppZ25vcmVkIOKAlCBhcG9sb2dp
ZXMgaWYgeW91IGFscmVhZHkgc3BlbnQgdGltZSBvbiB0aGUgZWFybGllciB2ZXJzaW9uLg0KDQpT
YXNoaWtvIHJlcG9ydGVkIGFub3RoZXIgaGlnaC1zZXZlcml0eSBpc3N1ZSwgd2hpY2ggSSBoYXZl
IGZpeGVkIGluIHY0Ow0KdGhlIGRldGFpbHMgYXJlIGluIHRoZSB2NCBjaGFuZ2Vsb2cuIFBsZWFz
ZSByZXZpZXcgdjQgb25seSwgdGhlIGVhcmxpZXINCnZlcnNpb25zIGNhbiBiZSBkcm9wcGVkLiBU
aGFua3MhDQoNCkJlc3QgcmVnYXJkcywNCkx1bw0KDQo+IA0KPiBMdWNhDQo+IA0KPiAtLQ0KPiBM
dWNhIENlcmVzb2xpLCBCb290bGluDQo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5l
ZXJpbmcNCj4gaHR0cHM6Ly9ib290bGluLmNvbQ0K
