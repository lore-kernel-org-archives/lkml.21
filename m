Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029320;
	b=WX8QA267u1NvDQuv4JtvEi2VSujn1On2Xu3LykR32Q/LjEiWWGFfHeHHQW8Z1IPo1HE7
	 JbgwTDsW06R9fJFuNy+rRcVTVhKhNixJraxbSvc6d5qrqNHTHr2GI1BZS55Ccg2UGf7O3
	 arRUSxYzE4Uko4BGvdVHP5+rgaQEopucz1MfTGeJbqBA+Xn2zYR6W0n8DwxeU9DFbeELq
	 kX1bd2wBK+WuimnpsftffWwfqik0nQXcRP3nyICKprray71tT4fJ0nm22I4seKWD6UJEy
	 lCbMwj09PfHJXC3p4/Yp/6x5jor4b72Kp46Za3VvX4n++fHXIWqT3G4ijkWeg5SFJ1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029320;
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
	bh=TsgbHEkEef/8EacKMqmzb43E8b31XPkKnoVNrYkXmm4=;
	b=h1G+yr9QgOGjSRbAW5xmY2XAwi3UatBLPkh5bPAVY8UEOtDTbt0/q3Mc5bBJ+J0NkHcO
	 R+UAIgkXFuae2+Hsvy7LMI+HGq6vipxkO9UUhg1y4NDtA0xJa1v33wLORM+zAseI/YEu2
	 boyiY/lck5f5k6Zoq+uNDT2k65OHMc4zHPtCuS5sIV0TC3cJ0xXDQpOUr/fmgjmQoXLTP
	 lDJ+NnZDC4EhhEofVmhBLOKLNydA9PWo6E4w1LT74fmmz+QcDU+P+9ibDevahVTd4m7K/
	 tGhlQT2EqM+YLoZAhJs61RmVuSweuw3JCpogbO9jLpEDaWETBKPXBtlggDxs9zGcUSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=g13kGsGh;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=IDFCmNj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C960A382D;
	Fri, 11 Dec 2026 22:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8C960A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=g13kGsGh;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=IDFCmNj8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=TsgbHEkEef/8EacKMqmzb43E8b31XPkKnoVNrYkXmm4=;
 b=g13kGsGh7N0O0HvVnReuGTcb7LLnggXOIz4ArgHG8/kk+PXpOWuTreBiys6r9X8w9Tu6Jhr5itCWz+/Ww+xUy8LIZYBHvasqFvalMkUUVpDWPN/21XuXxWDKHOQp5Kc2gMZ5JP1CwW4om9wAFQL1btrXRS7cIDLRRCpIthpDQjlMs6/emaIVCC8fVSwwyOqL/lvBEGgfywzk804bJw1KeWsID4h/etrWvobcQs6VSCMmNq5sF57v7OHSMFG8y9y/WI5rFs1RY7T3jJDpBrJzlVyzJT1AiGXs7atrs2NsJZr5tU0AtiG3AhzG2LaL3KBY/TLUiOBU7znqkCuZRtZx1Q==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020126.outbound.protection.outlook.com [40.93.198.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 175BBC00083;
	Fri, 11 Dec 2026 22:48:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sBVbHqDpOnW99p43+YbCBvkheyJp4k66awZ1Axn55aYMPWOZO/paTlkpHD/QPoNXnm8HkKi5OjuRksfB6n6yZHoxH1p1iULxi6w2JO8oWhwDZLgsj89ZjfSXHFvU/lDTJfIYGS+/Son7ewitJFle6Ww7YqphFURJJKJMJAzMAPQENgo/bK0Gehyw1CCQ3jluJbqxsPDftFWbvn3LEJ6xb8Uibn4B+s4nzghiIiamvLpLOad3FmORe48m2K5VK8ibrsFKGAdam2XwnHx7DTBXDp3/hOIKVWjjn0DmAugzcdeCVvoqRiEFSuG1h4ays3CPekX4fTwPVXQABsfaiYNtVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TsgbHEkEef/8EacKMqmzb43E8b31XPkKnoVNrYkXmm4=;
 b=jnBPhmy5sKSXnua2L2HFy4xIxSm0iB+ajBevZdcPYd+sl938U+TT3eiNR07T+ID3vEUvNt6jFP3oleh91WWokhZGDeKpTGnaWeB9XI6ewElEBoAf7HtvilLDGE/4cf0cQTNB7cWnp8S3sbOkJZYMLCQpMOnFp8VmIPBxiS0SVDPyg1EtGiiBGe+UES5PjY48t8ucJ2Kk2U8gT4g8Fzeqca87l/hO0ndGLQy/+E/V1jbWR/yVx1hx4vQ4aCl3ahxVTJ8Kk+CO8RSkS+ykjl7tj4cBNqpVFN9jjYCerCBQZwVgzOEH/AQ/WWzLNC5vVW6Yj38mHE+AFwoJfAfrLwSsHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TsgbHEkEef/8EacKMqmzb43E8b31XPkKnoVNrYkXmm4=;
 b=IDFCmNj89y1PK1ctp/Jxm4SZmmGt2ehHiAEnmvqhaIR1ZYzr3Kyy6PGxyPW0MrHt5THlAvlTxsEny8wNQKy2O9E2jxIlO4BheS953BRbg92wYiF/FfSuepjguF1QjGs0Rvg9Q90/oIDsj3pEqc4O6QfVW/r1/9psJgnJomhq5r3/J2xveBcw0n3CNx+xXiXM1zfhO57Ux7Hmgc7oTWvpDSsBTVqJc7iXEEVHt0L2zLPFRX/LdQmrGAEnox5xhoJ0UieqAfICeXdVcOLSxjMjYHr+WQboHZbzobTxr03wg3/Lq2mBd1UDgbBQ2d2bBxPMjRamH9S8LLoAmdxtJVHxQQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:29 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:29 +0000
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
Subject: Re: [PATCH net-next v17 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
Thread-Topic: [PATCH net-next v17 09/13] dpll: sit9531x: add support to get
 and set frequency on pins
Thread-Index: AQHdge759IzC1Wa120auCqTO1Xab9bdKeZAAgA4GA4A=
Date: Fri, 11 Dec 2026 22:48:29 +0000
Message-ID: <20261211224825.7538-7-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-10-arouhi@sitime.com>
 <179625835286.3146.13064702356278777587@kernel.org>
In-Reply-To: <179625835286.3146.13064702356278777587@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: e96ba5ca-8fbb-4ed4-239a-08df57d8e053
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261009221227099003|261009223327099003|261009220027099003|4143699003|5023799004|10067099003|6133799003|261009223027099003|261009221727099003|3023799007;
x-microsoft-antispam-message-info:
 Oo0rG0sWWjlq3+ZMcb7+5Bf7gE6aWyItLDZ0A3qp7YsedAitRazFqgIVWK5JcAt7bvig1kK8qDBNCbf7oB64C2nDcvRQkWB6h5l+HGyJcV8vPKistq2dxVGGeT58yWG0jNQQBdhB/zuF4WagCtfWqp5AQ3F3n4Yhmon3tOrlzr2W5VhhE8dmIKt1EFC9HweZaB1AwCu5lIupBwl+ir5p80eRKl63VkbeKK7ev0h58ANOSLuWdXt2zkB2BXckaTC7zUqjSBceaE2X6+E90L6mP/iRQyKl+wVchnViBnV9ps9/6DgwBr20Sb7fa9cBu43J5cUJ0uJobaIQ3fvqHxvcURICSbZhqI6SC+xujjZQKn2pky+izmH28VrmEuDr3O2PrY13GHYtL6R9sJKtcyYmmAF+mCeDciKGxaIIoKGNlPbH8C/Dm2TKXwsxRj/nGZ818ZGTl1yBxxMjRWvc7zcBJh3ULlI3H8DjNO2GGpSWRn2FnQic1p5pGfKu7zRoWy0X8YqTc2f1sdDCT7SwfyZeu7TAlIujOOIBfkTudNwqjjYL4Mgx8SfSSAz51nv71tra2nBVzjqg3CqzRc+Khpqceo2C+ePmoOQ45uVwENFhpwyFEdsM8MBAa9gbOGw6vzj/syxkNWZOxPxAUhgidcADSAlT5WH7IVfPCrio5muknTSoWIofjtO/jLZrEW5zhcwmptydYCfJt/I8LBYCODyUW8IQhBfzNKc0o4gcRqwUcVM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261009221227099003)(261009223327099003)(261009220027099003)(4143699003)(5023799004)(10067099003)(6133799003)(261009223027099003)(261009221727099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?dTgrTi9qOVFYY0lnMmd6UWZ3d2VOZ0Q2aWRBUnFHYk95NkxoR3M1R083cHlm?=
 =?utf-8?B?bzdNOEl2OHNIMHRHN3E1RGFLb2VCWFRvdy9QenlvQVp0cGU1WXhOaWlBK0hp?=
 =?utf-8?B?M3pCaTdSRHNLQmhTc3paZGhFOGtoTStYOVdKd3hYZVdaM2dqbUZMaXQ2Rjk3?=
 =?utf-8?B?NmxXT05MWmx4RGJ0SHgwREFjSXhYd1NCLzd1c3kwbm9mcmphb3I2MEdtZ2FY?=
 =?utf-8?B?K2VWWk1HQUpjTU9YOFFUOElZM01hVTcwNXowRVE0UURUQWZqZTRUN2pIY1lS?=
 =?utf-8?B?ZlRPb1JrNTVxZDVJRUR4QXZJVjVsaC9TZXMwbUloekt0T3J2MlJsR1NtZ3My?=
 =?utf-8?B?Ui9hcUVLV2Nid2d6MjgyV2xibWlKVDBKMVNMV3hqM05od2lEYkFzMU1UT2dp?=
 =?utf-8?B?a09YTjlad0YzemcxQVNwVTh1RjVleFpBajhETHFUWlhnQVpOT2RmNmlyT0ZL?=
 =?utf-8?B?UE8ydXIvMlNSeHNxVWNwSG9qWXduV2FKSzZLUE96YUNMSEhkU082RHRpZzJ4?=
 =?utf-8?B?NHJSVHJGWTBpcXJVcmZycnpTaGhjUytoVG5ITXkrNUs1TUJUcjYwcFdYUnhW?=
 =?utf-8?B?YnJ3UE96dDhlVGEzWW9VeCtBTTR5Sy9iL0Y1NTVLU2MvbkpSWlkzZ1FqYmxr?=
 =?utf-8?B?dlFEL2g2VGhKTzZnSFN5Wjk4ZVNxbFFzbkV3RW9EdDBwUTBadVduQ0pBcGlx?=
 =?utf-8?B?TDh2U1lPdmhqNzBQTi9FdFVDaHBuNEJyTC9LcmprS0ZQR1BNVUNwckRaUm9N?=
 =?utf-8?B?U0JWQXBtU21NL1dINHdMMG00S1grbzhwRWYyb1hQRVJDWjNTOXJZUndnanIv?=
 =?utf-8?B?aUlTMG1GajN2WjFycGZtYkpMZmRwRkdveGhGZStjaUludCtsTzRYL0V3UFJz?=
 =?utf-8?B?b093bTlSSUIvdmYvZTNnaTlrcnpQcTdybnRBUmx2OGQ3ckNOWjJweWFRYzN1?=
 =?utf-8?B?bGp6VHhkN1lXbnVudTNraEx0NU96ekdhelEzMWpGMnFLcXVIaEt1ZVpsc3BN?=
 =?utf-8?B?R0R6S2dNUDM3OXdRU0N5bXlrUHhuamZmQlVmeThHSlhpM0lLanl1bktTb1ZG?=
 =?utf-8?B?UUVqY2dnN3plWGl1OU5PNlk4SEdXdGlxRzVmUXl2b1JybzlCM3Z4VlNzMnZa?=
 =?utf-8?B?dCt1Tk1YRC84Q0VqcXRHY01mODZ1RktvK0VkMkNlakNnemxEZFFHUVAxUTZJ?=
 =?utf-8?B?d285UzBqODZBRkVHcGlXT1Y3dzhIZHFacENxQjBkaTlZRnpYalRGR3Jaangr?=
 =?utf-8?B?dDBUSkZ3QzJrcTZKa2RXNGtrN3VYcGdKT1J0eE9TSmMrU3JLWVg4S2VKK01n?=
 =?utf-8?B?UU5CbmFndGNCNEo4VUxtZnpEN082U1VHNEN1VW5rVTV3Y1hlakVIUFlVQlhH?=
 =?utf-8?B?TUxyMXEwb1ZFcGRNNDFBOHM5Yi8zOWxYYnozMGFpTFFHWTh0c2JjK2UzSWY5?=
 =?utf-8?B?MDVjb3dOS1pLRnlNQ25hamxFZm5TWndQNk1JeDBTazBjQVJGaWVQanlEQTNZ?=
 =?utf-8?B?NlBSdEdGNHhENHlMUHhYRkNKdUw5MkMwQ2dNQnN1OHZoT2IvdEp3QXlkRjJu?=
 =?utf-8?B?MTBCNDBqSDZDUnh4MzhadjNIOFlSUVRUbDhyektJNjdKRzhCRHFMbS9acGxz?=
 =?utf-8?B?MU5BUitWT3RSV2JvUWtLcXpQaFpYWjIwNCtvbjlCQ1NYVk0xL0JwNC92Ym03?=
 =?utf-8?B?YXkwNFhCa0dqLzVKelZKL3VEa2xQWHIvMjRHN2JHU0pIeWN3MTlWbHJLUVhD?=
 =?utf-8?B?K1Y3b3V5TXJjcERNRE84dzlKY1BEbVdQcWJWWVM5eGtuL2lvZ1NkbE9zQ2NT?=
 =?utf-8?B?VG1lVXkwZmxBSWZWMHFCdHhoRU1VZFRlMUlkRTk4czFSZkxPRW5KcWpnLzJ1?=
 =?utf-8?B?K1Q2YTVLWnJMZEJ4bVlkMitlRUJrSTdlcmhuYi9TQ216ajBXemsyVEZQc2J2?=
 =?utf-8?B?ZGFVS3dxdHJVSHZpOFJiZjBxa21kbjd0K0NnY1FJbnpVUmdYMEtmQXJ6R1ps?=
 =?utf-8?B?N2JHQ3plaHVyODRhNlVEZk5wMC9DVHVFMEJZQkExWWxmYVlFZURJdzR0cWlU?=
 =?utf-8?B?NWRib213VkF2L0VXV1l3dFdOTk45VEFuaGF0NndSeWhFTWNja3BQOFVlV2xx?=
 =?utf-8?B?SGt6aTlNbFp0SFhTMm4rVHF2cGlyQlJHVTVyUk5Fc211UlNsSDRybnZyenZO?=
 =?utf-8?B?K3VTNjkzV2NFSGJ1QVRRL1pIMFV6WW1KZGVqWnlqUnhIZTd5cUcxV3Rjd2VM?=
 =?utf-8?B?cmRMUVZWNnhMSUhRcUJDYXV1S2tGMlNhdHlQeklqeXRJaU5NMFA3V3pSZ2xp?=
 =?utf-8?Q?gdHrWpkQk67ZHngCWR?=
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
	FycJNEEAQAer7/Us5v/IvgjDJi5XqfkN5BeT9xyPs8vTGEdT+X8PzOSX+gx3wQkEkR8yr13YbEV/31t08Y4uTqKQVXcY5KVZVNr324WFUxdotHAkpJtpn8EgezR1vXNEip1tBUKpliQVEu7hGG9k/hMG985KNqLrhTPh4F0YTWTo9qSxRwGabUbQPRUysNCb9EXYUV0zpSzwn6LZuD5pD7bTxFUB140VdSkJLkIYXxzw+35sSahMmg8OqrkYOpqcJWt0QhvmvLtb/rJ/MYVjs+65PbQ+v13E63La3HbILZxdvSF0EJ9UNzjYzXzsUt4F8TMyk6bPcmCFgGBcqz/+8Q==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e96ba5ca-8fbb-4ed4-239a-08df57d8e053
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:29.7790
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Mv2LMbJlkE4RpnCanmWxIq1a1gWFT5/5bhSk2rz9HLpWScZNKpFCcicfjkCLbPA6iI3ACllSeTbk3slJETZUaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029312-HBkVtDzF1ai2
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029312;HBkVtDzF1ai2;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOToxMiArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwlpZiAocmMpCj4gPiArCQlyZXR1cm4gcmM7Cj4gPiArCj4g
PiArCXJjID0gc2l0OTUzMXhfb3V0cHV0X2Rpdm9fd3JpdGUoc2l0ZGV2LCBvdXRfaWR4LCBkaXZv
LCAmYmFjayk7Cj4gPiArCS8qIE5WTSB1cGRhdGUgYW5kIGxvb3AgbG9jayAqLwo+ID4gKwlyZXQg
PSBzaXQ5NTMxeF9wcmdfY29tbWl0KHNpdGRldik7Cj4KPiBbU2V2ZXJpdHk6IE1lZGl1bV0KPiBD
YW4gdGhpcyBjb21taXQgYSB0b3JuIERJVk8gdG8gdGhlIHJ1bm5pbmcgY29uZmlndXJhdGlvbj8K
Pgo+IFRoZSByb2xsYmFjayBpbiBzaXQ5NTMxeF9vdXRwdXRfZGl2b193cml0ZSgpIGNhbiBmYWls
IHBhcnR3YXkuIFdoZW4gaXQKPiBkb2VzLCBpdCBsb2dzICJ0aGUgZGl2aWRlciBpcyBwYXJ0IG9s
ZCBhbmQgcGFydCBuZXciIGFuZCBsZWF2ZXMgYmFjayBzZXQKPiB0byBmYWxzZS4gc2l0OTUzMXhf
b3V0cHV0X2ZyZXFfc2V0KCkgbmV2ZXIgbG9va3MgYXQgYmFjaywgYW5kCj4gc2l0OTUzMXhfcHJn
X2NvbW1pdCgpIGFsd2F5cyBpc3N1ZXMgU0lUOTUzMVhfVVBEQVRFX05WTV9CQU5LLiBUaGUgbWl4
ZWQKPiBkaXZpZGVyIGlzIHRoZW4gbG9hZGVkLgo+Cj4gSWYgdGhlIGJhbmsgd3JpdGUgZmFpbHMg
YXMgd2VsbCwgYmFua19wZW5kaW5nIGlzIHNldC4gVGhlbgo+IHNpdDk1MzF4X2Rldl9jaGFuX3N0
YXRlc191cGRhdGUoKSBhbmQgc2l0OTUzMXhfZGV2X3N0b3AoKSByZWlzc3VlIHRoZSBiYW5rCj4g
dXBkYXRlIHRocm91Z2ggc2l0OTUzMXhfcHJnX3JldHJ5KCkgYXMgc29vbiBhcyB0aGUgYnVzIGFu
c3dlcnMuIE5laXRoZXIKPiByZXdyaXRlcyB0aGUgb2xkIG9yIGludGVuZGVkIGRpdmlkZXIgZmly
c3QuCj4KPiBGb3IgZXhhbXBsZSwgdGFrZSBhbiBvbGQgRElWTyBvZiAweDMxIGFuZCBhIG5ldyBE
SVZPIHdpdGggYSBsb3cgYnl0ZSBvZgo+IDB4MDAuIEJ5dGUgMCBpcyB3cml0dGVuLCB0aGUgYnl0
ZSAxIHdyaXRlIGZhaWxzLCBhbmQgdGhlIGJ5dGUgMCByb2xsYmFjawo+IGZhaWxzLiBUaGUgcmVn
aXN0ZXJzIG5vdyBob2xkIERJVk8gPSAwLCBhbmQgdGhhdCBpcyB3aGF0IGdldHMgY29tbWl0dGVk
LiBBCj4gc21hbGwgdG9ybiBkaXZpZGVyIGNvdWxkIGFsc28gcHVzaCBhbiBMVkNNT1Mgb3V0cHV0
IHBhc3QgdGhlIDI1MCBNSHogbGltaXQKPiB0aGF0IHNpdDk1MzF4X2RwbGxfb3V0cHV0X3Bpbl9m
cmVxdWVuY3lfc2V0KCkgZW5mb3JjZXMuCj4KPiBMYXRlciBpbiB0aGUgc2VyaWVzLCAiZHBsbDog
c2l0OTUzMXg6IG1vZGVsIHRoZSBpbnRlci1QTEwgc3luYyBsaW5lIGFzIGEKPiBwYWlyIG9mIHBp
bnMiIGNvbnN1bWVzIGJhY2sgYXMgbGFuZGVkID0gIWJhY2s6Cj4KPiAgICAgcmV0ID0gbGFuZGVk
ID8gc2l0OTUzMXhfcHJnX2NvbW1pdChzaXRkZXYpIDogc2l0OTUzMXhfcHJnX3JlbG9jayhzaXRk
ZXYpOwo+Cj4gQSBmYWlsZWQgcm9sbGJhY2sgc3RpbGwgZ2l2ZXMgYmFjayA9PSBmYWxzZSBhbmQg
c28gbGFuZGVkID09IHRydWUuIFRoZQo+IHRvcm4gdmFsdWUgaXMgc3RpbGwgY29tbWl0dGVkLCBh
bmQgdGhlcmUgaXMgbm8gcGVuZGluZyBmbGFnIHRvIHJldHJ5IHRoZQo+IHJvbGxiYWNrLgo+Cj4g
U2hvdWxkIGEgZmFpbGVkIHJvbGxiYWNrIHNraXAgdGhlIGJhbmsgdXBkYXRlIGFuZCByZWNvcmQg
c29tZXRoaW5nIHRoZQo+IHBvbGwgY2FuIHVzZSB0byByZXdyaXRlIGEgY29uc2lzdGVudCBkaXZp
ZGVyPwoKT25seSBhZnRlciB0d28gZmFpbGVkIHRyYW5zZmVycyBpbiBhIHJvdzogYSBkaXZpZGVy
IGJ5dGUgYW5kIHRoZW4gaXRzCnJvbGxiYWNrLiBUaGUgZHJpdmVyIGxvZ3MgdGhhdCB0aGUgZGl2
aWRlciBpcyBwYXJ0IG9sZCBhbmQgcGFydCBuZXcsIGFuZAp2MTggc3RpbGwgY29tbWl0cyBpdDsg
dGhlIHJlcXVlc3QgZmFpbHMsIGFuZCBpdHMgZXJyb3IgcGF0aCByZWFkcyB0aGUKcmF0ZSBiYWNr
IGFuZCBub3RpZmllcywgc28gdXNlciBzcGFjZSBzZWVzIHRoZSByYXRlIHRoZSBwYXJ0IHJ1bnMu
IHYxOApkb2VzIG5vdCByZWNvcmQgYSByZXdyaXRlIGZvciB0aGUgcG9sbDsgdGhhdCB3b3VsZCB0
YWtlIGEgcGVyLW91dHB1dApyZWNvcmQgb2YgdGhlIGRpdmlkZXIgdG8gcmVzdG9yZS4KCj4gPiAr
Cj4gPiArCXJlZiA9IHNpdDk1MzF4X3JlZl9zdGF0ZV9nZXQoc2l0ZHBsbC0+ZGV2LCBkcGluLT5p
ZCk7Cj4gPiArCSpmcmVxdWVuY3kgPSByZWYtPmZyZXE7Cj4gPiArCj4gPiArCXJldHVybiAwOwo+
ID4gK30KPgo+IFtTZXZlcml0eTogTG93XQo+IFRoaXMgaXNuJ3QgYSBidWcsIGJ1dCB0aGUgY29t
bWVudCBkb2VzIG5vdCBjb3ZlciBldmVyeSB1c2VyIG9mIHRoaXMKPiBjYWxsYmFjay4gSXQgaXMg
YWxzbyBpbnN0YWxsZWQgaW4gc2l0OTUzMXhfZHBsbF94b19waW5fb3BzIGFuZAo+IHNpdDk1MzF4
X2RwbGxfeG9fcGluX21hbnVhbF9vcHMuIEZvciB0aGUgWE8sIHNpdDk1MzF4X3Bpbl9wcm9wc19n
ZXQoKQo+IHRha2VzIGN1cnJfZnJlcSBmcm9tIHNpdGRldi0+eHRhbF9mcmVxIGFuZCBza2lwcyB0
aGUgZmlybXdhcmUgcHJvcGVydGllcywKPiBzbyB0aGUgdmFsdWUgaXMgbm90IGEgc3VwcG9ydGVk
LWZyZXF1ZW5jaWVzLWh6IGVudHJ5Lgo+Cj4gVGhlIFhPIG9wcyBhbHNvIGhhdmUgbm8gbm9yYXRl
IHZhcmlhbnQuIElmIHh0YWxfZnJlcSB3ZXJlIDAsIHRoZSBYTyB3b3VsZAo+IHJlcG9ydCAwIEh6
LCB3aGlsZSBvdGhlciBpbnB1dHMgd2l0aCBubyByYXRlIGxlYXZlIHRoZSBhdHRyaWJ1dGUgb3V0
LgoKWWVzLiBUaGUgdjE4IGNvbW1lbnQgY292ZXJzIGJvdGggdXNlcnM6IHRoZSBmaXJzdCBzdXBw
b3J0ZWQtZnJlcXVlbmNpZXMtCmh6IGVudHJ5LCBhbmQgZm9yIHRoZSBYTyBwaW4gdGhlIFhPIHJh
dGUuCgo+ID4gKwlzdHJ1Y3Qgc2l0OTUzMXhfZHBsbCAqc2l0ZHBsbCA9IGRwbGxfcHJpdjsKPiA+
ICsJc3RydWN0IHNpdDk1MzF4X2RldiAqc2l0ZGV2ID0gc2l0ZHBsbC0+ZGV2Owo+ID4gKwlpbnQg
cmM7Cj4gPiArCj4gPiArCW11dGV4X2xvY2soJnNpdGRldi0+bXVsdGlvcF9sb2NrKTsKPiA+ICsJ
cmMgPSBzaXQ5NTMxeF9vdXRwdXRfZnJlcV9nZXQoc2l0ZGV2LCBkcGluLT5pZCwgZnJlcXVlbmN5
KTsKPgo+IFtTZXZlcml0eTogTG93XQo+IElzIGEgbGl2ZSBoYXJkd2FyZSByZWFkIGludGVuZGVk
IG9uIGV2ZXJ5IGdldCBhbmQgZHVtcCBoZXJlPwo+Cj4gc2l0OTUzMXhfb3V0cHV0X2ZyZXFfZ2V0
KCkgcmVhZHMgdGhlIGZvbGxvd2luZyB0aHJvdWdoIHNpdDk1MzF4X2dldF9mdmNvKCk6Cj4KPiAg
IC0gdGhlIERJVk4gaW50ZWdlciBieXRlCj4gICAtIDQgbnVtZXJhdG9yIGJ5dGVzCj4gICAtIDQg
ZGVub21pbmF0b3IgYnl0ZXMKPiAgIC0gdGhlIFhPIGRvdWJsZXIgcmVnaXN0ZXIKPgo+IEl0IHRo
ZW4gcmVhZHMgNSBESVZPIGJ5dGVzIHRocm91Z2ggc2l0OTUzMXhfb3V0cHV0X2Rpdm9fcmVhZCgp
LiBUaGF0IGlzCj4gYWJvdXQgMTUgcGFnZWQgSTJDIHJlYWRzIHBlciBvdXRwdXQgcGluLCBwbHVz
IHBhZ2Ugc2VsZWN0cy4gVGhleSBhbGwgcnVuCj4gdW5kZXIgbXVsdGlvcF9sb2NrIGFuZCB0aGUg
Y29yZSdzIGRwbGxfbG9jay4gV2l0aCB1cCB0byAxMiBvdXRwdXRzLCBvbmUKPiBwaW4gZHVtcCBi
ZWNvbWVzIGEgZmV3IGh1bmRyZWQgSTJDIHRyYW5zZmVycy4KPgo+IFRoZSBlYXJsaWVyIGNvbW1p
dCAiZHBsbDogc2l0OTUzMXg6IHJlZ2lzdGVyIERQTEwgZGV2aWNlcyBhbmQgcGlucyIKPiBkZXNj
cmliZXMgdGhlIHBvbGwgYXMgZmlsbGluZyAiYSBjYWNoZSB0aGUgY2FsbGJhY2tzIGFuc3dlciBm
cm9tLCBzbyBhCj4gbmV0bGluayBjYWxsIGRvZXMgbm90IGJlY29tZSBhIGJ1cnN0IG9mIEkyQyB0
cmFuc2ZlcnMiLgo+Cj4gVGhpcyBwYXRjaCBrZWVwcyBzaXRkZXYtPm91dFtdLmZyZXEgdXAgdG8g
ZGF0ZSBidXQgb25seSB1c2VzIGl0IGFzIHdhcyBpbgo+IHRoZSBzZXQgcGF0aC4gQ291bGQgdGhl
IGdldCBhbnN3ZXIgZnJvbSB0aGUgY2FjaGVkIHZhbHVlPyBJZiBub3QsIGNvdWxkCj4gdGhlIGNv
bW1pdCBtZXNzYWdlIG1lbnRpb24gdGhlIGRlcGFydHVyZT8KClllcy4gQW4gb3V0cHV0J3MgcmF0
ZSBpcyByZWFkIGZyb20gdGhlIGRpdmlkZXJzIG9uIGVhY2ggZ2V0LCBhcyB0aGUgcG9sbApkb2Vz
IG5vdCByZWFkIHRoZW0sIHNvIGEgZ2V0IHNob3dzIGEgcmF0ZSB0aGUgY29uZmlndXJhdGlvbiBz
ZXQgb3Igb25lCnRoYXQgY2hhbmdlZCBvdmVyIHN1c3BlbmQuIFRoZSB2MTggbWVzc2FnZSBzYXlz
IHRoZSByYXRlIGlzIHJlYWQgb24gZWFjaApnZXQuCgo+ID4gKwlpZiAocmMgPT0gLUVOT0RBVEEp
Cj4gPiArCQkqZnJlcXVlbmN5ID0gMDsKPiA+ICsJbXV0ZXhfdW5sb2NrKCZzaXRkZXYtPm11bHRp
b3BfbG9jayk7Cj4gPiArCj4gPiArCXJldHVybiByYyA9PSAtRU5PREFUQSA/IDAgOiByYzsKPiA+
ICt9Cj4KPiBbU2V2ZXJpdHk6IExvd10KPiBXaGVuIHRoZSBkaXZpZGVyIGNoYWluIGRvZXMgbm90
IHJlc29sdmUsIHRoaXMgZW1pdHMgRFBMTF9BX1BJTl9GUkVRVUVOQ1kKPiA9IDAuIFRoYXQgaXMg
YmVsb3cgdGhlIDEgSHogbWluaW11bSB0aGF0IHNpdDk1MzF4X3Bpbl9wcm9wc19nZXQoKQo+IGFk
dmVydGlzZXMgZm9yIHRoZSBwaW4sIGFuZCB1c2Vyc3BhY2UgY2Fubm90IHRlbGwgaXQgZnJvbSBh
IHJlYWwgcmVhZGluZy4KPiBGb3IgaW5wdXRzIHdpdGggbm8gcmF0ZSwgdGhlIHNhbWUgcGF0Y2gg
YWRkcwo+IHNpdDk1MzF4X2RwbGxfaW5wdXRfcGluX25vcmF0ZV9vcHMgYW5kCj4gc2l0OTUzMXhf
ZHBsbF9pbnB1dF9waW5fbm9yYXRlX21hbnVhbF9vcHMgc28gdGhlIGF0dHJpYnV0ZSBpcyBsZWZ0
IG91dAo+IGluc3RlYWQuCj4KPiBCb3RoIGFwcHJvYWNoZXMgd29yayBhcm91bmQgZHBsbF9tc2df
YWRkX3Bpbl9mcmVxKCkgaW4gZHBsbF9uZXRsaW5rLmMsCj4gd2hpY2ggZmFpbHMgdGhlIHdob2xl
IHBpbiBkdW1wIG9uIGFueSBlcnJvcjoKPgo+IAlyZXQgPSBvcHMtPmZyZXF1ZW5jeV9nZXQocGlu
LCBkcGxsX3Bpbl9vbl9kcGxsX3ByaXYoZHBsbCwgcGluKSwgZHBsbCwKPiAJCQkJIGRwbGxfcHJp
dihkcGxsKSwgJmZyZXEsIGV4dGFjayk7Cj4gCWlmIChyZXQpCj4gCQlyZXR1cm4gcmV0Owo+Cj4g
VGhlIHBoYXNlX2FkanVzdCwgcGhhc2Vfb2Zmc2V0IGFuZCBmZm8gaGVscGVycyBhbHJlYWR5IHRy
ZWF0IC1FTk9EQVRBIGFzCj4gYW4gYWJzZW50IGF0dHJpYnV0ZS4gVGhlIGZpcnN0IHBhdGNoIG9m
IHRoaXMgc2VyaWVzLCAiZHBsbDogb21pdCBwaW4gcGhhc2UKPiBhdHRyaWJ1dGVzIHRoZSBkcml2
ZXIgaGFzIG5vIHZhbHVlIGZvciIsIGFkZGVkIHRoYXQgaGFuZGxpbmcgYmVjYXVzZSAiYQo+IHpl
cm8gY2Fubm90IGJlIHRvbGQgZnJvbSBhIG1lYXN1cmVtZW50Ii4gVGhlIHNhbWUgcmVhc29uaW5n
IGFwcGxpZXMgaGVyZS4KPgo+IFdvdWxkIGl0IGJlIGJldHRlciB0byBnaXZlIGRwbGxfbXNnX2Fk
ZF9waW5fZnJlcSgpIHRoZSBzYW1lIC1FTk9EQVRBCj4gaGFuZGxpbmcgYW5kIHJldHVybiAtRU5P
REFUQSBmcm9tIGhlcmU/IFRoYXQgd291bGQgYXZvaWQgbWFraW5nIDAgSHogcGFydAo+IG9mIHRo
ZSB1QVBJLCBhbmQgaXQgd291bGQgYWxzbyByZW1vdmUgdGhlIG5lZWQgZm9yIHRoZSBzZXBhcmF0
ZSBub3JhdGUKPiBpbnB1dCBvcHMuCgpBbiBlcnJvciBoZXJlIHdvdWxkIGZhaWwgdGhlIHBpbiBk
dW1wLCBhbmQgZHBsbF9waW5fZnJlcV9zZXQoKSByZWFkcyB0aGUKb2xkIHJhdGUgYmVmb3JlIGEg
c2V0LiBUaGUgdjE4IG1lc3NhZ2UgaXMgY29ycmVjdGVkOiBhbiBvdXRwdXQgd2hvc2UKZGl2aWRl
ciBjaGFpbiBkb2VzIG5vdCByZXNvbHZlIG9yIHJlYWRzIDAsIG9yIHdob3NlIFZDTyByYXRlIGlz
IG91dHNpZGUKdGhlIGJhbmQsIHJlcG9ydHMgMCBIeiBhbmQgdGFrZXMgbm8gcmF0ZS4KCj4gPiAr
CSAgICBmcmVxdWVuY3kgPiBTSVQ5NTMxWF9PVVRfRlJFUV9DTU9TX01BWF9IWikgewo+ID4gKwkJ
bXV0ZXhfdW5sb2NrKCZzaXRkZXYtPm11bHRpb3BfbG9jayk7Cj4gPiArCQlOTF9TRVRfRVJSX01T
RyhleHRhY2ssCj4gPiArCQkJICAgICAgICJGcmVxdWVuY3kgYWJvdmUgdGhlIDI1MCBNSHogbGlt
aXQgb2YgYW4gTFZDTU9TIG91dHB1dCIpOwo+ID4gKwkJcmV0dXJuIC1FSU5WQUw7Cj4gPiArCX0K
Pgo+IFtTZXZlcml0eTogTG93XQo+IFNob3VsZCB0aGUgc3VwcG9ydGVkIHNldCBhZHZlcnRpc2Vk
IGZvciBhbiBMVkNNT1Mgb3V0cHV0IHN0b3AgYXQgMjUwIE1Iej8KPgo+IHNpdDk1MzF4X3Bpbl9w
cm9wc19nZXQoKSBhZHZlcnRpc2VzIHRoZSBzYW1lIHJhdGVzIGZvciBldmVyeSBvdXRwdXQ6IDEg
SHoKPiB0byA4MDAgTUh6LCBwbHVzIDYxLjQ0IE1IeiB0aW1lcyB7MTUsIDIwLCAyNCwgMzAsIDMy
LCA0MCwgNDh9LCB1cCB0byBhYm91dAo+IDIuOTQ5IEdIei4gSXQgZG9lcyBub3QgY2hlY2sgc2l0
ZGV2LT5vdXRbaW5kZXhdLmNtb3MuIFRoYXQgZmxhZyBpcyBhbHJlYWR5Cj4ga25vd24gYXQgcHJv
YmUsIGJlY2F1c2Ugc2l0OTUzMXhfb3V0cHV0X21vZGVfZmV0Y2goKSBydW5zIGluCj4gc2l0OTUz
MXhfZGV2X3N0YXRlX2ZldGNoKCkgYmVmb3JlIHRoZSBwaW5zIGFyZSByZWdpc3RlcmVkLgo+Cj4g
ZHBsbF9waW5fZnJlcV9zZXQoKSBpbiB0aGUgY29yZSBjaGVja3MgdGhlIHJlcXVlc3Qgb25seSBh
Z2FpbnN0Cj4gZnJlcV9zdXBwb3J0ZWQuIFdoZW4gdGhlIGRyaXZlciB0aGVuIGZhaWxzLCB0aGUg
Y29yZSBvdmVyd3JpdGVzIHRoZQo+IG1lc3NhZ2Ugc2V0IGhlcmU6Cj4KPiAJTkxfU0VUX0VSUl9N
U0dfRk1UKGV4dGFjaywKPiAJCQkgICAiZnJlcXVlbmN5IHNldCBmYWlsZWQgZm9yIGRwbGxfaWQ6
JXUiLAo+IAkJCSAgIGRwbGwtPmlkKTsKPgo+IFNvIGEgdXNlciB3aG8gcGlja3MgYW4gYWR2ZXJ0
aXNlZCByYXRlIGFib3ZlIDI1MCBNSHogb24gYSBDTU9TIG91dHB1dCBnZXRzCj4gLUVJTlZBTCB3
aXRoIG9ubHkgdGhlIGdlbmVyaWMgbWVzc2FnZS4KPgo+IFRoZSBjb250aW51b3VzIDEgSHogdG8g
ODAwIE1IeiByYW5nZSBoYXMgYSBtaWxkZXIgZm9ybSBvZiB0aGUgc2FtZSBnYXAuCj4gc2l0OTUz
MXhfb3V0cHV0X2Rpdm9fY2FsYygpIGFjY2VwdHMgb25seSBleGFjdCBGdmNvL04gdmFsdWVzLCBh
bmQgaXQKPiByZXBvcnRzIHRoZSByZWFzb24gb25seSB0aHJvdWdoIGRldl9kYmcoKS4KClllcy4g
SW4gdjE4IGFuIExWQ01PUyBvdXRwdXQgYWR2ZXJ0aXNlcyBpdHMgcmFuZ2UgdXAgdG8gMjUwIE1I
egooU0lUOTUzMVhfT1VUX0ZSRVFfQ01PU19NQVhfSFopLCBhbmQgdGhlIHNldHRlciBrZWVwcyBp
dHMgY2hlY2suCg==
