Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634424;
	b=zsa5stwYWxjeFeVAYdNQkyRfFiO+1RBv9JsS+ShUUNXvo1DRjIQ+7QQsb5azn158+PaT
	 yTEYTjM58WocnkwUlHhmNjKSu1lEexZc/LRcyxCQNFIlO0x14hFtFXDohTE3RLlX93oH3
	 2RhoofOXdPn/WRpEFz0gMenCnMQ83Rovbdog/aaFb3ALN7UUI+4DeYeWaZag+KFrwPDbC
	 mYRm1HFXJh7TpPktbKOV+5XdIHAYzKqcpBdwBxZxoEz+UX5eWkRwnVnQop1y4j1Tv/qig
	 VuuOFOAtgtBzK2Py3+EXaJXTTOHbpTBWDHibYW7MDCZ2t7hBbzxc0Yy9GBulvvK3fFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634424;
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
	bh=7Aqb/Y8nGCzBnhPTcLgjkiusoQXdzpbEbyK3HivOfxo=;
	b=Cy5y0PmKCLeFW5klrwL/KBQTgl56zzovL7EKH1e8ghT9BzXqIgYFN0VYrbB//jiKoXXV
	 NPq4yOOD/ezs4ik5WWIJYm/2Lv1mbrJavxdYwvjHH3V/iXBBG5rHJhtlhzxH+kvGNkWfA
	 HUFdg7pnLiBxNJ3QEzcIMXo7HMJZ4sArDqSXcPbXdIw2mEkPe9aJp3TTM56yzoj0T7J7k
	 OIvpiHOxkoHVswi+eeI/R5CQXrcdcuNIoaYLzYata6mjnpducHudMX63j1BtT/nuQ+LJA
	 Ds/ABD+F0qnY8S+YyI1bWX6AMHxM1mvbMpBLPfLLsIEurfKetYdBPSsZo+oMrsuPbjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=N8sa4Ag7;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Tw93rZWR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.129.52
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [148.163.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B396606A68E;
	Fri, 18 Dec 2026 22:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B396606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=N8sa4Ag7;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=Tw93rZWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=7Aqb/Y8nGCzBnhPTcLgjkiusoQXdzpbEbyK3HivOfxo=;
 b=N8sa4Ag7cGlsR/y1qVVG3O7ZMunJmCCQkdFtkM9rhieOORLvgWpwMhWDw36mDpQQyu47RMZp/i8h6urvvVWhVv9XqkubfazxJFs/fpD66a4Snxj2Z7ObImyQhcj3096XV9MjczFyQIGgjWyjOzVJlNyIxORbCkMUI8Odk2AuC8IFwZ9P5wA8ewFZwSPvsX0DIwEjlfGRRVBmxV4Kvna5iwHNzH0IRvOZ752PgORsvcWBormkMdxSNA3tL+9aeyNnpBTrRgI6mBk5mMYE9oPHci00aHyBTQ3Nlw6uZ1WVtFAUW+8gO6nEDWpz/Ine/MuPfsbz2MBKsDht9xAYJa2Eyg==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11021108.outbound.protection.outlook.com [52.101.62.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 28C8328005D;
	Fri, 18 Dec 2026 22:53:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i1SFHkn08LmG1EChG3U0kUm48RKO7EoEoEDpCfcx4kfzGrWb4ovCz+t8c57qSCClsj6aqHiToRAlNJ4VwG1spusR8HE8JzO14QSXl/dVs80zvISEdWOLBsNo/kZj5mAYmpA+E5G/LoontbbJit0WlYj4KS/BwCyZxtNhD5SZA1JurD1+xzd3FPNi3e9gw98WrJEBKiyDWUrfkaZMuB9nxKZInfgT7EFi19zXdtD2wMb8fg3JC292pMzjovLfT0w4xQgOR1EUqQoDJ3LO6IZ/3znig4m7S0BWoY7mM6R4LH5VnAqmWwK05aNwf9PbyyITql0XJV9s9Uohj+r/0AYfAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Aqb/Y8nGCzBnhPTcLgjkiusoQXdzpbEbyK3HivOfxo=;
 b=Eh5LSbUNSDp+s2p/hDvAXRjcS0vVosjBD0RAEEJrdvmOjMbsA2oOXfj9y9P7xiHjah5/fE9W3i+BXXc8CPLiDaeHibpab/iK3O71xBwFqs9O8Tzfpwkl3lWZZx1dhTbsXH/zVS77qmJsCwU0KuFVkyKUjvqG5vsUHBac4U2JCrBM0q6MBGCCPCsF9E4Ju7geOw7QAtuywVIQ4qS/X5zGdqQcxujS+BPrTvIGJ2V+FNtDKh4qkxuXxLWz44JrdFulkSx5d6smrtffdwtr4dn0qh9Lk7yWAT9fBgcu0Me6Q/9bV7d9pq/ltGu5Qdcaz44vs2GKANOQb8n8uG1jc5kPvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Aqb/Y8nGCzBnhPTcLgjkiusoQXdzpbEbyK3HivOfxo=;
 b=Tw93rZWR5bWo6t/6M31hfYJ+mjWZwwTm0KBuELuuNpQjg4XLtod5zYA4kv+13M+JN4GO8AzhaIyVyBlzO0Xyixy5siRZk87A/JN/xlCZ8/sHLxiKDHWXeJFZpDEkddwhwYnZWkFGXqK8CquJmx5fISYsrDSGmntdIolcbaa334DZlxtB4QaV8oEmijnBKv0fmXUzjv0cnYO7TZ5xwyW7ExAbZQuXRYrx8b3bL4/gut2Mbv2kjVRHgdMkV1iaaurQF+iQR11LxzaehGZcS/r/AfRcBtATdL/3gBBcMEbjQbAPT326VaqC8F15n5BYqxs/7alIVWKy667AQi5dNf9LEw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by DS7PR20MB4901.namprd20.prod.outlook.com
 (2603:10b6:8:97::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.9; Fri, 18 Dec
 2026 22:53:32 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:53:32 +0000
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
Subject: Re: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Topic: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
Thread-Index: AQHdicHHlTyzGiG5F0qLUv71Hj5vzbdaKhKAgAlHlYA=
Date: Fri, 18 Dec 2026 22:53:32 +0000
Message-ID: <20261218225328.60623-4-arouhi@sitime.com>
References: <20261211224841.8862-1-arouhi@sitime.com>
 <20261211224841.8862-8-arouhi@sitime.com>
 <179712425170.3136.6093443973665786992@kernel.org>
In-Reply-To: <179712425170.3136.6093443973665786992@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|DS7PR20MB4901:EE_
x-ms-office365-filtering-correlation-id: ae47797d-0255-4913-4a62-08df5d59bdb0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|56012099006|5023799004|4143699003|6133799003|261009223027099003|3023799007|38070700021|18002099003|22082099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|261021121427099003|261021123027099003|261021135927099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info:
 7XCHYaqV8raTKsvrr/WxRhE4cQdcGMS9ueUx/HE2Q9dXadv56r5tCTirhyj7x1E5xc6/CkFxnWkdbaraT0/gF5ZeFY3ZhtFDJBS1atgwB9OxnyTm+yZhThHL47hELgRfzFO8Ad0QV0SAKwG+52fRZK7jlisKhy/W36+BpjnQgfcPX6/7b23wuu1H/39adAEvVWsSUUm3hLIVVYJA/FpKVqDQlR4BQzmio4kRF0W5RWscK/AG7vUzBw4SXxZl3JoN6iU+rhdOlBGohXie3pEjWPQZL9uDYm5KsSFwWuwFvA5phynCGEJhlZtuTKa2pw2mBzF20bcnBc0R+2bSr796sYqCsVreV/z6koTFsqhbfXgLlC8fgsvcsr+mMpY3Vbc/LYm++X092NA//oE0pW40BDZ8CF+xQSXYzeN3JWt4H9xZj6cr6SRNxYCFMOAlw4SAxPpbaArQzmqGLPUtQIm0xiY0n9+PA2myIel4nYjCwMXoB9M0xtwVGzAuM2FfcPJQqNl5otS3mh11XObJBOYPtF6I2S6W26gFvPypSSZQW61Jyt+7f2obpquJDMpttWl3Ll4eag1RaQuz9Dg7Y0ZGAXXMgsoYRIB4iJNEUYZTalYLw1ElmPMTaK3JTKPfu6vQYcmvYKPERbwE2+hB6GsZCG+FPsoBna+vhhlvKXhvnGq0CKuTkAiSTjPPQH+eY77bOQziQtX+rGH+0INFBnPe4PXjNj48xSq+1B8SZjzMGkg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(5023799004)(4143699003)(6133799003)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021123027099003)(261021135927099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?QShjJsHOKurLxgJWkNQDUCRPqorTuLUytv96A7jQ2Ow8HzLDcqdsOw30Jl?=
 =?iso-8859-1?Q?6lKn1O1+e2y14ep7gJpaBhc5pKD2RBQwp1wuq55mW3UzuH5WcT55KLgOxT?=
 =?iso-8859-1?Q?Y4ecKNBVFu9TBfqMOO75B/PLTNZnDUyGA8lNZHoQ6BZISfcgkpESCAR8o9?=
 =?iso-8859-1?Q?AV21qzpTrcFdkyTggo721w4S/I9ODZ3xEZHIlhNo8LTsXfkO1+R83icyiz?=
 =?iso-8859-1?Q?fjHpDM4lhigsnh0flUvwSCVqjyTVm/0PYyMGwvWFgI1nfmuGKmQIhz/NGF?=
 =?iso-8859-1?Q?3Xkl4pETHPjxsMe6Mx8Jt2iafQ+bxOm9BQIOjlydOPRuQQ8dYqWp5mMqJZ?=
 =?iso-8859-1?Q?frAmnMd3PjTEicW2rRYhCkcDsZvLlVpBJdkQgKPtjD56BCc1JnmOE2KKFk?=
 =?iso-8859-1?Q?NtTymxcs40w6fz7MfRXkR2OBq0bppVPUxcksn7YwAQ0Q6f0olKo5LF2io2?=
 =?iso-8859-1?Q?YMq2FLE6D2ajt4OG9wTe/M55KmRJQOcxDIXj6OUK0nNMCrH9uSx4FmmYV5?=
 =?iso-8859-1?Q?mQNYMShjBvrQCQ3IS+f++f8xRuFxyuDBA1MUk7kPeib8mNHIo9MY40dm8R?=
 =?iso-8859-1?Q?suKrMDTUQ7mVOnpaHXyeNg+nJEa8ic5m53vAE6DW7LB1bnqVJ4Vs/XT9qZ?=
 =?iso-8859-1?Q?TUhaJKdH7gJkTNDEwSmDUFLReeUnrr81uJ3yd5LFT9CUu1ZPPgaSA6dPnX?=
 =?iso-8859-1?Q?ySL2UOdUZb4pdGy8ajqeALqfPiZm30KwILXXnpckXCkrQf++RgBprcZvd4?=
 =?iso-8859-1?Q?N5xKYs6HHOwvTOVucPpjtk6rBGyKLFniIlhOTK/6AcsQ0o1REaHpiaRMtF?=
 =?iso-8859-1?Q?if5QTaLz/PSWbtc1tVx9hlHxmmVjdBG7XhbINzJ9YDNONpE9g4jUpr+t1u?=
 =?iso-8859-1?Q?JkpGfs7tpJ2L47DXEUubvTDrxUE3+1aRvstqK29nRv27tn7rtlw7dBd8v+?=
 =?iso-8859-1?Q?lptLTnLcfJzhdKLoASilSpYtRkygfTpoIHpSjT0HYC4GlR6rldCtu9/rql?=
 =?iso-8859-1?Q?XSTCTNuryAlV3cr4pVu5Fnq9iEVpvF/7r4eC0FIXcH50mSi4yP7YhLsk8z?=
 =?iso-8859-1?Q?BKxSeE5LOaOMngMSCUblqh+J+6OahYtT4Beame+CBbOb+7AqrrqtNDa8HY?=
 =?iso-8859-1?Q?ohSXrOXycBc+1NPOhBH2ZAF1CFRmPxd04OKpUhqfw9PDIlM8vbtzJmrxHA?=
 =?iso-8859-1?Q?xdZNI/x/C35muBVXiAVt2rHpIh9g8XPEMEzkRV6+M8thyJ+096UXhZZLOi?=
 =?iso-8859-1?Q?92f9f+BQa2tNJ4wBy1sdc8a4ZVvSd+IQFyIKhdG6pwQA9QacCowLD7hfpc?=
 =?iso-8859-1?Q?ziiODVEiNIIyK8PkvaS91SUbb5VXGpm7Bg3/Evd6Iin3//tHALYIvkYYyx?=
 =?iso-8859-1?Q?xss1k1iWRjbXeXBRvCwbzSFB3YGux6IVhj9Jae8BkUqXyvBP4gPb1rJWA3?=
 =?iso-8859-1?Q?ayEgAeoUMFFnAPjabnAKo0zLuyUkwRbfun9lczS5xBLZqsU5PWJhUrf21U?=
 =?iso-8859-1?Q?xB3X6nX+ZaD4OGPt9ujfR0ay9854WEXaHNnytHjDosBuFKu0DNLVJTnykf?=
 =?iso-8859-1?Q?TOr3NDUpA+tPm8YBW5+ktf2tFj1U5gcuyUe8z87lhA0/cV28BnD7usEl2+?=
 =?iso-8859-1?Q?y57wq6EYVWyqgpSsRHlX5VOSmPVVrZsR908NvDiLB7ZjmhB+BJP/0mOF/J?=
 =?iso-8859-1?Q?CSg8iZBIUSVN3/T9Cy0buEWht56OPEQxpBKNkuA8kHpqvAmiDuahjshGdW?=
 =?iso-8859-1?Q?BIOHGBglyvYKz6t1Dw1+ZNn3A+GMd52vo2IdPGoKu6maqr?=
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
	AjF7Zs5QI6ens64v1LPAGzWumArhLIYixCf0f46YfrnoO/Ff/Hty0DFZnAS5LIuch/FYuog6RO3uezYo6yK7WCvlXvSiEa1sS+1vTFYnH3II04MRucviycr6I21DYJFHKiH/UC1YnqQOSNcCRMhfgMoVqMLrKqhuVyT+NlvUT+YXADD6EKYfDnXrH4uxkMeO55SCl/BfKXsr+3ywXfEQV5mkbs+50Dh0qMs/m4RxEgO9G5nNdxFoHDUeSTyN1ctl+kZdfUoysEhGIRzeTSto0SOYgn96/VHard7nkMndurwOnY9GHavcrQYZHeVtHriPd5tX7m6qm5mPIG5/h705PA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae47797d-0255-4913-4a62-08df5d59bdb0
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:53:32.5792
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: S1L90HDigKp54IlGSkkEZEu6PizD3Sb4zpvRBEFxfl5/Q1CL0wESHyyuuJWeFBbQZ7KoQoDSTMaDIFoPPU7uBA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR20MB4901
X-MDID: 1797634416-2QNsQsVRPM7u
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;ut7;1797634416;2QNsQsVRPM7u;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Sun, 13 Dec 2026 01:10:51 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	rc =3D sit9531x_write_u8(sitdev, force_reg, val & ~BIT(pair));=0A=
> > +	if (rc)=0A=
> > +		return rc;=0A=
> > +=0A=
> > +	ref->enabled =3D true;=0A=
> > +	ref->off_pending =3D false;=0A=
>=0A=
> [Severity: Medium]=0A=
> Can a DISCONNECTED then SELECTABLE cycle leave a receiver powered down=0A=
> when the loaded profile had forced it on?=0A=
>=0A=
> sit9531x_ref_state_fetch() treats FORCE=3D1/STATE=3D1 as an enabled,=0A=
> forced-on lane, so a profile can force a receiver on over a base=0A=
> configuration that keeps it off.=0A=
>=0A=
> sit9531x_input_disable() clears STATE and sets FORCE, and the original=0A=
> bits are not saved. sit9531x_input_enable() then clears only FORCE,=0A=
> leaves STATE at 0, and sets ref->enabled =3D true unconditionally. The la=
ne=0A=
> then follows the base configuration, which is off, but the request still=
=0A=
> returns success.=0A=
>=0A=
> The poll also reads FORCE=3D0 as enabled. So the if (!ref->enabled) check=
 in=0A=
> the SELECTABLE branch of sit9531x_dpll_input_pin_state_on_dpll_set() neve=
r=0A=
> retries, and the pin stays SELECTABLE on an unpowered receiver.=0A=
>=0A=
> The output Hi-Z path records the profile's override in hiz_mask/hiz_state=
=0A=
> and restores it. Could the input path save and restore the original=0A=
> FORCE/STATE bits in the same way?=0A=
=0A=
Fixed: the profile's force-on is recorded and restored by the enable. In=0A=
v19 a disable whose reads fail leaves the record as it was.=0A=
=0A=
> > +	}=0A=
> > +	/* A latch starts a new acquisition; see sit9531x_reselect(). */=0A=
> > +	if (!prg_rc) {=0A=
> > +		chan->tracked =3D false;=0A=
> > +		chan->stall_polls =3D 0;=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> SIT9531X_REG_GLOBAL_UPDATE is the page-0 copy of PRG_Directives, which is=
=0A=
> not scoped to one PLL. The priority blocks and CLK_ACTIVESEL nibbles of=
=0A=
> all four PLLs share Page 1. Does a latch issued for one PLL also re-apply=
=0A=
> the tables and active selections of the other three?=0A=
>=0A=
> sit9531x_prio_table_commit() forces holdover only on pll_idx, and resets=
=0A=
> tracked/stall_polls only for pll_idx.=0A=
>=0A=
> The comments in the driver say "A latch starts a new acquisition", and=0A=
> that the selection register does not change on a fallback. Under that=0A=
> model, a latch for PLL A could restart acquisition on PLL B, or move it=
=0A=
> back to the source its nibble still names, with no forced holdover around=
=0A=
> it.=0A=
>=0A=
> This latch is not limited to user requests. sit9531x_reselect() issues it=
:=0A=
>=0A=
> - after probe and resume=0A=
> - when a PLL is found frozen after tracking=0A=
> - every 10 s (doubling to 640 s) while one PLL stays frozen with a live=
=0A=
>   listed source=0A=
>=0A=
> Could one stalled PLL disturb the outputs of the other PLLs again and=0A=
> again this way?=0A=
=0A=
The latch is the table update of the documented input_priority_sel()=0A=
procedure, which issues the same page-0 write for a change to one PLL's=0A=
table. A PLL whose table is part written keeps its forced holdover until=0A=
the write-back of its own table latches; the comment above the reset of=0A=
tracked and stall_polls says so.=0A=
=0A=
> > +		if (ref->pll_mask)=0A=
> > +			ref->off_pending =3D false;=0A=
> > +		else=0A=
> > +			sit9531x_input_disable(sitdev, i);=0A=
> > +	}=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> Does sit9531x_input_off_retry() run too early here?=0A=
>=0A=
> It uses ref->pll_mask to decide whether to drop off_pending or force=0A=
> the receiver off. In sit9531x_dev_chan_states_update() it runs before=0A=
> sit9531x_table_back_retry(), sit9531x_chan_state_fetch() and=0A=
> sit9531x_ref_pll_mask_rebuild(), so it sees the claims from the=0A=
> previous poll or from resume.=0A=
>=0A=
> sit9531x_dev_stop() does it the other way round. It rebuilds first=0A=
> and retries after, with a comment saying the tables give the receiver=0A=
> claims.=0A=
>=0A=
> One way to hit it:=0A=
>=0A=
> - a DISCONNECTED request drops the last claim on an input and=0A=
>   sit9531x_input_disable() fails, leaving off_pending set=0A=
> - over suspend the part reloads a profile that lists the input=0A=
> - on resume sit9531x_chan_state_fetch() fails for that PLL, so its=0A=
>   prio_mask is stale and sit9531x_ref_pll_mask_rebuild() leaves=0A=
>   pll_mask at 0=0A=
> - the poll queued from resume forces the receiver off, and only=0A=
>   afterwards reads the reloaded table and rebuilds the claim=0A=
>=0A=
> The same ordering problem shows up with a table rewritten outside the=0A=
> driver, or with a manual PLL whose manual_ref moves to the input in=0A=
> sit9531x_chan_state_fetch().=0A=
>=0A=
> Nothing turns the receiver back on after that, so the input is=0A=
> reported SELECTABLE on a receiver that is off. Could the retry move=0A=
> after sit9531x_ref_pll_mask_rebuild()? Should it also be skipped on a=0A=
> poll where any PLL's state read failed?=0A=
=0A=
Fixed in v19: the receiver retry runs after the claims are rebuilt, and=0A=
not while a table is stale.=0A=
=0A=
> [Severity: Medium]=0A=
> What happens to the N-lane pin of a pair that resume finds switched=0A=
> from single-ended to differential?=0A=
>=0A=
> If CLKINk is single-ended at probe, both the P lane (index 2k) and=0A=
> the N lane (index 2k + 1) are registered with=0A=
> sit9531x_dpll_input_pin_ops. On resume sit9531x_input_mode_fetch()=0A=
> sets sig_mode to SIT9531X_MODE_DE on both lanes. The warning says the=0A=
> pins stay as registered, so the N-lane pin keeps taking requests.=0A=
>=0A=
> For that pin hw_src is the N-lane code, but=0A=
> sit9531x_input_prio_present() and sit9531x_input_prio_remove()=0A=
> canonicalize it to the P lane. A DISCONNECTED request on the N pin=0A=
> therefore removes the pair's P-lane entry from this PLL's table.=0A=
>=0A=
> ref, however, is &sitdev->ref[2k + 1]. sit9531x_ref_pll_mask_rebuild()=0A=
> records the claims of a DE pair on ref[2k] only, so=0A=
> ref[2k + 1].pll_mask is empty whatever the other PLLs list.=0A=
> sit9531x_input_disable(sitdev, 2k + 1) then runs, and=0A=
> sit9531x_input_get_regs() resolves it to the DE FORCE/STATE bits of=0A=
> the pair. That powers down the shared receiver under every other PLL=0A=
> that still lists the input.=0A=
>=0A=
> SELECTABLE has the mirror problem:=0A=
>=0A=
> - the P-lane entry is added, but the claim goes into=0A=
>   ref[2k + 1].pll_mask=0A=
> - if off_pending is set on ref[2k + 1], sit9531x_input_off_retry()=0A=
>   turns the pair off on the next poll for the same reason=0A=
>=0A=
> On top of that, sit9531x_dpll_selection_state_get() tests the=0A=
> uncanonicalized N-lane bit. The getter reports DISCONNECTED while the=0A=
> setter acts on the P-lane entry.=0A=
>=0A=
> The manual_input change across resume is refused here explicitly.=0A=
> Could an N-lane pin whose pair is now differential be refused in the=0A=
> same way? Or should ref be taken from the canonical lane?=0A=
=0A=
Fixed in v19: an N-lane pin whose pair is now differential refuses=0A=
requests.=0A=
=0A=
> [Severity: Medium]=0A=
> A PLL can gain a claim on an input whose receiver this driver already=0A=
> forced off. In that case only off_pending is dropped here. Is anything=0A=
> re-enabling the receiver?=0A=
>=0A=
> sit9531x_input_enable() is called only from the SELECTABLE branch of=0A=
> sit9531x_dpll_input_pin_state_on_dpll_set(), and that function refuses=0A=
> PLLs on manual input select.=0A=
>=0A=
> sit9531x_ref_pll_mask_rebuild() adds claims from the cached tables and=0A=
> from sit9531x_manual_claims_add() on every poll, on resume and at removal=
.=0A=
> For example:=0A=
>=0A=
>   DISCONNECTED on the only PLL listing input X=0A=
>     sit9531x_input_disable()          FORCE=3D1, STATE=3D0=0A=
>=0A=
>   the table is then rewritten outside the driver to list X, or resume=0A=
>   finds a PLL on manual select (manual_any claims every input)=0A=
>     sit9531x_ref_pll_mask_rebuild()   X gets a pll_mask bit=0A=
>     sit9531x_input_off_retry()        off_pending =3D false only=0A=
>=0A=
> The pin is then reported SELECTABLE, or the manual PLL can switch to it,=
=0A=
> while its receiver stays forced off. Rebinding does not recover it, since=
=0A=
> probe reads FORCE=3D1/STATE=3D0 as disabled.=0A=
>=0A=
> The commit message says a receiver "is powered down while no PLL may=0A=
> select its input". Should the receiver also be re-enabled when a claim=0A=
> comes back?=0A=
=0A=
Fixed in v19: a receiver the driver turned off comes back on when a PLL=0A=
claims its input, and the commit message says so.=0A=
=0A=
> > +		if (ho & BIT(SIT9531X_PLL_HO_FORCE_BIT)) {=0A=
> > +			chan->reselect_armed =3D false;=0A=
> > +			chan->live_top =3D top;=0A=
> > +			return;=0A=
> > +		}=0A=
> > +	}=0A=
>=0A=
> [Severity: Medium]=0A=
> Can the stall re-select get stuck for good once stall_shift reaches=0A=
> SIT9531X_RESELECT_STALL_SHIFT_MAX?=0A=
>=0A=
> While something other than the driver holds the HO_CTRL force bit, each=
=0A=
> armed re-select ends here without a latch, so stall_polls is not reset.=
=0A=
> Below the max shift this is harmless, because stall doubles and counting=
=0A=
> resumes.=0A=
>=0A=
> At shift 6, though, stall stays at 20 << 6 =3D 1280. Once stall_polls=0A=
> reaches 1280, this guard is false on every later poll:=0A=
>=0A=
>     chan->stall_polls < stall && ++chan->stall_polls =3D=3D stall=0A=
>=0A=
> That takes about 640 s under a foreign forced holdover.=0A=
>=0A=
> Suppose the foreign holdover is then released and the PLL stays frozen=0A=
> with the same best live source. The not-armed branch also returns early:=
=0A=
>=0A=
>     if (top =3D=3D chan->live_top)=0A=
>         return;=0A=
>=0A=
> Does that leave the PLL in holdover with a live listed source until=0A=
> live_top changes, the PLL is seen tracking, the table changes or the=0A=
> system resumes?=0A=
=0A=
Fixed in v19: at the longest interval the count starts again.=0A=
=0A=
> >  static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops =3D {=0A=
> >  	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
> > +	.state_on_dpll_get	=3D sit9531x_dpll_input_pin_state_on_dpll_get,=0A=
> > +	.state_on_dpll_set	=3D sit9531x_dpll_input_pin_state_on_dpll_set,=0A=
> > +	.operstate_on_dpll_get	=3D sit9531x_dpll_input_pin_operstate_on_dpll_=
get,=0A=
>=0A=
> [Severity: Medium]=0A=
> The commit message covers pin state, table writes, receiver gating and=0A=
> re-selection. This patch also makes several user-visible changes that it=
=0A=
> does not mention:=0A=
>=0A=
> - operstate_on_dpll_get is added to both input pin ops tables. It reports=
=0A=
>   ACTIVE/NO_SIGNAL/QUAL_FAILED/STANDBY from the newly read clock monitors=
=0A=
>   (sit9531x_input_mon_fetch()), and sit9531x_dpll_changes_check() now=0A=
>   notifies on operstate changes. Together this exposes=0A=
>   DPLL_A_PIN_OPERSTATE on every input pin.=0A=
>=0A=
> - sit9531x_dpll_frozen_status() now reports DPLL_LOCK_STATUS_UNLOCKED=0A=
>   instead of DPLL_LOCK_STATUS_HOLDOVER for a frozen PLL whose table is=0A=
>   empty and whose holdover memory is invalid. This includes a profile=0A=
>   that ships an empty table, not only a table the driver emptied.=0A=
>=0A=
> - sit9531x_dev_periodic_work() stretches the poll period up to 4 s via=0A=
>   poll_fails after polls that get no answer.=0A=
>=0A=
> - sit9531x_precious_reg() marks offset 0xD0 precious on every page of=0A=
>   the regmap window.=0A=
>=0A=
> - sit9531x_pin_nodes_check() adds probe warnings for firmware pin nodes=
=0A=
>   that are ignored.=0A=
>=0A=
> Could the commit message describe these? Alternatively, could the=0A=
> uAPI-visible ones, operstate and the lock status change, go in their own=
=0A=
> patches?=0A=
=0A=
The v19 message names operstate, the lock-status rule, the poll=0A=
back-off, the pin-node warnings, the debugfs exclusion and the receiver=0A=
handling.=0A=
=0A=
> > - * and holdover-valid (PLL page reg 0x06).=0A=
> > + * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (re=
g 0x0A),=0A=
> > + * holdover-valid (PLL page reg 0x06) and priority table.=0A=
> >   */=0A=
> >  static int=0A=
> >  sit9531x_dpll_lock_status_get(const struct dpll_device *dpll, void *dp=
ll_priv,=0A=
>=0A=
> [Severity: Medium]=0A=
> Should this test be limited to PLLs that select by priority?=0A=
>=0A=
> A PLL with chan->manual_input set does not use its table.=0A=
> sit9531x_ref_pll_mask_rebuild(), sit9531x_reselect() and=0A=
> sit9531x_dpll_selection_state_get() all skip it. The driver also never=0A=
> writes that table or keeps forced holdover for it.=0A=
>=0A=
> sit9531x_dpll_frozen_status() checks prio_mask regardless, and both=0A=
> frozen branches of sit9531x_dpll_lock_status_get() call it. Take a=0A=
> manual PLL with ho_freeze set and ho_valid clear:=0A=
>=0A=
> - if its unused Page 1 table happens to be empty, it reports=0A=
>   DPLL_LOCK_STATUS_UNLOCKED=0A=
> - if that table happens to list anything, it reports=0A=
>   DPLL_LOCK_STATUS_HOLDOVER=0A=
>=0A=
> The reported lock status then depends on registers that PLL never=0A=
> reads.=0A=
>=0A=
> Would gating this on !chan->manual_input be enough? Or is=0A=
> chan->ho_kept, which records the driver's own forced holdover for an=0A=
> empty table, the condition this is meant to express?=0A=
=0A=
Fixed in v19: the table of a PLL in manual mode is not used for the=0A=
status.=0A=
=0A=
> > +		chan->stale =3D true;=0A=
> > +=0A=
> > +	return rc;=0A=
> >  }=0A=
> >  =0A=
> >  /* Caller must hold sitdev->multiop_lock. */=0A=
>=0A=
> [Severity: Medium]=0A=
> Is reselect_armed meant to survive a latch made for another reason?=0A=
>=0A=
> sit9531x_reselect_arm() arms every PLL at probe and on resume.=0A=
> sit9531x_reselect() returns before it looks at reselect_armed for a=0A=
> PLL that is inactive, in free-run, has an empty table, or has a=0A=
> write-back or release pending. Such a PLL stays armed.=0A=
>=0A=
> Suppose userspace then makes an input SELECTABLE on it.=0A=
> sit9531x_prio_table_commit() forces holdover, writes the table and=0A=
> the active selection, latches, and resets tracked, stall_polls and=0A=
> live_top. It leaves reselect_armed set.=0A=
>=0A=
> On the next poll the PLL can still be frozen while it acquires the=0A=
> new source. sit9531x_reselect() then sees it armed with a live top=0A=
> and calls sit9531x_prio_table_commit() again on the same table. That=0A=
> results in:=0A=
>=0A=
> - a second 10 ms forced holdover under multiop_lock=0A=
> - a second latch that restarts the acquisition the request just=0A=
>   started=0A=
> - a "re-selecting, a source is back" message for a source that never=0A=
>   went away=0A=
>=0A=
> A successful latch already does the re-select. Should=0A=
> sit9531x_prio_table_commit() clear reselect_armed when the latch=0A=
> succeeds?=0A=
=0A=
Fixed in v19: a latch disarms the re-select.=0A=
