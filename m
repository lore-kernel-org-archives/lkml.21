Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108981;
	b=mfjb1uu+RfVoHISrnCQyxlz/qU5dLESfi/8pDxcj1QekBRBMcouvfW7/O/q9Cos3GD9T
	 SRV+HiysdlbQHyavDzqT4t4qWjaboYs53Ue59GpdCuxdyfcsO35qVGsTQXiiUJM7ysKB0
	 EQMDvFMmg1bt2/J/bldg7wdJup+wmAbyHdWzS3kEHd4D8STOwVB7RvrChZSqZabCZjhb2
	 ZwBeroWJxe0b0H4/6pOXO0YIc1yi2KEe1rRJjtwGcVne2jmDI3TYTUh06sywOJ7z4DYDc
	 Ut13PDHYhFpUHxSP3H1k/EurF++n4+mcSJbl+2YFk2isyEhI02kf4K6l8MCrXIGia/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	bh=ZIlE9BehiHlli6USWKaFo4A5hSdKAMh650yvpPk2OJc=;
	b=IuBRJHhzJ72F7EhEdncra6Gxhri/S87NV/mbkbzUhFqtjECkDJTmUkhv5He6tmyYyEje
	 9SCmFDyVOMfQ+m41JKdju0XGxQwqXYuxR4Y4JAYr8v0RdKbJdzm5URWykrG+QyKt08nlz
	 KkU20mGQWCW+LT5CuwptrBAfcCkwiLlcjuBlE/0BbK2PazJY0Ahk6cK5gp98N8OA/eCZ0
	 xjOIa+yDI27mc5gZM63sK6RQq8IvYYRTAJiCipaMctdfS/bGyU9Pn81WZgo4K6B/EfH2e
	 aY5soupWeNvJbA1DMVgcVtZxNi6JCWWQOkHwXY6ohc4z3pnmJ0051OpCPUdohtC9AmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=X7lJvhHi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.56
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010056.outbound.protection.outlook.com [52.101.229.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B39606A69C;
	Tue,  1 Dec 2026 07:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B39606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=X7lJvhHi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mayTFp5EpWF8VqW8x2r0Z2uukuVm0GnLb1BYnJvlJpJDJTjMmzRK16+V4m4Y6iAwezTwZGcbtn7hQkmCBCfj+ZhUsp1MYEIVvOEJE3VLxx8eJQSvXShrieUWHS83X6aVS/QRLM3hABzrN3Ju+Zto1AO5hXQtzZRtnf5KB/5gfLYDhDUEnhCDFBOYU3WuSePqCVkghh8ZXYrOn3NYvOEJBXVAyzQrAV0JBqs4ju3o5NtjAH7/lfJwvhW++op1zNVYxr1BKL4Ytyw2fjn2oEdwX+RTKRwGEaAFnA8wzOh6C0aJ8bbu1bP2Z3YF/jcw+qPEuZsPNzAx/kHyGO4cTryMpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZIlE9BehiHlli6USWKaFo4A5hSdKAMh650yvpPk2OJc=;
 b=GmmqujYebYOehHlouP0riXjZ8CezFdf9V8JDbpNNN7rKbx05xDDo5p/aC/Hdnfs2s1Iaw8Ul74pFPbdxrQkTHL8cosIrGzuGRbXd6bHK2rkZgBrwSsIPYIo/7rQaZz8dGKjH5JVm5sj7kCpaRz79nHSs2w8qzjrn8JFDayz3QQKk5R4TM9CMFUfK105+pwBy0AzZq9+IzRPg1dNJ4IJXZY9HCsbCsfPS4Y7uqp+0rPhyE+1VFmgXDQ/GTfukNq8UzmH+RY+faOsEqzii5rnFWHxCaBswRGNXQYdXQqGZera9B4FDA9JLxhJMoHu9o4Hs1yQin1Wa96elgW96+z2WPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZIlE9BehiHlli6USWKaFo4A5hSdKAMh650yvpPk2OJc=;
 b=X7lJvhHi2k1oH8JpFJsUmXv5VGtxvGflhuRoFiJVmF1Vy2Q5MsPauh4ZEtXDjKIKiUQRD6DihXEiw2TwkOtqFevHCia2DCDzGlaGV7D/UXSkBONnRk4NmzTjCOrXcsB+bLRDh+w3afEMydOuReeliGW+MnFfkG44PLUTOHndKM0=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS7PR01MB13834.jpnprd01.prod.outlook.com (2603:1096:604:36a::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:09:36 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 07:09:36 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "magnus.damm"
	<magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
	<krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Subject: RE: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
Thread-Topic: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
Thread-Index: AQHdf/Eziq3F/UgLgUy6ZyEQ2a50j7dG1tmAgADurrA=
Date: Tue, 1 Dec 2026 07:09:35 +0000
Message-ID:
 <TYYPR01MB6603BC34BED8179085963A33864D2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261129-usb_rzg3l-v10-0-35311c80e9b2@bp.renesas.com>
 <20261129-usb_rzg3l-v10-1-35311c80e9b2@bp.renesas.com>
 <8e31dfb5-a483-4edd-98c7-a938bfc361bd@app.fastmail.com>
In-Reply-To: <8e31dfb5-a483-4edd-98c7-a938bfc361bd@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS7PR01MB13834:EE_
x-ms-office365-filtering-correlation-id: e3df2ba8-3210-4a49-4653-08df4f7a0eb9
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info:
 /lKFfoGdPFph8RlEMcS3/C4z8JMd2nheSr/KB36teWkIYVbOwUEmHuKlcg36muzNDJBtrDq4zR6xUI4qEQ7X46yRGB3vp/bJ2tp3yhon5Kk64FjmKyLkm2/zpxIgWYh9QM6/nVPuzL3A64UjyBeVbzLw3wIW2wylkNlNWiHfhvZCp8a4ozeeL02gc+EYlNX3WpfeKjRtrdxRyC9iFvTQ7iWXbM0ZQM7vTvVKKnXxKs8a69uEXxEU9MKFgRR+4WWUsbqoSuFekD3HuV0JMG7dXRB2N7LxS98m793CwL0Ckp3Z6JIah5AZuwSOFgC1pTATg4twBQ7q2KBLO5wRxjsNJJdH54IgrRoMDSKIPifZBo4E9BYYN/8ye3NzQrEXSJkggTXVKGsiSB+9HKIVS8zdEqGZwQD3DblLbo8jPUfzgC8Qkg8LxyzlmSogQ6QUrqhbWpTvGzT+n1REZInd+QtXMho9PBHqVvmafrJGEdd31dvJnqSLlanMYSKm0KkuNWsLPWZig2rdDKlQwg6FUJ4e54LMeooqgtTvqlkUkKO6u6Rbq8uf0EpDo+4qlK9yBoeLhGmFT2y64t9/l/XbarjDGdpJFkxiwCzoouqOWwB2KStTudARHuDbc/NDkmrGz6z5x+HAe5LzM7R3773jAVuNl79MWnlG7Yc8qxAtmZsbk3hQE6OcMfkY8GP99TdOxQLb
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YPQtG6SYP059V6zrFzVMvUeYrRYcN6C4AdxrZhrpHGu4DKcF2gh085Zn+qyB?=
 =?us-ascii?Q?m6NTLNLXChk4F2cLoPPbjZQan6n/tF7DgLmrivGACW57pd2R7QbR/f75CEE7?=
 =?us-ascii?Q?hCEG9soYUichfdTa2ZhHIR89UKMXRR0vfbiNZdiFl9UxYeZY/6GAYCP0gTrh?=
 =?us-ascii?Q?Gm5Pn0zlQWdCRp+otgnzz77MCDefcqEJ7ugBeYau7EQpWBqZyZkoyDZIDC3a?=
 =?us-ascii?Q?2Yo8PnLSP5n35OXc1RUj9D73WY4lRgVBU+DIX4cTKY1Ad3PBzyoEK9h7GEaN?=
 =?us-ascii?Q?l8kYyfoUl/LHBGbsYmkaOpIn7UzdPE909Fp/rviQGEPrzNtaRAp0vz4H1ras?=
 =?us-ascii?Q?T/1lHzNZmEv50/pJJRLNBm4nDWsI/EzN07wSo8Kj71ekJ3EXNikSNm1uODGp?=
 =?us-ascii?Q?+5VcKKoqAeQ0uSTnOvwWGJAa2KNW8M68EJw9+CbhxeA0Rrws20mbeFWbZg1N?=
 =?us-ascii?Q?bc7r76mTAD+njq5PNg4Wfr4zg99xWL278EIEuSlP11dcHURiPhacxrhVDwNJ?=
 =?us-ascii?Q?5HEnd41q8rwkIbKp4in1mlzkWUzQXJfoBBVBJ8wlZqqfuJXry/ObL/5ShirB?=
 =?us-ascii?Q?PHlawQKg6VEpn5hBFV9oBbsjpT0klxZGN1gwjlwBQmLpQ/iFReuRtsIgT9mP?=
 =?us-ascii?Q?/T9RSSraigV393EeV0pIiROqrqepCd9YAgEUsnn7xDxoDX1GBvLKVvHceMtq?=
 =?us-ascii?Q?Iv2TNS1nWl/Vo2j9yfHVoHLK7YWM7rzFeisK8hxFKAqpsMo6sWqREHueHftJ?=
 =?us-ascii?Q?qyV7bIIfk+vdkTa2XmAo1K+rz5zJYpLKg8jqXdLBRR/Hm5fVbaevRUXSeUC/?=
 =?us-ascii?Q?hdOKHfdwmPD89WWNRarzJUwpPhASt2lDqFyMglmgniPyTavt8F9PzCW1fxA/?=
 =?us-ascii?Q?umvpUZSqbOfV4+NRRTnKxsgN2iH4wgnEn4EJxs/eVXaqUYT6okC9X+ppzHzl?=
 =?us-ascii?Q?wJmD+aKdUrrHnKghRENWBu93KfjTH9JV8Y/Z8VGoESXHj/o5xZHazqPNAX1Z?=
 =?us-ascii?Q?CyjutRowERJ54gzYsA5qBDshs7mFhJjXd7I0ZTGKQpR5gWb8atnIP6y23Hoz?=
 =?us-ascii?Q?fezjPYV456513KK7qj9yGQ78UlpmGIA6Rf5cRC+fdX0NfvcGxQJuMQsavshe?=
 =?us-ascii?Q?orob2EgfKgLYHu4X4rPOB/UJHqVzAkHcAJ5qCgctMi/T1C+A6s2mWeh+ReEl?=
 =?us-ascii?Q?3KXhrKF3wH5KyTh1u0pPTRfS3WzZVP395b83xOquS5ErC5xRv3Mj16aZ6gkt?=
 =?us-ascii?Q?ysFTfAlaSQyiPfPnJMaDKFwpca2k2Sj3yOJQwVLuLhBmuJx4yqNmVUURHLr8?=
 =?us-ascii?Q?H9CPTA+OTILTHwenHJQ4SVR1IZAi5l0CijeZVmW7r3F5hilxcenTde/u5tSc?=
 =?us-ascii?Q?H+2EtCNV4B0BfUwe+UyRiBjMdNyQTfR8jw6+qbGEb1iaIMeKggwElLaaItd+?=
 =?us-ascii?Q?CgIPm6Xy0NbLomDbOQ28j2KR1VDpwoZCN7bCbW5K5M8T9/c72wbScFhEc+eq?=
 =?us-ascii?Q?FzQWTIar3xAICK78FzIXgT+hjLRyN0OgX1R3TM33Sn9XPzaM3lzFSSO0KvQc?=
 =?us-ascii?Q?0ATkWSZjEoEsa50oVb3ujGMcjtkWiFb8SosAhSdT/exrBf6zox35pXvL0DN6?=
 =?us-ascii?Q?i0ec8Gl1HeUaaIZDtNDx21UwXrP/vWg8KTG9W8nrTj34fj/Vqheaf81CJE/y?=
 =?us-ascii?Q?z92dqN8nCzEqg6kQWY6h7diqALUcypiXbCZIkPH+BwfXN0G46Srbfy1xNU0F?=
 =?us-ascii?Q?l79ffHW35A=3D=3D?=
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
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYYPR01MB6603.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3df2ba8-3210-4a49-4653-08df4f7a0eb9
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 07:09:36.1487
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kQErbG1jEydDOJqIDku6lCrBibLLpbQrVA7RABB3smupp4qC+Br6j0Vsdik2kBILIsjbtx0Q1olC2qgBPAsPxbQsNL5h4U8Lxx7s9zqbTbQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS7PR01MB13834

Hi Geert,


> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 30 November 2026 16:54
> Subject: Re: [PATCH v10 1/4] arm64: dts: renesas: r9a08g046: Enable TSU
>=20
> Hi Biju,
>=20
> On Sun, Nov 29, 2026, at 12:02, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Add #cooling-cells to the CPU nodes, and describe the ADC1 (used
> > exclusively by the TSU) and TSU nodes along with a CPU thermal zone
> > using passive and critical trip points, with CPU frequency cooling
> > maps for thermal mitigation.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> > ---
> > v9->10:
>=20
> Thanks for the update!
>=20
> > - This patch has dependency on [2].
>=20
> But it's no a regression, so safe to apply.

Yes, Also the patch[1] is fast tracked and now in next
[1] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/com=
mit/?id=3Db3acf607cc73aad5d30c121306c3ea056efec857

>=20
> > - Updated the IIO channel to map to the hardware channel
> >   specified in the TSU node.
> > [2]
> > https://lore.kernel.org/all/20261126134826.46044-1-biju.das.au@gmail.c
> > om/
>=20
> > --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> > +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> > @@ -381,6 +385,37 @@ scif5: serial@1004e000 {
> >  			status =3D "disabled";
> >  		};
> >
> > +		adc1: adc@108c0000 {
>=20
> Moving below gpu@108b0000 while applying...

Thanks for taking care this.

Cheers,
Biju
