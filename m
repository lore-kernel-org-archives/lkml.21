Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169122;
	b=5W0C+cgTyVzasf4RnsICd+NfbmAqWLE78WyXHOyVlrzjcA8/mKND7hoiUGfqSPaLpNqb
	 uYUFZrolmuz3E3YKh30OTtKKF+RtRRIopBTZXEVWtYsra7cjKIhxcLhKh/XJQDP0S/ah/
	 Keam/ASElZu9mJGrjBhGjuDODGTRjvBRSLU1KbZ+W4UoW36ZNpfVtfqrOcaAWlpBVUE1I
	 MChlwswHO7k+rvqQkOUCKxx7/L+ifSkkCTfh1VZbaqrZ9+SaCPZozkLskBGhYy4vuhdya
	 9PIsAFbwNbZVYfQeqRAiCkE7v+yuQ1+hUUYnBiPO8QBwubDtLaQ2QmkXtxkLga/e+Gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169122;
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
	bh=Q3s++VmxsLgazzuad+MpIL6GG4MNM51BLsk1Kfg9GAE=;
	b=pWBEoCEx71fv0s3kOM3JgTtCRlzl3ZTU9RZpP5nWliGlc4BfVhGoWMLBDYmvUEmIrspz
	 o9QqZkQBTv23ocOXmVibl6ZZqPrnSMZb5GotmFWYlszGwG4XVGumfQjm7EBMCNn7mxypr
	 u6F/OUsIo2iiToBmVYEVQ7CIcSUDNGSI6OrKBgXw0qqciQSUWq/hlksp2TNM2EQoNorMw
	 wQcSKKi0ptVS9NEYC6r2ZWO4AS7dd16m/o11m0cJoB3jNPXeK6bNIUTJlzKJOqKkC+pdM
	 dZIvtlSZNslCybCjn1ceID+VKuW74wJp00ZTN5gRePJGqo6OwOoVr9s0lCA14K4Ebnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=kNqzs7lQ;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b="XJClN/01";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94650606A336;
	Tue,  1 Dec 2026 23:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94650606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=kNqzs7lQ;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=XJClN/01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Q3s++VmxsLgazzuad+MpIL6GG4MNM51BLsk1Kfg9GAE=;
 b=kNqzs7lQ4kEaJTUAoU57w4XECedsOOjZQQsuc5roEmYQIiPRUodMh/L9G/BkOS5LziN9MgMJmfIZMNkDZ6wOFyJQPJAAmQYFxGI68Tbm2Xh3ZPxPyME0bt9OlSYqxneDMUGsAE8DVpSWzbs+xR27Ger7HWAgR5AiEIZ4x6IVUM3IUch0y21Wf5pIOGmIq9/kzd4SX4bN4Ufj5fvMeZaZagrCuvJw0ao4IoCPMj/TOjPD5yEtHBt312EyWhKeEU2ww0yrnEKIvw2Gd+ELS6W9V3wGM3adIiapxx1jRawYW7Ma5hGYs4G7+3IwmT2fuzZ1xQ12TPQwNRO6rkxfUhBnwg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 1A38A300073;
	Tue,  1 Dec 2026 23:51:54 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OSYDvLBLoQagzO4dBL7wVPzWAWPrsIJmULxKo2kHLJm9PbvqbyrUQ7IpYsBbFn2LzpXUobjkFDQi3WGBvQF9bdb0z/j2Q2qDgQ+kzZl6We76Pj53GJyjbmnbFUBxK2WPnHdK3VszZUyF27PU5JA08PDTPshYlDPTlNq2PfLDSF7OilQaVFF8TLNLzSRpdYpbjDMbi7vEgQocnWHEIU8rAdHuzIQ7bNN/HE9mbiqmF9yTFe38VY08+bXIOC+oqcew3S6PTcaAEKlByhs+RLJLBenyO00UChznnoEvZxrfdb/J+040A4oBYxlkL3LnPc6+1pWtrGUy2WdFYJP/KS3kRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q3s++VmxsLgazzuad+MpIL6GG4MNM51BLsk1Kfg9GAE=;
 b=ipdcKlzb1bmiRNRnehL/nfjJVoLwX25LGomtYRC/xd+ACijyN12cza0RbdaUIJ93IB58Cj4kwlySg6RLM7wBV9JAhFHkuoD7g1czNfQvSKIb7taDoim3ng+P5wIWDnT3KZ8biKVh7JbjN0NVzNIwLFILwZliMx6ZQu1zBfAladbBcLb5MicCudYvrjtuQfnxSTPfiaX+SwmTJUHlsLnyl4IqY2XA1xcRcLHiUC6vOS3/D8uh6TeAPWrcpkNa0+S0nhqYpyx9q12uSeE9p8InAHchONdGpEWKOx/mSTdfmZJymC4aCLSPFDfkEuAs2fpEwjoCpS1n6j+N18xKbiahrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q3s++VmxsLgazzuad+MpIL6GG4MNM51BLsk1Kfg9GAE=;
 b=XJClN/01vdmoOHrR/OXQgXIRiF9yEe03Sxa8W3knHQbw25lKSvDgg8g/bDoLc/ezpySJFvdPJNQdgtJaRbR8Wu+M6dNwJOIAsZnrhnQDi3g/R3lj0xtZ6NBT5y+G/cGdDzTQ60LKY8QD3u5/BfZ4Lvmf+kg4sUEUTqD59jTJ21PGMhm+7A6Ln4UXNUIL+opCkNSuWYyE1qDEUQqgbgdqQPjzEIbSsMRGyRwkwVcBcg9ixw92Wf9p8V4+Y/aEv2xIEKr8WsJWzsFFy+UwLSVjSc/S+gjMPf2qE7xGpTjZn7tXCY9p9QdTVctQUlveH2iPH6IleJr1vsRrzzHP8xOovQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:40 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:38 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "ivecera@redhat.com" <ivecera@redhat.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"cjubran@nvidia.com" <cjubran@nvidia.com>,
	"Oleg.Zadorozhnyi@devoxsoftware.com" <Oleg.Zadorozhnyi@devoxsoftware.com>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v16 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Topic: [PATCH net-next v16 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Index: AQHdeHlpn7gGMIng80ud2bjqx5eLSbc8Z+EAgAyE7IA=
Date: Tue, 1 Dec 2026 23:51:38 +0000
Message-ID: <20261201235136.95422-1-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-2-arouhi@sitime.com>
 <179548083428.3135.1533890996902964782@kernel.org>
In-Reply-To: <179548083428.3135.1533890996902964782@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 05567145-3ebd-49bd-6f2f-08df50060a45
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003;
x-microsoft-antispam-message-info:
 zEXUpngEtnlKkVARXR7HhxjXqPA0U9HWNb5OdhGryNVNWuZWanH2cgSTSpILoovZmrakmRAXmlcc/eT29rbDLqWQBHtqS2pmeITUV77l7FlRFRtOI9BCyUuqrBAV3dvVRkvc4scMrx5T/SYKFpncnlus8hUUOqAn1cvhOXDAYcGu5c4syfRiVyXiDklrGPCE4KciRwvq8nNfTyg+nlUqjENWuvW/VljE79fVs9/WpNsZFkdi3mu/Kh3fbfoXJBfybIRth2JyRtwsbqW8m30Z/YkKP5SfxfrMOxxmslN7T1bUNY4FO92ajVAUd8mgiUgCV4rzkurkoeL2afAE1a7i1pT7m6B6dpnS3UqEwl5HEeScPRa6FZ5AZcKt3wzeFvd5fP6dBpddn38m6FCYRcvaCz7I39vfbwINzRMCU2rJQSaJxZ1LbjpFEw89LItAZU3cMeduwizI1TzeAI0dlNcYe6iis5gH3SG3hYaLdAW9imYe4orYiOzJM6B5uqy31Xw3iilPXt/KqC3a57QzzrF4s+vzqCDIMwm2DUZOqkW+bsxmTaLMvj3B4pXIE3k4QzVbFXOXCJwksoGxDJPp7LTyWY4x3eVBv0TAZPvGHeY5hcyrGnkvhYQd6TohB2E0WyGidbimhlOHpw6ubxXr2vNmwDtZmfj1dJYWh3a9cm6G3WowxOFBNVHV3fBTHULdiBLX8NU9d2PuUEzTVtjYsMblYDEC24PYgyzK2gW0yDNv1D0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Sb8+/gSON8YvwYLzp9A13BKmoHQ7wqXTi0IjeHzRmAUUM3pWQ7tFxGZJcI?=
 =?iso-8859-1?Q?/6rduvZsdG1vr5erh7/LAiNVuI8w07sBqJEz3nOa907yJmx1J6/AYeuU20?=
 =?iso-8859-1?Q?9CK6PuFVwg2jhNvOojWOt6MtAo5qKZuII4TpSk6nTnFFt6jmUoluK3hx6p?=
 =?iso-8859-1?Q?60Xy5X9duj7dMgofK89vMRKS4X09eoyjy/MNGu8bgguleWRyMdKtWavbiP?=
 =?iso-8859-1?Q?FEb3GPRWVjtr9U4k+wOPt9TZJRJdJZM370dF1jMrIiJyJqTCGlCPzqNxuu?=
 =?iso-8859-1?Q?Kj8ib4CRnpI2rWjynlKzGR/p/d9tgP3MKYLZsZQG2LTjUanLgYJ5R2w9/A?=
 =?iso-8859-1?Q?BmR8a9c1TyqR1LtMNR2kl4UVz3WhFubWfW3EJNvbHWWkrsqVLkokaWwHmX?=
 =?iso-8859-1?Q?mSA9Rmue4Khj0SxUex/ZI6nW27TeFkRQLsCEGf8+W4R+QounEnFzpWv+A1?=
 =?iso-8859-1?Q?onCgKQLIOyqpLiJ/AtVNhbX4wJLGVtILQQc0HRocvfpwztOXNek3ZLvH2u?=
 =?iso-8859-1?Q?SXEdZNmAaZzse40AFmNnxP4+fg9/4bQGWKSPtcTSyazC2De5PDUZk6fO5D?=
 =?iso-8859-1?Q?kAJbZkLUFfT1mlT6eLchrCqWsi8DeO9hMZ0+EDkFb+tiaQCM08zVZbakRF?=
 =?iso-8859-1?Q?gdf0ez/rEKQwHUGjf8Zm5a/OMBFveEr0IvP3lr05UNslSNQT4w3OCyzUnR?=
 =?iso-8859-1?Q?6+BlNBoJnhTpDF9xDSLjSZYwaZH6ITNqZKCpVu8Tcwmvkt8rPn32J8JB9p?=
 =?iso-8859-1?Q?MogdMBQFStu4QGcGGHWti8f1ZWjmN85UUei4CabVJ4G0WtZWm8UJAiixHl?=
 =?iso-8859-1?Q?82HFuaEj5FatujLm04/lsUtmxKDYOeLLjdeN/Yfgla4j0SebMv67dR6Q3d?=
 =?iso-8859-1?Q?evtBdclZ1Xks6Q2oG5u3sRHWKa/CRo4nKzYgW5njg/Vd2Me3J1qL/P5YO5?=
 =?iso-8859-1?Q?Zx+KZUBz9+Up8ZUlu5wO7/Xmh/msabB752w0HCd2LihNvQitV0gy+p/YIU?=
 =?iso-8859-1?Q?Qhb7MfN5yKvbR/8IoX0rT5vTyao6D788WGGptnc5FjP97Yghvqos4KCdJq?=
 =?iso-8859-1?Q?e6ECdbNVHfS3uFZgBwPi7cIZFa/Zd3X8rYSpYnwm0ogJIiq4tSQl7WXAY2?=
 =?iso-8859-1?Q?+0dpUkkosiCNCeWkGU3ryrbLoIkbd4aoYP1Yr2Q0oIgFnKGqeV+91kWNYG?=
 =?iso-8859-1?Q?0ldMw/D2Pf8t9ILX3L4B8LwYic7gZ/zU+GSD0+mxJ0YNX5eKzfmP3gpZik?=
 =?iso-8859-1?Q?U/a4GIrWR4G2dC4xTZMTAy98Mi/VRgGcgNv3laqW+v4Brw9WMWoruIKlWL?=
 =?iso-8859-1?Q?jd1GoA6W4bppW5NLLvSa+ym11FNo7zhDWBMjh7cdG/kr+eP7TCtXyv5C36?=
 =?iso-8859-1?Q?MhxFUzeQypPOub9c57ZswpHzzEqnFgvTCYgkR/nI1WD/3K0yH3LV4R021x?=
 =?iso-8859-1?Q?OcQ2ty06QMjctfFgR4/7W7fwH6R/qQPjvty7wZrikSLZfsTnvjJUMgCIbl?=
 =?iso-8859-1?Q?ECN4GaSxhZ3CKE+wEADVQg65f8tDaWUr3tvPU5ePhtIFASN9+RkslHbSW5?=
 =?iso-8859-1?Q?XzF6vRdz67N9+3cO9jgD5RRM65DvCfovmCJ4P+hSJjOoRJgZnJkddTWf++?=
 =?iso-8859-1?Q?gLd2Yifo3RL/ClqO0s47TRjXV1KkwW2Ysscgwkj+mR78CtqCmGYuMoz1lJ?=
 =?iso-8859-1?Q?KBXq+g2pONSvIFaQRK2do5kgySbEn9cDnF5ZaUHzmuA5tKO7XD10Swa3Mu?=
 =?iso-8859-1?Q?oVWt4GGP5JLts3baXjKseHzbeu8MEIi2WvZG76ZpURz/av?=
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
	lGe3O4Jy9aGy/lQ1dfUIPgAkj8FRGdUSk7fhohtbQDAdIwG3hRvECnAbiRIYeJq+fqPCWrRErJnQcS+GkEdMdMEqpSw391B6TJq2LjZetbVpcaZCkmQnI/P8HqGXYUlGb8ZOYJGu8m7peIkort2kqFFX1WYqat6qIqgLpaLNd0wnVdtJtsNG90afCFNsFifah9HmGauPZWE7uqEf+zFMNy3C/3rtTlMq4TAWgFR5CYrYqjtNxAqE8ZJG6KUCgkjqvWoHQyoegdj0pxH9MMPVjgCph5YALbcbn1JxCedcEmcOipei8Btm2pCwf2bonQkkHzqdLgzmxQYRwd+iBflGLg==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05567145-3ebd-49bd-6f2f-08df50060a45
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:38.1930
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ex80AeGXxw/lb9LmBxl4KHYFOBk5EQnKWG6S1VW9iXQwayeELomjCb/zY/oiwqkquZwR0Gvqn4UbTO1MR+2ycg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169114-fHqDtq1WuzcZ
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169114;fHqDtq1WuzcZ;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:34 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +			return 0;=0A=
> >  		return ret;=0A=
> > +	}=0A=
> >  	if (nla_put_64bit(msg, DPLL_A_PIN_PHASE_OFFSET, sizeof(phase_offset),=
=0A=
> >  			  &phase_offset, DPLL_A_PIN_PAD))=0A=
> >  		return -EMSGSIZE;=0A=
>=0A=
> [Severity: Low]=0A=
> Should Documentation/driver-api/dpll.rst be updated along with these two=
=0A=
> -ENODATA paths? Right now it still promises that both attributes are=0A=
> always present.=0A=
>=0A=
> The "Phase offset measurement and adjustment" section says:=0A=
>=0A=
>   If pin-dpll phase offset measurement is supported, it shall be=0A=
>   provided with DPLL_A_PIN_PHASE_OFFSET attribute for each parent dpll=0A=
>   device.=0A=
>=0A=
> and:=0A=
>=0A=
>   Configured phase adjust value is provided with=0A=
>   DPLL_A_PIN_PHASE_ADJUST attribute of a pin=0A=
>=0A=
> The "Phase offset monitor" section says:=0A=
>=0A=
>   Once enabled the phase offset measurements for the input shall be=0A=
>   returned in the DPLL_A_PIN_PHASE_OFFSET attribute.=0A=
>=0A=
> After this change, dpll_cmd_pin_get_one() can still send=0A=
> DPLL_A_PIN_PHASE_ADJUST_MIN/MAX/GRAN from pin->prop without=0A=
> DPLL_A_PIN_PHASE_ADJUST. It can also send a DPLL_A_PIN_PARENT_DEVICE nest=
=0A=
> without DPLL_A_PIN_PHASE_OFFSET, even though ops->phase_offset_get is=0A=
> implemented.=0A=
>=0A=
> The new driver-facing rule, that -ENODATA from these callbacks means "no=
=0A=
> value, omit the attribute", also isn't written down anywhere. The=0A=
> phase_offset_get and phase_adjust_get members of struct dpll_pin_ops in=
=0A=
> include/linux/dpll.h have no comment describing it. The netlink spec in=
=0A=
> Documentation/netlink/specs/dpll.yaml doesn't say these attributes may be=
=0A=
> absent.=0A=
>=0A=
> None of the later patches in the series, up to and including "dpll:=0A=
> sit9531x: model the inter-PLL sync line as a pair of pins", touches=0A=
> dpll.rst, include/linux/dpll.h or dpll.yaml. The sit9531x driver added=0A=
> later in the series returns -ENODATA from phase_offset_get, and from=0A=
> phase_adjust_get when the delay is above S32_MAX. Once the series lands,=
=0A=
> the documented guarantee no longer holds for an in-tree driver.=0A=
>=0A=
> Could the documentation and the callback descriptions be updated to cover=
=0A=
> the -ENODATA case?=0A=
=0A=
Yes. In v17 dpll.rst, the netlink spec and the two callbacks in struct=0A=
dpll_pin_ops say that a driver with no value returns -ENODATA and the=0A=
attribute is left out.=0A=
