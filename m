Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.140
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797072592;
	b=ZkC3OQfVPftbAJ9rLNWtwjKOzYFHkBxBVN3yxsrvnvR4cSMAfV6RV+vg1XBqF4DmNxq7
	 czCN+/I6ONRTUit7ikXeCsddWcPeq3InGfgkikhpGmipnKnbvuVIUoeBNr4MVxXbJpPN5
	 2r77VKB4tBRi+gKKozUZRjqMxquvcPPlO8p7p0khxZfyjqndBjL/rULkxiL0fw6RwiYTV
	 4FkyE3IOFUAkio0U8xNAGL/7oNWKmI1JNRj2Vx+LZS6vjPOv0XeqmXtAg6/KNbrWFEu0J
	 zsVd6MsccdvZ7A1HKdO5obvB75zXpJ4T+oRGJEXC2YdR3xQ+ONdJZ4rOd4FchIS2/+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072592;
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
	bh=R+jX1XRqS+zNzquh1j/qYoKtSnUAU3OLjcISs4qLlhU=;
	b=p24NHGeHiZ7IB5KlqNYGX50L/mxnomv1Uz6l4LDOj2wAQM3shDthKj0DFkTL8KTcgFiM
	 gAz9KQcHPtR0FBWruFvdL2ptrDS++jePOcZSxzT8Eho8e9BzC75pJG6FgEbKjOZce+/UH
	 53hW3n772jzzwk3U1+l6n46Ik7CZV9Ewa7GiSIABggMmFIIYC/+dXLBRpo901Q5MW9mDA
	 05LdT96XM0g34+zicpZW4F+Qyi2SJzM3JZHI+KPc4U/3cXwiZnYIfIB3ZTAJXTXW2Pkms
	 +Oz13Bjdr2y56AjMXPi+5ZabMWjIm4vBTo9jgWTqdvka1I5MTe5t+lKpzLsv44eB2jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=T41blM3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.140
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11023140.outbound.protection.outlook.com [52.101.83.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE20606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EE20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=T41blM3H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sN39EhiWR5me5PVenTuoK9N7UonqLw2+28Lb56Ddk9+DP/r3YA+/T/8IhgLTjqEL3qD/T7HNamLeNrBQ5pYrSUuvwuOzLLRay5glKuvjtrYj/TIxRMfc3Zb+90LsT70C5/c+oIHkgwN7WtcRB5Stta5NKfr6ws1OPSzB4yLu9NdEiM6srGY5TlZAs9DKgptYmU5oXq0V+0isTR4QN7sXV10JnNmatzZOrU3610NuvbVUXJp56Sh/dNBAA3jPtXRDD5A3VLvWDApnrKxfs3H62otUeg49KjnPPnJo8gbbpqRsci/qQcPJAo5gbstu+g1IRqGz77VmP/p9lhJkseZCcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R+jX1XRqS+zNzquh1j/qYoKtSnUAU3OLjcISs4qLlhU=;
 b=e9gm1h3h7NrVlPqNk4L+aZEQ/ttpQkLgJbMaYK+YCls2FxFtAkIlquR60waUXYpeMe4/jJ8La4Zf202JPnSceRCcVJneECQZVHdaaczxk7OZl+CsARpJBS9LG4DxhCrI4RfJYRHB4Rvwkbu54qy8OMwqUiDaMlChOpNKXHNI29W6YWZb+nBE/BkVxdSqKz3e4jgfW91SHzh9TrtjliQ7ObvVyCVtmDWsAqhupvLsYDMmB25GvFHVmz5ORdnCOc5NKmUdu3waUfSAFX5WzoS3PTUBMPFf0WXtm9qwB/iqsudnxmJurp4uUR4Wx/+cMtP8uy2GxrbaOUHrjjjwkF5tbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=R+jX1XRqS+zNzquh1j/qYoKtSnUAU3OLjcISs4qLlhU=;
 b=T41blM3HSuqz1DR/2kN9FgniEAnBoDx/JkIXYjBypoomPGNlOYHRR6XmIa5+/DcxA+454L5RbaM/SZ91cfkrTdPocTV7/qM9foIKs1HuKcC6hJJ/7ZIJbPd801p9d31d8ZNb9nxTQ/3nSuQiWIgVzZoD8WfNzg3RwbeBnmZbZRU=
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com (2603:10a6:800:212::5)
 by CPJPR83MB002371.EURPRD83.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 10:49:47 +0000
Received: from VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81]) by VI0PR83MB0590.EURPRD83.prod.outlook.com
 ([fe80::245:55d0:d602:ba81%4]) with mapi id 15.21.0731.000; Sat, 12 Dec 2026
 10:49:47 +0000
