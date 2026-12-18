Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634783;
	b=bZnSKi93tHvidht1fUAFNfsoNvT/kirr2W1qW87IOK1MEyWN/IRBbTkd9/KG3dT1ccKN
	 z6ZJb/ABxWQBU6P7RfMgQHpOz1fcI7OrdaVql1j2NpxQ2nEral2LKGP3pSXESRudnI3FF
	 naA984uRuo8Gr7alBisZLbwMyk493b6n7816/IMSHCiy6e7L2wlfooyDlR5+hdpqs/zxl
	 Gf290z3o8LfYyL+4pU6GDgsZ8E1ktxqtTqGQtNDewv6OwClgRhwbpn35x6KfB6apIXHXi
	 D+WddaIXtkYngeSoK6oumKTeXx5oSUlUVr6qv2oPDy7wTZbKs86wFE69DmzO3H5fJ8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634783;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=Ll8ESGrnRMwuO/o5eVsui+Flg7cWNRf1fRKA54Y5rpU=;
	b=zMPGkd/3WT0ochT1j9Kk+kaPkm2roFgmsc1gCHPdUn3ofX9ekDagpCd5l+lGr7dhn513
	 9Okw+Rua0py6e8haqtTZdq+Nuoc5re/j2Q7+VZceRD2gDB1qIqtMkDuQUERvp+kHr+oCx
	 W6/7ucHffbnjnfa9wPfX2oY61bIZ5P1gguN4nE1j0XzaI/zScII9GTi3be0sqnj3HnFuj
	 xirZ+f0KoUyqcjeSL9gRbJgZb05wddF0mAWHT11lUmsE8gSSwDOoZtdXixSyK8OmCtGEX
	 GKhtUwUfJIvBa5uaxPsT7Dzw0uw/5d5cvHQ4Vaw80fRORvVH/v7e6/jl9mU7osI19gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RlTT30mg;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=B2QSWV1N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55983606A333;
	Fri, 18 Dec 2026 22:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55983606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=RlTT30mg;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=B2QSWV1N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Ll8ESGrnRMwuO/o5eVsui+Flg7cWNRf1fRKA54Y5rpU=;
 b=RlTT30mgeSl8uq2m6m5h4MUH+vRJWi84ooZ1km1FTXqSbMWDNAOzsLZ8gb/dV2+DcFsCIdvoJJl8V7QmuTi/rsvZ1WHuUHcElbp7o+gQn4qKDAYjaJCJuSwlMwROKOU1HZsF/xZFbXqlXk0VDWGsbZXiNodUKlzRkQux5FeSFBDwmJ3PzOW1y16qT1317vL4AEVThQ+UlEVSmk/NjuXL8kKA9kG500gx0CQjTSOJ+Ni+0OKSFfcF0d8Wr9KJ0yupQghr23BJh6EYHd2x3QlNt9b4Puc8yeDYla+3y2H958ymceXZiEdl88/N2fJuKf2ktGqKGrr0Yg4vKBh5cPezTQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11022089.outbound.protection.outlook.com [52.101.53.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 5513028005D;
	Fri, 18 Dec 2026 22:59:40 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mowgh7uIcuJUJXlLBcL/ld6o5CRIiOHwDXds0NOMXft4VB6VtuTNv3Ux2ZuZ9T377+/aJW1YNUm2qJTsJgS80KLDL7SSioUyOyLAYBKOc/i3ZkgqfdabvKCzjXfGebnn7CGHVX0dFi4tridTef5wrh4cYz81XJAhLBKM4h+d6TkTVlFywGMGwvj+Izk/Yio3Z5ka7wlerJ2WS4qq5Jt4eJCyktaYmZBCOU2CAzISNs220yFW91VKC9+5VcZCALT7KNMp8xgYl08msIBDYa/2TC4IP/QZg86sAH1bzVPXvgQ+/Lan81oVuiKjJ+degSHRGTtuwm564brilsQi3jbETQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ll8ESGrnRMwuO/o5eVsui+Flg7cWNRf1fRKA54Y5rpU=;
 b=wOyYILGQ76ZJUqjXaoSNyjRhXvIVx3/PcewU2WwKmcHNkkM9k5dRt4R0SO7X24rDKswvkL1QQ20TkkSAytoCBCYMeHUj3fIfDOxdJSRqrzs9aFB7ytWWdPTP+5sNQmnYOePMa3ThfF2wa7JMxy8ZOlJofp2HDGfDtJKg2UVMG7wY33VD39u7aU8j3wcLipuB18nfBfMmov+5fJlnglUh1rSWWr3MKYS2G1CattUYL9idxHxThXw12lMIxaNmRa8DEJSZvNQrAL2EHBU1+hW1Z+X/llQco9wTUQeVPh3rs4GrKxaeIPkA2WzMiwSWY58RSyDlGiCqqh+br1fT/u/XAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ll8ESGrnRMwuO/o5eVsui+Flg7cWNRf1fRKA54Y5rpU=;
 b=B2QSWV1NOTv273WFmehkOpx7Y/6brX6TIulrliJPadkKC3B9jnhM6XQw/DR3OlzpuV1qrG6TNOj+FpTNSUEg66ZPSogRiyTeakw9A9AaB32UHfmAWxo8F6C/sxdbZP1RaNrBmCa36giaA5zT7fhfVeaH4FIvg2SVgSjQmmWWVCwJvZ6XqA7/uYzBe4tPDjdqqNOjc3pxC0NxorjotYgmlB1dLx5SjAslvPhgCBqdOWpOXkRU+a/PUt/9uhLueSgoJwNnSkB+6mHs35tRvDjSCOb3PiRM/FEtnRym5xG2FQ+C49Us3G9jMkwdhX6ty1JTG6TYb2KSrSUbIMi3Iz6HBw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:35 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:35 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "davem@davemloft.net"
	<davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
	"horms@kernel.org" <horms@kernel.org>, "willemb@google.com"
	<willemb@google.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "corbet@lwn.net" <corbet@lwn.net>,
	"skhan@linuxfoundation.org" <skhan@linuxfoundation.org>,
	"rdunlap@infradead.org" <rdunlap@infradead.org>, "donald.hunter@gmail.com"
	<donald.hunter@gmail.com>, "lgirdwood@gmail.com" <lgirdwood@gmail.com>,
	"broonie@kernel.org" <broonie@kernel.org>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH net-next v19 10/13] dpll: sit9531x: implement output pin state
 on a DPLL
