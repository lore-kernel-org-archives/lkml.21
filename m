Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634788;
	b=JoLboFyz5PhB+Zl1RrSAOW5q1WIRpiYyjuCtCA/FYY2taRUyUucpxtLZigQkTknVRSSU
	 Vr9nJtEuF240DR6D5OMiRloCPWr2gYIDwwyPlp7bLIThyMfoI7pIfDU46MA72vz5/2mUp
	 590YIKe80nK7ea+0Mcwm7Yl4GAq+GpDaKJpBTzPe6DfcFd3E/+UmUkaAeqlu510BT6Xaw
	 S4gGeFuIsk/ejwi9JyMdTUB/IIM6KDm0RpMRVgF8ZpicBCHDf28gFnSTG+952RrN9ESK8
	 6xauMjpVFrM8tiFyvFGbMnmN5C7RkexQHbzXVvekjBd2KUqABXcjeq3zNn4LucQ+LBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634788;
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
	bh=GsHy9DrWJnlKFs0heDT9A7XN5f3WqkFmxJZsIxyUx7I=;
	b=kVMBowOIn5K4aWBjUUGHsqE8yZxtgxQcKsLq7dQhTQBzaUizZRRKhVp4TSBz77V9KNS4
	 XRzoU2yEafm5M0EC37Mj2rkDQ5AjJwahdMLEAOVN9NA/MCYWn6bt1MwlVel2o0xNH3q1y
	 QRlBPVpwf+ciBmMScFr0nNIWZ5/BX0asB+YsQoL1otFuGjJihy4dMV1GkX0iX+erRmUZl
	 Q4I5C34neFGt4s/p8IPwRolvGjhIWJFRtP2AOXW0yqyq6psF9zerfmdaYb2Iynib3nzEY
	 mkIWOyXlboOqZKfIuZ3FclXrQVnPjtwqpgJ0B5phDWOSxaqPNVhCjJbRG2F3KDci6gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=fm64rGfs;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=OSHt+vEU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F0460A5BE8;
	Fri, 18 Dec 2026 22:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F0460A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=fm64rGfs;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=OSHt+vEU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=GsHy9DrWJnlKFs0heDT9A7XN5f3WqkFmxJZsIxyUx7I=;
 b=fm64rGfsE2dED9J4nLvttTRH0sREFPK2rAA5JL3jzuTSYvpuRAlEkOnGmaRPRJo9b341Uio/8vgNfhSEtejnxyBbPkf9z21QAd54matd7P8NsSpim0+OCh1VKbmS+9G6HbqKHT9CGjtmIDvkgv3CXMMhj6oeceTfeRZD2BXCOUO5khCM+8+Tc14OBNrnLDrseGEhlub1pcmWgfprV+5Cu/v0viTUbcAvfyRwqZ2+022ueLiI564qyGwP/N730swW4POUCG1rCirlvRR6J7xABeTVubBEM/EL+8YK10+zGunqtxEVtro7OAssmdvyScRSIRYfmguOygxU7RlWvIYIKQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11021077.outbound.protection.outlook.com [52.101.52.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 3C36F8007A;
	Fri, 18 Dec 2026 22:59:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SFkbdciYhqv7tavM8nNhlVE0264uqbDVaVQT/PRtaLN6D2wu/yCuRnqu3pQWN87BlgCwayAGSxqL7yGuXzEnmkUxryzTbI+ry6foQx40L7KmM2YNbCDipRRbri3Y+sGfPTwoFbBQhh3skrkvX/D5hVhVDJM3SgAfdrzkvaoZ7AYuF+RYS7D9e38NPEBGLkhr/anMYc+GuScj2yRrMYu4dSJawqTUAd9CmH5SyfLBOghInDZ9tK/ls/9FIQpP4NF6+YIrvZE+To1OE62rYz8sJNgtAATiurjlK9E0klLenItCV88n59Ny4Yx83BouRdDTfa0AxgnEURP5138CpexUgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GsHy9DrWJnlKFs0heDT9A7XN5f3WqkFmxJZsIxyUx7I=;
 b=FEMJIoiTmRGzdpB35jL8ah4kU/Yqgp4WFKQD6/+1zCYoARrx6ti0Od46MOLTj81bJOVZjwWXFkV5uh8HWXVCQlLgLgZkug+53MXA4PN0VHfCXDxR9TgBnWt+Guh+Sh0ch2NfNU6KPBcvGSnz50QFT2/DX3JVL1sXeDueOMw+OdpEXXACMbIH+oYKknytDFK7YWmOT5vU7n5GXHUX1mr9rKSO/Wnq0qNX2F2ydOHbA+dwr5PQDGmygj0B6nCEB2jJpHNLAJ9m6xvZRDqv3UFKIFpSChuWjlWFXNrO0tubUP50X9epRTNK4Z+g/CrWAK6iPWwUX2ZEaervZpPgDCNlsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GsHy9DrWJnlKFs0heDT9A7XN5f3WqkFmxJZsIxyUx7I=;
 b=OSHt+vEUSoLiByYnXBTT9SkfhYMW92GOKGToKWFPKm5lBVfqBy3Zb1SsqxQUYflhQpUHLfO/C5WlqbPFeEZ6+4wSFxFVqdE75YaFP9Dbvm/iuJMMmXdU6Q6j0na6F5ZUOQVKMhYO9TSXsFy49Nr7xTu19Lb3vKjOiRrkR6nmdatHnseeAA6HaTQiDQcln00bxP1E9FqogpjYmh48wZ5MrfSI1eytPbQI1zc6+O3OpOdcsaNndehRrAsoiL0S8VAOzlASBkaOw0aSF/+pRDGCAQ/nwXZ/Ty02kVkOxmKT+BgrOvOhApgEKXIlZDj85/05MLi9VBUaRt+9uloExfX57w==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:42 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:42 +0000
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
Subject: [PATCH net-next v19 13/13] dpll: sit9531x: model the inter-PLL sync
 line as a pair of pins
Thread-Topic: [PATCH net-next v19 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
Thread-Index: AQHdj0NycIel6fNefkyGrespLEQv7g==
Date: Fri, 18 Dec 2026 22:59:33 +0000
Message-ID: <20261218225925.63198-14-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: 49221898-95b6-4625-eb61-08df5d5a9a68
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261021133027099003|261021123027099003|261022075727099003|261021135927099003|261022115727099003|261102123227099003|261022105027099003|261026135527099003|261021130227099003|261022113327099003|261009223027099003|261026130827099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 lC6GoEAqoocnJkfmKoWfevk20gPZ3/Nb+Bq2urBPEtwFgt/jtjjvS8roktrKTpfw/2Z34+QVXAkU7FkrRW74TM16lbJtAdDdEz222KbAlaha8Rnhnj0FdaPpc9K2ZLCC/uJlMUGogZanM2kFUkV5BL4L/S57flxHYIT0zJg/kiHhHwFy1XzIHo2ta3RSOkjXzp7U86YHbsS121YsMcQqHpHgVE2qh+dmhZ7s0wSw6PTYuAIMq/FrsTKlfLTjqH/lfBNJIVpZY/UrbXIMsQiAnpnT6P4Ve8wiyJy1CZOzlisMrKkE/tV7m7kWttjbt+jE6NAHzBRwhN+iSakBYAjW1GroxoQ2grKP+DcD0dY+5Hm5FbATwjOyZj6A5irr53ZKBShDjGfd/PWnQm5beEAWtH0zhceO/elZR8okreWkoFtD5+ePR7HXiSICRnj+jSDBW+W/KccgJy7dq2S7rbh423krdQ7iFgbRbmU068oCSpL82jLK2CKitpcA+/Di2uZu/tXqg8jEyf3nv68JJf3NHwKbC/e4qnaB1rfigdke7LRTwrvSSNSZAnuIj0q+ndXnmJ35eDfkkbyYPDRjp0G86o2AoY9fvaQ7ZdnN/XDmcqa0NiwaqUw7tdSeqkpxylwqG4zLT2TxqzmsmliByzBKamKIKKHtuRVXe6kBBc8q38Eh+XMvuD6+X0I6bbxhZwwshXOV+qiwzHmtICafRMjm2aVf/ouvmuNzURxHaoanZZM=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021135927099003)(261022115727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021130227099003)(261022113327099003)(261009223027099003)(261026130827099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?EFqHOzimhpvXF9gnhCwNLYc1GH7dHAdGiRL5WS1CuJlYt67an9dIHli27I?=
 =?iso-8859-1?Q?NpT3H80JEz2R/+X3dDKZi/qwFp93Qt1+WTAKOi3AlOOGrKboQu5qYh7/ey?=
 =?iso-8859-1?Q?HXcgD11nT1ZQsVSmjsB6ng0xi20m26cY2QwaXYk69J8QLuXL786SfvuLXq?=
 =?iso-8859-1?Q?ODUPolDj8Sl+AVdEou+2ErQK9yTMVi7NPGX+4xF6XQk8xMf/FhPIPRvmyP?=
 =?iso-8859-1?Q?y9sXzlZ7hClA4ULedlMoI1e1qB1toTvmBRIp0GHEJum/Si87ozMURc49DM?=
 =?iso-8859-1?Q?MXMofaqq3quyJtT4OoI5lqkuQ3HehRl3ajYqoVD0XRnfzgjSFPEj+3R303?=
 =?iso-8859-1?Q?V8wtDYvAxIY1xzQNqVtgX01AfobJybEVwfzZ0Y11s8YOIZYOzGjHkJx34T?=
 =?iso-8859-1?Q?zPtEeVHjJYUs5jLHCAYqjTLX6NECMOOkMVfwCUpxRgIpzOnZy+QS0hvwiZ?=
 =?iso-8859-1?Q?YWPl5mdEtBqTdXRhpXQ0pcIpsyZ85iAvI7228r5CtYfWvge2JT1dthFIPO?=
 =?iso-8859-1?Q?uFzpSUmn2tPfNAzcLppNfDXEptCSiq/U5ToQ6pGYq88aDqdmKNa8yLfpuq?=
 =?iso-8859-1?Q?rtDmD2YgdmfDOr/IQNxXOM4ZqHL1gdm0UaRz+d6GKHIF7nTIhRN/K5dtKC?=
 =?iso-8859-1?Q?ylG24SasRFIWAmVmld4ORV0ub5fyLVrMVJWFBVwTuUW1w71d1uzA9uGG0e?=
 =?iso-8859-1?Q?tAibox3VjWPuDlPcVSNgsCKRvIMdP6GHJD1DAphPuxxZzH4jWUDS5LdURL?=
 =?iso-8859-1?Q?JewcZOkeC7mVCqf5leQd3eizKDKhPlEEY7dGRfdxAqfC1tvggXiiHe1Pjq?=
 =?iso-8859-1?Q?Dm/CajbJrQ0GgD7MGRzNoF5ms/mjozB9cmn4wxGXN6O2f9ffXlI620ITrK?=
 =?iso-8859-1?Q?v7tUpBKGFfe/NvZlU3DGaaZdaRAy9GOQgkz/jCt/5Biv9tkxXVm7MOX8Xl?=
 =?iso-8859-1?Q?07VCiXdmfCyx6AtKm+Tgm9MtG+bpSKhXl19SNpvLtnqN3Cxy5FguPQeWe2?=
 =?iso-8859-1?Q?w9STB5761dwI0REPVKZskgVW4b/cTf+Pe9kUp6IO0b2La5cafmOUgsXLZm?=
 =?iso-8859-1?Q?1KVS3DGzzgx3QZqxcjvjmdLmdqkzopA8/XcYByLTEscKddlX3FFjm4o+Ng?=
 =?iso-8859-1?Q?PT/2JUdD5n5VcxheH2k3BoTTJYSs9VmM9zzOn8qfYLl8JIznces9ouvX5K?=
 =?iso-8859-1?Q?5WbUH+ZLJrRgW2QhPrZsb1hLbOSwsv5iQH4e3SaKstf3VkuLBUySXqzKY6?=
 =?iso-8859-1?Q?G0QI4HkOpHoAlx3oc6AUnwRHHCdDPG7SL4nykYlcPyhDdnjgEsRmJYm1pX?=
 =?iso-8859-1?Q?sFfNv6Cr20Ti1x0jAsGARfH62lj3tbKdVzpc2Dv/I5BFvgzPR2KBFShOU6?=
 =?iso-8859-1?Q?vfCTX/rx4VlaoJ0Q6aHIA/1EpiWqPmVGq6cN4LRpdRtlaSpFJySI2Q2F+3?=
 =?iso-8859-1?Q?56e+KrouNsQINo6Y0KkPHa3OlCanglDiHYgy4x+Z2bgJXmpPXz/hH99/9F?=
 =?iso-8859-1?Q?ryeNLrXw5bCLdhCx1S9rMj+Q13h89RKlc4AqJgSq8/OpT1szc8B2Knr6yZ?=
 =?iso-8859-1?Q?6GK/aZ9q2SSSNQDSb1oQG4BCAzAYCb8kwUBzZKF/5htbeG/R8YceD5tLED?=
 =?iso-8859-1?Q?ESAWuUgXIBj/yDJOiRqKfgvS4oD6LyzmSZvy9IYlqdGvNE5z17BCLNC2dj?=
 =?iso-8859-1?Q?df5WMiI7aZrvqBeGwhII2iw3+pTMKGubvcBsOCXuTOzKQladm7DO7R/05h?=
 =?iso-8859-1?Q?l00Mk7+j5b+FPxWvwzp9VJ3rirT7UzQtiaELemf/pImyHq?=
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
	gix9QJIcAWobb7JlZ5vxtqGauWTdWvGHMNbWgsaU+Ut/Nt98xkpmTZgCa932Ek26vvEwTnVsZyC8pfOv8WE82YVeylrErOMNR+7lTURLnit3frclpM7lbJV3MIDKg2mtESxgg83WxOyeh4e0jVqPOgpmiJe1V0BBq5hmtYLjcdguSnvEbar+qbsJHzVeW+TTV3pb5cLmk2qWdYDYYsHfv+zJcIOVdshmDJD78KNEq1OOJkj8lQk8fnv1c6h6RtHwLU8xcOU7HqIh2nrqSVTfiQe6oKFfTq/SDm6e0FnSnpMiQF3RULrzFZs431GATp5VM1WOOS8PiBT3oXCzxumzbQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 49221898-95b6-4625-eb61-08df5d5a9a68
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:33.6608
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sKebXt3lc8QN9fmlCaxC7XK45FlIMKLEO3H7Tz4HPvnYADb69v/4o/QauOooBqHV384WiMZrc1Do2canZ7hwQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634785-7seY2M9KTsJU
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634785;7seY2M9KTsJU;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
The part has an internal line by which PLLB drives the other PLLs as a=0A=
reference. Model it as two pins, as zl3073x does for outputs: a source=0A=
pin on PLLB and an input pin on the other PLLs. Both are INT_OSCILLATOR,=0A=
the uAPI type for a clock made inside the device other than an NCO.=0A=
=0A=
The line needs a divider on PLLB's EXT page, absent from the eFuse, and=0A=
a global enable on page 0. A connect sets the enable, then writes the=0A=
divider under the debug key; a disconnect clears the enable and writes=0A=
the disable pattern. The enable over other page content, or clear over=0A=
the whole pattern, is a partial source, taken as driven only by a PLL=0A=
locked to it. PLLB's table listing INTSYNC is logged as a profile error;=0A=
the next write drops it.=0A=
=0A=
Resume reads the line owner, output rates and delays again, keeps the=0A=
Hi-Z record of an unconfirmed mute and notifies the output pins that=0A=
changed, through the poll if unread. A pending write stays, as the=0A=
driver cannot tell whether the part kept its power; a table write-back=0A=
or holdover release is dropped once its forced holdover is found=0A=
cleared.=0A=
=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 drivers/dpll/sit9531x/core.c | 735 ++++++++++++++++++++++++++++++++++-=0A=
 drivers/dpll/sit9531x/core.h |  46 ++-=0A=
 drivers/dpll/sit9531x/dpll.c | 405 +++++++++++++++++--=0A=
 drivers/dpll/sit9531x/regs.h |  11 +=0A=
 4 files changed, 1150 insertions(+), 47 deletions(-)=0A=
=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
index 51b3730d625b..934f2a949d3a 100644=0A=
--- a/drivers/dpll/sit9531x/core.c=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -981,6 +981,8 @@ static bool sit9531x_prio_src_live(const struct sit9531=
x_dev *sitdev, u8 src)=0A=
 {=0A=
 	u8 index =3D sit9531x_hw_src_input(src);=0A=
 =0A=
+	if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
+		return sit9531x_intsync_driven(sitdev);=0A=
 	if (index >=3D sitdev->info->num_inputs)=0A=
 		return true;=0A=
 =0A=
@@ -1147,7 +1149,10 @@ static void sit9531x_prio_mask_build(struct sit9531x=
_dev *sitdev, u8 pll_idx,=0A=
 		src &=3D SIT9531X_PRIO_NIBBLE_MASK;=0A=
 		chan->prio_srcs[slot] =3D src;=0A=
 		src_canon =3D sit9531x_prio_src_canon(sitdev, src);=0A=
-		if (!sit9531x_prio_src_usable(src))=0A=
+		/* INTSYNC in the table of PLLB, which generates it: not used */=0A=
+		if (!sit9531x_prio_src_usable(src) ||=0A=
+		    (pll_idx =3D=3D SIT9531X_INTSYNC_SRC_PLL &&=0A=
+		     src =3D=3D SIT9531X_PRIO_SRC_INTSYNC))=0A=
 			continue;=0A=
 =0A=
 		mask |=3D BIT(src_canon);=0A=
@@ -1249,6 +1254,18 @@ static u8 sit9531x_prio_activesel_pick(struct sit953=
1x_dev *sitdev,=0A=
 	return srcs[0];=0A=
 }=0A=
 =0A=
+static bool sit9531x_prio_table_lists_intsync(const u8 *srcs)=0A=
+{=0A=
+	u8 slot;=0A=
+=0A=
+	for (slot =3D 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++)=0A=
+		if ((srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK) =3D=3D=0A=
+		    SIT9531X_PRIO_SRC_INTSYNC)=0A=
+			return true;=0A=
+=0A=
+	return false;=0A=
+}=0A=
+=0A=
 /*=0A=
  * Write a PLL's priority table as input_priority_sel() does, for any chan=
ge,=0A=
  * one that keeps the routed source too: force holdover (PLL reg 0x6F bit =
4),=0A=
@@ -1273,6 +1290,11 @@ static int sit9531x_prio_table_commit(struct sit9531=
x_dev *sitdev, u8 pll_idx,=0A=
 		if (sit9531x_prio_src_usable(srcs[slot]))=0A=
 			empty =3D false;=0A=
 =0A=
+	if (sitdev->intsync_stale &&=0A=
+	    (sit9531x_prio_table_lists_intsync(srcs) ||=0A=
+	     sit9531x_prio_table_lists_intsync(chan->prio_srcs)))=0A=
+		sit9531x_intsync_refresh(sitdev);=0A=
+=0A=
 	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,=0A=
 	       sizeof(back));=0A=
 =0A=
@@ -2905,6 +2927,545 @@ static int sit9531x_clear_notifications(struct sit9=
531x_dev *sitdev,=0A=
 	return 0;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Close the debug window on a PLL's EXT page; the key opens every debug=
=0A=
+ * register on the page while it holds the unlock value.=0A=
+ */=0A=
+static int sit9531x_intsync_debug_lock(struct sit9531x_dev *sitdev, u8 pll=
)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_write_close(sitdev,=0A=
+				  SIT9531X_REG(SIT9531X_PLL_EXT_PAGE(pll),=0A=
+					       SIT9531X_PLL_REG_DEBUG),=0A=
+				  SIT9531X_PLL_DEBUG_LOCK);=0A=
+	if (rc)=0A=
+		sitdev->intsync_key_pending |=3D BIT(pll);=0A=
+	else=0A=
+		sitdev->intsync_key_pending &=3D ~BIT(pll);=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The bytes Intsync_enable_disable.py writes to the EXT page of PLLB, the=
 only=0A=
+ * PLL that generates INTSYNC: en_val to drive the line, dis_val to stop. =
Each=0A=
+ * register holds only fields of the line's divider, which the eFuse does =
not=0A=
+ * hold, so it is written whole; writing them does not change how PLLB run=
s.=0A=
+ */=0A=
+struct sit9531x_intsync_reg {=0A=
+	u8 offset;=0A=
+	u8 en_val;=0A=
+	u8 dis_val;=0A=
+};=0A=
+=0A=
+static const struct sit9531x_intsync_reg intsync_config[] =3D {=0A=
+	{ 0x2D, 0x02, 0x00 },=0A=
+	{ 0x50, 0x08, 0x00 },=0A=
+	{ 0x51, 0x04, 0x00 },=0A=
+	{ 0x54, 0x02, 0x00 },=0A=
+	{ 0x55, 0x28, 0x20 },=0A=
+	{ 0x5C, 0x0F, 0x00 },=0A=
+	{ 0x5D, 0xFF, 0x00 },=0A=
+	{ 0x6C, 0xDD, 0x00 },=0A=
+};=0A=
+=0A=
+/*=0A=
+ * Read whether every INTSYNC register of an EXT page holds its disable va=
lue=0A=
+ * (@off) or its enable value (@on). The page's debug window must be open.=
=0A=
+ */=0A=
+static int sit9531x_intsync_page_state(struct sit9531x_dev *sitdev,=0A=
+				       u8 ext_page, bool *off, bool *on)=0A=
+{=0A=
+	unsigned int i;=0A=
+	u8 val;=0A=
+	int rc;=0A=
+=0A=
+	*off =3D true;=0A=
+	*on =3D true;=0A=
+	for (i =3D 0; i < ARRAY_SIZE(intsync_config); i++) {=0A=
+		rc =3D sit9531x_read_u8(sitdev,=0A=
+				      SIT9531X_REG(ext_page,=0A=
+						   intsync_config[i].offset),=0A=
+				      &val);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+		if (val !=3D intsync_config[i].dis_val)=0A=
+			*off =3D false;=0A=
+		if (val !=3D intsync_config[i].en_val)=0A=
+			*on =3D false;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * PLLB drives the line with the enable set over the whole enable pattern.=
 The=0A=
+ * enable over other page content, or clear over the pattern, is a partial=
=0A=
+ * source, taken as driven only by a PLL locked to it, also for an active =
pick.=0A=
+ * With neither, no PLL drives it. Caller must hold sitdev->multiop_lock.=
=0A=
+ */=0A=
+int sit9531x_intsync_src_detect(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	const u8 pll =3D SIT9531X_INTSYNC_SRC_PLL;=0A=
+	u8 ext_page =3D SIT9531X_PLL_EXT_PAGE(pll);=0A=
+	bool enabled, off, on;=0A=
+	int rc, ret;=0A=
+	u8 global;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL, &global);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	enabled =3D global & BIT(SIT9531X_INTSYNC_EN_BIT);=0A=
+=0A=
+	/* Open the EXT page's debug window to read the INTSYNC registers */=0A=
+	rc =3D sit9531x_write_u8(sitdev,=0A=
+			       SIT9531X_REG(ext_page, SIT9531X_PLL_REG_DEBUG),=0A=
+			       SIT9531X_PLL_DEBUG_UNLOCK);=0A=
+	if (!rc)=0A=
+		rc =3D sit9531x_intsync_page_state(sitdev, ext_page, &off, &on);=0A=
+	ret =3D sit9531x_intsync_debug_lock(sitdev, pll);=0A=
+	if (!rc)=0A=
+		rc =3D ret;=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	if (!enabled && !on) {=0A=
+		sitdev->intsync_src =3D -1;=0A=
+		sitdev->intsync_partial =3D false;=0A=
+		return 0;=0A=
+	}=0A=
+=0A=
+	sitdev->intsync_src =3D pll;=0A=
+	sitdev->intsync_partial =3D !enabled || !on;=0A=
+	if (sitdev->intsync_partial)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "PLL%c holds an INTSYNC source configuration that is not a defined sou=
rce\n",=0A=
+			 'A' + pll);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/**=0A=
+ * sit9531x_intsync_readback - re-read the sync source record from the par=
t=0A=
+ * @sitdev: device pointer=0A=
+ *=0A=
+ * A page reads the same latched or not, so a recorded partial source is k=
ept=0A=
+ * when the scan finds no source or the whole pattern enabled.=0A=
+ * Caller must hold sitdev->multiop_lock.=0A=
+ *=0A=
+ * Return: 0 on success, <0 on a read error=0A=
+ */=0A=
+int sit9531x_intsync_readback(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	bool partial =3D sitdev->intsync_partial;=0A=
+	s8 src =3D sitdev->intsync_src;=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_intsync_src_detect(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	if (partial && src >=3D 0 &&=0A=
+	    (sitdev->intsync_src < 0 || !sitdev->intsync_partial)) {=0A=
+		sitdev->intsync_src =3D src;=0A=
+		sitdev->intsync_partial =3D true;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/**=0A=
+ * sit9531x_intsync_refresh - re-read a stale sync source record=0A=
+ * @sitdev: device pointer=0A=
+ *=0A=
+ * Caller must hold sitdev->multiop_lock.=0A=
+ *=0A=
+ * Return: 0 when the record is current, <0 when the scan fails=0A=
+ */=0A=
+int sit9531x_intsync_refresh(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	s8 owner;=0A=
+	int rc;=0A=
+=0A=
+	if (!sitdev->intsync_stale)=0A=
+		return 0;=0A=
+=0A=
+	owner =3D sit9531x_intsync_owner(sitdev);=0A=
+	rc =3D sit9531x_intsync_readback(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	sitdev->intsync_stale =3D false;=0A=
+	if (owner !=3D sit9531x_intsync_owner(sitdev))=0A=
+		sitdev->intsync_ntf_pending =3D true;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Check if the inter-PLL sync line carries a signal, from the recorded so=
urce=0A=
+ * or a PLL locked to the line. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+bool sit9531x_intsync_driven(const struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	const struct sit9531x_chan *chan;=0A=
+	u8 pll;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (sitdev->intsync_src >=3D 0 && !sitdev->intsync_partial &&=0A=
+	    !sitdev->intsync_stale)=0A=
+		return true;=0A=
+=0A=
+	for (pll =3D 0; pll < SIT9531X_NUM_PLLS; pll++) {=0A=
+		chan =3D sit9531x_chan_state_get(sitdev, pll);=0A=
+		if (chan->routed_ref =3D=3D SIT9531X_INTSYNC_PIN_ID &&=0A=
+		    chan->locked && !chan->ho_freeze &&=0A=
+		    !chan->stale && !chan->intsync_dropped)=0A=
+			return true;=0A=
+	}=0A=
+=0A=
+	return false;=0A=
+}=0A=
+=0A=
+static int __sit9531x_intsync_disable(struct sit9531x_dev *sitdev,=0A=
+				      u8 src_pll_idx, bool restore,=0A=
+				      bool *owner_kept, bool *touched);=0A=
+=0A=
+/*=0A=
+ * Set the global enable, then latch the INTSYNC source pattern into the P=
LL's=0A=
+ * EXT page, in the order of Intsync_enable_disable.py. A failure writes t=
he=0A=
+ * disable pattern back.=0A=
+ * Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_intsync_enable(struct sit9531x_dev *sitdev, u8 src_pll_idx,=
=0A=
+			    bool *rollback_failed, bool *touched)=0A=
+{=0A=
+	u8 ext_page, val;=0A=
+	int rc, lock_rc;=0A=
+	unsigned int i;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rollback_failed)=0A=
+		*rollback_failed =3D false;=0A=
+	if (touched)=0A=
+		*touched =3D false;=0A=
+	if (src_pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	ext_page =3D SIT9531X_PLL_EXT_PAGE(src_pll_idx);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL, &val);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	if (touched)=0A=
+		*touched =3D true;=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL,=0A=
+			       val | BIT(SIT9531X_INTSYNC_EN_BIT));=0A=
+	if (rc)=0A=
+		goto err_disable;=0A=
+=0A=
+	/* The page-0 small update applies the global enable */=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GLOBAL_UPDATE,=0A=
+			       SIT9531X_SMALL_UPDATE_CMD);=0A=
+	usleep_range(1000, 2000);=0A=
+	if (rc)=0A=
+		goto err_disable;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev,=0A=
+			       SIT9531X_REG(ext_page,=0A=
+					    SIT9531X_PLL_REG_DEBUG),=0A=
+			       SIT9531X_PLL_DEBUG_UNLOCK);=0A=
+	if (rc)=0A=
+		goto relock_err;=0A=
+=0A=
+	for (i =3D 0; i < ARRAY_SIZE(intsync_config); i++) {=0A=
+		rc =3D sit9531x_write_u8(sitdev,=0A=
+				       SIT9531X_REG(ext_page,=0A=
+						    intsync_config[i].offset),=0A=
+				       intsync_config[i].en_val);=0A=
+		if (rc)=0A=
+			goto relock_err;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_pll_small_update(sitdev, src_pll_idx);=0A=
+	if (rc)=0A=
+		goto relock_err;=0A=
+	/* Wait for the small update to take effect before the key closes */=0A=
+	usleep_range(1000, 2000);=0A=
+=0A=
+	lock_rc =3D sit9531x_intsync_debug_lock(sitdev, src_pll_idx);=0A=
+	if (lock_rc)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "PLL%c: INTSYNC pattern written but the debug window was left open: %d=
\n",=0A=
+			 'A' + src_pll_idx, lock_rc);=0A=
+=0A=
+	return 0;=0A=
+=0A=
+relock_err:=0A=
+	sit9531x_intsync_debug_lock(sitdev, src_pll_idx);=0A=
+=0A=
+err_disable:=0A=
+	{=0A=
+		int rollback_rc;=0A=
+=0A=
+		rollback_rc =3D __sit9531x_intsync_disable(sitdev, src_pll_idx,=0A=
+							 false, NULL, NULL);=0A=
+		if (rollback_rc) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "INTSYNC rollback failed after enable error: %d (original %d)\n",=0A=
+				 rollback_rc, rc);=0A=
+			if (rollback_failed)=0A=
+				*rollback_failed =3D true;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static int __sit9531x_intsync_disable(struct sit9531x_dev *sitdev,=0A=
+				      u8 src_pll_idx, bool restore,=0A=
+				      bool *owner_kept, bool *touched)=0A=
+{=0A=
+	bool in_window =3D false, global_done =3D false, was_enabled;=0A=
+	u8 ext_page, val;=0A=
+	int rc, lock_rc;=0A=
+	unsigned int i;=0A=
+=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (owner_kept)=0A=
+		*owner_kept =3D false;=0A=
+	if (touched)=0A=
+		*touched =3D false;=0A=
+	if (src_pll_idx >=3D SIT9531X_NUM_PLLS)=0A=
+		return -EINVAL;=0A=
+=0A=
+	ext_page =3D SIT9531X_PLL_EXT_PAGE(src_pll_idx);=0A=
+=0A=
+	rc =3D sit9531x_read_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL, &val);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	was_enabled =3D val & BIT(SIT9531X_INTSYNC_EN_BIT);=0A=
+	if (touched)=0A=
+		*touched =3D true;=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL,=0A=
+			       val & ~BIT(SIT9531X_INTSYNC_EN_BIT));=0A=
+	if (rc) {=0A=
+		int ret =3D 0;=0A=
+=0A=
+		/*=0A=
+		 * The write may have reached the register, where the next=0A=
+		 * page-0 small update would apply it; put back the value read.=0A=
+		 */=0A=
+		if (restore)=0A=
+			ret =3D sit9531x_write_close(sitdev,=0A=
+						   SIT9531X_REG_INTSYNC_GLOBAL,=0A=
+						   val);=0A=
+		if (ret)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: INTSYNC enable register not written back: %d\n",=0A=
+				 'A' + src_pll_idx, ret);=0A=
+		return rc;=0A=
+	}=0A=
+	/* A sample taken before this write can still show a lock. */=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++)=0A=
+		if (sitdev->chan[i].routed_ref =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
+			sitdev->chan[i].intsync_dropped =3D true;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev, SIT9531X_REG_GLOBAL_UPDATE,=0A=
+			       SIT9531X_SMALL_UPDATE_CMD);=0A=
+	usleep_range(1000, 2000);=0A=
+	if (rc)=0A=
+		goto restore_global;=0A=
+	global_done =3D true;=0A=
+=0A=
+	rc =3D sit9531x_write_u8(sitdev,=0A=
+			       SIT9531X_REG(ext_page,=0A=
+					    SIT9531X_PLL_REG_DEBUG),=0A=
+			       SIT9531X_PLL_DEBUG_UNLOCK);=0A=
+	if (rc)=0A=
+		goto restore_global;=0A=
+	in_window =3D true;=0A=
+=0A=
+	for (i =3D 0; i < ARRAY_SIZE(intsync_config); i++) {=0A=
+		rc =3D sit9531x_write_u8(sitdev,=0A=
+				       SIT9531X_REG(ext_page,=0A=
+						    intsync_config[i].offset),=0A=
+				       intsync_config[i].dis_val);=0A=
+		if (rc)=0A=
+			goto restore_global;=0A=
+	}=0A=
+=0A=
+	rc =3D sit9531x_pll_small_update(sitdev, src_pll_idx);=0A=
+	if (rc && owner_kept)=0A=
+		*owner_kept =3D true;=0A=
+	/* As in the enable, the update takes effect before the key closes */=0A=
+	usleep_range(1000, 2000);=0A=
+=0A=
+	goto relock;=0A=
+=0A=
+restore_global:=0A=
+	/*=0A=
+	 * Finish the disable if the page holds the disable pattern; restore=0A=
+	 * the global enable only if it still holds the enable pattern. Set=0A=
+	 * over part of the pattern, the enable may drive the line, so it stays=
=0A=
+	 * clear.=0A=
+	 */=0A=
+	if (restore) {=0A=
+		bool off, on;=0A=
+=0A=
+		if (!in_window &&=0A=
+		    sit9531x_write_u8(sitdev,=0A=
+				      SIT9531X_REG(ext_page,=0A=
+						   SIT9531X_PLL_REG_DEBUG),=0A=
+				      SIT9531X_PLL_DEBUG_UNLOCK)) {=0A=
+			if (owner_kept)=0A=
+				*owner_kept =3D true;=0A=
+			goto relock;=0A=
+		}=0A=
+		if (sit9531x_intsync_page_state(sitdev, ext_page, &off, &on) ||=0A=
+		    (!off && !on)) {=0A=
+			if (owner_kept)=0A=
+				*owner_kept =3D true;=0A=
+			goto relock;=0A=
+		}=0A=
+		if (off) {=0A=
+			/* First the update that applies the cleared enable */=0A=
+			if (!global_done &&=0A=
+			    sit9531x_write_close(sitdev,=0A=
+						 SIT9531X_REG_GLOBAL_UPDATE,=0A=
+						 SIT9531X_SMALL_UPDATE_CMD)) {=0A=
+				if (owner_kept)=0A=
+					*owner_kept =3D true;=0A=
+				goto relock;=0A=
+			}=0A=
+			if (!global_done)=0A=
+				usleep_range(1000, 2000);=0A=
+			rc =3D sit9531x_pll_small_update(sitdev, src_pll_idx);=0A=
+			if (rc && owner_kept)=0A=
+				*owner_kept =3D true;=0A=
+			usleep_range(1000, 2000);=0A=
+			goto relock;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	if (restore && was_enabled) {=0A=
+		int ret;=0A=
+=0A=
+		ret =3D sit9531x_read_u8(sitdev, SIT9531X_REG_INTSYNC_GLOBAL,=0A=
+				       &val);=0A=
+		if (!ret)=0A=
+			ret =3D sit9531x_write_u8(sitdev,=0A=
+						SIT9531X_REG_INTSYNC_GLOBAL,=0A=
+						val |=0A=
+						BIT(SIT9531X_INTSYNC_EN_BIT));=0A=
+		if (!ret) {=0A=
+			/* The page-0 small update applies the global enable */=0A=
+			ret =3D sit9531x_write_close(sitdev,=0A=
+						   SIT9531X_REG_GLOBAL_UPDATE,=0A=
+						   SIT9531X_SMALL_UPDATE_CMD);=0A=
+			usleep_range(1000, 2000);=0A=
+		}=0A=
+		if (ret) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: INTSYNC enable not put back after a failed disable: %d\n",=0A=
+				 'A' + src_pll_idx, ret);=0A=
+			if (owner_kept)=0A=
+				*owner_kept =3D true;=0A=
+		}=0A=
+	}=0A=
+=0A=
+relock:=0A=
+	lock_rc =3D sit9531x_intsync_debug_lock(sitdev, src_pll_idx);=0A=
+	if (lock_rc) {=0A=
+		if (rc)=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: debug window left open: %d\n",=0A=
+				 'A' + src_pll_idx, lock_rc);=0A=
+		else=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: INTSYNC disabled but the debug window was left open: %d\n",=
=0A=
+				 'A' + src_pll_idx, lock_rc);=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Clear the global enable and latch the INTSYNC disable pattern into the =
PLL's=0A=
+ * EXT page. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+int sit9531x_intsync_disable(struct sit9531x_dev *sitdev, u8 src_pll_idx,=
=0A=
+			     bool *owner_kept, bool *touched)=0A=
+{=0A=
+	return __sit9531x_intsync_disable(sitdev, src_pll_idx, true,=0A=
+					  owner_kept, touched);=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Notify the output pins in @outs and, when @src, the INTSYNC source pin.=
 Call=0A=
+ * without multiop_lock: the notification takes the subsystem locks, which=
 are=0A=
+ * taken before multiop_lock.=0A=
+ */=0A=
+static void sit9531x_drive_pins_ntf(struct sit9531x_dev *sitdev, u16 outs,=
=0A=
+				    bool src)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll;=0A=
+	struct sit9531x_dpll_pin *pin;=0A=
+	struct dpll_pin *dpll_pin;=0A=
+	int rc;=0A=
+=0A=
+	if (!outs && !src)=0A=
+		return;=0A=
+=0A=
+	list_for_each_entry(sitdpll, &sitdev->dplls, list) {=0A=
+		list_for_each_entry(pin, &sitdpll->pins, list) {=0A=
+			if (pin->dir !=3D DPLL_PIN_DIRECTION_OUTPUT)=0A=
+				continue;=0A=
+			if (pin->id =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID ?=0A=
+			    !src : !(outs & BIT(pin->id)))=0A=
+				continue;=0A=
+			dpll_pin =3D READ_ONCE(pin->dpll_pin);=0A=
+			if (!dpll_pin)=0A=
+				continue;=0A=
+			rc =3D dpll_pin_change_ntf(dpll_pin);=0A=
+			/* The source pin is registered once, on PLLB */=0A=
+			if (pin->id =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)=0A=
+				src =3D false;=0A=
+			if (!rc)=0A=
+				continue;=0A=
+			mutex_lock(&sitdev->multiop_lock);=0A=
+			if (pin->id =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)=0A=
+				sitdev->intsync_ntf_pending =3D true;=0A=
+			else=0A=
+				sitdev->out[pin->id].ntf_pending =3D true;=0A=
+			mutex_unlock(&sitdev->multiop_lock);=0A=
+		}=0A=
+	}=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Re-read a stale sync source record; once it reads, return true to send =
a=0A=
+ * source pin notification still pending. Caller must hold=0A=
+ * sitdev->multiop_lock.=0A=
+ */=0A=
+static bool sit9531x_intsync_stale_retry(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	if (sit9531x_intsync_refresh(sitdev))=0A=
+		return false;=0A=
+=0A=
+	if (!sitdev->intsync_ntf_pending)=0A=
+		return false;=0A=
+	sitdev->intsync_ntf_pending =3D false;=0A=
+=0A=
+	return true;=0A=
+}=0A=
+=0A=
 /**=0A=
  * sit9531x_phase_offset_read - read phase difference via TDC=0A=
  * @sitdev: device pointer=0A=
@@ -3385,6 +3946,7 @@ static int sit9531x_chan_state_fetch(struct sit9531x_=
dev *sitdev, u8 pll_idx)=0A=
 =0A=
 	chan->ho_valid =3D !!(pll_status_1 & SIT9531X_PLL_STATUS_1_HO_VALID);=0A=
 	chan->stale =3D false;=0A=
+	chan->intsync_dropped =3D false;=0A=
 =0A=
 	return 0;=0A=
 }=0A=
@@ -3583,6 +4145,7 @@ static int sit9531x_ocxo_feed_fetch(struct sit9531x_d=
ev *sitdev)=0A=
 =0A=
 static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)=0A=
 {=0A=
+	const u8 *b_srcs;=0A=
 	int rc;=0A=
 	u8 i;=0A=
 =0A=
@@ -3620,6 +4183,15 @@ static int sit9531x_dev_state_fetch(struct sit9531x_=
dev *sitdev)=0A=
 		return rc;=0A=
 	}=0A=
 =0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	rc =3D sit9531x_intsync_src_detect(sitdev);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+	if (rc) {=0A=
+		dev_err(sitdev->dev,=0A=
+			"Failed to detect INTSYNC source: %d\n", rc);=0A=
+		return rc;=0A=
+	}=0A=
+=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
 		bool beyond;=0A=
 		s64 phase_ps;=0A=
@@ -3667,6 +4239,12 @@ static int sit9531x_dev_state_fetch(struct sit9531x_=
dev *sitdev)=0A=
 		return rc;=0A=
 	}=0A=
 =0A=
+	/* A profile error: the next table write drops the slot */=0A=
+	b_srcs =3D sitdev->chan[SIT9531X_INTSYNC_SRC_PLL].prio_srcs;=0A=
+	if (sit9531x_prio_table_lists_intsync(b_srcs))=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "PLLB's priority table lists INTSYNC, which PLLB generates; that slot =
is not used\n");=0A=
+=0A=
 	/* From the tables, select registers and samples read above */=0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
 	sit9531x_ref_pll_mask_rebuild(sitdev);=0A=
@@ -3878,6 +4456,7 @@ static void sit9531x_debug_back_retry(struct sit9531x=
_dev *sitdev, u8 pll_idx)=0A=
 static void sit9531x_reselect(struct sit9531x_dev *sitdev, u8 pll_idx)=0A=
 {=0A=
 	struct sit9531x_chan *chan =3D &sitdev->chan[pll_idx];=0A=
+	u8 srcs[SIT9531X_PRIO_MAX_SLOTS];=0A=
 	bool repeat =3D false;=0A=
 	u16 stall;=0A=
 	u8 top;=0A=
@@ -3905,7 +4484,14 @@ static void sit9531x_reselect(struct sit9531x_dev *s=
itdev, u8 pll_idx)=0A=
 		chan->reselect_armed =3D true;=0A=
 	}=0A=
 =0A=
-	top =3D sit9531x_prio_top_live(sitdev, chan->prio_srcs);=0A=
+	/* INTSYNC in PLLB's table is not used: the table goes without it */=0A=
+	memcpy(srcs, chan->prio_srcs, sizeof(srcs));=0A=
+	if (pll_idx =3D=3D SIT9531X_INTSYNC_SRC_PLL &&=0A=
+	    sit9531x_prio_table_lists_intsync(srcs))=0A=
+		sit9531x_prio_table_build(sitdev, pll_idx, chan->prio_mask,=0A=
+					  srcs);=0A=
+=0A=
+	top =3D sit9531x_prio_top_live(sitdev, srcs);=0A=
 	/*=0A=
 	 * A PLL that locks and loses its source between two polls is not seen=0A=
 	 * to track. It stalls when it stays frozen with the best live source=0A=
@@ -3963,7 +4549,7 @@ static void sit9531x_reselect(struct sit9531x_dev *si=
tdev, u8 pll_idx)=0A=
 		}=0A=
 	}=0A=
 =0A=
-	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, chan->prio_srcs, true)=
;=0A=
+	rc =3D sit9531x_prio_table_commit(sitdev, pll_idx, srcs, true);=0A=
 	if (rc) {=0A=
 		dev_warn_ratelimited(sitdev->dev,=0A=
 				     "PLL%c: failed to re-select a returned source: %d\n",=0A=
@@ -4011,6 +4597,9 @@ sit9531x_dev_chan_states_update(struct sit9531x_dev *=
sitdev)=0A=
 	} else if (sitdev->outsys_key_pending) {=0A=
 		sit9531x_outsys_debug_close(sitdev);=0A=
 	}=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++)=0A=
+		if (sitdev->intsync_key_pending & BIT(i))=0A=
+			sit9531x_intsync_debug_lock(sitdev, i);=0A=
 	sit9531x_phase_flush_undo_retry(sitdev);=0A=
 	/* A re-time enters the programming state; not while that fails */=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++)=0A=
@@ -4051,7 +4640,7 @@ static void sit9531x_dev_periodic_work(struct kthread=
_work *work)=0A=
 	struct sit9531x_dev *sitdev =3D container_of(work, struct sit9531x_dev,=
=0A=
 						   work.work);=0A=
 	struct sit9531x_dpll *sitdpll;=0A=
-	bool latched;=0A=
+	bool src_moved, latched;=0A=
 	bool answered;=0A=
 	int rc;=0A=
 =0A=
@@ -4078,11 +4667,14 @@ static void sit9531x_dev_periodic_work(struct kthre=
ad_work *work)=0A=
 		dev_info(sitdev->dev, "IRQ %d enabled again\n", sitdev->irq);=0A=
 	}=0A=
 	answered =3D sit9531x_dev_ref_states_update(sitdev);=0A=
+	src_moved =3D sit9531x_intsync_stale_retry(sitdev);=0A=
 	answered |=3D sit9531x_dev_chan_states_update(sitdev);=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
 	list_for_each_entry(sitdpll, &sitdev->dplls, list)=0A=
 		sit9531x_dpll_changes_check(sitdpll);=0A=
+	/* The source pin is not a selection pin; the walk above skips it. */=0A=
+	sit9531x_drive_pins_ntf(sitdev, 0, src_moved);=0A=
 =0A=
 	if (answered || !rc)=0A=
 		sitdev->poll_fails =3D 0;=0A=
@@ -4389,6 +4981,12 @@ static void sit9531x_dev_pending_retry(struct sit953=
1x_dev *sitdev)=0A=
 	/* Last: a re-time opens the debug key again */=0A=
 	if (sitdev->outsys_key_pending)=0A=
 		sit9531x_outsys_debug_close(sitdev);=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++)=0A=
+		if ((sitdev->intsync_key_pending & BIT(i)) &&=0A=
+		    sit9531x_intsync_debug_lock(sitdev, i))=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: EXT page debug key left open at removal\n",=0A=
+				 'A' + i);=0A=
 	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
 		if (!sitdev->loops_open && !sitdev->bank_pending &&=0A=
 		    !sitdev->flush_ctrl_pending && !sitdev->flush_arm_pending)=0A=
@@ -4608,14 +5206,16 @@ static bool sit9531x_dpll_pin_is_registrable(struct=
 sit9531x_dpll *sitdpll,=0A=
 		if (index =3D=3D SIT9531X_MAX_INPUTS)=0A=
 			return sitdev->ocxo_feed[sitdpll->id] !=3D=0A=
 			       SIT9531X_OCXO_NONE;=0A=
+		/* PLLB generates the line */=0A=
 		if (index =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
-			return false;=0A=
+			return sitdpll->id !=3D SIT9531X_INTSYNC_SRC_PLL;=0A=
 =0A=
 		return sit9531x_input_pin_is_registrable(sitdev, index);=0A=
 	}=0A=
 =0A=
+	/* As any output, only on the PLL that drives it */=0A=
 	if (index =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID)=0A=
-		return false;=0A=
+		return sitdpll->id =3D=3D SIT9531X_INTSYNC_SRC_PLL;=0A=
 =0A=
 	if (index >=3D sitdev->info->num_outputs)=0A=
 		return false;=0A=
@@ -5161,6 +5761,8 @@ static int sit9531x_dev_probe(struct sit9531x_dev *si=
tdev)=0A=
 	if (rc)=0A=
 		return rc;=0A=
 =0A=
+	sitdev->intsync_src =3D -1;=0A=
+=0A=
 	rc =3D devm_mutex_init(sitdev->dev, &sitdev->multiop_lock);=0A=
 	if (rc)=0A=
 		return dev_err_probe(sitdev->dev, rc,=0A=
@@ -5276,9 +5878,13 @@ static void sit9531x_ocxo_feed_check(struct sit9531x=
_dev *sitdev)=0A=
 =0A=
 static int sit9531x_resume(struct device *dev)=0A=
 {=0A=
+	u16 outs_was =3D 0, outs_now =3D 0, outs_unread =3D 0, outs_moved =3D 0;=
=0A=
+	u16 outs_owed =3D 0;=0A=
 	struct sit9531x_dev *sitdev =3D dev_get_drvdata(dev);=0A=
 	struct sit9531x_dpll *sitdpll;=0A=
 	u8 modes_moved =3D 0;=0A=
+	bool src_moved;=0A=
+	s8 owner;=0A=
 	int rc;=0A=
 	u8 i;=0A=
 =0A=
@@ -5292,6 +5898,28 @@ static int sit9531x_resume(struct device *dev)=0A=
 	mutex_lock(&sitdev->multiop_lock);=0A=
 	/* One re-select for a source lost and restored between samples */=0A=
 	sit9531x_reselect_arm(sitdev);=0A=
+	/*=0A=
+	 * The driver cannot tell whether the part kept its power, so a write=0A=
+	 * pending before suspend stays pending and the poll applies it to what=
=0A=
+	 * the part holds. A table write-back is pending only under forced=0A=
+	 * holdover; once that is cleared, the poll reads the table instead.=0A=
+	 */=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		struct sit9531x_chan *chan =3D &sitdev->chan[i];=0A=
+		u8 ho;=0A=
+=0A=
+		if ((chan->table_pending || chan->ho_release_pending) &&=0A=
+		    !sit9531x_read_pll_u8(sitdev, i, SIT9531X_PLL_REG_HO_CTRL,=0A=
+					  &ho) &&=0A=
+		    !(ho & BIT(SIT9531X_PLL_HO_FORCE_BIT))) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "PLL%c: forced holdover cleared over suspend, priority table restore =
dropped\n",=0A=
+				 'A' + i);=0A=
+			chan->table_pending =3D false;=0A=
+			chan->ho_release_pending =3D false;=0A=
+		}=0A=
+	}=0A=
+	owner =3D sit9531x_intsync_owner(sitdev);=0A=
 =0A=
 	/* A reloaded profile is reported before the poll clears its latches */=
=0A=
 	sit9531x_eeprom_state_report(sitdev);=0A=
@@ -5339,24 +5967,31 @@ static int sit9531x_resume(struct device *dev)=0A=
 	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
 		struct sit9531x_out *out =3D &sitdev->out[i];=0A=
 		u8 hiz_mask =3D out->hiz_mask, hiz_state =3D out->hiz_state;=0A=
-		bool enabled =3D out->enabled, part =3D out->part_muted;=0A=
+		bool part =3D out->part_muted;=0A=
 		bool routed =3D out->routed;=0A=
 		u8 pll_idx =3D out->pll_idx;=0A=
 =0A=
 		/*=0A=
-		 * The next get reads the rate again. A torn divider and a=0A=
-		 * pending bank update stay: the driver cannot tell whether the=0A=
-		 * part kept its power.=0A=
+		 * Read again below. A torn divider and a pending bank update=0A=
+		 * stay: the driver cannot tell whether the part kept its=0A=
+		 * power.=0A=
 		 */=0A=
 		out->freq_stale =3D true;=0A=
+		if (out->enabled)=0A=
+			outs_was |=3D BIT(i);=0A=
+		/* The mute state of a request left unconfirmed is unknown */=0A=
+		if (out->state_stale)=0A=
+			outs_unread |=3D BIT(i);=0A=
 		rc =3D sit9531x_out_state_fetch(sitdev, i);=0A=
 		/*=0A=
-		 * Muted and part-muted outputs keep the record taken before.=0A=
-		 * A mute a power loss undid is not written again: the outputs=0A=
-		 * run as the loaded configuration sets them.=0A=
+		 * A muted output keeps the Hi-Z record taken before the mute,=0A=
+		 * also one whose state before the suspend was not confirmed and=0A=
+		 * a part-muted one. A mute a power loss undid is not written=0A=
+		 * again: the outputs run as the loaded configuration sets them.=0A=
 		 */=0A=
 		if (rc || part ||=0A=
-		    (routed && !enabled && out->routed && !out->enabled)) {=0A=
+		    (routed && out->routed && !out->enabled &&=0A=
+		     ((outs_unread & BIT(i)) || !(outs_was & BIT(i))))) {=0A=
 			out->hiz_mask =3D hiz_mask;=0A=
 			out->hiz_state =3D hiz_state;=0A=
 			/* Read the mute again against the restored record */=0A=
@@ -5367,14 +6002,84 @@ static int sit9531x_resume(struct device *dev)=0A=
 				 "out%u: state not read on resume: %d\n",=0A=
 				 i, rc);=0A=
 			out->state_stale =3D true;=0A=
+			outs_unread |=3D BIT(i);=0A=
+			outs_owed |=3D BIT(i);=0A=
 		}=0A=
