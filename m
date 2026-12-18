Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634775;
	b=z2l9fnVfHpYLj8647iTiWjSJ7P77RWkRVsD7+wuoiwAGDe4wvHC3VaS2vGfFHyr90/TA
	 BZH97FryVWYN6K3IKHGOoF55/KhTmtyu7XVuqnwakJh/SxStrxA4ciRZROjHsqETptjTT
	 z4SsLAHg1U9YuIQlgPKSVzBjHbvJLG2AdMm8m67sMNHCMh+CZ66EvYPfvupF/oOmeCrbr
	 K2f2b1nWYUhNTtAQLZMhzhm+XinGBNN6YqPGWUexi7oTlcgBIP1uFYIhUUULekznUXjL1
	 IAxOaqF8wP7y5VjcDbTJUg4OwET3G3tyIpkYqcvQOuO44XFcq1PKj0VMSIH/5bktUQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634775;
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
	bh=h2PW+9MPV/xpx9RWCi+hX2ZfEe2F0JzF1dk7JDZCuPw=;
	b=sKsrugm2XlsNyzG37WD3+nnxewEb2pbZFUOmb7Zx9XBzNG2Ox+89aCQvzaOvNpzfo7kN
	 +U1biVswou/78C1rg5algBKWno9ysjcLu0AyJ7nBc5BxJQf2/DwmCX57WB+xZULVRazv6
	 nqrlNqtWC0B4KrnyPrh63xdBxhs95kCis8k753+CFr9OoOF/gawCM47sTnYlPxvYUNTSN
	 sbOT7PayPt4gyWcCk9fGNAjouGaoSsqaSunAAd2BjBf46LMCqveKMnWDU4dZYckvA8hZ4
	 gytv5GHDUpZAyJaQu77Oc9A1JxO8qbeIXWllcU70I+GE1p4Ih004nO/MgXYa5AetIRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=YB0+kfbS;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=VlYlrMMD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.49
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C7F606A681;
	Fri, 18 Dec 2026 22:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C7F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=YB0+kfbS;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=VlYlrMMD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=h2PW+9MPV/xpx9RWCi+hX2ZfEe2F0JzF1dk7JDZCuPw=;
 b=YB0+kfbScS7Ec7UMC2FPHurvcjgW6kf2usbHsE0eYvm1PdfGkQCoYjQ92Ma0y6WuSbaoN3OnqD/LONk+NhCwi874jvWDyayRuyBywJxT9BHViajSH6T8ZLKZklxWFT0hzDLNsPI3enauMJkE7q2d1R26Ai0IRfNGu0YKCBROzrg7eXJmVJZnsS+3eeKEZsUh+nfbnBUOwu93SaPX0+R2BWOAQx7Wqjy2MVBbE9AwdJBZzumgC9f9tR7aPNxtWveMOlOZsT1P0gD7y15A+sOjPrh9s5WEcs5VPGDPUbvtEh2AQ7Yx30fHSAsLOZ3Rc+yud9dF2lxvYiHMHCSRcsUUWw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023137.outbound.protection.outlook.com [40.93.201.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B4061B00067;
	Fri, 18 Dec 2026 22:59:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IhPAb57qqSKNpM96Sa23KQYNSEcTik+DAfHEJrQhW/CoRaWAHimxbZ868nXmRN83QuRoYtcjwF6nKVzQ89+T/rOJPSFhboHttQeH2UGXqORpeGMuL/MOvOTDJ9RYcS4tb7cSqFmRLcl3TFf563g+ROAoxVGU7QHb/vcToKO4mzXcRo97J39nVkZKrLpFpwgHfQKBu0XqKtW2j0N9w27ZsF/KCAxWVplwWgc2UkWu/T1QKr1x4jov6AdsSE5YjM08/DJALguKNGgt+m/J6/R+ycmUzG8klkqZx0t6M+q3q0RZ6Noct9NsxEQ1n+78KVZTDEGwdmTtCIzUr9oO43jVcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h2PW+9MPV/xpx9RWCi+hX2ZfEe2F0JzF1dk7JDZCuPw=;
 b=Dg0fF71oBQCjjNALAlt94VvGuc4bw4NN/mS3hWzdAMkJA0HoHDIsaLVwgTxAM33X5Y0TlJ13zByonPsDKfSG1hOaz+O3irvhZhWQK87NvDbmsa/ajViSXEdBFUggA4/9nwU38bJ84HaysCwDni++qmUtszh9cWCSY0ySZLH4ou0apGwUVxuJp5VS20wMnT9rZDnD5VlA/8Hswk4hA926M1tLGgliJrO3DJ4RiwY0Mr8iWmI5hvZiiOCCOQTdaMsEBUdtsHxMuB9fXZ0Y28QfhhbPV2VXqL89htv3j63N7Va41r4G7vMA5TSK3CzF+OCGbUfWEoTokQGQKB+8wR7MvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h2PW+9MPV/xpx9RWCi+hX2ZfEe2F0JzF1dk7JDZCuPw=;
 b=VlYlrMMDIwU9xsIhjk+PJv2agT0KXoGmHnr+fKTIAO2VdGVPjHtS/gUCx0O/3LkKLDInkQwpyupJBV0NO3G5s6aRoc96nP1QoorNsIu1BDE9ODTm3nTQFQ4oA6BpG35OmouzDWN8uWQr98kDJgMuiqDT5KL9XA1yPIbgb15+SaViO4FiSRDynKg9OcMPAKa9nGx6BNHFDXITXqyHKeklN14uzCeC4eGbA/qNSUu5YQpX0Q7ZrhT1urNdUHQGWRbA0YeFRzki9awYfxQuPxo1CRGlsA0s6rzGllg8TBZFGd/KgW+8hWXyPB2Bl3aA20+oVMhl/dl1Epck103RTD0dMw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:27 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:27 +0000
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
Subject: [PATCH net-next v19 01/13] dpll: omit pin phase attributes the driver
 has no value for
Thread-Topic: [PATCH net-next v19 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Index: AQHdj0Nu7Xc0ESchhUCnTlUQT9crUQ==
Date: Fri, 18 Dec 2026 22:59:26 +0000
Message-ID: <20261218225925.63198-2-arouhi@sitime.com>
References: <20261218225925.63198-1-arouhi@sitime.com>
In-Reply-To: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 0fd99c2f-bbdb-46d4-b00a-08df5d5a90fa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|22082099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|6133799003|56012099006;
x-microsoft-antispam-message-info:
 iHRs7ZJyYIZSAAlo6WSLFxIDXvoTKTgnyCdqXpJCQ7Zfypt+lJISLY3+k/NJVvv6HnxT02+z9NsLZM/R6tQehFjaYoLYWrs7pp5tpFcCRpF7IoOS/7m4UIw7e2H/C4L7yDBrL3PlX+P701S4oXR+ht3WHQ8QY5V4gaG9NqIVFr2VYtGjctHM82C0ZEJsMhPRYKdy3IwRpWuumwEuPg8+Kb38DDicqd8g5xYjpsAB3g53CGO7gP6t4e+9fhq3c6XgRxBdc0bgtNyeqHGKz1fC9k7JzlTJ6j7+LhTAnE5Ir2AxZZcb2w8BPhY/CnB2zcEnOz2wbQtbVz4BeTbd5QvrgYXZYix5HobK3dGDYNvO9GYUGhVW1EOoSphSs7nORX2OAi2i44zZG5mV10EBsso13/AHaHQphe3OUeuQ3oB/wN1bAST2HvPZVQaQQILqq/zeS5ymUBF+rbUium7eVJvDQc7n+KwOdv9mOCQuz4NO3jE5aMsDjjOE0niDYHDPBtqrFSbX9vWC4nr3fx8hJed1YkREihmJ/0N7xV/XFMuyAfNTtPu/kzKqez8RfGWq1DQzsmhVDDd78S2dZJHOqmnsdDmk5rOzV5PIqsFjMfaBdlkgP1f/1r9ZllmsMqTncZYfynDbaHmJQ2Dw2lI0ndV/u0gLQMS7RXdCOM/ql4k4DHyHz9Ali2mjtz7TPMepchi8RhF/AEzX7T8XvpzPfQCFNPqjmQrBHg9qmPk4Piu+NpQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(6133799003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?pEqyqujBf1GSG/PF+3pmSeAyX2dlaN3JvHL3hNajJuFsoI12IABPr+QfhA?=
 =?iso-8859-1?Q?gsgnR8EZLEQ3vwaT1AJGuvuTczckpxZxxl3R7DK5dIKKhooyd2ZPIOtprm?=
 =?iso-8859-1?Q?G+rk/H1zohSo3NarQPfw/GfTlFiuMx32gFZ6IOb9PTG5IY4mG9c7u+7bDZ?=
 =?iso-8859-1?Q?aI2URySMaZJFwC7FqP3LGgtEFidLcYNwoJgES7DS7diSYeXYPBftRLqKwP?=
 =?iso-8859-1?Q?YDIBA4ZI2XJMpaJAYpWFhXFqlmy232wXm0kkUW++tdVKx93uwN6kbDSPbo?=
 =?iso-8859-1?Q?indy+Rc6TsIQOPZ0hFq7wAdrjtmswOQXknugaO9a6wuwsXVSqsyrOI7j/2?=
 =?iso-8859-1?Q?c5+DwFCBb+Sb35YGl+CV67qoS82ltRNKiUpK1f9dbizPTdzU2yyrvNylD5?=
 =?iso-8859-1?Q?EKFm9AU5qnTOFMiBvvgUTmBoxp+cnj1yWj2DdOJq+Sitv902/CZYSy00Xy?=
 =?iso-8859-1?Q?c7tkGnKCasvvNwFiA7mpCPILyxIBMAiSTa61TwVHZai+P2jqeOThOSiN1u?=
 =?iso-8859-1?Q?tz/NyUVAESoHOLtXRIFzda2L2GxMszo5IirJ8dplUQ9AkisQjiZEgVG5UM?=
 =?iso-8859-1?Q?ER3cv8uXI0buHAs/AvPmCWJsms8YYUFyv4sh/iV7pDK6fVHfbo6k5BuO4G?=
 =?iso-8859-1?Q?NW2ZUg8V+Oj1pITAb5vgx7tLSYsSP5bjDaZRiwb2G8Ibzd3PuHbdmp6i5e?=
 =?iso-8859-1?Q?lxF3endJSPJG+hAewmMT/xiB7EFrSaXW/lB6V2ZNWNt1/X9NxZJDybGPqH?=
 =?iso-8859-1?Q?luA6QPgUWihbwVojt35OnKb8P4L8goZUKH6aFMmSML0lL5ujSuazFKLlDu?=
 =?iso-8859-1?Q?F4PrBrcMp/0LEf86VmeLqVCbonhaWGnUtS22UVm1iFP662QdZPdfOBCmdD?=
 =?iso-8859-1?Q?peMVpHDBIXCqqALlAqO2hdagKMf9mJwsH0rFFljTNI8Gu5qyMreohxjnE3?=
 =?iso-8859-1?Q?0VSTwDV+TL0JiDGoz9Y3BStOlfDtzWCJI6ogm/Dkhc7vXO9L+vx/aQsJ+F?=
 =?iso-8859-1?Q?jv6DYHGHbg/HXvxqE77f74yrpwPK9dpa9tONl978ZRibxyxPvWe6GqZLNn?=
 =?iso-8859-1?Q?/4KVhsd6o2vIldKP5yrtjC/N4oeX86S/jL50B4qHxR8z+LebKzRalwRQje?=
 =?iso-8859-1?Q?hO5nHpMDjRwl36hxaYNtFkh7RUe0PtPR9C0aRbY4oK7DM4QLAhRhm/fq2K?=
 =?iso-8859-1?Q?C5aXHbt8dSK25G3rVgNYa0qM7BqdEHid+vPe/8LRJ+U1UhEWI1XasCGpda?=
 =?iso-8859-1?Q?qm4uEXZLp2H93xjJsLueI3UgfInxuzICgFdu8UhSQfZP+pSX5Zaeg14G/p?=
 =?iso-8859-1?Q?tXUFDK6z29NrY6lMZI4If1IFOwal50qdNgSVCQ/xxgpXkpY0exEdgPnl00?=
 =?iso-8859-1?Q?spDzCz0kT4dqllItPDHJMm1u9ZBbWj48Korf1yV7VV6zZQjpnI8bbHZSKx?=
 =?iso-8859-1?Q?9gEmvHdj/i04jTf9ic502AIME0Bn+Mmhaj7s2YJx7kaL23faV0DjM9Nd8+?=
 =?iso-8859-1?Q?sISzD5Mr52tvhIh4j4ApZc6MSJQM+PeMouGAnjPESWCJoo1WLlvd+VPMbv?=
 =?iso-8859-1?Q?T81IQ76P7gKv778pyqDQ9gwcVAKOKMaY7RdJVa4dNsmCxfMGb86pSe/JRO?=
 =?iso-8859-1?Q?u7bcw9LT9u0JadaFYKEeX0ip7+GOGlHH5f+VVrmC4LtLCM4wgbxmkXuSXk?=
 =?iso-8859-1?Q?2jXmqF/640BBISWCIUQX38vD6KEj7Xr3gosBTLOFwuhW7f2FuYUyhPF2rd?=
 =?iso-8859-1?Q?bnzf++ZDMj2SPhtbjCWXAZ+fODUp+L8jkC8lOGiDWcfQsU?=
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
	hKUlJ4VmxE1MfPxtPvnWzrvpYi48SbaZpGFrIlqM0DqjuqPyOrqnJQ9AnVRTtMKyJbW4/W9hbcnRtEmLiHwjCIixR8lRqXPgKcLC2c0XrA3elyVVd0fRjbSmAnANGQgsgMXsg4jXhPKuHVY440zxmIU/0xuSxjq00z2eCTHZ3hRn+zk4VCP76izKOz6ycRCeBLXnrv7g393d3wGYWBCVef7iwwY4dV9pee0SBdnm9D32ENiQCY4DmNHBuC5NWRT493XOJP9uJc8p/3GcKn7BwN9jP7bgK7l7N/uOXNt0bkfkFFXDIgV46w8qDC56Bp1ee0DLWX3Hx5azQMnbzVBwlg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fd99c2f-bbdb-46d4-b00a-08df5d5a90fa
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:26.9238
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EfhFAl6HvWlqcSw/XaA01ACD2wwaHpA5N3te3wxXlD2SdPxdoJ4dQwDiyGQomY89j1LVQSnilLbGB4QRKo0tWw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634774-F0FTCHR_93aJ
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634774;F0FTCHR_93aJ;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Let phase_offset_get and phase_adjust_get return -ENODATA for a pin the=0A=
driver has no value for, and leave DPLL_A_PIN_PHASE_OFFSET and=0A=
DPLL_A_PIN_PHASE_ADJUST out of the message in that case, as=0A=
dpll_msg_add_ffo() already does for the fractional frequency offset.=0A=
Today any error from either callback fails the whole pin dump.=0A=
=0A=
A driver that measures the phase offset only on the input its PLL=0A=
tracks, or whose part holds a delay larger than the s32 the adjust=0A=
attribute carries, has no value to report for the pin, and a zero=0A=
cannot be told from a measurement.  A phase adjust request on such a=0A=
pin is passed to the driver without the comparison against the old=0A=
value, so the delay can still be set or cleared.=0A=
=0A=
Document the -ENODATA return in dpll.rst, at the two callbacks in=0A=
struct dpll_pin_ops and in the netlink spec as something a driver may=0A=
do.  zl3073x and ice report 0 for an input they do not measure;=0A=
converting them would change what they expose, so they are left as they=0A=
are and the documentation says that some drivers report 0.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
Reviewed-by: Ivan Vecera <ivecera@redhat.com>=0A=
---=0A=
 Documentation/driver-api/dpll.rst     | 12 ++++++++++--=0A=
 Documentation/netlink/specs/dpll.yaml |  7 +++++++=0A=
 drivers/dpll/dpll_netlink.c           | 14 ++++++++++----=0A=
 include/linux/dpll.h                  |  2 ++=0A=
 4 files changed, 29 insertions(+), 6 deletions(-)=0A=
=0A=
diff --git a/Documentation/driver-api/dpll.rst b/Documentation/driver-api/d=
pll.rst=0A=
index 7c117ae37cc1..cc3af0680f22 100644=0A=
--- a/Documentation/driver-api/dpll.rst=0A=
+++ b/Documentation/driver-api/dpll.rst=0A=
@@ -195,7 +195,10 @@ Phase offset measurement and adjustment=0A=
 Device may provide ability to measure a phase difference between signals=
=0A=
 on a pin and its parent dpll device. If pin-dpll phase offset measurement=
=0A=
 is supported, it shall be provided with ``DPLL_A_PIN_PHASE_OFFSET``=0A=
-attribute for each parent dpll device. The reported phase offset may be=0A=
+attribute for each parent dpll device. A driver that has no measurement=0A=
+for a pin may return ``-ENODATA`` from ``phase_offset_get``, and the=0A=
+attribute is then left out of that parent device nest; some drivers report=
=0A=
+0 for such a pin instead. The reported phase offset may be=0A=
 computed as the average of prior values and the current measurement, using=
=0A=
 the following formula:=0A=
 =0A=
@@ -221,6 +224,10 @@ granularity that pin handle shall be provided to the u=
ser on=0A=
 attributes. Configured phase adjust value is provided with=0A=
 ``DPLL_A_PIN_PHASE_ADJUST`` attribute of a pin, and value change can be=0A=
 requested with the same attribute with ``DPLL_CMD_PIN_SET`` command.=0A=
+A driver that has no value for a pin may return ``-ENODATA`` from=0A=
+``phase_adjust_get``; the attribute is then left out, while the minimum,=
=0A=
+maximum and granularity are still provided, and a requested value is=0A=
+passed to the driver without a comparison against the old one.=0A=
 =0A=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=0A=
   ``DPLL_A_PIN_ID``                configured pin id=0A=
@@ -260,7 +267,8 @@ In such cases, users can also control the feature using=
 the=0A=
 ``DPLL_CMD_DEVICE_SET`` command by setting the ``enum dpll_feature_state``=
=0A=
 values for the attribute.=0A=
 Once enabled the phase offset measurements for the input shall be returned=
=0A=
-in the ``DPLL_A_PIN_PHASE_OFFSET`` attribute.=0A=
+in the ``DPLL_A_PIN_PHASE_OFFSET`` attribute; for an input the driver has =
no=0A=
+measurement for, it may be left out (see above).=0A=
 =0A=
   =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=0A=
   ``DPLL_A_PHASE_OFFSET_MONITOR`` attr state of a feature=0A=
diff --git a/Documentation/netlink/specs/dpll.yaml b/Documentation/netlink/=
specs/dpll.yaml=0A=
index 8fa789a50273..725340a62193 100644=0A=
--- a/Documentation/netlink/specs/dpll.yaml=0A=
+++ b/Documentation/netlink/specs/dpll.yaml=0A=
@@ -456,9 +456,16 @@ attribute-sets:=0A=
       -=0A=
         name: phase-adjust=0A=
         type: s32=0A=
+        doc: |=0A=
+          Configured phase adjustment of the pin, in picoseconds.=0A=
+          May be left out when the driver has no value for the pin.=0A=
       -=0A=
         name: phase-offset=0A=
         type: s64=0A=
+        doc: |=0A=
+          Measured phase difference between the pin and the parent dpll=0A=
+          device. May be left out when the driver has no measurement for t=
he=0A=
+          pin; some drivers report 0 instead.=0A=
       -=0A=
         name: fractional-frequency-offset=0A=
         type: sint=0A=
diff --git a/drivers/dpll/dpll_netlink.c b/drivers/dpll/dpll_netlink.c=0A=
index ae8d6b2262e9..5a937902643f 100644=0A=
--- a/drivers/dpll/dpll_netlink.c=0A=
+++ b/drivers/dpll/dpll_netlink.c=0A=
@@ -388,8 +388,11 @@ dpll_msg_add_pin_phase_adjust(struct sk_buff *msg, str=
uct dpll_pin *pin,=0A=
 	ret =3D ops->phase_adjust_get(pin, dpll_pin_on_dpll_priv(dpll, pin),=0A=
 				    dpll, dpll_priv(dpll),=0A=
 				    &phase_adjust, extack);=0A=
-	if (ret)=0A=
+	if (ret) {=0A=
+		if (ret =3D=3D -ENODATA)=0A=
+			return 0;=0A=
 		return ret;=0A=
+	}=0A=
 	if (nla_put_s32(msg, DPLL_A_PIN_PHASE_ADJUST, phase_adjust))=0A=
 		return -EMSGSIZE;=0A=
 =0A=
@@ -411,8 +414,11 @@ dpll_msg_add_phase_offset(struct sk_buff *msg, struct =
dpll_pin *pin,=0A=
 	ret =3D ops->phase_offset_get(pin, dpll_pin_on_dpll_priv(dpll, pin),=0A=
 				    dpll, dpll_priv(dpll), &phase_offset,=0A=
 				    extack);=0A=
-	if (ret)=0A=
+	if (ret) {=0A=
+		if (ret =3D=3D -ENODATA)=0A=
+			return 0;=0A=
 		return ret;=0A=
+	}=0A=
 	if (nla_put_64bit(msg, DPLL_A_PIN_PHASE_OFFSET, sizeof(phase_offset),=0A=
 			  &phase_offset, DPLL_A_PIN_PAD))=0A=
 		return -EMSGSIZE;=0A=
@@ -1455,12 +1461,12 @@ dpll_pin_phase_adj_set(struct dpll_pin *pin, struct=
 nlattr *phase_adj_attr,=0A=
 	ret =3D ops->phase_adjust_get(pin, dpll_pin_on_dpll_priv(dpll, pin),=0A=
 				    dpll, dpll_priv(dpll), &old_phase_adj,=0A=
 				    extack);=0A=
-	if (ret) {=0A=
+	if (ret && ret !=3D -ENODATA) {=0A=
 		NL_SET_ERR_MSG_WEAK(extack,=0A=
 				    "unable to get old phase adjust value");=0A=
 		return ret;=0A=
 	}=0A=
-	if (phase_adj =3D=3D old_phase_adj)=0A=
+	if (!ret && phase_adj =3D=3D old_phase_adj)=0A=
 		return 0;=0A=
 =0A=
 	ret =3D ops->phase_adjust_set(pin, dpll_pin_on_dpll_priv(dpll, pin),=0A=
diff --git a/include/linux/dpll.h b/include/linux/dpll.h=0A=
index 7a6f8796cda2..46980b419e1c 100644=0A=
--- a/include/linux/dpll.h=0A=
+++ b/include/linux/dpll.h=0A=
@@ -121,10 +121,12 @@ struct dpll_pin_ops {=0A=
 	int (*prio_set)(const struct dpll_pin *pin, void *pin_priv,=0A=
 			const struct dpll_device *dpll, void *dpll_priv,=0A=
 			const u32 prio, struct netlink_ext_ack *extack);=0A=
+	/* -ENODATA: no value, DPLL_A_PIN_PHASE_OFFSET is left out */=0A=
 	int (*phase_offset_get)(const struct dpll_pin *pin, void *pin_priv,=0A=
 				const struct dpll_device *dpll, void *dpll_priv,=0A=
 				s64 *phase_offset,=0A=
 				struct netlink_ext_ack *extack);=0A=
+	/* -ENODATA: no value, DPLL_A_PIN_PHASE_ADJUST is left out */=0A=
 	int (*phase_adjust_get)(const struct dpll_pin *pin, void *pin_priv,=0A=
 				const struct dpll_device *dpll, void *dpll_priv,=0A=
 				s32 *phase_adjust,=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
