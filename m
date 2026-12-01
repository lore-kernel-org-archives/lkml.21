Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796169121;
	b=RSDQa1VS5KR7cvC+yDtHqMPH0GAygyKC/NYoJV9/wVqr3kzIyZy5cyDY9mgfd7cdmX+s
	 Ul04mxhftE/VMBWJ6xe1JNFIOMtbitkvNHVdrPoBF8+xqnACXulJMrwpXmw5p3tMu19E7
	 IoX04tdMv0sn4DZIGpb+j+CJaho0cn0RxrnNRByEsjaSrDuUWDeVK8JieOBV4ozWahXsS
	 qTk/gnOCfQ2Y+Ic0XvgbyRVow7mNElvmbrjTLq8I+g3WUiYb53Hs4nA82P4vwvUvfTvb3
	 plmI+LUi+/M/5itI2X25UnF+Fv/AZuHXhE+S57Zpw/Isjafq92JcP1AoFdzOIYdoZfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169121;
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
	bh=Xkn1CqIjz6emNjON6Xr/4sksbWh59PXjZXnkpQo3xNU=;
	b=HuywSBHMcI+HmnT20fTvQtOi6mW78O4QGT/AJ2N84GNpqT2kKEqp7+Vw7dXHQXWO8eP9
	 i7OhNiEiMldo4wFOl3NJkEBSxne+sSFiwnZiuQZ7ET/Fj12lAY9KvWswDtt5weEBLAGzH
	 oqT9IpgSPBuzTXVo55ux+zANyR7PqkhxCaejvUWmj+bBPHWROz4qHPMsnGZgr4NN92QNf
	 dlcraIJUe8Gqh8pxmhi15HWVK2yXYnZRLls1xSQ3eRO0VXS24JkviWEtkYlfGZb5aGm3L
	 rNTyb1/uP+yI3J9MlTwqVw3NoDRqbp3Nib4hmNz7vac2G5XlFqNUPVZOhlqGVjYkZyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hmWfSrGF;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ObBQ7iTK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.184
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FD4606A31A;
	Tue,  1 Dec 2026 23:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FD4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=hmWfSrGF;
	dkim=pass (2048-bit key, unprotected) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=ObBQ7iTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=Xkn1CqIjz6emNjON6Xr/4sksbWh59PXjZXnkpQo3xNU=;
 b=hmWfSrGFU+d5v9zSeV3gwigwTImZIvunoLbtYSM3QLApYtaYT0UddjBbgpjvtZQ47j1rSeWT8IenF+o3A+KgMmu7DD2g5XiwJc62xDRAIKoWRF5FYLtYteM8w5/W6IJpj9cnrF8iZq/1w4OXdkJd+OMwOCTkEFYCa76EYQ6icOrKC0HcxW9964P6T+D8YLJC0CkOFw4M5zDqde6YfqSBiTgIwxqUkc2XhhIuo//OyfoU498xtDMyJv+y2GdvqA24SK0MfCxYJommeH44wg0nPdFwSbLk/di5q/FaaqCb1cLDDneVxjwij+EihO1R9RUaVXxOdS0dc3lEOhHW7Zpk3Q==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11022089.outbound.protection.outlook.com [40.107.200.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 1243D30006D;
	Tue,  1 Dec 2026 23:51:53 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eRmaz5a6/5E1fgbYaHfjJL6FKQSdrw4YZcG5wfQcL/xngL1n1vIWIvclnIZ1L9OImnz0YfCWFJlRoF9mran4nKorNkTLoZL1ufIDHSfpagQti83Gt1opr37HUOA2Twjj/49FtHd3oTF+e1rOiGgMFA1ETz0MJZ/x3Fp3PqZJhXDrmoFEY+DKM/aS/k+krrDyrn/mt2Us5uaw/csWjM8zqKHt0oV54aV0Ebd5pQWWlag7c0+6crnsA5vgBOJtEY5pLPTych66byXmOHhcklwukM6W+2xqKDZCQ/SviRYe5B+s6qh7Zp2uWAKvjMWz67wg2RQpKQ6d+Gg3lL6NT107lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xkn1CqIjz6emNjON6Xr/4sksbWh59PXjZXnkpQo3xNU=;
 b=zNX+54FrqMeNV9ImxFu3ht5O2OMsI6oUw4NubJZJIOU9Kaxf8AF3UXP7cDAj+tqIAU38y6nuLQS4skD1vfI4HOUiHZTaw1lp/rQjnVh5hZ2EingQEJGiU3nVSUxDjwhUZam7IRwQk6/onks5FXdA6Y5j2V6RlVeibwxtGlyHMRGkwaVaZOzLEMkJVrRLTLVslxZXMcmAgz6HxVNPP2kUMh/Sk3gs7W5U2ejL6nXBzEAuwPQO1NCO1cRt1Grl4C2V1iPThyhenx7SH7RLg8iyd03MQVNd7Caby1unlTVQBQCBQ2r4o0oO0qiGaySKzRCbLfF/5IGeFhjIdS6SqovttQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xkn1CqIjz6emNjON6Xr/4sksbWh59PXjZXnkpQo3xNU=;
 b=ObBQ7iTKMqRJZXH2PFTQuXNBqW8FUrVaN6HH/Hai2SBJ7WTI6kB0RJItnmP//ODvYwxApPkDCoEZbsmzE7zKrTOblrqJNVAXlZEBSeAZW9njpQVwzLFEUrBJdQzRTNFMP8GdaN3fRgBB77fWpvXj1Q4+uPk+uEtNao2Rto9NHoxrXmsdxrBsouIpiUOCzYvup/YtMNuaJiqNrk516q5j5KNxZmwKAYBVVWFDO/raraYBHP/ZEnDKRivlgSn+eLmxEvfQfG6rnRSZYVsToKKyC/+1LaWxKlRqavBM2aSC6wDpVSg465KgDdbRcfbjY881aNxd9eTm0lOlrZ6O5yP4fQ==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by PH0PR20MB5775.namprd20.prod.outlook.com
 (2603:10b6:510:28c::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:51:42 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:51:42 +0000
From: Ali Rouhi <arouhi@sitime.com>
To: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>
CC: "jiri@resnulli.us" <jiri@resnulli.us>, "vadim.fedorenko@linux.dev"
	<vadim.fedorenko@linux.dev>, "arkadiusz.kubalewski@intel.com"
	<arkadiusz.kubalewski@intel.com>, "ivecera@redhat.com" <ivecera@redhat.com>,
	"kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>,
	"robh@kernel.org" <robh@kernel.org>, "krzk+dt@kernel.org"
	<krzk+dt@kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"cjubran@nvidia.com" <cjubran@nvidia.com>,
	"Oleg.Zadorozhnyi@devoxsoftware.com" <Oleg.Zadorozhnyi@devoxsoftware.com>,
	"prabhakar.mahadev-lad.rj@bp.renesas.com"
	<prabhakar.mahadev-lad.rj@bp.renesas.com>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Topic: [PATCH net-next v16 06/13] dpll: sit9531x: register DPLL devices
 and pins
Thread-Index: AQHdeHlr3Ba+l0kzNk2KIePxs/B97bc8Z+sAgAyE5oA=
Date: Tue, 1 Dec 2026 23:51:40 +0000
Message-ID: <20261201235136.95422-5-arouhi@sitime.com>
References: <20261119225752.41846-1-arouhi@sitime.com>
 <20261119225752.41846-7-arouhi@sitime.com>
 <179548084210.3135.16370816331062292914@kernel.org>
In-Reply-To: <179548084210.3135.16370816331062292914@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=sitime.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR20MB994915:EE_|PH0PR20MB5775:EE_
x-ms-office365-filtering-correlation-id: 0524bdba-41c2-41d6-6981-08df50060c8f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|38070700021|10067099003|56012099006|5023799004|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|18002099003|22082099003|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info:
 kSU8AVQLh4Heg0VTx2hxBw+ZCe3T1UpB5ZV9uBppdnzgeKWKdJrmQYr0EaZw8qSJTi/tMmxVarNagVOL1Sj2M13SxpdXoVNAc0eyQW8daAIeP7or1vMjBa8wryHwyIhUrZrcFXNWyBGtsbztEZvJVnNYgFBDApURzC62b/kEOK4J9ssJMWY8o/KfYpPTvQzrR5sbEOQAiOSA2uzU4mHZ0bPcJJybMKZBs/E2ERBR2tYgCmuZUDS2aWnL0lO2ZDengXbAROtpe3Bd0TG+pkgmWbvh+src9zLFGgOCEkXJnfnSENe2x+AlNBlanNr1QqJZZMYXSiFwPznqeZkNTDoSKOWeNpQK9VrlrLoLoXuOYo/nU5WlBfOTQ24mItQduvAMeajJ2eLHEGTTX1Lm4TzVXdEZOWpkV5UyHwZ8QFr5qC/yomlXbs7JYdyvJeaDaYnDzLoSkFhmM/hAX8bApTvdIVQGpGucK25uSNlcVSxhGBxezsuenzE6h+Nhwy0UDvxxIVZLEWMs06AIxcCvQUVWlbJ+0UWpL49JA7/OVysyme2Ela3MFlBfGNWcGLr+u/mgYAQYKe0rlLQwkQh6su5hcUR1Q31g8Gii9FdHhcz8gILuqfkwiJvzFWCeQbOHmnoi1QGclA1xP3RZH3H5LcPUkw6x+v+8ekKdnuUInj7pX8/Hi6t/IAVPfWEgbG1pMwTO0yxnmJJCAtf+6WCwzQC1oj10SiU0NJ9+yTYbT+YKlIo=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(5023799004)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?vlhHOW67DJ7JgjUuybymU/vP25j6KfIgEYV9aC5B/89VkKlxSrLtKLV9Hu?=
 =?iso-8859-1?Q?kASpNxsbt7a+kCU+BdO8LtdUk2ebPGH8C3CQGprDoBy+tQKj4QGv8/TRlT?=
 =?iso-8859-1?Q?DizMLlDkkuTbUrGsu57jIM/N6Q0k48KvSMYY99mU0Oji99irTcI9g64b1C?=
 =?iso-8859-1?Q?OnNWTxPhQKKsRu4UCBc6bmjvC/Pkyj6tbk3yRfFGRStYnS83VCWRD0g1pQ?=
 =?iso-8859-1?Q?WrSg7LqhlPK64Yw/3ndKDyd1vFkJ3O+8qRr47H3Gc1uvdNZEa0wZE/TCFo?=
 =?iso-8859-1?Q?355XoaAjuvgNg67lLFQsW5k7V2FctEhSRCD13Aq/YmZvIc8q99bu95I/YS?=
 =?iso-8859-1?Q?+iWIA/DaV9qV0SzDZt7WAzqiZ3K2DfqZaRFSxDSjenKbKFf3Cs77RQAnNz?=
 =?iso-8859-1?Q?KmIWwh8UkjR1MsshNUdJWdrYFONCAOxtkJC4zmrygnVCNNXlw4gBTOUF5x?=
 =?iso-8859-1?Q?8Znce0AjwoBZgyjsZUmNJM/6KfMRnU2tR8uIdB15iA63hW2w/CjN4pBiNw?=
 =?iso-8859-1?Q?TvMXlDxEQyvEDSIj8FTeQWquqc5FH5yEaq0mNFCpfIGLSEu7eaFC+EEL5o?=
 =?iso-8859-1?Q?/za/0j2XWw0fP1iKx54qnE0ebbtxQ9nZUPOJJ7VPWGjqwZjKjsrrhD2mZ8?=
 =?iso-8859-1?Q?aAgZCQhDrf3lGYumB7FVy6ZXO8WlAe3lfqzP4MGQFxVF7O5u6z1lQw1xg3?=
 =?iso-8859-1?Q?v4ohXabmrBxqmJSiFKRXp7BzcxQgJ/pLSvDwxKzCAY4vCLYMdk5Nqc+LNU?=
 =?iso-8859-1?Q?G/loevjVmp2nK9woHJVptGLsPznJBRXC38mVp4Gzcm1TOazn8E/5gr0kTb?=
 =?iso-8859-1?Q?WrnuFNJbTuE9e0JctY8hnU6fVSZt3LHJ98TxTGdcUr24rk/zJ63sj1hKtj?=
 =?iso-8859-1?Q?1/uyq/jEOeWnWbv5JDDD9EmBNHYBLdfvQmAZpN6ye3XDeDNlL5sFNlocJL?=
 =?iso-8859-1?Q?mQhdTAKCGV1v8S4guw+pJ10iqyQzRs7oKWrPMBswgZyywkipTI7QVDUraS?=
 =?iso-8859-1?Q?pWDVbCDL0uv8tzgU819EXo8lHYHNTFimfJ0sW4D8iMC3TI7+NZS8gkgLEH?=
 =?iso-8859-1?Q?nnvo4s8ObTio1Nkih8++Oymh+uhm7ciER5ZcITx/EE+NoMkKu7Jh7QNJdo?=
 =?iso-8859-1?Q?cf4Cq4Qiky+J+oXTCAjnwrtC/GR1KbCmkeEFTPxwJdJMDBlvc/qfxwmZ2z?=
 =?iso-8859-1?Q?v71+1NLhqMrnVnL6d07Gq+hrZIO5LMBzaJUHewf4AplbZ+xaLqbgQhiFNq?=
 =?iso-8859-1?Q?RX/3B4YDlcO6gzO3uJMbxeklKRhKze5pqivTiHZdRyzpeMRjj+3UGZ9+bY?=
 =?iso-8859-1?Q?4cUzK0cghkIfUtC9jZs3UHm1qY2TEpDv6Klzqcbm8pKW5NKFcvrmCyHViQ?=
 =?iso-8859-1?Q?FEcW7sQcwGEkMEqwr8W52mrtPLs2uAJqZUsX3G7WqIyjlwGy3XNFyjFCrl?=
 =?iso-8859-1?Q?u1+jLmSec1qEnnKVwQ66Q5ilvm5Lkq/3VUtuVtWeut5UPyCdzUhuDftGMT?=
 =?iso-8859-1?Q?ROUhwJ9t4WK4DhdWlDJI2rodBQ9v3MU0XRnPByZ/Rm3bI6DeTiaITe5ZJE?=
 =?iso-8859-1?Q?D0yA3+XwHCoOytOGueDuou1nYzVi1Xn5pkegkHPkB1nwQOs9EwC06Qi+uw?=
 =?iso-8859-1?Q?SI7bkLsBEU8pTMrk1JFQaUhEAxtB/NQh2JKYWSJ6HStAaWCjXxygv9HhAn?=
 =?iso-8859-1?Q?wAoCBWb0ZRTSDJCv3tpaUPP9XIXgrcfk3bSbFS/ZAMkG1sgJmz/n2uTwxj?=
 =?iso-8859-1?Q?1uFtx2nzuH8YFIFiHJ3fFvH+ORZiQURZXMCFGCiJd0+5xS?=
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
	GYhLU2BCtU+0WuR8T94LZ3MENhteyVqDCTx6f/aWfJtFrQ3rCyV1MovE1ez3UqjGB2GhNKgQGESwR9SJxoCAAJ8+Uyz3P8K/R9GWNKFyVWXnzAjf19Eob2WU8VynVliLOHApsY6ZmihVcRhtfumAd45djnNHBxqhsjOIFikDUjdCj+6MLNOzfZY1i5RQn0sw378w4gdQB4r4jtW1OqbK4JMx1q2deCeIcjz0dH+pjPLfg8ZDVMtNjfpyWAxeaE2l79uNCkVCjcyfNZ30cgjTKu/1nlwNMKD+snH3hwP5rixWiwZTh50NbX2sjJJ+TxdepTm4hXDf8bjqU8MwnLrwEA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0524bdba-41c2-41d6-6981-08df50060c8f
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:51:40.2940
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wEwXFgTCuLpm7IZrJj7k9cVyfRzl3np53vmBnxnHHFy3FCZ0cTvWAOm50vbrKppl80IfADwu78eZY++7BwQ9mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR20MB5775
X-MDID: 1796169113-27R2NupdqaZi
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1796169113;27R2NupdqaZi;<arouhi@sitime.com>;5de2396b9b83917d02f0372d9ae54394
X-PPE-TRUSTED: V=1;DIR=OUT;

On Tue, 24 Nov 2026 00:40:42 +0000, netdev-bot+sashiko@kernel.org wrote:=0A=
=0A=
> > +	if (claimed & (claimed - 1))=0A=
> > +		dev_warn(sitdev->dev,=0A=
> > +			 "OUT%u is in the output-enable mask of more than one PLL (0x%x); t=
aking PLL%c\n",=0A=
> > +			 slot, claimed, 'A' + out->pll_idx);=0A=
>=0A=
> [Severity: Low]=0A=
> This warning names the output by its die slot. In prop.c,=0A=
> sit9531x_prop_pin_package_label_set() labels output pins "OUT%u" by the=
=0A=
> package index, and its own comment says the two numbers differ on the=0A=
> SiT95317.=0A=
>=0A=
> On the SiT95317, clkout_map is {0, 3, 4, 5, 7, 8, 9, 11}. So the pin that=
=0A=
> userspace sees as "OUT1" shows up here as "OUT3".=0A=
>=0A=
> Should this print the package index (or both numbers), so one output has=
=0A=
> one name? This looks the same later in the series.=0A=
=0A=
Agreed. v17 names the output by its package index, the number in its pin=0A=
label.=0A=
=0A=
> > +	sitdev->irq_ack_fails =3D 0;=0A=
> > +=0A=
> > +	kthread_mod_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
> > +	return IRQ_HANDLED;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> What happens if INTRB is still asserted after this handler returns?=0A=
>=0A=
> sit9531x_clear_notifications() writes 0xFF to a fixed list of eight=0A=
> latches: OUTER_LOL, HO_FREEZE, INNER_LOL and CMON on page 0, plus four=0A=
> clock-monitor latches on page 6. The driver does not program or check the=
=0A=
> INTRB source mask, so it relies on whatever the EEPROM/efuse profile set=
=0A=
> up.=0A=
>=0A=
> One example is NOTIFY_4 (SIT9531X_REG_EEPROM_NOTIF, page 0 reg 0x97).=0A=
> regs.h describes it as sticky, with READ_DONE set on every good load.=0A=
> sit9531x_eeprom_state_report() reads it, but nothing clears it.=0A=
>=0A=
> If the profile routes such a latch to INTRB, IRQF_ONESHOT unmasks a line=
=0A=
> that is still asserted. The thread then runs again at once, and every=0A=
> pass calls kthread_mod_delayed_work(..., 0).=0A=
>=0A=
> IRQ_HANDLED is returned every time, so the core's spurious interrupt=0A=
> detection never disables the line. irq_ack_fails only counts I2C write=0A=
> errors.=0A=
>=0A=
> Can this loop forever, with back-to-back poll ticks of about a hundred=0A=
> paged I2C transfers each? Would it help to read which source asserted=0A=
> INTRB and return IRQ_NONE when no source the driver handles is pending?=
=0A=
> This looks the same later in the series.=0A=
=0A=
In v17 the handler and the poll read every documented notification=0A=
latch, EEPROM_NOTIF and NOTIFY_5 included, and write back only the bits=0A=
found set. An interrupt with no latch set returns IRQ_NONE, so the=0A=
core's spurious-interrupt detection can disable a line another source=0A=
holds low.=0A=
=0A=
> > +	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
> > +=0A=
> > +	return 0;=0A=
>=0A=
> [Severity: Low]=0A=
> The commit message says:=0A=
>=0A=
>   "Probe also reports the EEPROM profile and its CRC and clears the=0A=
>   notification registers"=0A=
>=0A=
> The only callers of sit9531x_clear_notifications() are=0A=
> sit9531x_dev_periodic_work() and sit9531x_irq_thread_fn(). Probe just=0A=
> queues the poll here, so the latches are cleared asynchronously, after=0A=
> probe has returned and the IRQ has been requested.=0A=
>=0A=
> Could the commit message be reworded to match?=0A=
>=0A=
> On a similar note, the dpll.c file header says:=0A=
>=0A=
>   " * DPLL device ops, pin ops (separate input/output), pin registration,=
"=0A=
>=0A=
> The device and pin registration code (sit9531x_dpll_pin_register(),=0A=
> sit9531x_dpll_pins_register(), sit9531x_dpll_register() and so on) lives=
=0A=
> in core.c, and it is still there later in the series.=0A=
=0A=
Agreed. The v17 message says only that probe reports the EEPROM profile=0A=
and its CRC, and the file headers describe the code in each file.=0A=
=0A=
> > +=0A=
> > +	sitdev->clock_id =3D SIT9531X_OUI << 24 | (u64)adap << 8 |=0A=
> > +			   sitdev->client->addr;=0A=
> > +=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> The adapter number is range-checked here. client->addr is not masked to=
=0A=
> 8 bits, though, and I2C_CLIENT_TEN is not rejected.=0A=
>=0A=
> With a 10-bit address (up to 0x3FF), bits 8-9 overlap the adapter field.=
=0A=
> For example, adapter 0 at 10-bit address 0x150 and adapter 1 at address=
=0A=
> 0x50 both produce:=0A=
>=0A=
>   SIT9531X_OUI << 24 | 0x150=0A=
>=0A=
> dpll_device_get() matches on (clock_id, device_idx, module). The second=
=0A=
> chip would therefore get the first chip's struct dpll_device for every=0A=
> PLL index, and the first chip's XO pin through dpll_pin_get().=0A=
>=0A=
> dpll_device_register() returns -EEXIST only for an identical (ops, priv)=
=0A=
> pair. Each instance has its own ops copy and priv, so the second=0A=
> registration is accepted without any error.=0A=
>=0A=
> If the part can be addressed with 10-bit addresses, can two chips end up=
=0A=
> merged into one DPLL device, with callbacks answered from the first=0A=
> registration's priv? Would rejecting I2C_CLIENT_TEN, or masking the=0A=
> address, be enough to avoid this?=0A=
>=0A=
> The commit message also says:=0A=
>=0A=
>   "an i2c alias in the firmware description keeps it the same across=0A=
>   boots."=0A=
>=0A=
> That only applies to DT. On ACPI, or with dynamically numbered adapters,=
=0A=
> the id can change between boots. Could the message say so?=0A=
>=0A=
> This code looks the same later in the series.=0A=
=0A=
In v17 the clock_id comes from the 9-byte die ID at page 0 0x41-0x49. A=0A=
die ID of all zeros or all ones, or one another bound part holds, falls=0A=
back to the OUI, bus number and address; on that path v17 refuses a=0A=
10-bit address, and probe fails with -EBUSY if the fallback id is taken=0A=
too. This replaces the answer given to the same question on v15.=0A=
=0A=
> > +	if (sitdev->irq > 0)=0A=
> > +		enable_irq(sitdev->irq);=0A=
> > +	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work, 0);=0A=
> > +=0A=
> > +	return 0;=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> This comment assumes the part may have lost power. Probe waits for the=0A=
> internal boot:=0A=
>=0A=
> 	fsleep(10000);	/* internal boot after release */=0A=
>=0A=
> Resume, though, enables the IRQ and queues the poll at delay 0 straight=
=0A=
> away. Can the first I2C transfers from the IRQ thread or the poll reach=
=0A=
> the part before it has finished booting?=0A=
>=0A=
> After a power loss the part also reloads its EEPROM/efuse profile. Any=0A=
> configuration pushed over I2C before probe would be gone;=0A=
> sit9531x_eeprom_state_report() even detects that case. The driver still=
=0A=
> uses state cached at probe time by sit9531x_dev_state_fetch():=0A=
>=0A=
>   ref[].sig_mode selects the DE or SE registers in=0A=
>   sit9531x_input_get_regs()=0A=
>=0A=
>   out[].cmos selects the Hi-Z pairs in sit9531x_output_forced_hiz()=0A=
>=0A=
>   the output routing, ref[].pll_mask, and chan[].manual_input, which=0A=
>   sit9531x_dpll_mode_get() and sit9531x_dpll_supported_modes_get() return=
=0A=
>=0A=
> Could resume then read the wrong register pairs and report wrong lock,=0A=
> pin and mode state, with no warning?=0A=
>=0A=
> Later in the series, resume re-reads the INTSYNC owner, the output mutes=
=0A=
> and the delays. It still applies no boot delay, and it still does not=0A=
> re-read sig_mode, cmos, routing or manual_input. The output mute refresh=
=0A=
> also depends on the stale out[].cmos.=0A=
=0A=
In v17 resume waits the start-up time as probe does, then reads the=0A=
input pair modes, the select modes, the priority tables and the output=0A=
routing again; it warns on a change and notifies a DPLL whose mode=0A=
moved. Patch 7, which adds the reader of the receiver claims, rebuilds=0A=
them on resume.=0A=
=0A=
> > +		if (changed) {=0A=
> > +			dev_dbg(sitdev->dev, "%s state changed\n", pin->label);=0A=
> > +			dpll_pin_change_ntf(pin->dpll_pin);=0A=
> > +		}=0A=
> > +	}=0A=
> > +}=0A=
>=0A=
> [Severity: Medium]=0A=
> The !chan->active branch is ordered ahead of inner_lol so that an=0A=
> unused PLL reports a plain DPLL_LOCK_STATUS_UNLOCKED. Its comment says=0A=
> the loss-of-lock bit is not driven there.=0A=
>=0A=
> This check runs after the whole chain, though. On an inactive PLL with=0A=
> its bit set in SIT9531X_REG_PLL_INNER_LOL_STATUS, status_error is still=
=0A=
> overwritten with DPLL_LOCK_STATUS_ERROR_UNDEFINED.=0A=
>=0A=
> The DPLL core puts DPLL_A_LOCK_STATUS_ERROR in the message whenever the=
=0A=
> status is unlocked and the error is not NONE. Userspace would then be=0A=
> told that a PLL the loaded configuration does not use has an undefined=0A=
> lock error.=0A=
>=0A=
> sit9531x_dpll_changes_check() also compares lock_status_error. Each=0A=
> time that bit toggles on an unused PLL, it sends a=0A=
> dpll_device_change_ntf() as well.=0A=
>=0A=
> Every branch after the inner_lol one only runs with inner_lol clear,=0A=
> and the stale branch sets the error on its own. Could the assignment=0A=
> move into the inner_lol branch, so an inactive PLL keeps=0A=
> DPLL_LOCK_STATUS_ERROR_NONE? Or is the inner loss-of-lock bit=0A=
> meaningful on a PLL that never reached its active state?=0A=
>=0A=
> This looks the same later in the series.=0A=
=0A=
Agreed. In v17 the lock error is set only for an active PLL with inner=0A=
loss of lock; an unused PLL reports UNLOCKED with no error and sends no=0A=
notification.=0A=