-		if (out->routed !=3D routed || out->pll_idx !=3D pll_idx)=0A=
+		if (out->routed !=3D routed || out->pll_idx !=3D pll_idx) {=0A=
 			dev_warn(sitdev->dev,=0A=
 				 "out%u: routing changed over suspend; its pin stays on the DPLL it wa=
s registered on\n",=0A=
 				 i);=0A=
+			outs_moved |=3D BIT(i);=0A=
+		}=0A=
+		if (out->enabled)=0A=
+			outs_now |=3D BIT(i);=0A=
 	}=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs; i++) {=0A=
+		struct sit9531x_out *out =3D &sitdev->out[i];=0A=
+		u64 was_hz =3D out->freq, hz;=0A=
+		bool beyond, none;=0A=
+		s64 phase_ps;=0A=
+=0A=
+		/*=0A=
+		 * A reloaded profile can change a rate; read it for an output=0A=
+		 * whose routing was read above.=0A=
+		 */=0A=
+		if (!(outs_owed & BIT(i))) {=0A=
+			rc =3D sit9531x_output_freq_get(sitdev, i, &hz);=0A=
+			if (rc && rc !=3D -ENODATA) {=0A=
+				outs_unread |=3D BIT(i);=0A=
+				outs_owed |=3D BIT(i);=0A=
+			} else if (out->freq !=3D was_hz) {=0A=
+				outs_moved |=3D BIT(i);=0A=
+			}=0A=
+		}=0A=
+=0A=
+		/* Bytes of a pending re-time are not a delay the part runs */=0A=
+		if (out->retime_pending)=0A=
+			continue;=0A=
+=0A=
+		rc =3D sit9531x_output_phase_read(sitdev, i, &phase_ps,=0A=
+						&beyond);=0A=
+		/* Unrouted or with no valid Fvco, no delay, as at probe */=0A=
+		none =3D rc =3D=3D -ENODATA;=0A=
+		if (none) {=0A=
+			phase_ps =3D 0;=0A=
+			beyond =3D false;=0A=
+			rc =3D 0;=0A=
+		}=0A=
+		if (rc) {=0A=
+			dev_warn(sitdev->dev,=0A=
+				 "out%u: delay not read on resume: %d\n",=0A=
+				 i, rc);=0A=
+			out->phase_stale =3D true;=0A=
+			outs_unread |=3D BIT(i);=0A=
+			outs_owed |=3D BIT(i);=0A=
+			continue;=0A=
+		}=0A=
+		if (out->phase_adj !=3D phase_ps || out->phase_stale ||=0A=
+		    out->phase_none !=3D none)=0A=
+			outs_moved |=3D BIT(i);=0A=
+		out->phase_none =3D none;=0A=
+		out->phase_adj =3D phase_ps;=0A=
+		out->phase_armed =3D !beyond && phase_ps;=0A=
+		out->phase_stale =3D false;=0A=
+	}=0A=
+	rc =3D sit9531x_intsync_readback(sitdev);=0A=
+	if (rc)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "INTSYNC source not re-detected on resume: %d\n", rc);=0A=
+	sitdev->intsync_stale =3D rc !=3D 0;=0A=
+	/* On a failed read the poll re-reads and notifies a real change */=0A=
+	src_moved =3D !rc && owner !=3D sit9531x_intsync_owner(sitdev);=0A=
+	/* The poll reads these again and notifies them once the reads work */=0A=
+	for (i =3D 0; i < sitdev->info->num_outputs; i++)=0A=
+		if (outs_owed & BIT(i))=0A=
+			sitdev->out[i].ntf_pending =3D true;=0A=
 	mutex_unlock(&sitdev->multiop_lock);=0A=
 =0A=