From: Felix Marti <felix.marti@microsoft.com>
To: "sashiko-bot@kernel.org" <sashiko-bot@kernel.org>
CC: Alexandre Belloni <alexandre.belloni@bootlin.com>, "Frank.Li@kernel.org"
	<Frank.Li@kernel.org>, "Frank.Li@nxp.com" <Frank.Li@nxp.com>,
	"linux-i3c@lists.infradead.org" <linux-i3c@lists.infradead.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"bbrezillon@kernel.org" <bbrezillon@kernel.org>,
	"zbigniew.lukwinski@linux.intel.com" <zbigniew.lukwinski@linux.intel.com>,
	"adrian.hunter@intel.com" <adrian.hunter@intel.com>,
	"jk@codeconstruct.com.au" <jk@codeconstruct.com.au>,
	"matt@codeconstruct.com.au" <matt@codeconstruct.com.au>
Subject: Re: [PATCH 3/4] i3c: drain IBI workqueues outside bus.lock and
 ibi_lock
Thread-Topic: [PATCH 3/4] i3c: drain IBI workqueues outside bus.lock and
 ibi_lock
Thread-Index: AQHdiiaBqejcUm0n302YG9Z9jhnqxQ==
Date: Sat, 12 Dec 2026 10:49:47 +0000
Message-ID:
 <VI0PR83MB05906E99049EE20D62999FD4F2522@VI0PR83MB0590.EURPRD83.prod.outlook.com>
References: <20261212-i3c-core-v1-0-3a2b9a91ae74@microsoft.com>
 <20261212-i3c-core-v1-3-3a2b9a91ae74@microsoft.com>
 <sashiko-outbox-265426@kernel.org>
