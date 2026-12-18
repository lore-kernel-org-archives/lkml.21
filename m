Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634775;
	b=uhqOyXUGyx88cf86lhnOaDC8nQS3xiZnEfJaKesmXuCglTZuxchVyozTRe4PRiSQ8Iqm
	 A/9FWDDNMmmfytwtWGSWdHeBrAfw+PGCBC0nwraU3+YM5fmFxP2cvuQBE5xU1uTg/8nJh
	 5CGHgEJfmu1tzxH0DqLzkI65mVL57av9TO2WtTWJYWqvt7QS0HfJh4bo0VlFt8ad9eSdk
	 6cT0BkJTMnUaK7zZJbyR+8pul/lc9Xe7YsTNiljh4mQZaH9pnjSTH6VtiBLekwgrS6Yj7
	 PaTAJVQRfcymPIi/KELmh0WH+MI5AIAWDpmCbrL8kiNutJLI7PpgdD4isQT+uO+Kh1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634775;
	h=DMARC-Filter:DKIM-Signature:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-ms-publictraffictype:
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
	bh=k4mWusntyEoOc+TbALpzmC/l7kXYClqpprGqO9BNVzE=;
	b=Cax9GQZBAtDJiluJF1Q6qUpxteCYyY2kfeeG41kbuWCpMLdHwOE0Vc1ZKarQrCT4Wrh7
	 MjtP+kJZbcA2VdpTWj/p35iK/DpNJvS0DEA987KsGPMQm2PYldnin6YyKWYjFEqOPYw3n
	 TESZN+pPswVyjhUxXNRr6EfFJgMYwJL4CT9vLumdiZ4ArNKCBA1/u8eBFDhzoSCrfJuNr
	 mP0znXGFnab+YtVXpJllVOAIOSO8M+JGdFkEBum+G46FjyqRLUscagFwggE6atDSHTeay
	 ZL8IUDwH/N/8cWvLRVlETcFsdpA3hqyRA+2J+Gf3D0lK//h3py4R5AGrjEdS2iDU0Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=VW3pKo4V;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Kr5cA2uW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.48
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A824606A680;
	Fri, 18 Dec 2026 22:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A824606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=VW3pKo4V;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Kr5cA2uW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:message-id:message-id:mime-version:mime-version:subject:subject:to:to;
 s=mail; bh=k4mWusntyEoOc+TbALpzmC/l7kXYClqpprGqO9BNVzE=;
 b=VW3pKo4VXC4Quobxvbr3qDvfuPfcIzrXpG38W9uekog5myTtYPt7W+ztP9bQAEJycH4IYPfdSe08akw9Div4AjoVA9iBnxvwTFCx6D4ZzM2YcBwcM8Xqr9QXhb0WoGgJd3YRLArnblbsyL4mBDA7kTGtFQtSGPtB/7SefXekRzXmT3I1PF67CEjGzUYO2qYoWBPhuJDrrlxgfn1LZTP/4HM9ksie54NofycxzbAE5DD3gT5FlanfjNEKGzcmHKnb/11MJ3I52ztBggJ9z0briYO4mk28TafYbw3xG229e06guRzRCSlEWUMYoq6XI+uqevErGkL3FZ6gkuF7aDTnyw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11023137.outbound.protection.outlook.com [40.93.201.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 3B2FBB00072;
	Fri, 18 Dec 2026 22:59:33 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hHFbGdolU7bf5PZa2qG6HSudMsjoZDfA/fsInCSqnY3bTfWntthIR6zINjC10gU+iWueKPLCQSjSbosNOoP1CALJNhuvBnbOHbwtrsYLKs0ndg+4J/9TcD8vQbneEY8i+H6HWZjw58n2edRDSap67dUb4G6ROEfsCxUK7hyE2qQrA5GSTxLXPilTOKvIjwQphE2MFGdHuL0ZQr6CTMQQZVlBGZHKTntksyMl4RM94AAT8XswadZFbj1QtWYoavrnKbG07wKSCsNi9GIjqczA8pTBgsUc0ATmA4fO3MSCe7fVPUfdm+DJ3xDM9SO5On9XDKQpjj/i+vK/InW1cdRHFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=k4mWusntyEoOc+TbALpzmC/l7kXYClqpprGqO9BNVzE=;
 b=jKC/Mfvuv17d35HvIqBcwq6V+q/zkKTTzW2sE7gN7154V6O+s/F6v6prfs4yU3cnC4Hf7GHr7QcZ1/TytqBAAKl+6US+JdVwL0HsoJfaWO8uvo0JkBVd/N880Tcz6MDN82yv+odHe7TThJzyVknQs7NySnjv2gOIkLfYm9SMpfrZ4RQt65PDN5DzHoCW6VXhiAo1m1LYlYFdgoTN6cOnXnpwkiF6S9vs50mARXI+t9gLShxBoCLrKSCWRtemdSJriOq2qLg79G648ybsghiZNcMmvZBU+1DoHSrKzmDKYfwN2e5aY17kLj58Mx/5uuKPViX4PFZ8n6PvokM12B+pdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=k4mWusntyEoOc+TbALpzmC/l7kXYClqpprGqO9BNVzE=;
 b=Kr5cA2uWSX+wULqB3+VGZY76IlMQeVckVXrGHI9hJeJg/4rf7AlCOQ/DD10aAlvmV9vtnrWRfuqdWq50JYRgJ9JSIz5a1umdTOY7++FvS0i9jiT3uPMtXmiY5otWIH02JrPvRb2DrBfVCjEwZSIjRynCZ7rWDS9ZMrz7YJOS4Rk9ZofwOGsgHi1QnIhitA/0DWNsS9Mh4djOHfLC6tC7dvFkEvL0Y7BjDoaN3Ma5v5czGBIJNN6en2RsI4PXbpFByQDvqrqhfUskpCdhMl8bMN0eq0zpbNSeRwI043ooQbvL5mG53mFQmkQ8fq1E/ZRMwY4zZNJ01COnZDemWbjDPQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by LV3PR20MB6848.namprd20.prod.outlook.com
 (2603:10b6:408:20d::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:26 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:26 +0000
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
Subject: [PATCH net-next v19 00/13] dpll: add SiTime SiT9531x DPLL clock
 driver
Thread-Topic: [PATCH net-next v19 00/13] dpll: add SiTime SiT9531x DPLL clock
 driver
Thread-Index: AQHdj0NulKXPR6/CX0CzYuDXe6amWQ==
Date: Fri, 18 Dec 2026 22:59:26 +0000
Message-ID: <20261218225925.63198-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|LV3PR20MB6848:EE_
x-ms-office365-filtering-correlation-id: 5b71937f-8994-4b5a-fafb-08df5d5a908a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|18002099003|38070700021|10067099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261022113327099003|261028144727099003|261026140227099003|261102123227099003|261026121527099003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|6133799003|261009220027099003|56012099006|3023799007;
x-microsoft-antispam-message-info:
 Fbe+6oJKvwnJ2ocoUFbz1gNH4VDEdmggyWWkUMDcI4Telt+aLw4X7Vmet7HuedpJ3JlduuJJ8zJXbwZ8yNA4f9q/vIQsfmkMAigLY9/DhQqLy1T+2vxmyIlCUECUwA+LQQ5vdas7r1wckdBAKoitJoetk79l03UodW29Vd2cX2sGVyuG5txsVMSIWFsqI1nGIrwYIKtj/EfYHUUdcS300qR/6d5XaQYWodhzfo5A55xYfco14AJb9zWgVn+rQmdRr8fa0dTEDSUWlhs3X77tcBjE+1iGscjFLY3kh9MNUiUrdpwNdN2gP3H4zpSA/4Tj1LWNTv349T+OV5CEjQQD3UouaLiLblP5vyXYB21q6BwMJ8Dk0jS3BRMHqLZSnFcm+pl6NnltJjgI2II9rjLHgxpH1ZbKFy2RjxERmL3k4osNG6XZQC3G4ukILiLWfwyb+PXT7vyGxSH3bC6IFuZ1E70YbxemMzYCxAETXv2BOIlmvNHu2smwNcv/4Cv12mNodlXwAaafSz8jagJJ97dCL/8sGC7rJAZYvQcDWkqW4Fa+7wluHC3oeF2Nmhk1nSj0whJUDT/c378ZWsqdq0l44UQnvvefXXHuqX458upqZ6HHHmz3LXhTVJ8FJzhAMytX2BAx2CnlvHCEHSAhxoxpNPce166qIIt3T8Rg8ZtdRzs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(18002099003)(38070700021)(10067099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022113327099003)(261028144727099003)(261026140227099003)(261102123227099003)(261026121527099003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(6133799003)(261009220027099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7l18S8Pp8nBBZ3v9uM1pUsl4r1N8oZkQPMVYyR0GPjvW1rYgs9kLZg+MeU?=
 =?iso-8859-1?Q?Boaljff/sPUxjEPHTuiFArLSVD26b148dwDYOPOtX87myXEJT86/6r3a5C?=
 =?iso-8859-1?Q?3oRYnqKHmlz46VpM/QHzWzBKQVpVcLeORZ5IgU0MqJrLP0hxldH44BSKI/?=
 =?iso-8859-1?Q?Qr62fTGBi1uFQN1k0t+hmceq1c/0G3SrdpKpKuOcj528csQOB2VEtYr5mC?=
 =?iso-8859-1?Q?B8oHZrKPwa081gWySSoPX9+QU6Zd5DNB/brmsR0oGu6FXe9d3duAKX+KCb?=
 =?iso-8859-1?Q?+lptH5hApRbPkqvIdDPEpiLaWDIheHnmFIkn6H53Tjly+wQbUbezQbvD38?=
 =?iso-8859-1?Q?0BYrWcz8/Neuxf63dxFJL0BdhVCmS3zaFLR5SgO8DrvLIM7dXidmJ66PKS?=
 =?iso-8859-1?Q?t/bkD5f3HxV4Rup5Xfr8ibgYqna5PjH1h49q7qMed4xx4eZDb9ENg0OD2L?=
 =?iso-8859-1?Q?HZHGjz5DVWnvyTEuzwqk7jZGdsqwCX5AGAv/xNXkaz4AFmSM2EKBS0TyR8?=
 =?iso-8859-1?Q?kgpwvovVbAnEgBQ4Of0NLvgNI7bdx32+WCEe7HI9lfSy7FUYw5YioenUq7?=
 =?iso-8859-1?Q?Z/NgAhEstjev0UyMnGc+zSFqi86jJrWsaKYG+re23RrFk8Xk0hlhWqmjve?=
 =?iso-8859-1?Q?mPovk4dJ/3Lux74CTTBLMZo7BkDseipY2xmJpo+yyc9zRJd39lr71Oc/er?=
 =?iso-8859-1?Q?TrArMHvcDPLI+tvQ5wnXVD7vexELrLkhHgFXnHW52cfdYhl9Ji50KLhD2U?=
 =?iso-8859-1?Q?RLKB/t+VTOVPytfS1g6FxuKORFVNkcepqB99RPpqRqXRfF5Bf3FBmSATyY?=
 =?iso-8859-1?Q?8DxMk8aDGYSOmrkHaRzb4+EMibRGoM3z5hx7uj0QXC2KGW90SVspv80z0w?=
 =?iso-8859-1?Q?gR23M8m5yyjfUHsf7qHUSXRja1JvtRiIPkbK5dtt/73NsED4kbhUn3ZlI9?=
 =?iso-8859-1?Q?e5hGK5EufRrUvdlGOcHjm2aYmsOppPzMp+yncYS9vwCj9cMU8w7Ovo3pAP?=
 =?iso-8859-1?Q?OGT2RwhFU/sHZeU3OhiE/UlNTWz80UPI9EJ4uKMcHO89mJOzSaTJxarRGZ?=
 =?iso-8859-1?Q?nw4fOntIwVLlO3+UaSbortSb9SIZKSQS1bGXiXCkYIB32407NFRNZ3KX+A?=
 =?iso-8859-1?Q?FX954rwm9GmsR2TnHreAs+atCuvp1vKDrh4PQhZWiT55bzxLYZUeefg/5t?=
 =?iso-8859-1?Q?URNmn1XzS6f1/gmCASkuMGPK8yJRzWSjT5TeqRbUzI1cxs6oJ3FvAY8HOY?=
 =?iso-8859-1?Q?pJTwxkb/xyTaoEaP12fth3HNM1ggc0C2Lm7vRoiqYpRzseIHjrMhu0BRFc?=
 =?iso-8859-1?Q?HDPI/F+SFwM/0nHBrOZGWd6VY05MvxhM2Z1YUS3oVCwX+UVLX03cCGEKMF?=
 =?iso-8859-1?Q?zoNO9pKDzI3IE7JCh2xKPkruskqpHq1ivNJSZ2K/mnvhhbUzAuOWjpDDlj?=
 =?iso-8859-1?Q?8CJZUQOKipADmzBseEW97OnfF0oDGR3r0c+CplHmaJt280MUcuAmwlMFW6?=
 =?iso-8859-1?Q?0vEurfUa8rVrbF6ePgQT73bYD4qnfDHWYT/yLJ6i+PsnAUGBI1RVqb7SWo?=
 =?iso-8859-1?Q?W4/ntxJz70Rnpt5zrIQ6OjwTBVjIO+B44RnMPSAA19O3Ou0momQmyYRs0t?=
 =?iso-8859-1?Q?Uw0iHUTkMl5fYINvd/Rxqb2BU4O0Qbp6do1PAnsAJCxYMoz9KSinvmAT16?=
 =?iso-8859-1?Q?wtOngT6H71PNiB+2wvYfnmzyaYuyzGXdzVzyVhAt9CrSlIFU5eHwcPL7Mo?=
 =?iso-8859-1?Q?J9GGqI4SOcIphYHfHpEB+ZqvAxJBipzkGCVFV2EoeA0Tkb?=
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
	hY5GkAfEScAkCOV/7evtt2R5i6zgP6Kc0FaB811A9mdegiXRN/ShTd8+UJMlAiPsipBp1HeiGfluHeBXfy91ZcRWGYikTVmRQttLiyeOM0i2/niqKbBRmn4+uKe/b1aaJyHaeIB7lu6XUO7LTQeAoctGoW8+0y/Loj59J1mjiMW8WZiOF5/jwqUiP3UX0E96qY8T69cU4aQDZ3MFmq5S/RR0OcpxinEnZfYZHQSUEvauyHIQOm67O889mvvIebgTTzQYiwZOuWg+eZKVAtAYmDLpGQwK4YJJR9dT6mLHkn2LRu9WpbnglTgy6Mn4FLy3TqZGNIofrh9NBwsNwVz8Ww==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b71937f-8994-4b5a-fafb-08df5d5a908a
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:26.3330
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gg4e/emttApizsLG5RUHy32WrvGxmFxegHABeGghzTFF1B3qycm2Q1qebKuV+XY6MDD7NSeWJhy4i0wko1WaTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR20MB6848
X-MDID: 1797634774-88AFOWSUz0DU
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634774;88AFOWSUz0DU;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

This series adds a DPLL subsystem driver for the SiTime SiT95316 and=0A=
SiT95317 I2C clock generators. Each device integrates four PLLs with=0A=
automatic reference selection and on-chip TDC phase-offset measurement,=0A=
and is used for synchronization in telecom, networking, and data-center=0A=
timing.=0A=
=0A=
Patch 1 changes the DPLL core: phase_offset_get and phase_adjust_get=0A=
may return -ENODATA, and the core then leaves the attribute out of the=0A=
pin message instead of failing the dump. Patches 11 and 12 use it. The=0A=
rest is the device-tree binding, the driver under=0A=
drivers/dpll/sit9531x/, and the MAINTAINERS entry.=0A=
=0A=
v1: https://lore.kernel.org/netdev/20260511211143.19792-1-arouhi@sitime.com=
/=0A=
v2: https://lore.kernel.org/netdev/20260520191943.73938-1-arouhi@sitime.com=
/=0A=
v3: https://lore.kernel.org/netdev/20260731180951.65725-1-arouhi@sitime.com=
/=0A=
v4: https://lore.kernel.org/netdev/20260806232439.27551-1-arouhi@sitime.com=
/=0A=
v5: https://lore.kernel.org/netdev/20260810230439.22866-1-arouhi@sitime.com=
/=0A=
v6: https://lore.kernel.org/netdev/20260812175337.18155-1-arouhi@sitime.com=
/=0A=
v7: https://lore.kernel.org/netdev/20260815221919.64226-1-arouhi@sitime.com=
/=0A=
v8: https://lore.kernel.org/netdev/20260902214030.20955-1-arouhi@sitime.com=
/=0A=
v9: https://lore.kernel.org/netdev/20260915000015.80480-1-arouhi@sitime.com=
/=0A=
v10: https://lore.kernel.org/netdev/20260921201108.42676-1-arouhi@sitime.co=
m/=0A=
v11: https://lore.kernel.org/netdev/20260930233714.87679-1-arouhi@sitime.co=
m/=0A=
v12: https://lore.kernel.org/netdev/20261009183151.78497-1-arouhi@sitime.co=
m/=0A=
v13: https://lore.kernel.org/netdev/20261013224131.27149-1-arouhi@sitime.co=
m/=0A=
v14: https://lore.kernel.org/netdev/20261016005823.13690-1-arouhi@sitime.co=
m/=0A=
v15: https://lore.kernel.org/netdev/20261110202607.55744-1-arouhi@sitime.co=
m/=0A=
v16: https://lore.kernel.org/netdev/20261119225752.41846-1-arouhi@sitime.co=
m/=0A=
v17: https://lore.kernel.org/netdev/20261201235202.97645-1-arouhi@sitime.co=
m/=0A=
v18: https://lore.kernel.org/netdev/20261211224841.8862-1-arouhi@sitime.com=
/=0A=
=0A=
The changes in v19 answer the netdev AI review and the Sashiko review of=0A=
v18. Each finding has a reply on its patch: a fix folded into the patch=0A=
that introduces the code, or a reason it does not hold, which is now=0A=
also in the code comment or the commit message. The two items left for=0A=
patches after this series is merged are listed at the end of this=0A=
letter. v19 is rebased onto current net-next.=0A=
=0A=
Jiri, Ivan, Vadim, Arkadiusz: each AI review of this series raises new=0A=
findings. Which open items would you want resolved before the series=0A=
is merged?=0A=
=0A=
Ivan Vecera's Reviewed-by on patch 1 and Rob Herring's on patch 3 are=0A=
carried. Patch 1 now says that a driver may leave the phase attributes=0A=
out, and its message notes that zl3073x and ice still report 0 for an=0A=
input they do not measure. Patch 3 drops the vddo1[01] alternative,=0A=
which neither part has; the binding accepts the same device trees.=0A=
=0A=
Oleg and I used LLM coding assistants to write parts of the driver code=0A=
and of the commit messages, and reviewed and revised what they=0A=
produced.=0A=
=0A=
  1     dpll core: omit phase attributes a driver has no value for=0A=
  2     bindings: vendor prefix=0A=
  3     bindings: the device schema=0A=
  4     basic support: paged regmap, variant detection, probe=0A=
  5     DPLL types and pin properties from system firmware=0A=
  6     register the DPLL devices and pins, and keep their state=0A=
  7     input pin state and operational state on a DPLL=0A=
  8     input pin priority=0A=
  9     pin frequency, both directions=0A=
  10    output pin state (mute)=0A=
  11    output phase adjust=0A=
  12    phase offset through the TDC=0A=
  13    the inter-PLL sync line as a pair of pins=0A=
=0A=
The two bindings patches come before the driver, so the driver never=0A=
matches on a compatible string before the schema that describes it is=0A=
in the tree.=0A=
=0A=
Every patch builds with only the earlier patches applied: no patch=0A=
calls something a later patch introduces. This was re-checked for this=0A=
posting patch by patch with W=3D1 and with sparse, and kernel-doc -Wall=0A=
is clean on every driver patch. checkpatch --strict at 80 columns is=0A=
clean except for the "does MAINTAINERS need updating?" hint on patches=0A=
5 and 6, which add files under drivers/dpll/sit9531x/; patch 4 already=0A=
covers that directory with an F: entry.=0A=
=0A=
Design decisions and hardware assumptions=0A=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=0A=
=0A=
Configuration ownership. The part runs a configuration it loaded before=0A=
the driver binds, from efuse or from a blob the board applies. The=0A=
driver reads that configuration and never resets the part, rewrites=0A=
loop-filter coefficients or touches a register the configurator sets.=0A=
What it changes at runtime is what the DPLL API asks it to change:=0A=
input selection and priorities, output enables, rates and delays, the=0A=
inter-PLL sync source. Where the loaded configuration puts a PLL=0A=
outside what the API can express, the driver reports what the part=0A=
does and withholds the control rather than reconfiguring the part:=0A=
a PLL in manual input select is reported in MANUAL mode with the input=0A=
it tracks, or last tracked, CONNECTED and no selection or priority=0A=
setters; a half-armed fast lock registers without the attribute.=0A=
=0A=
Automatic selection. A PLL whose profile arbitrates by priority is=0A=
reported AUTOMATIC: the part picks among the listed inputs by the=0A=
priorities it is given, and the driver keeps the table and the active=0A=
selection register in step with the priorities it was asked for. Every=0A=
table write uses the documented procedure: force holdover, write the=0A=
table and the active selection, latch them with a small update, release=0A=
the holdover. The driver writes the table of a PLL in holdover once when=0A=
it loses its reference, once when the best source with signal changes,=0A=
and once on the first sample after probe or resume. A PLL that stays=0A=
frozen with the best source unchanged is re-selected after 10 s, then at=0A=
doubling intervals up to 640 s, then every 640 s: a PLL that locks and=0A=
loses its source between two samples is never seen to track. A holdover=0A=
forced outside the driver is left alone. Whether a PLL returns to a=0A=
higher-priority input that recovers is the profile's REVERT_EN; the DPLL=0A=
API has no attribute for revertive selection and no driver exposes its=0A=
setting.=0A=
=0A=
Qualification. The driver selects on loss of signal and reports ACTIVE=0A=
from it. The frequency-drift monitors are reported as a qualification=0A=
failure on an input the PLL is not on; an input the part keeps tracking=0A=
while its drift flag is set is reported as the part reports it.=0A=
=0A=
Register access. The part shows one 256-byte page at a time, selected=0A=
through the register at offset 0xFF of every page and latched on the=0A=
STOP of that write. The regmap is that flat window; the driver selects=0A=
the page itself under its own lock, remembers the page it selected,=0A=
forgets it on any failed transfer and on resume, and re-selects on the=0A=
next access. No other regmap user, debugfs included, can move the=0A=
page. The I2C_SLAVE_FORCE path of i2c-dev is the documented debugging=0A=
override and is not defended against. At unbind, and on a probe failure=0A=
after the first access, the driver selects page 0 again, the page the=0A=
part comes out of reset on.=0A=
=0A=
Status. The poll reads the status registers twice a second and=0A=
reports what it samples; a loss of lock that begins and ends between=0A=
two samples is not reported. INTRB, where wired, brings the next=0A=
sample forward. The poll clears the notification latches before it=0A=
reads the status. The handler and the poll acknowledge each documented=0A=
latch by writing back only the bits found set.=0A=
=0A=
Clocks and supplies. Probe gets the reset line, the XO and every supply=0A=
before it enables any of them, so a probe deferral does not switch off a=0A=
running part. It then enables vdd, vddin and each VDDO supply the board=0A=
names and waits the 10 ms start-up time of the datasheet before the=0A=
first access, with or without a reset line; resume waits the same time=0A=
and reads the select modes, priority tables and output routing again.=0A=
Probe drives the reset line deasserted and never pulses it; at unbind=0A=
the line is given back as an input before the rails go off, as RSTB has=0A=
an internal pull-up. The XO is taken through=0A=
devm_clk_get_optional_enabled() for its rate and to hold a reference, so=0A=
clk_disable_unused() cannot gate an XO the loaded configuration runs=0A=
from; the enable is not what starts the XO, and the reference goes back=0A=
to the provider on unbind or a failed probe. A clock or a rail the part=0A=
must keep without a driver bound is the provider's property=0A=
(CLK_IS_CRITICAL, regulator-always-on), as for any part that is=0A=
configured before Linux runs.=0A=
=0A=
Clock ID. The clock_id is built from the 9-byte die ID at page 0=0A=
0x41-0x49: the last eight bytes, with the first XORed into the most=0A=
significant one. A die ID of all zeros or all ones, or one another=0A=
bound part holds, gives the clock_id from the SiTime OUI, the I2C bus=0A=
number and the address instead.=0A=
=0A=
The XO pin. Source 5 of a PLL's priority table is the oscillator or, as=0A=
OCXO_SEL sets it, the output of PLL A or PLL D. The driver reads=0A=
OCXO_SEL at probe and registers source 5 as the XO pin where it is the=0A=
oscillator, as a pin named after the feeding PLL and with no frequency=0A=
where it is a PLL, and not at all for a reserved code. The pin reads=0A=
like any input: SELECTABLE while the PLL's table lists source 5,=0A=
DISCONNECTED otherwise, and CONNECTED on a PLL in manual select that=0A=
uses it, with its operational state; its priority is the one the table=0A=
sorts source 5 by. It has no state setter.=0A=
=0A=
VCO rate. The VCO rate is derived as Fref * DIVN, the XO rate (with the=0A=
doubler) times the PLL page's static divider, which is how the register=0A=
map defines the inner loop; the binding describes the XO and no other=0A=
reference. The estimate is bounded: a product outside the PLL's VCO=0A=
band is reported once, reads as 0 Hz and refuses every frequency and=0A=
delay request, and inside the band a rate is programmed only when the=0A=
estimated Fvco is a whole multiple of it. The read paths report the=0A=
value computed from the product.=0A=
=0A=
Output pads. The driver reads the pad-enable bits only to tell a CMOS=0A=
output from a differential one, and mutes an output by forcing its pads=0A=
off. It reports an output muted when every pad it uses is forced off:=0A=
both pads of a differential or two-pad CMOS output, the one pad of a=0A=
single-pad CMOS output. A profile that forces one pad of a two-pad=0A=
output is reported as driven. Probe records the force the loaded=0A=
configuration sets on each pad, and an unmute writes that record back.=0A=
After a rebind, an output found with every pad forced, as a mute=0A=
leaves it, is taken as muted by the driver, so an unmute drives every=0A=
pad. The force registers act when written, under the output system's=0A=
debug key and without a programming sequence.=0A=
=0A=
Phase offset. The measurement compares the selected input against a=0A=
physical output the PLL drives, as the documented procedure does, so a=0A=
PLL with no routed, enabled output reports no phase offset (the=0A=
attribute is omitted). The offset is negative when the input edge comes=0A=
first. A sample that cannot be taken, including one taken while the=0A=
input disappears, leaves the attribute out rather than failing the=0A=
dump.=0A=
=0A=
Inter-PLL sync line. Only PLL B generates the line, so the source pin is=0A=
registered on PLL B only and the destination pin on PLL A, C and D, as=0A=
zl3073x registers an output pin only on the DPLL that drives it. Connect=0A=
and disconnect write the documented enable and disable sequences: the=0A=
global enable on page 0 and the divider on PLL B's EXT page, which the=0A=
eFuse does not hold. Neither restarts a PLL. The line listed in PLL B's=0A=
table is a profile error: it is logged at probe, not used, and dropped=0A=
by the next table write.=0A=
=0A=
Notifications. The driver sends again a change notification it could=0A=
not build for a change it made itself (a failed request that moved=0A=
hardware, a read-through that moved a value, the sync-line source). It=0A=
does not retry the notifications the core sends after a successful=0A=
request: dpll_pin_prio_set() and dpll_pin_state_set() discard that=0A=
result for every driver, and a retry in the driver would notify the=0A=
change twice.=0A=
=0A=
Recovery after a failed write. A sequence that fails part-way leaves=0A=
the part in a state the driver records as pending: a priority table=0A=
not latched, a forced holdover to release, a delay to re-time, an NVM=0A=
bank update, an output realignment, open output loops, a receiver to=0A=
power down, a debug window to close, a sync-line page half written.=0A=
The poll retries each until the write succeeds; unbind retries once=0A=
more and warns about what is left. Resume keeps every pending write=0A=
for the poll, since the driver cannot tell whether the part kept its=0A=
power, except a priority table write-back or holdover release whose=0A=
forced holdover was cleared over the suspend.=0A=
=0A=
Changes in v19:=0A=
=0A=
  - Rebased onto net-next db491aea7cb9, which now carries dpllsim;=0A=
    drivers/dpll/Kconfig and drivers/dpll/Makefile take the new lines=0A=
    next to its entries.=0A=
=0A=
  - Patch 1: dpll.rst, struct dpll_pin_ops and the netlink spec say that=0A=
    a driver may leave the phase attributes out; zl3073x and ice still=0A=
    report 0 for an input they do not measure.=0A=
=0A=
  - Patch 3: drop the vddo1[01] alternative, which neither part has; the=0A=
    message gives the reason for 32-bit supported-frequencies-hz cells=0A=
    and for optional supplies.=0A=
=0A=
  - Patch 4: probe refuses a part whose variant ID does not match the=0A=
    part it was bound as, by compatible or by name, and takes that=0A=
    part's output rails; an I2C ID table for parts named by a board=0A=
    file; teardown gives the reset line back before the rails go off, as=0A=
    RSTB has an internal pull-up.=0A=
=0A=
  - Patch 6: the XO pin, always CONNECTED in v18, is registered only=0A=
    where OCXO_SEL keeps it; where OCXO_SEL feeds source 5 from PLLA or=0A=
    PLLD, the pin is named after that PLL and has no frequency; a PLL in=0A=
    free-run reports UNLOCKED whatever its inner loop reads; the=0A=
    priority registers are read once each; the poll re-enables an INTRB=0A=
    line that failed acknowledgements disabled, and an interrupt clears=0A=
    the latches until a pass finds none; resume reports the EEPROM=0A=
    profile and a changed OCXO_SEL; one ops table for all PLLs.=0A=
=0A=
  - Patch 7: the XO pin reads like any input, SELECTABLE while the PLL's=0A=
    table lists source 5, with operstate; a receiver the driver turned=0A=
    off comes back on when a PLL claims its input, in the registers it=0A=
    was turned off in, and a profile force-on is restored; an N-lane pin=0A=
    whose pair resume found differential refuses requests; a latch=0A=
    disarms the pending re-select, and the stall re-select repeats every=0A=
    640 s; a PLL on manual select reports no UNLOCKED from its unused=0A=
    table; probe builds the receiver claims from the tables it read.=0A=
=0A=
  - Patch 8: a failed HO_CTRL read marks the channel stale; a priority=0A=
    set is undone when its source left the table; a priority or state=0A=
    set whose table the part took reports success, and the poll retries=0A=
    a failed holdover release; a PLL on manual select at probe, and the=0A=
    N-lane pin of a differential pair, refuse a priority request with a=0A=
    message.=0A=
=0A=
  - Patch 9: a divider a failed request left in the registers, part or=0A=
    whole, is written back before any bank update, so a failed rate=0A=
    change leaves the output as it was; the output rate is served from a=0A=
    cache, and a rate that cannot be read reports 0 Hz; a rate no whole=0A=
    divider in range gives is refused with a message; the PLL is read=0A=
    under the lock; the flush pulse waits for the small updates; the=0A=
    100 ms settling comes only after a loop-lock command that went=0A=
    through; a listed rate above 250 MHz is not advertised on an LVCMOS=0A=
    output.=0A=
=0A=
  - Patch 10: an output routed to no PLL reads DISCONNECTED and refuses=0A=
    a connect; a Hi-Z pair the mute is not read from stays as found, and=0A=
    a rebind takes an output with every pair forced as a mute, so an=0A=
    unmute drives every pad; one helper for mute and unmute.=0A=
=0A=
  - Patch 11: with a known running rate, the phase adjust range is the=0A=
    longest listed or running period, within s32; a request longer than=0A=
    the running period is refused with -EINVAL and a message; a divider=0A=
    written back keeps the delay held for it; re-time and flush retries=0A=
    wait while the programming state fails; the core reports a failed=0A=
    set with the DPLL id.=0A=
=0A=
  - Patch 12: the drive scan stops at the first enabled output.=0A=
=0A=
  - Patch 13: the INTSYNC source pin is registered on PLLB only and the=0A=
    destination pin on the other PLLs; INTSYNC in PLLB's table is a=0A=
    profile error, logged at probe, not used and dropped by the next=0A=
    table write; the INTSYNC getters read no registers; resume reads the=0A=
    output rates again and notifies a changed one; an output resume=0A=
    could not read is notified once the poll reads it; a failed page-0=0A=
    update keeps the disable's error.=0A=
=0A=
  - The reasons behind points raised again on v18 are in the code=0A=
    comments and the commit messages.=0A=
=0A=
Left for patches on top of this series once it is merged:=0A=
=0A=
  - reporting a loss of lock shorter than one poll period from the=0A=
    notification latches=0A=
  - deriving the VCO rate of a PLL fed from another PLL=0A=
=0A=
Ali Rouhi (2):=0A=
  dt-bindings: vendor-prefixes: add SiTime Corporation=0A=
  dt-bindings: dpll: add SiTime SiT95316 clock generator=0A=
=0A=
Oleg Zadorozhnyi (11):=0A=
  dpll: omit pin phase attributes the driver has no value for=0A=
  dpll: add basic SiTime SiT9531x support=0A=
  dpll: sit9531x: read DPLL types and pin properties from system=0A=
    firmware=0A=
  dpll: sit9531x: register DPLL devices and pins=0A=
  dpll: sit9531x: implement input pin state on a DPLL=0A=
  dpll: sit9531x: add support to get and set priority on input pins=0A=
  dpll: sit9531x: add support to get and set frequency on pins=0A=
  dpll: sit9531x: implement output pin state on a DPLL=0A=
  dpll: sit9531x: add support to adjust output phase=0A=
  dpll: sit9531x: add support to get phase offset on the connected input=0A=
  dpll: sit9531x: model the inter-PLL sync line as a pair of pins=0A=
=0A=
 .../bindings/dpll/sitime,sit95316.yaml        |  229 +=0A=
 .../devicetree/bindings/vendor-prefixes.yaml  |    2 +=0A=
 Documentation/driver-api/dpll.rst             |   12 +-=0A=
 Documentation/netlink/specs/dpll.yaml         |    7 +=0A=
 MAINTAINERS                                   |    7 +=0A=
 drivers/dpll/Kconfig                          |    2 +=0A=
 drivers/dpll/Makefile                         |    1 +=0A=
 drivers/dpll/dpll_netlink.c                   |   14 +-=0A=
 drivers/dpll/sit9531x/Kconfig                 |   17 +=0A=
 drivers/dpll/sit9531x/Makefile                |    4 +=0A=
 drivers/dpll/sit9531x/core.c                  | 6112 +++++++++++++++++=0A=
 drivers/dpll/sit9531x/core.h                  |  540 ++=0A=
 drivers/dpll/sit9531x/dpll.c                  | 1745 +++++=0A=
 drivers/dpll/sit9531x/dpll.h                  |   63 +=0A=
 drivers/dpll/sit9531x/prop.c                  |  445 ++=0A=
 drivers/dpll/sit9531x/prop.h                  |   37 +=0A=
 drivers/dpll/sit9531x/regs.h                  |  370 +=0A=
 include/linux/dpll.h                          |    2 +=0A=
 18 files changed, 9603 insertions(+), 6 deletions(-)=0A=
 create mode 100644 Documentation/devicetree/bindings/dpll/sitime,sit95316.=
yaml=0A=
 create mode 100644 drivers/dpll/sit9531x/Kconfig=0A=
 create mode 100644 drivers/dpll/sit9531x/Makefile=0A=
 create mode 100644 drivers/dpll/sit9531x/core.c=0A=
 create mode 100644 drivers/dpll/sit9531x/core.h=0A=
 create mode 100644 drivers/dpll/sit9531x/dpll.c=0A=
 create mode 100644 drivers/dpll/sit9531x/dpll.h=0A=
 create mode 100644 drivers/dpll/sit9531x/prop.c=0A=
 create mode 100644 drivers/dpll/sit9531x/prop.h=0A=
 create mode 100644 drivers/dpll/sit9531x/regs.h=0A=
=0A=
=0A=
base-commit: db491aea7cb921dce7a66e8442d50840eca041c9=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
