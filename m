Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634419;
	b=fUsI4uNZNGw7gu7BBVuIDBF4KCeP1fXIRR6D2hGSCcQwRpLVOCPm+wTIphkPIHojHgQx
	 /bTnRZPHrXfdkRl3+m9bilyf8n01JtTvjBI2/Nfidra02zDGHPD39X6h8Cfkh2P5eVNyP
	 YwmklyxoTLNq+BxcfxRSAAOXMXI1hudlqZkdxkjNhn7QOV1I5+lSG/XrwwRfJrh5KfVsr
	 cV/mqoVwNmXx+mhD2b8X12c54kpaTRhRSxysKoYn1STfLKDruVp+R//q1zE3RHoi++r0r
	 GHf38w3jaVP2iwO2jYBh/phEqRm2roZH5xPO5f07SqGgAcU3ZtSpTPI4hAD3S5hylzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634419;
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
	bh=aKj0eWCW6Zq4qrKLROR6Xl5fjpy73jfRexviaRYmQJk=;
	b=k86I8oFMOxMvu1yYNCxFnxC8n0sV193rWjo4NDyWszvpE9YcVY4Zx9R+I5Ixoori76G8
	 zDo7j9PU2CKGfPK81zCtHRXeZzWjnNoZ3BWmsh20vyYCoWwnB1A7USStcaIVK/qd0kuGs
	 1xAlcuo+iGdJYqPbGHiKc1IB9EkOVXw5PTgbYREMhI6w3JBo4nESJnM345+O2o77Qt4Dp
	 zXlB2CqB57XhZbigutmDtG+ACMlUVg0klJu15xdXMzMnbNtgCQu1NgWLyNnTfDu21xqiy
	 F2kHa9l4jfs0I4Qoo3w2MCwLYMQ+4ZE5R2raHfeChmAAFOdQR+UV+xxNHLzw4KFqaGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=XiAs2MS1;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ilKST6BC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCAF606A32E;
	Fri, 18 Dec 2026 22:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCAF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=XiAs2MS1;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ilKST6BC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=aKj0eWCW6Zq4qrKLROR6Xl5fjpy73jfRexviaRYmQJk=;
 b=XiAs2MS1cujwjXJCdxfX0oAA9wOGZ+6JT7Q4g7P6Zugqs4dI7PnjLflkMVb7/scIHmxVTrFKiq1yWAl32aS9Lkm6useG65ng66TfHR2dRD+qPkM4/MGDxym8g3jwxg4zSCsX3GLwTlDO7NEI+S5RqzMPOVq+13OEgZDfSkkRiCYh5ZXK1kF1O4fAxuZGjU+e+cBAGeRSsxrls7tBkl7ytxFFHdyRPL4dNsn3fnJSBb+hCYu/H9C1h6drnYKILzXzL2jRtmnpKKVLk1QfdDPjR9LrwWC24grezlaPOxbegwaHQCyy9Dc0V84KhrXEAot8tEfQ4AZ1+tqX6ER/gqqgzA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11021108.outbound.protection.outlook.com [52.101.62.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 62EFD280068;
	Fri, 18 Dec 2026 22:53:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NbGTxazNfjBTryQKv+LRjx7aPBAw2pv4JDtOJLaReBu0/mMWrWAyFIuvopSaVY5m5IjHrUUq5xuoGr5EQnxZyDj7qVqV/rUsfnKqoetiivS1dlnTjVUEQUutFIWWQ61mRqMI9M01zCUg2A+KX2oNsNPt0WusCwuFd4XAUCRv8pNCQzes7ciq2iIY/tTqTicz9rGJzg/SsfBbQdtUEWOoNUkSnmBcZR7QGACcaagVZtvzyZPJSz7e1njFw8cQNmYSKUAVLjrM4QpUlMnLrm+VA7l1zLwx1kEiiKAzqbYeuIwnsqbmwHKGIF5Y6L5CRY5QLRDncSHx5+3HjfCms+Sgfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aKj0eWCW6Zq4qrKLROR6Xl5fjpy73jfRexviaRYmQJk=;
 b=dpP6ZbAh838GBLXS2HWv4006Fzjo/8pICIZQE/OuhRlryQAoC3y8M07kteQfy4ArHGxLPghGOI1XKjAzHv7SA8ZMFFVZ/OoaNnWcnvGbu1HvXhRQzbIIRBU4cosDL4B18SCPRKgHm2rSRAPyN+vseI+4JWpBYpgCorIho9sxvD8XCmSaavm/1rPQY69uYWEgamhTNlMTirR5sP3JyoYMAwfGXmyVjg8hEKqbbgMyuWkfWKqTx8HuUzSCfKvD8P3n00jNB6aDfyZVu7zA49ICt9Rw2uEWbJapzQhetOMNjNfQzEj1ipBRjxSkHRCmCJqcNmHYAKSFI33vARnhTHnhRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aKj0eWCW6Zq4qrKLROR6Xl5fjpy73jfRexviaRYmQJk=;
 b=ilKST6BCs5orNbU8ARbBqddfdLrrBy3j55y45GsjxjcNV0XAsRF+yBRZTNx0tubgsPxO1HZh9u//sa2LilIYvXvubKfb7piqAvnVIf/HV+YQ3b+YkIVb47SOB6znfzfQ3SPbT8sxfu7/Kec44eHV/y5un/wOIbgN6bQUxrP/+Ns9dMKe0YR9icJYCpk46AP23h22ALaJjY8rKSHA+VWkZKiGOarh/gU8/qWc0rhT9zkAa3iNj6oDkiZJtAHjHujncxE3bqgoU1M+L0kXgZDiDRbXqSJFIDHM7JT1v0fnoWOSxypdIKSfdNeT6P36wroYfeFRB127tk40NJki0Vhp8w==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:33 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:33 +0000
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
Subject: Re: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdicHIKO4JKtv72UOCPk0cnEQMILdaKhYAgAlHk4A=
Date: Fri, 18 Dec 2026 22:53:33 +0000
Message-ID: <20261218225328.60623-6-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-10-arouhi@sitime.com>
 <179712425495.3136.16458880153854678096@kernel.org>
In-Reply-To: <179712425495.3136.16458880153854678096@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: d9e6fd29-ec91-41ad-786a-08df5d59be7f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|5023799004|4143699003|6133799003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 gXQ0MRvJLZzzsFpg3FtBjp2isjO52xtma1OaVqmcD9tokKCNT2S2oUWmLwdMmtFwjSjCsDjwtadqlowSPxMwZMXjtBs0z6dEdiCB7wyQFDFJWGK22/sFY1n2763pDfXa1QBZsRQ6TcQV8o416RK6rQmfIDXk7HHqMtMH0KuR9PUNNXBjB+gDsz16fTl37HsmF1B6c++UYk134hKTuFct3aHxyr8Wm46aAAV4PuG0CnkCB2UKbrTn3KkZO0gNQ0SpJ8D/F+5QrkTeuyQ4aM2pSlTjPozphzQEnp9tGLxF2xJGiZM/rZV/94WK+w33KUfj7M9AAA9oR6+ZSsUbiaeIgo0uS1vo1M0h65l+eMN2rb7eceD2QGrsc/ygnMx4tPmPGatpPTEmsq+7rDqmxSrL9kJZ1RlyKzZx/+EP21u2SybvXsO28YYvX9sn1/7HLyqCf4PDvUa97QGd6eNIG41PdGs5is+rtUFqB8CnqQ1oZj6NK7wCo04JGCNNDwrjPTujsO90vmk7feJeCQjpNW7iFe+rxWH8RxYxCV5C5YBC3ppxg2/jbF4AVBc86hFTzkQ+D298hw7J/alcI35z+WWifqVaDahUr/+5zQdbUrL1QgWGrDWd8DfKKGgegF8SIn8M4UpTm9XV0XTYThHmKFNsLzgz9BUo651up1OLF0aZa351vI0Bza0uK6NUe35zgIukwz2YbLWkg6R17mqpdaB/H5mGPPm6jeRtPMup+rZHW30=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?K/3Pf9cBg9SID6owSRkXU0wpubog+x/5A8qy1m7msRn8N8IplFyS1okLxQ?=
 =?iso-8859-1?Q?GSy+/O0H4kV8mTbPs8ZkL5eVxvKGDoSNYWsUHhzA8y8U7kWN/pJP5cFL8U?=
 =?iso-8859-1?Q?HaQtCJB0XDRg62wn/Npt+NNwtupCyf/odJx9OCgmQ6QE2r2y7jeNtp3Ajl?=
 =?iso-8859-1?Q?Y2Tz8+ZvkGtFb8zHtv53/4xt4FLUnXzJdQJT5pjlREz2fCBXL84evmDZ5V?=
 =?iso-8859-1?Q?MkGCSztZmDv5q+afTiXl2UAlMH6d80jGcXc305zuvIDZa7IRkVnFbf4vYE?=
 =?iso-8859-1?Q?WUROEMUOwur5qXrgyf7TdeHAkmLUejbjzrH9S4wA7iMfCxpc2aaOXi8hLr?=
 =?iso-8859-1?Q?scspGUm3x4/qH6wKNd0PPrPae0HyxK4OsUx8zd0WjIogoxCLjF31LB2geV?=
 =?iso-8859-1?Q?JRRpq9BUAMZD8yqPp8ACrpr35IuJakOMeWzA3sJmtRojwnAW5YstbhIQn2?=
 =?iso-8859-1?Q?VpUZdebcn0RD//NWu70q0SR/wPN/GOWYsoLofLfYExV0oo6N6PgdlmHXW+?=
 =?iso-8859-1?Q?2PdAq5eWI8OXAg76VatY7ZUiyHdUjG2T2C5IorduqpkweoY54vedCbcfnU?=
 =?iso-8859-1?Q?IPPGePjlsAhnzTye5qTvyHkVuvPNUWgm3W0N6xyBNu9jTyHpnbm0Pbh4vh?=
 =?iso-8859-1?Q?xa1aJFvqeP8tr09MD7Tn9oJIRxOJybZCiucp62IcDVgY3qbddvM/u8oeZw?=
 =?iso-8859-1?Q?mSTeY3e0NuqlhUGBp2o7e/5nM6FuajnSdVzHC9PizW6kHd1cdozLf3qP4b?=
 =?iso-8859-1?Q?fKrqvHojX0vBb4VKRvMVDF8Pfdmcx7vZMeHZZWO5RU+OQmFIGXJhoksDO/?=
 =?iso-8859-1?Q?kE7XEboXqaMfEN4huNCNLVo39FMF2Rc/BESOJrpzB942X21im/gcrTtuEs?=
 =?iso-8859-1?Q?XiziN/5VYA2z0suFLyBv2RdrY6X/+vR3vfKu64WNz+TGWp1corzHuy3LuG?=
 =?iso-8859-1?Q?MjMh/iBkJLi3XkkLPjBgzuh6ACsNw/hsIjBMYAPr3cvwsUkFP+XbD4xZTU?=
 =?iso-8859-1?Q?LxDtQbeURGe8B8q0FlOaT3x7cXern/M5zv1KoM2yGiWWWnKTeRb2fY6uQx?=
 =?iso-8859-1?Q?dVJyWgAjxsrx5OD0/RtJwvYRdxoUlKAUZYajz/TTUD6xXjF0TwYATNmcYU?=
 =?iso-8859-1?Q?W1KZXqHXJgzQj6Vs2DIp8uduLZUOm2SatAUpajguWgkX7wY+Ht+jM7MvRj?=
 =?iso-8859-1?Q?lAQBIWqn0w23vUC4OgWVjyOo4w3Z344ZQj61mzjxePJ7bpZaxQW4QFZRea?=
 =?iso-8859-1?Q?BD7IeIekTaLf9JLOPNGeSQGltcgS0OdVcONHdwTc4Odt5X00gDeU0u1OZO?=
 =?iso-8859-1?Q?9YZtZOtwDZXlrFFu3IT5UeADx/ZrVDDlvp5CK59mZjrBsk4mTD/nxN3ldn?=
 =?iso-8859-1?Q?bldXLfH/OBB7vGRMu1WCeuzzXTzWRzU5BJqa4W113G23b3DkNlLmPWOKp6?=
 =?iso-8859-1?Q?5NWEAlt5leuMXnZYYIblSct5IhTXzN8waZJ8ZlHjWBUm0xC1mJs4a4BD4N?=
 =?iso-8859-1?Q?S/Z+MnQXWM2I02EOXs+R9TXlvTMqq1wqSTTGooraTNaIhPpLwktTRGmd20?=
 =?iso-8859-1?Q?kv9Ljm+E6vcyGdgIxgWmjciezb2rUdxbCjTrTXReVZhcw2ral4Oy202MVQ?=
 =?iso-8859-1?Q?Jpa38vgU79BPjdVrwaoti6o+jd8Z/X+ty/uRqQ0t7XSCZ8/oojLPAAUCUQ?=
 =?iso-8859-1?Q?2O9In+1g23QnuUNTRu/6kKyp/0Dv7141NrMj/+/Mu2k53CgmEAKWDXbSTI?=
 =?iso-8859-1?Q?baqwjpGOG2XnFxBblIDaIzxvAFzw+RsMPLn5kv3v4xsxRH?=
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
	ox+daUfTiq1BGgRZW3E4xP4Rr2aWo6tRqe9gq3S0ksaOgunU5FgbvkZefCZ9m8lBW6kIol9UZHbQlbOAScJAiC2zfY4l0NiJ73J2wVrxoHRXdJiOyPJuTAa62d3MEztjYV8+a4qdD9DW4IJU1GW/8tnY3vSmgPX+HQx8vO5wdoIdv8I8pThJe8tOQjo2sM+ly+yo+I+fRascfnqT9LKanzlAyeTEShKMdfSR09vqefyBtEm6iJu1rQnOEdC+oW30PliBIFGhhfCvoeIPHJfFXiIBbngZhjsL8kodscxBk0O252uteVYBaw8ztIZDk84lEi+9Zju4pXx6+wsaxpwjUA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9e6fd29-ec91-41ad-786a-08df5d59be7f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:33.9033
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: hYZOin720/gnjZLTCgrt3M+gNSnH60jnOTclwX9eaa2VeIVbL1iHZuVKf9EdwXnwd47G8c33FjuUTE2VzoR3bQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634417-EQWUJ9tSFpBY
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634417;EQWUJ9tSFpBY;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:54 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	/*=0A=
> > +	 * No delay between set and clear; one I2C transfer is longer than th=
e=0A=
> > +	 * minimum pulse width.=0A=
> > +	 */=0A=
> > +	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1,=0A=
> > +			       ctrl | SIT9531X_DIVO_PHASE_TRIG);=0A=
>=0A=
> [Severity: Medium]=0A=
> What does sit9531x_output_freq_set() commit when=0A=
> sit9531x_output_divo_write() fails part way? It never looks at the=0A=
> back flag the write returns. Once sit9531x_prg_enter() succeeds,=0A=
> sit9531x_prg_commit() is issued on every path.=0A=
>=0A=
> Suppose a byte write fails and the rollback of an earlier byte also=0A=
> fails. The volatile divider is then part old and part new, as the=0A=
> dev_err() in the rollback loop says. sit9531x_prg_commit() writes=0A=
> SIT9531X_UPDATE_NVM_BANK over it, so the torn value becomes the=0A=
> running divider.=0A=
>=0A=
> For example, take a 5 GHz VCO and a change from DIVO 0x14 to 0x102,=0A=
> which is 250 MHz to about 19.4 MHz:=0A=
>=0A=
>   - byte 0 (0x02) is written=0A=
>   - the write of byte 1 fails=0A=
>   - the rollback of byte 0 fails=0A=
>=0A=
> The divider is then 2, and the output runs at 2.5 GHz. On an LVCMOS=0A=
> output that is ten times the 250 MHz limit that=0A=
> sit9531x_dpll_output_pin_frequency_set() checks for. A torn value can=0A=
> also be 0.=0A=
>=0A=
> The bank update can also fail during the same bus fault. In that case=0A=
> bank_pending is set. sit9531x_prg_retry() then runs from the poll and=0A=
> from sit9531x_dev_stop(). It commits the torn bytes once the bus=0A=
> recovers, and no valid divider is written first.=0A=
>=0A=
> A later patch in the series commits only when the divider landed.=0A=
> That doesn't cover this case, because a failed rollback clears back=0A=
> and the commit still goes out.=0A=
>=0A=
> Elsewhere the driver keeps a torn multi-byte write from taking effect:=0A=
>=0A=
>   - sit9531x_prio_table_commit() saves table_back for=0A=
>     sit9531x_table_back_retry()=0A=
>   - sit9531x_output_phase_adjust_set() skips the small update and=0A=
>     records retime_pending=0A=
>=0A=
> Should the divider get the same treatment? For example, the driver=0A=
> could re-lock the loops without the bank update and record the=0A=
> request for the poll to write again.=0A=
>=0A=
> Separately, the "if (!rc) rc =3D rb_rc;" in the rollback loop can never=
=0A=
> run. The rollback label is only reached with rc already set.=0A=
=0A=
Fixed in v19: a divider a failed request left in the registers, part or=0A=
whole, is written back before any bank update, and reads as the old one=0A=
until then.=0A=
=0A=
> [Severity: Medium]=0A=
> Does the hardware need time to settle between the small-update commands=
=0A=
> above and this trigger pulse in sit9531x_output_phase_flush()? The park=
=0A=
> of the other PLLs and the arm of the target are each applied by=0A=
> sit9531x_pll_small_update(). That helper only writes the command. It=0A=
> doesn't wait, and it doesn't check that the update completed.=0A=
>=0A=
> The comment above the target's small update says the bit "still reads=0A=
> set from the previous command". That suggests the update has not=0A=
> finished when the I2C write completes.=0A=
>=0A=
> Elsewhere the driver sleeps after a small update. One example is=0A=
> sit9531x_prio_prg_commit():=0A=
>=0A=
> 	rc =3D sit9531x_write_close(sitdev, SIT9531X_REG_GLOBAL_UPDATE,=0A=
> 				  SIT9531X_SMALL_UPDATE_CMD);=0A=
> 	...=0A=
> 	usleep_range(1000, 2000);=0A=
>=0A=
> It does the same after the INTSYNC global enable.=0A=
>=0A=
> Suppose the target's arm hasn't taken effect when the pulse arrives.=0A=
> Would the rewritten DIVO then keep the edge offset the flush is meant to=
=0A=
> remove?=0A=
>=0A=
> Suppose instead that a park hasn't taken effect. Could the pulse then=0A=
> also flush the outputs of another PLL?=0A=
>=0A=
> Only about three I2C transfers separate the last small update from the=0A=
> pulse. The sequence is the same at the end of the series.=0A=
=0A=
Fixed in v19: the flush waits after the small updates, as the driver=0A=
does after a small update elsewhere.=0A=
=0A=
> > +	if (rc =3D=3D -ENODATA)=0A=
> > +		*frequency =3D 0;=0A=
> > +	mutex_unlock(&sitdev->multiop_lock);=0A=
> > +=0A=
> > +	return rc =3D=3D -ENODATA ? 0 : rc;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does frequency_get need to read the registers on every call?=0A=
> sit9531x_output_freq_get() reads:=0A=
>=0A=
>   - the DIVN integer, numerator and denominator in=0A=
>     sit9531x_divn_static(), 9 reads on the PLL page=0A=
>   - the doubler bit, 1 read on page 0=0A=
>   - the 5 DIVO bytes, on page 3 or 4=0A=
>=0A=
> With the three page selects that is 18 I2C transfers per call, all=0A=
> under multiop_lock.=0A=
>=0A=
> The core calls this for every output pin in a DPLL_CMD_PIN_GET dump,=0A=
> and dpll_nl_pin_get_dumpit() holds dpll_lock across the whole pin=0A=
> loop. On a 12-output SiT95316 one dump is 216 transfers. At 100 kHz=0A=
> that is on the order of 80-100 ms. For that time every other DPLL=0A=
> device in the system is blocked from netlink requests and=0A=
> notifications. The INTRB thread and the periodic work also wait on=0A=
> multiop_lock.=0A=
>=0A=
> A rejected set costs more. These reads come to about 48 transfers:=0A=
>=0A=
>   - the core's frequency_get before the set=0A=
>   - sit9531x_get_fvco() in sit9531x_output_divo_calc()=0A=
>   - the re-read after the failure=0A=
>=0A=
> The re-read in sit9531x_dpll_output_pin_frequency_set() runs even=0A=
> when sit9531x_output_divo_calc() refused the rate before any register=0A=
> was written.=0A=
>=0A=
> DIVN and the doubler are profile settings. DIVO is only written by=0A=
> sit9531x_output_freq_set(). The driver already keeps=0A=
> sitdev->out[].freq from probe and from a set. Later patches cache the=0A=
> mute state and phase adjust the same way, with stale flags refreshed=0A=
> in sit9531x_resume(). zl3073x and ice serve frequency_get from cached=0A=
> state.=0A=
>=0A=
> Could frequency_get return the cached rate? It would be refreshed=0A=
> from the hardware only after a set that failed part way, or after=0A=
> resume. Or can the divider change outside the driver, so that the=0A=
> live read the commit message describes is needed?=0A=
=0A=
Fixed in v19: the rate is served from a cache, read again after resume=0A=
or a failed read.=0A=
