Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114505;
	b=dMFrpo1KmnPBthbemUkChBKTD2uC68UJPj61MtppVGFgKHBzgBcDE/awst8PIx+PB/rl
	 Ode6S63RairiWvbtmYla1wsyfoHgSWmofMiP3RQKY6OOgSit85xVM5Gdwv2E1SPEqfLKp
	 FKwEGAwiC6lsLhkSmb/0iNdHmcs5q5N32yas/sA5OlTJVebzFPFAfCx42g9g2lZC4rRXC
	 tc5w8+PY7x5rKgxAaS/GEv6MPOeHMu3QcuLms7+ANLjo6DNXqDW/82LNUFOE6FyCEMvM8
	 pn0vmYNVp5tyxv6Ft4h9EhaUju0SBU8lLloYjqKTi0v9DHuXQqwy/RGV3U8HbKJG9pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114505;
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
	bh=kfnQL0BiilhLUmSl8fbYb8LxjiYbMJP6UfpdKtYzNmo=;
	b=T9HwdsNjPf9UtD0VS4OPzy6sSvD33E+/yxmgoke5KdpGjQmY8+s6slpq9U1ParbfK/gG
	 KtYBgQfw7+W7kQSbw8RurgV0/k7s7L+iHka4N/Ae9TnXijkyEvYkf7jgGBYlwGcrP+jYG
	 VVr2aN1QvtGv9CuzwmAYyVErFA/zH6qkZVRXBoGepdOvkDFPB6e1zGpMqA65oKRHjOxeW
	 n4XLOp0/9PWFcn9OMVLSmS9PsMYChwU/ONIUhty75SFl7kNshGJn8A5nuXbVUXxvkCiEm
	 0rsofhoKs8QwU9icHJMvOuoYyJoURRMRRweZwG06re7pyaYGFamATAjaBPTgG8oXWSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.121
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023121.outbound.protection.outlook.com [52.101.127.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75A7606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XYGV6d8el/75QWOcDk42gFvSWuAT+t+GNb5vJisj9sP8KJIY4TR4BAzuVObuuaq3TXfGAKKCDeXeoWROgbGg/V1fDOMhGiuBFhlM+TS0mANmN5wkiUD4b28aVKk+yuBxIf9zZwA791N+zccIPGLZXynYjc0ocXZgNaRu1PGY/iMv8mlgAjaQRW55Qo+8UwJZKAWVVE7iCuWdWgnDn+pp4vn3oz8TLgJTI4OSluYrxgicu/oxiaJ0yQzi03IGKVXqdbsoCO7kjfvPo8LKx19IgmIcS0WYhVINI3nAYKn0eyqv+wXMj5QqJS7RmNMtJA9Q/OKYm4bEokJMfIQ4dGUWRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kfnQL0BiilhLUmSl8fbYb8LxjiYbMJP6UfpdKtYzNmo=;
 b=nQFWliYS22vrfHA7lqZNj1RLeQ35VIRP4OakBeAHuTFT+7PnQrK36BjRa7RiF0dFniwbvnbX9hb+YsUxQETN8dKBAKV561VWc0xWNC4anoQa+Fx1c568tmKcsVI0moIzAUEOLRwWeYkrbH1F4lMagaeCjMSOx8JO7zfsl6dY97dYwdZmsHJYdZkBBSSAOio4DFmJMtB3pJsd799qzOUamQgQeloDneLaTuZHh7aIoa/pO6bYGDKEyAD1Dtw61JkBsMeCsDYD1ItimELi1kLr5Ifp/e9WFNyE37WIvbdNz05o3r/73I02uXYSXM47KMJ/nF5e2DFX2dQaSBCvdBGuvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 JH0PR06MB7082.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 08:41:38 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 08:41:38 +0000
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
	<cix-kernel-upstream@cixtech.com>, =?gb2312?B?V3V5aSBTaGVuICjJ8s7k0uUp?=
	<wuyi.shen@cixtech.com>
Subject:
 =?gb2312?B?u9i4tDogu9i4tDogW1BBVENIIHY1IDEvMl0gZHJtL2tvbWVkYTogVXNlIHRo?=
 =?gb2312?Q?e_bridge_connector?=
Thread-Topic:
 =?gb2312?B?u9i4tDogW1BBVENIIHY1IDEvMl0gZHJtL2tvbWVkYTogVXNlIHRoZSBicmlk?=
 =?gb2312?Q?ge_connector?=
Thread-Index: AQHdgMFCeCFQXckvckGgjbv8zY2curdG32gAgACOg4CAAGy2AIAAAXcA
Date: Tue, 1 Dec 2026 08:41:38 +0000
Message-ID:
 <JH0SPRMB0074BDC69BEF74B7341C9891F54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130115213.843515-1-Luo.Liu@cixtech.com>
 <20261130115213.843515-2-Luo.Liu@cixtech.com>
 <179605981489.15431.7423904477627385419.b4-review@b4>
 <JH0SPRMB00747EB784CB7EFCF887E1CBF54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
 <DN996WHZCPPC.1AM6BWW3TLE8L@bootlin.com>
In-Reply-To: <DN996WHZCPPC.1AM6BWW3TLE8L@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|JH0PR06MB7082:EE_
x-ms-publictraffictype: Email
client-request-id: 204773a4-7862-44e4-9acf-78fcf63d96df
request-id: 4ff83964-0d37-49f4-3278-08df4f86ea70
x-ms-office365-filtering-correlation-id: 4ff83964-0d37-49f4-3278-08df4f86ea70
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|42112799006|38070700021|10067099003|56012099006|5023799004|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261102123227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003;
x-microsoft-antispam-message-info:
 rqFtViqCJBctrBvtSSoptqrJxjA3sGGZT2q4Pp7jCh4GLj3WaOyKweany9eH08E+xIRdr66rTMwusEgtsZqjrXNssiAkss0Q6iFtLMYnc6v9djPCpaMyPLuZ6G0z0+JCb+pZus6dB7TgR1ja5+N48j6kK5JF0VlC5cZcOxnhrxaRJxz/vlwRmpeItDZexufns3kLSIInGlWOx89GZdj8/k8qy835dRn0QDqsPQeLnMSdDD8a1H8FsBvw3x55fM4fBe1hcsJAOAwdpOlIba8PxdnFqDWcYvLSFYRYx6i7o+UG1YNQT1bNv/7rYEqy+o5fFgb7wL5D2NmqDBjn/AN4/KV7areDRpG6MDcWTGrdacYcRHGN3+qlM6ET8DuMMDhXFKiFo/YHrX+iRXsbXeAgk3v57a08XsCU1wiKFDBhNQwDoI4JT3O5ZoVjEu+7ED1NhtkPdQIk8spsqrd+56gIrT5D8LjUAnLiL7Ff6PEWJE81Mtep13cnIeGUYLO1w8Pqbx8INT9SeR170ixKkTklv0nk5tX9dMDMUN3cMkZn6nCqsG62ZUTbif1Yfhxtv006C4HjsFUEKyLOzEYWSulJkSNFOnoIWgfK/RaZmvcmHkv2j22Drb53fOeXe++TqLmD1TLv+IBJdhvD2MGBc1EsyZUwy06mWczGpMuoLIMl6IY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(42112799006)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?TlRwN0VhemlZRTlGaXZnT0FRaGxBOVRlWEdVb3pXMHVjVDVBR1o1ZFpnR1Fr?=
 =?gb2312?B?VWtpOGwrWER6ZzJqdzJCRU5Ddys2VU84d2IwbkFQbHRWWFhqTGdtU2gyaGZT?=
 =?gb2312?B?Szg2d3VlSlJrVk5HSGw3d1ZlWWlDdktISWl6RUpSVklCenMzcVB5THloUWJh?=
 =?gb2312?B?bkNEbGpLcUN4c0pCLzJRWGNMOGszQnVLOXBwSk1jZjhZcU5tZHBFaE16bUQ2?=
 =?gb2312?B?K2taeVVMMGcrYnlPUGY5MjNyUU1PcnRCeXlZblVieGpTN3g1ZkRudDNic2li?=
 =?gb2312?B?cnpaUitXQXgzVnlaZzA4WStzcFU0dWFUN3dSenpiUGtPcDNRdEMvUFM0S3JP?=
 =?gb2312?B?QStWclpBOWdqbVRnTStZM2I5Tm1aQXhtTFJLVU5NQ052VzMrM3p4QVpqUG52?=
 =?gb2312?B?YVFia1lyZ2JUQkh1Z3Y1UU80Y01VMk44bG9lK3l3UHJndTJBN3NyRERaRXNW?=
 =?gb2312?B?enRQR1lhV1o5RERzcGY3ZDg0bGM0Zk1JTktqVENiQy9UVGpCTUlVbXA4VFRp?=
 =?gb2312?B?NVZYSWppOXBZRTZoVEdxcjJ4SlQ0MmpXSll5ZHNEbUJacGtoVWhGUzFlbHhj?=
 =?gb2312?B?eW9yNHZZVG5IazJ2cENwSk03dk82MW1DSkprTXRqOWpQNk4vMVZOZ0w5ZjRv?=
 =?gb2312?B?UE5XaWszSnZCcHE3V0VjamFFbHB2bFNtWkdmMytPa1czVCtqNGlKNGxoejdz?=
 =?gb2312?B?ajBZakpUMTQ2ajI5WnJubDhTYnM1MSs0c0tWR3ZhanIwOXJXbzcyeDZ3NkRI?=
 =?gb2312?B?a3FJdHBpZ1kyZmxKdnZEM2I0TkRpcXloZWZ2SlFVSVZtMk9rUXRZSTFITWlu?=
 =?gb2312?B?Y09haG9yUHpFWFBGWE5PNHFlZkUyT1BIRDBVeDlJWXJBUmJJdEZKUUUzUkp1?=
 =?gb2312?B?cERTWWhKWVBWREUzTjc0Z0wwdkd2bUpVSDNNblgvbVB6OWlodExJR21vNG1D?=
 =?gb2312?B?OGgrR3ZWcndGcE41ZjBOeTlxY1l5VnhIdllabDRLeEloMTJUdkxtZWVMNVdq?=
 =?gb2312?B?V2c4KzBUcTI0QXEvdnc3OTRqSXJVdTNzOTUxTW5xN0pWL0xnaUlIT2pVU0Fi?=
 =?gb2312?B?QmJCVUpBVlJOV082eXlIU2lOM0dYUmNRbzNzMzFST29PUXRveDhOckFmYldO?=
 =?gb2312?B?MURrdTFscTFCcG5QemNhT0RXVWYwb09Ub2sxbkZuUTA1bVAzZjJIYkNKN2xj?=
 =?gb2312?B?OExWS0FtZ1JqcEpvU3BzcmVIN1k0SEwrclNRSi9hSFNBQ1NtUk1TNWVSYVRV?=
 =?gb2312?B?Z00xbVh1cldxWk5yQk9CRjVUWTI4NzdGUTBoL25ZKzRkT0p0NmVHc0hNQ2ll?=
 =?gb2312?B?MVRxRFhXTjRPQTN2aW1XV2pSVGgwaUJ3b2lOSWwxQkp1T01oUzZtY0kvMmRh?=
 =?gb2312?B?T2t6U1JtTys2VDhnc1lLVDhrVThGckRxeHo1TjZzNWVkczkvQzJaTm1NeDFp?=
 =?gb2312?B?b2tMeGc1cjlNQmFsSUlIbUdkMUpZVVYxa0E4WnpkUW5ySVE3UnZTT2VXV2to?=
 =?gb2312?B?VUxPQWlsdEJBTDBOdGlVMUN4WUk2SzVPaFMrbVBvOVJTL3MrWlVuaERpWWhi?=
 =?gb2312?B?RFMvSTVBNTFWK1JyRXFkMDAwWmV0SEtERFRnbklkLzJWeDEwbUlMUDZuSit1?=
 =?gb2312?B?VlFLb1FFMTBJT0VVRlNjbnJiUkJBekZoaUx3QzYyYnIyb3RsODFkdzl3enRj?=
 =?gb2312?B?VkFFTmxGdUo3UHFJc3JCQnl4OWNIcFJpV0NFMm9nWWlWcTkvQ1JzV0ZKcWlY?=
 =?gb2312?B?YjJlKzJJRTJYcHdid0ptMDZTOVRpOXNXRG0xY3E0eUdZSldOb01ZV2gvMWIz?=
 =?gb2312?B?R1FycjZnaStLTlRVVCtReXJqd1NvMGI4Y0VWcG4ybDh3RnR3NG1yY1IrWENZ?=
 =?gb2312?B?SG54YWpJaFFMNlo5Z1ZlMUg1d2tsb3hJTVpIVllCbWNDaHhTRlNVUmdxNE1Q?=
 =?gb2312?B?QzBjTmQwS09TR3B2WER4RS9DREtKNVhEa1J3MjFkMjB3RjMvZmExamxCSE84?=
 =?gb2312?B?cnBHREo0Z0MrU1lWdjJ3amREUkJmQ2dBWHpURnhwT2Z3Q2QxN1hLNEtVM3g3?=
 =?gb2312?B?WGlTY2VCYnJRZysyb2R6SDlDRTBmZ0E0N1NCcHpIWkJWa3orOCtXQlpsUlN5?=
 =?gb2312?B?TXZWckRhRWF4WkhzYlZzQWNjWWxCVkhETVdkVVZYYU5TUXgwdHRlVXFjODVz?=
 =?gb2312?B?WWttc2x0TlhjalpyQlFRS1R3cTVyemxIekZFUXcwVjkwdjIrQzRLcEVxZHFr?=
 =?gb2312?B?RGJWYjloaUNUZXBQS2VPcGR6OEZFMFhIakZ4cG00YnowcWMwdE11aGpJSlZQ?=
 =?gb2312?Q?13/r9i0oglKCOfP1ib?=
Content-Type: text/plain; charset="gb2312"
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ff83964-0d37-49f4-3278-08df4f86ea70
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 08:41:38.6504
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: AjMB4uFmk9hJwV4GjeynTbWOPG3AmGxadeG1mZPXWvwtfnoDpTWY4zzGJlzR+V3K1mxoN8B067cVDYKnAtadew==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR06MB7082

SGVsbG8gTHVjYSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBz
dWdnZXN0aW9ucy4NCg0KPiAtLS0tLdPKvP7Urbz+LS0tLS0NCj4gt6K8/sjLOiBMdWNhIENlcmVz
b2xpIDxsdWNhLmNlcmVzb2xpQGJvb3RsaW4uY29tPg0KPiC3osvNyrG85DogMjAyNsTqMTLUwjHI
1SAxNjoyOQ0KPiDK1bz+yMs6IEx1byBMaXUgPEx1by5MaXVAY2l4dGVjaC5jb20+OyBMdWNhIENl
cmVzb2xpDQo+IDxsdWNhLmNlcmVzb2xpQGJvb3RsaW4uY29tPg0KPiCzrcvNOiBNYWFydGVuIExh
bmtob3JzdCA8bWFhcnRlbi5sYW5raG9yc3RAbGludXguaW50ZWwuY29tPjsgTWF4aW1lDQo+IFJp
cGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsgVGhvbWFzIFppbW1lcm1hbm4NCj4gPHR6aW1tZXJt
YW5uQHN1c2UuZGU+OyBMaXZpdSBEdWRhdSA8bGl2aXUuZHVkYXVAYXJtLmNvbT47IFJ1c3NlbGwg
S2luZw0KPiA8bGludXhAYXJtbGludXgub3JnLnVrPjsgZHJpLWRldmVsQGxpc3RzLmZyZWVkZXNr
dG9wLm9yZzsgQXlhbiBIYWxkZXINCj4gPEF5YW4uSGFsZGVyQGFybS5jb20+OyBBbmRyemVqIEhh
amRhIDxhbmRyemVqLmhhamRhQGludGVsLmNvbT47IE5laWwNCj4gQXJtc3Ryb25nIDxuZWlsLmFy
bXN0cm9uZ0BsaW5hcm8ub3JnPjsgUm9iZXJ0IEZvc3MgPHJmb3NzQGtlcm5lbC5vcmc+Ow0KPiBM
YXVyZW50IFBpbmNoYXJ0IDxsYXVyZW50LnBpbmNoYXJ0QGlkZWFzb25ib2FyZC5jb20+OyBKb25h
cyBLYXJsbWFuDQo+IDxqb25hc0Brd2lib28uc2U+OyBKZXJuZWogU2tyYWJlYyA8amVybmVqLnNr
cmFiZWNAZ21haWwuY29tPjsgS29yeQ0KPiBNYWluY2VudCA8a29yeS5tYWluY2VudEBib290bGlu
LmNvbT47IERhdmlkIEFpcmxpZSA8YWlybGllZEBnbWFpbC5jb20+Ow0KPiBTaW1vbmEgVmV0dGVy
IDxzaW1vbmFAZmZ3bGwuY2g+OyBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwub3JnOw0KPiBjaXgt
a2VybmVsLXVwc3RyZWFtIDxjaXgta2VybmVsLXVwc3RyZWFtQGNpeHRlY2guY29tPjsgV3V5aSBT
aGVuICjJ8s7k0uUpDQo+IDx3dXlpLnNoZW5AY2l4dGVjaC5jb20+DQo+INb3zOI6IFJlOiC72Li0
OiBbUEFUQ0ggdjUgMS8yXSBkcm0va29tZWRhOiBVc2UgdGhlIGJyaWRnZSBjb25uZWN0b3INCj4g
DQo+IEVYVEVSTkFMIEVNQUlMDQo+IA0KPiBIZWxsbyBMdW8sDQo+IA0KPiBPbiBUdWUgRGVjIDEs
IDIwMjYgYXQgMzoxMiBBTSBDRVQsIEx1byBMaXUgd3JvdGU6DQo+IA0KPiA+PiA+IEJyaWRnZXMg
Zm9sbG93aW5nIHRoZSBuZXcgRFJNIGJyaWRnZSBtb2RlbCBubyBsb25nZXIgY3JlYXRlIGENCj4g
Pj4gPiBjb25uZWN0b3INCj4gPj4gPiB0aGVtc2VsdmVzOiB0aGUgZGlzcGxheSBkcml2ZXIgaGFz
IHRvIGF0dGFjaCB0aGVtIHdpdGgNCj4gPj4gPiBEUk1fQlJJREdFX0FUVEFDSF9OT19DT05ORUNU
T1IgYW5kIGNyZWF0ZSBvbmUgY29ubmVjdG9yIGZvcg0KPiB0aGUNCj4gPj4gd2hvbGUNCj4gPj4g
PiBjaGFpbiB3aXRoIGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoKS4NCj4gPj4gPg0KPiA+PiA+
IENvbnZlcnQga29tZWRhIHRvIHRoYXQgbW9kZWwsIHNvIGl0IGtlZXBzIHdvcmtpbmcgd2l0aCBi
cmlkZ2VzIHRoYXQNCj4gPj4gPiBoYXZlIG1vdmVkIHRvIHRoZSBuZXcgb25lLiBUaGUgYnJpZGdl
cyBrb21lZGEgYmluZHMgdG8gaW4gbWFpbmxpbmUNCj4gPj4gPiBzdXBwb3J0IGNvbm5lY3Rvci1s
ZXNzIGF0dGFjaCwgc28gYm9hcmRzIHVzaW5nIHRoZW0gYXJlIHVuYWZmZWN0ZWQuDQo+ID4+DQo+
ID4+IFlvdSBzYXkgYWxsIHRob3NlIGJyaWRnZXMgc3VwcG9ydCBjb25uZWN0b3ItbGVzcyBhdHRh
Y2guIEJ1dCBJIG9ubHkNCj4gPj4gZm91bmQgb25lIHN1Y2ggYnJpZGdlIGJvdW5kIGluIG1haW5s
aW5lIGR0cyBmaWxlcywgdGhhdCdzIHRoZQ0KPiA+PiB0ZGE5OTh4LCBhbmQgdjQgcGF0Y2ggNCAo
d2hpY2ggeW91IGFyZSBjb3JyZWN0bHkgc2VuZGluZyBzZXBhcmF0ZWx5DQo+ID4+IG5vdykgaXMg
InRkYTk5OHg6IGZpeCBEUk1fQlJJREdFX0FUVEFDSF9OT19DT05ORUNUT1Igc3VwcG9ydCIuIFNv
DQo+ID4+IGRvZXMgdGhpcyBwYXRjaCBkZXBlbmQgb24gdGhlIHRkYTk5OHggZml4IHBhdGNoPw0K
PiA+Pg0KPiA+DQo+ID4ga29tZWRhIGlzIHRoZSBEUFUsIHRoZSB1cHN0cmVhbSBlbmQgb2YgdGhl
IGRpc3BsYXkgY2hhaW47IG91ciBEUA0KPiA+IGNvbnRyb2xsZXIsIHdoaWNoIGlzIGJlaW5nIHVw
c3RyZWFtZWQgb24gdGhlIG5ldyBEUk0gYnJpZGdlIG1vZGVsLCBhbmQNCj4gPiB0aGUgdGRhOTk4
eCBIRE1JIHRyYW5zbWl0dGVyIGFyZSBib3RoIGRvd25zdHJlYW0gb2YgaXQuIGtvbWVkYQ0KPiA+
IHRoZXJlZm9yZSBoYXMgdG8gYmUgY29udmVydGVkIGZpcnN0LCBhbmQgdGhhdCBpcyB3aGF0IHRo
aXMgc2VyaWVzIGRvZXMuDQo+ID4NCj4gPiBZb3UgYXJlIHJpZ2h0IHRoYXQgdGhlIE1vcmVsbG8g
U0RQIGJvYXJkIGFsc28gbmVlZHMgdGhlIHRkYTk5OHggZml4Lg0KPiA+IFRoYXQgZml4IGlzIGlu
ZGVwZW5kZW50IG9mIHRoaXMgY29udmVyc2lvbjsgSSB3aWxsIHBvc3QgaXQgYXMgYSBzZXBhcmF0
ZSB0ZGE5OTh4DQo+IHBhdGNoLg0KPiANCj4gTm90IHN1cmUgSSdtIGNvbnZpbmNlZCwgYnV0IGFz
IHlvdSBhcmUgc2VuZGluZyB0aGUgZml4IHNlcGFyYXRlbHkgaXQgc2hvdWxkIGxhbmQNCj4gZWFy
bGllciAodGhyb3VnaCBkcm0tbWlzYy1maXhlcyksIHNvIG5vIHByb2JsZW0uDQo+IA0KPiA+PiA+
IFNlbGVjdCBEUk1fQlJJREdFX0NPTk5FQ1RPUiBmb3IgZHJtX2JyaWRnZV9jb25uZWN0b3JfaW5p
dCgpIGFuZA0KPiA+PiA+IERSTV9ESVNQTEFZX0hFTFBFUiwgYXMgdGhlIGJyaWRnZSBjb25uZWN0
b3IgaXMgb25seSB2aXNpYmxlIHdoZW4NCj4gPj4gPiB0aGUgZGlzcGxheSBoZWxwZXIgaXMgZW5h
YmxlZC4NCj4gPj4gPg0KPiA+PiA+IFNpZ25lZC1vZmYtYnk6IEx1byBMaXUgPEx1by5MaXVAY2l4
dGVjaC5jb20+DQo+ID4+DQo+ID4+IC4uLg0KPiANCj4gPj4gPiArICAgICBpZiAoZXJyKSB7DQo+
ID4+ID4gICAgICAgICAgICAgICBkcm1fZXJyKGRybSwgImJyaWRnZV9hdHRhY2goKSBmYWlsZWQg
Zm9yIHBpcGU6ICVzXG4iLA0KPiA+PiA+ICAgICAgICAgICAgICAgICAgICAgICBvZl9ub2RlX2Z1
bGxfbmFtZShwaXBlLT5vZl9ub2RlKSk7DQo+ID4+ID4gKyAgICAgICAgICAgICByZXR1cm4gZXJy
Ow0KPiA+PiA+ICsgICAgIH0NCj4gPj4NCj4gPj4gUGxlYXNlIGFkZCBhIHBhdGNoIHRvIHN3aXRj
aCB0byBkZXZfZXJyX3Byb2JlKCkgYmVmb3JlIHRoaXMgb25lLCBpbg0KPiA+PiB0aGUgc2FtZSBz
ZXJpZXMuIEFzIEkgc2VlIHRoaXMgZnVuY3Rpb24gaXMgb25seSBjYWxsZWQgYnkgdGhlIHByb2Jl
DQo+ID4+IGZ1bmN0aW9uLCB0aHJvdWdoIGEgZmFpcmx5IGxvbmcgY2FsbCBjaGFpbi4NCj4gPj4N
Cj4gPj4gPiArICAgICAgIGNvbm5lY3RvciA9IGRybV9icmlkZ2VfY29ubmVjdG9yX2luaXQoZHJt
LCBlbmNvZGVyKTsNCj4gPj4gPiArICAgICAgIGlmIChJU19FUlIoY29ubmVjdG9yKSkgew0KPiA+
PiA+ICsgICAgICAgICAgICAgICBkcm1fZXJyKGRybSwgImJyaWRnZSBjb25uZWN0b3IgaW5pdCBm
YWlsZWQgZm9yDQo+IHBpcGU6ICVzXG4iLA0KPiA+PiA+ICsgICAgICAgICAgICAgICAgICAgICAg
IG9mX25vZGVfZnVsbF9uYW1lKHBpcGUtPm9mX25vZGUpKTsNCj4gPj4gPiArICAgICAgICAgICAg
ICAgcmV0dXJuIFBUUl9FUlIoY29ubmVjdG9yKTsNCj4gPj4gPiArICAgICAgIH0NCj4gPj4NCj4g
Pj4gSGVyZSB0b28sIHVzZSBkZXZfZXJyX3Byb2JlKCkuDQo+ID4+DQo+ID4+IE90aGVyd2lzZSBs
b29rcyBnb29kLg0KPiA+DQo+ID4NCj4gPiBUaGFua3MgYSBsb3QgZm9yIHRoZSByZXZpZXcuIFRo
YXQgaXMgYSB2ZXJ5IGdvb2Qgc3VnZ2VzdGlvbi4NCj4gPg0KPiA+IFNpbmNlIHRoaXMgc2VyaWVz
IGlzIGFib3V0IHRoZSBjb252ZXJzaW9uIHRvIHRoZSBuZXcgRFJNIGJyaWRnZSBtb2RlbCwNCj4g
PiBhbmQgdG8ga2VlcCB0aGUgY29udmVyc2lvbiBwYXRjaCBhbGlnbmVkIHdpdGggdGhlIHZlcnNp
b25zIGFscmVhZHkNCj4gPiByZXZpZXdlZCwgd291bGQgaXQgYmUgYmV0dGVyIHRvIGFkZCB0aGUg
ZGV2X2Vycl9wcm9iZSgpIGNvbnZlcnNpb24gYXMNCj4gPiBhIHNlcGFyYXRlIHBhdGNoIGF0IHRo
ZSBlbmQgb2YgdGhlIHNlcmllcyBpbnN0ZWFkIG9mIGJlZm9yZSBpdD8gSSB3aWxsDQo+ID4gb2Yg
Y291cnNlIHVzZSBkZXZfZXJyX3Byb2JlKCkgaW4gdGhlIG5ldyBlcnJvciBwYXRocyB0aGlzIHNl
cmllcyBhZGRzLg0KPiANCj4gV2hhdCB5b3UgcHJvcG9zZSB3b3VsZCBwb3NzaWJseSBtYWtlIHNl
bnNlIGZvciBhIHZlcnkgY29tcGxleCBwYXRjaCwgd2hlcmUNCj4gdGhlIGltcHJvdmVtZW50cyB5
b3UncmUgYXNrZWQgdG8gZG8gd291bGQgY2hhbmdlIGl0IHNpZ25pZmljYW50bHkgYW5kIHNvDQo+
IHJlcXVpcmUgYSBsb3Qgb2YgdGltZSB0byByZXZpZXdlIGFnYWluLg0KPiANCj4gQnV0IHRoaXMg
aXMgYSBzaW1wbGUgcGF0Y2gsIGl0IHdvbid0IHRha2UgbG9uZyB0byByZXZpZXcsIGVzcGVjaWFs
bHkgaWYgeW91IHNlbmQgaXQgaW4NCj4gYSBmZXcgZGF5cyBzbyByZXZpZXdlcnMgc3RpbGwgaGF2
ZSBpdCBpbiBtaW5kLg0KPiANCj4gU28sIHBsZWFzZSwgbGV0J3Mgbm90IGFkZCBjb2RlIHRoYXQg
aXMga25vd24gdG8gbm90IGZvbGxvdyB0aGUgYmVzdCBndWlkZWxpbmVzIHdpdGgNCj4gdGhlIGNv
bW1pdHRtZW50IHRvIGZpeCBpdCBsYXRlci4gSnVzdCBzZW5kIGEgbmV3IGl0ZXJhdGlvbiB3aXRo
IGFuIGluaXRpYWwgcGF0Y2ggdG8NCj4gc3dpdGNoIHRoZSBleGlzdGluZyBkcm1fZXJyIHRvIGRl
dl9lcnJfcHJvYmUsIGFuZCB0aGVuIGVkaXQgdGhpcyBwYXRjaCB0byB1c2UNCj4gZGV2X2Vycl9w
cm92ZSBpbiB0aGUgZmlyc3QgcGxhY2UuIEknbGwgYmUgZ2xhZCB0byBhZGQgbXkgUi1ieSB0byBz
dWNoIGEgc2VyaWVzLg0KPiANCg0KDQpUaGFua3MsIHRoYXQgbWFrZXMgc2Vuc2UuIEknbGwgcmV3
b3JrIHRoZSBzZXJpZXMgc28gdGhhdCB0aGUgZmlyc3QgcGF0Y2gNCmNvbnZlcnRzIHRoZSBleGlz
dGluZyBlcnJvciBtZXNzYWdlcyB0byBkZXZfZXJyX3Byb2JlKCksIGFuZCB0aGlzIHBhdGNoDQp1
c2VzIGRldl9lcnJfcHJvYmUoKSBmcm9tIHRoZSBzdGFydCBpbiB0aGUgbmV3IGVycm9yIHBhdGhz
Lg0KDQoNCj4gTHVjYQ0KPiANCj4gLS0NCj4gTHVjYSBDZXJlc29saSwgQm9vdGxpbg0KPiBFbWJl
ZGRlZCBMaW51eCBhbmQgS2VybmVsIGVuZ2luZWVyaW5nDQo+IGh0dHBzOi8vYm9vdGxpbi5jb20N
Cg==
