Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029313;
	b=ssX/csGSLHGUjTylHC+58qv9YrSp1jZF8JXDw40xg9NbpxLCdEg9pQWm3Y3H4H65lYum
	 jYe3yIJz7eiWSrpFSmZE46Aq7uIfMx0s8aiDmbF8Mzww8HYpDY2FM4bSsffzFyYwbDVVY
	 ZWvMo9Du23QLZa3bGTODB76QkFzNdsNqw3oOt0j6AcPzd1si9iCWZF4KciHmmJDFp49qD
	 YhznJEntY0J0N9p5902caUjHL2aEjq9Ve34kpRa3zqmUE5YUZpomr7WNI+kQ8Bou5HObC
	 BRX2uFi7ohLEcatKzuoDAs2FuG6NmV0vFRuTP/auljzQ3O4WdCeU4ouMQXg4U5aEy0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029313;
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
	bh=1AJNZZRJhg888WS2pAQ0/esWVsp04Bom1q0QK9B+2aE=;
	b=4QxE1akKNGU4JEsVf//19r+NQCWJRiOEJjA6xVIGY14c0hqF0QNVqzlmwVs+otmtIKgn
	 mrW+OTqgUi06oB3VSOXL1hMZQ5pZ1xrFrQQKvr9HC+e8/lH8GADVGl35qWr2u9sGSTnSq
	 S2ypDe6pyzIautgXw5Gaj0kfxFBxnYAOFgBsudNm9Bj2L53lypQR5VrC4b6bOHRffGYHc
	 AzKG05y4DfhcMcO44FEphT7wXOACv53qAbsdbqcBee9vo+jIjYseWKu0j4ZjQQihjGjHH
	 oUl8EBXxQbiBDGk0h4B91CD/18JPsSVsX1Yi2JHFkgSWXHIFecdM0QSXAsyX9NPgnGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=L6wxF6VY;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=pZo9Hwyt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE5B606A31D;
	Fri, 11 Dec 2026 22:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=L6wxF6VY;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=pZo9Hwyt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=1AJNZZRJhg888WS2pAQ0/esWVsp04Bom1q0QK9B+2aE=;
 b=L6wxF6VY4lghZLxhIR7Do6N6TzgUBydYLBy9fcMQVAuZ9rBJWkZ+/dNLF+elU2WTo8v3e1RIjIby5lCnURN9hmBK+Y73JkcLyI6cfIr9FLbGis5hZaRphflcaDG1LIdbeNdi+d/bian4lesrbs1gy5ywDL56B2Cam/hrCJIdKFyJEKbvr/MUnp3w5cmpSsWj1dyVcrqBN/3DmLZqDRDrPsgLBOaHQmflJe0rt5wB7iDlUopasH/dbGINSFXtWZ2g5fmY2wFSBfK8XimjpNg3zg0hYuJP81Bd2fpwSRf5nFui+4KaC43YjfAWdOa4o8BBghtWyZaOoGv2dHA3tSgeaw==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020126.outbound.protection.outlook.com [40.93.198.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id B4DFBC0006A;
	Fri, 11 Dec 2026 22:48:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GnpCpZZD8X4BLMMZjZta0jMqJevtmo/OP4mW149XmJfSWlTIZ7LZMZLm/mN9raDXX9ttUNS74ojeJUt4DeKBnsM3ZakFWD2z/BPOcPiQ6fta9LOHNqsks/ZUKhxEduEroDg92+lPyFa9qGbluVg+wHVYRKj6+eNJQeUYWphmANbVPVyUuCH2Ow8dOA22s+EESFDPGQELJdChHLKgA51V5UiBMCdPpPhVKV5u4rxCUSkpj8XCHm2p5EM822T2s67PJB50oCamqu2FvLn3RsdoZ68u80LYdjbKqUoa0ydTMErrkXicfoQp8+5mnqohRfX4jmeNFe54M0n/WY8yCbTzGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1AJNZZRJhg888WS2pAQ0/esWVsp04Bom1q0QK9B+2aE=;
 b=RsYvkmLg6e2vwclPdssUW6+prlpi876+SSiSQ0H9D5u4n1JfPMSDsPvc6ea1bcQSjYM/IMKfbV6JaAaTzpZLHE/SKjLZpXp8IRJbptz5gwVQ9ky+gb+dFifPf4sa/zGjuCfH3v9M6wFlsZAjaLHQy5oKK6w/vJ0/K/Riyqh7ayQSs45GkxT6sZkQBf6ZTtIpkflruRCgYYXZ0lWcWR5zKp87q9MiuzvGVPVN9Po5bnLyfFr23Va//s/lXiqysAxaph27FuXXWJ00422UHjLqLDRFDHxuDvnUgsl+Qn63tuqufYHbmfqtFBKc7QjK5UtToJonZhf0nxM2QirObQWqdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1AJNZZRJhg888WS2pAQ0/esWVsp04Bom1q0QK9B+2aE=;
 b=pZo9Hwytoj9H5gXFex18FFRaDRChbnGhu+6bACyYthpnfh8pUE335SsA3vCpu8O9DXPbMIWs14YIUzknxka0Pt3Ba9lvPMXykCFbE3+DJ02OtJpDNXmS5v347OxExPdbDlAU2aiJ/X9X0RtvpYFQDA1yfO4AtrI+HQK1UFvxozL6U/Vr/9hvVEyCUOh1ohBBJwy+HHYNX+T3AK2Oiab64/MuciRqYLtW7Tl/aVcYhm5stnKAW+crbdYk8DJ6sXf98FFog+/zacwVSIfBHE764ehFD/4UtENWgueD0yLGErWETuCKcCxnbO27hGPINOb1a4VGgi37sTiDXjmegLpeQg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:28 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:27 +0000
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
Subject: Re: [PATCH net-next v17 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
Thread-Topic: [PATCH net-next v17 05/13] dpll: sit9531x: read DPLL types and
 pin properties from system firmware
Thread-Index: AQHdge738kFgiDv6g0qc/letjeAcmbdKeYiAgA4GBoA=
Date: Fri, 11 Dec 2026 22:48:27 +0000
Message-ID: <20261211224825.7538-3-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-6-arouhi@sitime.com>
 <179625834542.3146.8144227807378729978@kernel.org>
In-Reply-To: <179625834542.3146.8144227807378729978@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 92a821b5-4dae-40fb-1b72-08df57d8df3d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|5023799004|10067099003|261009223027099003;
x-microsoft-antispam-message-info:
 2bB6sxtj13TRJyznP2S0lAMc5fTKQwGLgPaQnPb8iCc8n6fCpf0Fx5YS2UefnKHho5WvONWXVkUELO2RPG+WiwqIWKl22yF8whx9yBE8H08behp2AGZ/KDVvL197JBEobcGtGxsFpBMLvyayi9aMva2pM2VeQybflBhr+9dr+xPy6uQSgSKlmZJKD9+q7QMPUIbKP0zcGeBb3u+WLIGkIZYYoozgFB0QOua55ODVQMLxBCa/08dG7tZ4q0xd874DHXsVkTBPnEKML+BKitYXlJFXz+djcpcWLZIaMAp+UhXVwkXgLEwQq83KbuXEp/OBmUjZXUXOgBA0n/JRWstrEvKNjS2S1CXvg9K0T49dP3IqFRs3BM2Tb2XBU9eOhy4ismGaexMcbjv2Ctqv8mtrDkrOMXFyy9t5ezE8itMLmLgfOBn16XkqUTangLkavKFHwHgeYVXq2yBMz+UbC1RhuTam9ERGvFYA3EgiRA0f5UjBYkt5eOFr0w6rGrBpZSiwAsGgOWtPfIO14/Cy3eyOzYFQQAA8IVF2F2izHegVTC+pKVbZna7RIhWDEq02DQOG9uwojYlpdNAsBNHmpGnFFE+dizOx+FozoGxaKzGp/stW9cGjke5SmeBXLuNBkmaRmf7wD8QSAIojUPmaKsjwow/lCV201oLwPsRFECiv4dlHjCrNIUvI2n9/+wwS+E6Qo1yly1s5RHGMj6VvXt35Nd5EW/L8hNtxo95pzue9hlE=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(5023799004)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?N1VQblQ1MWlMYzRyNUUxYUFlWG9uR2lOQU9jdVpLM3hWaEN1UHlJNEhTcHBX?=
 =?utf-8?B?bU9aVnBxcDdpUWFmdHpsR1B0RllIUy8vM0k5UmM0dkdlZ2kxaFdYRmVJM1pJ?=
 =?utf-8?B?TzYrL25GcWZ4eFpNdCtZd1Z0MHhYbkdyWkx6SWNxRllNRktNM25pQ00zRnpQ?=
 =?utf-8?B?dXVtOVptS0xWcHNMdEJ3MlZmd1Babkt6NXVLZEUzQkM4c3RPM1V2OFFRMGkz?=
 =?utf-8?B?Vy9sdk9iS1VFajcxMEN1SzZrSXVQaU90NG8rTWRLd2oza1Fad0FyRkZqYkpS?=
 =?utf-8?B?Nkg1emJ1WEY1OCtSWng4UzlKSkFWQjZBMEEvMFB1d0NzNkhLaS8vL2JXTCta?=
 =?utf-8?B?VGc5dGQ0NG5sQ3hlVHB3OGhqZTRuNXNNL2ZUOGk2bXk2bnU5YS9ZemM0SEhx?=
 =?utf-8?B?eXRaZkhkU3ZkblkyMHU1TWJyQ0JWMXNvZzgxMjFqQjd5Z09RVmtGS3ZRbGFT?=
 =?utf-8?B?MWRGcmEzaGNxS2s3Y3c5RVhLS0VVMHNQN3cxcTJKdlJ5NXpDa29pTGNmSWdT?=
 =?utf-8?B?RFFmYXVsb3lqc3kzQ0tBWWwzWllMdWFhZjZRUVE5YlpSemVBMjlwVjVObzAx?=
 =?utf-8?B?azFnL3Jjam1hZzE5Wmowd1htZEV2T1RhcEFldWVWK2tKVUV3ZDByV2NoTTZk?=
 =?utf-8?B?SFZkNTM3ZzR3Z2J5eVY2bmpWUExKQzRweHdQSTdycisvSFJWZnNYOVkyUStK?=
 =?utf-8?B?NzRmR1ZJODR2Y2ZqYi9LbVhBUC9UNmNqVmhIWU1Uam50THdPR3p6b2oyMlc0?=
 =?utf-8?B?SFluT3R1a2p2S3dDUXFHeXczcGNKZ09zb1ptb25lQk4wcThZc1orbUNBcm02?=
 =?utf-8?B?dVpTWVpNYWt5TnZwMUVvNXIwNHAxTVlORmMrd250UUd6K3ZUd29Ca2FSTnRK?=
 =?utf-8?B?d2E2TTJLa3Y2WVZoNXRMWjhqMDV2YWFUL3JUUGRqNjB2K3c5UFFoTzlOY2pC?=
 =?utf-8?B?RXBveFQ2amJybTJoOXNkRnNDRGtvNCtiYWVqRXBvaHNMUXFWYlVXL0FJcjBH?=
 =?utf-8?B?eFJQdHNWN0dJWHNlUDEreVM0YmdQbWdOd0ExTXRndHZ3S2ZSNjZGdGRnbnFU?=
 =?utf-8?B?UytJcjdMcTM3akFhb09XNUxDOW85clpPZU5lUGJYVDE0TnJONGR1L2RuQnN2?=
 =?utf-8?B?WWZjVGIrM2phQ2FRUmJKc1VTQkRsYnA3L2hJSkJkdkJRVTFEMVNNbVNWbTlX?=
 =?utf-8?B?UVR3QXlRTXNtaUpicXZDUzg2cC8xQllWRThBTFhLMEp6QU13amFlK0hCb2lt?=
 =?utf-8?B?SFBrQkZnZkdhc1pxQkx1cGUzejk3Rk1DblBvcHpsYlRQUTFPTFVyVWh1TkI1?=
 =?utf-8?B?Tm1zQzYrVVh2OXpkaGVEYmd2MGZldGxtVmc2VkliRytVY0Y3RTdiVEpqNWU3?=
 =?utf-8?B?MEs0aFNUcE1SemVtR1VuMHdOYzZHS045NlBwNExZY2NOSUM5Qlgrb3pMZDNj?=
 =?utf-8?B?U3laVEtwcWljSU1ySHd6NFYzYkZIZUl1bWkrdjdWeWxuMGxHUjlFeDVneFhy?=
 =?utf-8?B?VEtjWkwxQ0dSN0NOZXlQYXVIMVpwWjN2RlJVaEJLWWdDcjdYRWcxSUp3SFl5?=
 =?utf-8?B?djVIQVk2SHdxc3JtZ205Y0pFMVNTNTlYbzAySHg0d2Nod0tqZXNFcm5hZ1do?=
 =?utf-8?B?eXFiajlTV3dZREp0NEhmZ2oxejNxMkRxWFdjQ3BkbXNYZFMrZlhUTDQrY09H?=
 =?utf-8?B?YnRtM3EvOE1OZU1OWDBoOTd6SUxrNTVmTXJEKzNTTUhHb3R3a0h0WEQvVWxi?=
 =?utf-8?B?NE9OZGZzNE1PanJIdUhoblhOTnp1d1ZYNmFUWm52UkFjbkpaS2lxTHlkTndq?=
 =?utf-8?B?WWgyZXd0dDVLNEw1M3F3U1FXSzJ5T2gvK0dnQmV0NHlLNDFxWlBFd3A1ak50?=
 =?utf-8?B?TjVSVGVJaFBCcUxXSWtyZXd4Q2M3TmNjRGU3L2ZlaUVmVTMyTHkrMHpnU2Q5?=
 =?utf-8?B?RlFDc0p4TWJXdS9QekJPbkFZN3R0dlNpWmMzZjNmaG9mdzU3VThKUm95TGND?=
 =?utf-8?B?ejZOYXBFYTV2K0NBbkhCTmFoY1ZwUTc3RndsSHNBUFRuMUVKSDFnclFKSkY4?=
 =?utf-8?B?dXJWbmZrbHR2K04ydTJsL0tSdHJXaVpLWFEwbTkyMWRYMmdvVEJ6TUR6NWhn?=
 =?utf-8?B?czJkQm9xTklEc21hRTQ5VEJnRC8zREJoR1ZBZnA5cHcxWFRRaEVNTnZ1RHlR?=
 =?utf-8?B?YmN4Vmo1REwzUUZlUGxRTGZHdUJUenAyTnh2THg0WFU1ZGJKZ1ROVmx4Vkdq?=
 =?utf-8?B?WGZVaHRnVVJTNncvcE5WKzBqMVZ5djJwV1ZpdlN0Mlk5RUZhUkZNT0swQTRJ?=
 =?utf-8?Q?dp+W8rxHexAfCOc3+F?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
	PKRmePzWuVPfClckB3XYDXw0Y1kbbEnyTE/VYIeGEhiHburN821binJlkclpoc4fW+OU+60fVQ2vh6cw4IuO0xrmPJV4WH9acLGcNbZbvs5nZdcXXAUGkPabRf+bk4qhab65Hg+TqMCWHfatzNL+H+YV2ew0+LzinoKCzmIpYBt98yz3JymnSHDT9WozWeVavk64eeO+TQ6H8omV2ixcSx5Ht+mbuqtse6OnZ/VTVFx3Ns013rcBaT8WrTF18blhpuSx2ezjJvD7F+h9PMYzJmKMp3/bw8++v7iLpHknJ+mTJxcNd8uuZkxOMK/mGL0tq2wjuYu9D9IfYtBwPOsIRA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 92a821b5-4dae-40fb-1b72-08df57d8df3d
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:27.8592
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oov79BO5+EMcXH+o/V64T5QjsOtCPnzpR0eqRrGj83jq7mRXmEc6+rH8cfvZE8G8m/aGZfoLUc1/t7aW/aPoMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029311-ywMr_StM3ykE
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029311;ywMr_StM3ykE;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOTowNSArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwkJCSBzaXplb2YocHJvcHMtPnBhY2thZ2VfbGFiZWwpLCAi
SU4ldSIsIHBhaXIpOwo+ID4gKwllbHNlCj4gPiArCQlzbnByaW50Zihwcm9wcy0+cGFja2FnZV9s
YWJlbCwKPiA+ICsJCQkgc2l6ZW9mKHByb3BzLT5wYWNrYWdlX2xhYmVsKSwgIklOJXUlYyIsIHBh
aXIsCj4gPiArCQkJIHNpdDk1MzF4X2lucHV0X2lzX24oaWQpID8gJ04nIDogJ1AnKTsKPiA+ICt9
Cj4KPiBbU2V2ZXJpdHk6IExvd10KPiBBdCB0aGlzIGNvbW1pdCwgZG9lcyBhbnl0aGluZyB3cml0
ZSBzaXRkZXYtPnJlZltdLnNpZ19tb2RlPwo+Cj4gVGhlIGZpZWxkIGlzIGFkZGVkIHRvIHN0cnVj
dCBzaXQ5NTMxeF9yZWYgaW4gY29yZS5oLCBhbmQKPiBzaXQ5NTMxeF9pbnB1dF9waW5fbGFiZWwo
KSBpcyBpdHMgb25seSByZWFkZXIuIE5vdGhpbmcgaW4gdGhpcyBwYXRjaAo+IHNldHMgaXQsIHNv
IGV2ZXJ5IHBhaXIgd291bGQgcmVhZCBhcyBTSVQ5NTMxWF9NT0RFX1NFICgwKS4gRWFjaCBwaW4K
PiB3b3VsZCB0aGVuIGdldCB0aGUgSU48bj5QL0lOPG4+TiBsYWJlbCwgZXZlbiBmb3IgYSBkaWZm
ZXJlbnRpYWwgcGFpci4KPgo+IFRoaXMgZG9lc24ndCBsb29rIG9ic2VydmFibGUgaW4gcHJhY3Rp
Y2UuIE5vIGNhbGxlciBvZgo+IHNpdDk1MzF4X3Bpbl9wcm9wc19nZXQoKSBleGlzdHMgeWV0LiBU
aGUgbGF0ZXIgcGF0Y2ggImRwbGw6IHNpdDk1MzF4Ogo+IHJlZ2lzdGVyIERQTEwgZGV2aWNlcyBh
bmQgcGlucyIgYWRkcyB0aGUgZmlyc3QgY2FsbGVyLiBJdCBhbHNvIGFkZHMKPiBzaXQ5NTMxeF9p
bnB1dF9tb2RlX2ZldGNoKCksIHdoaWNoIHNldHMgYm90aCBsYW5lcyBvZiBlYWNoIHBhaXI6Cj4K
PiAgICAgc2l0ZGV2LT5yZWZbcGFpciAqIDJdLnNpZ19tb2RlID0gc2lnX21vZGU7Cj4gICAgIHNp
dGRldi0+cmVmW3BhaXIgKiAyICsgMV0uc2lnX21vZGUgPSBzaWdfbW9kZTsKPgo+IFRoYXQgcGF0
Y2ggYWxzbyBza2lwcyB0aGUgTiBsYW5lIG9mIGEgZGlmZmVyZW50aWFsIHBhaXIgaW4KPiBzaXQ5
NTMxeF9pbnB1dF9waW5faXNfcmVnaXN0cmFibGUoKS4KPgo+IFdvdWxkIGl0IGJlIGNsZWFyZXIg
dG8gYWRkIHNpZ19tb2RlIGluIHRoZSBzYW1lIHBhdGNoIGFzIHRoZSBjb2RlIHRoYXQKPiBmaWxs
cyBpdCBpbj8gT3IgY291bGQgdGhlIGtlcm5lbC1kb2MgaGVyZSBzYXkgd2hlcmUgdGhlIHZhbHVl
IGNvbWVzIGZyb20KPiAoQ0xLSU54X0lOUFVUX01PREUpLCBhcyBpdCBkb2VzIGF0IHRoZSBlbmQg
b2YgdGhlIHNlcmllcz8KCkF0IHRoaXMgY29tbWl0IG5vIGNvZGUgd3JpdGVzIGl0IG9yIHJlYWRz
IGl0OiBzaXQ5NTMxeF9waW5fcHJvcHNfZ2V0KCksCndoaWNoIHJlYWRzIGl0LCBnZXRzIGl0cyBm
aXJzdCBjYWxsZXIgaW4gcGF0Y2ggMDYsIHRoZSBzYW1lIHBhdGNoIHRoYXQKYWRkcyB0aGUgd3Jp
dGVyLiB2MTggZG9jdW1lbnRzIEBzaWdfbW9kZSBhcyB0aGUgc2lnbmFsIG1vZGUgb2YgdGhlIGlu
cHV0CnBhaXIuCg==
