Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797634773;
	b=SZgA8/WMwRuV23BNJNmVueNf6BpAq6lsd68TBugdTcjT/NSB7p++JyJE8qwpIkG0WK7g
	 cvCnJ2EazCrlRkPFLH3UFHXw118UfirFY0guxKyecaizy2bM6B+OZjFQ4c0hCXFZoglzh
	 gkPVLaP+FEe5Kq5DYIW6Tdxn21G0kO/RXdybeDaBeQJQKM3sDKOs+WVvZ4D+O5mWGXklS
	 IZuDGMP5B2iXmvZFyweeBWYTzq5awQyrSpBoSpjk4+Qj1auGF4TOsaB8rvxE+JmnBHrwH
	 jAZDKvxdriHjy07RPdDpx4IfpqcuDaHLuA6qxPPDLSwdHBRSZlEAk+8gzB4s+lz0FBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634773;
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
	bh=mw/TA+kv5GWmgk1of5Ga5zMpoY76iX3o4I+6TF2DK5E=;
	b=ausqcDtIQ+Hiohw3VeaqMUD3KH9N+sQFjVnlXjwDsAAkXNbvEJvyGNHSTg3sT+Y9tqgn
	 Ih7orTdEgH+7kIq2fxCdPFUxCaWkz1GbHQ8gacSrwxJLBLGmQ9aDgWdc3kNbXiC+w/XG7
	 gJPRKDoWnUT0f3i8n5KmRSkiCvx/Z/g3Boxa76KIQYNAmlYbry5E6pUPmB8z7RG1vwj6W
	 rJ+ML4VHrE5KzO21hJoOs9UM2eXGjNSx+Ezg0qa7VNL+c7KeHJ2sEJ/ixaUsp6Ce+WvzM
	 MSn73sJqaHR+xiN9Uug/gL4iLHHVvCFIEh9zgGmQbS3GIDmUbKyZCI73L7RSC444S8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=WLzs9yY8;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=yyRZGowH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.183
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.183])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5D9606A32D;
	Fri, 18 Dec 2026 22:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC5D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=WLzs9yY8;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=yyRZGowH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=mw/TA+kv5GWmgk1of5Ga5zMpoY76iX3o4I+6TF2DK5E=;
 b=WLzs9yY8TiRgyZe/6aMkVISVlKN+ojqz7grCjmoo0W0OqxXU54C3hjXAiNsIZ4qjiioPYJ6R3rsPhfQ93D/bVWHXs/5N33WRGgan6i5S4zRHoG5fHsMec1e8D/e3rXZ/EDvWKlbASdOCwbJ0j900oVI8UCigysDRpWB6Pw+9/qioPbobmcHWhOBCG25cJ1lTNgvqP6eNYEVEoDmCkXaA5KTP55w4wRdXRW1070daFYXd/Oxo306Kn267ZT3zh1s+SC5xOigYfesmLu9A0oHg6FrF7quGDPRInBxKvzuO2xM8bLXk9vyfMpGfVatQYk7kYubVHDoDVAL+2LiZiYEzWQ==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11021113.outbound.protection.outlook.com [40.93.194.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id F1462B0006A;
	Fri, 18 Dec 2026 22:59:30 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iKdIFFSzSnWdSsJlgJ7pYDaOfQtZB+tas+GIacS3/yHU6PAEGEClRzPctNYbT+yX9HIEB05h9UNcxKiiAvdWAy9dCVgq9QVgDk3XZmlAMlvfXQaZ9VhY9/g76N2HECV4b/cXOC/dXiTq6X661VAaVw3zPTUxA8DOF9qkX3DE/mstmNE+fuVSNNkM2NSx4EQJoyLhQzQSW823zIUz5Xx5xFwjQNmfiQy/vp69YbczeVVzVlhstT36ei3x9xzsx9CWXdQ7B0e6TBLPOlA0O2mIbdN+ki3TEpL5fMQV/+tSxxVdMzNTXdyetNBj1onYnNHpse1u+H4V7XFPM34ncee0sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mw/TA+kv5GWmgk1of5Ga5zMpoY76iX3o4I+6TF2DK5E=;
 b=tNsZ4b2gGTEtPZ/Q/obOi4TYa7UFbV+RkS2aqyZpdxacjxyOJoIO1A7cZtQjeRCHvTDiQ+aB8Sej/Y3RSZ/q+K8qHsOJxISW1v/I94sR1iB5NgA42GwPA5C6nAu7jXSsOC6JWgs8lET4FfC5fjYxwe7rmuIOng0+EvSk0sgZ0lXsRt7qQEbJth/sddf6YBTaX1Wy/dZz9CWSIRMYKlz9NZzM/tFV2TZ5Jcb0l0j9+LF0cB9t/jx5umAfo8Cw9j3SGvG//+F218djPVo10hFdkPSbW+FPPC2flqfKIP3YBrmndeVtsBfepC208tty5SVMjpScOUdBqytSZYxw1n1yCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mw/TA+kv5GWmgk1of5Ga5zMpoY76iX3o4I+6TF2DK5E=;
 b=yyRZGowH0BUASui7fpNtIKX//06iwXxSZomOjR5m700xZ7Y6enGp8bLLQcjHErJOehAu1qEycx6dczJTe3qesRxVoPDn50TLx+zYLoJUclCJE/q2hfYHpvq7hi4aIKqHb3IUUDAX8N/JFjuYdv7K9LWS53vjobBoVCz3VHGZlACMZw4zyzFAwZvJhMW977aq8iGtNdP///xXtdW2Z6fPRWkqdbJL9N/7taHFhUVhvdoonsfCNQjcycik2oMtPAjPQ55aS3+LKKM1Mm08f/eVD43TWc8I6eByeDEXTF+Pa02SoCqZdGrpmpPQEoKVtubf1mpaKS4PbSyq1ptYcFesQg==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB6205.namprd20.prod.outlook.com
 (2603:10b6:510:295::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:59:28 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 18 Dec 2026
 22:59:28 +0000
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
Subject: [PATCH net-next v19 04/13] dpll: add basic SiTime SiT9531x support
Thread-Topic: [PATCH net-next v19 04/13] dpll: add basic SiTime SiT9531x
 support
Thread-Index: AQHdj0Nvh0q+pgEXBEe27D52QdrV6A==
Date: Fri, 18 Dec 2026 22:59:28 +0000
Message-ID: <20261218225925.63198-5-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: aaea3014-183b-4e32-d319-08df5d5a9208
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|22082099003|38070700021|18002099003|261028144727099003|261026140227099003|10067099003|261021121427099003|261026121527099003|261022075727099003|261102123227099003|261022105027099003|261022113327099003|261009223027099003|6133799003|56012099006|5023799004|3023799007;
x-microsoft-antispam-message-info:
 s2r9Pr8cXKvFjeo3gOzDGb58eiOwp3MyBRG3DrIhWFLbbJdy7JwOMoPoNy7CZsL/AImpTK6slpDI4MKOqOW2oe4Kduhve6p9QWWJWuT5N73Sf132k1pLLlIDucxhVD4g53C9cK/R58luEnXUIrIgUWBCd0/6dk5PrKeMC8MC4uiymVt/8iCK4giRAuo3B9mXPCxiDLtsnoUIiLPG2WZNSABMfFBe62BUEcrkRBzuxUwmVji5zXt9o4ZoAHzE5WxzbTkl6Zkfnx3azae9bTpADyISRmlX+w3l7KjeScm+QnMw34FUwDiWsZwtYxq9wkGNY7umekOCur8L6RyGXOCci1NSSgLEp4l1xWlQ+rBl2x0gyasoP0xnnalMZnK/zFVkctZOYUnaH4PgVw8JF0/ZYiNMSvpEkGo6c0KbLNYTP+s8WsRLpXGCYRWjVmvAGqmnCEpt/KnEk9sfvcexSz2nbB5F7zLwYTX+VXMwqJQrCJDRO19rBM9upELnj1b0iNXzB26i6hNHhyH3mglGgUV/EH0CqbnV4pj8ak/wUPag4akW0xOabhrKRcPkzwiWy2+aT1ozDBT84WNyDwwooW603VOC5+xSCTeNV27ev7Mihk6TpGOE+uC5GKNVp0Ksfahy2RyGlK0iiRfU1HJiKJczdRKHUZLP7LJ3T5jcjMPOrw2H2i0euKOhy8KX5aPSiQJ2QqgXtXJljor8zBXVI7orZUsZdvJnjwZNaf1IFuLPtZs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(22082099003)(38070700021)(18002099003)(261028144727099003)(261026140227099003)(10067099003)(261021121427099003)(261026121527099003)(261022075727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261009223027099003)(6133799003)(56012099006)(5023799004)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?MVCxaEM6EXpzzUgiDXaD3JN4sqAFSNDxTwRFQitvSFzRguXoszqJA2XkxW?=
 =?iso-8859-1?Q?BRQA4bR4VXhAGVt+EfFQPtSd7r9/qBwk9dyiiqOg8gMzfj2Js/LqixcgoA?=
 =?iso-8859-1?Q?7dHAkBX9GC6joxCdC7LKJaMIFs+9+GxDPaSEzvWwmzM/QhrgMDPqP5oMWn?=
 =?iso-8859-1?Q?x9dSgmokl7psRpi3bij0ICzbGHn9/PT2PtWqQfQsPQrgG9co4EXvyf6TI9?=
 =?iso-8859-1?Q?eQ0hw4cB0D4wD7em8gy5XmePRPLMMYQcr731cGd30rsXkcr+yaHVgeT+S4?=
 =?iso-8859-1?Q?PwgHilUyUv6jTjsb/3kM2KAIk4BDz9BV3EllU9luQAWVoljTqLm3NWW+0V?=
 =?iso-8859-1?Q?8A2qQCZaaUZRg+QHrTUvScOUncu1jAQYzQEbm4bD/K49SfwOroQ2yWUB6p?=
 =?iso-8859-1?Q?6NIV2o6x5kcaNBnB9H3XbgVhCcNajpAjyaHZOIhxCpM2uksxyAxscUnYE0?=
 =?iso-8859-1?Q?L0mciNetgm/q471521s9uQo+VPybVZ/O5drVH0P+6D/e6bT1Sw3QMWoRiQ?=
 =?iso-8859-1?Q?Bo7cw9hwn0q0w0oeyVCgohlHO0rX/X7ycWn+KsJt6AqJpsWCah5/jYSjSW?=
 =?iso-8859-1?Q?bxdMi6z/xxsw10NvEMEzf+HRWO61cVrotjeJ+k/wvq9jmDkFdIeLS+8FFr?=
 =?iso-8859-1?Q?LdvUlPH55eAmkfxxYeKd1qY5qRLz4NC0fxSMm29SR9UPYxWPghJoHB+YuQ?=
 =?iso-8859-1?Q?8n3xrgyRP6ad2aXXyqqjMiHjPax+5xLhlUIyDeHEb2j45mvlmrPnikk1rn?=
 =?iso-8859-1?Q?iicPxhgrlMez7q7YplbQz8maD8JOnBQFAqUeVGF9P9jEarD8egTrs5pbiQ?=
 =?iso-8859-1?Q?YkQM8AN3wl59KT/fpWU48Xt8TF5Oz+5duqqmCdUUL/SURThb7RwfQMVYfm?=
 =?iso-8859-1?Q?DTaLvRrNrHwGLaolcROmNXDDuWPJtagxw8T04u7azCh9XMg8l13KrLRZtt?=
 =?iso-8859-1?Q?y5/jpAs8NqMpyiCoDz7YJxnq4PLgxnGxSQIn1OYpGHRlYa/gHiF62UAHuF?=
 =?iso-8859-1?Q?Db9fHVKy5q22A/ZncvyBP7tv8IofN01xtBIbfebEhyact8STKW13rdgB5R?=
 =?iso-8859-1?Q?lsrVqBJgkuR5HOpbPQ+FS0BU0TWPkgiGYQHZRnrwIPaYmmFsyL/8cLp+dz?=
 =?iso-8859-1?Q?e1CcDQD9Ok9PyQO9kIRYP9zCKONmc+aA+LkL2xTV3PUc7lAPpW+0Lsv39a?=
 =?iso-8859-1?Q?fa4zbgbny6AoN4Oc+lAYNRsRPJAqseN4RAMXCBbNtYAfMy/WuiM3vrnZBq?=
 =?iso-8859-1?Q?Ii8cHmHQdGcFIea4VRaTwUNj0xzuy8rmsADL8fNgOw2z6k2dAz6Y0XdKy0?=
 =?iso-8859-1?Q?cGQzagBROj0B7xuEuoGjxHp8IOiLYqsJFuYSHLZGTN8D2MQeBS3mEnGVV0?=
 =?iso-8859-1?Q?AliD0QPzf+p4l4njBU/sUiWwR7fY8hmBlnPVZvKXq7XN8BUXzG7VQGbEcc?=
 =?iso-8859-1?Q?b5OuaIZHyvWLQLda6OinaPp5udFmuOSX1TGQOLplFsuTh5KTV1wCuyr2vP?=
 =?iso-8859-1?Q?/tTV2dHh4razw8aD/6cxONfQC2//iJ1mALpFi8LzkSvBplsr8FfwlNtqtj?=
 =?iso-8859-1?Q?DjZE336t6NSPdLDd3r/THmZA7x44C82bSYM742A1DI8QPpd/Te2syZQ9u4?=
 =?iso-8859-1?Q?PaQsRDXQ33cdHJ4c20AMr7wsnAcimYM61pMDvrvlsvSyny5/ifDINutwIA?=
 =?iso-8859-1?Q?BrGtCcRJl8mJ3/BuBnIj6905hq95o9jiOUKuSs7kp/c50A8Eqp0WFKOGKf?=
 =?iso-8859-1?Q?kjoRMHDHII2M4BlCq1Tdo9zaoEtZVd/LEspcvLIyGFmKDi?=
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
	PptBJs81iGOfozY5N+SNAEhM3pGmwVt8ddsmRnQ0myq3qwr3AN9DQ4qboLQagibeGJ6V3Zckjd/BtEWRFKeRvXMFza49SwnXKJCSl0GhdqM0oZl1cU3IsFzO6LtGB+v4d+V+esXAeTUJxwQkkLhU8uo7UD7L7M8Gk+JVOvE/IXuYtGr+f5VYnKn+sZlVjrbwWPcWi73QeRUESX2pI96aU1nL6MJnizI5Sw3aXcUOgEKuoEa/XUr9y44uql7lYyob9cyLAnBRmbS6M+7icx8fcAL1+/PqYRA5FajZfRULwnGuwddX/k/WCRvfFP5ANCxLtNtZBjA0jtJhKmyFdjc5DQ==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aaea3014-183b-4e32-d319-08df5d5a9208
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 22:59:28.5814
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Rr1R3/RnYJqsNlKYfoptIk1QRPnPRIMtKuBEgeIA/ORGOGJr39kjl6OzVHetrZU/IhMnzXcfWOxufPtAOwPXVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB6205
X-MDID: 1797634771-kA7Oa6D-BO0K
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797634771;kA7Oa6D-BO0K;<arouhi@sitime.com>;d2b7ade458c5b96b5086c61304240c87
X-PPE-TRUSTED: V=1;DIR=OUT;

From: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
=0A=
Add the I2C probe for the SiTime SiT9531x family: four PLLs, up to eight=0A=
inputs and twelve outputs, configured from efuse or a blob applied=0A=
before binding. Later patches register its DPLL devices and pins.=0A=
=0A=
The register space is 32 pages of 256 registers, selected through offset=0A=
0xFF of any page. The regmap is the flat 256-byte window, uncached; the=0A=
accessors select the page under a lock and forget it on a failed=0A=
transfer. A regmap paged range writes the cached selector before the=0A=
bus, so a failed write would leave the cache on a page the part did not=0A=
select. At unbind, or on a probe failure after the first access, the=0A=
driver selects page 0, the reset default.=0A=
=0A=
Probe gets the reset line, the XO and every supply before it enables=0A=
any, so a deferral does not switch off a running part. It releases reset=0A=
without a pulse, keeping the configuration, waits the datasheet TSTART=0A=
(10 ms) and matches the ID register to the named part. Teardown gives=0A=
the line back before the rails go off; RSTB's pull-up keeps reset=0A=
deasserted. A clock or rail the part needs with no driver bound is=0A=
marked always-on by its provider.=0A=
=0A=
Suggested-by: Ivan Vecera <ivecera@redhat.com>=0A=
Signed-off-by: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
Co-developed-by: Ali Rouhi <arouhi@sitime.com>=0A=
Signed-off-by: Ali Rouhi <arouhi@sitime.com>=0A=
---=0A=
 MAINTAINERS                    |   1 +=0A=
 drivers/dpll/Kconfig           |   2 +=0A=
 drivers/dpll/Makefile          |   1 +=0A=
 drivers/dpll/sit9531x/Kconfig  |  13 ++=0A=
 drivers/dpll/sit9531x/Makefile |   4 +=0A=
 drivers/dpll/sit9531x/core.c   | 397 +++++++++++++++++++++++++++++++++=0A=
 drivers/dpll/sit9531x/core.h   |  74 ++++++=0A=
 drivers/dpll/sit9531x/regs.h   |  29 +++=0A=
 8 files changed, 521 insertions(+)=0A=
 create mode 100644 drivers/dpll/sit9531x/Kconfig=0A=
 create mode 100644 drivers/dpll/sit9531x/Makefile=0A=
 create mode 100644 drivers/dpll/sit9531x/core.c=0A=
 create mode 100644 drivers/dpll/sit9531x/core.h=0A=
 create mode 100644 drivers/dpll/sit9531x/regs.h=0A=
=0A=
diff --git a/MAINTAINERS b/MAINTAINERS=0A=
index 263ef6198bc1..79f8faf55d1f 100644=0A=
--- a/MAINTAINERS=0A=
+++ b/MAINTAINERS=0A=
@@ -25964,6 +25964,7 @@ M:	Ali Rouhi <arouhi@sitime.com>=0A=
 L:	netdev@vger.kernel.org=0A=
 S:	Maintained=0A=
 F:	Documentation/devicetree/bindings/dpll/sitime,sit95316.yaml=0A=
+F:	drivers/dpll/sit9531x/=0A=
 =0A=
 SL28 CPLD MFD DRIVER=0A=
 M:	Michael Walle <mwalle@kernel.org>=0A=
diff --git a/drivers/dpll/Kconfig b/drivers/dpll/Kconfig=0A=
index c6bd5392ce87..fce27798c36f 100644=0A=
--- a/drivers/dpll/Kconfig=0A=
+++ b/drivers/dpll/Kconfig=0A=
@@ -23,6 +23,8 @@ config DPLL_REFCNT_TRACKER=0A=
 =0A=
 	  If unsure, say N.=0A=
 =0A=
+source "drivers/dpll/sit9531x/Kconfig"=0A=
+=0A=
 source "drivers/dpll/zl3073x/Kconfig"=0A=
 source "drivers/dpll/dpllsim/Kconfig"=0A=
 =0A=
diff --git a/drivers/dpll/Makefile b/drivers/dpll/Makefile=0A=
index 1ee1daa3a46c..208eca942e55 100644=0A=
--- a/drivers/dpll/Makefile=0A=
+++ b/drivers/dpll/Makefile=0A=
@@ -8,5 +8,6 @@ dpll-y                  +=3D dpll_core.o=0A=
 dpll-y                  +=3D dpll_netlink.o=0A=
 dpll-y                  +=3D dpll_nl.o=0A=
 =0A=
+obj-$(CONFIG_SIT9531X_DPLL)	+=3D sit9531x/=0A=
 obj-$(CONFIG_ZL3073X)	+=3D zl3073x/=0A=
 obj-$(CONFIG_DPLLSIM)	+=3D dpllsim/=0A=
diff --git a/drivers/dpll/sit9531x/Kconfig b/drivers/dpll/sit9531x/Kconfig=
=0A=
new file mode 100644=0A=
index 000000000000..ac5b7f31a034=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/Kconfig=0A=
@@ -0,0 +1,13 @@=0A=
+# SPDX-License-Identifier: GPL-2.0-only=0A=
+=0A=
+config SIT9531X_DPLL=0A=
+	tristate "SiTime SiT9531x DPLL driver"=0A=
+	depends on I2C && NET=0A=
+	select DPLL=0A=
+	select REGMAP_I2C=0A=
+	help=0A=
+	  Driver for SiTime SiT9531x family clock generators=0A=
+	  (SiT95317, SiT95316).=0A=
+=0A=
+	  To compile this driver as a module, choose M here: the=0A=
+	  module will be called sit9531x.=0A=
diff --git a/drivers/dpll/sit9531x/Makefile b/drivers/dpll/sit9531x/Makefil=
e=0A=
new file mode 100644=0A=
index 000000000000..a221fe55386a=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/Makefile=0A=
@@ -0,0 +1,4 @@=0A=
+# SPDX-License-Identifier: GPL-2.0-only=0A=
+=0A=
+obj-$(CONFIG_SIT9531X_DPLL) +=3D sit9531x.o=0A=
+sit9531x-y :=3D core.o=0A=
diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c=0A=
new file mode 100644=0A=
index 000000000000..5d19d9746ac4=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/core.c=0A=
@@ -0,0 +1,397 @@=0A=
+// SPDX-License-Identifier: GPL-2.0=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL core driver=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * I2C probe, paged regmap configuration and register access helpers.=0A=
+ */=0A=
+=0A=
+#include <linux/bits.h>=0A=
+#include <linux/clk.h>=0A=
+#include <linux/delay.h>=0A=
+#include <linux/dev_printk.h>=0A=
+#include <linux/device.h>=0A=
+#include <linux/gpio/consumer.h>=0A=
+#include <linux/i2c.h>=0A=
+#include <linux/kernel.h>=0A=
+#include <linux/module.h>=0A=
+#include <linux/property.h>=0A=
+#include <linux/regmap.h>=0A=
+#include <linux/regulator/consumer.h>=0A=
+=0A=
+#include "core.h"=0A=
+#include "regs.h"=0A=
+=0A=
+#define SIT9531X_CHIP(_id, _nin, _nout, _name, _map) \=0A=
+	{ .id =3D (_id), .num_inputs =3D (_nin), .num_outputs =3D (_nout), \=0A=
+	  .name =3D (_name), .clkout_map =3D (_map) }=0A=
+=0A=
+/* Per-variant output index -> physical slot mapping */=0A=
+static const u8 clkout_map_95317[] =3D {0, 3, 4, 5, 7, 8, 9, 11};=0A=
+static const u8 clkout_map_95316[] =3D {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, =
11};=0A=
+=0A=
+static const struct sit9531x_chip_info sit9531x_chip_ids[] =3D {=0A=
+	SIT9531X_CHIP(SIT9531X_VARIANT_ID_95317, 8, 8, "SiT95317",=0A=
+		      clkout_map_95317),=0A=
+	SIT9531X_CHIP(SIT9531X_VARIANT_ID_95316, 8, 12, "SiT95316",=0A=
+		      clkout_map_95316),=0A=
+};=0A=
+=0A=
+/*=0A=
+ * One 256-register page is visible at a time, selected by offset 0xFF on =
every=0A=
+ * page. The map covers that window, uncached; the accessors select the pa=
ge.=0A=
+ */=0A=
+static const struct regmap_config sit9531x_regmap_config =3D {=0A=
+	.reg_bits	=3D 8,=0A=
+	.val_bits	=3D 8,=0A=
+	.max_register	=3D SIT9531X_PAGE_SEL,=0A=
+	.cache_type	=3D REGCACHE_NONE,=0A=
+};=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_page_select(struct sit9531x_dev *sitdev, int page)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	if (sitdev->page =3D=3D page)=0A=
+		return 0;=0A=
+=0A=
+	sitdev->page =3D -1;=0A=
+	rc =3D regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, page);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	sitdev->page =3D page;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Leave page 0 selected when the driver lets go of the part, the page it =
comes=0A=
+ * out of reset with, so whatever reads it next (I2C tools, the next probe=
)=0A=
+ * finds it there. Written without the cache: user space may have moved it=
.=0A=
+ */=0A=
+static void sit9531x_page_reset(void *ptr)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D ptr;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	if (regmap_write(sitdev->regmap, SIT9531X_PAGE_SEL, 0))=0A=
+		sitdev->page =3D -1;=0A=
+	else=0A=
+		sitdev->page =3D 0;=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+}=0A=
+=0A=
+/* Caller holds page_lock. */=0A=
+static int sit9531x_read_locked(struct sit9531x_dev *sitdev, unsigned int =
reg,=0A=
+				unsigned int *val)=0A=
+{=0A=
+	int rc;=0A=
+=0A=
+	rc =3D sit9531x_page_select(sitdev, SIT9531X_REG_PAGE(reg));=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	rc =3D regmap_read(sitdev->regmap, SIT9531X_REG_OFFSET(reg), val);=0A=
+	if (rc)=0A=
+		sitdev->page =3D -1;=0A=
+=0A=
+	return rc;=0A=
+}=0A=
+=0A=
+/* @reg is a SIT9531X_REG(page, offset) value. */=0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg,=0A=
+		     u8 *val)=0A=
+{=0A=
+	unsigned int tmp;=0A=
+	int rc;=0A=
+=0A=
+	mutex_lock(&sitdev->page_lock);=0A=
+	rc =3D sit9531x_read_locked(sitdev, reg, &tmp);=0A=
+	mutex_unlock(&sitdev->page_lock);=0A=
+	if (rc) {=0A=
+		dev_err_ratelimited(sitdev->dev,=0A=
+				    "Failed to read page 0x%02x reg 0x%02x: %d\n",=0A=
+				    SIT9531X_REG_PAGE(reg),=0A=
+				    SIT9531X_REG_OFFSET(reg), rc);=0A=
+		return rc;=0A=
+	}=0A=
+	*val =3D (u8)tmp;=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_read_variant_id(struct sit9531x_dev *sitdev, u8 *id)=
=0A=
+{=0A=
+	return sit9531x_read_u8(sitdev, SIT9531X_REG_VARIANT_ID, id);=0A=
+}=0A=
+=0A=
+static const struct sit9531x_chip_info *sit9531x_match_variant(u8 id)=0A=
+{=0A=
+	unsigned int i;=0A=
+=0A=
+	for (i =3D 0; i < ARRAY_SIZE(sit9531x_chip_ids); i++) {=0A=
+		if (sit9531x_chip_ids[i].id =3D=3D id)=0A=
+			return &sit9531x_chip_ids[i];=0A=
+	}=0A=
+=0A=
+	return NULL;=0A=
+}=0A=
+=0A=
+static const char * const sit9531x_core_supplies[] =3D { "vdd", "vddin" };=
=0A=
+=0A=
+static const char * const sit95316_out_supplies[] =3D {=0A=
+	"vddo0_1", "vddo2", "vddo3", "vddo4", "vddo5", "vddo6", "vddo7",=0A=
+	"vddo8", "vddo9", "vddo10_11",=0A=
+};=0A=
+=0A=
+static const char * const sit95317_out_supplies[] =3D {=0A=
+	"vdds", "vddo0", "vddo1", "vddo2", "vddo3", "vddo4", "vddo5", "vddo6",=0A=
+	"vddo7",=0A=
+};=0A=
+=0A=
+static void sit9531x_regulator_disable(void *data)=0A=
+{=0A=
+	regulator_disable(data);=0A=
+}=0A=
+=0A=
+static void sit9531x_clk_disable(void *data)=0A=
+{=0A=
+	clk_disable_unprepare(data);=0A=
+}=0A=
+=0A=
+static void sit9531x_reset_release(void *data)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev =3D data;=0A=
+=0A=
+	if (gpiod_direction_input(sitdev->reset_gpio))=0A=
+		dev_warn(sitdev->dev, "reset line left driven at removal\n");=0A=
+}=0A=
+=0A=
+/*=0A=
+ * A SiT95317 by its compatible, or by the name a board file or new_device=
=0A=
+ * bound it with; for a DT node the name is the compatible's part.=0A=
+ */=0A=
+static bool sit9531x_named_95317(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	return device_is_compatible(sitdev->dev, "sitime,sit95317") ||=0A=
+	       sysfs_streq(sitdev->client->name, "sit95317") ||=0A=
+	       sysfs_streq(sitdev->client->name, "sitime,sit95317");=0A=
+}=0A=
+=0A=
+/*=0A=
+ * Enable the supplies the binding names. VDD and VDDIN power every part a=
nd=0A=
+ * take a dummy regulator when the board does not describe them; VDDS and =
the=0A=
+ * output rails are optional. Every rail is got before any is enabled: a=
=0A=
+ * deferral after an enable would power-cycle a running part.=0A=
+ */=0A=
+static int sit9531x_supplies_enable(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct regulator *rails[ARRAY_SIZE(sit95316_out_supplies)] =3D {};=0A=
+	unsigned int i, n =3D ARRAY_SIZE(sit95316_out_supplies);=0A=
+	const char * const *names =3D sit95316_out_supplies;=0A=
+	int rc;=0A=
+=0A=
+	if (sit9531x_named_95317(sitdev)) {=0A=
+		names =3D sit95317_out_supplies;=0A=
+		n =3D ARRAY_SIZE(sit95317_out_supplies);=0A=
+	}=0A=
+	for (i =3D 0; i < n; i++) {=0A=
+		rails[i] =3D devm_regulator_get_optional(sitdev->dev, names[i]);=0A=
+		if (!IS_ERR(rails[i]))=0A=
+			continue;=0A=
+		rc =3D PTR_ERR(rails[i]);=0A=
+		rails[i] =3D NULL;=0A=
+		if (rc !=3D -ENODEV)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to get %s-supply\n",=0A=
+					     names[i]);=0A=
+	}=0A=
+=0A=
+	/* Gets both rails before it enables either */=0A=
+	rc =3D devm_regulator_bulk_get_enable(sitdev->dev,=0A=
+					    ARRAY_SIZE(sit9531x_core_supplies),=0A=
+					    sit9531x_core_supplies);=0A=
+	if (rc)=0A=
+		return dev_err_probe(sitdev->dev, rc,=0A=
+				     "Failed to enable the core supplies\n");=0A=
+=0A=
+	for (i =3D 0; i < n; i++) {=0A=
+		if (!rails[i])=0A=
+			continue;=0A=
+		rc =3D regulator_enable(rails[i]);=0A=
+		if (rc)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to enable %s-supply\n",=0A=
+					     names[i]);=0A=
+		rc =3D devm_add_action_or_reset(sitdev->dev,=0A=
+					      sit9531x_regulator_disable,=0A=
+					      rails[i]);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_dev_probe(struct sit9531x_dev *sitdev)=0A=
+{=0A=
+	struct clk *xtal_clk;=0A=
+	u8 variant_id, expect;=0A=
+	int rc;=0A=
+=0A=
+	/*=0A=
+	 * Request before enabling the XO: a probe deferral would gate the XO=0A=
+	 * and remove the reference of a running part.=0A=
+	 */=0A=
+	sitdev->reset_gpio =3D devm_gpiod_get_optional(sitdev->dev, "reset",=0A=
+						     GPIOD_ASIS);=0A=
+	if (IS_ERR(sitdev->reset_gpio))=0A=
+		return dev_err_probe(sitdev->dev, PTR_ERR(sitdev->reset_gpio),=0A=
+				     "Failed to request reset gpio\n");=0A=
+=0A=
+	/* Every rate the driver derives starts from the XO feeding XIN. */=0A=
+	xtal_clk =3D devm_clk_get_optional(sitdev->dev, "xtal");=0A=
+	if (IS_ERR(xtal_clk))=0A=
+		return dev_err_probe(sitdev->dev, PTR_ERR(xtal_clk),=0A=
+				     "Failed to get xtal clock\n");=0A=
+=0A=
+	/* No call below defers: the supplies get every rail first */=0A=
+	rc =3D sit9531x_supplies_enable(sitdev);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	rc =3D clk_prepare_enable(xtal_clk);=0A=
+	if (rc)=0A=
+		return dev_err_probe(sitdev->dev, rc,=0A=
+				     "Failed to enable xtal clock\n");=0A=
+	rc =3D devm_add_action_or_reset(sitdev->dev, sit9531x_clk_disable,=0A=
+				      xtal_clk);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	sitdev->xtal_freq =3D clk_get_rate(xtal_clk);=0A=
+	if (!sitdev->xtal_freq) {=0A=
+		u32 freq;=0A=
+=0A=
+		if (!device_property_read_u32(sitdev->dev, "clock-frequency",=0A=
+					      &freq))=0A=
+			sitdev->xtal_freq =3D freq;=0A=
+	}=0A=
+	if (!sitdev->xtal_freq)=0A=
+		return dev_err_probe(sitdev->dev, -EINVAL,=0A=
+				     "no xtal rate: provide clocks=3D<&xo> + clock-names=3D\"xtal\", o=
r a clock-frequency property\n");=0A=
+=0A=
+	/*=0A=
+	 * Keep reset deasserted, never pulse it: a reset discards the efuse or=
=0A=
+	 * pre-probe blob configuration. Drive it before the first access and=0A=
+	 * give it back before the rails go off: RSTB has an internal pull-up,=0A=
+	 * and a driven line could feed an unpowered part.=0A=
+	 */=0A=
+	if (sitdev->reset_gpio) {=0A=
+		rc =3D gpiod_direction_output(sitdev->reset_gpio, 0);=0A=
+		if (rc)=0A=
+			return dev_err_probe(sitdev->dev, rc,=0A=
+					     "Failed to release the reset line\n");=0A=
+		rc =3D devm_add_action_or_reset(sitdev->dev,=0A=
+					      sit9531x_reset_release, sitdev);=0A=
+		if (rc)=0A=
+			return rc;=0A=
+	}=0A=
+	/* Datasheet TSTART; RSTb release to I2C ready takes 1 ms of it */=0A=
+	fsleep(SIT9531X_START_US);=0A=
+=0A=
+	rc =3D sit9531x_read_variant_id(sitdev, &variant_id);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	/*=0A=
+	 * After the first access that worked; runs before the XO and the=0A=
+	 * supplies go off.=0A=
+	 */=0A=
+	rc =3D devm_add_action_or_reset(sitdev->dev, sit9531x_page_reset, sitdev)=
;=0A=
+	if (rc)=0A=
+		return rc;=0A=
+=0A=
+	sitdev->info =3D sit9531x_match_variant(variant_id);=0A=
+	if (!sitdev->info)=0A=
+		return dev_err_probe(sitdev->dev, -ENODEV,=0A=
+				     "Unknown variant ID: 0x%02x\n",=0A=
+				     variant_id);=0A=
+	/* The name chose the output rails; it must name this part */=0A=
+	expect =3D sit9531x_named_95317(sitdev) ? SIT9531X_VARIANT_ID_95317 :=0A=
+						SIT9531X_VARIANT_ID_95316;=0A=
+	if (variant_id !=3D expect)=0A=
+		return dev_err_probe(sitdev->dev, -ENODEV,=0A=
+				     "Variant ID 0x%02x does not match the part named %s\n",=0A=
+				     variant_id, sitdev->client->name);=0A=
+=0A=
+	rc =3D devm_mutex_init(sitdev->dev, &sitdev->multiop_lock);=0A=
+	if (rc)=0A=
+		return dev_err_probe(sitdev->dev, rc,=0A=
+				     "Failed to initialize mutex\n");=0A=
+=0A=
+	dev_dbg(sitdev->dev, "%s detected, %u inputs, %u outputs\n",=0A=
+		sitdev->info->name, sitdev->info->num_inputs,=0A=
+		sitdev->info->num_outputs);=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
+static int sit9531x_i2c_probe(struct i2c_client *client)=0A=
+{=0A=
+	struct sit9531x_dev *sitdev;=0A=
+	struct regmap *regmap;=0A=
+	int rc;=0A=
+=0A=
+	regmap =3D devm_regmap_init_i2c(client, &sit9531x_regmap_config);=0A=
+	if (IS_ERR(regmap))=0A=
+		return dev_err_probe(&client->dev, PTR_ERR(regmap),=0A=
+				     "Failed to initialize regmap\n");=0A=
+=0A=
+	sitdev =3D devm_kzalloc(&client->dev, sizeof(*sitdev), GFP_KERNEL);=0A=
+	if (!sitdev)=0A=
+		return -ENOMEM;=0A=
+=0A=
+	sitdev->dev =3D &client->dev;=0A=
+	sitdev->client =3D client;=0A=
+	sitdev->regmap =3D regmap;=0A=
+	sitdev->page =3D -1;=0A=
+	rc =3D devm_mutex_init(&client->dev, &sitdev->page_lock);=0A=
+	if (rc)=0A=
+		return rc;=0A=
+	i2c_set_clientdata(client, sitdev);=0A=
+=0A=
+	return sit9531x_dev_probe(sitdev);=0A=
+}=0A=
+=0A=
+static const struct of_device_id sit9531x_of_match[] =3D {=0A=
+	{ .compatible =3D "sitime,sit95316" },=0A=
+	{ .compatible =3D "sitime,sit95317" },=0A=
+	{ }=0A=
+};=0A=
+MODULE_DEVICE_TABLE(of, sit9531x_of_match);=0A=
+=0A=
+/* A board file or new_device names the part */=0A=
+static const struct i2c_device_id sit9531x_i2c_id[] =3D {=0A=
+	{ "sit95316" },=0A=
+	{ "sit95317" },=0A=
+	{ }=0A=
+};=0A=
+MODULE_DEVICE_TABLE(i2c, sit9531x_i2c_id);=0A=
+=0A=
+static struct i2c_driver sit9531x_i2c_driver =3D {=0A=
+	.driver			=3D {=0A=
+		.name		=3D "sit9531x",=0A=
+		.of_match_table	=3D sit9531x_of_match,=0A=
+	},=0A=
+	.probe		=3D sit9531x_i2c_probe,=0A=
+	.id_table	=3D sit9531x_i2c_id,=0A=
+};=0A=
+module_i2c_driver(sit9531x_i2c_driver);=0A=
+=0A=
+MODULE_AUTHOR("Ali Rouhi <arouhi@sitime.com>");=0A=
+MODULE_AUTHOR("Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>");=0A=
+MODULE_DESCRIPTION("SiTime SiT9531x DPLL subsystem driver");=0A=
+MODULE_LICENSE("GPL");=0A=
diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h=0A=
new file mode 100644=0A=
index 000000000000..8ebda010ed08=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/core.h=0A=
@@ -0,0 +1,74 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x DPLL core driver=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ *=0A=
+ * Device structure, register access helpers, and core function=0A=
+ * declarations.=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_CORE_H=0A=
+#define _SIT9531X_CORE_H=0A=
+=0A=
+#include <linux/gpio/consumer.h>=0A=
+#include <linux/i2c.h>=0A=
+#include <linux/mutex.h>=0A=
+#include <linux/regmap.h>=0A=
+#include <linux/types.h>=0A=
+=0A=
+#include "regs.h"=0A=
+=0A=
+/* TSTART: no I2C access is valid until 10 ms after the supplies are up */=
=0A=
+#define SIT9531X_START_US		10000=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_chip_info - chip variant identification=0A=
+ * @id: variant ID byte read from the device=0A=
+ * @num_inputs: number of input clock pins=0A=
+ * @num_outputs: number of output clock pins=0A=
+ * @name: variant name=0A=
+ * @clkout_map: physical slot of each output index=0A=
+ */=0A=
+struct sit9531x_chip_info {=0A=
+	u8		id;=0A=
+	u8		num_inputs;=0A=
+	u8		num_outputs;=0A=
+	const char	*name;=0A=
+	const u8	*clkout_map;=0A=
+};=0A=
+=0A=
+/*=0A=
+ * struct sit9531x_dev - SiT9531x device instance=0A=
+ * @dev: parent device=0A=
+ * @client: I2C client backing @regmap=0A=
+ * @regmap: the 256-byte register window=0A=
+ * @info: chip variant info=0A=
+ * @multiop_lock: serializes multi-register operations=0A=
+ * @page_lock: held across a page select and its transfer; nests inside=0A=
+ *   @multiop_lock=0A=
+ * @page: current page, -1 when unknown=0A=
+ * @xtal_freq: crystal frequency in Hz=0A=
+ * @reset_gpio: optional reset line, NULL if absent=0A=
+ */=0A=
+struct sit9531x_dev {=0A=
+	struct device			*dev;=0A=
+	struct i2c_client		*client;=0A=
+	struct regmap			*regmap;=0A=
+	const struct sit9531x_chip_info	*info;=0A=
+	/* Serializes multi-register sequences */=0A=
+	struct mutex			multiop_lock;=0A=
+	/* Serializes a page select and its transfer */=0A=
+	struct mutex			page_lock;=0A=
+	int				page;=0A=
+=0A=
+	u32			xtal_freq;=0A=
+=0A=
+	struct gpio_desc	*reset_gpio;=0A=
+};=0A=
+=0A=
+int sit9531x_read_u8(struct sit9531x_dev *sitdev, unsigned int reg, u8 *va=
l);=0A=
+=0A=
+#endif /* _SIT9531X_CORE_H */=0A=
diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h=0A=
new file mode 100644=0A=
index 000000000000..ff2ba0aeda82=0A=
--- /dev/null=0A=
+++ b/drivers/dpll/sit9531x/regs.h=0A=
@@ -0,0 +1,29 @@=0A=
+/* SPDX-License-Identifier: GPL-2.0 */=0A=
+/*=0A=
+ * SiTime SiT9531x register definitions=0A=
+ *=0A=
+ * Copyright (C) 2026 SiTime Corp.=0A=
+ * Author: Ali Rouhi <arouhi@sitime.com>=0A=
+ * Author: Oleg Zadorozhnyi <Oleg.Zadorozhnyi@devoxsoftware.com>=0A=
+ */=0A=
+=0A=
+#ifndef _SIT9531X_REGS_H=0A=
+#define _SIT9531X_REGS_H=0A=
+=0A=
+/*=0A=
+ * The page select is at offset 0xFF in every page; some pages are paired,=
 e.g.=0A=
+ * 0x0A/0x1A for PLLA.=0A=
+ */=0A=
+#define SIT9531X_PAGE_SEL		0xFF=0A=
+=0A=
+#define SIT9531X_REG(_page, _offset)		(((_page) << 8) | (_offset))=0A=
+#define SIT9531X_REG_PAGE(_reg)		((_reg) >> 8)=0A=
+#define SIT9531X_REG_OFFSET(_reg)		((_reg) & 0xFF)=0A=
+=0A=
+/* Reg 0x03 holds an unrelated revision byte, not part of the variant ID *=
/=0A=
+#define SIT9531X_REG_VARIANT_ID		SIT9531X_REG(0x00, 0x02)=0A=
+=0A=
+#define SIT9531X_VARIANT_ID_95317	0x17=0A=
+#define SIT9531X_VARIANT_ID_95316	0x31=0A=
+=0A=
+#endif /* _SIT9531X_REGS_H */=0A=
-- =0A=
2.39.2 (Apple Git-143)=0A=
=0A=
