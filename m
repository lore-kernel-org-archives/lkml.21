Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798386701;
	b=Y9GBGAYbRHI6eBGRK9y+u4xA2kdLtlY6bz7W618EjVA35MMun62gwUV0L6/4mnlqOo4l
	 8FeIuzr/cB6wkoQ6AC334auh19tOo+N//yi3Bsd/lyYBQYLiPJ6DO+H6Lq14VKryuFKGF
	 S3o5FGQv6UVRjwIO5/5NlZNkyAGqtdF33S0NGfI0gU/Zh4shEXmkouo8kgDd4RaIAD6/n
	 8DsbN0RyCa+MpF6GPqJ1VPLvOxaQBhW51y0/CEMPq5oqjVDcOHvWT/XasnuToYRZrMlTK
	 Q+covI5yqCjpgXtI3s9uAcr/yL/7hqBaiG5vWU+EfRURMoDtSIzbOptthtwehLogc9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798386701;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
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
	bh=wvdkACHIRLOJ87WOqLrzHkz4F2TpV5+GI+et4GzuLqY=;
	b=w49WSaOn75E4GA4HuxB/Cir1Ewfz69lf1zrqecZxZA6fmhZZKQAT/2nb+4pBavRJPVKq
	 mnzYenRxg0+s6gUFwsBieMRY+Mv6q7M+pwNA1dW9jAjJ36vQEBY5sadR5si7+HEwODoNl
	 w1l3v22QxKm8xGkqpLB75qwhDFwCV9cFDfZWzDn8Qm3ACXoeLJyQd0x9INo3DYxp2y5DZ
	 iLFukhri1abiOBFaKn1Q8qLAz5cTkdGinnzmr8Fc1KNIwBRNBc95XC8K2ACSLIwBqmjv1
	 cvWjKXwOrR7oJbg9oAmUys3ksNY6xBhJ2lN7YMhWgeJ2RF3CU09r4wizjsH69RHbZIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b="JushFa/O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.48
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011048.outbound.protection.outlook.com [40.107.74.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1052606A31A;
	Sun, 27 Dec 2026 15:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1052606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=JushFa/O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gOYK6dEoVYRwPRa5keHB0gIA35aln0CFJNWDDANOzQCVphlMPXATlZrZK53UftUK/nyHvUK3vvPjM+A93ytjOKrbaN2JI6eiUYEfJOTHbMmHemkf7LuLF0dt/QgJ6Qsv2KYTMiQxOvURIorjR6Jkh+sTBf+cBlvbgS8YYA8eE001XOpGgwZI/k0dUlsyRapC5nGl6TNWwpAd45BmJG+6/8H9iIz+9qQkWB0CjascSTLdanRS4GTCRDmScska2nBj0WXPjzJ2Xq6TedsSvCizpPg3leJo9NpKlXEpAFQtDLxitPlRF7UKoXOUkTxyQFmMyhMYnxVzkozf2KJj8FQFCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wvdkACHIRLOJ87WOqLrzHkz4F2TpV5+GI+et4GzuLqY=;
 b=qy7qBc8evHLzowh1hHzSDFQ8am/nSSyyn85J40LHU/5n4RShI++jALQ9qfTD7Nsswz2wFcrTuycW7e9DZlf58+bC3kIQsNklbwTQ4oWYmjW0ymsK7jCsOkblLLXfSjmpo9P59r4x6VyfixODDI6cbksSXPXHUS2Sysc67jRtNjAONzGU8vO0uIqOzryGN29w7em9UEjvAX50MfYXtyS57ZOM6xc+ZtQLaUZi9vccjb9eUDQbnaekBLn9fXN+XnSuQY/3Df4lI06q102I+dAiO6s19XMMtuMrcpi6ZgQ3ZuaNZM/WQhHheciuv6RTbNaJXhx6zkQuIF1rUZXqJxfBfA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wvdkACHIRLOJ87WOqLrzHkz4F2TpV5+GI+et4GzuLqY=;
 b=JushFa/OQ5A2eGTUFsVTZ7eEPS7+rhYgDDgpRkiODMZbg/Z/fWDuMq4QSmKpizZbnG37oFCrdKgVZ+15rEYw+Jwx6oocf5QV4mI1KFhBBRRW03Fr3jjXnbL0c1il1yXnCM9HQT+wFkAw0jeq7sRQgGnwCKf3TJiiDWEgvNjdIvA=
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com (2603:1096:400:e0::9)
 by OS9PR01MB160566.jpnprd01.prod.outlook.com (2603:1096:604:54c::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 15:51:35 +0000
Received: from TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f]) by TYYPR01MB6603.jpnprd01.prod.outlook.com
 ([fe80::145b:b854:162:2e7f%4]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 15:51:27 +0000
From: Biju Das <biju.das.jz@bp.renesas.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, "tglx@kernel.org"
	<tglx@kernel.org>
CC: "radu@rendec.net" <radu@rendec.net>, Prabhakar Mahadev Lad
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
	"linux-renesas-soc@vger.kernel.org" <linux-renesas-soc@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"dinghao.liu@sdu.edu.cn" <dinghao.liu@sdu.edu.cn>, "guoshanqing@sdu.edu.cn"
	<guoshanqing@sdu.edu.cn>
Subject: RE: [PATCH v2] irqchip/renesas-rzv2h: Clean up IRQ domain and syscore
 state on probe failure
Thread-Topic: [PATCH v2] irqchip/renesas-rzv2h: Clean up IRQ domain and
 syscore state on probe failure
Thread-Index: AQHdlfct42/l4PSlekSJhI508Fl8IrdxBzng
Date: Sun, 27 Dec 2026 15:51:27 +0000
Message-ID:
 <TYYPR01MB6603DD3592ACF29987844D158623A@TYYPR01MB6603.jpnprd01.prod.outlook.com>
References: <20261227114102.1498455-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261227114102.1498455-1-liguangshuo@mail.sdu.edu.cn>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYYPR01MB6603:EE_|OS9PR01MB160566:EE_
x-ms-office365-filtering-correlation-id: 2bc4499d-e379-4663-5187-08df643144ad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|261026140227099003|261028144727099003|261026121527099003|261102123227099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 0iZDrUFQGuVSIQljdR0uBMAG2Ipi1uW9dUk7Lyw9lQ/p0XaSUy9AIR1SLhpSyWc1J3aHdizgnvafukcvYGmltar4MV83He5ujsSwShQjMTDuOJxB0LRfkxnSau0IuxwOB7E5l+UZ9incbvUUSqwGwGCUxwFYGkz6DoBBYSXdIYKgDFqbFWvvVRGq7nC+OrWDWRkfPn/vR5r8EtKl/hOd8PfWUEdjBeOu8IODWn4wactD7hzOd94m0PIHiIWoxasaN6/KlIFKtrHSu7blh9mh1oP1JPE3YVKPvPA9a+uK+fgjhOdvSriGI20oooLoFlJousTxb0zMx9XpLdQJjhlvH6EqGb9rL6E3YGLkPLd01FwWygBj6SS+eKduzIVgjRALqVitHu0N3RYRYEgDAKhFx3SowW0EcswFicXVgFUahsrLisOxvf33eM5XMeOmtNU3Mg749KJg/ZYlIzbnmT0owhubd7i5plX6V1eA4Lx2HA4B4XgZTlhS/MzLWY6F86B9fQo1LdepyAOmeujsmtzzWwKDoBSUX0tshvqodhXyToju9fWhL+ANX6a7j4FsKGpKegVwi1KaTfC7nWjLMloswMpGJb+lG5BzvSN8RZMIz5VrMgcVx9DaQx3LnsstARdp5PfUgTlCJIVe5Z3qC5xKYhKNEXhhqlS1qga+uxD0e3u0dGf5I+bp9rq6HpiA/HQ9+XAD8Xx5HZLOK7SJMTpbwLkMsLCGYxtWM7XU/dCU1oQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYYPR01MB6603.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261102123227099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ycAfp4pfm9YBXYmMXxRmQqK6ZC8FOfCM24YCMP/2yWrrok3fBYkKzswvQWse?=
 =?us-ascii?Q?yEq+78ujDcPkLPhaMlyi9no+9OiIvxhLln1sFZlQu68XMfKhxdc5NSeBH97E?=
 =?us-ascii?Q?6a56OD1AfiTbuNYNa0MAE9F1386jQ2E2dHBeNm98A+9s+imNUuKzWhATzLEe?=
 =?us-ascii?Q?A596YOaz4V7TPiVqZypMpEYekv7Uozscg1IvpYEytQkI4eGxYLhPg/jyPKkm?=
 =?us-ascii?Q?vuWb5tcY9d5sdV5seE+D/B2mSQkDEnVEPnMF27E9fj+hcNe8NjHW6lP8ae7J?=
 =?us-ascii?Q?csqc6Hsv8k1MI/bdEJbnv11382ciCKMG3NbsN3LUv17/y27HL5No3g/3RB4h?=
 =?us-ascii?Q?7ijTLZ3gO1NVScAJyy3OO7a5+5p0W/BwVfFrqMipm/tZqefzsF+CAx+tYiMW?=
 =?us-ascii?Q?nvcHZ6TvRlvGvtfvxqxsomEoZTTU1kcLcra1coEV+GBakaPkS89PlBOAGRLr?=
 =?us-ascii?Q?lKfWQJ5w0atzFp4kHbmmIJIIjbgcjcG5Hcsah4REPBaA0Sq7W/lRYyQRyLYd?=
 =?us-ascii?Q?rK6q/EzGjTH2zmAsiHSFm8sDhaQNetTSbeTlG2gxH1no9SaxAuwsVFVrkcxy?=
 =?us-ascii?Q?b5i6s5ypC5qfcATTWr+vtvqevaPAXJztSXW/iE4xbn5zkE/2zw537iIjFAJL?=
 =?us-ascii?Q?8aqTegbtPDClzw9cnP7gWjNAv3MEsu0Gob9kVAyUl8aJUPDUKKlupecNLWSr?=
 =?us-ascii?Q?SMiTBbHbXQFXWbWT6TnlptU4cixeoZo1rlAUZ8E8E9qfkkDAMit0UiDq95wS?=
 =?us-ascii?Q?oPYqQc4U39cwKnH+HdrSBgC+CLWlX1JVCri4l6tGhXnVYBjBkevzszuPm0aw?=
 =?us-ascii?Q?G3owVG1shfMqQRDkpE8EBHnS7kO3lnNCIKjtVigHU/UTZVNiAtCOjEWZ2mK/?=
 =?us-ascii?Q?QA4xpdnCOQQwoT+BL17HnmgiouSx+UusIpzCE5IWTeZ5Sr+/uVRXZshY4/ql?=
 =?us-ascii?Q?9KsEwWeiLgUvvX1t3258TNfIlwnPvNxN/jpxCpsnC+gFlt301OjvnO9yng9t?=
 =?us-ascii?Q?G4xYkL7IylOfAilF7gBwX9DEf2FJ+/vTZxUN40b2FSOlc9WRfctjI5IzNtXI?=
 =?us-ascii?Q?rrOtKBMesW+y89V4gm4BLRIUL4YdUEFuA1dJYHx6Azg24f96ulRfdOh3sP/e?=
 =?us-ascii?Q?ctRgnM3hbh+LrhxGQ7L41+oNkt1vUNgdXHW43yf/0S1hLLy61ycP6n9N4FNJ?=
 =?us-ascii?Q?n9D3Grr8Cploft5jPNa3H4AX+Y9gduT0xe0j7WkD/j8kFelPg+W/CBGK362n?=
 =?us-ascii?Q?JvESik0txdS9EO+mgnXiEzcfxfzgzCuTfPm+wjjQ2TN640h9aushwGjiXh5i?=
 =?us-ascii?Q?BPD5GlwaZqdjyG8qhoXjj37w3pzFXxnSEB4wY5HEruv6+n2ooEjJ9c2aT1V2?=
 =?us-ascii?Q?2YHgSF7E4i1BTu9PeESsrygXdF9FavtAJqsayoBHHM+0vEDRDorQZyaZVeKR?=
 =?us-ascii?Q?p8+ZZ/UYbhr9LkMc3x4/pQr6qc7alVv27DUBgubIkIvjLSfddpvQAoCxTRSo?=
 =?us-ascii?Q?31RSTevdU0ujjdT7csOIll249LP7vlEDTZ29IqS27fK93wSq9/uHw/xK1dsX?=
 =?us-ascii?Q?6FO9C1pCgFsEk39yQmH5CdHvXRgv2xLzVbeOxjeko2SfyeHyxTsJLwzfvEEF?=
 =?us-ascii?Q?Aq8QTogTrLqJcTCNMbanjpn7SWl1n+P27ITPY00GbDpB0ODvY+hFmLkX39ZT?=
 =?us-ascii?Q?0NHbfaliAd/hez3pkxaC7/MZzbm21BQmgooc7mUlkTGw/BEAiiBtDoDtZnJ0?=
 =?us-ascii?Q?k9zSLz0aqw=3D=3D?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bc4499d-e379-4663-5187-08df643144ad
X-MS-Exchange-CrossTenant-originalarrivaltime: 27 Dec 2026 15:51:27.7752
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ydqcMCsupJlb2sUkdr2LX1tz8pFpwhGAnLKH2fBDwcqIh5j4naPs2maHxUfIfPM1D7kCQd5vSfuHK/VV+mLJPRKMQRXVazfRhD1L8J7FvlM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9PR01MB160566



Hi Guangshuo Li,

> -----Original Message-----
> From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> Sent: 27 December 2026 11:41
> Subject: [PATCH v2] irqchip/renesas-rzv2h: Clean up IRQ domain and syscor=
e state on probe failure
>=20
> If rzv2h_icu_setup_irqs() fails, rzv2h_icu_probe_common() releases its de=
vice-managed private
> state and MMIO mapping while leaving the hierarchical IRQ domain, any alr=
eady created CA55
> software interrupt mappings, the global rzv2h_icu_data pointer, and rzv2h=
_irqc_syscore
> registered.
>=20
> Because IRQCHIP_PLATFORM_DRIVER_END() already marks the built-in driver w=
ith .suppress_bind_attrs
> =3D true, teardown is only needed on the probe failure path. Unwind any r=
equested software
> interrupts and dispose of their mappings on error in rzv2h_icu_setup_irqs=
(), remove the IRQ
> domain when IRQ setup fails, and publish rzv2h_icu_data and rzv2h_irqc_sy=
score only after setup
> succeeds.

Just a question,

When this driver fails on probe(), what is the expected behavior? Is it a r=
eboot required or
Linux tries to restart the driver. If linux tries to restart the driver the=
n resource
Cleanup using devm make sense. If it is a reboot, then why do we need to do=
 resource cleanup
Using devm at the cost of memory?

Cheers,
Biju

>=20
> Fixes: 61adc4813d67 ("irqchip/renesas-rzv2h: Add CA55 software interrupt =
support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
> Changes in v2:
> - Replace the devm_add_action_or_reset() callbacks with explicit error
>   unwinding on the probe failure path, since IRQCHIP_PLATFORM_DRIVER_END(=
)
>   already sets .suppress_bind_attrs =3D true on this built-in driver (Rad=
u
>   Rendec).
> - Re-mask CA55 error interrupts and avoid publishing rzv2h_icu_data until
>   rzv2h_icu_setup_irqs() succeeds.
>=20
>  drivers/irqchip/irq-renesas-rzv2h.c | 81 +++++++++++++++++++----------
>  1 file changed, 54 insertions(+), 27 deletions(-)
>=20
> diff --git a/drivers/irqchip/irq-renesas-rzv2h.c b/drivers/irqchip/irq-re=
nesas-rzv2h.c
> index 806be528b6d4..0be816ddac16 100644
> --- a/drivers/irqchip/irq-renesas-rzv2h.c
> +++ b/drivers/irqchip/irq-renesas-rzv2h.c
> @@ -793,14 +793,17 @@ static irqreturn_t rzv2h_icu_swint_irq(int irq, voi=
d *data)
>  	return IRQ_HANDLED;
>  }
>=20
> -static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq=
_domain *irq_domain)
> +static int rzv2h_icu_setup_irqs(struct platform_device *pdev,
> +				struct rzv2h_icu_priv *priv,
> +				struct irq_domain *irq_domain)
>  {
> -	const struct rzv2h_hw_info *hw_info =3D rzv2h_icu_data->info;
>  	bool irq_inject =3D IS_ENABLED(CONFIG_GENERIC_IRQ_INJECTION);
> -	void __iomem *base =3D rzv2h_icu_data->base;
> +	const struct rzv2h_hw_info *hw_info =3D priv->info;
> +	void __iomem *base =3D priv->base;
>  	struct device *dev =3D &pdev->dev;
> +	unsigned int i, swint_cnt =3D 0;
>  	struct irq_fwspec fwspec;
> -	unsigned int i, virq;
> +	unsigned int virq;
>  	int ret;
>=20
>  	for (i =3D 0; i < ICU_CA55_INT_COUNT && irq_inject; i++) { @@ -811,14 +=
814,19 @@ static int
> rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
>=20
>  		virq =3D irq_create_fwspec_mapping(&fwspec);
>  		if (!virq) {
> -			return dev_err_probe(dev, -EINVAL,
> -					     "failed to create int-ca55-%u IRQ mapping\n", i);
> +			ret =3D dev_err_probe(dev, -EINVAL,
> +					    "failed to create int-ca55-%u IRQ mapping\n", i);
> +			goto err_free_swint;
>  		}
>=20
>  		ret =3D devm_request_irq(dev, virq, rzv2h_icu_swint_irq, 0, dev_name(d=
ev),
>  				       (void *)(uintptr_t)i);
> -		if (ret)
> -			return ret;
> +		if (ret) {
> +			irq_dispose_mapping(virq);
> +			goto err_free_swint;
> +		}
> +
> +		swint_cnt++;
>  	}
>=20
>  	/* Unmask and clear all IP/CA55 error interrupts */ @@ -841,14 +849,29 =
@@ static int
> rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
>  	fwspec.param[1] =3D IRQ_TYPE_LEVEL_HIGH;
>=20
>  	virq =3D irq_create_fwspec_mapping(&fwspec);
> -	if (!virq)
> -		return dev_err_probe(dev, -EINVAL, "failed to create icu-error-ca55 IR=
Q mapping\n");
> +	if (!virq) {
> +		ret =3D dev_err_probe(dev, -EINVAL, "failed to create icu-error-ca55 I=
RQ mapping\n");
> +		goto err_mask_err;
> +	}
>=20
> -	ret =3D devm_request_irq(dev, virq, rzv2h_icu_error_irq, 0, dev_name(de=
v), rzv2h_icu_data);
> -	if (ret)
> -		return ret;
> +	ret =3D devm_request_irq(dev, virq, rzv2h_icu_error_irq, 0, dev_name(de=
v), priv);
> +	if (ret) {
> +		irq_dispose_mapping(virq);
> +		goto err_mask_err;
> +	}
>=20
>  	return 0;
> +
> +err_mask_err:
> +	for (i =3D 0; i < ICU_NUM_A55ERR; i++)
> +		writel_relaxed(0xffffffff, base + ICU_ERINTA55MSK(i));
> +err_free_swint:
> +	while (swint_cnt--) {
> +		virq =3D irq_find_mapping(irq_domain, ICU_CA55_INT_START + swint_cnt);
> +		devm_free_irq(dev, virq, (void *)(uintptr_t)swint_cnt);
> +		irq_dispose_mapping(virq);
> +	}
> +	return ret;
>  }
>=20
>  static int rzv2h_icu_probe_common(struct platform_device *pdev, struct d=
evice_node *parent, @@ -
> 856,6 +879,7 @@ static int rzv2h_icu_probe_common(struct platform_device =
*pdev, struct device_no
> {
>  	struct irq_domain *irq_domain, *parent_domain;
>  	struct device_node *node =3D pdev->dev.of_node;
> +	struct rzv2h_icu_priv *priv;
>  	struct device *dev =3D &pdev->dev;
>  	struct reset_control *resetn;
>  	int ret;
> @@ -864,17 +888,17 @@ static int rzv2h_icu_probe_common(struct platform_d=
evice *pdev, struct
> device_no
>  	if (!parent_domain)
>  		return dev_err_probe(dev, -ENODEV, "cannot find parent domain\n");
>=20
> -	rzv2h_icu_data =3D devm_kzalloc_obj(dev, *rzv2h_icu_data);
> -	if (!rzv2h_icu_data)
> +	priv =3D devm_kzalloc_obj(dev, *priv);
> +	if (!priv)
>  		return -ENOMEM;
>=20
> -	platform_set_drvdata(pdev, rzv2h_icu_data);
> +	platform_set_drvdata(pdev, priv);
>=20
> -	rzv2h_icu_data->base =3D devm_of_iomap(dev, node, 0, NULL);
> -	if (IS_ERR(rzv2h_icu_data->base))
> -		return PTR_ERR(rzv2h_icu_data->base);
> +	priv->base =3D devm_of_iomap(dev, node, 0, NULL);
> +	if (IS_ERR(priv->base))
> +		return PTR_ERR(priv->base);
>=20
> -	ret =3D rzv2h_icu_parse_interrupts(rzv2h_icu_data, node);
> +	ret =3D rzv2h_icu_parse_interrupts(priv, node);
>  	if (ret)
>  		return dev_err_probe(dev, ret, "cannot parse interrupts\n");
>=20
> @@ -890,24 +914,25 @@ static int rzv2h_icu_probe_common(struct platform_d=
evice *pdev, struct
> device_no
>  	if (ret < 0)
>  		return dev_err_probe(dev, ret, "pm_runtime_resume_and_get failed\n");
>=20
> -	raw_spin_lock_init(&rzv2h_icu_data->lock);
> +	raw_spin_lock_init(&priv->lock);
>=20
>  	irq_domain =3D irq_domain_create_hierarchy(parent_domain, 0, ICU_NUM_IR=
Q,
>  						 dev_fwnode(dev), &rzv2h_icu_domain_ops,
> -						 rzv2h_icu_data);
> +						 priv);
>  	if (!irq_domain) {
>  		dev_err(dev, "failed to add irq domain\n");
>  		ret =3D -ENOMEM;
>  		goto pm_put;
>  	}
>=20
> -	rzv2h_icu_data->info =3D hw_info;
> +	priv->info =3D hw_info;
>=20
> -	register_syscore(&rzv2h_irqc_syscore);
> -
> -	ret =3D rzv2h_icu_setup_irqs(pdev, irq_domain);
> +	ret =3D rzv2h_icu_setup_irqs(pdev, priv, irq_domain);
>  	if (ret)
> -		goto pm_put;
> +		goto err_remove_domain;
> +
> +	rzv2h_icu_data =3D priv;
> +	register_syscore(&rzv2h_irqc_syscore);
>=20
>  	/*
>  	 * coccicheck complains about a missing put_device call before returnin=
g, but it's a false
> @@ -915,6 +940,8 @@ static int rzv2h_icu_probe_common(struct platform_dev=
ice *pdev, struct
> device_no
>  	 */
>  	return 0;
>=20
> +err_remove_domain:
> +	irq_domain_remove(irq_domain);
>  pm_put:
>  	pm_runtime_put_sync(dev);
>  	return ret;
>=20
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
> --
> 2.43.0
>=20