+	sit9531x_drive_pins_ntf(sitdev,=0A=
+				((outs_was ^ outs_now) | outs_unread |=0A=
+				 outs_moved) & ~outs_owed, src_moved);=0A=
 	/* The poll notifies a device whose mode changed */=0A=
 	list_for_each_entry(sitdpll, &sitdev->dplls, list)=0A=
 		if (modes_moved & BIT(sitdpll->id))=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
index 2073ad385fc9..da78cbdd5e8e 100644=0A=
--- a/drivers/dpll/sit9531x/core.h=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -151,10 +151,11 @@ struct sit9531x_ref {=0A=
  *   forces both pads.=0A=
  * @hiz_mask: bit per Hi-Z pair, the MASK bit an unmute writes back; read =
at=0A=
  *   probe and on resume, where sit9531x_resume() keeps the old record of =
an=0A=
- *   output it could not read, one part-muted before it, and one muted=0A=
- *   before it and not driven after it. On an output muted at that read, t=
he=0A=
- *   pair the mute is read from, or every pair if a mute left all forced, =
is=0A=
- *   taken as the mute and its bit cleared, so that an unmute drives it=0A=
+ *   output it could not read, one part-muted before it, and one muted, or=
=0A=
+ *   of unconfirmed state, before it and not driven after it. On an output=
=0A=
+ *   muted at that read, the pair the mute is read from, or every pair if =
a=0A=
+ *   mute left all forced, is taken as the mute and its bit cleared, so th=
at=0A=
+ *   an unmute drives it=0A=
  * @hiz_state: bit per Hi-Z pair, the STATE bit an unmute writes back=0A=
  * @routed: mapped to @pll_idx by the loaded configuration; an output=0A=
  *   unrouted at probe has no pin=0A=
@@ -202,6 +203,8 @@ struct sit9531x_out {=0A=
  * @locked: PLL is active and its outer loop reports lock=0A=
  * @stale: last state read failed; the fields hold an earlier sample, or=
=0A=
  *   part of a new one, and are not reported=0A=
+ * @intsync_dropped: driver turned INTSYNC off after this sample; a lock t=
o=0A=
+ *   INTSYNC in it is not trusted=0A=
  * @mode: 0 =3D sync (outer loop enabled), 1 =3D free-run=0A=
  * @routed_ref: input the device routes to the PLL, as a logical index=0A=
  *   (INTSYNC: SIT9531X_INTSYNC_PIN_ID); SIT9531X_REF_INVALID if none=0A=
@@ -267,6 +270,7 @@ struct sit9531x_chan {=0A=
 	bool		active;=0A=
 	bool		locked;=0A=
 	bool		stale;=0A=
+	bool		intsync_dropped;=0A=
 	u8		mode;=0A=
 	u8		routed_ref;=0A=
 	bool		inner_lol;=0A=
@@ -326,6 +330,15 @@ struct sit9531x_chan {=0A=
  * @clock_id_node: entry in the list of the clock ids of the bound parts=
=0A=
  * @reset_gpio: optional reset line, NULL if absent=0A=
  * @irq: optional INTRB IRQ, 0 if not wired=0A=
+ * @intsync_src: PLL sourcing INTSYNC, or -1; only PLLB generates it=0A=
+ * @intsync_partial: the global enable set over a page without the whole e=
nable=0A=
+ *   pattern, or clear over the whole pattern; not reported as the source.=
 A=0A=
+ *   readback keeps it over a scan that finds the whole pattern enabled, a=
s the=0A=
+ *   page reads the same whether the pattern was latched or not=0A=
+ * @intsync_stale: @intsync_src must be read back before use; until then t=
he=0A=
+ *   pins report the last record, the destination has signal only from a P=
LL=0A=
+ *   locked to the line, and the poll reads again and notifies a change=0A=
+ * @intsync_ntf_pending: the poll must send a source pin notification=0A=
  * @irq_ack_fails: consecutive failed INTRB acknowledgements=0A=
  * @irq_off: the IRQ thread disabled @irq after failed acknowledgements; t=
he=0A=
  *   poll enables it again once the latches clear=0A=
@@ -334,6 +347,7 @@ struct sit9531x_chan {=0A=
  * @loops_open: output loops not yet re-locked=0A=
  * @bank_pending: output divider bank update still to be issued=0A=
  * @outsys_key_pending: output-system debug key not closed=0A=
+ * @intsync_key_pending: bit per PLL whose EXT page debug key is not close=
d=0A=
  * @flush_ctrl_pending: @flush_ctrl still to be written back=0A=
  * @flush_ctrl: trigger register value to restore=0A=
  * @flush_arm_pending: bit per PLL whose flush enable is still to be resto=
red=0A=
@@ -371,9 +385,15 @@ struct sit9531x_dev {=0A=
 	struct gpio_desc	*reset_gpio;=0A=
 	int			irq;=0A=
 =0A=
+	s8			intsync_src;=0A=
+	bool			intsync_partial;=0A=
+	bool			intsync_stale;=0A=
+	bool			intsync_ntf_pending;=0A=
+=0A=
 	bool			loops_open;=0A=
 	bool			bank_pending;=0A=
 	bool			outsys_key_pending;=0A=
+	u8			intsync_key_pending;=0A=
 	bool			flush_ctrl_pending;=0A=
 	u8			flush_ctrl;=0A=
 	u8			flush_arm_pending;=0A=
@@ -419,6 +439,24 @@ int sit9531x_output_phase_read(struct sit9531x_dev *si=
tdev, u8 out_idx,=0A=
 int sit9531x_output_phase_adjust_set(struct sit9531x_dev *sitdev,=0A=
 				     u8 out_idx, s32 phase_ps);=0A=
 =0A=
+/*=0A=
+ * Return the PLL driving INTSYNC with a complete source configuration, or=
 -1.=0A=
+ * Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static inline s8 sit9531x_intsync_owner(const struct sit9531x_dev *sitdev)=
=0A=
+{=0A=
+	return sitdev->intsync_partial ? -1 : sitdev->intsync_src;=0A=
+}=0A=
+=0A=
+int sit9531x_intsync_enable(struct sit9531x_dev *sitdev, u8 src_pll_idx,=
=0A=
+			    bool *rollback_failed, bool *touched);=0A=
+int sit9531x_intsync_disable(struct sit9531x_dev *sitdev, u8 src_pll_idx,=
=0A=
+			     bool *owner_kept, bool *touched);=0A=
+int sit9531x_intsync_src_detect(struct sit9531x_dev *sitdev);=0A=
+int sit9531x_intsync_readback(struct sit9531x_dev *sitdev);=0A=
+int sit9531x_intsync_refresh(struct sit9531x_dev *sitdev);=0A=
+bool sit9531x_intsync_driven(const struct sit9531x_dev *sitdev);=0A=
+=0A=
 int sit9531x_chan_routed_ref_read(struct sit9531x_dev *sitdev, u8 pll_idx,=
=0A=
 				  u8 *ref);=0A=
 int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev);=0A=
diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c=0A=
index b3dc9260b905..ea15a2ce8bca 100644=0A=
--- a/drivers/dpll/sit9531x/dpll.c=0A=
+++ b/drivers/dpll/sit9531x/dpll.c=0A=
@@ -27,6 +27,20 @@ static bool sit9531x_dpll_is_input_pin(const struct sit9=
531x_dpll_pin *pin)=0A=
 	return pin->dir =3D=3D DPLL_PIN_DIRECTION_INPUT;=0A=
 }=0A=
 =0A=
+static bool=0A=
+sit9531x_dpll_is_intsync_pin(const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	return sit9531x_dpll_is_input_pin(pin) &&=0A=
+	       pin->id =3D=3D SIT9531X_INTSYNC_PIN_ID;=0A=
+}=0A=
+=0A=
+static bool=0A=
+sit9531x_dpll_is_intsync_src_pin(const struct sit9531x_dpll_pin *pin)=0A=
+{=0A=
+	return !sit9531x_dpll_is_input_pin(pin) &&=0A=
+	       pin->id =3D=3D SIT9531X_INTSYNC_OUT_PIN_ID;=0A=
+}=0A=
+=0A=
 static bool=0A=
 sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pin *pin)=0A=
 {=0A=
@@ -190,21 +204,25 @@ const struct dpll_device_ops sit9531x_dpll_device_ops=
 =3D {=0A=
 };=0A=
 =0A=
 /*=0A=
- * Pin-state contract. An input is SELECTABLE while listed in this PLL's=
=0A=
- * priority table and DISCONNECTED otherwise; CONNECTED is refused because=
 the=0A=
- * device selects by priority. Operstate is ACTIVE when the device feeds t=
he PLL=0A=
- * this input (chan->routed_ref), the PLL is tracking and the lane has sig=
nal;=0A=
- * NO_SIGNAL on loss of signal; QUAL_FAILED on frequency drift; STANDBY=0A=
- * otherwise. The input selector switches on loss of signal only, so a dri=
fting=0A=
- * lane the PLL tracks stays ACTIVE. The routed reference is used because =
on=0A=
- * loss of signal the device falls back to another listed source and leave=
s the=0A=
- * selection naming the lost one. On manual input select, the selected inp=
ut is=0A=
- * CONNECTED: the one the PLL tracks or last tracked, set to the one the s=
elect=0A=
- * register names at probe and resume; on the select pins or the indirect=
=0A=
- * choice, none until the PLL first tracks one. A state request is refused=
. An=0A=
- * output is CONNECTED while driven and DISCONNECTED while muted; SELECTAB=
LE is=0A=
- * refused. The XO pin reads the PLL's OCXO source as an input pin does, w=
ith=0A=
- * its priority read-only on a PLL on automatic input select at probe.=0A=
+ * Pin-state contract. An input or the INTSYNC destination is SELECTABLE w=
hile=0A=
+ * listed in this PLL's priority table and DISCONNECTED otherwise; CONNECT=
ED is=0A=
+ * refused because the device selects by priority. Operstate is ACTIVE whe=
n the=0A=
+ * device feeds the PLL this source (chan->routed_ref), the PLL is trackin=
g and=0A=
+ * the lane has signal; NO_SIGNAL on loss of signal; QUAL_FAILED on freque=
ncy=0A=
+ * drift; STANDBY otherwise. The input selector switches on loss of signal=
 only,=0A=
+ * so a drifting lane the PLL tracks stays ACTIVE. The routed reference is=
 used=0A=
+ * because on loss of signal the device falls back to another listed sourc=
e and=0A=
+ * leaves the selection naming the lost one. On manual input select, the=
=0A=
+ * selected input is CONNECTED: the one the PLL tracks or last tracked, se=
t to=0A=
+ * the one the select register names at probe and resume; on the select pi=
ns or=0A=
+ * the indirect choice, none until the PLL first tracks one. A state reque=
st is=0A=
+ * refused. The INTSYNC destination, on the PLLs other than PLLB, has sign=
al=0A=
+ * while the driver's record shows PLLB driving the line or a PLL is locke=
d to=0A=
+ * it. An output, or the INTSYNC source on PLLB, is CONNECTED while driven=
 and=0A=
+ * DISCONNECTED otherwise; SELECTABLE is refused. A DISCONNECTED request o=
n the=0A=
+ * source pin also clears a partial source, which drives the line in part.=
=0A=
+ * The XO pin reads the PLL's OCXO source as an input pin does, with its=
=0A=
+ * priority read-only on a PLL on automatic input select at probe.=0A=
  */=0A=
 =0A=
 /* Caller must hold sitdev->multiop_lock. */=0A=
@@ -233,6 +251,22 @@ sit9531x_dpll_selection_state_get(struct sit9531x_dev =
*sitdev,=0A=
 		*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * For INTSYNC, use the driver's record of a PLL driving or locked to the =
line=0A=
+ * in place of the LOS monitor. Caller must hold sitdev->multiop_lock.=0A=
+ */=0A=
+static bool=0A=
+sit9531x_dpll_selection_no_signal(struct sit9531x_dev *sitdev, u8 pin_id)=
=0A=
+{=0A=
+	lockdep_assert_held(&sitdev->multiop_lock);=0A=
+=0A=
+	if (pin_id =3D=3D SIT9531X_INTSYNC_PIN_ID)=0A=
+		return !sit9531x_intsync_driven(sitdev);=0A=
+=0A=
+	return pin_id < sitdev->info->num_inputs &&=0A=
+	       sit9531x_ref_state_get(sitdev, pin_id)->los;=0A=
+}=0A=
+=0A=
 /* Caller must hold sitdev->multiop_lock. */=0A=
 static bool=0A=
 sit9531x_dpll_selection_active(struct sit9531x_dev *sitdev,=0A=
@@ -247,12 +281,7 @@ sit9531x_dpll_selection_active(struct sit9531x_dev *si=
tdev,=0A=
 	if (chan->routed_ref !=3D pin_id || !sit9531x_chan_tracking(chan))=0A=
 		return false;=0A=
 =0A=
-	/*=0A=
-	 * Do not report a lane without signal as locked, whatever the lock bit=
=0A=
-	 * says; the PLL is about to switch away from it.=0A=
-	 */=0A=
-	if (pin_id < sitdev->info->num_inputs &&=0A=
-	    sit9531x_ref_state_get(sitdev, pin_id)->los)=0A=
+	if (sit9531x_dpll_selection_no_signal(sitdev, pin_id))=0A=
 		return false;=0A=
 =0A=
 	return true;=0A=
@@ -274,12 +303,13 @@ sit9531x_dpll_selection_operstate_get(struct sit9531x=
_dev *sitdev,=0A=
 		return;=0A=
 	}=0A=
 =0A=
+	if (sit9531x_dpll_selection_no_signal(sitdev, pin_id)) {=0A=
+		*operstate =3D DPLL_PIN_OPERSTATE_NO_SIGNAL;=0A=
+		return;=0A=
+	}=0A=
+=0A=
 	if (pin_id < sitdev->info->num_inputs) {=0A=
 		ref =3D sit9531x_ref_state_get(sitdev, pin_id);=0A=
-		if (ref->los) {=0A=
-			*operstate =3D DPLL_PIN_OPERSTATE_NO_SIGNAL;=0A=
-			return;=0A=
-		}=0A=
 		if (ref->qual_fail) {=0A=
 			*operstate =3D DPLL_PIN_OPERSTATE_QUAL_FAILED;=0A=
 			return;=0A=
@@ -640,8 +670,7 @@ sit9531x_dpll_input_pin_phase_offset_get(const struct d=
pll_pin *pin,=0A=
 	 */=0A=
 	if (!rc) {=0A=
 		rc =3D sit9531x_input_mon_fetch(sitdev);=0A=
-		if (!rc && dpin->id < sitdev->info->num_inputs &&=0A=
-		    sit9531x_ref_state_get(sitdev, dpin->id)->los)=0A=
+		if (!rc && sit9531x_dpll_selection_no_signal(sitdev, dpin->id))=0A=
 			rc =3D -ENODATA;=0A=
 	}=0A=
 out:=0A=
@@ -733,6 +762,320 @@ static const struct dpll_pin_ops sit9531x_dpll_input_=
pin_norate_manual_ops =3D {=0A=
 	.phase_offset_get	=3D sit9531x_dpll_input_pin_phase_offset_get,=0A=
 };=0A=
 =0A=
+/*=0A=
+ * INTSYNC is the inter-PLL sync line: PLLB, the only PLL that generates i=
t,=0A=
+ * registers a source pin to drive it, and the other PLLs a destination pi=
n to=0A=
+ * lock to it.=0A=
+ */=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_output_pin_direction_get(const struct dpll_pin *pin,=0A=
+				       void *pin_priv,=0A=
+				       const struct dpll_device *dpll,=0A=
+				       void *dpll_priv,=0A=
+				       enum dpll_pin_direction *direction,=0A=
+				       struct netlink_ext_ack *extack);=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static bool=0A=
+sit9531x_dpll_intsync_src_connected(const struct sit9531x_dev *sitdev,=0A=
+				    const struct sit9531x_dpll *sitdpll)=0A=
+{=0A=
+	return sitdev->intsync_src =3D=3D sitdpll->id && !sitdev->intsync_partial=
;=0A=
+}=0A=
+=0A=
+/* Caller must hold sitdev->multiop_lock. */=0A=
+static int sit9531x_dpll_intsync_refresh(struct sit9531x_dev *sitdev,=0A=
+					 struct netlink_ext_ack *extack)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_intsync_refresh(sitdev);=0A=
+	if (rc)=0A=
+		NL_SET_ERR_MSG(extack, "INTSYNC source could not be read back");=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The INTSYNC getters report the source record as it is: the poll re-read=
s a=0A=
+ * stale record and notifies a change, so no bus access runs under dpll_lo=
ck.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_intsync_src_state_on_dpll_get(const struct dpll_pin *pin,=0A=
+					    void *pin_priv,=0A=
+					    const struct dpll_device *dpll,=0A=
+					    void *dpll_priv,=0A=
+					    enum dpll_pin_state *state,=0A=
+					    struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	if (sit9531x_dpll_intsync_src_connected(sitdev, sitdpll))=0A=
+		*state =3D DPLL_PIN_STATE_CONNECTED;=0A=
+	else=0A=
+		*state =3D DPLL_PIN_STATE_DISCONNECTED;=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* A page-0 update would latch a table that waits for its write-back */=0A=
+static int sit9531x_dpll_table_write_pending(struct sit9531x_dev *sitdev,=
=0A=
+					     struct netlink_ext_ack *extack)=0A=
+{=0A=
+	u8 i;=0A=
+=0A=
+	for (i =3D 0; i < SIT9531X_NUM_PLLS; i++) {=0A=
+		if (!sit9531x_chan_state_get(sitdev, i)->table_pending)=0A=
+			continue;=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "A priority table write is pending; try again");=0A=
+		return -EBUSY;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Driving the line is an explicit routing, not a selection candidate, so=
=0A=
+ * SELECTABLE is refused.=0A=
+ */=0A=
+static int=0A=
+sit9531x_dpll_intsync_src_state_on_dpll_set(const struct dpll_pin *pin,=0A=
+					    void *pin_priv,=0A=
+					    const struct dpll_device *dpll,=0A=
+					    void *dpll_priv,=0A=
+					    enum dpll_pin_state state,=0A=
+					    struct netlink_ext_ack *extack)=0A=
+{=0A=
+	bool was_connected, moved, owner_kept =3D false;=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	int rc =3D 0, detect_rc =3D 0;=0A=
+	bool changed =3D false;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	rc =3D sit9531x_dpll_intsync_refresh(sitdev, extack);=0A=
+	if (rc) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return rc;=0A=
+	}=0A=
+	was_connected =3D sit9531x_dpll_intsync_src_connected(sitdev, sitdpll);=
=0A=
+=0A=
+	switch (state) {=0A=
+	case DPLL_PIN_STATE_CONNECTED:=0A=
+		if (was_connected)=0A=
+			break;=0A=
+		rc =3D sit9531x_dpll_table_write_pending(sitdev, extack);=0A=
+		if (rc)=0A=
+			break;=0A=
+		/*=0A=
+		 * A failed rollback leaves PLLB with part of the pattern, as a=0A=
+		 * failed disable does: both are recorded as a partial source.=0A=
+		 */=0A=
+		rc =3D sit9531x_intsync_enable(sitdev, sitdpll->id, &owner_kept,=0A=
+					     &changed);=0A=
+		break;=0A=
+	case DPLL_PIN_STATE_DISCONNECTED:=0A=
+		if (sitdev->intsync_src !=3D sitdpll->id)=0A=
+			break;=0A=
+		rc =3D sit9531x_dpll_table_write_pending(sitdev, extack);=0A=
+		if (rc)=0A=
+			break;=0A=
+		rc =3D sit9531x_intsync_disable(sitdev, sitdpll->id,=0A=
+					      &owner_kept, &changed);=0A=
+		break;=0A=
+	default:=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "A PLL drives INTSYNC or not; use connected or disconnected");=
=0A=
+		rc =3D -EINVAL;=0A=
+		break;=0A=
+	}=0A=
+=0A=
+	if (changed && !rc) {=0A=
+		sitdev->intsync_src =3D state =3D=3D DPLL_PIN_STATE_CONNECTED ?=0A=
+				      sitdpll->id : -1;=0A=
+		sitdev->intsync_partial =3D false;=0A=
+	}=0A=
+=0A=
+	/* A disconnect reads back through the partial record */=0A=
+	if (changed)=0A=
+		detect_rc =3D state =3D=3D DPLL_PIN_STATE_DISCONNECTED ?=0A=
+			    sit9531x_intsync_readback(sitdev) :=0A=
+			    sit9531x_intsync_src_detect(sitdev);=0A=
+	if (changed && rc) {=0A=
+		if (owner_kept ||=0A=
+		    (state =3D=3D DPLL_PIN_STATE_CONNECTED &&=0A=
+		     (detect_rc || sitdev->intsync_src =3D=3D sitdpll->id))) {=0A=
+			sitdev->intsync_src =3D sitdpll->id;=0A=
+			sitdev->intsync_partial =3D true;=0A=
+		} else if (detect_rc) {=0A=
+			sitdev->intsync_stale =3D true;=0A=
+		}=0A=
+	}=0A=
+	if (detect_rc)=0A=
+		dev_warn(sitdev->dev,=0A=
+			 "INTSYNC source cache not refreshed: %d\n",=0A=
+			 detect_rc);=0A=
+=0A=
+	/* The core notifies only a request that succeeded */=0A=
+	moved =3D sit9531x_dpll_intsync_src_connected(sitdev, sitdpll) !=3D=0A=
+		was_connected;=0A=
+=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc) {=0A=
+		struct dpll_pin *dpll_pin;=0A=
+=0A=
+		if (rc !=3D -EBUSY && rc !=3D -EINVAL && rc !=3D -EOPNOTSUPP)=0A=
+			NL_SET_ERR_MSG(extack,=0A=
+				       "Failed to set INTSYNC source state");=0A=
+		/*=0A=
+		 * Runs under the core's lock, as __dpll_pin_change_ntf()=0A=
+		 * requires.=0A=
+		 */=0A=
+		dpll_pin =3D READ_ONCE(dpin->dpll_pin);=0A=
+		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {=0A=
+			mutex_lock(&sitdev->multiop_lock);=0A=
+			sitdev->intsync_ntf_pending =3D true;=0A=
+			mutex_unlock(&sitdev->multiop_lock);=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_intsync_src_pin_ops =3D {=
=0A=
+	.direction_get		=3D sit9531x_dpll_output_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_intsync_src_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_intsync_src_state_on_dpll_set,=0A=
+};=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_intsync_dst_state_on_dpll_get(const struct dpll_pin *pin,=0A=
+					    void *pin_priv,=0A=
+					    const struct dpll_device *dpll,=0A=
+					    void *dpll_priv,=0A=
+					    enum dpll_pin_state *state,=0A=
+					    struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_dpll_selection_state_get(sitdev, sitdpll,=0A=
+					  SIT9531X_INTSYNC_PIN_ID, state);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/* INTSYNC is an internal line; only the per-PLL priority table is touched=
. */=0A=
+static int=0A=
+sit9531x_dpll_intsync_dst_state_on_dpll_set(const struct dpll_pin *pin,=0A=
+					    void *pin_priv,=0A=
+					    const struct dpll_device *dpll,=0A=
+					    void *dpll_priv,=0A=
+					    enum dpll_pin_state state,=0A=
+					    struct netlink_ext_ack *extack)=0A=
+{=0A=
+	u8 hw_src =3D sit9531x_input_hw_src(SIT9531X_INTSYNC_PIN_ID);=0A=
+	struct sit9531x_dpll_pin *dpin =3D pin_priv;=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return sit9531x_dpll_manual_select_refuse(extack);=0A=
+	}=0A=
+	rc =3D sit9531x_dpll_intsync_refresh(sitdev, extack);=0A=
+	if (rc) {=0A=
+		mutex_unlock(&sitdev->multiop_lock);=0A=
+		return rc;=0A=
+	}=0A=
+	switch (state) {=0A=
+	case DPLL_PIN_STATE_DISCONNECTED:=0A=
+		rc =3D sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);=0A=
+		break;=0A=
+	case DPLL_PIN_STATE_CONNECTED:=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Device selects its reference by priority; use selectable");=0A=
+		rc =3D -EOPNOTSUPP;=0A=
+		break;=0A=
+	case DPLL_PIN_STATE_SELECTABLE:=0A=
+		rc =3D sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);=0A=
+		break;=0A=
+	default:=0A=
+		rc =3D -EINVAL;=0A=
+		break;=0A=
+	}=0A=
+=0A=
+	/* As for an input pin: the core notifies this request */=0A=
+	if (!rc)=0A=
+		sit9531x_dpll_pin_baseline(dpin);=0A=
+=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	if (rc =3D=3D -ENOSPC)=0A=
+		NL_SET_ERR_MSG(extack,=0A=
+			       "Priority table is full of unique sources on this PLL");=0A=
+	else if (rc && rc !=3D -EINVAL && rc !=3D -EOPNOTSUPP)=0A=
+		NL_SET_ERR_MSG(extack, "Failed to set INTSYNC input state");=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+static int=0A=
+sit9531x_dpll_intsync_dst_operstate_on_dpll_get(const struct dpll_pin *pin=
,=0A=
+						void *pin_priv,=0A=
+						const struct dpll_device *dpll,=0A=
+						void *dpll_priv,=0A=
+						enum dpll_pin_operstate *state,=0A=
+						struct netlink_ext_ack *extack)=0A=
+{=0A=
+	struct sit9531x_dpll *sitdpll =3D dpll_priv;=0A=
+	struct sit9531x_dev *sitdev =3D sitdpll->dev;=0A=
+=0A=
+	mutex_lock(&sitdev->multiop_lock);=0A=
+	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll,=0A=
+					      SIT9531X_INTSYNC_PIN_ID,=0A=
+					      state);=0A=
+	mutex_unlock(&sitdev->multiop_lock);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * The destination pin id SIT9531X_INTSYNC_PIN_ID is one past the end of r=
ef[];=0A=
+ * do not add ops that index ref[id].=0A=
+ */=0A=
+static const struct dpll_pin_ops sit9531x_dpll_intsync_dst_pin_ops =3D {=
=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_intsync_dst_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_intsync_dst_state_on_dpll_set,=0A=
+	.operstate_on_dpll_get	=3D=0A=
+		sit9531x_dpll_intsync_dst_operstate_on_dpll_get,=0A=
+	.prio_get		=3D sit9531x_dpll_input_pin_prio_get,=0A=
+	.prio_set		=3D sit9531x_dpll_input_pin_prio_set,=0A=
+};=0A=
+=0A=
+static const struct dpll_pin_ops sit9531x_dpll_intsync_dst_pin_manual_ops =
=3D {=0A=
+	.direction_get		=3D sit9531x_dpll_input_pin_direction_get,=0A=
+	.state_on_dpll_get	=3D sit9531x_dpll_intsync_dst_state_on_dpll_get,=0A=
+	.state_on_dpll_set	=3D sit9531x_dpll_manual_pin_state_on_dpll_set,=0A=
+	.prio_set		=3D sit9531x_dpll_manual_pin_prio_set,=0A=
+	.operstate_on_dpll_get	=3D=0A=
+		sit9531x_dpll_intsync_dst_operstate_on_dpll_get,=0A=
+};=0A=
+=0A=
 /*=0A=
  * The XO is the OCXO source of the PLL's table and reads as any input doe=
s;=0A=
  * its priority is the one the table sorts that source by. It has no sette=
r.=0A=
@@ -1143,8 +1486,11 @@ sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll=
_pin *pin)=0A=
 	const struct sit9531x_dev *sitdev =3D pin->dpll->dev;=0A=
 	bool manual;=0A=
 =0A=
-	if (!sit9531x_dpll_is_input_pin(pin))=0A=
+	if (!sit9531x_dpll_is_input_pin(pin)) {=0A=
+		if (sit9531x_dpll_is_intsync_src_pin(pin))=0A=
+			return &sit9531x_dpll_intsync_src_pin_ops;=0A=
 		return &sit9531x_dpll_output_pin_ops;=0A=
+	}=0A=
 	/* As read at probe, before any pin is registered */=0A=
 	manual =3D sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input;=
=0A=
 	/* Another PLL's output as source 5 has no rate to report */=0A=
@@ -1155,6 +1501,9 @@ sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_=
pin *pin)=0A=
 	if (sit9531x_dpll_is_xo_pin(pin))=0A=
 		return manual ? &sit9531x_dpll_xo_pin_manual_ops :=0A=
 				&sit9531x_dpll_xo_pin_ops;=0A=
+	if (sit9531x_dpll_is_intsync_pin(pin))=0A=
+		return manual ? &sit9531x_dpll_intsync_dst_pin_manual_ops :=0A=
+				&sit9531x_dpll_intsync_dst_pin_ops;=0A=
 	/*=0A=
 	 * Set before any pin of the input is published and not written again.=0A=
 	 */=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
index 87cdab132026..5c1349021b5b 100644=0A=
--- a/drivers/dpll/sit9531x/regs.h=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -23,6 +23,7 @@=0A=
 #define SIT9531X_PAGE_OUTSYS0		0x03=0A=
 #define SIT9531X_PAGE_OUTSYS1		0x04=0A=
 #define SIT9531X_PAGE_PLLA			0x0A=0A=
+#define SIT9531X_PAGE_PLLA_EXT		0x1A=0A=
 =0A=
 /* Reg 0x03 holds an unrelated revision byte, not part of the variant ID *=
/=0A=
 #define SIT9531X_REG_VARIANT_ID		SIT9531X_REG(0x00, 0x02)=0A=
@@ -46,6 +47,10 @@=0A=
 #define SIT9531X_REG_HO_FREEZE_STATUS	SIT9531X_REG(0x00, 0x0A)=0A=
 #define SIT9531X_REG_HO_FREEZE_NOTIF	SIT9531X_REG(0x00, 0x0B)=0A=
 =0A=
+/* INTSYNC (inter-PLL synchronization) global enable */=0A=
+#define SIT9531X_REG_INTSYNC_GLOBAL		SIT9531X_REG(0x00, 0x40)=0A=
+#define SIT9531X_INTSYNC_EN_BIT		6=0A=
+=0A=
 /*=0A=
  * Priority table: six registers per PLL from 0x16 + 6 * PLL, holding slot=
s=0A=
  * 0-10 and the active-reference nibble; slot 2n in [7:4], 2n+1 in [3:0].=
=0A=
@@ -247,6 +252,12 @@=0A=
 #define SIT9531X_PLL_REG_ACTIVE		0x02=0A=
 #define SIT9531X_PLL_ACTIVE_BIT		BIT(0)  /* PLL reached active state */=0A=
 =0A=
+/* PLL EXT page INTSYNC configuration registers */=0A=
+#define SIT9531X_PLL_EXT_PAGE(_idx)	(SIT9531X_PAGE_PLLA_EXT + (_idx))=0A=
+=0A=
+/* INTSYNC is generated from PLLB only */=0A=
+#define SIT9531X_INTSYNC_SRC_PLL	1=0A=
+=0A=
 #define SIT9531X_PLL_STATUS_OUTER_DIS	BIT(5)=0A=
 =0A=
 /*=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
