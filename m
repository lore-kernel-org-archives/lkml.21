Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634781;
	b=uILZZ13u8INDO6wL58+Jl/Rr5Wa8NMT6b4gbaoUIkfXDwP/fro3hKyoOj5RiglukI5z3
	 wPezsXSQEWna7ZSLQTSfcjByp+UO+WsumquNvsTYqRcjNEPcLvOqGLJ9eXIH6qUI8mpcr
	 jy4jX9aJe5qmyC64ZQLutntdwU8IkvUYfZSkW6pH/UnxvaOVc5+4KTQr8pmjLLwI3+GYi
	 KFkquE9Q33onvCieirHEuUFyg/2TIoPa0bRNj79Q/9kyCk2loXfnGNF7+NhUohwGmbrvP
	 pw/TGmnR5lQEIfWqVcjgjo6sUu+JQYoOfaKHDjsOQS4SNbtZtHrFeU6WH1bbE6zHCmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634781;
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
	bh=OyRPALFmcgqZs2mL02AfZis/hBuepNq2NMU6Vk0B1jg=;
	b=L+kOFdOozEA47aKPDMb8DqHRT7T+TPl05b5vx3KrP/ykwqr4p+RMrfN1U3jlSwJZvvp9
	 spogk0AM2Vqs+A8nX+/rhwWuCY56IHV7Ow16L9jJaVsCDHzEcIdhAjESgEv4y2YQVNBRy
	 6AzUR6JCb9xblItoVxDQkmCv1Gx4aHk6p6M0g7P2c5mFOu4GOrp1w9vEQRDqYs56rMcsp
	 zOIqTh/X/81Sbsad4kLVvyDYFiUwjYzkqTotkLNKt9oAVOZdckk2Le4/1RMnxWiFsrTZA
	 XXpHqML/IN+ke+Vvlgazd1pPBkT7yFunB+oGCL90ve8KqLIbFZ/+K9CrN53t7eIjP3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HYIoj7gG;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=uLoBJwdJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6908A606A69A;
	Fri, 18 Dec 2026 22:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6908A606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=HYIoj7gG;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=uLoBJwdJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=OyRPALFmcgqZs2mL02AfZis/hBuepNq2NMU6Vk0B1jg=;
 b=HYIoj7gGM8JIc3ZSr9HHwXOwqdHCxLwYtYK4wMfZ0c61U8XXFBonSoMzJggZZuqvjsuYC+uMHdYxKtnzGV1mHrwWDKqE2/lpFh0l98Nz1N7DSC4Y7ITzu6RNpnjFO2D/mA4HJOZnIJ/xGswlmLj7MYQEbR0g2YWK5YuON+rAeGwi3n1krfjCfN4OOvrQdLOjB4AQHtYZxT2K7zMzfP6zsnvQNgSqirgKkeALI2nepEGdLm5pCX4FQe9XjNOJ6FP1H6yuoq330L+1FXYVkhhtDlyTVB6AzbA/StNW1EK9hqlLwU4muz1wt0yljf6u+FU2mTKr5FqvNzzAKZvPdz+hnw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021123.outbound.protection.outlook.com [40.93.194.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 9E6419C009A;
	Fri, 18 Dec 2026 22:59:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CjeYfrGBUCoT6Azl9CDORlJ4k6nEYoQ7+R73dWga6BFLcSqDorSDvy3O3PSQnx5oWFYy6uOYHStuXxpdBWDA54FKIPDrLS3XrQ2F/aiEfBlAoL5DS002LlJdhbzWzo1QePtta2PbUkU0SoQHTnem7QxHfLU3ucNsvncXyjIJfA6839LX44shsPaLK/66lDto5CLYIwwgeKJdapz3ZreCnr47FclOUJPa1aOhkDKSrZvoLhRzlUKgvOy61qMWfoxulEmZnvC9Hk5kSJchEfAkf7dph3jak3jiSmvSqkrzWWp1RViX8+qGkSY6eTWDjNgjmDVguIzn2iqGu4DJlPiFyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OyRPALFmcgqZs2mL02AfZis/hBuepNq2NMU6Vk0B1jg=;
 b=erAZw0pPyYLu4JYoj6ZdZ/nzHQOMAD1N6R7KvEhc8pgpusji+01+8szxZ3FfcQt5y06C+UcI7Pr7YqUJUaoHnmMr7wz+7IXwEPrL2cs2M/qsoPYkyHqlwdCwDTnifos4bGH2UkrtVXgFVTH36yqBMKlrYy7PjP6n3VxqQhbuj/CnQga9YSz0p8Zfii7R0hptqD04wlJs9jHk6tiYIXV2IOj07xde/7mwr8oyxki64K+1p651PMhwE9KOkbHBsyfUVKdsrvn4ShyjauXmpC4MabpOF4b2x8pwz7Cpva8FWk8Sz/YT2MLqhQh2bIGRy1EshD+YUYRdFaSIszI4BNXN2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OyRPALFmcgqZs2mL02AfZis/hBuepNq2NMU6Vk0B1jg=;
 b=uLoBJwdJJExPsWJ4MAhzjKcL53IqZ7GgNbTh+zXry0ljjzQL7ecUVDK8c+CjnzQ4B17TK5cqCdOsz3kYlSCiohg6TG8mgARyrS6JgIwNtfXgSfdyzIZlhYZ+LgY+OvsQE8Tq+Pdbfo16PUTESpnw+1gaaUa2Fv9rb6QvkwPEP1hUZFa1jxW3whETuIi0yTBtb/DBGMGXpWMIvSOfCt0kTqLgM//C5l5j+E0jgjAYLN/dKlBR5alqdft7Hc5h2XlrxOIWTEm0CH4Xsksbpgopzn/M5TDxHeOpNftAd/6cRtyjSFy+gy1tY68F65MSn0brGCQHUT6UFV2rNFrSXWDEhg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:33 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:33 +0000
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
Subject: [PATCH net-next v19 09/13] dpll: sit9531x: add support to get and set
 frequency on pins
Thread-Topic: [PATCH net-next v19 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdj0Nx9AuPFkySR0upi9OVxWm/ow==
Date: Fri, 18 Dec 2026 22:59:31 +0000
Message-ID: <20261218225925.63198-10-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: 358a64dd-c661-4655-7854-08df5d5a94bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|260925021911599003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261009221227099003|260925021311599003|260925022911599003|261026121527099003|261021123027099003|261022075727099003|261009223327099003|261102123227099003|261022105027099003|261009221727099003|261009223027099003|261009220027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 bZLMJQGmn3qxgqS6XPPe/acipxijQc6lUROpWG512nwYoH+HIH6I9iPJhkGKCsp0p4HzOHqzPytqw9X8PNZjWyitQGx8gC/cxwSlz6qpMi65inU//x+dUdw1B5OzFjwmQdYQ+DxC93Haj6gHRvPeq+6NAJke46NK0IlSAaw1fQhl9CGm8emAlY5+nJ5lvQtCQvlobD1QuyWZ7EPYdQoJzc2/+UC2DMiNXzPh7fVGSxx+EMbkKDkeF+80oJIUPAwltvGzPJ4jBglNMuQ+VL5o/JK99c6SrDsRjK2tagadgFmOruGZHSWH//Ppbpet2sEr2Q2djtOIyeV2U/1iBxdp3YMmU4KX8z8zIArK+hw9i69ED6oTvyJyWk0I2L3mLvRoBbB8pmS1/bCWnKwqSC5qPZzcAcdvWBgS2/7RoVj8dCCwY4ZjsfoNdlr11S21MLfw0LZa+PbCKD8xCWoA/XcQX9lkCF/FKxsncVDbfCT0bOF+VMkPEon+bjKuOJy1d4smHxeaXKtL1PqR+zjkpvXKbVQXbVYzE70QqJpGusQ7eEe4Igf2TK46CnE2R6EiruiCJxt0Uvhks/0k5uCVyewCgQxOX0qVKA6wscsmfyZrJDWcPfXDM8Go9QZ9S88ClEIIVQSZJF89KtDq4ie+l4PqC1kb+Bkj5hDDJLEseW5ieIxaJq7VbP1X0ZkCCEulRY+kLTuS07uPLPX1fnkhIEYngckM5fIoL/5cgiImt0IrFXc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(260925021911599003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261009221227099003)(260925021311599003)(260925022911599003)(261026121527099003)(261021123027099003)(261022075727099003)(261009223327099003)(261102123227099003)(261022105027099003)(261009221727099003)(261009223027099003)(261009220027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?67maDrjQ8oX2RTH1wxHj9BfDNDM9OsVRZwwxED0IAFxIrN805MnQnA5F+L?=
 =?iso-8859-1?Q?vPbZPu5dLy2QdsN/5OuoIto+g8QY7v0sBqymeHgaFlA8yCx6/ts7/cRjJD?=
 =?iso-8859-1?Q?FIOhd5BB/t1N+KQEq2ACKkmNFRceSzFA0svL21LCwPqM5FkpaUhxKKcbil?=
 =?iso-8859-1?Q?vMpZyzK61PFW3CnfUbvyKUalFpIlW2MZ2VejDyq/79s9e48yNS4eQWUn7D?=
 =?iso-8859-1?Q?hc5+J4lpgxNQXLa6j3uaPT+hx+lfGnu9m2VykRasZLfTB2ef2J+KgRfb9M?=
 =?iso-8859-1?Q?ST8+I1gdA1tg/1G4v/O+5CqeMADk2qU7gtcCo1aOkRo7g4FMOmpouI3Y+4?=
 =?iso-8859-1?Q?9LcY/88RPFIKGJuWmZqToVrA/VH5yUO4y2RFXWRXD5r/tJ49jAaBIQujrW?=
 =?iso-8859-1?Q?FTNFAe2qn8GfHr/9NpeZKVndxYILLI7CHA6UI3isiBPl7EyslGqkYheLW/?=
 =?iso-8859-1?Q?7ymUMYrdaSg7+aDSJaE57xinWV3yBXey1NX/cz2vt85EodRaHaKgDSSeHP?=
 =?iso-8859-1?Q?60R9kx5UxwkrTYq9AQm1mhhY/9adFZFr/CZa5bcIUZWj73WCqTvI3o6PgQ?=
 =?iso-8859-1?Q?X3+2Akj73r5tVgmdeJ/jG72Jg5r/Dbzt8rSAif+ECGqIxZienDaKOAgmLX?=
 =?iso-8859-1?Q?uVPKGHYxZg6aJB7SFBAuAYQn0wMHi0S/WPx0ZZtXBLN0/iAhJV/6OsdlE+?=
 =?iso-8859-1?Q?K+geBiGSVAjK6lkzuBWOXvJY5JRmTYLwY5OrJ7FQV8klAt1rf2o5C0MVJy?=
 =?iso-8859-1?Q?a6pP/zK7W8DHpYE1JWXEW8CwAiY6GMWwdxlUGMrfaEDr26k76OPDYBG3We?=
 =?iso-8859-1?Q?6HHEDRMmODX1eiCD2RJJQbZAoHBaf+GrwIjJ5wCASZbpmKsyj6qQOWe+TD?=
 =?iso-8859-1?Q?tXzLbrB7mfYWHsIqEsxybeMUO/smBExMRUBQ3Uji4FZL6xKVKxxEu2/DAr?=
 =?iso-8859-1?Q?7oxdTmeIGycZpl1znOZiRJFiwIhS8BR+SjjLHI1prkhQcFjSMuJdRhQs1G?=
 =?iso-8859-1?Q?1g4H+1oqk0ULG1oPiwI25ZIq9DP4COS/DRlXmgKj5MGmfJvVvrtfQEXTMO?=
 =?iso-8859-1?Q?kxHZdyPBOmjVz92hXG4KvBkI2BTvbgtQKCfvsib4POqwREhQVL2Icxi8oA?=
 =?iso-8859-1?Q?vBpRee86rMWf0850O1swdjcrgkBLZxkGfvlQWypUmrZnWdmT4WiQLUDJYp?=
 =?iso-8859-1?Q?RAt5lJpHs7kl3WMdGcnhVyTzH7z6eiTm7LOYgc95GG4hu3VU8s5ezb3mEL?=
 =?iso-8859-1?Q?mbe9Raql1U8wNQdgZGuNb3FXz5jc1yAfPkSYTQ9okOQh32lgHKV7EsKTkj?=
 =?iso-8859-1?Q?Or7r2DxzBv5uTvZhfuEsQG9o3PoyDubT2LIPxuUaYappSVUnmmI1RkWPUD?=
 =?iso-8859-1?Q?delzrKxiNVPn1YwMHhPmM4aVKqIDmOdqYz0xGNuebmSGzo3hHsdDYfxV7A?=
 =?iso-8859-1?Q?8NmlFToFaY48SNaevVTcw5fadUUuQMN39swhWwhAt2VxfbnQwBHjabEAfD?=
 =?iso-8859-1?Q?R4fgtUg3Zjdeb0j3upxySVDf6He3X4/qfpTAF7/NISftIsDZqDiaW7pFW+?=
 =?iso-8859-1?Q?RlyyUNZJgraUPYCSUjyJA8BuGCTG7LAzDM3dJEj962BcpbWWax9sQmbbjV?=
 =?iso-8859-1?Q?Q6Pd1u7tXPUPEy1lEXdWzeUBN0gznjYHZ4rEIxHwULYVuZBd1Nwg5msRmP?=
 =?iso-8859-1?Q?ooHw+tACyP77MsKe8QCypdQ2EQyfAfE59zeIjReLG4NXNMNFex3V57zewL?=
 =?iso-8859-1?Q?S/B4O/fE5grVq5UFiAWGmZz3GqJKQequnqhufBno0Q46kL?=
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
	NF36usYlSs9dW7SCkADAjquJmUxnqj9W7eES8pgsKVYGqtNQei+lLNCeC0RtxLMcRMOsgGpzdrQ65bUsHhvTV34WwANx3phdT2vOV85+EP9/M/uWFpa07ROKdMEasoQ/l2j0ENTJJ2txE/+c9I2MV3WEPJsNuKI/0Y6IZ0csRigGKAYTkIHLLzQUhsQxmacNhw6ekMmBfq+NkA58qkmYsR9aHTB8YiFUCfveQc65e4RlkbwplKVr52WMeg70wTV8rz7ZgAFWNwgNHuC2vsBmKluffQjf6G5/tos4O2uQcQc62hAJ8N87RkuKN4FrS6LLJXRgIpYR/KklyTwAqcJVZQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 358a64dd-c661-4655-7854-08df5d5a94bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:31.4049
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: PCRAxbHxHdmx3SEPvTNxuUDYa/sVMYLM1ZaWkG1+c6xoqa0xDgvhenIGByExARzCqt9oZ7xW9y5Wt1NNs8AFEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634779-7OYYsVRI2b0s
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634779;7OYYsVRI2b0s;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Report an input's frequency from the firmware description and an=0A=
output's as the VCO rate over its divider, cached, and read again after=0A=
resume or a failed set; set it by writing a new divider. The VCO rate is=0A=
Fref * DIVN; a rate is accepted only when the VCO rate is a whole=0A=
multiple of it, and an LVCMOS output neither lists nor takes one above=0A=
250 MHz. An output whose divider chain does not resolve, or cannot be=0A=
read, reports 0 Hz, as an error would fail the pin dump and the core=0A=
reads the old rate before a set; it takes a rate only when the divider=0A=
alone was 0. Cascaded source 5 reports no rate.=0A=
=0A=
A divider write takes effect only inside the programming state, and the=0A=
documented 100 ms settling after the loop-lock command is waited under=0A=
the device lock and dpll_lock. A divider a failed request left in the=0A=
registers, part or whole, is written back before any bank update, which=0A=
the poll and removal retry. The phase flush after it realigns every=0A=
output of the PLL, so a rate change disturbs them all; a PLL whose=0A=
configuration has the flush off is restarted.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 755 ++++++++++++++++++++++++++++++++++-=0A=
 drivers/dpll/sit9531x/core.h |  28 +-=0A=
 drivers/dpll/sit9531x/dpll.c | 151 +++++++=0A=
 drivers/dpll/sit9531x/prop.c |  62 ++-=0A=
 drivers/dpll/sit9531x/regs.h |  44 ++=0A=
 5 files changed, 1026 insertions(+), 14 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index 92617543098d..47983962b33d 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -28,6 +28,7 @@=0A=
 #include <linux/regulator/consumer.h>=0A=
 #include <linux/slab.h>=0A=
 #include <linux/string.h>=0A=
+#include <linux/unaligned.h>=0A=
 =0A=
 #include "core.h"=0A=
 #include "dpll.h"=0A=
@@ -515,6 +516,187 @@ static int sit9531x_output_forced_hiz(struct sit9531x=
_dev *sitdev,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+#define SIT9531X_LOOP_LOCK_TRIES	3=0A=
+=0A=
+/* Close the loops and lock the debug block without committing */=0A=
+static void sit9531x_prg_abort(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc =3D -EIO;=0A=
+	u8 attempt;=0A=
+=0A=
+	for (attempt =3D 0; attempt < SIT9531X_LOOP_LOCK_TRIES; attempt++) {=0A=
+		rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
+				       SIT9531X_LOOP_LOCK);=0A=
+		if (!rc)=0A=
+			break;=0A=
+		usleep_range(1000, 2000);=0A=
+	}=0A=
+	if (rc)=0A=
+		dev_err(sitdev->dev,=0A=
+			"output loops left unlocked after a failed entry: %d\n",=0A=
+			rc);=0A=
+=0A=
+	sitdev->loops_open =3D !!rc;=0A=
+	/* The settling time after loop lock, as on the regular exit */=0A=
+	msleep(100);=0A=
+	sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+			  SIT9531X_DEBUG_LOCK_VAL);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Leave PRG_CMD: re-lock the loops and close the debug window. The sleep,=
 after=0A=
+ * a lock command that went through, is the settling time; a callback hold=
s the=0A=
+ * core's dpll_lock through it, as zl3073x does through its 25 ms NCO wait=
s.=0A=
+ */=0A=
+static int sit9531x_prg_relock(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc =3D 0, close_rc;=0A=
+	u8 attempt;=0A=
+=0A=
+	for (attempt =3D 0; attempt < SIT9531X_LOOP_LOCK_TRIES; attempt++) {=0A=
+		rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
+				       SIT9531X_LOOP_LOCK);=0A=
+		if (!rc)=0A=
+			break;=0A=
+		usleep_range(1000, 2000);=0A=
+	}=0A=
+	if (rc)=0A=
+		dev_err(sitdev->dev,=0A=
+			"output loops left unlocked after programming: %d\n",=0A=
+			rc);=0A=
+=0A=
+	sitdev->loops_open =3D !!rc;=0A=
+=0A=
+	if (!rc)=0A=
+		msleep(100);=0A=
+=0A=
+	/*=0A=
+	 * The debug key register unlocks every debug register while it holds=0A=
+	 * the unlock value.=0A=
+	 */=0A=
+	close_rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+					SIT9531X_DEBUG_LOCK_VAL);=0A=
+	if (close_rc)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "output debug block left unlocked after programming: %d\n",=0A=
+			 close_rc);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* Retry a failed loop re-lock with the debug window open, as the first tr=
y */=0A=
+static int sit9531x_prg_relock_retry(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc, lock_rc;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+			       SIT9531X_DEBUG_UNLOCK_VAL);=0A=
+	if (rc) {=0A=
+		lock_rc =3D sit9531x_write_close(sitdev,=0A=
+					       SIT9531X_REG_OUTSYS_DEBUG,=0A=
+					       SIT9531X_DEBUG_LOCK_VAL);=0A=
+		if (lock_rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "output debug block left unlocked: %d\n",=0A=
+				 lock_rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	return sit9531x_prg_relock(sitdev);=0A=
+}=0A=
+=0A=
+static int sit9531x_output_divo_write(struct sit9531x_dev *sitdev, u8 out_=
idx,=0A=
+				      u64 divo, bool *back);=0A=
+=0A=
+/*=0A=
+ * A divider written whole is not applied while its bank update is pending=
:=0A=
+ * as for a torn one, the divider the output runs is written back before t=
he=0A=
+ * next bank update, so a failed request leaves no change.=0A=
+ */=0A=
+static void sit9531x_output_divo_unapplied(struct sit9531x_dev *sitdev,=0A=
+					   u8 out_idx, u64 old)=0A=
+{=0A=
+	struct sit9531x_out *out =3D &sitdev->out[out_idx];=0A=
+=0A=
+	if (!sitdev->bank_pending || out->divo_torn)=0A=
+		return;=0A=
+	out->divo_old =3D old;=0A=
+	out->divo_torn =3D true;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Update the NVM bank and leave PRG_CMD. A divider a failed write left pa=
rt=0A=
+ * old and part new is written back first; the bank waits until it is.=0A=
+ */=0A=
+static int sit9531x_prg_commit(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc =3D 0, rc2;=0A=
+	bool back;=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs && !rc; i++)=0A=
+		if (sitdev->out[i].divo_torn)=0A=
+			rc =3D sit9531x_output_divo_write(sitdev, i,=0A=
+							sitdev->out[i].divo_old,=0A=
+							&back);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
+				       SIT9531X_UPDATE_NVM_BANK);=0A=
+	sitdev->bank_pending =3D !!rc;=0A=
+	rc2 =3D sit9531x_prg_relock(sitdev);=0A=
+=0A=
+	return rc ? rc : rc2;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Unlock the Page 3 debug registers and enter PRG_CMD; output-system writ=
es=0A=
+ * take effect only in this state.=0A=
+ */=0A=
+static int sit9531x_prg_enter(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc, lock_rc;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_OUTSYS_DEBUG,=0A=
+			       SIT9531X_DEBUG_UNLOCK_VAL);=0A=
+	if (rc) {=0A=
+		lock_rc =3D sit9531x_write_close(sitdev,=0A=
+					       SIT9531X_REG_OUTSYS_DEBUG,=0A=
+					       SIT9531X_DEBUG_LOCK_VAL);=0A=
+		if (lock_rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "output debug block left unlocked: %d\n",=0A=
+				 lock_rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,=0A=
+			       SIT9531X_PRG_CMD_STATE);=0A=
+	if (rc) {=0A=
+		sit9531x_prg_abort(sitdev);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Retry a pending bank update or loop re-lock. The bank update is issued =
in=0A=
+ * PRG_CMD, as Out_Freq_CHange_v2.py does.=0A=
+ */=0A=
+static int sit9531x_prg_retry(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	if (!sitdev->bank_pending)=0A=
+		return sit9531x_prg_relock_retry(sitdev);=0A=
+=0A=
+	rc =3D sit9531x_prg_enter(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	return sit9531x_prg_commit(sitdev);=0A=
+}=0A=
+=0A=
 static u16 sit9531x_prio_reg(u8 pll_idx, u8 slot)=0A=
 {=0A=
 	return SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,=0A=
@@ -1270,6 +1452,551 @@ int sit9531x_input_prio_add(struct sit9531x_dev *si=
tdev, u8 pll_idx,=0A=
 					 chan->prio_mask | BIT(input_idx));=0A=
 }=0A=
 =0A=
+/* Per-slot DIVO base register offsets (6 slots per page) */=0A=
+static const u8 clkout_odr_divn_base[] =3D {=0A=
+	0x14, 0x24, 0x34, 0x44, 0x54, 0x64=0A=
+};=0A=
+=0A=
+/* XO doubler register */=0A=
+#define SIT9531X_REG_XO2_GENERIC		SIT9531X_REG(0x00, 0x2D)=0A=
+#define SIT9531X_XO_DOUBLER_ENB_BIT		7   /* inverted: 0 =3D enabled */=0A=
+=0A=
+/* VCO frequency bands (Hz) */=0A=
+#define SIT9531X_FVCO_LOWBAND_MIN		4915200000ULL=0A=
+#define SIT9531X_FVCO_LOWBAND_MAX		5898240000ULL=0A=
+#define SIT9531X_FVCO_HIGHBAND_MIN		6875000000ULL=0A=
+#define SIT9531X_FVCO_HIGHBAND_MAX		7812500000ULL=0A=
+=0A=
+#define SIT9531X_DIVO_MAX			GENMASK_ULL(33, 0)=0A=
+=0A=
+/* Register 0x2D bit 7 is active-low: 0 =3D doubler enabled. */=0A=
+static int sit9531x_is_xo_doubler_enabled(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	u8 val;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_XO2_GENERIC, &val);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	return (~val >> SIT9531X_XO_DOUBLER_ENB_BIT) & 1u;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * DIVN in fixed point: int_part + fracn/fracd, SIT9531X_DIVN_SCALE steps =
per=0A=
+ * unit.=0A=
+ */=0A=
+static s64 sit9531x_divn_fixed(u32 int_part, s64 fracn, u64 fracd)=0A=
+{=0A=
+	s64 whole =3D (s64)int_part * SIT9531X_DIVN_SCALE;=0A=
+	u64 frac;=0A=
+=0A=
+	if (!fracd)=0A=
+		return whole;=0A=
+=0A=
+	frac =3D mul_u64_u64_div_u64(abs(fracn), SIT9531X_DIVN_SCALE, fracd);=0A=
+=0A=
+	return fracn < 0 ? whole - (s64)frac : whole + (s64)frac;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read a PLL's configured DIVN, fixed point as per sit9531x_divn_fixed().=
=0A=
+ * Fractions are stored LSB first; the numerator is two's complement 32-bi=
t and=0A=
+ * the denominator register holds the divisor minus one.=0A=
+ */=0A=
+static int sit9531x_divn_static(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
+				s64 *divn)=0A=
+{=0A=
+	u32 int_part, fracn_raw =3D 0, fracd_raw =3D 0;=0A=
+	u64 fracd;=0A=
+	s64 fracn;=0A=
+	int rc, i;=0A=
+	u8 v;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+				  SIT9531X_PLL_REG_DIVN_INT, &v);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	int_part =3D v;=0A=
+=0A=
+	for (i =3D 3; i >=3D 0; i--) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_DIVN_NUM + i, &v);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		fracn_raw =3D (fracn_raw << 8) | v;=0A=
+	}=0A=
+=0A=
+	for (i =3D 3; i >=3D 0; i--) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, pll_idx,=0A=
+					  SIT9531X_PLL_REG_DIVN_DEN + i, &v);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		fracd_raw =3D (fracd_raw << 8) | v;=0A=
+	}=0A=
+=0A=
+	fracn =3D (s32)fracn_raw;=0A=
+	fracd =3D (u64)fracd_raw + 1;=0A=
+	if ((u64)abs(fracn) >=3D fracd)=0A=
+		return -ENODATA;=0A=
+=0A=
+	*divn =3D sit9531x_divn_fixed(int_part, fracn, fracd);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* PLLB and PLLD run their VCO in the high band, PLLA and PLLC in the low.=
 */=0A=
+static bool sit9531x_fvco_in_band(u8 pll_idx, u64 fvco)=0A=
+{=0A=
+	if (pll_idx =3D=3D 1 || pll_idx =3D=3D 3)=0A=
+		return fvco >=3D SIT9531X_FVCO_HIGHBAND_MIN &&=0A=
+		       fvco <=3D SIT9531X_FVCO_HIGHBAND_MAX;=0A=
+	return fvco >=3D SIT9531X_FVCO_LOWBAND_MIN &&=0A=
+	       fvco <=3D SIT9531X_FVCO_LOWBAND_MAX;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Fvco =3D Fref * DIVN with Fref =3D xtal_freq << doubler; DIVN is the pr=
ofile's=0A=
+ * steady-state value in free-run and sync modes alike.=0A=
+ */=0A=
+static int sit9531x_get_fvco(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
+			     u64 *fvco)=0A=
+{=0A=
+	int doubler, rc;=0A=
+	u64 fref;=0A=
+	s64 divn;=0A=
+=0A=
+	rc =3D sit9531x_divn_static(sitdev, pll_idx, &divn);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	if (divn <=3D 0)=0A=
+		return -ENODATA;=0A=
+=0A=
+	doubler =3D sit9531x_is_xo_doubler_enabled(sitdev);=0A=
+	if (doubler < 0)=0A=
+		return doubler;=0A=
+=0A=
+	fref =3D (u64)sitdev->xtal_freq << doubler;=0A=
+=0A=
+	/*=0A=
+	 * Round to the nearest hertz; the fixed-point DIVN is already floored=0A=
+	 * once.=0A=
+	 */=0A=
+	*fvco =3D mul_u64_u64_div_u64(2 * fref, (u64)divn, SIT9531X_DIVN_SCALE);=
=0A=
+	*fvco =3D (*fvco + 1) / 2;=0A=
+=0A=
+	/* Below the low VCO band the divider is not programmed */=0A=
+	if (*fvco < SIT9531X_FVCO_LOWBAND_MIN)=0A=
+		return -ENODATA;=0A=
+=0A=
+	/*=0A=
+	 * The VCO runs inside its band; Fref * DIVN outside it is not the=0A=
+	 * PLL's rate, as for a PLL fed from another PLL.=0A=
+	 */=0A=
+	if (!sit9531x_fvco_in_band(pll_idx, *fvco)) {=0A=
+		if (!(sitdev->fvco_band_warned & BIT(pll_idx))) {=0A=
+			sitdev->fvco_band_warned |=3D BIT(pll_idx);=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: Fref * DIVN =3D %llu Hz is outside its VCO band\n",=0A=
+				 'A' + pll_idx, *fvco);=0A=
+		}=0A=
+		return -ENODATA;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_pll_small_update(struct sit9531x_dev *sitdev, u8 pll_i=
dx)=0A=
+{=0A=
+	return sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
+				     SIT9531X_PLL_REG_SMALL_UPDATE,=0A=
+				     SIT9531X_SMALL_UPDATE_CMD);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Realign the PLL's output dividers with the on-demand phase flush (PHFL)=
, or=0A=
+ * restart the PLL when its profile has PHFL off (PLL page 0x47 bit 7 clea=
r), as=0A=
+ * Dely_program_output.py does. Without either, a rewritten DIVO keeps a f=
ixed=0A=
+ * edge offset. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static int sit9531x_output_phase_flush(struct sit9531x_dev *sitdev, u8 pll=
_idx)=0A=
+{=0A=
+	u8 ctrl, orig, phfl, armed_mask =3D 0, parked =3D 0, i;=0A=
+	int rc, ret;=0A=
+=0A=
+	rc =3D sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_CONFIG47,=
=0A=
+				  &phfl);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	if (!(phfl & SIT9531X_PLL_CONFIG47_PHFL_EN))=0A=
+		return sit9531x_write_pll_u8(sitdev, pll_idx,=0A=
+					     SIT9531X_PLL_REG_DIRECTIVES,=0A=
+					     SIT9531X_PLL_DIRECTIVE_RESTART);=0A=
+=0A=
+	/* Only the target PLL keeps on-demand flush enabled for the pulse. */=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		rc =3D sit9531x_read_pll_u8(sitdev, i, SIT9531X_PLL_REG_PHFL_CTRL,=0A=
+					  &phfl);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		if (phfl & SIT9531X_PLL_PHFL_ON_DEMAND_EN)=0A=
+			armed_mask |=3D BIT(i);=0A=
+	}=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		if (i =3D=3D pll_idx || !(armed_mask & BIT(i)))=0A=
+			continue;=0A=
+		parked |=3D BIT(i);=0A=
+		rc =3D sit9531x_update_pll_u8(sitdev, i,=0A=
+					    SIT9531X_PLL_REG_PHFL_CTRL,=0A=
+					    SIT9531X_PLL_PHFL_ON_DEMAND_EN, 0);=0A=
+		if (rc)=0A=
+			goto unpark;=0A=
+		rc =3D sit9531x_pll_small_update(sitdev, i);=0A=
+		if (rc)=0A=
+			goto unpark;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_update_pll_u8(sitdev, pll_idx,=0A=
+				    SIT9531X_PLL_REG_PHFL_CTRL,=0A=
+				    SIT9531X_PLL_PHFL_ON_DEMAND_EN,=0A=
+				    SIT9531X_PLL_PHFL_ON_DEMAND_EN);=0A=
+	if (rc)=0A=
+		goto disarm;=0A=
+=0A=
+	/*=0A=
+	 * Write the update register whole; a read-modify-write skips the write=
=0A=
+	 * while the bit still reads set from the previous command.=0A=
+	 */=0A=
+	rc =3D sit9531x_pll_small_update(sitdev, pll_idx);=0A=
+	if (rc)=0A=
+		goto disarm;=0A=
+	/* Wait for the small updates to take effect before the pulse */=0A=
+	usleep_range(1000, 2000);=0A=
+=0A=
+	/*=0A=
+	 * Select the in-register phase trigger; the register also holds the OEb=
=0A=
+	 * bits.=0A=
+	 */=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, &ctrl);=0A=
+	if (rc)=0A=
+		goto disarm;=0A=
+=0A=
+	orig =3D ctrl & ~SIT9531X_DIVO_PHASE_TRIG;=0A=
+	ctrl =3D orig | SIT9531X_DIVO_PHASE_SEL_REG;=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, ctrl);=0A=
+	if (rc)=0A=
+		goto restore;=0A=
+=0A=
+	/*=0A=
+	 * No delay between set and clear; one I2C transfer is longer than the=0A=
+	 * minimum pulse width.=0A=
+	 */=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1,=0A=
+			       ctrl | SIT9531X_DIVO_PHASE_TRIG);=0A=
+	if (rc)=0A=
+		goto restore;=0A=
+=0A=
+	/*=0A=
+	 * Clear the trigger with the register trigger still selected, as=0A=
+	 * Dely_program_output.py does; the select goes back after it.=0A=
+	 */=0A=
+	rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, ctrl);=
=0A=
+=0A=
+restore:=0A=
+	ret =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, orig);=0A=
+	if (ret && !rc)=0A=
+		rc =3D ret;=0A=
+=0A=
+disarm:=0A=
+	/*=0A=
+	 * Restore the profile's flush enable; an armed flush re-flushes every=0A=
+	 * output divider of this PLL on the next trigger.=0A=
+	 */=0A=
+	if (!(armed_mask & BIT(pll_idx))) {=0A=
+		ret =3D sit9531x_update_pll_u8(sitdev, pll_idx,=0A=
+					     SIT9531X_PLL_REG_PHFL_CTRL,=0A=
+					     SIT9531X_PLL_PHFL_ON_DEMAND_EN, 0);=0A=
+		if (!ret)=0A=
+			ret =3D sit9531x_pll_small_update(sitdev, pll_idx);=0A=
+		if (ret && !rc)=0A=
+			rc =3D ret;=0A=
+	}=0A=
+=0A=
+unpark:=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		if (!(parked & BIT(i)))=0A=
+			continue;=0A=
+		ret =3D sit9531x_update_pll_u8(sitdev, i,=0A=
+					     SIT9531X_PLL_REG_PHFL_CTRL,=0A=
+					     SIT9531X_PLL_PHFL_ON_DEMAND_EN,=0A=
+					     SIT9531X_PLL_PHFL_ON_DEMAND_EN);=0A=
+		if (!ret)=0A=
+			ret =3D sit9531x_pll_small_update(sitdev, i);=0A=
+		if (ret && !rc)=0A=
+			rc =3D ret;=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Compute an output's divider and VCO rate; call before entering the=0A=
+ * programming state.=0A=
+ */=0A=
+static int sit9531x_output_divo_calc(struct sit9531x_dev *sitdev, u8 out_i=
dx,=0A=
+				     u8 pll_idx, u64 frequency, u64 *fvco_out,=0A=
+				     u64 *divo_out)=0A=
+{=0A=
+	const struct sit9531x_chip_info *info =3D sitdev->info;=0A=
+	u64 fvco, divo, nearest, rem;=0A=
+	int rc;=0A=
+=0A=
+	if (out_idx >=3D info->num_outputs || pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	/* An unrouted output has a placeholder in pll_idx. */=0A=
+	if (!sitdev->out[out_idx].routed)=0A=
+		return -ENODEV;=0A=
+=0A=
+	if (!frequency)=0A=
+		return -EINVAL;=0A=
+=0A=
+	if (frequency > SIT9531X_OUT_FREQ_MAX_HZ)=0A=
+		return -EINVAL;=0A=
+=0A=
+	rc =3D sit9531x_get_fvco(sitdev, pll_idx, &fvco);=0A=
+	if (rc)=0A=
+		return rc =3D=3D -ENODATA ? -ENODEV : rc;=0A=
+=0A=
+	divo =3D div64_u64(fvco + frequency / 2, frequency);=0A=
+	if (!divo)=0A=
+		return -EINVAL;=0A=
+=0A=
+	if (divo > SIT9531X_DIVO_MAX)=0A=
+		return -EINVAL;=0A=
+=0A=
+	/*=0A=
+	 * Refuse a rate that is not exactly Fvco/N; the quotient truncates to=0A=
+	 * the request whenever the remainder is below N.=0A=
+	 */=0A=
+	nearest =3D div64_u64_rem(fvco, divo, &rem);=0A=
+	if (nearest !=3D frequency || rem) {=0A=
+		dev_dbg(sitdev->dev,=0A=
+			"out%u: %llu Hz is not Fvco/N (Fvco=3D%llu, nearest %llu Hz)\n",=0A=
+			out_idx, frequency, fvco, nearest);=0A=
+		return -EINVAL;=0A=
+	}=0A=
+=0A=
+	dev_dbg(sitdev->dev, "out%u: Fvco=3D%llu freq=3D%llu DIVO=3D%llu\n",=0A=
+		out_idx, fvco, frequency, divo);=0A=
+=0A=
+	*fvco_out =3D fvco;=0A=
+	*divo_out =3D divo;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Caller must be in the programming state; @back reports whether the divi=
der=0A=
+ * holds its old value.=0A=
+ */=0A=
+static int sit9531x_output_divo_write(struct sit9531x_dev *sitdev, u8 out_=
idx,=0A=
+				      u64 divo, bool *back)=0A=
+{=0A=
+	u8 slot, page, base_reg, divo_bytes[5], old_bytes[5], msb_old;=0A=
+	const struct sit9531x_chip_info *info =3D sitdev->info;=0A=
+	int rc, j, rb_rc;=0A=
+	u8 written =3D 0;=0A=
+=0A=
+	*back =3D false;=0A=
+=0A=
+	slot =3D info->clkout_map[out_idx];=0A=
+=0A=
+	if (slot > SIT9531X_PAGE_OUTSYS0_SLOT_MAX)=0A=
+		page =3D SIT9531X_PAGE_OUTSYS1;=0A=
+	else=0A=
+		page =3D SIT9531X_PAGE_OUTSYS0;=0A=
+	base_reg =3D clkout_odr_divn_base[slot % 6];=0A=
+=0A=
+	divo_bytes[0] =3D (divo >>  0) & 0xFF;=0A=
+	divo_bytes[1] =3D (divo >>  8) & 0xFF;=0A=
+	divo_bytes[2] =3D (divo >> 16) & 0xFF;=0A=
+	divo_bytes[3] =3D (divo >> 24) & 0xFF;=0A=
+	divo_bytes[4] =3D (divo >> 32) & 0x03;  /* only bits [1:0] */=0A=
+=0A=
+	for (j =3D 0; j < 5; j++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev,=0A=
+				      SIT9531X_REG(page, base_reg - j),=0A=
+				      &old_bytes[j]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
+	msb_old =3D old_bytes[4];=0A=
+	divo_bytes[4] |=3D msb_old & 0xFC;=0A=
+=0A=
+	for (j =3D 0; j < 5; j++) {=0A=
+		rc =3D sit9531x_write_u8(sitdev,=0A=
+				       SIT9531X_REG(page, base_reg - j),=0A=
+				       divo_bytes[j]);=0A=
+		if (rc)=0A=
+			goto rollback;=0A=
+		written++;=0A=
+	}=0A=
+=0A=
+	sitdev->out[out_idx].divo_torn =3D false;=0A=
+=0A=
+	return 0;=0A=
+=0A=
+rollback:=0A=
+	/* The byte whose write failed may have reached the part */=0A=
+	*back =3D true;=0A=
+	for (j =3D 0; j <=3D written && j < 5; j++) {=0A=
+		rb_rc =3D sit9531x_write_u8(sitdev,=0A=
+					  SIT9531X_REG(page, base_reg - j),=0A=
+					  old_bytes[j]);=0A=
+		if (rb_rc) {=0A=
+			*back =3D false;=0A=
+			dev_err(sitdev->dev,=0A=
+				"out%u: DIVO rollback failed (%d), the divider is part old and part ne=
w\n",=0A=
+				out_idx, rb_rc);=0A=
+			/* Keep the divider from before the first torn write */=0A=
+			if (!sitdev->out[out_idx].divo_torn)=0A=
+				sitdev->out[out_idx].divo_old =3D=0A=
+					get_unaligned_le32(old_bytes) |=0A=
+					(u64)(old_bytes[4] & 0x03) << 32;=0A=
+			sitdev->out[out_idx].divo_torn =3D true;=0A=
+			sitdev->bank_pending =3D true;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static int sit9531x_output_divo_read(struct sit9531x_dev *sitdev, u8 out_i=
dx,=0A=
+				     u64 *divo)=0A=
+{=0A=
+	u8 slot, page, base_reg, v;=0A=
+	int rc, j;=0A=
+=0A=
+	slot =3D sitdev->info->clkout_map[out_idx];=0A=
+	if (slot > SIT9531X_PAGE_OUTSYS0_SLOT_MAX)=0A=
+		page =3D SIT9531X_PAGE_OUTSYS1;=0A=
+	else=0A=
+		page =3D SIT9531X_PAGE_OUTSYS0;=0A=
+	base_reg =3D clkout_odr_divn_base[slot % 6];=0A=
+=0A=
+	/* A torn divider reads as the old one, which is written back */=0A=
+	if (sitdev->out[out_idx].divo_torn) {=0A=
+		*divo =3D sitdev->out[out_idx].divo_old;=0A=
+		return *divo ? 0 : -ENODATA;=0A=
+	}=0A=
+=0A=
+	*divo =3D 0;=0A=
+	for (j =3D 4; j >=3D 0; j--) {=0A=
+		rc =3D sit9531x_read_u8(sitdev,=0A=
+				      SIT9531X_REG(page, base_reg - j), &v);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		if (j =3D=3D 4)=0A=
+			v &=3D 0x03;=0A=
+		*divo =3D (*divo << 8) | v;=0A=
+	}=0A=
+=0A=
+	return *divo ? 0 : -ENODATA;=0A=
+}=0A=
+=0A=
+int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
+			     u8 pll_idx, u64 frequency)=0A=
+{=0A=
+	u64 fvco, divo, old_divo =3D 0;=0A=
+	int rc, ret;=0A=
+	bool back;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	rc =3D sit9531x_output_divo_calc(sitdev, out_idx, pll_idx, frequency,=0A=
+				       &fvco, &divo);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* The output runs this divider until a bank update */=0A=
+	rc =3D sit9531x_output_divo_read(sitdev, out_idx, &old_divo);=0A=
+	if (rc && rc !=3D -ENODATA)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_prg_enter(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D sit9531x_output_divo_write(sitdev, out_idx, divo, &back);=0A=
+	/* NVM update and loop lock */=0A=
+	ret =3D sit9531x_prg_commit(sitdev);=0A=
+	if (!rc)=0A=
+		sit9531x_output_divo_unapplied(sitdev, out_idx, old_divo);=0A=
+	if (ret && !rc)=0A=
+		rc =3D ret;=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/* Flush the output phase so the new DIVO starts aligned */=0A=
+	rc =3D sit9531x_output_phase_flush(sitdev, pll_idx);=0A=
+	if (rc) {=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "out%u: rate changed but the divider phase was not realigned (%d)\n",=
=0A=
+			 out_idx, rc);=0A=
+		rc =3D 0;=0A=
+	}=0A=
+=0A=
+	sitdev->out[out_idx].freq =3D div64_u64(fvco + divo / 2, divo);=0A=
+	sitdev->out[out_idx].freq_stale =3D false;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Read the output rate back as Fvco / DIVO and refresh the cached rate; a=
 bus=0A=
+ * error leaves it to be read again. Caller must hold sitdev->multiop_lock=
.=0A=
+ */=0A=
+int sit9531x_output_freq_get(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
+			     u64 *frequency)=0A=
+{=0A=
+	const struct sit9531x_chip_info *info =3D sitdev->info;=0A=
+	u64 fvco, divo;=0A=
+	u8 pll_idx;=0A=
+	int rc;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (out_idx >=3D info->num_outputs)=0A=
+		return -EINVAL;=0A=
+=0A=
+	pll_idx =3D sitdev->out[out_idx].pll_idx;=0A=
+	if (pll_idx >=3D SIT9531X_NUM_PLLS || !sitdev->out[out_idx].routed) {=0A=
+		sitdev->out[out_idx].freq =3D 0;=0A=
+		sitdev->out[out_idx].freq_stale =3D false;=0A=
+		return -ENODATA;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_get_fvco(sitdev, pll_idx, &fvco);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_output_divo_read(sitdev, out_idx, &divo);=0A=
+	if (rc) {=0A=
+		if (rc =3D=3D -ENODATA)=0A=
+			sitdev->out[out_idx].freq =3D 0;=0A=
+		sitdev->out[out_idx].freq_stale =3D rc !=3D -ENODATA;=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
+	/* Nearest hertz; truncation can take a listed rate out of its range */=
=0A=
+	*frequency =3D div64_u64(fvco + divo / 2, divo);=0A=
+	sitdev->out[out_idx].freq =3D *frequency;=0A=
+	sitdev->out[out_idx].freq_stale =3D false;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 /*=0A=
  * The latches INTRB reports: every source of INTR_MASK_1..9, each with it=
s=0A=
  * defined bits; the other bits are reserved. If INTRB stays asserted with=
=0A=
@@ -2132,9 +2859,17 @@ static void sit9531x_reselect(struct sit9531x_dev *s=
itdev, u8 pll_idx)=0A=
 static bool=0A=
 sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)=0A=
 {=0A=
-	bool answered =3D false;=0A=
+	bool answered =3D false, bank;=0A=
 	int i, rc;=0A=
 =0A=
+	/* Retry pending writes first so the reads below see their result */=0A=
+	if (sitdev->bank_pending || sitdev->loops_open) {=0A=
+		bank =3D sitdev->bank_pending;=0A=
+		sit9531x_prg_retry(sitdev);=0A=
+		if (bank && !sitdev->bank_pending)=0A=
+			dev_info(sitdev->dev, "output divider bank updated\n");=0A=
+	}=0A=
+=0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
 		sit9531x_table_back_retry(sitdev, i);=0A=
 		sit9531x_ho_release_retry(sitdev, i);=0A=
@@ -2504,6 +3239,18 @@ static void sit9531x_dev_stop(struct sit9531x_dev *s=
itdev)=0A=
 				 "input %u: receiver gate-off not applied at removal\n",=0A=
 				 i);=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	if (sitdev->bank_pending || sitdev->loops_open) {=0A=
+		sit9531x_prg_retry(sitdev);=0A=
+		if (sitdev->bank_pending)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "output divider bank update not issued at removal\n");=0A=
+		if (sitdev->loops_open)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "output loops left unlocked at removal\n");=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
 }=0A=
 =0A=
 static struct sit9531x_dpll_pin *=0A=
@@ -3365,6 +4112,12 @@ static int sit9531x_resume(struct device *dev)=0A=
 		bool routed =3D out->routed;=0A=
 		u8 pll_idx =3D out->pll_idx;=0A=
 =0A=
+		/*=0A=
+		 * The next get reads the rate again. A torn divider and a=0A=
+		 * pending bank update stay: the driver cannot tell whether the=0A=
+		 * part kept its power.=0A=
+		 */=0A=
+		out->freq_stale =3D true;=0A=
 		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
 		if (rc)=0A=
 			dev_warn(sitdev->dev,=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index ed1ba411dcb5..99e2dafd2c4a 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -33,6 +33,9 @@=0A=
  */=0A=
 #define SIT9531X_OUT_FREQ_CONT_MAX_HZ	800000000ULL=0A=
 #define SIT9531X_OUT_FREQ_STEP_HZ	61440000ULL=0A=
+#define SIT9531X_OUT_FREQ_MAX_HZ	(SIT9531X_OUT_FREQ_STEP_HZ * 48)=0A=
+/* Datasheet Table 6: a single-ended (LVCMOS) output runs up to 250 MHz */=
=0A=
+#define SIT9531X_OUT_FREQ_CMOS_MAX_HZ	250000000ULL=0A=
 /*=0A=
  * INTSYNC, the inter-PLL sync line, is two pins: an input pin on the PLL =
that=0A=
  * locks to it, numbered after the inputs and the xtal, and an output pin =
on the=0A=
@@ -122,7 +125,14 @@ struct sit9531x_ref {=0A=
 =0A=
 /*=0A=
  * struct sit9531x_out - output state=0A=
- * @freq: output frequency in Hz=0A=
+ * @freq: output frequency in Hz as last read or set; 0 when the divider c=
hain=0A=
+ *   does not resolve=0A=
+ * @freq_stale: @freq must be read from the dividers before it is reported=
;=0A=
+ *   set on resume and by a failed read=0A=
+ * @divo_torn: DIVO holds a divider the output does not run: a failed writ=
e and=0A=
+ *   rollback left it part old and part new, or the bank update after a wh=
ole=0A=
+ *   write failed; @divo_old is written back before the next bank update=
=0A=
+ * @divo_old: the divider before the write that left it torn=0A=
  * @enabled: output is driving, not forced into Hi-Z=0A=
  * @cmos: CMOS pad enables of ODRn_MISC0 (SIT9531X_OUT_CMOS_ENP/ENN); non-=
zero=0A=
  *   means single-ended: the CMOS pad Hi-Z pairs apply, not the differenti=
al=0A=
@@ -135,6 +145,9 @@ struct sit9531x_ref {=0A=
  */=0A=
 struct sit9531x_out {=0A=
 	u64		freq;=0A=
+	bool		freq_stale;=0A=
+	bool		divo_torn;=0A=
+	u64		divo_old;=0A=
 	bool		enabled;=0A=
 	u8		cmos;=0A=
 	bool		part_muted;=0A=
@@ -265,6 +278,10 @@ struct sit9531x_chan {=0A=
  * @irq_ack_fails: consecutive failed INTRB acknowledgements=0A=
  * @irq_off: the IRQ thread disabled @irq after failed acknowledgements; t=
he=0A=
  *   poll enables it again once the latches clear=0A=
+ * @fvco_band_warned: bit per PLL warned for Fref * DIVN outside its VCO=
=0A=
+ *   band; written under @multiop_lock=0A=
+ * @loops_open: output loops not yet re-locked=0A=
+ * @bank_pending: output divider bank update still to be issued=0A=
  */=0A=
 struct sit9531x_dev {=0A=
 	struct device			*dev;=0A=
@@ -279,6 +296,7 @@ struct sit9531x_dev {=0A=
 =0A=
 	u8			irq_ack_fails;=0A=
 	bool			irq_off;=0A=
+	u8			fvco_band_warned;=0A=
 	struct sit9531x_ref	ref[SIT9531X_MAX_INPUTS + 1]; /* +1 for xtal */=0A=
 	struct sit9531x_out	out[SIT9531X_MAX_OUTPUTS];=0A=
 	struct sit9531x_chan	chan[SIT9531X_NUM_PLLS];=0A=
@@ -296,6 +314,9 @@ struct sit9531x_dev {=0A=
 =0A=
 	struct gpio_desc	*reset_gpio;=0A=
 	int			irq;=0A=
+=0A=
+	bool			loops_open;=0A=
+	bool			bank_pending;=0A=
 };=0A=
 =0A=
 int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
@@ -323,6 +344,11 @@ int sit9531x_input_prio_remove(struct sit9531x_dev *si=
tdev, u8 pll_idx,=0A=
 int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,=0A=
 			    u8 input_idx);=0A=
 =0A=
+int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
+			     u8 pll_idx, u64 frequency);=0A=
+int sit9531x_output_freq_get(struct sit9531x_dev *sitdev, u8 out_idx,=0A=
+			     u64 *frequency);=0A=
+=0A=
 static inline u8 sit9531x_pll_page(u8 pll_idx)=0A=
 {=0A=
 	return SIT9531X_PAGE_PLLA + pll_idx;=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index be6b4a3a49ac..fd7fce94d5e5 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -320,6 +320,24 @@ sit9531x_dpll_input_pin_direction_get(const struct dpl=
l_pin *pin,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/* Report the first supported-frequencies-hz entry; for the XO pin, its ra=
te */=0A=
+static int=0A=
+sit9531x_dpll_input_pin_frequency_get(const struct dpll_pin *pin,=0A=
+				      void *pin_priv,=0A=
+				      const struct dpll_device *dpll,=0A=
+				      void *dpll_priv, u64 *frequency,=0A=
+				      struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	const struct sit9531x_ref *ref;=0A=
+=0A=
+	ref =3D sit9531x_ref_state_get(sitdpll->dev, dpin->id);=0A=
+	*frequency =3D ref->freq;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static int=0A=
 sit9531x_dpll_input_pin_state_on_dpll_get(const struct dpll_pin *pin,=0A=
 					  void *pin_priv,=0A=
@@ -538,6 +556,20 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_pin=
 *pin, void *pin_priv,=0A=
 }=0A=
 =0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.frequency_get		=3D sit9531x_dpll_input_pin_frequency_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_input_pin_state_on_dpll_set,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
+	.prio_set		=3D sit9531x_dpll_input_pin_prio_set,=0A=
+};=0A=
+=0A=
+/*=0A=
+ * For an input with no supported-frequencies-hz: the core fails a whole p=
in=0A=
+ * dump if any callback returns an error.=0A=
+ */=0A=
+static const struct dpll_pin_ops sit9531x_dpll_input_pin_norate_ops =3D {=
=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_input_pin_state_on_dpll_set,=0A=
@@ -572,6 +604,15 @@ sit9531x_dpll_manual_pin_prio_set(const struct dpll_pi=
n *pin, void *pin_priv,=0A=
 }=0A=
 =0A=
 static const struct dpll_pin_ops sit9531x_dpll_input_pin_manual_ops =3D {=
=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.frequency_get		=3D sit9531x_dpll_input_pin_frequency_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
+	.prio_set		=3D sit9531x_dpll_manual_pin_prio_set,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+};=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_input_pin_norate_manual_ops=
 =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
 	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
@@ -604,6 +645,14 @@ sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dp=
ll_pin *pin,=0A=
 }=0A=
 =0A=
 static const struct dpll_pin_ops sit9531x_dpll_xo_pin_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.frequency_get		=3D sit9531x_dpll_input_pin_frequency_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
+};=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_xo_pin_cascade_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
@@ -612,6 +661,13 @@ static const struct dpll_pin_ops sit9531x_dpll_xo_pin_=
ops =3D {=0A=
 =0A=
 /* For a PLL on manual input select, which uses no priority table */=0A=
 static const struct dpll_pin_ops sit9531x_dpll_xo_pin_manual_ops =3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.frequency_get		=3D sit9531x_dpll_input_pin_frequency_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
+	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
+};=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_xo_pin_cascade_manual_ops =
=3D {=0A=
 	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
 	.state_on_dpll_get	=3D sit9531x_dpll_xo_pin_state_on_dpll_get,=0A=
 	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_get,=
=0A=
@@ -629,8 +685,92 @@ sit9531x_dpll_output_pin_direction_get(const struct dp=
ll_pin *pin,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Report the cached Fvco / DIVO, or 0 Hz when the divider chain does not=
=0A=
+ * resolve or cannot be read: an error fails the whole pin dump, and 0 Hz=
=0A=
+ * matches no request, so the core takes none as already applied. A rate=
=0A=
+ * outside the advertised ranges is reported as found.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_output_pin_frequency_get(const struct dpll_pin *pin,=0A=
+				       void *pin_priv,=0A=
+				       const struct dpll_device *dpll,=0A=
+				       void *dpll_priv, u64 *frequency,=0A=
+				       struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	if (sitdev->out[dpin->id].freq_stale)=0A=
+		sit9531x_output_freq_get(sitdev, dpin->id, frequency);=0A=
+	*frequency =3D sitdev->out[dpin->id].freq_stale ? 0 :=0A=
+		     sitdev->out[dpin->id].freq;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_output_pin_frequency_set(const struct dpll_pin *pin,=0A=
+				       void *pin_priv,=0A=
+				       const struct dpll_device *dpll,=0A=
+				       void *dpll_priv, u64 frequency,=0A=
+				       struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	bool moved =3D false;=0A=
+	u8 actual_pll;=0A=
+	u64 was, hz;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	actual_pll =3D sitdev->out[dpin->id].pll_idx;=0A=
+	/*=0A=
+	 * The advertised rates come from the mode read at probe; a mode=0A=
+	 * changed over suspend is refused here.=0A=
+	 */=0A=
+	if (sitdev->out[dpin->id].cmos &&=0A=
+	    frequency > SIT9531X_OUT_FREQ_CMOS_MAX_HZ) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Frequency above the 250 MHz limit of an LVCMOS output");=0A=
+		return -EINVAL;=0A=
+	}=0A=
+	was =3D sitdev->out[dpin->id].freq;=0A=
+	rc =3D sit9531x_output_freq_set(sitdev, dpin->id, actual_pll,=0A=
+				      frequency);=0A=
+	if (rc) {=0A=
+		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))=0A=
+			moved |=3D hz !=3D was;=0A=
+	}=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc) {=0A=
+		struct dpll_pin *dpll_pin;=0A=
+=0A=
+		/* -EINVAL: no whole divider in range gives the rate */=0A=
+		if (rc =3D=3D -EINVAL)=0A=
+			NL_SET_ERR_MSG(extack,=0A=
+				       "Rate is not the VCO rate over a whole divider in range");=0A=
+		else=0A=
+			NL_SET_ERR_MSG(extack, "Output frequency set failed");=0A=
+		/* The core notifies only a request that succeeded */=0A=
+		dpll_pin =3D READ_ONCE(dpin->dpll_pin);=0A=
+		if (moved && dpll_pin)=0A=
+			__dpll_pin_change_ntf(dpll_pin);=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
 static const struct dpll_pin_ops sit9531x_dpll_output_pin_ops =3D {=0A=
 	.direction_get		=3D sit9531x_dpll_output_pin_direction_get,=0A=
+	.frequency_get		=3D sit9531x_dpll_output_pin_frequency_get,=0A=
+	.frequency_set		=3D sit9531x_dpll_output_pin_frequency_set,=0A=
 };=0A=
 =0A=
 const struct dpll_pin_ops *=0A=
@@ -643,9 +783,20 @@ sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_p=
in *pin)=0A=
 		return &sit9531x_dpll_output_pin_ops;=0A=
 	/* As read at probe, before any pin is registered */=0A=
 	manual =3D sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input;=
=0A=
+	/* Another PLL's output as source 5 has no rate to report */=0A=
+	if (sit9531x_dpll_is_xo_pin(pin) &&=0A=
+	    sitdev->ocxo_feed[pin->dpll->id] !=3D SIT9531X_OCXO_XO)=0A=
+		return manual ? &sit9531x_dpll_xo_pin_cascade_manual_ops :=0A=
+				&sit9531x_dpll_xo_pin_cascade_ops;=0A=
 	if (sit9531x_dpll_is_xo_pin(pin))=0A=
 		return manual ? &sit9531x_dpll_xo_pin_manual_ops :=0A=
 				&sit9531x_dpll_xo_pin_ops;=0A=
+	/*=0A=
+	 * Set before any pin of the input is published and not written again.=0A=
+	 */=0A=
+	if (!sit9531x_ref_state_get(sitdev, pin->id)->freq)=0A=
+		return manual ? &sit9531x_dpll_input_pin_norate_manual_ops :=0A=
+				&sit9531x_dpll_input_pin_norate_ops;=0A=
 	return manual ? &sit9531x_dpll_input_pin_manual_ops :=0A=
 			&sit9531x_dpll_input_pin_ops;=0A=
 }=0A=
diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c=0A=
index 12fd028b427c..bae64abaea93 100644=0A=
--- a/drivers/dpll/sit9531x/prop.c=0A=
+++ b/drivers/dpll/sit9531x/prop.c=0A=
@@ -257,14 +257,6 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
 		goto err_alloc_ranges;=0A=
 	}=0A=
 =0A=
-	/* The binding gives an input one rate; it seeds the input's rate */=0A=
-	if (num_freqs > 0 && dir =3D=3D DPLL_PIN_DIRECTION_INPUT && !xo)=0A=
-		curr_freq =3D freqs[0];=0A=
-=0A=
-skip_fwnode_props:=0A=
-	if (sync_in || sync_out)=0A=
-		return props;=0A=
-=0A=
 	/* A rate written as a 64-bit cell reads as 0, then the rate */=0A=
 	for (i =3D 0; i < num_freqs; i++) {=0A=
 		if (!freqs[i]) {=0A=
@@ -276,6 +268,33 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
 		}=0A=
 	}=0A=
 =0A=
+	/*=0A=
+	 * The driver does not read an input's rate. The binding gives an input=
=0A=
+	 * one rate, the one wired to it; the first listed rate seeds it.=0A=
+	 */=0A=
+	if (num_freqs > 0 && dir =3D=3D DPLL_PIN_DIRECTION_INPUT && !xo)=0A=
+		curr_freq =3D freqs[0];=0A=
+=0A=
+skip_fwnode_props:=0A=
+	if (sync_in || sync_out)=0A=
+		return props;=0A=
+=0A=
+	/*=0A=
+	 * Read the divider once so a bus fault fails the probe and the cached=0A=
+	 * rate starts at the running one; -ENODATA is an unprogrammed divider=0A=
+	 * or unknown VCO rate.=0A=
+	 */=0A=
+	if (dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT &&=0A=
+	    index < sitdev->info->num_outputs) {=0A=
+		u64 hw_freq;=0A=
+=0A=
+		mutex_lock(&sitdev->multiop_lock);=0A=
+		rc =3D sit9531x_output_freq_get(sitdev, index, &hw_freq);=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		if (rc && rc !=3D -ENODATA)=0A=
+			goto err_alloc_ranges;=0A=
+	}=0A=
+=0A=
 	/*=0A=
 	 * An output with no listed rates gets the output rates of the=0A=
 	 * datasheet; the XO gets its one rate.=0A=
@@ -287,8 +306,12 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=0A=
 		goto err_alloc_ranges;=0A=
 	}=0A=
 =0A=
-	/* Set after the last allocation that can fail */=0A=
-	if (curr_freq && dir =3D=3D DPLL_PIN_DIRECTION_INPUT)=0A=
+	/*=0A=
+	 * Set after the last allocation that can fail, and only once, as pins=0A=
+	 * of other DPLLs on this input may already be published.=0A=
+	 */=0A=
+	if (curr_freq && dir =3D=3D DPLL_PIN_DIRECTION_INPUT &&=0A=
+	    !sitdev->ref[index].freq)=0A=
 		sitdev->ref[index].freq =3D curr_freq;=0A=
 =0A=
 	j =3D 0;=0A=
@@ -296,15 +319,30 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,=
=0A=
 	for (i =3D 0; i < num_freqs; i++) {=0A=
 		struct dpll_pin_frequency freq =3D DPLL_PIN_FREQUENCY(freqs[i]);=0A=
 =0A=
+		if (dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT &&=0A=
+		    index < sitdev->info->num_outputs &&=0A=
+		    sitdev->out[index].cmos &&=0A=
+		    freqs[i] > SIT9531X_OUT_FREQ_CMOS_MAX_HZ) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "%s: %u Hz is above the LVCMOS limit, not listed\n",=0A=
+				 props->package_label, freqs[i]);=0A=
+			continue;=0A=
+		}=0A=
 		ranges[j++] =3D freq;=0A=
 	}=0A=
 =0A=
 	if (!num_freqs && dir =3D=3D DPLL_PIN_DIRECTION_OUTPUT) {=0A=
+		/* Read before the pins are registered */=0A=
+		bool cmos =3D sitdev->out[index].cmos;=0A=
+=0A=
 		/* Datasheet minimum 0.5 Hz; the core counts whole hertz */=0A=
 		ranges[j].min =3D 1;=0A=
-		ranges[j].max =3D SIT9531X_OUT_FREQ_CONT_MAX_HZ;=0A=
+		ranges[j].max =3D cmos ? SIT9531X_OUT_FREQ_CMOS_MAX_HZ :=0A=
+				       SIT9531X_OUT_FREQ_CONT_MAX_HZ;=0A=
 		j++;=0A=
-		for (i =3D 0; i < ARRAY_SIZE(sit9531x_out_freq_mult); i++) {=0A=
+		/* Every multiple is above the LVCMOS limit */=0A=
+		for (i =3D 0; !cmos && i < ARRAY_SIZE(sit9531x_out_freq_mult);=0A=
+		     i++) {=0A=
 			u64 hz =3D SIT9531X_OUT_FREQ_STEP_HZ *=0A=
 				 sit9531x_out_freq_mult[i];=0A=
 			struct dpll_pin_frequency f =3D DPLL_PIN_FREQUENCY(hz);=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
index d07b78ef7ded..50a0afe5b5ed 100644=0A=
--- a/drivers/dpll/sit9531x/regs.h=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -83,6 +83,8 @@=0A=
  *   bit 2  program the efuse (the driver never issues it)=0A=
  *   bit 1  small change update=0A=
  *   bit 0  escape to the PRG_CMD state=0A=
+ * Writes made in PRG_CMD take effect with bit 4, as Out_Freq_CHange_v2.py=
=0A=
+ * does; bit 6 then leaves the state.=0A=
  */=0A=
 #define SIT9531X_REG_GLOBAL_UPDATE		SIT9531X_REG(0x00, 0x0F)=0A=
 #define SIT9531X_SMALL_UPDATE_CMD		0x02=0A=
@@ -139,6 +141,40 @@=0A=
  */=0A=
 #define SIT9531X_PAGE_OUTSYS0_SLOT_MAX	5   /* slots 0-5 on Page 0x03 */=0A=
 =0A=
+#define SIT9531X_REG_PRG_DIR_GEN		SIT9531X_REG(0x03, 0x0F)=0A=
+#define SIT9531X_PRG_CMD_STATE		0x01=0A=
+#define SIT9531X_UPDATE_NVM_BANK	0x10=0A=
+#define SIT9531X_LOOP_LOCK			0x40=0A=
+=0A=
+/* Page 3 key of the output-system debug registers, on pages 3 and 4 */=0A=
+#define SIT9531X_REG_OUTSYS_DEBUG		SIT9531X_REG(0x03, 0xBD)=0A=
+#define SIT9531X_DEBUG_UNLOCK_VAL		0xC3=0A=
+#define SIT9531X_DEBUG_LOCK_VAL			0x00=0A=
+=0A=
+/*=0A=
+ * Register-triggered phase flush: DIVO_PHASE_SEL_REG selects the register=
=0A=
+ * trigger; pulsing DIVO_PHASE_TRIG high then low flushes. Preserve the OE=
b=0A=
+ * trigger bits [7:6].=0A=
+ */=0A=
+#define SIT9531X_REG_GPIO_FUNC_CTRL1	SIT9531X_REG(0x00, 0x65)=0A=
+#define SIT9531X_DIVO_PHASE_SEL_REG	BIT(5)=0A=
+#define SIT9531X_DIVO_PHASE_TRIG	BIT(4)=0A=
+=0A=
+/* PLL page register offsets, pages 0x0A-0x0D */=0A=
+#define SIT9531X_PLL_REG_SMALL_UPDATE	0x0F=0A=
+=0A=
+/* On-demand phase-flush enable (PLL page reg 0x3D bit 7) */=0A=
+#define SIT9531X_PLL_REG_PHFL_CTRL	0x3D=0A=
+#define SIT9531X_PLL_PHFL_ON_DEMAND_EN	BIT(7)=0A=
+=0A=
+/* Whether the PLL has the phase-flush feature (PLL page reg 0x47 bit 7) *=
/=0A=
+#define SIT9531X_PLL_REG_CONFIG47	0x47=0A=
+#define SIT9531X_PLL_CONFIG47_PHFL_EN	BIT(7)=0A=
+=0A=
+/* Directives_GENERIC_PLL: the restart bit restarts the PLL, self-clearing=
 */=0A=
+#define SIT9531X_PLL_REG_DIRECTIVES	0x05=0A=
+#define SIT9531X_PLL_DIRECTIVE_RESTART	BIT(0)=0A=
+=0A=
 /*=0A=
  * PLL page regs 0x10-0x15 hold the loop-filter coefficients (3 normal, 3=
=0A=
  * fast-lock); they are GUI generated and must not be changed at runtime.=
=0A=
@@ -152,6 +188,14 @@=0A=
 #define SIT9531X_PLL_REG_OUT_MAP_LO		0x28=0A=
 #define SIT9531X_PLL_REG_STATUS		0x31=0A=
 =0A=
+/* DIVN registers (free-run divider readback) */=0A=
+#define SIT9531X_PLL_REG_DIVN_INT		0x30=0A=
+#define SIT9531X_PLL_REG_DIVN_NUM		0x32  /* 4 bytes (0x32-0x35) */=0A=
+#define SIT9531X_PLL_REG_DIVN_DEN		0x38  /* 4 bytes (0x38-0x3B) */=0A=
+=0A=
+/* DIVN is carried as fixed point, in steps of 1e-12 of a whole divider */=
=0A=
+#define SIT9531X_DIVN_SCALE		1000000000000ULL=0A=
+=0A=
 #define SIT9531X_PLL_REG_ACTIVE		0x02=0A=
 #define SIT9531X_PLL_ACTIVE_BIT		BIT(0)  /* PLL reached active state */=0A=
 =0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
