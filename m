Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029328;
	b=NYAxLDU1vOXSI7D293LByGky3t1uiml6xgbdySRSU2bSWppvtGiNHTNKVGmOpqTm9x9O
	 VbldiEIEeuDIVp0wgpvYbTf8Rs9lB0PyKJyrL6fRTzeizLwQSgGk+zLb2rVxWlDy3ZrpN
	 BDwuzYr2c+dVFPUY7M5GEwcIsNoOyQ122Myu5WYvsqz3IAzVixb+f7TUfnPlnTy109VNU
	 giR8VtOs2cgshyD9yvJKOsqe78fV966ozmy96lL8+gRTs327SLevSCDaQgZQhFaf1i5Qc
	 8GLHo0wkKXNd602VFHr6pR9p8c7A91FCQ7hgv+IgKlQmGDVT5d5O5d99EOpLV4BnYAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029328;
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
	bh=3JbYeIW8TfVce81MT5UWAPNGvFYpvjqfD6A3XMsxCs8=;
	b=AgHCrqCJOkeHyYxV2eEdiUm0IMTgOxhR+C8Z2rVMjTmgqQ5zcnpHG56xa/KaFpbURDMn
	 Wl12vryQ8Pfnu3F662y6GApMgLsLs8+9wiJdxnZVwmbaVDds++ft2SWAZfRl9IuZ/mXMX
	 f2MN7loAsGSGW8oQHOq+a4CTsdEQkCS+IF9d5dzCPiiJgV9fgejZwKzoDUgca0wTBenxI
	 w8rTDJSzpYnreudq/JEfDiqTUwcXFDKI/UDTqtcpmKhH8xMuSD/0ZZQz/I/J3LnpZFRS+
	 CxaP3VPcfpDxjnWZ7ek4gHiuITY6uHTIKmJtnHsgBTucFhbAhSSnzUPFMHrU6As9n9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b="f+b/MqZd";
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KgSe3BqV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14A2606A6BD;
	Fri, 11 Dec 2026 22:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14A2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=f+b/MqZd;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=KgSe3BqV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=3JbYeIW8TfVce81MT5UWAPNGvFYpvjqfD6A3XMsxCs8=;
 b=f+b/MqZdDF+V4ka2yDxQhtRTA6Pzs6yUqTxXsht+D1fa/KfQlX3RvEETLmJ2Q99Xkszd9WqGQaDWJj08CbUkt7F0Q+O/KEZlJ2Lbtr27Gd0uoCQT0NV69meIBEchMX0DcO0+2+TdxzVZnpdjgQU4vGLYyhrsIbcjNKBhziqFiZEPgL/pzvZTdHJ4ICZtsz+hFJMcp7atyAQwbUXNnxRXy7kDj0KYEAq/iOKKYyExkm9OfgOEP6qwBCy5qTG+2HpZVWX03GoxaxxyGFSC3QP3th88JG9t1O+wxNrpPu7k5+14y6FcUi3rvtzXsNck8yPXIDep8JoUkkhoNMwRO62FLg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023087.outbound.protection.outlook.com [40.93.196.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 8E8372C0080;
	Fri, 11 Dec 2026 22:48:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tBFfV4Okf2HQJlPfTBw5QNshoh93cM/JNySGvxe1S6h39aIJCPf3ymUNnk6RUezAfI2cWwtZt/sYLtZlLy+AvAQyYilw4djseCNU9oJdbQ4/hGKsXIkH28EeAAIGsBafsTucPe3s3p/XtAQ9kuZXYW0t8+601WZ94nh0grP+ICLonCTi0jYaeS60McVgQdnj2FmeflRXP+ZgC9AWpbnnrMFs9+oAUcbleeSKJVEeshVFD4hRTrLDJVk8aqnX+g00ozNxiD4bNPthFsBGy/iPhdEKeyKgQJoovT6bQUT7gaPYKNKDC6Yt2NDdQO4OLfv/3cLAVA4wb0q4gMiU1+Bc/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3JbYeIW8TfVce81MT5UWAPNGvFYpvjqfD6A3XMsxCs8=;
 b=EvnJIqT8+Bax6QjJaCw6Uyc2qJZJWJ36o+/ka0GuuktBeyRGhg0LF2ctUegKrHDCz2wKbtbx2UpsxGmFt1djLBgs4UN/41jxZOQ3S+UuH1Fd5gdi+8VbfFr4X6mpt8kEiQwCx+SD64lOXRzQrLMvr7ZJU7aIxtq5f7BbA6SW6adnKApt1ECnXrsEV2dqW1Ik2J3QHFgkXrd0WkSLYFYSWH/BIJB1wf+L3kZGuKHE9Pa5ZPDZBwDdUQsUvXExCJiefsrC2XgpPlbpochmHfVJ3/y+pNFSyOka4/Rb2E3YPU1knM1zthqlAuYxUdL9HDg/4sNAqBZF8aVg4hWY8Ux4VA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3JbYeIW8TfVce81MT5UWAPNGvFYpvjqfD6A3XMsxCs8=;
 b=KgSe3BqVzYQIPuZX8zwxlwKFm9lG1xgvhdb//gGqpRgSOK33YtosY5BMc4/pN4dgqd69eRbPLjXxzVU1Dsi5G2H3yNDuYMKZ/miBzlWvrLj9jywGnof25q/aRMBaakOO94EYaw51I2nRgrj+ZyeeuaC3aGXEoJk3MvkqCk4zT9kgkMtkgNGLfqptxbE6i4pYTedSPCXdr/QR3BL0TNyco6+hcvwoA72cqX0fR+mrZNl3judwZcBI5Fjmw7ZD+LSmGoARvmc13cgJoLbQ+t/GEMn8zKIJKkqQg3UJIebe7mwqD0vU3Cpeqqq9ulYBZ2kbiwE1eFKRA0V7fN5ftMSaoA==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:43 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:43 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "jiri@resnulli.us" <jiri@resnulli.us>
CC: "ivecera@redhat.com" <ivecera@redhat.com>, "vadim.fedorenko@linux.dev"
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
Subject: [PATCH net-next v18 02/13] dt-bindings: vendor-prefixes: add SiTime
 Corporation
Thread-Topic: [PATCH net-next v18 02/13] dt-bindings: vendor-prefixes: add
 SiTime Corporation
Thread-Index: AQHdicHFmgrJU7uSlE2cvrYO45bk6Q==
Date: Fri, 11 Dec 2026 22:48:43 +0000
Message-ID: <20261211224841.8862-3-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
In-Reply-To: <20261211224841.8862-1-arouhi@sitime.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 025ab9d1-d06d-4fb7-0781-08df57d8e85c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261022113327099003|261102123227099003|261021121427099003|261026121527099003|10067099003|261009223027099003;
x-microsoft-antispam-message-info:
 NmPzwAtSCYKlxmumiUz61ECx2kS8fdNFLfyuIVKbnRxDDY8qvMX7dCSovf/9W/NjCCd4ivOWfoXZfz+NaVDHK8Fj/v0tqwevGBCK/JF7C6inYHGMa5al5Va74J1Se/WQTBFql+77Tm4FOvjWGR3s/x9Ef3adC4PY9K8N5XG8sxq+yIX0E8wv5OP++bJnOGtJ2asB1OGWzOQr4CXmVFuYnxovWcHUagGKmKQMsAmBsTKTEWzbV/RTGB0xCrxjyv6gN7uuNijO4Lq2C2peh7SPFCUeaFpqvEkbV0spSixcNzFC8njEXwg+mB2vbOkGbwncoazzjkKHVumG+YKF2LMPQ+mZear1BKDjTltyt8RCaUXl81HDRA+vrfS5BKwAhOhYtYYK2vsk0bjapPMeGEFxkusbnyF4NaQZIQgopiz6eZQlpxwVFf5Q/qzxOFd92V5qt+l2XVC50VLpTRW2IHvhsuzUAkcoT0GUozG+ELX37hZRgrbFB45YQeM2Tx61p+RJH9l06jGwXfACSuAVfhNWhKr6j/eI9vEFf4oRQpEvw1uSW4Ma6IpmzlFpPICvGut5ElnatqTcIjH0TGyV8Ak/GKcjVWYlB+nknoFXFw6EyiP4UjlzLEvlkZE/+MRZi/v+I2rsYjWhcwO1KEi8bX5/Oy6bCEmLWGxoiIpauGx3KVnvg1fRQp+YNrcCAG4fmiPeXVcXdP5q/bQ6ciPC15tuMO/Jvgv81rmT2A7Z8BxJ57U=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261022113327099003)(261102123227099003)(261021121427099003)(261026121527099003)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?MjJuWVYrcTFOOXZ6VGNlVDBHQTFqS0NaczhiZTR5K3hFbHpLVHFEUklXWHlz?=
 =?utf-8?B?YkZ1OFd1TjZCRllqZ3VHTm9TSi9IZzdreVVHS29PWnl4cFhxdDNvRHo5YmJs?=
 =?utf-8?B?Y2VGZERqbDZRNG5GQkFvVHRTQjlQU2JZNzVxcHhrZngxWG9KaWhIdzdxcUF1?=
 =?utf-8?B?QTFHd2hCbzJPRTFlaVZJNndVY2JGSGZZUndiMlBaaHZLUVZ5b3V2Y1BIbzJY?=
 =?utf-8?B?a0M2VmF1dUgrWmhqRy81RU4raENabTl5cmRXMGxBRkJXWE82U2JiUHVja3FE?=
 =?utf-8?B?c09tdE1RYmoydjU5K2dsZG1OVzlwOUZtckQvYzM4T01pbllnU3BWNFp4cVNa?=
 =?utf-8?B?aEVzTXlmMXhyUFh0TUVYeDZUV01XTmhtY0xDb1lDQldsTEx2WHpHVEx6cmRO?=
 =?utf-8?B?MTBNZTBwRzVwUVc4RWc0M0tnbFdBdFQzaVJKSHJNaXhMS2trQ1dIb2U2TTRX?=
 =?utf-8?B?MDkrREowM3ZkOGxFRHg5dTJwRHJFWXRZZWFiMjVNQXBWY0c3RGJ6SDNUbGNJ?=
 =?utf-8?B?d09iWjZ6VE16dGFKVEp1UGdMc1J5R0VNbVBXZWtMaXFydFB1M3UyNk1zU1Bn?=
 =?utf-8?B?OW9EVmZTZEQzVE1UTnhPOHc1RUtHTnVseFNlTjFoQlI5bEJkWTR2NmNpaXNu?=
 =?utf-8?B?cXpJczJNZzZ6K2FBSkdFWVpxTERNc0NnK2hMMW1nN29qTm1OZmFVaVhpRitv?=
 =?utf-8?B?UUFpK1BSVkV2VHdKTXFmU3VIUkZlamExOWtscXBSWWp3RzBiazAzQXdpUitX?=
 =?utf-8?B?Zisrc0IzTlkzNzdXRW9QdytGV1VlWml0WWNMNWxrYm1TbDJWWGxFa2NsQWZ0?=
 =?utf-8?B?WSsveGJlVVpMdytCbWNDZjk5Vk55Nk14TVB3MHZydFBUWE1ocERnc1FmeWxZ?=
 =?utf-8?B?WjF4UXNqWUI2Qk9PcGZSdEptUGFjZnpPTjdBSDRlMEJWSG43TWhFblJRbkk1?=
 =?utf-8?B?RDJkMms2d2MvUUdRLzRLREVkUk5PSEoyemVCZ3ZYUWdYY2l5NitkTU5jMFFJ?=
 =?utf-8?B?YjdqOTZIUjIrWmh3MHhyT2hUVUFGcXcybEgvZXczelMyRisveUJnK1VlOWZh?=
 =?utf-8?B?ZkxsMGltRjVKMVVOOG1pUXU1cGxla3dqdURwZEM2dDdOMS8rRlFjcUVrdzk1?=
 =?utf-8?B?eUNveDNHdURJR0FqdGtVMFZsNk52MURsZDVDdXdiVVpxTUVJSTlTSHlsdUJu?=
 =?utf-8?B?OEo4SkNiT1VjQTdRaXYvR09UaEk0Q0k4dnR1cXVOMkZUMkpLaXVZeWc2alNB?=
 =?utf-8?B?WWw3blB5dGVjMVFWNW1NRittNmdqdHZqQy9aRXYxdWxJbzREMEs4OGJNVjR4?=
 =?utf-8?B?bjl6VjFLYU1jaTR4a05ZaVV2UGsyQTZIY3FwWUFWTjJXUFFjT0dXNWkrSi81?=
 =?utf-8?B?UnFONytoRTVXTzdVMkR3V2IzaVBZaHJxSXdaMTFzcm9rRk9pNG1WOWVobkN0?=
 =?utf-8?B?VnpROWk5MXkvaDBLeE9hbXNKbTYycnJTSjRJcWZ0ZlFrOGVaWGhYa1NrYXo0?=
 =?utf-8?B?K1p1NjdZLzJKVDdHUVFUd2ZoUmVCejEyaE5EM3F5M1E2RHZCYU5ha1JJRWZQ?=
 =?utf-8?B?Zk12enpYYUlpZ0JObmQydDBVYzkxeDRmeTNqZ05Ubk4vZHZ2OHBjZ2RCZ3Nw?=
 =?utf-8?B?TGtKdnhxQ2VKMmxVK3A4cDBkZHIzN004M0NxNEJrb052UXRycWNoZ3p2UmY4?=
 =?utf-8?B?WWVVNVRyekQxR0ZHeTVaSEZvdllQU08xTVNQZnAyOFVLb1M0LzFDeFFabytB?=
 =?utf-8?B?cmFnRitpK3hhRzJXRGlxbW1Iays2bXdJYi9mUEhZNG1rcm83L0NzZGE4VlVK?=
 =?utf-8?B?RzUwZ25LQSs2OEtDVUlhd2FiZTVxbmkxOGQzbFYraTd5RFZzZXJUa1Z4UnJ5?=
 =?utf-8?B?U3ljT3pSNE9BZlRzTWFVQVBmSjVBRGthU0F2Kysrdy9BT2pJcWRYOGFkNDFq?=
 =?utf-8?B?WjBpUU4zTGtPOHorYjlUUmtnN0JNTmJPRTZsSmlnQUNpZkd6c05qSU4wcXN3?=
 =?utf-8?B?YUMzVm5TYmw3U0l1b0dtbHUyeTBqSkRFaFVNaDJkb3FwS2ZHMXdtQU1FQ0c5?=
 =?utf-8?B?UWhNTWdGVWVCc2ViZ01tTVM1TDc0S05kZHBBajI4Y1JyOUx0QmtDVXZYQ05Z?=
 =?utf-8?B?MWpmQmRSWFI0SFFFWkp0OUQydWNHcFJXVEg5alVxM0VyRG1VNGZLY3ExQTg2?=
 =?utf-8?B?Ymc4bGFyV1NvR0hXMGRsOGN3d0U4d2lkT2l4Skg3UkI4TDQ0cTdqSXdKYjEx?=
 =?utf-8?B?UDk3M2E5ZjZtZXR2TGwyaGVwb21lMWo1aG1vSkpMMkdKVGJXZU5ZT214QUdN?=
 =?utf-8?Q?Y611j+fQfJpSSicZew?=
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
	IE8upyQtE3Ar07t92id/PAS7gem2Ew44A6EnmyS3sBHQsecqra1ybcoo7ghtS0g9mFTTTo9EI8+olJz1Yeg5DePrpj6K4eHvy+IHvTE4FNFzpWfCZdiN6wVcgbm3Xmx5iVwlIjxFN09itHdcTjDcm3TSUrVEQT/AadRLDGyo5Ut0K63ZmgQgt6TN0GvA9s+JoWaZG0qpr/bhUCNXs9gtu3b08jOaCbJR0/YYe1jnItXgsqjd6/lVcaDvy7l9MJlnigSzy8sykTwnmfpXGZnFK0aR7iKAmCtGiCZWH+MRis/Yqp3ax1wpuAqSeiz2YFdt8iMKhUlkbRfPI0gj05JAlw==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 025ab9d1-d06d-4fb7-0781-08df57d8e85c
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:43.2503
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: cFp4ag/nlc0hrfRds60jQ15fW8qlBISo0uwWQhYl7dvWKpHyuhepLx5jJK0LCwQcxNn0MZV2X+85uyeNue+0Lg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029326-GkQji8gLzUj8
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029326;GkQji8gLzUj8;<arouhi@sitime.com>;ba04557de9d2da8490f5f1e6de07b967
X-PPE-TRUSTED: V=1;DIR=OUT;

