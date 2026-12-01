Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796093256;
	b=Fq63ZPQ3bGKXzeuGxLb46R/rP/7bha9UwuWMkyUbD0B6hr4Xs6u/FWTVwpo7bF/TvvWG
	 vPyVpeoyMVOpesVCPw1DxFbedLHzgOHML/SnrFl2ZGgtR4V9WPzS8mmj6K5iaLTujHVkF
	 A/uvODX/AKYFe5Bp82Zf2v2rDB1f/e5emA/wHqtY//N4R/AWrHSOw5vKLttB/bfVsIs94
	 SCGMwg8DD35joNzOYxVM2wAP2HjwSnh5yO2eKBlN7plet4cYL2wvkTQqZvUgAjX5UXEeh
	 /qpxaPbfeBtLovS58OYghRoKwsxqCrpsQnaFPp0m1F1inR5GLRtgArxaQnFr+e2ISpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093256;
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
	bh=M7m9Q7pf5q5CD7JmA1nu+JlUywhwMKrAjmi6HP45ZDM=;
	b=0Ct7/ZnCb9akwqoE+CUG8ICFNhxeXWAQKDA76KHfXCv8+6P3V/3vVTSXan0x6zvXPLCo
	 D5NJXMiBXfciapSxrMizVFpeIo2oF0MjlR24I/wHAtxHgpaqg4NRi5uzVhBU/1kAVJB8e
	 74a1qdwZlwC0HACMlI1nx9ZguM6iKszCpyB5E8ToUqySz07exGzfn26Yiv5mSF0BSU5Fg
	 xizIKZb4nt+BJOk9/OXTghzRyveqzaEB2D6NXnevFGoV7eoNYX8Cw0xYocVO6zcVOWpXh
	 Mz5yY30QGFQaj3ZAF5TDn7DU5elqdVeUDzsN2VyYVON+vNQc5jtciN6gFVjv2RI61Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cixtech.com;
	spf=pass smtp.mailfrom=cixtech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.127.72
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazon11023072.outbound.protection.outlook.com [52.101.127.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D705A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 02:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D705A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cixtech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cixtech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SH8DZ8kKma6OnwoPEeHsZmJWA7Pv6WYk5vwUK4jy8t6bC6QzHYnew274i19IFOUaIVCaw75VEc1QyDmBOfSC/SNy5zp9X5DMgn3zofotOJKMK/TELc65ibGBmvBkS2Xs6pMFcyRPptd8H3CQ0OgNNdGvXL5mqAdp9KE00eHRGiEAX0Pq574ypnDgY4SkZ7eUe8Le9vNlqwqol8RG4Pc3KO5ARLNkJ3Z0jmPqKm3waW51NqgWBLq10bJFgUb1ZwbU70Qbhaf1YTgs8V4GlfjEZUdqsacUV2mRSZTQhsfT5c7gdiiRO8El3K9BjyuqxxzzAMPZf/iUZdSgcRBCd8Ca1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M7m9Q7pf5q5CD7JmA1nu+JlUywhwMKrAjmi6HP45ZDM=;
 b=Gu9gWASJFi9kyI7zM8qjpPrw2E2KORVYg+0u8rHyvqURmdOkoG74Z9BtLq9+OG/NFhZGjRjaxvpMY8dxrtwM99vk4lhkBuvyTc6skyRh9ZGIYca5gKm9ZTW39+m9BvI3wp+cZFaBBROhHk38V6mG+PKzpFoHGGP/YoF4/IKeuiM+1Ha1LnS06PMp9tlsRCSj6eObUJkuKcP8NFAHvIMjj8a4T7NRc7da0+aLj6+LtdLR9mAGHQ10AVmMY5A2f+f1CH6FuJCInZ778yHokte9LVqFnQA0wH1SqeEWiSktcE6XrWEKCJdO7iCNERNNQrZFV9zg8+jvlrMRckN9Kfl3oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=cixtech.com; dmarc=pass action=none header.from=cixtech.com;
 dkim=pass header.d=cixtech.com; arc=none
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com (2603:1096:990:63::5) by
 KL1PR06MB6425.apcprd06.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 02:47:28 +0000
Received: from JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a]) by JH0SPRMB0074.apcprd06.prod.outlook.com
 ([fe80::d5a:16db:d97c:df7a%5]) with mapi id 15.21.0688.001; Tue, 1 Dec 2026
 02:47:28 +0000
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
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjQgMy80XSBkcm0va29tZWRhOiBGcmVlIHRoZSBJ?=
 =?utf-8?Q?RQ_before_clearing_dev=5Fprivate?=
