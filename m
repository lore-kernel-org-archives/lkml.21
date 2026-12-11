Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029315;
	b=uqE7xXyRPmSizg7+8386/Zw6jlQu/ZgFYOPaCfeE1Y/MA+kKnRr6kQPWkem8mBQ3AE5i
	 zaClJxJVlxLKbKvNH/ghOTxP/oOrwkVVXfIstFrB5zC4Bk9LdndCG08jkdBUwID2V/OVH
	 DJoa9P0dA2WcMFdSK93iQPV1FeiEFqWxHRvZVSavDsvIP4oC+wwkgtO/CUlC1QRQhE0Nq
	 KDdWEZPTmtRJNnvgMTdU743vpqsxbXdJGYqo/lQIox2GfY2OLR18DXGBwSSarNGHar4q2
	 JpaMNhK8oxhhQCP7blWLb7PNCbEMMqqJKVTcxPop6uzAJIZlrfBJXPe+1hWOoGSZ9Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029315;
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
	bh=AaWjUYNnZZuMj5ba9nrvUW2hRyaJUZMqKRHIODmkBmE=;
	b=XnQHcX60rQBUipbiMbIc5Mw8idoUmHCzA+1gHh1jtiZgw9ro1NO3H4SasbJ55NHigiiL
	 gtO1KsTIXPELOd9mvaTxjMDMufIvNnHIPUt5XXLKxzjZ84MrEMyZ4VjZn8L9TLxasIUCb
	 3tJFALPOABaAofS59CkR6Ure2uwIhTAyfZO1icAo4aiDSzK5PRHCAnl6Yaw3m+58TIt8f
	 vVetATyrC2CDv53vd7y9PxHkFAuo1d6uEwDidKpBJF/CCfgOARjQO7Q2AQlloj8AJ3i9o
	 rxT2x4WRN3xuuMdZXFp8YxNWKGj18NqF1EAPpEnMViEt3kEF0aOaSrlH3HeMx0cSRZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hsKCIUPY;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Tffv4k3B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DC7606A69C;
	Fri, 11 Dec 2026 22:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DC7606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hsKCIUPY;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Tffv4k3B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=AaWjUYNnZZuMj5ba9nrvUW2hRyaJUZMqKRHIODmkBmE=;
 b=hsKCIUPYCix+oeTNmq7NxStcj8N2v2Rx3PwgINDlG2RwQC/oQgaHmKKZuFme6ekHnz5/a+MbQP0IPfec4eXuVCANyDfz5V61/kwV0xL0TgRhJNDNtTQCoKTKmQCcC+L7SPGDif+mF/+9xNgW7hZzx4f34JCRxgoRWUdT/8luNeSpvxTmvHqyZLh8jgm0A2mgILMLT/UOjmVhAWRTrIxtmDf71OPwbdjZKB8CM1gxKhuGeoja+ZzBj5SvnTyexA1ljuWsIkCBKfeVblDEC7KbqfbtqYcyFx/w5buuECQVphkHweP70TRz1HUegK+uKhatERebCwyOkenJ9nUiiB8quA==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11020126.outbound.protection.outlook.com [40.93.198.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 982EBC00093;
	Fri, 11 Dec 2026 22:48:32 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PiiNkbIdjkkDtpAx06nPKJ3/mLizvdczy4moEhY8Fg/5gZq+GvqLu2V50iGiskEVNj6fllJB+87pLQa/q+8q2yEoxxnxAPau6SSQpEWn7EEsGUEAg7/OxhntpkrJPxdzZjNdPyiCgoLst1GLVn0Bzxxbipo1qD4aFxhTR0NkKJYEFHvSADySWQGwvPbk7+HXvUrwBuKznM98MaxtyAc2OFfvMmJRgrw9ITYR85Ym3OK+VYwqswrrnpEUrT6A0twrM8JKPkf1LjMFI8f0WePfa/G/a8jGoYibuf0fHFox2c/3z2QZPdjW+noeR/6yQz2QxjnLm8XLfR7tUKdWkQhJgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AaWjUYNnZZuMj5ba9nrvUW2hRyaJUZMqKRHIODmkBmE=;
 b=l5XL3ECHfBAWlVE7497c7UMYrqSm48M+MPZBeuqA/T9s2pkXG2phDNhHumP6MUnQ2ecdo1P4WQkEgsGGGfD7/Plq79Wy/3MJsiIeVui2yaKedRUACvIC0kF+qea+IlYSSAdeQVlvT8dcForHALC/hb95MozMeoO4KosZVca9y4iQdZwWTuqtxuw/zaN9jO1gZGdNJL0eZ299Hc6+a4n2Qmj+DZ9iX7c5/jeiYtVtajGe2phFb6vhARMLrz4IvA233AyqI/6xSnov4icU6cS1GS67VPAxitcM411J1KdajbkMB/BZO0w3L8UewsheTC5+9wqw4XWyAoNPt6wNa0KdzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AaWjUYNnZZuMj5ba9nrvUW2hRyaJUZMqKRHIODmkBmE=;
 b=Tffv4k3BSBFzUk3fH/XLaf4lg06hfj/LzYrmRYfW8cKmoM/8G6ejY+1Sl7SKbY2DB5CPu0MkEWE+Z5F8K0k7uz5rrSneZd6v8qUj5FFeeLIArnuh2TjtBFFr+WalJs6sXRs0Y+zS1DxKlkp3Yfh0GBufK3DQOsLgUcES4+WWBFQOehDkEXmIvLiv86qBlUqYl8RSC+chdXG0uF+giOlHXggfT+xaznGxTZ3OSO8JHY/22f6BNLRzyHYnUirP0o75R8xLISwITB7n4pjRkMXIcDxkFy6BQkO8X5OkkEYcuwIVqZ10d0zA1dDZaCY135Fh2+U52SfUiDd3qo3T49ZrcQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:31 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:31 +0000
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
Subject: Re: [PATCH net-next v17 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Thread-Topic: [PATCH net-next v17 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
Thread-Index: AQHdge75pMYnOqsKFk6HZAUnwzU7LLdKeZIAgA4GBAA=
Date: Fri, 11 Dec 2026 22:48:31 +0000
Message-ID: <20261211224825.7538-10-arouhi@sitime.com>
References: <20261201235202.97645-1-arouhi@sitime.com>
 <20261201235202.97645-13-arouhi@sitime.com>
 <179625835436.3146.622350637250967370@kernel.org>
In-Reply-To: <179625835436.3146.622350637250967370@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|BL1PR20MB408312:EE_
x-ms-office365-filtering-correlation-id: 227c2f03-f550-4523-7fa7-08df57d8e14c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|10067099003|261009223027099003;
x-microsoft-antispam-message-info:
 hXGWn+7xw6SZ1xgXcUGCM8TdEtJ5cI9qcLixkHGa1rMOvqjnVVM2olOkjTiLuPOu8KiiFfWYjdBRFsKtfpIaKcP6QBhLWV95m5s9vL/w+Lk/3JiX8Clc476eQlZ33qvUSOFFfBMLRvwW5gsjonppYF5oMOgch5nXvxEgd6kGWMh2gIybzRnmpZYOxYJEiWOMjIw+XL7DL0PFfy9Bp9/neKyBkPbg/S6vpQXUSHNQfBOTKzU6bkcaO5dRvxtxn1QybG4FeUDVqc2Li5Edt2rfbxSqbP0f3NebuD6P5+hiilB0lcLJiB8uiilZnNmH+xHJ898hAU1PLCoiDQzEbIZxqYYIMZzAqrBLJlFqfuYLIA7dD5Dh/T87qIE72TEtp9xNimFHcEiMNy+yP/jrsjSp3nGe/NUrtmmmXE7Y55v73F32lBtEOQgtA2cBMnmfKwn5OT9OFIBxOny6fwlRQcAwEUyyo4FnmxLe1bZPYk3yutPu3nV4rUwdKybhZiZtBmpO+UUAXaY6JqWbsKPQRVN52XbRj6y6FA6fg2ptWQK/n+79Z0CtAQyAdUhMwZKWjsF2ijhcek3w1jpy5R2YU5oPYI80hpbOYPCbovLIXvR9D8zqig+3MPeOYCHaIGqjKpv9Ji5jV38F6Ynh0MpJqgbrgUhC9g/gfNorG1XWZ4oNWWbjDFIRjbOYpnlbqlOx8WfEtBo74LsFlPuBnM1gmJKrZGrD8HgJTpGTmyxfxkLY81s=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(10067099003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eGQxUGRlSUVZRlUzWStFaysyTVRMSzlUUjAxaUdpRzhnRjBQZ2FJLzNrMldv?=
 =?utf-8?B?USt0eHZKY09EQW80UmtLdWtidzc2amRXLzZmWDdCV3JXT3kwWWtPYVBacTg0?=
 =?utf-8?B?N2tSdmhDZExRSWk0UFJ4QnN2cTlveFRZeDhaU3FjWVlaaHYrdnhKazMwREtQ?=
 =?utf-8?B?OTRNL1RIc2lZSlhEUDBjenZDc29aUllvK0xvaWhGaTN1L3lVOFh0dkRNbDNt?=
 =?utf-8?B?MmVjNGJ1TzNnbUpqUW9xYnFMU3VpOTV6bFdaSHJQOU9sL25ieGZMaklGZU9l?=
 =?utf-8?B?RmFRd0c5WVVIOHdUcUZHWE1oUGo4Yk5yK3Z4N2E2T251ejREV1VvUEJVS0w4?=
 =?utf-8?B?bTFTM2hGdjR5VVgxYmh6b0EyVUZEN25NQTd1WW43ZjVrY1VuKzZwV3pPbTZ2?=
 =?utf-8?B?MlZ4Z1l0V1oxeFlWbjkwOHFSVXBLU05TbzFTTUwwVUNscjVCWUM2b2k5VlpW?=
 =?utf-8?B?c2tZRzhCTVlDVWtsKzl1OFZnOEtqOHN4WkZMdkhkVENLdUY5bFJlbWRrbmk5?=
 =?utf-8?B?dFlTSHhvSkJBanhTckNkQVU3RVA4WXhzRGt6aDBjM1ZLMDFzYlRxZXV5OUc0?=
 =?utf-8?B?UFBNVzM0aCszTFdJaFc2d2tIZkQzbTVmNzRkMkJRYkxNS3BxNmFjc2sybmhL?=
 =?utf-8?B?VGhYQXRTZ0xBSnZCd2hWV2h1d0dXNldnblZlME92UU82R0REMUFtN1NRaDJr?=
 =?utf-8?B?SlpXZmZYcEwwRCtETUFsUDNpSzlmeVk1S3NEMS9PcHY5RXpVTndrbEtxWmp0?=
 =?utf-8?B?T0ZzNTVBckZpRkdHd2s0cGdXUVhKQnBRL1pFRXIzb084ZEN0ZkRxRUZXWitB?=
 =?utf-8?B?NVErQUMrOVFNeTJWN3pnN2w4TFBFVjBYdGkwaXQ4enpIN1QwR0VOdmpVS2NR?=
 =?utf-8?B?VnFiWG5mZW02YTh0WVJad0NicmJIOG80U0huSGJaVnpTZmRpQlBoUlVkSSs5?=
 =?utf-8?B?MDN6UGVmMWk1aWlQUGJJODdaekd6VEV3c2JuaWRvZEdXYUhiUnc4b001MlQw?=
 =?utf-8?B?aS85VEpWOFhkSlFPNWJWMHFKUzduQU5YRnlUUWxZSEhlOWJXbnd2SWdoY3NH?=
 =?utf-8?B?UG5Sd01WWnZFZXhldTNzZUNLZ1JCOHdvc2g3MHR4dlZLS29od3dPVmdYb0dO?=
 =?utf-8?B?d2FIWUxBeGc1bEJ3MHhaVmpRc01qdjZlb3BvYkRHY0pudHJyT2I3Q0pDQ0Ev?=
 =?utf-8?B?Ym1SeXVtNENXdUtIMlNVRjNkbUNVOXlwbGVmZEVhb2lvdlhnZ3g3R3VtaEFv?=
 =?utf-8?B?WlhBaTRxWGxXY0JVSlczcFp6VGNneWV2N0VMVUZPeDhyRW9zUGM1ZFZKZnJo?=
 =?utf-8?B?M3VNSlNyRFJ2bkw4QytLR0J3emNTTXJtZ2h1ZXJiRm4xZ2cvcmFlbmZLSDJY?=
 =?utf-8?B?dWZRVkw1M3huQ0RPNVRtTDRaYmhLZER0VUJwbjQwSEdCK3E1d3pMYUo1VTIr?=
 =?utf-8?B?cWcxWTFXUmt5OFlTSytTYzY3WkNyVndSOEF6QUlhd1ZEYW4vTzVSMGdVVzk5?=
 =?utf-8?B?TVZ6enpkdXlPZUpGaXlQN2tYaVVYZVJMMSs5R0ZmaS9CclU2Z3FjV0Q5MGRh?=
 =?utf-8?B?a0xSYVE1aEdMeTIvUEpEdmlEaDNjV1ZiUXNwNk05UHhqZXBsaS9qVTBvcmxN?=
 =?utf-8?B?Y2hyMGV4ZlZFU012Rytib0xaVEMrMEJ5Z1RVQjYzc000bWpIYXY0S1FFdGRN?=
 =?utf-8?B?clNCQ08zdm5UVkkwaUQ5WWJ0L1Raenh2ODErTFFnLzJlckpRUlBQOTlOV3Rp?=
 =?utf-8?B?d21sUU03YXZxdFZqQWhKbmxxQzBuK3pVaG1US25PWGk5cHYyaE1TRUIycUY2?=
 =?utf-8?B?Tnh2eXMvUVI5NG5PWlM4c25rUjlsLzNKb3Bvakw2YjNseHRxY09WRStTaTk2?=
 =?utf-8?B?SVhnWkk0T0J1N1J0ejU4Z0FicjViOFJUWGlrZ0JONlRXNndBTkVST0JlQmtT?=
 =?utf-8?B?Z1RQb2c1UXlpWXlSQ2pEbGY5MmdrZDRKajBDcEQzWDR3eHJOSk52QXNtNDRt?=
 =?utf-8?B?OGh2UzdmcllOUmVpd011NEdNS3dDT0xYSEwvendORlk3Yitwa0VkWXZza2lt?=
 =?utf-8?B?WDE4bDJTVlpIZEREYnZKa0VETFNjZUczcjg3RTZISERTejhjR0MwZEUzaElq?=
 =?utf-8?B?V1F1eHhHSmxhZk5UMmx4V21HdHFnKythYTgxODhuTnB3OUcybVFVTHVSMGVi?=
 =?utf-8?B?VFVMemFiSmhHYUd2YlFBSytQMmFiMzA0MlZQcUxhams3N3d1VEV1SjBvcWdB?=
 =?utf-8?B?cWlNbXlVbEo2eWJYandNeWRQWXdYU01wVVFjdnJoOEk0dVFnUkU5ZUZSbnEy?=
 =?utf-8?Q?XtNwWXvSoGRqMahwPI?=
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
	cpjhHvCLN60BzLLIAjT4RP3P9oIKAUQbSp2Lpmy8GTjN8oB78+rbl0Ku1sN1tq91/cYWrq2Hojg8pI718VOa6ErS1YPoh5DfBNGOPEUWESU2xzkd0JcxUbPSd/EqSgsSoU66lLNaqTOYDLvkrPFv3iwJNVX2ibnFp12rKeN7lZOY0qLo86vpWaYb/S2B9fpl2we1dkz7X5lVrg1SNf/2tZLpDF49exfxsMiVzYKzQ5LwidD5FeMQnvlSFxt7fg9DnwKvcQ4z3AnZevMC3Xq/C3YxBaifLtpNlhwRjJAm8iHrp8RO5inXeTtEfLP+QUfv4TrppmnhtRbRIK0RvJ0p0w==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 227c2f03-f550-4523-7fa7-08df57d8e14c
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:31.3988
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: p4rDIg26MO5px3oT3iuVXCl1IUo4vOuwjSG80o9BZMASmaB9Jy7sdvv8InD/ww0Q02PraIKOepTGLQ1RrQ42kQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029313-GuKugDoeEQWK
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029313;GuKugDoeEQWK;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

T24gVGh1LCAwMyBEZWMgMjAyNiAwMDozOToxNCArMDAwMCwgbmV0ZGV2LWJvdCtzYXNoaWtvQGtl
cm5lbC5vcmcgd3JvdGU6Cgo+ID4gKwlzdHJ1Y3Qgc2l0OTUzMXhfZHBsbCAqc2l0ZHBsbDsKPiA+
ICsJaW50IHJjOwo+ID4gKwo+ID4gKwlyYyA9IHNpdDk1MzF4X2Rldl9zdGF0ZV9mZXRjaChzaXRk
ZXYpOwo+ID4gKwlpZiAocmMpCj4gPiArCQlyZXR1cm4gcmM7Cj4KPiBbU2V2ZXJpdHk6IExvd10K
PiBUaGUgY29tbWl0IG1lc3NhZ2Ugc2F5czoKPgo+ICAgICBhIHJlc3RvcmUgdGhhdCBmYWlscyBp
cyByZXRyaWVkIGJ5IHRoZSBwb2xsLCBhdCByZW1vdmFsIGFuZCBvbiB0aGUKPiAgICAgcHJvYmUg
ZmFpbHVyZSBwYXRoLCB3aGljaCBub3cgcnVucyB0aGUgc2FtZSByZXRyaWVzIGFzIHJlbW92YWwu
Cj4KPiBEb2VzIHRoYXQgaG9sZCB3aGVuIHNpdDk1MzF4X2Rldl9zdGF0ZV9mZXRjaCgpIGZhaWxz
PyBUaGlzIGVhcmx5IHJldHVybgo+IHNraXBzIHNpdDk1MzF4X2Rldl9wZW5kaW5nX3JldHJ5KCku
IE9ubHkgdGhlIGVycl91bnJlZ2lzdGVyIHBhdGggYmVsb3cKPiBjYWxscyBpdC4KPgo+IFRoZSBz
dGF0ZSBmZXRjaCBjYW4gbGVhdmUgYSBQTEwgZGVidWcga2V5IHVubG9ja2VkIHRocm91Z2ggdGhp
cyBjYWxsCj4gY2hhaW46Cj4KPiBzaXQ5NTMxeF9kZXZfc3RhcnQoKQo+ICAgc2l0OTUzMXhfZGV2
X3N0YXRlX2ZldGNoKCkKPiAgICAgc2l0OTUzMXhfY2hhbl9zdGF0ZV9mZXRjaCgpCj4gICAgICAg
c2l0OTUzMXhfY2hhbl9sb2NrX2ZldGNoKCkKPiAgICAgICAgIHNpdDk1MzF4X2NoYW5fcm91dGVk
X3JlZl9yZWFkKCkKPgo+IElmIHRoZSByZWxvY2sgd3JpdGUgaW4gc2l0OTUzMXhfY2hhbl9yb3V0
ZWRfcmVmX3JlYWQoKSBzdGlsbCBmYWlscyBhZnRlcgo+IFNJVDk1MzFYX0NMT1NFX1RSSUVTIGF0
dGVtcHRzLCBpdCBzZXRzIGtleV9wZW5kaW5nIGFuZCByZXR1cm5zIHRoZSBlcnJvcjoKPgo+IHJl
bG9jazoKPiAJbG9ja19yYyA9IHNpdDk1MzF4X3dyaXRlX3BsbF9jbG9zZShzaXRkZXYsIHBsbF9p
ZHgsCj4gCQkJCQkgICBTSVQ5NTMxWF9QTExfUkVHX0RFQlVHLAo+IAkJCQkJICAgU0lUOTUzMVhf
UExMX0RFQlVHX0xPQ0spOwo+IAlzaXRkZXYtPmNoYW5bcGxsX2lkeF0ua2V5X3BlbmRpbmcgPSAh
IWxvY2tfcmM7Cj4KPiAJcmV0dXJuIHJjID8gcmMgOiBsb2NrX3JjOwo+Cj4gVGhhdCBlcnJvciBl
bmRzIHRoZSBwcm9iZS4gc2l0OTUzMXhfZGV2bV9kcGxsX2luaXQoKSB0aGVuIGp1bXBzIHRvCj4g
ZXJyX2Rlc3Ryb3lfd29ya2VyLCBhbmQgdGhhdCBwYXRoIGhhcyBubyByZXRyeSBvZiBpdHMgb3du
Ogo+Cj4gCXJjID0gc2l0OTUzMXhfZGV2X3N0YXJ0KHNpdGRldik7Cj4gCWlmIChyYykgewo+IAkJ
cmMgPSBkZXZfZXJyX3Byb2JlKHNpdGRldi0+ZGV2LCByYywgIkZhaWxlZCB0byBzdGFydCBkZXZp
Y2VcbiIpOwo+IAkJZ290byBlcnJfZGVzdHJveV93b3JrZXI7Cj4gCX0KPgo+IFNvIG5laXRoZXIg
c2l0OTUzMXhfdGFwX3BlbmRpbmdfcmV0cnkoKSBub3Igc2l0OTUzMXhfZGVidWdfYmFja19yZXRy
eSgpCj4gcnVucy4gVGhlIGRlYnVnIGtleSBpcyBsZWZ0IHVubG9ja2VkIG9uIHRoZSBwYXJ0LCBh
bmQgdGhlICJQTEwlYyBsZWZ0IHdpdGgKPiBpdHMgZGVidWcgdGFwcyBtb3ZlZCBvciB3aW5kb3cg
b3BlbiIgd2FybmluZyBpcyBuZXZlciBwcmludGVkLgo+Cj4gVGhlIHRhcCByZXN0b3JlIHBhcnQg
b2YgdGhlIGNsYWltIGxvb2tzIGZpbmUsIGJlY2F1c2UgdGFwX3BlbmRpbmcgY2FuIG9ubHkKPiBi
ZSBzZXQgYWZ0ZXIgcmVnaXN0cmF0aW9uLiBTaG91bGQgdGhpcyBwYXRoIGFsc28gY2FsbAo+IHNp
dDk1MzF4X2Rldl9wZW5kaW5nX3JldHJ5KCksIG9yIHNpdDk1MzF4X3RhcF9wZW5kaW5nX3JldHJ5
KCkgYXQgbGVhc3Q/Cj4gQWx0ZXJuYXRpdmVseSwgY291bGQgdGhlIGNvbW1pdCBtZXNzYWdlIGJl
IG5hcnJvd2VkIHRvIHRoZSByZWdpc3RyYXRpb24KPiBmYWlsdXJlIHBhdGg/CgpZZXMuIEluIHYx
OCB0aGUgZGV2X3N0YXJ0IGVycm9yIHBhdGggcnVucyB0aGUgcGVuZGluZy1yZXRyeSBoZWxwZXIu
Cgo+ID4gICAqICAgc3RheXMgaW4gZm9yY2VkIGhvbGRvdmVyCj4gPiAgICogQHRhYmxlX2JhY2s6
IHRhYmxlIHJlcG9ydGVkIGFuZCB0byBiZSByZXdyaXR0ZW4gd2hpbGUgQHRhYmxlX3BlbmRpbmcK
PiA+ICAgKiBAa2V5X3BlbmRpbmc6IGRlYnVnIGtleSBvZiB0aGUgUExMIHBhZ2Ugbm90IGxvY2tl
ZCBhZ2Fpbgo+ID4gKyAqIEB0YXBfcGVuZGluZzogZGVidWcgdGFwcyBub3QgcmVzdG9yZWQgYWZ0
ZXIgYSBwaGFzZS1vZmZzZXQgcmVhZAo+ID4gKyAqIEB0YXBfd3JpdGVfY29kZTogdGFwIHNlbGVj
dGlvbiB0byByZXN0b3JlIHdoaWxlIEB0YXBfcGVuZGluZwo+ID4gKyAqIEB0YXBfcmVhZF9jb2Rl
OiByZWFkYmFjayBzZWxlY3Rpb24gdG8gcmVzdG9yZSB3aGlsZSBAdGFwX3BlbmRpbmcKPgo+IFtT
ZXZlcml0eTogTG93XQo+IFRoaXMgaXNuJ3QgYSBidWcsIGJ1dCBhcmUgdGhlc2UgdHdvIGRlc2Ny
aXB0aW9ucyBzd2FwcGVkPwo+Cj4gVGhlIGNvbW1lbnQgdGhpcyBwYXRjaCBhZGRzIGluIHJlZ3Mu
aCBzYXlzICJEaWdfU3lzX1JlYWRDb2RlIHNlbGVjdHMgdGhlCj4gdGFwLCBEaWdfU3lzX1dyaXRl
Q29kZSBpdHMgbW9kaWZpZXJzIi4KPgo+IFRoZSBjb2RlIGFncmVlcyB3aXRoIHJlZ3MuaC4gc2l0
OTUzMXhfcGhhc2Vfb2Zmc2V0X3JlYWQoKSBzZWxlY3RzIHRoZSBUREMKPiB0YXAgYnkgd3JpdGlu
ZyB0byBTSVQ5NTMxWF9QTExfUkVHX0RCR19SRUFEX0NPREUuIEluCj4gU0lUOTUzMVhfUExMX1JF
R19EQkdfV1JJVEVfQ09ERSBpdCBvbmx5IHNldHMgdGhlIGxvdy1mcmVxdWVuY3kgY2xvY2sKPiBt
b2RpZmllciBiaXQ6Cj4KPiAJcmMgPSBzaXQ5NTMxeF93cml0ZV9wbGxfdTgoc2l0ZGV2LCBwbGxf
aWR4LAo+IAkJCQkgICBTSVQ5NTMxWF9QTExfUkVHX0RCR19SRUFEX0NPREUsCj4gCQkJCSAgIFNJ
VDk1MzFYX0RCR19SRUFEX0NPREVfVERDKTsKPgo+IHNpdDk1MzF4X3RhcF9yZXN0b3JlKCkgdGhl
biB3cml0ZXMgdGFwX3JlYWRfY29kZSBiYWNrIHRvIFJFQURfQ09ERSBhbmQKPiB0YXBfd3JpdGVf
Y29kZSBiYWNrIHRvIFdSSVRFX0NPREU6Cj4KPiAJcmMgPSBzaXQ5NTMxeF93cml0ZV9wbGxfY2xv
c2Uoc2l0ZGV2LCBwbGxfaWR4LAo+IAkJCQkgICAgICBTSVQ5NTMxWF9QTExfUkVHX0RCR19SRUFE
X0NPREUsCj4gCQkJCSAgICAgIGNoYW4tPnRhcF9yZWFkX2NvZGUpOwo+Cj4gU28gdGFwX3JlYWRf
Y29kZSBob2xkcyB0aGUgdGFwIHNlbGVjdGlvbiBhbmQgdGFwX3dyaXRlX2NvZGUgaG9sZHMgdGhl
Cj4gbW9kaWZpZXJzLgoKWWVzLCB0aGV5IHdlcmUgc3dhcHBlZC4gSW4gdjE4IEB0YXBfd3JpdGVf
Y29kZSBob2xkcyB0aGUgdGFwIG1vZGlmaWVycwphbmQgQHRhcF9yZWFkX2NvZGUgdGhlIHRhcCBz
ZWxlY3Rpb24uCg==