Thread-Topic: [PATCH net-next v19 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
Thread-Index: AQHdj0Nx2wuswPFv2UujiM0NvfcD4w==
Date: Fri, 18 Dec 2026 22:59:31 +0000
Message-ID: <20261218225925.63198-11-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB6205:EE_
x-ms-office365-filtering-correlation-id: 3bc54281-ee2e-4e1c-d64a-08df5d5a9608
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261009221227099003|261026121527099003|261021123027099003|261022075727099003|261102123227099003|261022105027099003|261009223027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 vDphOEIi9POl0xl0gK8stD6k57WV/WMVeDJ7thhybD1Zc1NJ/v6qh8OVCEOUSRZa1SFdywnYxF/FFS5KcwoToD6yJ2BsXec06QwIwUlCbVHzQEtoupaVGmsSfQBD2XvuI8RAr8ruNYfyW3ApDs7cnX196prmDgxtY2rqQS+1tuzw6xiw8UT4SwILfGZ5E8bhSJvZQe3DUSfJupW2o1Mh09VMqfA8eBkLbQpnyjbCrKoHllgOgUu78jT6KGXVQ3+m5IPixMuS1qtyB4zEEChW8LY6wfqpct5fuV5PYkG7yCR0Uq+8eCCPpTttsfcbavqXyBLc4wkYAg5vb/r+9CuXG5OdU8a0bjolLog17PmrV2krBY5cya09M5nM7mSlrQldkz2jtpysNs5d8oG9S0L0WdRLKUE9m8inUmotLINqqNjTh3oJLkBfbZ08lqkTaqY+2vnY6Dg6Wh5jISZ9i/4+hd72o0TeuaKa4irQTNi+sL1ry/p03Y281XtWJmtW99sBC91c+ykmJa3IXD/vDFEVQlA5U9z0AdsyPCqAUuF4LFm85sRAWmpTKGsi18/37Fa5Fk4tPpSQgKWiWZx/ae+58svDQB2iuKzxkwMFaxlS/qjsA58PmRB+HPN/AWk3qpnCHnYWGwJ8pOU9GGvyQVa1QFY4hSNxNvs4W+E/4HLQORey/D4i73VVdr7zfK9Wzj7oFDRBDgS/NeGUJ7rgw4RuxD7OzCE3mTpzQjypT3YUsoc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261009221227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?4nCk1Ar68xiJqWcK9rpnOu08yx/YrASE8V5+rHWpcdTntZLNcBdCTvMISP?=
 =?iso-8859-1?Q?MhPezZUE2Kq8gODN3yrwM8qw4Hg6KCWVJUq/01IylkKKtltnjb8lO16sor?=
 =?iso-8859-1?Q?DgeJumBVcT9Bu9yvcqD8RSGYJSA+Z9eH90kgu0xiuyFFbXuvaBWIhyM1FJ?=
 =?iso-8859-1?Q?q/scmL10O9VvR6HwPE4LpGsvD88La8PuoCnBU7EYbKSuIZt8/RkmkSIXDj?=
 =?iso-8859-1?Q?UH7mo9it1Zv+3hZTNl3iQkLHf7MwFkrie7qV418optJgjG+1Ptfn2C9Dhy?=
 =?iso-8859-1?Q?bJa05XGc/AEU+DSWesBm7ELcb9rwGmnjMVshyUjEJDWH4SvnPEmclsdCeL?=
 =?iso-8859-1?Q?gJYi6u/ecIjXbG1q73uYGUqwAmudhJzlqnFe7S6zBUBAL38utt4pwkD7MU?=
 =?iso-8859-1?Q?xgDp6lYxG8CmK178OrkSLo+G0hkfgp9OU5RH06MYYermMi5b+ky794ybMQ?=
 =?iso-8859-1?Q?OO038sR2YVDfcozfPs5r2TrNp3Du6A4Zl6db0pnNmuyurFsn/TqIr8cYNO?=
 =?iso-8859-1?Q?cvmKLWqwiwgezm+GzkLz2t77I1lknpfCylvtVOi2c0NHNkIZwd9ntyfUbQ?=
 =?iso-8859-1?Q?2+1s/Klx9TAy/OgBXTeK3HAyBfcLfXrCep9BeSdNSR+tQjLcJ6rAXbGXrE?=
 =?iso-8859-1?Q?6M7p7W4ft0j1EZIzZTm0/InmpNw1h+/NIOrodbyY4IEIIi0TUlMbs1nM6b?=
 =?iso-8859-1?Q?GadU4g5+WH2y6yYLz8wdT4zRfwNCO+vzxTxLDhyzHrkYFcTKdjOMfXwBZA?=
 =?iso-8859-1?Q?4i6/u9nKUCYWe+sOiHPlVxJXe17sQSArS/RjJetdCMidwNsvRm1qGUNiTZ?=
 =?iso-8859-1?Q?FW0nwMi8FtC6yC4YPCdi9JsDmTrojI1k6VRZACvtsr9b0M1gHPq7CFvc5f?=
 =?iso-8859-1?Q?5EGTAR9hr3AtHE6vpLRkq2iSveRVvAvxmrsTsMvthM1d+Fz+c9eC1vacX1?=
 =?iso-8859-1?Q?gEtgMjVDQU297bEN581pg/K99jBrhNuAw2wua2Fy/rPwpIYMf7DdWY/U6o?=
 =?iso-8859-1?Q?Obgg+maU7zAz9NnsjIBkEbrFvXnyVisVtzBArrZ/3ASPT30FqpMGVN4A0L?=
 =?iso-8859-1?Q?zQF8P9dxVrD5noPaTqBSFTmVC9LccpFiw0luAkHikg6hoB/BMx25hFLXgu?=
 =?iso-8859-1?Q?pt7AswuytmCMsitQU5FLSDdVNEuBEzmrspsRGwn0XlKD2iQ4Q4j5jl1K4+?=
 =?iso-8859-1?Q?Rsu6XHFl39/8Af3ntBSbuGxxWpOCwZITGlnzVMg2jzQcRwfWWZbXzhG2zI?=
 =?iso-8859-1?Q?ldA+AjmoagndKbYES+Ad1w0N51MvURD4M5IQJ3FVnxFuT8Ust1WTDEejoe?=
 =?iso-8859-1?Q?3x67hm2NPyLFkxwgnSiP6H7R/SbCQbLdxBm1LJKrlxK3fkEbbwYix8eTv/?=
 =?iso-8859-1?Q?ti/OVFe9PSvyyJFudviRPI41RN5nmr2/2NaWRedTyCz952epVrhSReA+S+?=
 =?iso-8859-1?Q?TToTxVs7n43dPFEABQGTfhyhZcbNgbCj0S0b6/WRCNJm+LRgXaYoBjMIYW?=
 =?iso-8859-1?Q?doBPI7DtzAM9lNqOhygh+53Vy6br72NjhOy1TawhVklx5j+IYyeaANkmbF?=
 =?iso-8859-1?Q?JOxiQ2v3VD8OloGqvD7VXyW9AvhlwAePDmvPipFKnCHDGO0qSYYFojO8zu?=
 =?iso-8859-1?Q?CbWyKHl5OWizA6naiBazKcjeAB7Vyeu7ek6NfqVQA65n6PK73QU891XIsZ?=
 =?iso-8859-1?Q?f7OkuijlYN6BvQOgmTac3KmAyFNeedADcE8Os0tn6WRhZXa9VFDyp+H114?=
 =?iso-8859-1?Q?5HZLEnHd6cuAjX48oEZORvXqizuUPBfYLg4IiVaTse6x3L?=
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
X-Exchange-RoutingPolicyChecked:
	TYI78RlySjMPjsfI3n42UK3lCVYuVx2e6zeBnQbjOy5YRyUZTbfaK5JeyieVodJRLkTHjUXo4y+CRxm6oo1SEIN+DBU6+ozofSLQ5t+7fSWJZLTHW6ZEXhHxGJ0Ch4x/f88+ARiKxz+6Ksiv0IVgoB/aLsNEVksW81ab0IYV/OYHj+f1+slxJFloqjlvLQx6Imgo9FFOKduqxmo6JVJoiN6p/pSehLvWSHRupzgtSgX1HWwodrGgKdSpD5OenqsMwtJgapogxmL0MAG0q0sP1eTN7RokPbByYYehmaQPUFVHNkQXtRv9OyK8SAt/9Tou8rmI/fuVyRkr0G4AjAbTUA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bc54281-ee2e-4e1c-d64a-08df5d5a9608
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:31.9241
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iH8jCfnaWae9DS99aAEECG2Sz5dh7VqvB0Fr77aUE8I/heUaJqAzZ9M9LWlC01j9x59HP5kYpCm2XV7dh5BaNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634781-ZypE2jhXytmM
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634781;ZypE2jhXytmM;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
An output is CONNECTED while it drives and DISCONNECTED while muted or=0A=
routed to no PLL. Output pins are registered from here on, so their=0A=
frequency get and set reach userspace. A failed set notifies when the=0A=
rate moved or cannot be read back; the poll notifies a rate a get found=0A=
stale and retries a failed notification.=0A=
=0A=
A mute forces the slot's Hi-Z pairs through the Page 3 debug window and=0A=
leaves the divider running; the force registers are outside the NVM, so=0A=
no programming directive is written and a mute does not survive a power=0A=
loss over suspend. Probe records each pair's override, and an unmute=0A=
writes it back. A CMOS output on both pads is reported muted only when=0A=
both are forced off, one on a single pad when that pad is. A rebind=0A=
takes an output with every pair forced as the driver's mute, so an=0A=
unmute drives every pad.=0A=
=0A=
The programming state of the previous patch now has one exit, also for=0A=
a failed entry: it locks the output loops and closes the debug key, and=0A=
the poll and removal retry a lock or close that failed.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 366 ++++++++++++++++++++++++++++-------=0A=
 drivers/dpll/sit9531x/core.h |  26 ++-=0A=
 drivers/dpll/sit9531x/dpll.c | 181 ++++++++++++++++-=0A=
 3 files changed, 486 insertions(+), 87 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index 47983962b33d..679a55138c87 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -378,8 +378,9 @@ int sit9531x_input_enable(struct sit9531x_dev *sitdev, =
u8 index)=0A=
 /*=0A=
  * Output Hi-Z control: each slot has three force/state pairs on Page 0x03=
,=0A=
  * for the differential path and the CMOS OutP and OutN pads. The tri-stat=
e=0A=
- * buffers sit after the output driver, independent of the pad selection.=
=0A=
- * ODRn_MISC0 bits 3:2 distinguish a CMOS output from a differential one.=
=0A=
+ * buffers sit after the output driver, independent of the pad selection, =
and=0A=
+ * a mute writes all three. ODRn_MISC0 bits 3:2 distinguish a CMOS output =
from=0A=
+ * a differential one.=0A=
  *=0A=
  *   slot 0-7 :=0A=
  *     DIFF 0xF2/0xF3   CMOS OutP 0xF8/0xF9   CMOS OutN 0xF6/0xF7=0A=
@@ -479,17 +480,30 @@ static int sit9531x_hiz_pair_forced(struct sit9531x_d=
ev *sitdev,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/* Check if the mute state is read from Hi-Z pair @i of @out */=0A=
+static bool sit9531x_hiz_pair_used(const struct sit9531x_out *out, int i)=
=0A=
+{=0A=
+	if (!out->cmos)=0A=
+		return i =3D=3D SIT9531X_HIZ_DIFF;=0A=
+	if (i =3D=3D SIT9531X_HIZ_CMOS_P)=0A=
+		return out->cmos & SIT9531X_OUT_CMOS_ENP;=0A=
+=0A=
+	return i =3D=3D SIT9531X_HIZ_CMOS_N && (out->cmos & SIT9531X_OUT_CMOS_ENN=
);=0A=
+}=0A=
+=0A=
 static int sit9531x_output_forced_hiz(struct sit9531x_dev *sitdev,=0A=
 				      u8 out_idx, bool *muted, bool *part)=0A=
 {=0A=
+	const struct sit9531x_out *out =3D &sitdev->out[out_idx];=0A=
 	struct sit9531x_hiz_pair p[SIT9531X_HIZ_PAIRS];=0A=
 	bool pad_p, pad_n;=0A=
+	u8 keep;=0A=
 	int rc;=0A=
 =0A=
 	sit9531x_output_get_hiz_regs(sitdev->info->clkout_map[out_idx], p);=0A=
 =0A=
 	*part =3D false;=0A=
-	if (!sitdev->out[out_idx].cmos)=0A=
+	if (!out->cmos)=0A=
 		return sit9531x_hiz_pair_forced(sitdev,=0A=
 						&p[SIT9531X_HIZ_DIFF], muted);=0A=
 =0A=
@@ -501,48 +515,94 @@ static int sit9531x_output_forced_hiz(struct sit9531x=
_dev *sitdev,=0A=
 		return rc;=0A=
 =0A=
 	/* CMOS on one pad: the other is not driven, its Hi-Z does not count */=
=0A=
-	if (!(sitdev->out[out_idx].cmos & SIT9531X_OUT_CMOS_ENN)) {=0A=
+	if (!(out->cmos & SIT9531X_OUT_CMOS_ENN)) {=0A=
 		*muted =3D pad_p;=0A=
 		return 0;=0A=
 	}=0A=
-	if (!(sitdev->out[out_idx].cmos & SIT9531X_OUT_CMOS_ENP)) {=0A=
+	if (!(out->cmos & SIT9531X_OUT_CMOS_ENP)) {=0A=
 		*muted =3D pad_n;=0A=
 		return 0;=0A=
 	}=0A=
 =0A=
+	/* A pad the loaded configuration forces is not a part mute */=0A=
+	keep =3D out->hiz_mask & ~out->hiz_state;=0A=
 	*muted =3D pad_p && pad_n;=0A=
-	*part =3D pad_p !=3D pad_n;=0A=
+	*part =3D pad_p !=3D pad_n &&=0A=
+		!(keep & BIT(pad_p ? SIT9531X_HIZ_CMOS_P :=0A=
+				     SIT9531X_HIZ_CMOS_N));=0A=
 =0A=
 	return 0;=0A=
 }=0A=
 =0A=
-#define SIT9531X_LOOP_LOCK_TRIES	3=0A=
+/* Re-read an output's mute state. Caller must hold sitdev->multiop_lock. =
*/=0A=
+int sit9531x_output_state_refresh(struct sit9531x_dev *sitdev, u8 out_idx)=
=0A=
+{=0A=
+	bool muted, part;=0A=
+	int rc;=0A=
 =0A=
-/* Close the loops and lock the debug block without committing */=0A=
-static void sit9531x_prg_abort(struct sit9531x_dev *sitdev)=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	rc =3D sit9531x_output_forced_hiz(sitdev, out_idx, &muted, &part);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* An output no PLL drives is not driven, whatever its pads */=0A=
+	sitdev->out[out_idx].enabled =3D sitdev->out[out_idx].routed && !muted;=
=0A=
+	sitdev->out[out_idx].part_muted =3D part;=0A=
+	sitdev->out[out_idx].state_stale =3D false;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_hiz_set_bit(struct sit9531x_dev *sitdev,=0A=
+				unsigned int reg, u8 bit, bool set)=0A=
 {=0A=
-	int rc =3D -EIO;=0A=
-	u8 attempt;=0A=
+	u8 cur, new_val;=0A=
+	int rc;=0A=
 =0A=
-	for (attempt =3D 0; attempt < SIT9531X_LOOP_LOCK_TRIES; attempt++) {=0A=
-		rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
-				       SIT9531X_LOOP_LOCK);=0A=
-		if (!rc)=0A=
-			break;=0A=
-		usleep_range(1000, 2000);=0A=
-	}=0A=
+	rc =3D sit9531x_read_u8(sitdev, reg, &cur);=0A=
 	if (rc)=0A=
-		dev_err(sitdev->dev,=0A=
-			"output loops left unlocked after a failed entry: %d\n",=0A=
-			rc);=0A=
+		return rc;=0A=
 =0A=
-	sitdev->loops_open =3D !!rc;=0A=
-	/* The settling time after loop lock, as on the regular exit */=0A=
-	msleep(100);=0A=
-	sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
-			  SIT9531X_DEBUG_LOCK_VAL);=0A=
+	new_val =3D set ? (cur | BIT(bit)) : (cur & ~BIT(bit));=0A=
+=0A=
+	return sit9531x_write_u8(sitdev, reg, new_val);=0A=
 }=0A=
 =0A=
+/*=0A=
+ * The Page 3 debug key opens every debug register of the output system wh=
ile=0A=
+ * it holds the unlock value.=0A=
+ */=0A=
+static int sit9531x_outsys_debug_open(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc, lock_rc;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+			       SIT9531X_DEBUG_UNLOCK_VAL);=0A=
+	if (rc) {=0A=
+		lock_rc =3D sit9531x_write_close(sitdev,=0A=
+					       SIT9531X_REG_OUTSYS_DEBUG,=0A=
+					       SIT9531X_DEBUG_LOCK_VAL);=0A=
+		sitdev->outsys_key_pending =3D !!lock_rc;=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static void sit9531x_outsys_debug_close(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+				  SIT9531X_DEBUG_LOCK_VAL);=0A=
+	sitdev->outsys_key_pending =3D !!rc;=0A=
+	if (rc)=0A=
+		dev_warn(sitdev->dev, "output debug block left unlocked: %d\n",=0A=
+			 rc);=0A=
+}=0A=
+=0A=
+#define SIT9531X_LOOP_LOCK_TRIES	3=0A=
+=0A=
 /*=0A=
  * Leave PRG_CMD: re-lock the loops and close the debug window. The sleep,=
 after=0A=
  * a lock command that went through, is the settling time; a callback hold=
s the=0A=
@@ -550,7 +610,7 @@ static void sit9531x_prg_abort(struct sit9531x_dev *sit=
dev)=0A=
  */=0A=
 static int sit9531x_prg_relock(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	int rc =3D 0, close_rc;=0A=
+	int rc =3D 0;=0A=
 	u8 attempt;=0A=
 =0A=
 	for (attempt =3D 0; attempt < SIT9531X_LOOP_LOCK_TRIES; attempt++) {=0A=
@@ -570,16 +630,7 @@ static int sit9531x_prg_relock(struct sit9531x_dev *si=
tdev)=0A=
 	if (!rc)=0A=
 		msleep(100);=0A=
 =0A=
-	/*=0A=
-	 * The debug key register unlocks every debug register while it holds=0A=
-	 * the unlock value.=0A=
-	 */=0A=
-	close_rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
-					SIT9531X_DEBUG_LOCK_VAL);=0A=
-	if (close_rc)=0A=
-		dev_warn(sitdev->dev,=0A=
-			 "output debug block left unlocked after programming: %d\n",=0A=
-			 close_rc);=0A=
+	sit9531x_outsys_debug_close(sitdev);=0A=
 =0A=
 	return rc;=0A=
 }=0A=
@@ -587,20 +638,11 @@ static int sit9531x_prg_relock(struct sit9531x_dev *s=
itdev)=0A=
 /* Retry a failed loop re-lock with the debug window open, as the first tr=
y */=0A=
 static int sit9531x_prg_relock_retry(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	int rc, lock_rc;=0A=
+	int rc;=0A=
 =0A=
-	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
-			       SIT9531X_DEBUG_UNLOCK_VAL);=0A=
-	if (rc) {=0A=
-		lock_rc =3D sit9531x_write_close(sitdev,=0A=
-					       SIT9531X_REG_OUTSYS_DEBUG,=0A=
-					       SIT9531X_DEBUG_LOCK_VAL);=0A=
-		if (lock_rc)=0A=
-			dev_warn(sitdev->dev,=0A=
-				 "output debug block left unlocked: %d\n",=0A=
-				 lock_rc);=0A=
+	rc =3D sit9531x_outsys_debug_open(sitdev);=0A=
+	if (rc)=0A=
 		return rc;=0A=
-	}=0A=
 =0A=
 	return sit9531x_prg_relock(sitdev);=0A=
 }=0A=
@@ -649,30 +691,21 @@ static int sit9531x_prg_commit(struct sit9531x_dev *s=
itdev)=0A=
 }=0A=
 =0A=
 /*=0A=
- * Unlock the Page 3 debug registers and enter PRG_CMD; output-system writ=
es=0A=
- * take effect only in this state.=0A=
+ * Open the Page 3 debug window and enter PRG_CMD; the output divider take=
s=0A=
+ * effect only in this state.=0A=
  */=0A=
 static int sit9531x_prg_enter(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	int rc, lock_rc;=0A=
+	int rc;=0A=
 =0A=
-	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
-			       SIT9531X_DEBUG_UNLOCK_VAL);=0A=
-	if (rc) {=0A=
-		lock_rc =3D sit9531x_write_close(sitdev,=0A=
-					       SIT9531X_REG_OUTSYS_DEBUG,=0A=
-					       SIT9531X_DEBUG_LOCK_VAL);=0A=
-		if (lock_rc)=0A=
-			dev_warn(sitdev->dev,=0A=
-				 "output debug block left unlocked: %d\n",=0A=
-				 lock_rc);=0A=
+	rc =3D sit9531x_outsys_debug_open(sitdev);=0A=
+	if (rc)=0A=
 		return rc;=0A=
-	}=0A=
 =0A=
 	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
 			       SIT9531X_PRG_CMD_STATE);=0A=
 	if (rc) {=0A=
-		sit9531x_prg_abort(sitdev);=0A=
+		sit9531x_prg_relock(sitdev);=0A=
 		return rc;=0A=
 	}=0A=
 =0A=
