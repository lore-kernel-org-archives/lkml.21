Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292126;
	b=mhMIIdLnGjI7BZe+G3aD0Oes2Y50BrFOn+96wIFilKRVphZRavQFeB06LR5Lk/1uTZBT
	 dv3IZr2Jw4TLeRayD5vPu+sxcdPTsaH114gg3RNjs85XZfh5UywOPpc7t0vM9w3RkpNOZ
	 IONBAS2IYrC4ytKr7Q+9nnJ2n6m6Cr3Wxcq5c6FX8X9B0Jgztb+VeCi1Zw8iEQ+sdeaDs
	 OS//QyWlYHaan7FFD+XmaqLIPBK6kN2PrBpKPVxCd3LrW2E2Rfmbx7CUikYUj3z2pHdhR
	 41QNwe6yyDAtDTddQqas/Z99X3fBOQNojMLV8aP60DFaO3gw2alV8IYGZjCh1eT/Q/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292126;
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
	bh=t+268O9uWfph/3SBO3/mKRnyAnxf6iLwiz22hVffmSs=;
	b=5PFfctVKKS/mEQucZh4B8i2CKZ8rCcWN8BKg02wztSQdX1b78n7VTD8CqEYuTZMTXHbU
	 l7VdX4/OaamYTeqb8mWhDofwCry84fzlEjQ71wM5UfyHJ9aVn0tuAn0n95DQD2/teazTy
	 fyCs+jqp0pCLkWp+COQeI4Tis6OnbTcSO/PY3XJZjFQ+o7psiWc6rA4d3zg5g6lze7hAK
	 egpG+Rg5Gh0xs0uZMVEzqH+NItexNMJPhMZZIsskXXrN5/CNGail+Zyybh7i16Oh7mG3z
	 dXsCoV0TQAUCzF0ysqodoBXK0FI0FBT5Fsue8FlPzI9oEDgLn6WpgT4cwG7gRx3adJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UoEwRwil;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.66
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010066.outbound.protection.outlook.com [52.101.229.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172CA606A322;
	Thu,  3 Dec 2026 10:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 172CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=UoEwRwil
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3uPs8i2IAFTFb759pUPuhjkJUkfDYBqkDtBia1OExRr+sSLjGjnRrI1y6IUhlZ/pxE03eJXT0JMrd4eMEx6RONAaLdgsts2rYXZ7spRDNF+T4NvaTYQRQ/KM6AZX4cLx9zaCCR3W85pL2c1o69KNnnZrOfPoLmGw+G6gaJcniO38bwh5Z/EsCgEcbFn8k3tqu4Ow7CoTr3m+eocVAEymLagvbF1ID8ueVniZAyO3Kb8umEIjrvnEXTNKkrj0rfy2U/JZwOQFjgBtwexQ+xduP5Qz/usSXQq3rd66GLpVZuNfDVqqxy/8lrdY8cFpblxn/R2R5dqBobA3AIUoEBoCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=t+268O9uWfph/3SBO3/mKRnyAnxf6iLwiz22hVffmSs=;
 b=TXFLWpxhdqqUWeKw0byGpkNshmpRg8dibmjce320LpG6bQY/pDPCUAm7x/qC7fsPDN8+BGj6nDLNKXpQXYBArVTvKcnx6Reu4CQ3aCgbIUcE+rl74Zs8CHXevY1Jn5bz1lbiww7DzTWrqBe1FoIqOGdiOKX83JfU81J8U3jVZqkC00xAUM3qi/JEK6ItiKPYkVg/GprLqJFOSJ5LYSi0SjHDl6Mi6Xc1Q8Iv4E5TOLFkmXx47YjfgZnycTdlqVk8AY/QMNgMZwOr6ZYh3tor434QW0PNX5i05Vfo7r5opmFSQx/cheeO2tOmaszZRWRmyXVANcslZOJlQAciwxVyqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=t+268O9uWfph/3SBO3/mKRnyAnxf6iLwiz22hVffmSs=;
 b=UoEwRwilQdwGepnamcJGZmol9mKQVPZhxeilTlkTK2S0V6exkUzZxFA5HukcGAhRmums77MXpi9AHCbU4nBQ0AwhmIgaG73VWct6o2D1GOwtPVkgPWQaWkVA2jczcpHJwsPxgHQaCrw9U7f+66ZYP75wycNytJJsBrPdfpI54Gg=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by TYRPR01MB14274.jpnprd01.prod.outlook.com (2603:1096:405:21c::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 10:02:01 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 10:02:01 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, "biju.das.au"
	<biju.das.au@gmail.com>
CC: "linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "magnus.damm"
	<magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, wsa+renesas
	<wsa+renesas@sang-engineering.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: RE: [PATCH v3 1/3] arm64: dts: renesas: r9a08g046: Add SDHI nodes for
 RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
Thread-Topic: [PATCH v3 1/3] arm64: dts: renesas: r9a08g046: Add SDHI nodes
 for RZ/G3L SoC and SDHI1 pincontrol on SMARC EVK
Thread-Index: AQHdfDT12owATLSNOUy2lSFHKSOD/7dLHdsAgAAEQAA=
Date: Thu, 3 Dec 2026 10:02:00 +0000
Message-ID:
 <TYYPR01MB6603095398882BB01A78727F864B2@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261124-sdhi_rzg3l-v3-0-67cdc83b7e48@bp.renesas.com>
 <20261124-sdhi_rzg3l-v3-1-67cdc83b7e48@bp.renesas.com>
 <50bdbd4a-53c9-4cb0-82a7-e80315271569@app.fastmail.com>
In-Reply-To: <50bdbd4a-53c9-4cb0-82a7-e80315271569@app.fastmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|TYRPR01MB14274:EE_
x-ms-office365-filtering-correlation-id: 8025a2bb-8672-4f8f-b066-08df5124798c
x-ld-processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|11063799006|18002099003|22082099003|56012099006|10067099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 lhH4XfcfswQzOD89FKJwG7E46QZi+dShJjN2/QrwX02lm61hoB4kKrSDxQ3HwlJ+Whe/ZahrT6nvnOX8hNpxPJcQflpgobssVTgKUiRZWxckb7zdc5Zc9G/r3CnRuhoVPfFov6EIIEbRBEeDRo/CqeLMxlLBP064LYtAd4qGiei69nbv9XPN8/TuKy5hCIKr0G63Owly5gXIEPVOhqJqoxIfFqqd7aeFWpMSbjvdFJCALwJJapYdtXarbGhzvYZGNf5UW8er+ewNumdLudVB7gelP6nJ1jMe9qeL/J3FWgPEfzBDvLFHzAZAqpAfjSKGqPx5qdrycCZExo9/XAf87pFrcW6sh1xkyOrefUoBhOL+IGvb/uZAM6h8P+ZTsnqfxjTg7BvbckXQv/3V57pe3GWYptvvEjEhHIpLe6t6NBhLtk6dXi6o2Ul89YWDWHPd6o83i7dBdxoJEO4Uj6m1IlUs9B0ehbMSHbtxGQcN1dJrdgCiQbS86KbJU1hSpkfWwb9/dqkcL0Nvp+PPLBG3uFSQ4Ljzj6++RdhAXpNRivj2emid3SIvigL/XXhZgA9WpekgHBhsyd54BhfZksmQlnqmPZOeZPNpj7HMlimOpC8M7rfgbpClvNQFdtpZZ3MF2GKwykLWtGFiAGpA/oNAapmsb+CtdAp54smBXUnwD+NJhx2ml9ANPONPG5Dd1BjaEk1d9hyoFm91Hi5rFSI0VfBLhTEYSvQEWB9cOv7nMko=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(18002099003)(22082099003)(56012099006)(10067099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?XOeUh+fa+FCGSfvIQ62DX46rvtQvBXJRcIDYMnse/rHjQCXyEl1IUSEPshaq?=
 =?us-ascii?Q?x4DTk3adRuvCYv3gOuZEynhjXZhrc7jU9cN8c68CppdhF5vVXtih5kUWN3xZ?=
 =?us-ascii?Q?qFDEa6BWnRMPZr7xd2IHP7SJVDLB/sZKFjgC7ToCMhQ5fc6J57KLLrHboOA1?=
 =?us-ascii?Q?E6Y/Wpz3HqxDfn6GMrUHDDdCseLUJHW0GCvr1hYecnW7/Lj70X2CLVR7VV6q?=
 =?us-ascii?Q?BqoIByCUR1OgCCh/f0EWyiWLmqQdtBbQ/aydJ5VdSlAAXrSnm93IBm54ZxWV?=
 =?us-ascii?Q?hsMmpa01uq7gzGb7S7JxjjDprcNN6pJ4PT7FvTHleOztDIQhk6ogJF4wFJW0?=
 =?us-ascii?Q?dWm7PsG/fPvxCZ2la3+r36Omg4EjX+RmPzPlempvcgcMuHAgVP2pdAU2pLiX?=
 =?us-ascii?Q?qARTu6b2FXLirbGQWwUOWAztT7Ky6YuGayY5UXhrE2Uy8Molu5XgZSPM2aca?=
 =?us-ascii?Q?Oec0uMgmCUpclOw3vOAXO2QqHzFI59GDLu3a8q257t07FgOeviYgbY4A26iH?=
 =?us-ascii?Q?QWCTvx6ztPyTMK+biY9Io7fv/Nk1CvU6oT6s1DGeXjAjaZJg35WEmZyaV8MD?=
 =?us-ascii?Q?uboqnmr7UnJQ9UxYGNeQPToBJO9e2g1cS34Pnk16wwNvKmBo3aIje8h25j2t?=
 =?us-ascii?Q?FdPySyblNUMPdAjuJu2WnKtbXMXz17ChmE/AqKkBX6/awSxvm0pAYSksrJ+n?=
 =?us-ascii?Q?cgix283c/XBgg0jgb4WmnNabAK6N3rS2Fytu5NSkr5EAhxVxCCBo0vdopY/s?=
 =?us-ascii?Q?xm71uwIKMkSIWXzeZzPLrJZeDCWcP3J0SzgHVe7/N4l5p1CTFcCKAhJxVJWD?=
 =?us-ascii?Q?wcYvPPxcvbHhk3moOQXI3fOlq2Iouxq9TeK9Z6MeKKBSfkDBDLTOfSkyoxJi?=
 =?us-ascii?Q?BDsT03rMADYwOvbIQRxYYRaZwgmF7vf/6nxsf2I1zK7SLpe3yW2ftBeutgW1?=
 =?us-ascii?Q?5Fv2l1dMXXk7CVWAZP3Z/Hm2dqIfICE4Dcny72A5gQQRTqOBYu7xOrRNkfAh?=
 =?us-ascii?Q?SMMjy5xrX9NLXgZCGzYO8EkZxnnqhqVI5B3RV3icdwEkdkuMQU+PpEGpdETX?=
 =?us-ascii?Q?A3d6E72AbcqOqJadvciCkSBLMz0j2nWzX3nm4zapUCfGdicGR26iTuPdjgGs?=
 =?us-ascii?Q?PwJC1RPWMu6l9tIEIwuM79UciS0yq14ibToGOci+rEr7MK4m5TNUZkJewVJI?=
 =?us-ascii?Q?XsjQrj8EV+6J9Hj1LhgwwA49KLytMmrv7littJK9nZtI3qVfvscW5EWTiVKA?=
 =?us-ascii?Q?staZih3Pj6+OrKR7fSDkLPNJO9uqF/2Eld4tlJK5EfsUhmE4J91zawdDt0yI?=
 =?us-ascii?Q?5umgiN4mERg/x7L67O+vkw0c50BmqugnME+p/aCSVthEGT4mautrhmRLwObw?=
 =?us-ascii?Q?CKelzaH49OpxBLg0FTyXbauZ94xcc/R3okWSjCVp+XJUQ9hjtjcrx3DEI5Qd?=
 =?us-ascii?Q?Ydh1nvctC5hv4YVBv2EdFXJIzWuJmp3p1+I5SwTaEMZfae4MWHiV0LK8jjWj?=
 =?us-ascii?Q?2pxzI8R+d9awWwUwEooQ0gtxbi5+Yi9CzOgu+fAYE3J2M40pAX7Nx7E/F2X4?=
 =?us-ascii?Q?l4fwaft534aTI2QixuMjQ8+iexZfheNzRwcbfZ5qgjDZeTh7ZvaN6Kc8Aqi3?=
 =?us-ascii?Q?ywFp2S/rKCogfYI+JXTqkxEgSNydtJ+/F5qo066AspmTKjsJ41qtitwtQoK0?=
 =?us-ascii?Q?TMViRRIXfQHHGBqRaY7fiRaij9JT+TYUY1svdhoVbDLXey5E13ohlwTot4Ys?=
 =?us-ascii?Q?tUN7MKGbAw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 8025a2bb-8672-4f8f-b066-08df5124798c
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 10:02:00.9739
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DdXIpDayf/y5LzDv5FZjO/7RJcEXnc6yPBRCgmgQJDQL/bH8UaThLi1SsPkOgxxG7SdabqD+mnApWle7u9F/PCH34+c6MN3EDNZV22jVxsg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYRPR01MB14274

Hi Geert,

> -----Original Message-----
> From: Geert Uytterhoeven <geert+renesas@glider.be>
> Sent: 03 December 2026 09:46
> Subject: Re: [PATCH v3 1/3] arm64: dts: renesas: r9a08g046: Add SDHI node=
s for RZ/G3L SoC and SDHI1
> pincontrol on SMARC EVK
>=20
> Hi Biju,
>=20
> On Tue, Nov 24, 2026, at 17:57, Biju Das wrote:
> > From: Biju Das <biju.das.jz@bp.renesas.com>
> >
> > Add device tree nodes for the three SDHI controllers (SDHI{0,1,2}) on
> > the RZ/G3L SoC (r9a08g046) and enable SDHI1 on the RZ/G3L SMARC EVK
> > platform with pincontrol and GPIO-based voltage switching regulator
> > support.
> >
> > Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
> > ---
> > v3
> > - Fixed syntax error in sdhi1 #else branch.
>=20
> Thanks for the update!
>=20
> > @@ -312,6 +389,21 @@ &scif0 {
> >  	pinctrl-names =3D "default";
> >  };
> >
> > +#if RZ_BOOT_MODE3
> > +&sdhi1 {
> > +	pinctrl-0 =3D <&sdhi1_pins>;
> > +	pinctrl-1 =3D <&sdhi1_uhs_pins>;
> > +	pinctrl-names =3D "default", "state_uhs";
> > +
> > +	vmmc-supply =3D <&reg_3p3v>;
> > +	vqmmc-supply =3D <&vqmmc_sd1_pvdd>;
> > +};
> > +#else
> > +&sdhi1 {
> > +	status =3D "disabled";
> > +};
> > +#endif
>=20
> I'll move the #if/#else/#endif inside the node while applying to reduce d=
uplication.

Thank you.


Cheers,
Biju