QWRkIHZlbmRvciBwcmVmaXggZm9yIFNpVGltZSBDb3Jwb3JhdGlvbiwgbWFudWZhY3R1cmVyIG9m
CnByb2dyYW1tYWJsZSBjbG9jayBnZW5lcmF0b3JzIGFuZCBNRU1TIG9zY2lsbGF0b3JzLgoKU2ln
bmVkLW9mZi1ieTogQWxpIFJvdWhpIDxhcm91aGlAc2l0aW1lLmNvbT4KQWNrZWQtYnk6IENvbm9y
IERvb2xleSA8Y29ub3IuZG9vbGV5QG1pY3JvY2hpcC5jb20+Ci0tLQogRG9jdW1lbnRhdGlvbi9k
ZXZpY2V0cmVlL2JpbmRpbmdzL3ZlbmRvci1wcmVmaXhlcy55YW1sIHwgMiArKwogMSBmaWxlIGNo
YW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy92ZW5kb3ItcHJlZml4ZXMueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNl
dHJlZS9iaW5kaW5ncy92ZW5kb3ItcHJlZml4ZXMueWFtbAppbmRleCA1NDcxYTA2ZjkzZjEuLmIw
ZjI2YWI4MDBiZSAxMDA2NDQKLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3ZlbmRvci1wcmVmaXhlcy55YW1sCisrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5k
aW5ncy92ZW5kb3ItcHJlZml4ZXMueWFtbApAQCAtMTU4MSw2ICsxNTgxLDggQEAgcGF0dGVyblBy
b3BlcnRpZXM6CiAgICAgZGVzY3JpcHRpb246IFNpUkYgVGVjaG5vbG9neSwgSW5jLgogICAiXnNp
cywuKiI6CiAgICAgZGVzY3JpcHRpb246IFNpbGljb24gSW50ZWdyYXRlZCBTeXN0ZW1zIENvcnAu
CisgICJec2l0aW1lLC4qIjoKKyAgICBkZXNjcmlwdGlvbjogU2lUaW1lIENvcnBvcmF0aW9uCiAg
ICJec2l0cm9uaXgsLioiOgogICAgIGRlc2NyaXB0aW9uOiBTaXRyb25peCBUZWNobm9sb2d5IENv
cnBvcmF0aW9uCiAgICJec2tvdiwuKiI6Ci0tIAoyLjM5LjIgKEFwcGxlIEdpdC0xNDMpCgo=