Thread-Topic: [PATCH v4 3/4] drm/komeda: Free the IRQ before clearing
 dev_private
Thread-Index: AQHdgHY/ZqEF8kj6aEmv3I0V74rbEbdG4mAAgACYi4A=
Date: Tue, 1 Dec 2026 02:47:28 +0000
Message-ID:
 <JH0SPRMB00748FC07EB621FF059BC87FF54D2@JH0SPRMB0074.apcprd06.prod.outlook.com>
References: <20261130025520.766762-1-Luo.Liu@cixtech.com>
 <20261130025520.766762-3-Luo.Liu@cixtech.com>
 <DN8Q8ZKMYOXM.HQ5VXL2J3EZ@bootlin.com>
In-Reply-To: <DN8Q8ZKMYOXM.HQ5VXL2J3EZ@bootlin.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cixtech.com;
x-ms-traffictypediagnostic: JH0SPRMB0074:EE_|KL1PR06MB6425:EE_
x-ms-publictraffictype: Email
client-request-id: 17b27884-40ea-4b0f-8825-09d80add4625
request-id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
x-ms-office365-filtering-correlation-id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|42112799006|23010399003|366016|38070700021|10067099003|56012099006|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261102123227099003|261009223027099003|261009223327099003|261009220027099003|261009221227099003|261009221727099003|22082099003|18002099003|4143699003;
x-microsoft-antispam-message-info:
 MLwuCNU9MQf2h4P7YZpiGc2iLiPQR9EfdkIle1DmuIYsGZz2jO5w7S0Spl+/ONoONNq9sOJrRm+tQAM85lvxRFdEIrCPdH44cZNRyXGBUDtkgODu2QVPiZJiQ63ap2Nl6dgDpIzkFXNNWFt1mZ0HxeUzpe1Qb+W+0Uj0a4hF4cJQ/mwhG44faQOJh6ZTotMffnMhA25cK4nFBeTamRxvzJ5kkDdVeYS1efdRd0TIxC7Tb+OEReu1UfUupC+KXeEX76ZQdqDv+UiVVXz6U7n42NtRQai0riE3qSp9GyvJzKEJ4rOuAxzBOsPK4WcIZFbacYdK+TIFTwSMYi+O1iD2BoVm/TEDPnPGrHxPWYfdL9dddGQkQPEePbFg2snoIzsXwYXfNG7yxKdFF5Eokp/22wG2X6lAbPno1QCRdk1VrOiFPLkgAplgveQeFhm7V/LC7/Fq/M9ZNqhEKF8rGW6o2lSmtFUdmHBDdOEEQw8S7pp7VeoVsHlEq0gd35RQ7l19aLnYRz1quGDfGWDnUbzn3QVsV2dOPWDaAMtiLhZJzUaCsKy11xJGFarw30eno4xGn0AS80qg5lTHGF49JF84uJhHAeN3l7IK0fdZCMkBbYxCR6FVJaLst2zmgn9Xm6DO0Xq3ajMWZbOL2PApERlHV1uI7blzksh3UFzRk1OpoHQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(42112799006)(23010399003)(366016)(38070700021)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261102123227099003)(261009223027099003)(261009223327099003)(261009220027099003)(261009221227099003)(261009221727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?U0lTRTFNbmI3OHZWVDF3bCtmSWVaTHgzZ2RCRmc0Z2laMzBnSWw1eWlscXFx?=
 =?utf-8?B?R3BPbWNVSkNpVGg3SGVJTUkxV1VBTGxoVklrekJnekhxSWpnanU1WEk0ZS90?=
 =?utf-8?B?Q3ZFc3p0czlueDhVeTVwYlZaZS9pZWFxNnc5QW9lWUJKa2ptTlFsT3ZGSC9N?=
 =?utf-8?B?MXp1bEUrbUgvT0NQai9UajBLbEJTaEhnTmI4eHI4dktqK3RZZFlTTFFUdTdr?=
 =?utf-8?B?bmVKMWhOWmxRcUFXVGxaQnRZYkI4SDh4KzBwcDllNFc4YUFCN215UXJzRzJ0?=
 =?utf-8?B?M3ZXSGhSMExBbGlxRmI1akxxZEFQUVlvRURWcGc1OWpMcWMzT0hpN2xWRmFq?=
 =?utf-8?B?UTN2eTQ3MEc2WCszQzkzalk1ZlhjTEtRbzdKZytWUWNXQWhZWXZYWUVYQjBS?=
 =?utf-8?B?N24zcENoMWgxTkZrcGFlV1U1MGpzNWtwd281YmI1SGVFb0s4M3MxeFgxaTFx?=
 =?utf-8?B?RmppV1RRTTI5Z21wbEUrbWZxZ3BIVTlZL25yVlhrc0U3ckl4eDc5cllqNCtr?=
 =?utf-8?B?YlBMdUZLM2ZCOGJkekhKSFZJZWpaWUZ0YWhBS2ltYVBYWWZxOFljb2I3TElD?=
 =?utf-8?B?THowRWY1ODZ0cHg1UjlCTGtaZ25XT25FTmxUTWxvVHdxNTA5L2MvS0JkclZN?=
 =?utf-8?B?MmVHL3oyUnVLbllxQm9HS21GZkYwbG9BQndpRzY0ZjJhdUZKb1hCYmdHdGtR?=
 =?utf-8?B?WnVHZ2Mxd3ZadlpWSHF1V2tkOGI4ZU1CenBWbzU4bW04WmV0c3d6Z2kxRURx?=
 =?utf-8?B?MTdmaitaOFQ2NHc4cmEwM1owYnFoaUg5TU1mY0VpQU1HYlo0L3lObnJRUER6?=
 =?utf-8?B?UExzMDlZS0VPRnVaOVdaTVRPN2FoWXVlMWJWdE8vVStLaFZsbzd1b2Rka1Bt?=
 =?utf-8?B?STJGUnRaVEE4bGVVcUl4SllaeStWcGJMdVpOTWVtMzB3RUhNS2h4bHp0MHBE?=
 =?utf-8?B?UnhhQXR1ZmtkZWVyc2YvSHQ5RDVxK3JTdU92QWVreVVtNThmVmRVMEpLa0tE?=
 =?utf-8?B?L0pyZUdkSW4zeWFzdmc3ZFVnTDNPNnRxd2pvQ0dFZkNqbitaYnBPVWNXelZs?=
 =?utf-8?B?VUhQUTVkSnJzVlhDTWVrc1J1TGZ1UWxUaDZRanY5Qng3M0crcVRXSDNXeStJ?=
 =?utf-8?B?b0ROYWtKS1VDVWRVNEk0VW1BaEptci9sQ0N5ZC9VdHZmRUpPYW5WSEFKK3NT?=
 =?utf-8?B?bDFJUUtudWhVWm5icmRZakxKQVRpQlNTcVFSU2luVTR0K1lEZVMvRkE5ZXkw?=
 =?utf-8?B?Y0Y1RndyVHJFTnRQU1dXUlFqMktpWjVWQTl5S2ZkQlVwMVZEd1Q1WkxPYlFh?=
 =?utf-8?B?Ni9Uby8xZUxIRStMeEw0Tnh5UHhuTnZRL2RRaWZUU2xmclBOcUp4VkZJL0FE?=
 =?utf-8?B?MjdLT2FuTmhpazFPcG5rVFRFTENTQ1REZ1paZVEzODdwd0FrSTNMdGRNczJI?=
 =?utf-8?B?V2FqLy8yN1A1bFZocG5iNDBnUm5aanpTWDNTb01TU3pQYWU1bVZodWZxeHV2?=
 =?utf-8?B?ZGtPdzVBOUFTbTlSZGwrN0ZFbWpoV3ZIWHVwalpRbWV4RXBENG91Wk1SL2Zh?=
 =?utf-8?B?cUJRNDh3RW1kNG1aSGdDNEVrcHIwOTk2MjRZUnIrb0RhQmtKbjVkc05iZFJH?=
 =?utf-8?B?UlQxdnFBN0ZFNStTOFFJcUtUbWlTeTNIbktFMWRveHRRdTBPWGszYUtLZ3NC?=
 =?utf-8?B?blRDL0h3TWVYbkRFa1Z0U3ZIOWREbU9FQ1krV1U3SjZKL0JsMElERnJ3eFhn?=
 =?utf-8?B?cEI2Q2N0WEZ4OTVRUEgrL0l5dmFmdzROc21ldFVPaFVBS3VQYjlmbDVEa093?=
 =?utf-8?B?WXdkOFE1emEwT01CdDlTd3J2azdVdzdqVkJMVEc2UzZqLzd1cThONE1rVVJK?=
 =?utf-8?B?WDZyZmJkN3U5UjJvVzJQTmRDNFFUUUUxTzg2dlovS0dMdmtJS2hmOWRzc0hG?=
 =?utf-8?B?eS9HUUY5b3hpbjIreVZmT214dVoxM0FmeWd0YWN6Um9zOEhML0NXR1ZtaGxi?=
 =?utf-8?B?YWx3UDVwbVEvclJIckxlTXE4NEFrRFpHbmd3NlV2R1dmdjlnRmVvSDROS2xv?=
 =?utf-8?B?dllleVRFVjRaMVVuVTZHd092TEJ4d1pFblVFb0FDNVBSKzZxU3EvN05WSStm?=
 =?utf-8?B?TUg4d0cwL2Z4RVpuOVQ3K0ttMFZNUmtqZE9iQlBKRU1US285U2dBcWhqbmZH?=
 =?utf-8?B?MnZnRnRPb2FHaE1Vc2U4ZkhMQjBzS2RNYmlGcHFLT2gzSGZ1ZVZ1c2U3YlFE?=
 =?utf-8?B?YzlOdDlaUFM5SVNMS1lhbW1WY3dmS0N3bTE5Zm5ITWFxUnU3WC9HdzZjeGVX?=
 =?utf-8?Q?t40wdOygOJOd68brC5?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 9d524d35-2ff8-4e60-bfeb-08df4f55704f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 02:47:28.3935
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 0409f77a-e53d-4d23-943e-ccade7cb4811
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9Q/B7LsTr3gqA2ZAU4Tbe0PxJiUPCQsO4q3IJYl+Zuo54HQQz1xDivd4W68Rx/L4dEKO1pACXuenhTZS4jsZkQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR06MB6425

SGVsbG8gTHVjYSwNCg0KCVRoYW5rIHlvdSB2ZXJ5IG11Y2ggZm9yIHlvdXIgcmV2aWV3IGFuZCBz
dWdnZXN0aW9ucw0KDQo+IC0tLS0t6YKu5Lu25Y6f5Lu2LS0tLS0NCj4g5Y+R5Lu25Lq6OiBMdWNh
IENlcmVzb2xpIDxsdWNhLmNlcmVzb2xpQGJvb3RsaW4uY29tPg0KPiDlj5HpgIHml7bpl7Q6IDIw
MjblubQxMuaciDHml6UgMTozOQ0KPiDmlLbku7bkuro6IEx1byBMaXUgPEx1by5MaXVAY2l4dGVj
aC5jb20+OyBNYWFydGVuIExhbmtob3JzdA0KPiA8bWFhcnRlbi5sYW5raG9yc3RAbGludXguaW50
ZWwuY29tPjsgTWF4aW1lIFJpcGFyZCA8bXJpcGFyZEBrZXJuZWwub3JnPjsNCj4gVGhvbWFzIFpp
bW1lcm1hbm4gPHR6aW1tZXJtYW5uQHN1c2UuZGU+OyBMaXZpdSBEdWRhdQ0KPiA8bGl2aXUuZHVk
YXVAYXJtLmNvbT47IFJ1c3NlbGwgS2luZyA8bGludXhAYXJtbGludXgub3JnLnVrPjsNCj4gZHJp
LWRldmVsQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiDmioTpgIE6IEF5YW4gSGFsZGVyIDxBeWFu
LkhhbGRlckBhcm0uY29tPjsgQW5kcnplaiBIYWpkYQ0KPiA8YW5kcnplai5oYWpkYUBpbnRlbC5j
b20+OyBOZWlsIEFybXN0cm9uZyA8bmVpbC5hcm1zdHJvbmdAbGluYXJvLm9yZz47DQo+IFJvYmVy
dCBGb3NzIDxyZm9zc0BrZXJuZWwub3JnPjsgTGF1cmVudCBQaW5jaGFydA0KPiA8bGF1cmVudC5w
aW5jaGFydEBpZGVhc29uYm9hcmQuY29tPjsgSm9uYXMgS2FybG1hbiA8am9uYXNAa3dpYm9vLnNl
PjsNCj4gSmVybmVqIFNrcmFiZWMgPGplcm5lai5za3JhYmVjQGdtYWlsLmNvbT47IEtvcnkgTWFp
bmNlbnQNCj4gPGtvcnkubWFpbmNlbnRAYm9vdGxpbi5jb20+OyBMdWNhIENlcmVzb2xpIDxsdWNh
LmNlcmVzb2xpQGJvb3RsaW4uY29tPjsNCj4gRGF2aWQgQWlybGllIDxhaXJsaWVkQGdtYWlsLmNv
bT47IFNpbW9uYSBWZXR0ZXIgPHNpbW9uYUBmZndsbC5jaD47DQo+IGxpbnV4LWtlcm5lbEB2Z2Vy
Lmtlcm5lbC5vcmc7IGNpeC1rZXJuZWwtdXBzdHJlYW0NCj4gPGNpeC1rZXJuZWwtdXBzdHJlYW1A
Y2l4dGVjaC5jb20+OyBXdXlpIFNoZW4gKOayiOatpuS5iSkNCj4gPFd1eWkuU2hlbkBjaXh0ZWNo
LmNvbT4NCj4g5Li76aKYOiBSZTogW1BBVENIIHY0IDMvNF0gZHJtL2tvbWVkYTogRnJlZSB0aGUg
SVJRIGJlZm9yZSBjbGVhcmluZyBkZXZfcHJpdmF0ZQ0KPiANCj4gW1NvbWUgcGVvcGxlIHdobyBy
ZWNlaXZlZCB0aGlzIG1lc3NhZ2UgZG9uJ3Qgb2Z0ZW4gZ2V0IGVtYWlsIGZyb20NCj4gbHVjYS5j
ZXJlc29saUBib290bGluLmNvbS4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0DQo+IGh0
dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQo+IA0KPiBFWFRF
Uk5BTCBFTUFJTA0KPiANCj4gT24gTW9uIE5vdiAzMCwgMjAyNiBhdCAzOjU1IEFNIENFVCwgTHVv
IExpdSB3cm90ZToNCj4gPiBUaGUgaW50ZXJydXB0IGlzIHJlcXVlc3RlZCB3aXRoIGRldm1fcmVx
dWVzdF9pcnEoKSwgc28gaXQgcmVtYWlucw0KPiA+IHJlZ2lzdGVyZWQgdW50aWwgdGhlIGRldmlj
ZSBpcyByZW1vdmVkIGFuZCBpdHMgZGV2cmVzIHJlc291cmNlcyBhcmUNCj4gPiByZWxlYXNlZC4g
a29tZWRhX2ttc19kZXRhY2goKSwgYW5kIHRoZSBrb21lZGFfa21zX2F0dGFjaCgpIGVycm9yIHBh
dGgNCj4gPiB0YWtlbiB3aGVuIGRybV9kZXZfcmVnaXN0ZXIoKSBmYWlscywgY2xlYXIgZHJtLT5k
ZXZfcHJpdmF0ZSBiZWZvcmUNCj4gPiB0aGF0LCB3aGlsZSBrb21lZGFfa21zX2lycV9oYW5kbGVy
KCkgc3RpbGwgcmVhZHMgbWRldiBmcm9tIGl0LiBUaGUNCj4gPiBpbnRlcnJ1cHQgbGluZSBpcyBz
aGFyZWQsIHNvIGFub3RoZXIgZGV2aWNlIGNhbiByYWlzZSBpdCBpbiB0aGF0DQo+ID4gd2luZG93
IGFuZCBtYWtlIHRoZSBoYW5kbGVyIGRlcmVmZXJlbmNlIGEgTlVMTCBwb2ludGVyLg0KPiA+DQo+
ID4gRnJlZSB0aGUgaW50ZXJydXB0IGV4cGxpY2l0bHkgd2l0aCBkZXZtX2ZyZWVfaXJxKCkgYmVm
b3JlIGRyb3BwaW5nDQo+ID4gZHJtLT5kZXZfcHJpdmF0ZS4gZnJlZV9pcnEoKSByZW1vdmVzIHRo
ZSBhY3Rpb24gYW5kIHN5bmNocm9uaXplcyB3aXRoDQo+ID4gYW55IGhhbmRsZXIgaW4gZmxpZ2h0
LCBzbyB0aGUgaGFuZGxlciBjYW5ub3QgcnVuIGFmdGVyd2FyZHMuDQo+ID4NCj4gPiBGaXhlczog
MmNmYjE5ODFkZDBkICgiZHJtL2tvbWVkYTogTWFrZSBLb21lZGEgaW50ZXJydXB0cyBzaGFyZWFi
bGUiKQ0KPiA+IFNpZ25lZC1vZmYtYnk6IEx1byBMaXUgPEx1by5MaXVAY2l4dGVjaC5jb20+DQo+
ID4gLS0tDQo+ID4gIGRyaXZlcnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRhX2tt
cy5jIHwgMyArKysNCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQ0KPiA+DQo+
ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRh
X2ttcy5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vYXJtL2Rpc3BsYXkva29tZWRhL2tvbWVkYV9r
bXMuYw0KPiA+IGluZGV4IDM3Mzg4ZDQ1YjMxZi4uNGZhYmUxYWJhMjVmIDEwMDY0NA0KPiA+IC0t
LSBhL2RyaXZlcnMvZ3B1L2RybS9hcm0vZGlzcGxheS9rb21lZGEva29tZWRhX2ttcy5jDQo+ID4g
KysrIGIvZHJpdmVycy9ncHUvZHJtL2FybS9kaXNwbGF5L2tvbWVkYS9rb21lZGFfa21zLmMNCj4g
PiBAQCAtMzM0LDYgKzMzNCw3IEBAIHN0cnVjdCBrb21lZGFfa21zX2RldiAqa29tZWRhX2ttc19h
dHRhY2goc3RydWN0DQo+ID4ga29tZWRhX2RldiAqbWRldikNCj4gPg0KPiA+ICBmcmVlX2ludGVy
cnVwdHM6DQo+ID4gICAgICAgZHJtX2ttc19oZWxwZXJfcG9sbF9maW5pKGRybSk7DQo+ID4gKyAg
ICAgZGV2bV9mcmVlX2lycShkcm0tPmRldiwgbWRldi0+aXJxLCBkcm0pOw0KPiA+ICBjbGVhbnVw
X3ByaXZhdGVfb2JqczoNCj4gPiAgICAgICBrb21lZGFfa21zX2NsZWFudXBfcHJpdmF0ZV9vYmpz
KG1kZXYpOw0KPiA+ICAgICAgIGRybS0+ZGV2X3ByaXZhdGUgPSBOVUxMOw0KPiA+IEBAIC0zNDgs
NiArMzQ5LDggQEAgdm9pZCBrb21lZGFfa21zX2RldGFjaChzdHJ1Y3Qga29tZWRhX2ttc19kZXYN
Cj4gKmttcykNCj4gPiAgICAgICBkcm1fZGV2X3VucmVnaXN0ZXIoZHJtKTsNCj4gPiAgICAgICBk
cm1fa21zX2hlbHBlcl9wb2xsX2ZpbmkoZHJtKTsNCj4gPiAgICAgICBkcm1fYXRvbWljX2hlbHBl
cl9zaHV0ZG93bihkcm0pOw0KPiA+ICsgICAgIC8qIFRoZSBoYW5kbGVyIGRlcmVmZXJlbmNlcyBk
cm0tPmRldl9wcml2YXRlLCB3aGljaCBpcyBhYm91dCB0byBnby4NCj4gKi8NCj4gPiArICAgICBk
ZXZtX2ZyZWVfaXJxKGRybS0+ZGV2LCBtZGV2LT5pcnEsIGRybSk7DQo+ID4gICAgICAga29tZWRh
X2ttc19jbGVhbnVwX3ByaXZhdGVfb2JqcyhtZGV2KTsNCj4gPiAgICAgICBkcm0tPmRldl9wcml2
YXRlID0gTlVMTDsNCj4gPiAgfQ0KPiANCj4gSSB1bmRlcnN0YW5kIHRoaXMgaXMgYSBzaW1wbGUg
YW5kIHF1aWNrIGZpeCwgc28gaXQncyBraW5kIG9mIE9LLg0KPiANCj4gSG93ZXZlciBkZXZfcHJp
dmF0ZSBpcyBkZXByZWNhdGVkIFswXS4gV291bGQgeW91IGNvbnNpZGVyIGltcHJvdmluZyB0aGUN
Cj4gZHJpdmVyIHRvIHVzZSB0aGUgcmVjb21tZW5kZWQgcHJhY3RpY2U/DQo+IA0KPiBbMF0NCj4g
aHR0cHM6Ly9lbGl4aXIuYm9vdGxpbi5jb20vbGludXgvdjcuNC1yYzIvc291cmNlL2luY2x1ZGUv
ZHJtL2RybV9kZXZpY2UuaCNMMTINCj4gNi1MMTM2DQoNCg0KSSB3aWxsIGFkZHJlc3MgdGhpcyBp
biBhIHNlcGFyYXRlIHNlcmllczogaXQgd2lsbCBtb3ZlIGtvbWVkYSBhd2F5DQpmcm9tIGRybS0+
ZGV2X3ByaXZhdGUsIGFuZCBpdCB3aWxsIGFsc28gY292ZXIgdGhlIGRldl9lcnJfcHJvYmUoKQ0K
cG9pbnRzIHlvdSByYWlzZWQgb24gcGF0Y2hlcyAxIGFuZCAyLiBJIHdvdWxkIGxpa2UgdG8ga2Vl
cCB0aGlzIHNlcmllcw0KdW5jaGFuZ2VkIGZvciBub3csIHNpbmNlIGl0IGlzIGEgc21hbGwgZml4
IHdpdGggYSBGaXhlczogdGFnIGFuZCBJDQp3b3VsZCBwcmVmZXIgdG8ga2VlcCBpdCBlYXN5IHRv
IGJhY2twb3J0Lg0KDQpCZXN0IHJlZ2FyZHMsDQpMdW8NCg0KPiANCj4gTHVjYQ0KPiANCj4gLS0N
Cj4gTHVjYSBDZXJlc29saSwgQm9vdGxpbg0KPiBFbWJlZGRlZCBMaW51eCBhbmQgS2VybmVsIGVu
Z2luZWVyaW5nDQo+IGh0dHBzOi8vYm9vdGxpbi5jb20NCg==
