Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634423;
	b=xH737JWykg3CDz5oogyVZzi6KG56VjMwmbz6gqMnnjKOyUY/z622eD/V0lXVUnUDfPnj
	 oxRyJK9RmazTJSSz19Omr6x8YHxN2YQg014Ift5OYXQbrst/YGeG23IuTYXve5VwI6P8P
	 vFYy54JFEIz4+wAcHt48eA+6curAg7r88OIhetV8S/zLMoty++jyPvPavVE7yUyhA8iyA
	 ovPLiUQ4SX6ex5sKFd+799iKfdUW95bVc8F4eLg8OLiUkCxl9nlwjumK26PAlOlr6WSjY
	 s5hFcN5OqsDDOXWCMIFPPGYKy6+pSBhLimmtu1OM7L17L2uEHH9FPmgRkbKO966fxMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634423;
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
	bh=uX1JuBCbcRRs/dTKT7ukb3mr0nB8UNZID9QVKGKf/vI=;
	b=mLMVdl5ch/ZGtijjOEiYpOc8jY82H79fpGWQ6bzFAap3mcsoNJjHBSya3YG1eJZprr+X
	 1NKwLP+/PqRIP3FDrXmaAY2cdzPaN+uO/vVtPEJzKkZ4RzjeoaUKPSyEpW0kvqPewiaOT
	 ao2+vUb7wHLqeLkru7ZOW/Dy1Uzd6MoTSeSNopGJNwjnOBVTyVNJc8Wh0lYh0gmPyl1yM
	 Qkdj8xFznLe2N2YDsY8hCsK1JcAyNUdNCalOnGwaUFLqYZzHwKWE7O+6lyC4dIVr7pJDZ
	 n6CPHNQ0RAfAwlxVuE/g524artabY5iuneDJvDgOLHcRRYnGc7ZRxGpb0wZ5S/Q+f0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=eAoY9Xcs;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0rQ2CmiN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B80606A689;
	Fri, 18 Dec 2026 22:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B80606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=eAoY9Xcs;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=0rQ2CmiN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=uX1JuBCbcRRs/dTKT7ukb3mr0nB8UNZID9QVKGKf/vI=;
 b=eAoY9XcsICICDGT+lBlaZl6MmpN2kQSjcHsiJlXjqVi7571NXtiCg3iDOiJj2kdBIbthRos4D32U7owm8KgYfec325N8RgyDc88gOm/9p/1S0iEt95ix3XtbDzJuO4Azb8ajtUow8E07TIrZTjkBJFKrg8KeQzZij52lZdlR3KnNq5TxOoMXhBoQmMcesokIGsy8M9JAFP4uigEebRFeh6ToeeNMIyCdWR1PdlszGRBnk+WwOnVW537PBI+MZJLtQeLNXOdKwmmUe8ehbSEVQjovGpzSMFbHTdTB4nuMidRTaMUgJ+GzgXLGmwlb2VJ0AjNiacXBTBNwuiBXKEogjg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11022089.outbound.protection.outlook.com [52.101.43.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 9C52F100064;
	Fri, 18 Dec 2026 22:53:34 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qPkEKvBgYJr972AD4YRU5eKgS8nwyQvBt53O8A5wkGyeU40azeKrjAk/xsVIXxSVnVTT+UyFaQEyQb7WTeenKJA1tU6GC/a71SrLvhSBzPqzthEsREnZ8wv1bdgDKUADDgcoDJd9SvUfiPLI69hh8tTh+To5mWmpH9ORttGjNC/k1+hELq0fM8rhsLp5wneKJPBDi3czVBiVEazCRmSyf7GAt3LpZUzLMG76vyC0vL4Zj5BYH0F5mLY7P+RdNuOJrIira3FxsZBcA/3taDH+0nft/Ex/l+OchGyWgKTknDHW5pOWtnIzqugK7YA8DKYIG2msLgD7UFykFehHNqzl1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uX1JuBCbcRRs/dTKT7ukb3mr0nB8UNZID9QVKGKf/vI=;
 b=reUaN7fzESxTJ7vR20YzKnT6nVpYdJaTbLaXaJRxiJ6SgoCQS6MqjdALOeml1aLb0c/zbUXZSpN9LulmhOHPCMu+VPhX2cI9S7Z3Tm/plItb4gyvK9TNrQ0LVcaw4cUuyfHiC7PxZInVajIeWymvHL7/u0n9Y7UQN60if4yly8IbtHuUDA6U3kEbYyC5F8eFMsll11W0416F+6z8Cq5cC3GX7q4lvWgFQUh5YMNgji/u6CX8bcO65rE7xCTS3O/roVxH9a4PO2FKN1lCHSpktZXvUL5OMQyj+CbKR4zfFZorn5DiUXl/E1+nLUV/59WHsLrAjklMs5d/GeEShvZrqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uX1JuBCbcRRs/dTKT7ukb3mr0nB8UNZID9QVKGKf/vI=;
 b=0rQ2CmiNrL1zcyn/7+B0RrCae93wnG5yZ5dS4WF5/c0kJEzyYJ/BC1BSDawAPKCOdS3IWyW065ZmOKU7+TLL3FVAdbErWbgd8gXSXWIu0Vh9PXCcBVrFUasD4hYYo7QqE442vp60Qjvs/U+8AdmdIBEY0Wy7GlnQ7MiW8U8tcqcUaOUdtjbonK54pYI4zffE9B1JR4xq5RmJ1+Fqdhz21I68CpEKUnvOABViKh6zYM9+FdnwqImjn+qjcYK6O8GdGJW66XvCLf5euQXuugllGKpFvodslQppJKrHSL11IqMdpYzjWK1jbAlYS8ESF8tchw5A6B85Wlec4ywtmGnVrw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:32 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:31 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "ivecera@redhat.com"
	<ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "kuba@kernel.org" <kuba@kernel.org>,
	"pabeni@redhat.com" <pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "cjubran@nvidia.com"
	<cjubran@nvidia.com>, "Oleg.Zadorozhnyi@devoxsoftware.com"
	<Oleg.Zadorozhnyi@devoxsoftware.com>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdicHHLchpt1N2qU+Y3rZ+sV0QirdaKg8AgAlHlwA=
Date: Fri, 18 Dec 2026 22:53:31 +0000
Message-ID: <20261218225328.60623-3-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-7-arouhi@sitime.com>
 <179712424857.3136.16547765891626593639@kernel.org>
In-Reply-To: <179712424857.3136.16547765891626593639@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: ec2ad65c-f52b-45da-f90d-08df5d59bd50
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|5023799004|4143699003|6133799003|261009223027099003|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 Gn7mn5zgUNijSoIyaT7PiQhMQWa+6VoeOxhFyGZPZyVamsn09yyuDPdv5AvQDYKFksPL5yLx/3dtVVBoVS/nNKifnN4x9FzopGnY503q5oHZGQLgG8TzWyjG5UbwX3PR6J+xj55P9rm79n+VQ19Irk+Rq1ji2r4mF+kpJWseeIuhZTN3FhX3cixCXGJHjj7iQlI6yGdaqLJdgcfYtgnxO9Z2eGK/xFbzXT7bazEiUA8NVKGwrb/FE+FCuMjlLCbTrScgAGSCrOSYKs+e0D0ELj9Wqcdujjgjy6Uc23B+zUfZ68E0BSai9Y/Dd1PDNxsnCXmo7zIKAE/sZOC6Gs6OhVEBGKhireFjZvEuOYeXWZMOKKH43FqQT7rSaWrODKOJdwIvnn2Hoy+P89YaXkliiWS++7bv9dItrM5i/Y7k8B12eocu4Rdl8fhsu/EkD8AF3QoJbZgiage9+SQ2RnYADyxyQIb0Fm2FJQuWSMfTKsYd0d8lJAPghIeHQVlSo9gzRqlIKUuhGpPuDkWwU9vVnc5Dw32bdYYD4keQRIC+5MHMFZvgjEzWyCwO57RUMOTRlj3CXhplrC0ZTp2dRGWI/OQXsMgitMo6/jNbiZ1TLM51L/xqlGv7e7Y5tp07UvmlbDTge02NSkJz+540LjgVjW61AS2Ta+9fXs+ZPDFYCk7z8ap9SJsRx4QOhiY1d4tM8ZpTMzX9eukwpzc8ujNHWjrLLnHDMTdEccHUqSw1U0A=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(261009223027099003)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?KEnsLD3bO1GN6yhxDz3irv+NtO9RU0a2evkV+yaqn2KXwRjXhoA4boRvy0?=
 =?iso-8859-1?Q?ErLMdY7loL6VPNvkyolXrVbuIfoP3E6wmAbzHZVKfygU4KXDBiKmDgA+mB?=
 =?iso-8859-1?Q?SMLk+aQi6DGT9yDd6AcCt9HUWx6pE3QD3WsMA691cxZupuc4Jw0X1IZW/m?=
 =?iso-8859-1?Q?EV9cr+EUYMkA4ZbY8KUeBc/7YxekHd+R4vhsRAk57Tmg6tcNg/EoGH4Tid?=
 =?iso-8859-1?Q?ybGzzpz8ekjn0OSha6fZdp9l49LSP2zpQPik21VEX2I47RCGUKig4/bKxK?=
 =?iso-8859-1?Q?tpMB9wSc3LYgv0uBaWz8ZngVxtVbkzPBAw2vvzmA79MwBpDj0TZFMATWSE?=
 =?iso-8859-1?Q?zlmAu+0hkO2o854DoporUjYr5JpP9Ygqy7qCFBpqYaQPJNqK3qx1G5OL+2?=
 =?iso-8859-1?Q?FVLPxMrAR2UnKDaJx8jVKP3R5QPyNnwY9WIlCImaS293dHxlcPgwuLz+T/?=
 =?iso-8859-1?Q?evF7fQcQB9VTeY8/24/93skup2fvtvW/DrEt6QoYRLYURd/eVBXqyo5qVv?=
 =?iso-8859-1?Q?yi9T8HumT4EXZ7a8eU8eomhBAJVudWh+fnPNyoVs+etubiK+ckkoP1+UNE?=
 =?iso-8859-1?Q?mmQdFFDvMu1aySrYawCM0vJc0VXc0BE1HINWG5WUpMil7Vr8a8ea0gk/1H?=
 =?iso-8859-1?Q?yvmNh0rbb0Hg0sJrdPCXePvcoVAE/3gn9WzmgfFeK5lDX4JoRgb0+581ix?=
 =?iso-8859-1?Q?AlMz7bgckhVwhPOTPbbx+SFtfmNIbove7fgZzgQfEUSSy/Xyiv0J45ENCf?=
 =?iso-8859-1?Q?v9gx/lYytZ2x2rJcuPB6iszPGaV5cJxDyYoAmWfkyNzcdGcjpCkk1I5bot?=
 =?iso-8859-1?Q?8IBRbKXQ54AC3zDtLM9Jv7HTFviYomg4v+2KBLXJmVH+skFFYI8MQdwGpX?=
 =?iso-8859-1?Q?f/wqut4v8yrpMP6kuFAA3016PwGeZQ1HeYSz9CVCTlLpvZAPeRZZllXQq/?=
 =?iso-8859-1?Q?wktbHnDK0oY4wqWt+sh3ZVjZS7R5Hvbr79TUXhkYyrbya26pMJ9AnV6cBM?=
 =?iso-8859-1?Q?rWdAmfQp7eqVHuCj9ywS52cs6ImASCYKeSxCiScB5GZDA/aAFjHZEhcvSS?=
 =?iso-8859-1?Q?mtYY3L0c1BpB+Mi4QbItE106KCk5/hxzQ3LohF1t+U1LHYKVLd84rU6ANQ?=
 =?iso-8859-1?Q?g2IdsOTVcAn/q3b9N40uFIjiR8H7XTrEeST8iv18wPGmvs4anTFY0g/x4t?=
 =?iso-8859-1?Q?5m/aooB7dYvsWZo9zng3n6wrSiX13gqsiL0MAW9VsCYX4LNtgFaTe8c/FT?=
 =?iso-8859-1?Q?E4DWr54ZjPCMX3D/mRqsPxAfXI4+ONT9FhLp9O2pi8mh5zLsKZ3qk81ygi?=
 =?iso-8859-1?Q?6MN3a+lGaVgR+xYuetPnUmqN20eKCt1BJNixdqBu4BamnfrGrUAARYlVgD?=
 =?iso-8859-1?Q?lCV3vcOnNfLa7vvoChnEVs07I3lWrd/+5pWSAW7R5lFOZuG8CFiu4j62EQ?=
 =?iso-8859-1?Q?t7IHV/Uut2oN4tRZPjKIrbN3GIEdvqCsXLgDin1hlctyqjIXlpmynCkm8m?=
 =?iso-8859-1?Q?qEGf+abIVkgzSjboRwT4q/xRReyJoxKFloBeR9lYxZTYUl9RaUajxNebcC?=
 =?iso-8859-1?Q?ZIH674AY5dD1aTRiA5MSmoW2QpVWYYAo6b3qRMd5+t9e6/TUjzS6T2uJUH?=
 =?iso-8859-1?Q?CjuIVQWWBIL6kemcA7/MjjTMgfRLO8AFnicEDcup94w2RrZdEYqR+uTKaR?=
 =?iso-8859-1?Q?k9YWrGmwS2tY7snSCm5B+L70hvK3URnB6IoarmsIHjfZGvwK/1rEHBg2c3?=
 =?iso-8859-1?Q?3MR7yAoJ6ZXstKORLFg52WwipLUIoDJhZP2nqnAdx3bj/0?=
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
	DibSaQH9938yG7y+YhaiFGdd7S4H9hlghV2SJKWI5DDKORcG209NeuMj0z3aja7Usf0KshZ6RVarqFaUVcgklim3Ybnyw+1LZg7DUqoIoWe0KpgqkRXZIhq/5GSpMo3lntIIP1c2baS057jrrMQ/dYXQ98y2kR5AAVp34n25jLyUb5B4ZBDrUCkxB44CXUDD+M+EdG/+nM+P8xBwVCKCyujmEEYPaG5vUGg5KGJxwrGtl7HipoaDFLUPPSybCUZBOGZRsMx0+IfBbmyan15vqA5lkB59N6zNjT8r9MCE5qpl395qLaC/zJN/BV7SHbPItNid/cc7vWQOjS6Q2GOD2Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec2ad65c-f52b-45da-f90d-08df5d59bd50
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:31.8539
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yj7qNqmn6bzeSV6/CaKxbgrwmjbJlnaXjYRNiLNsyD+IpGv3IGMzR1iFj6Py3dhjq0vzOnvZ6I5LnUIyGZQ+qw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634416-YE7HxuhKgERS
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634416;YE7HxuhKgERS;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:48 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	sitdev->irq_ack_fails =3D 0;=0A=
> > +	/* No latch set: the core counts the interrupt as unhandled */=0A=
> > +	if (!latched)=0A=
> > +		return IRQ_NONE;=0A=
>=0A=
> [Severity: Medium]=0A=
> What clears INTRB if a source outside sit9531x_notifs[] holds it=0A=
> asserted? That could be a notify register that isn't listed, or a bit the=
=0A=
> table treats as reserved.=0A=
>=0A=
> The driver never programs the INTRB source enables, so the loaded profile=
=0A=
> decides which sources drive the pin. sit9531x_clear_notifications() only=
=0A=
> writes back the listed bits:=0A=
>=0A=
> 	val &=3D sit9531x_notifs[i].bits;=0A=
> 	if (!val)=0A=
> 		continue;=0A=
>=0A=
> The poll uses the same routine, and irq_ack_fails only counts I2C errors.=
=0A=
> Nothing tracks an interrupt that is asserted while no listed latch is set=
.=0A=
>=0A=
> On a level-triggered line with IRQF_ONESHOT, wouldn't the line be=0A=
> unmasked on return and fire again at once? Each pass would do about 10=0A=
> paged reads under multiop_lock, until the spurious IRQ detector disables=
=0A=
> the line.=0A=
>=0A=
> On an edge-triggered line, INTRB would stay asserted with no new edge, an=
d=0A=
> interrupt-driven updates would stop without any message.=0A=
>=0A=
> Is the list guaranteed to cover every INTRB source on these parts, or=0A=
> should INTRB be masked to the listed sources at probe? The handler is the=
=0A=
> same at the end of the series.=0A=
=0A=
The table holds every source of INTR_MASK_1..9 with its defined bits, as=0A=
the comment above it says. In v19 the poll also enables the line again=0A=
once the latches clear after failed acknowledgements.=0A=