In-Reply-To: <sashiko-outbox-265426@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: VI0PR83MB0590:EE_|CPJPR83MB002371:EE_
x-ms-publictraffictype: Email
client-request-id: 3603406a-cd4f-479f-bcc6-1089984c6e95
request-id: 0f7e44aa-e7e3-40ff-0f9a-08df583da3d9
x-ms-office365-filtering-correlation-id: 0f7e44aa-e7e3-40ff-0f9a-08df583da3d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|38070700021|10067099003|7146999003|56012099006|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info:
 qHxpj4M6e50kji+YFXuFJ7sdCV6osMR7NLnPj6F9kd7NmmD7WhvRb8b0hUUTnM1nxqygGr9ZcnolaQWhdSUcQIv9KfJMYFY0J3Yo8xXM0B5dGHQ3cWR8PRXhB9GAbEneC180MPMdZm7tRFjU7yx3CDV/zKBXyGR4zWr7TMVft0ZwxvDsXc3EP3MwNH8yazArxLKLVGxmPBXoOQku2c8OACdFZywPAEurOO9jOnYJL2QBlHwYXJ57I9CtqJsjuWT33VIn40F9DKmJfoFxYYsHhGYkgyQ+xJvC28Qtb/bBRsL5SppRAcs2Dnt3i4zkjSSvCqv2OML2yPR1IGw38TgUI4OFIE9yDxysoBg70alAR9GGqDc2j6GrTHz/rlU4tNF5LhN+Mwq2CCyaGu/Q6btBjpCi2DAsO8srRhQyse6HbyvVZLAUXQFdp3htAchjeB1E+RYOJ3fTFT/46QbvwNP67Ln70B+lAQbpYoJwAWpPnz5um2RuZ72Shr8ECVuf+eweIHWXYFxD2uzSRnvrb7nwbim3q1JhPTimlxwQhiSQBNNdKpJW7uhbX6DrYhIJD0MCPlpABu/LfUlK7nfDEUUDuIh1rgTqkjZrtDU5bmdWl4WuWQez24upoZg4AK1I+Gy8oJ1kQZiDSVg4LFujTbw76grcALoRO6s7Qx5AjhCth3LEv1jbSn4LGud3miZTbtwEPleAlX/s6C3TKOPJvTeH6ej9k5xWa3MQBDP6ZC78qN8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(7146999003)(56012099006)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?RgNlM//q7tvLt1VLqSWSCnzIrE7fsek7ont2tE4R+aJYOTAeSQpcm59gDAoU?=
 =?us-ascii?Q?X8SaNnzTnuyAt+c1ouSGptMUXhILpfTllW1eHtPCKDRt32SP1A+I44uU2Kxq?=
 =?us-ascii?Q?fB9HpdHdEOmISBLTHZiD0Rx7gMA808vIw28G962ApSJgWUBviBwYQqOKeWi7?=
 =?us-ascii?Q?1wgBniDhxsAj/Ilgm4o0/C8Hy9WuPKQv+FgUcYkt1hKmyJGX+kwOcfIlXLe9?=
 =?us-ascii?Q?uM74SShFFNRTN/bQGBUtwdTzKLFzD26QPu6ZALKqkGlUYwg6eR+EHPnmJ58h?=
 =?us-ascii?Q?vwQ9/hngfueq4wc75vdN7zVA1KaA3HidOv9hZy0d9B9Gd4xgcVxCVhzrynPR?=
 =?us-ascii?Q?oMgAWfxqGqdJKq9Vfuc5rBEnjJnypAvLh1TvzMxw30DdX/nmdTT75VCX34oc?=
 =?us-ascii?Q?no/+cgJ/olcB9UpO4rqxF3wa/yKpHkwr9LRop2Hum+SulXvpXaC4nJtES+a9?=
 =?us-ascii?Q?uxXi0ZxWl2WgnL/VwZ9Sx3DaQeC9nGBuYbAlNt0eur94UU690yMPj3V38aio?=
 =?us-ascii?Q?t7kMQiR1yGmqcEpSXCroYdK8hhx9epD3RZ5fQm+7wyNuBFgaGUGQeVo8jhma?=
 =?us-ascii?Q?Vw59//HNJRwgaH0uHSEBO+Vp4hMlCnv7Rfbl+JZ8hiRQHtMaFaFNgGV9lgMV?=
 =?us-ascii?Q?NYBAc3+egy/vBubWMZfBqO9S4AV4hoF2lDf86TKXsrooFh3CapF8zHrjuDV2?=
 =?us-ascii?Q?C0x0rKA+EwBeG2Kv/iD2CwBQuPyn27Tpu5QN3UcNRliWjI4AUSdqUcPDMQ3A?=
 =?us-ascii?Q?S+cnf2DjLlu2YMax04XwjG3XkXRnsyVcMlcQNGgd/dcCXjz+KJEMGT1xC2tI?=
 =?us-ascii?Q?rmpCFhkFHrVEiBp2Wc8+GAYdYNuHp8wpQyeT8kt8eRcFOlN8Z8d++Ql1a6Ag?=
 =?us-ascii?Q?+ze8OiBR63mO1+UJ7M+TcgxYRkwCNbA3HayfxLbL0n4gvdawpVKwNz8xnPDO?=
 =?us-ascii?Q?9ooxymKVGn8rvJsQ8UAhr78gk35WB3rUtxWme3lbd5Dju17jvTSWlTK50vv7?=
 =?us-ascii?Q?4SFm2G1JuPcaSgd8T4bsOL4OhjtX0uULu6QDUHdYtfrh/SNPpuCP07lzxfT/?=
 =?us-ascii?Q?dWuJe/Jd6srfHmXqpXi7mbfXDP6NmAZeTO3j8lXr4Z9ctjuRzO+hGdJiNuf9?=
 =?us-ascii?Q?z4QxtcV99hkWB9qOOknQhhq11BBzwzk5eT54V+kP8BghUxvy/uMvTmM13aOH?=
 =?us-ascii?Q?7lGV3D1arxvvEOZJBzJTQGN8UcUVG526GCP08jXnhkzolQW0Ua6p+ddGELIe?=
 =?us-ascii?Q?MNMe5/9fhVGCAXZM1JB85lODPauCwx5A1buw9hZQXVl9LaEu5cgCxUq9AQXK?=
 =?us-ascii?Q?pPQjTGML1ZyDzShJHGR0BJ+nyMdm9SUDtNbSmuVnA10LCZWy5JsE81RyiTAJ?=
 =?us-ascii?Q?UZS52/EK5KCaQmFI6jf/o86NhJnJXNtmfsZJEQid94QMC81K+uh+uQw2TUpB?=
 =?us-ascii?Q?lVNkvLi34+MpYIByhz/YKK08DIYdzGY8Z++4e3mdPTGp2Wm92l9H0aDDnBX9?=
 =?us-ascii?Q?QAxndQtez22kT30A/yBEwqw8K9ky37WsFx8h0Rep75FSwld9CStUwqvQfFvV?=
 =?us-ascii?Q?Y38DFC3nLxeoCX6OGQTcGK5Z9fYhPADrvm6e5s51Wyl5jjUZiRYP6JtTnCBE?=
 =?us-ascii?Q?YwcAu6U5ma/fcqNoGlP6wuoNsjacKQArpWdHCOgG4ID7?=