@@ -697,6 +730,119 @@ static int sit9531x_prg_retry(struct sit9531x_dev *si=
tdev)=0A=
 	return sit9531x_prg_commit(sitdev);=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Set one Hi-Z pair to @mask/@state from @cur_mask/@cur_state, writing on=
ly the=0A=
+ * bits that differ. STATE goes first while the override stays on and last=
 when=0A=
+ * it goes off, so the pad holds no other value for one I2C transfer.=0A=
+ */=0A=
+static int sit9531x_hiz_pair_put(struct sit9531x_dev *sitdev,=0A=
+				 const struct sit9531x_hiz_pair *p, bool mask,=0A=
+				 bool state, bool cur_mask, bool cur_state)=0A=
+{=0A=
+	int rc =3D 0;=0A=
+=0A=
+	if (mask && state !=3D cur_state)=0A=
+		rc =3D sit9531x_hiz_set_bit(sitdev, p->state, p->bit, state);=0A=
+	if (!rc && mask !=3D cur_mask)=0A=
+		rc =3D sit9531x_hiz_set_bit(sitdev, p->mask, p->bit, mask);=0A=
+	if (!rc && !mask && state !=3D cur_state)=0A=
+		rc =3D sit9531x_hiz_set_bit(sitdev, p->state, p->bit, state);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Mute every Hi-Z pair of a slot, or unmute it: put back on each pair the=
=0A=
+ * MASK and STATE bits in @out->hiz_mask and @out->hiz_state. The force=0A=
+ * registers are outside the NVM, so no directive is written, as in=0A=
+ * Output_Disable_Control_HiZ.py. Caller must hold the debug window open.=
=0A=
+ */=0A=
+static int sit9531x_output_hiz_write(struct sit9531x_dev *sitdev, u8 slot,=
=0A=
+				     bool mute, const struct sit9531x_out *out)=0A=
+{=0A=
+	u8 mask[SIT9531X_HIZ_PAIRS], state[SIT9531X_HIZ_PAIRS];=0A=
+	struct sit9531x_hiz_pair p[SIT9531X_HIZ_PAIRS];=0A=
+	int i, rc, undo_rc;=0A=
+=0A=
+	sit9531x_output_get_hiz_regs(slot, p);=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_HIZ_PAIRS; i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, p[i].state, &state[i]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		rc =3D sit9531x_read_u8(sitdev, p[i].mask, &mask[i]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_HIZ_PAIRS; i++) {=0A=
+		bool cur_mask =3D mask[i] & BIT(p[i].bit);=0A=
+		bool cur_state =3D state[i] & BIT(p[i].bit);=0A=
+=0A=
+		/* A mute writes both bits, whatever they hold */=0A=
+		if (mute)=0A=
+			rc =3D sit9531x_hiz_pair_put(sitdev, &p[i], true, false,=0A=
+						   false, true);=0A=
+		else=0A=
+			rc =3D sit9531x_hiz_pair_put(sitdev, &p[i],=0A=
+						   out->hiz_mask & BIT(i),=0A=
+						   out->hiz_state & BIT(i),=0A=
+						   cur_mask, cur_state);=0A=
+		if (rc)=0A=
+			break;=0A=
+	}=0A=
+	if (!rc)=0A=
+		return 0;=0A=
+=0A=
+	/* Put back what the pairs held, both bits of each */=0A=
+	for (; i >=3D 0; i--) {=0A=
+		bool old_mask =3D mask[i] & BIT(p[i].bit);=0A=
+		bool old_state =3D state[i] & BIT(p[i].bit);=0A=
+=0A=
+		undo_rc =3D sit9531x_hiz_pair_put(sitdev, &p[i], old_mask,=0A=
+						old_state, !old_mask,=0A=
+						!old_state);=0A=
+		if (undo_rc)=0A=
+			dev_err(sitdev->dev,=0A=
+				"slot%u: Hi-Z override left part applied (%d)\n",=0A=
+				slot, undo_rc);=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Mute or unmute an output, then read its Hi-Z state back. Caller must ho=
ld=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_output_mute_set(struct sit9531x_dev *sitdev, u8 index, bool m=
ute)=0A=
+{=0A=
+	const struct sit9531x_chip_info *info =3D sitdev->info;=0A=
+	int rc, state_rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (index >=3D info->num_outputs)=0A=
+		return -EINVAL;=0A=
+=0A=
+	rc =3D sit9531x_outsys_debug_open(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_output_hiz_write(sitdev, info->clkout_map[index], mute,=
=0A=
+				       &sitdev->out[index]);=0A=
+	sit9531x_outsys_debug_close(sitdev);=0A=
+=0A=
+	state_rc =3D sit9531x_output_state_refresh(sitdev, index);=0A=
+	if (state_rc) {=0A=
+		sitdev->out[index].state_stale =3D true;=0A=
+		if (!rc)=0A=
+			rc =3D state_rc;=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 static u16 sit9531x_prio_reg(u8 pll_idx, u8 slot)=0A=
 {=0A=
 	return SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,=0A=
@@ -2361,9 +2507,12 @@ static int sit9531x_chan_state_fetch(struct sit9531x=
_dev *sitdev, u8 pll_idx)=0A=
 static int sit9531x_out_state_fetch(struct sit9531x_dev *sitdev, u8 index)=
=0A=
 {=0A=
 	struct sit9531x_out *out =3D &sitdev->out[index];=0A=
+	u8 mask_val[SIT9531X_HIZ_PAIRS], state_val[SIT9531X_HIZ_PAIRS];=0A=
+	struct sit9531x_hiz_pair p[SIT9531X_HIZ_PAIRS];=0A=
 	u8 map_lo, map_hi, slot, bit, claimed;=0A=
-	bool muted, part;=0A=
-	int pll_idx;=0A=
+	bool muted, part, all_forced;=0A=
+	u8 forced =3D 0;=0A=
+	int pll_idx, i;=0A=
 	u16 mask;=0A=
 	int rc;=0A=
 =0A=
@@ -2373,11 +2522,44 @@ static int sit9531x_out_state_fetch(struct sit9531x=
_dev *sitdev, u8 index)=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
+	out->hiz_mask =3D 0;=0A=
+	out->hiz_state =3D 0;=0A=
 	rc =3D sit9531x_output_forced_hiz(sitdev, index, &muted, &part);=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
-	sitdev->out[index].part_muted =3D part;=0A=
+	sit9531x_output_get_hiz_regs(slot, p);=0A=
+	for (i =3D 0; i < SIT9531X_HIZ_PAIRS; i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev, p[i].mask, &mask_val[i]);=0A=
+		if (!rc)=0A=
+			rc =3D sit9531x_read_u8(sitdev, p[i].state,=0A=
+					      &state_val[i]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		if ((mask_val[i] & BIT(p[i].bit)) &&=0A=
+		    !(state_val[i] & BIT(p[i].bit)))=0A=
+			forced |=3D BIT(i);=0A=
+	}=0A=
+	all_forced =3D muted && forced =3D=3D GENMASK(SIT9531X_HIZ_PAIRS - 1, 0);=
=0A=
+=0A=
+	/*=0A=
+	 * Record what an unmute puts back on each Hi-Z pair: the bits found=0A=
+	 * here. A muted output with every pair forced, as a mute leaves it,=0A=
+	 * records no force; a muted one keeps the forces of pairs its mute is=0A=
+	 * not read from. The pad forced on a part-muted output is kept.=0A=
+	 */=0A=
+	for (i =3D 0; i < SIT9531X_HIZ_PAIRS; i++) {=0A=
+		if (state_val[i] & BIT(p[i].bit))=0A=
+			out->hiz_state |=3D BIT(i);=0A=
+		else if (all_forced ||=0A=
+			 (muted && sit9531x_hiz_pair_used(out, i)))=0A=
+			continue;=0A=
+		if (mask_val[i] & BIT(p[i].bit))=0A=
+			out->hiz_mask |=3D BIT(i);=0A=
+	}=0A=
+=0A=
+	sitdev->out[index].part_muted =3D false;=0A=
+	sitdev->out[index].state_stale =3D false;=0A=
 =0A=
 	/*=0A=
 	 * Each PLL page holds a 12-bit output-enable mask: OUT_MAP_LO bits 0-7=
=0A=
@@ -2868,6 +3050,8 @@ sit9531x_dev_chan_states_update(struct sit9531x_dev *=
sitdev)=0A=
 		sit9531x_prg_retry(sitdev);=0A=
 		if (bank && !sitdev->bank_pending)=0A=
 			dev_info(sitdev->dev, "output divider bank updated\n");=0A=
+	} else if (sitdev->outsys_key_pending) {=0A=
+		sit9531x_outsys_debug_close(sitdev);=0A=
 	}=0A=
 =0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
@@ -3249,6 +3433,8 @@ static void sit9531x_dev_stop(struct sit9531x_dev *si=
tdev)=0A=
 		if (sitdev->loops_open)=0A=
 			dev_warn(sitdev->dev,=0A=
 				 "output loops left unlocked at removal\n");=0A=
+	} else if (sitdev->outsys_key_pending) {=0A=
+		sit9531x_outsys_debug_close(sitdev);=0A=
 	}=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 }=0A=
@@ -3342,7 +3528,7 @@ static void sit9531x_dpll_pin_unregister(struct sit95=
31x_dpll_pin *pin)=0A=
 	 * Clear before unregistering: callbacks test it under the DPLL device=0A=
 	 * lock, which dpll_pin_unregister() also takes.=0A=
 	 */=0A=
-	pin->dpll_pin =3D NULL;=0A=
+	WRITE_ONCE(pin->dpll_pin, NULL);=0A=
 =0A=
 	dpll_pin_unregister(sitdpll->dpll_dev, dpll_pin, pin->ops, pin);=0A=
 	dpll_pin_put(dpll_pin, &pin->tracker);=0A=
@@ -3379,20 +3565,34 @@ static void sit9531x_dpll_pins_unregister(struct si=
t9531x_dpll *sitdpll)=0A=
 	}=0A=
 }=0A=
 =0A=
-/* Check if the pin class has a state callback, which the DPLL core requir=
es */=0A=
+/*=0A=
+ * An output is registered when routed to this DPLL, whether or not it is=
=0A=
+ * driving.=0A=
+ */=0A=
 static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdpll=
,=0A=
 					     enum dpll_pin_direction dir,=0A=
 					     u8 index)=0A=
 {=0A=
 	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
 =0A=
-	if (dir !=3D DPLL_PIN_DIRECTION_INPUT)=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_INPUT) {=0A=
+		if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
+			return sitdev->ocxo_feed[sitdpll->id] !=3D=0A=
+			       SIT9531X_OCXO_NONE;=0A=
+		if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
+			return false;=0A=
+=0A=
+		return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
+	}=0A=
+=0A=
+	if (index =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)=0A=
 		return false;=0A=
 =0A=
-	if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
-		return sitdev->ocxo_feed[sitdpll->id] !=3D SIT9531X_OCXO_NONE;=0A=
+	if (index >=3D sitdev->info->num_outputs)=0A=
+		return false;=0A=
 =0A=
-	return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
+	return sitdev->out[index].pll_idx =3D=3D sitdpll->id &&=0A=
+	       sitdev->out[index].routed;=0A=
 }=0A=
 =0A=
 static int sit9531x_dpll_pins_register(struct sit9531x_dpll *sitdpll)=0A=
@@ -4109,6 +4309,8 @@ static int sit9531x_resume(struct device *dev)=0A=
 	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
 		struct sit9531x_out *out =3D &sitdev->out[i];=0A=
+		u8 hiz_mask =3D out->hiz_mask, hiz_state =3D out->hiz_state;=0A=
+		bool enabled =3D out->enabled, part =3D out->part_muted;=0A=
 		bool routed =3D out->routed;=0A=
 		u8 pll_idx =3D out->pll_idx;=0A=
 =0A=
@@ -4119,13 +4321,27 @@ static int sit9531x_resume(struct device *dev)=0A=
 		 */=0A=
 		out->freq_stale =3D true;=0A=
 		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
-		if (rc)=0A=
+		/*=0A=
+		 * Muted and part-muted outputs keep the record taken before.=0A=
+		 * A mute a power loss undid is not written again: the outputs=0A=
+		 * run as the loaded configuration sets them.=0A=
+		 */=0A=
+		if (rc || part ||=0A=
+		    (routed && !enabled && out->routed && !out->enabled)) {=0A=
+			out->hiz_mask =3D hiz_mask;=0A=
+			out->hiz_state =3D hiz_state;=0A=
+			/* Read the mute again against the restored record */=0A=
+			out->state_stale =3D true;=0A=
+		}=0A=
+		if (rc) {=0A=
 			dev_warn(sitdev->dev,=0A=
 				 "out%u: state not read on resume: %d\n",=0A=
 				 i, rc);=0A=
+			out->state_stale =3D true;=0A=
+		}=0A=
 		if (out->routed !=3D routed || out->pll_idx !=3D pll_idx)=0A=
 			dev_warn(sitdev->dev,=0A=
-				 "out%u: routing changed over suspend\n",=0A=
+				 "out%u: routing changed over suspend; its pin stays on the DPLL it wa=
s registered on\n",=0A=
 				 i);=0A=
 	}=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index 99e2dafd2c4a..b86e1f729fff 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -137,8 +137,20 @@ struct sit9531x_ref {=0A=
  * @cmos: CMOS pad enables of ODRn_MISC0 (SIT9531X_OUT_CMOS_ENP/ENN); non-=
zero=0A=
  *   means single-ended: the CMOS pad Hi-Z pairs apply, not the differenti=
al=0A=
  *   one, and a pad not enabled is not driven=0A=
- * @part_muted: single-ended with one pad forced and the other not; report=
ed=0A=
- *   as driven=0A=
+ * @state_stale: cached mute state must be read back before it is reported=
=0A=
+ * @ntf_pending: pin change not yet notified; the poll notifies once the s=
tate=0A=
+ *   is read=0A=
+ * @part_muted: CMOS on both pads, one pad forced and the other not, where=
=0A=
+ *   @hiz_mask and @hiz_state do not keep the forced pad forced; reported =
as=0A=
+ *   driven, and a state request on it is never skipped. The driver's mute=
=0A=
+ *   forces both pads.=0A=
+ * @hiz_mask: bit per Hi-Z pair, the MASK bit an unmute writes back; read =
at=0A=
+ *   probe and on resume, where sit9531x_resume() keeps the old record of =
an=0A=
+ *   output it could not read, one part-muted before it, and one muted=0A=
+ *   before it and not driven after it. On an output muted at that read, t=
he=0A=
+ *   pair the mute is read from, or every pair if a mute left all forced, =
is=0A=
+ *   taken as the mute and its bit cleared, so that an unmute drives it=0A=
+ * @hiz_state: bit per Hi-Z pair, the STATE bit an unmute writes back=0A=
  * @routed: mapped to @pll_idx by the loaded configuration; an output=0A=
  *   unrouted at probe has no pin=0A=
  * @pll_idx: PLL driving this output (0-3)=0A=
@@ -150,7 +162,11 @@ struct sit9531x_out {=0A=
 	u64		divo_old;=0A=
 	bool		enabled;=0A=
 	u8		cmos;=0A=
+	bool		state_stale;=0A=
+	bool		ntf_pending;=0A=
 	bool		part_muted;=0A=
+	u8		hiz_mask;=0A=
+	u8		hiz_state;=0A=
 	bool		routed;=0A=
 	u8		pll_idx;=0A=
 };=0A=
@@ -282,6 +298,7 @@ struct sit9531x_chan {=0A=
  *   band; written under @multiop_lock=0A=
  * @loops_open: output loops not yet re-locked=0A=
  * @bank_pending: output divider bank update still to be issued=0A=
+ * @outsys_key_pending: output-system debug key not closed=0A=
  */=0A=
 struct sit9531x_dev {=0A=
 	struct device			*dev;=0A=
@@ -317,6 +334,7 @@ struct sit9531x_dev {=0A=
 =0A=
 	bool			loops_open;=0A=
 	bool			bank_pending;=0A=
+	bool			outsys_key_pending;=0A=
 };=0A=
 =0A=
 int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
@@ -344,6 +362,10 @@ int sit9531x_input_prio_remove(struct sit9531x_dev *si=
tdev, u8 pll_idx,=0A=
 int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
 			    u8 input_idx);=0A=
 =0A=
+int sit9531x_output_mute_set(struct sit9531x_dev *sitdev, u8 index, bool m=
ute);=0A=
+int sit9531x_output_state_refresh(struct sit9531x_dev *sitdev,=0A=
+				  u8 out_idx);=0A=
+=0A=
 int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
 			     u8 pll_idx, u64 frequency);=0A=
 int sit9531x_output_freq_get(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index fd7fce94d5e5..f2e0f7f54c6a 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -201,9 +201,10 @@ const struct dpll_device_ops sit9531x_dpll_device_ops =
=3D {=0A=
  * selection naming the lost one. On manual input select, the selected inp=
ut is=0A=
  * CONNECTED: the one the PLL tracks or last tracked, set to the one the s=
elect=0A=
  * register names at probe and resume; on the select pins or the indirect=
=0A=
- * choice, none until the PLL first tracks one. A state request is refused=
. The=0A=
- * XO pin reads the PLL's OCXO source as an input pin does, with its prior=
ity=0A=
- * read-only on a PLL on automatic input select at probe.=0A=
+ * choice, none until the PLL first tracks one. A state request is refused=
. An=0A=
+ * output is CONNECTED while driven and DISCONNECTED while muted; SELECTAB=
LE is=0A=
+ * refused. The XO pin reads the PLL's OCXO source as an input pin does, w=
ith=0A=
+ * its priority read-only on a PLL on automatic input select at probe.=0A=
  */=0A=
 =0A=
 /* Caller must hold sitdev->multiop_lock. */=0A=
@@ -707,6 +708,9 @@ sit9531x_dpll_output_pin_frequency_get(const struct dpl=
l_pin *pin,=0A=
 		sit9531x_output_freq_get(sitdev, dpin->id, frequency);=0A=
 	*frequency =3D sitdev->out[dpin->id].freq_stale ? 0 :=0A=
 		     sitdev->out[dpin->id].freq;=0A=
+	/* The poll notifies the rate once it reads */=0A=
+	if (sitdev->out[dpin->id].freq_stale)=0A=
+		sitdev->out[dpin->id].ntf_pending =3D true;=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
 	return 0;=0A=
@@ -725,7 +729,7 @@ sit9531x_dpll_output_pin_frequency_set(const struct dpl=
l_pin *pin,=0A=
 	bool moved =3D false;=0A=
 	u8 actual_pll;=0A=
 	u64 was, hz;=0A=
-	int rc;=0A=
+	int rc, get_rc;=0A=
 =0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
 	actual_pll =3D sitdev->out[dpin->id].pll_idx;=0A=
@@ -744,7 +748,13 @@ sit9531x_dpll_output_pin_frequency_set(const struct dp=
ll_pin *pin,=0A=
 	rc =3D sit9531x_output_freq_set(sitdev, dpin->id, actual_pll,=0A=
 				      frequency);=0A=
 	if (rc) {=0A=
-		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))=0A=
+		get_rc =3D sit9531x_output_freq_get(sitdev, dpin->id, &hz);=0A=
+		/* No rate: the pin now reports 0 Hz, as frequency_get does */=0A=
+		if (get_rc =3D=3D -ENODATA)=0A=
+			hz =3D 0;=0A=
+		if (get_rc && get_rc !=3D -ENODATA)=0A=
+			moved =3D true;=0A=
+		else=0A=
 			moved |=3D hz !=3D was;=0A=
 	}=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
@@ -760,8 +770,121 @@ sit9531x_dpll_output_pin_frequency_set(const struct d=
pll_pin *pin,=0A=
 			NL_SET_ERR_MSG(extack, "Output frequency set failed");=0A=
 		/* The core notifies only a request that succeeded */=0A=
 		dpll_pin =3D READ_ONCE(dpin->dpll_pin);=0A=
-		if (moved && dpll_pin)=0A=
-			__dpll_pin_change_ntf(dpll_pin);=0A=
+		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {=0A=
+			mutex_lock(&sitdev->multiop_lock);=0A=
+			sitdev->out[dpin->id].ntf_pending =3D true;=0A=
+			mutex_unlock(&sitdev->multiop_lock);=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * DISCONNECTED while the output is forced to Hi-Z, by a mute request or b=
y the=0A=
+ * loaded profile, or routed to no PLL.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_output_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
+					   void *pin_priv,=0A=
+					   const struct dpll_device *dpll,=0A=
+					   void *dpll_priv,=0A=
+					   enum dpll_pin_state *state,=0A=
+					   struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	const struct sit9531x_out *out;=0A=
+=0A=
+	/*=0A=
+	 * An error fails the whole pin dump: a failed read reports the cached=0A=
+	 * state, and the next get reads again.=0A=
+	 */=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	out =3D sit9531x_out_state_get(sitdev, dpin->id);=0A=
+	if (out->state_stale)=0A=
+		sit9531x_output_state_refresh(sitdev, dpin->id);=0A=
+	*state =3D out->enabled ? DPLL_PIN_STATE_CONNECTED=0A=
+			      : DPLL_PIN_STATE_DISCONNECTED;=0A=
+	/* The poll notifies the state once it reads */=0A=
+	if (out->state_stale)=0A=
+		sitdev->out[dpin->id].ntf_pending =3D true;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Force Hi-Z through the slot's Hi-Z force/state register pairs: differen=
tial,=0A=
+ * CMOS OutP and CMOS OutN.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_output_pin_state_on_dpll_set(const struct dpll_pin *pin,=0A=
+					   void *pin_priv,=0A=
+					   const struct dpll_device *dpll,=0A=
+					   void *dpll_priv,=0A=
+					   enum dpll_pin_state state,=0A=
+					   struct netlink_ext_ack *extack)=0A=
+{=0A=
+	bool enable =3D state =3D=3D DPLL_PIN_STATE_CONNECTED;=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	bool was_enabled, changed;=0A=
+	int rc;=0A=
+=0A=
+	/* An output is routed explicitly, not a selection candidate */=0A=
+	if (!enable && state !=3D DPLL_PIN_STATE_DISCONNECTED) {=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "An output is driven or not; use connected or disconnected");=0A=
+		return -EINVAL;=0A=
+	}=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	/* Routing that changed over suspend can leave the output unrouted */=0A=
+	if (enable && !sitdev->out[dpin->id].routed) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		NL_SET_ERR_MSG(extack, "Output not routed to any PLL");=0A=
+		return -ENODEV;=0A=
+	}=0A=
+=0A=
+	/*=0A=
+	 * Skip a request for the current state. One CMOS pad forced and the=0A=
+	 * other not is neither state, unless the configuration forces that pad.=
=0A=
+	 */=0A=
+	if (!sit9531x_output_state_refresh(sitdev, dpin->id) &&=0A=
+	    sitdev->out[dpin->id].enabled =3D=3D enable &&=0A=
+	    !sitdev->out[dpin->id].part_muted) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return 0;=0A=
+	}=0A=
+=0A=
+	was_enabled =3D sitdev->out[dpin->id].enabled;=0A=
+=0A=
+	rc =3D sit9531x_output_mute_set(sitdev, dpin->id, !enable);=0A=
+=0A=
+	changed =3D sitdev->out[dpin->id].enabled !=3D was_enabled ||=0A=
+		  sitdev->out[dpin->id].state_stale;=0A=
+=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc) {=0A=
+		struct dpll_pin *dpll_pin;=0A=
+=0A=
+		NL_SET_ERR_MSG(extack, "Failed to set output pin state");=0A=
+		/*=0A=
+		 * The core notifies only a request that succeeded. Teardown=0A=
+		 * clears dpll_pin without the core's lock, which is held here;=0A=
+		 * read it once, as a set handle stays valid until this returns.=0A=
+		 */=0A=
+		dpll_pin =3D READ_ONCE(dpin->dpll_pin);=0A=
+		if (changed && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {=0A=
+			mutex_lock(&sitdev->multiop_lock);=0A=
+			sitdev->out[dpin->id].ntf_pending =3D true;=0A=
+			mutex_unlock(&sitdev->multiop_lock);=0A=
+		}=0A=
 	}=0A=
 =0A=
 	return rc;=0A=
@@ -771,6 +894,8 @@ static const struct dpll_pin_ops sit9531x_dpll_output_p=
in_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_output_pin_direction_get,=0A=
 	.frequency_get		=3D sit9531x_dpll_output_pin_frequency_get,=0A=
 	.frequency_set		=3D sit9531x_dpll_output_pin_frequency_set,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_output_pin_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_output_pin_state_on_dpll_set,=0A=
 };=0A=
 =0A=
 const struct dpll_pin_ops *=0A=
@@ -884,8 +1009,41 @@ void sit9531x_dpll_pin_baseline(struct sit9531x_dpll_=
pin *pin)=0A=
 }=0A=
 =0A=
 /*=0A=
- * Notify a changed lock status, pin state or priority; called from=0A=
- * sit9531x_dev_periodic_work().=0A=
+ * Re-read an output with a pending change notification; return true once =
the=0A=
+ * read succeeds. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static bool=0A=
+sit9531x_dpll_output_ntf_pending(struct sit9531x_dev *sitdev,=0A=
+				 const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	struct sit9531x_out *out;=0A=
+=0A=
+	if (sit9531x_dpll_is_input_pin(pin) ||=0A=
+	    pin->id >=3D sitdev->info->num_outputs)=0A=
+		return false;=0A=
+=0A=
+	out =3D &sitdev->out[pin->id];=0A=
+	if (!out->ntf_pending)=0A=
+		return false;=0A=
+	if (out->state_stale && sit9531x_output_state_refresh(sitdev, pin->id))=
=0A=
+		return false;=0A=
+	/* The notification carries the rate: read it first */=0A=
+	if (out->freq_stale) {=0A=
+		u64 hz;=0A=
+=0A=
+		if (sit9531x_output_freq_get(sitdev, pin->id, &hz) &&=0A=
+		    out->freq_stale)=0A=
+			return false;=0A=
+	}=0A=
+=0A=
+	out->ntf_pending =3D false;=0A=
+=0A=
+	return true;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Notify a changed lock status, pin state, operational state or priority =
and=0A=
+ * retry a notification that failed; called from sit9531x_dev_periodic_wor=
k().=0A=
  */=0A=
 void sit9531x_dpll_changes_check(struct sit9531x_dpll *sitdpll)=0A=
 {=0A=
@@ -942,8 +1100,11 @@ void sit9531x_dpll_changes_check(struct sit9531x_dpll=
 *sitdpll)=0A=
 			continue;=0A=
 		}=0A=
 =0A=
-		if (!sit9531x_dpll_is_selection_pin(pin))=0A=
+		if (!sit9531x_dpll_is_selection_pin(pin)) {=0A=
+			pin->ntf_pending |=3D=0A=
+				sit9531x_dpll_output_ntf_pending(sitdev, pin);=0A=
 			continue;=0A=
+		}=0A=
 =0A=
 		sit9531x_dpll_pin_snapshot(sitdpll, pin, &state, &operstate,=0A=
 					   &prio);=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