Content-Type: text/plain; charset="us-ascii"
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
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VI0PR83MB0590.EURPRD83.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f7e44aa-e7e3-40ff-0f9a-08df583da3d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 12 Dec 2026 10:49:47.4812
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BmPtEf3Wv+ot6ibpYDz5Rsgb+v5wmfyHw5DDnEuwgPIF+Xh7OtOHYjpz3v0sBpQg/FHEhrc3HkK535GnZFstFPlY4uRn9QQqRZW+3YupcuA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPJPR83MB002371

On Sat, Dec 12, 2026 at 10:43:57AM +0000, sashiko-bot@kernel.org wrote:=0A=
> [Severity: Low]=0A=
> Should this assignment to newdev->dev->desc use WRITE_ONCE()?=0A=
>=0A=
> Because duplicate-PID DAA (for example during a Hot-Join with IBIs in fli=
ght)=0A=
> no longer flushes olddev->ibi->wq under bus.lock, i3c_master_handle_ibi()=
 can=0A=
> run concurrently without bus.lock while __i3c_master_add_i3c_dev_locked()=
=0A=
> updates newdev->dev->desc:=0A=
[...]=0A=
> The unmarked i3cdev->dev->desc =3D NULL write in=0A=
> i3c_master_unregister_i3c_devs() has the same race in this commit, though=
 the=0A=
> later commit "i3c: serialize dev->desc clear and free leaked IBIs on=0A=
> unregister" drains ibi->wq before clearing it.=0A=
=0A=
Agreed -- marking both the newdev->dev->desc =3D newdev update in=0A=
__i3c_master_add_i3c_dev_locked() and the i3cdev->dev->desc =3D NULL clear=
=0A=
in i3c_master_unregister_i3c_devs() with WRITE_ONCE() pairs cleanly with=0A=
READ_ONCE(i3cdev->desc) in i3c_master_handle_ibi() and avoids KCSAN=0A=
warnings at both commits. Will fold into v2.=0A=
=0A=
Thanks,=0A=
Felix=0A=
