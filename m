Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029327;
	b=ul4wSVwwCEKV7fpVezmZc+xL1pdhAzxfjRxNYpsk+BIWA+j69rWfzKMSMJ7kRqdKfCqR
	 jl3j73io/esi8H84BqO9h/7myedP/950GjYvX8ywWEoijwpQPy8PfgkpdHjVXSHcPzycq
	 ybNvwm3Wwu/4nD3eB6WvdhBfJMpAN0nrqcmpte+G2sdCPZkJX9ngE3UhMmBg//nKbG9+/
	 byJ4RbfJtqZisStnTDE0xXeBhn0/2+hFY9bB5IC+JNVTHHgvuruBPczoqYJho+xP17Ut5
	 owKOco7mdJKrGc2vA7EKKjg8omJlsp5QdUSm8z7ywcNOGehYlbrJH0nH8d6DrHWNUCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029327;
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
	bh=6Pe8w1No4Sz3XHYw1dibFI2ecUFG5rDm8DjSovmRv8M=;
	b=j9PsiQ4X1fhQNr6W3yBuGWd/shSLCQ4VmTW+4iblvnaGUzHbO3xa9iQWMaTSSnOefnlh
	 Lo7stMuYmKMjbclIexgLP/mO5Fd2xB+3cRL8A5rMI31WjfjyeNtbnssYaaEXGkfznB6xg
	 SUXo08DyE46oqhm2RWwOHXijNVsBQeeV0yZXfRn6jYTrJnY2m9ufga1hwXaZknLO+yv+l
	 4G/IyR+RLarhshBUYL6q9fdLve1IkD5ASPdNNTwDwM1qPcr77n/kYuIdznhjiTn20Of3j
	 Cs/p8VIbqqZUVxZIOpyvqNfvel9TkhnRGPlzaO68N9OxWuPCFDx9vYjxqVKQxB89Itg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sitime.com;
	spf=pass smtp.mailfrom=sitime.com;
	dkim=pass header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=FzPC7ely;
	dkim=pass header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=DOv0maK7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.154.164
Received: from dispatch1-us1.ppe-hosted.com (dispatch1-us1.ppe-hosted.com [67.231.154.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB240606A6BB;
	Fri, 11 Dec 2026 22:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB240606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sitime.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sitime.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sitime.com header.i=@sitime.com header.a=rsa-sha256 header.s=mail header.b=FzPC7ely;
	dkim=pass (2048-bit key) header.d=Sitime.onmicrosoft.com header.i=@Sitime.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-Sitime-onmicrosoft-com header.b=DOv0maK7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sitime.com;
 h=cc:cc:content-transfer-encoding:content-transfer-encoding:content-type:content-type:date:date:from:from:in-reply-to:in-reply-to:message-id:message-id:mime-version:mime-version:references:references:subject:subject:to:to;
 s=mail; bh=6Pe8w1No4Sz3XHYw1dibFI2ecUFG5rDm8DjSovmRv8M=;
 b=FzPC7elyFxcQeR6jobLJ9Icu6YTI6puX5lej3EzNzG7XZEbnkiyO7tIvcRA8q/u7uLqLI9NjCSUzyGAHd98o/qPE0PzTWuc0KPAfAMNtf54sb82/iumTtT6C8vZFglDRSnSRIlaDepV3clX9/PGVV1dSZfWWc5xl7aDIlr/GAHn7LHdVlw9DAM905FcECiDIRvaDnOf3sWLfPRLNid/XcVHfshJVooRzcu/iXYQK3VG8QTxfmwW2FCUPO1FGPOnskFkE7wxvFiaPLSNN7SJgDFpdqOAOiitIMiFBFiPxY2MHnldFLCChnH8/4IaiTg8GoxZy2VYRydeNhGFxoIx/2w==
X-Virus-Scanned: Proofpoint Essentials engine
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023087.outbound.protection.outlook.com [40.93.196.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-us1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id C8AC02C0066;
	Fri, 11 Dec 2026 22:48:44 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rwPuBfe56/sMdOkLnHNW9dVCgQOGaYn9N/yG308nXaq6RqTZJ+vHjuUSa7usd/k6upf/5Qyp1dZCzrCOhSmRqTjsMwgANRD3SziSxQ7Gw/2eYzMb6bQNvFFHefmsMV+XLwWnguw/AmUt4ZNXGiCX4MjKhVvrp7DTX8qZdLO/ygU3PjgmL+KkmlTfzDI4Wk6DbrXQGKMBYb6+qlwBV9FKklXrWiBjy1Tj5YSwS8w5F5N264vBArcUrLmLXtNm/bDcRRXmiswNp268qeHbk+xRRIzBCO0xTh+6zgdYlL8NpbFJR28CAz0SCWTDvsAAzR66IGiEumdmxewFQc4knYKTQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6Pe8w1No4Sz3XHYw1dibFI2ecUFG5rDm8DjSovmRv8M=;
 b=kzl7J6WVIVEjYx/UjS/v5uX4CLAZjPkcwr+h3V4MHq4rq+wFZtTIgmXTN6PplHQSA068dSAOPDt6OrtiaCdGH87ZjfPMCaNNNg/eVQr/sTu6PNRUTqhePRJ/dg8YomkPkc8d2AP9yjZl9eyekwjxusL40MibAMUovlO0yIYZR1H+frpZ8iHu/s1wjrRzSWFkgU2lr90hyRp66hurYmULQvYx8fcKkozcz6AMVNgzD93PyXivdEV33k8ynauMXKr5O4YZW+7BjiLYzhmSN6nggpoIaDaCknUjd5gVjaIsaU6hI3/SlPR2rHFW0jKgJOjyg9m1MVEHExirK2VmovVaAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=sitime.com; dmarc=pass action=none header.from=sitime.com;
 dkim=pass header.d=sitime.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=Sitime.onmicrosoft.com; s=selector1-Sitime-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6Pe8w1No4Sz3XHYw1dibFI2ecUFG5rDm8DjSovmRv8M=;
 b=DOv0maK7di+T6Kh9WMci0ClNXqPt+NjCE/9GMfWbLX8yewFTK7tx0dJLA8ATkwKvNemAXy+3muCs5gln0Wk0527uLNdNctaQ4um5wD6KjumwrmuL8GFn+3YOwbQHX5QvXWXFt5Wj3WS/yLmUVhwZmpTzTL2b7RMzC2V0v6JPM2BkHXPRw5Upt8KTLmI5Mynkr1Y0QmjByDaDaTBiNmr14vpB7x4/xNTZNiYCX+ZgEJ8yk7YzjfcPTl9v1gGbbNBJFXPV8C1GZcx+LnOmrImj4hnkVsUCh2skAesy/FC/eg9evzIm1yEXhhRYqBfvFNhZt0nHQWb6+YZL3JlSbLsQuw==
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 (2603:10b6:408:3bf::16) by BL1PR20MB408312.namprd20.prod.outlook.com
 (2603:10b6:208:2f5::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 22:48:42 +0000
Received: from LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01]) by LVWPR20MB994915.namprd20.prod.outlook.com
 ([fe80::9551:3864:128b:8c01%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 22:48:42 +0000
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
Subject: [PATCH net-next v18 01/13] dpll: omit pin phase attributes the driver
 has no value for
Thread-Topic: [PATCH net-next v18 01/13] dpll: omit pin phase attributes the
 driver has no value for
Thread-Index: AQHdicHFB6Zo2Kn3gUuVHULhM3nNYQ==
Date: Fri, 11 Dec 2026 22:48:42 +0000
Message-ID: <20261211224841.8862-2-arouhi@sitime.com>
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
x-ms-office365-filtering-correlation-id: a7c49743-fb4a-4e44-f962-08df57d8e819
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|10067099003|6133799003|261009223027099003;
x-microsoft-antispam-message-info:
 qYtM4rtm3fFxmQYRYAiwHZCWTop6PDN2ZVSvqBNESrDjPJkqhfkpTf2fr0VuE2pCLlGJ9QFswNiT9j9MrpHSgK8LiY9Slmm6vloqApE1h7m8Wiot/4O+RaTEwR0GaBFfbvv5wxEa1ur08QLX7KMHSe+DZKjRj1glgXppvAVzTv29UQKpzRFyv5KnmNa7MwbQPVNLnV3BDpaiy+i5IlVKlJrRPu9eRK+EBhw2xbT3m8XPh8RgpDqvAnQy5pbQ1VJzfY5ygCdfdTtGB+7dt4iYKQj+xMkbUI0HfbPKY+RMTNUMbjbg6yDf7YDHw0Pyph5VW96iUQTTGRQHiXXTXnjoFp2PU34yJaPNvj0qVimJtVZbkacbRVts9M4V5oOD1Yspc93ZQCtJTmr31LLJJ+KVBx+WD97d0RNgCa217dZyEnsbqbqTpdkaP5mkkE2rVFRrOlpjIT3KbLHymsYnO6yCFEX8ipw9Cz7O9CJRZsTCh8ZTs8mtc0uTMGRI381baTjM7klUaixSpKhjs0Mt2gb+Q8HMIIT2rKX20EOFhyDWqmN9qk+XfgH1J7fDW893bx2XpKTDsLlnalRHMR7V+9b2iCzpUmO+6jDq0LI1kVtaPp1oSY9oNEADN9bpx1LrQQ4BI/ym2odRx3YoGBXEWFuBPHCyhlByKf7TWsRocoEZwIDZezGu6ahCOsn/nV5QTijXQewg9AsejikDlD5CQ7KFeenDm2gGQbxZb6cXb6Li/7o=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR20MB994915.namprd20.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(10067099003)(6133799003)(261009223027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VWpFaGExbjVuMTdFUUhxTHVacVhadWV3QXNFNU9keUF2L1F3dytlb1V6akc2?=
 =?utf-8?B?Y3lQOFhPWE1ETm1EcHN0blNoQ0hNdHZoanZ3Q1FLQVljNzdLUTBCY1FsbmZy?=
 =?utf-8?B?eW5GYTcrbitRbURrdms4anowdWJ4Y1MwbkxQWlgzc3R5WDZ4OXJhR1NaY1Bp?=
 =?utf-8?B?TEhRNTdxc0Zsb1ZCZXJkSkloQ1lNUDVFYVFpRXA1b1ZEbnQra21yNXE3TU1o?=
 =?utf-8?B?elBoUkRPU0ZvTzBvTTdtTDVMa05VK1VValZRdDE3Vk1aVFlZaXBqNEIySUlo?=
 =?utf-8?B?RUI5YUZNNzRyQlZwTmlaNHlMTnNqcHEwNVdTMVdYRDRnTVNZU29CRVc2eW1r?=
 =?utf-8?B?U01EMC9kKy9BTkhVL3ZTblk1MEthUXhaTm04QnZCZVh4QlNxc1NOellVcU9Z?=
 =?utf-8?B?S1daRlQ0NGh4azNJcGNiLzRvdiszdEpMdjg0eW5jL2RNY0QyU1VPalM1T01a?=
 =?utf-8?B?VTljaDUyL3hsVHg1Si9WTG9HWlVnS29oUGx2U2l4Z3l5WUowTElpSUt1ZlE5?=
 =?utf-8?B?OUdjQWRValZPUExpWDJpcTV5OUZBaGU4N2ZQY1hvblJXT3dxd3pXU2ljUTdj?=
 =?utf-8?B?TkxieVRqRVMrY0IrL0s2U0dUMlVFSFQ4Z1hQSHdabTMrc2k5dGZ0dVlUMEtk?=
 =?utf-8?B?aUZyRXVQM0VHaHpnVkdxRXE5SC9RcDNnV3c0SFJWa2d1THJMZ1E2WnNXdHBQ?=
 =?utf-8?B?VFZVOHgxbURsczd4ZzBPMDBXcEVOWGlmWVpHUVZMUWxERkJQL0ptamR1V0lZ?=
 =?utf-8?B?V3BvWHY5RitmZUVxQ1pOdkJHaWZQZDdTL2p5b2tCMzg1UEE2eXVHNVRpK0xM?=
 =?utf-8?B?NmRHNXpJbGF2M1NBS1FpQjYwcDY5aEQ3YUF5djRPSWE3UUNGUHkrSUltb2I5?=
 =?utf-8?B?amMySFZDQko1ZWpkWDh4UzVKbWV3em82S0xPS1VEM0oxREdzM29nTE5pdWVD?=
 =?utf-8?B?U1JiU1BUSktvaHRlR3RXZStEU2Q5UHBuWjcxRllQTXRoSlBwcmVpaS9JZTJE?=
 =?utf-8?B?czN3MjBxZm01U1I3SUFhVFFIMmdEWExTTlQrTmhFNjJCb0M4S29INVpYSlVO?=
 =?utf-8?B?ZDFic1ZwTjFHZ0tZVUFRcE5tbVF4TXJxNTUxdzc2NUhWckNhWkY4anNuSzhq?=
 =?utf-8?B?WTVvZlppZVhKRmlaYlZhYWlnTk9zSFJJbGV0ZVRuZ3ZRR0ZFL3lzVWM3T1Vx?=
 =?utf-8?B?Uk9GYjk4N0U4MWU2RXA2QkZ5a0RrWjBGQXNBek5HQ1RCS21tWHpQMUErVVA1?=
 =?utf-8?B?cTlyU1BDOTVldnRnSlNIUkRrVnduaWtCa1lMaVJXN3I4blhkbEZYbVZOcHVy?=
 =?utf-8?B?NVpTNFlXMmdjQVBybmo1OTY3N0J0ZmhjbkZmMjd2QnN6dVhYRW9oOE9Dckwv?=
 =?utf-8?B?aFFJNnlMcXVpYU1nMGo3dVV6N1UwSnJ0VUJkTFoxNUtGdnBRSFh2eS96b3dF?=
 =?utf-8?B?VDdtT0VlVndUbjlIVWhkV3FwRjdYQkdGU1JjbnhrOU1NTFBaaitmbnJMajE2?=
 =?utf-8?B?cC8zNTJRMTZjYlVvNUh2cEVnckxGaG9wUE93aGdGNDR1QXRMcFlqRkhSVnY2?=
 =?utf-8?B?N1lZZmlsRVBIUVQ5Rjc5M2lscDRqbEFKektLME9kLzVrc2tOWjhMZitVTUU1?=
 =?utf-8?B?a1M2NTFpQTEwcFl2b3pSQldpWjJ1QWtVVlVhKzJFZStUMnNJTjNkSjhtcURi?=
 =?utf-8?B?dGNiMVFneG9LY1dRMnVrZ3JibzBvcXo0cGtkRzJxbG1pSXBSQStsOE5KWkFZ?=
 =?utf-8?B?U3pNVUFSNkJaa1A4U1NUeW5wVDdJcnBZRU8yY3k5MVdIaTEvVXFsbFlCbDN6?=
 =?utf-8?B?clk4M0JVQjBJQzZGS3FIM3dKM1d5cjdobUZQL3ZObEdDMFhXaGtoMSsrZ3d1?=
 =?utf-8?B?aEhFUzdhZC9rbWxYZjVZeUZtQkNPRjBHQy9HY1Y4c09mVnZGRjJBWGRMYXAv?=
 =?utf-8?B?Q1d5QlRrSW1LZlJGeFYvY2UzMW5oUGRRUUY1dlJrakRZR0FYTWdzS3M4YU5B?=
 =?utf-8?B?T3YyZkpzWW5lTzFBRnFvOEk3SHNTeExtYVQ1R2lIQ3d5Umo3dVE1TC9KWU9j?=
 =?utf-8?B?STNvSkVTdDFwYmorZnhyNHhHeHhXTDVzMUNWcld4RzNaZi9TNE9VNjUvazYy?=
 =?utf-8?B?SnMwVWd4K2g1amtCQ3BmWitlK0pPZDY3RENPSG9PM21KVU8vOGovdTNSMVF3?=
 =?utf-8?B?ME1TdE93cDdqck5jY0hZRjR1VytHai9Ec3JVZVpTTG5CdkNZN3g3ek03bkFL?=
 =?utf-8?B?UkxQemgyVEh5Z0U0Q01NaWpBanZmR01IcTQ5TkU2OE1xKy9SdzMyMUl3RU5q?=
 =?utf-8?Q?fBqorHl0YcPqlmIGHF?=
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
	BhWdRIplRn1XDlxuHp6zJQMkZgdFVrL7XR9kcfkUAwD4M5fWDVJ0dtK/dIIy2QKuSyYWXTgAedwDjnggLgC970g9u+tBkkU6xDKb2/kQ4EbeXUMy2zhSwh52nVFjk28gdWD+DwCw1eMOTKTtwNZ9pBB2psbtSG5+uv9w/Hz6qIgW/WiDi/3tG3w/VE26wBlKG9ZTE1Hb+kUnCEZsOsWvPkfTnwzV7nvZQCTnD+/s8fXI00F74DgqMGrRR0poIdq/WoH0/ZTGIr25jlCUWUiuWfRW3p3Yc++HGJlHDZrzM3+Ve6TbDQ+EtXYma4QwhKkUnw8e4T4d4rYqqaPwFTmUJA==
X-OriginatorOrg: sitime.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR20MB994915.namprd20.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7c49743-fb4a-4e44-f962-08df57d8e819
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 22:48:42.8144
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb55916-cf10-4b0d-96f4-cf3952657263
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j1A7Ovir0IbiYawxkUPBvvm3TbhPaRoOhAlLg1ao1mc8ESoCs5n5D2Ekim2dhPib0EyddyJiO7QD1ck7CH0dYA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR20MB408312
X-MDID: 1797029325-RQeKIW2Gi12d
X-PPE-STACK: {"stack":"us1"}
X-MDID-O:
 us1;at1;1797029325;RQeKIW2Gi12d;<arouhi@sitime.com>;ba04557de9d2da8490f5f1e6de07b967
X-PPE-TRUSTED: V=1;DIR=OUT;

RnJvbTogT2xlZyBaYWRvcm96aG55aSA8T2xlZy5aYWRvcm96aG55aUBkZXZveHNvZnR3YXJlLmNv
bT4KCkxldCBwaGFzZV9vZmZzZXRfZ2V0IGFuZCBwaGFzZV9hZGp1c3RfZ2V0IHJldHVybiAtRU5P
REFUQSBmb3IgYSBwaW4gdGhlCmRyaXZlciBoYXMgbm8gdmFsdWUgZm9yLCBhbmQgbGVhdmUgRFBM
TF9BX1BJTl9QSEFTRV9PRkZTRVQgYW5kCkRQTExfQV9QSU5fUEhBU0VfQURKVVNUIG91dCBvZiB0
aGUgbWVzc2FnZSBpbiB0aGF0IGNhc2UsIGFzCmRwbGxfbXNnX2FkZF9mZm8oKSBhbHJlYWR5IGRv
ZXMgZm9yIHRoZSBmcmFjdGlvbmFsIGZyZXF1ZW5jeSBvZmZzZXQuClRvZGF5IGFueSBlcnJvciBm
cm9tIGVpdGhlciBjYWxsYmFjayBmYWlscyB0aGUgd2hvbGUgcGluIGR1bXAuCgpBIGRyaXZlciB0
aGF0IG1lYXN1cmVzIHRoZSBwaGFzZSBvZmZzZXQgb25seSBvbiB0aGUgaW5wdXQgaXRzIFBMTAp0
cmFja3MsIG9yIHdob3NlIHBhcnQgaG9sZHMgYSBkZWxheSBsYXJnZXIgdGhhbiB0aGUgczMyIHRo
ZSBhZGp1c3QKYXR0cmlidXRlIGNhcnJpZXMsIGhhcyBubyB2YWx1ZSB0byByZXBvcnQgZm9yIHRo
ZSBwaW4sIGFuZCBhIHplcm8KY2Fubm90IGJlIHRvbGQgZnJvbSBhIG1lYXN1cmVtZW50LiAgQSBw
aGFzZSBhZGp1c3QgcmVxdWVzdCBvbiBzdWNoIGEKcGluIGlzIHBhc3NlZCB0byB0aGUgZHJpdmVy
IHdpdGhvdXQgdGhlIGNvbXBhcmlzb24gYWdhaW5zdCB0aGUgb2xkCnZhbHVlLCBzbyB0aGUgZGVs
YXkgY2FuIHN0aWxsIGJlIHNldCBvciBjbGVhcmVkLgoKRG9jdW1lbnQgdGhlIC1FTk9EQVRBIHJl
dHVybiBpbiBkcGxsLnJzdCwgYXQgdGhlIHR3byBjYWxsYmFja3MgaW4Kc3RydWN0IGRwbGxfcGlu
X29wcyBhbmQgaW4gdGhlIG5ldGxpbmsgc3BlYy4KClNpZ25lZC1vZmYtYnk6IE9sZWcgWmFkb3Jv
emhueWkgPE9sZWcuWmFkb3JvemhueWlAZGV2b3hzb2Z0d2FyZS5jb20+ClNpZ25lZC1vZmYtYnk6
IEFsaSBSb3VoaSA8YXJvdWhpQHNpdGltZS5jb20+ClJldmlld2VkLWJ5OiBJdmFuIFZlY2VyYSA8
aXZlY2VyYUByZWRoYXQuY29tPgotLS0KIERvY3VtZW50YXRpb24vZHJpdmVyLWFwaS9kcGxsLnJz
dCAgICAgfCAxMSArKysrKysrKystLQogRG9jdW1lbnRhdGlvbi9uZXRsaW5rL3NwZWNzL2RwbGwu
eWFtbCB8ICA2ICsrKysrKwogZHJpdmVycy9kcGxsL2RwbGxfbmV0bGluay5jICAgICAgICAgICB8
IDE0ICsrKysrKysrKystLS0tCiBpbmNsdWRlL2xpbnV4L2RwbGwuaCAgICAgICAgICAgICAgICAg
IHwgIDIgKysKIDQgZmlsZXMgY2hhbmdlZCwgMjcgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvZHBsbC5yc3QgYi9Eb2N1
bWVudGF0aW9uL2RyaXZlci1hcGkvZHBsbC5yc3QKaW5kZXggN2MxMTdhZTM3Y2MxLi5mY2UzNGE5
ZTkwYjkgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vZHJpdmVyLWFwaS9kcGxsLnJzdAorKysg
Yi9Eb2N1bWVudGF0aW9uL2RyaXZlci1hcGkvZHBsbC5yc3QKQEAgLTE5NSw3ICsxOTUsOSBAQCBQ
aGFzZSBvZmZzZXQgbWVhc3VyZW1lbnQgYW5kIGFkanVzdG1lbnQKIERldmljZSBtYXkgcHJvdmlk
ZSBhYmlsaXR5IHRvIG1lYXN1cmUgYSBwaGFzZSBkaWZmZXJlbmNlIGJldHdlZW4gc2lnbmFscwog
b24gYSBwaW4gYW5kIGl0cyBwYXJlbnQgZHBsbCBkZXZpY2UuIElmIHBpbi1kcGxsIHBoYXNlIG9m
ZnNldCBtZWFzdXJlbWVudAogaXMgc3VwcG9ydGVkLCBpdCBzaGFsbCBiZSBwcm92aWRlZCB3aXRo
IGBgRFBMTF9BX1BJTl9QSEFTRV9PRkZTRVRgYAotYXR0cmlidXRlIGZvciBlYWNoIHBhcmVudCBk
cGxsIGRldmljZS4gVGhlIHJlcG9ydGVkIHBoYXNlIG9mZnNldCBtYXkgYmUKK2F0dHJpYnV0ZSBm
b3IgZWFjaCBwYXJlbnQgZHBsbCBkZXZpY2UuIEEgZHJpdmVyIHRoYXQgaGFzIG5vIG1lYXN1cmVt
ZW50Citmb3IgYSBwaW4gcmV0dXJucyBgYC1FTk9EQVRBYGAgZnJvbSBgYHBoYXNlX29mZnNldF9n
ZXRgYCBhbmQgdGhlIGF0dHJpYnV0ZQoraXMgbGVmdCBvdXQgb2YgdGhhdCBwYXJlbnQgZGV2aWNl
IG5lc3QuIFRoZSByZXBvcnRlZCBwaGFzZSBvZmZzZXQgbWF5IGJlCiBjb21wdXRlZCBhcyB0aGUg
YXZlcmFnZSBvZiBwcmlvciB2YWx1ZXMgYW5kIHRoZSBjdXJyZW50IG1lYXN1cmVtZW50LCB1c2lu
ZwogdGhlIGZvbGxvd2luZyBmb3JtdWxhOgogCkBAIC0yMjEsNiArMjIzLDEwIEBAIGdyYW51bGFy
aXR5IHRoYXQgcGluIGhhbmRsZSBzaGFsbCBiZSBwcm92aWRlZCB0byB0aGUgdXNlciBvbgogYXR0
cmlidXRlcy4gQ29uZmlndXJlZCBwaGFzZSBhZGp1c3QgdmFsdWUgaXMgcHJvdmlkZWQgd2l0aAog
YGBEUExMX0FfUElOX1BIQVNFX0FESlVTVGBgIGF0dHJpYnV0ZSBvZiBhIHBpbiwgYW5kIHZhbHVl
IGNoYW5nZSBjYW4gYmUKIHJlcXVlc3RlZCB3aXRoIHRoZSBzYW1lIGF0dHJpYnV0ZSB3aXRoIGBg
RFBMTF9DTURfUElOX1NFVGBgIGNvbW1hbmQuCitBIGRyaXZlciB0aGF0IGhhcyBubyB2YWx1ZSBm
b3IgYSBwaW4gcmV0dXJucyBgYC1FTk9EQVRBYGAgZnJvbQorYGBwaGFzZV9hZGp1c3RfZ2V0YGA7
IHRoZSBhdHRyaWJ1dGUgaXMgdGhlbiBsZWZ0IG91dCwgd2hpbGUgdGhlIG1pbmltdW0sCittYXhp
bXVtIGFuZCBncmFudWxhcml0eSBhcmUgc3RpbGwgcHJvdmlkZWQsIGFuZCBhIHJlcXVlc3RlZCB2
YWx1ZSBpcworcGFzc2VkIHRvIHRoZSBkcml2ZXIgd2l0aG91dCBhIGNvbXBhcmlzb24gYWdhaW5z
dCB0aGUgb2xkIG9uZS4KIAogICA9PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PSA9PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT0KICAgYGBEUExMX0FfUElOX0lE
YGAgICAgICAgICAgICAgICAgY29uZmlndXJlZCBwaW4gaWQKQEAgLTI2MCw3ICsyNjYsOCBAQCBJ
biBzdWNoIGNhc2VzLCB1c2VycyBjYW4gYWxzbyBjb250cm9sIHRoZSBmZWF0dXJlIHVzaW5nIHRo
ZQogYGBEUExMX0NNRF9ERVZJQ0VfU0VUYGAgY29tbWFuZCBieSBzZXR0aW5nIHRoZSBgYGVudW0g
ZHBsbF9mZWF0dXJlX3N0YXRlYGAKIHZhbHVlcyBmb3IgdGhlIGF0dHJpYnV0ZS4KIE9uY2UgZW5h
YmxlZCB0aGUgcGhhc2Ugb2Zmc2V0IG1lYXN1cmVtZW50cyBmb3IgdGhlIGlucHV0IHNoYWxsIGJl
IHJldHVybmVkCi1pbiB0aGUgYGBEUExMX0FfUElOX1BIQVNFX09GRlNFVGBgIGF0dHJpYnV0ZS4K
K2luIHRoZSBgYERQTExfQV9QSU5fUEhBU0VfT0ZGU0VUYGAgYXR0cmlidXRlLCBleGNlcHQgZm9y
IGFuIGlucHV0IHRoZSBkcml2ZXIKK2hhcyBubyBtZWFzdXJlbWVudCBmb3IgKHNlZSBhYm92ZSku
CiAKICAgPT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PSA9PT09PT09PT09PT09PT09PT09
PT09PT0KICAgYGBEUExMX0FfUEhBU0VfT0ZGU0VUX01PTklUT1JgYCBhdHRyIHN0YXRlIG9mIGEg
ZmVhdHVyZQpkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9uZXRsaW5rL3NwZWNzL2RwbGwueWFt
bCBiL0RvY3VtZW50YXRpb24vbmV0bGluay9zcGVjcy9kcGxsLnlhbWwKaW5kZXggOGZhNzg5YTUw
MjczLi43ZDNkY2VkMzBkZDMgMTAwNjQ0Ci0tLSBhL0RvY3VtZW50YXRpb24vbmV0bGluay9zcGVj
cy9kcGxsLnlhbWwKKysrIGIvRG9jdW1lbnRhdGlvbi9uZXRsaW5rL3NwZWNzL2RwbGwueWFtbApA
QCAtNDU2LDkgKzQ1NiwxNSBAQCBhdHRyaWJ1dGUtc2V0czoKICAgICAgIC0KICAgICAgICAgbmFt
ZTogcGhhc2UtYWRqdXN0CiAgICAgICAgIHR5cGU6IHMzMgorICAgICAgICBkb2M6IHwKKyAgICAg
ICAgICBDb25maWd1cmVkIHBoYXNlIGFkanVzdG1lbnQgb2YgdGhlIHBpbiwgaW4gcGljb3NlY29u
ZHMuCisgICAgICAgICAgTGVmdCBvdXQgd2hlbiB0aGUgZHJpdmVyIGhhcyBubyB2YWx1ZSBmb3Ig
dGhlIHBpbi4KICAgICAgIC0KICAgICAgICAgbmFtZTogcGhhc2Utb2Zmc2V0CiAgICAgICAgIHR5
cGU6IHM2NAorICAgICAgICBkb2M6IHwKKyAgICAgICAgICBNZWFzdXJlZCBwaGFzZSBkaWZmZXJl
bmNlIGJldHdlZW4gdGhlIHBpbiBhbmQgdGhlIHBhcmVudCBkcGxsCisgICAgICAgICAgZGV2aWNl
LiBMZWZ0IG91dCB3aGVuIHRoZSBkcml2ZXIgaGFzIG5vIG1lYXN1cmVtZW50IGZvciB0aGUgcGlu
LgogICAgICAgLQogICAgICAgICBuYW1lOiBmcmFjdGlvbmFsLWZyZXF1ZW5jeS1vZmZzZXQKICAg
ICAgICAgdHlwZTogc2ludApkaWZmIC0tZ2l0IGEvZHJpdmVycy9kcGxsL2RwbGxfbmV0bGluay5j
IGIvZHJpdmVycy9kcGxsL2RwbGxfbmV0bGluay5jCmluZGV4IGFlOGQ2YjIyNjJlOS4uNWE5Mzc5
MDI2NDNmIDEwMDY0NAotLS0gYS9kcml2ZXJzL2RwbGwvZHBsbF9uZXRsaW5rLmMKKysrIGIvZHJp
dmVycy9kcGxsL2RwbGxfbmV0bGluay5jCkBAIC0zODgsOCArMzg4LDExIEBAIGRwbGxfbXNnX2Fk
ZF9waW5fcGhhc2VfYWRqdXN0KHN0cnVjdCBza19idWZmICptc2csIHN0cnVjdCBkcGxsX3BpbiAq
cGluLAogCXJldCA9IG9wcy0+cGhhc2VfYWRqdXN0X2dldChwaW4sIGRwbGxfcGluX29uX2RwbGxf
cHJpdihkcGxsLCBwaW4pLAogCQkJCSAgICBkcGxsLCBkcGxsX3ByaXYoZHBsbCksCiAJCQkJICAg
ICZwaGFzZV9hZGp1c3QsIGV4dGFjayk7Ci0JaWYgKHJldCkKKwlpZiAocmV0KSB7CisJCWlmIChy
ZXQgPT0gLUVOT0RBVEEpCisJCQlyZXR1cm4gMDsKIAkJcmV0dXJuIHJldDsKKwl9CiAJaWYgKG5s
YV9wdXRfczMyKG1zZywgRFBMTF9BX1BJTl9QSEFTRV9BREpVU1QsIHBoYXNlX2FkanVzdCkpCiAJ
CXJldHVybiAtRU1TR1NJWkU7CiAKQEAgLTQxMSw4ICs0MTQsMTEgQEAgZHBsbF9tc2dfYWRkX3Bo
YXNlX29mZnNldChzdHJ1Y3Qgc2tfYnVmZiAqbXNnLCBzdHJ1Y3QgZHBsbF9waW4gKnBpbiwKIAly
ZXQgPSBvcHMtPnBoYXNlX29mZnNldF9nZXQocGluLCBkcGxsX3Bpbl9vbl9kcGxsX3ByaXYoZHBs
bCwgcGluKSwKIAkJCQkgICAgZHBsbCwgZHBsbF9wcml2KGRwbGwpLCAmcGhhc2Vfb2Zmc2V0LAog
CQkJCSAgICBleHRhY2spOwotCWlmIChyZXQpCisJaWYgKHJldCkgeworCQlpZiAocmV0ID09IC1F
Tk9EQVRBKQorCQkJcmV0dXJuIDA7CiAJCXJldHVybiByZXQ7CisJfQogCWlmIChubGFfcHV0XzY0
Yml0KG1zZywgRFBMTF9BX1BJTl9QSEFTRV9PRkZTRVQsIHNpemVvZihwaGFzZV9vZmZzZXQpLAog
CQkJICAmcGhhc2Vfb2Zmc2V0LCBEUExMX0FfUElOX1BBRCkpCiAJCXJldHVybiAtRU1TR1NJWkU7
CkBAIC0xNDU1LDEyICsxNDYxLDEyIEBAIGRwbGxfcGluX3BoYXNlX2Fkal9zZXQoc3RydWN0IGRw
bGxfcGluICpwaW4sIHN0cnVjdCBubGF0dHIgKnBoYXNlX2Fkal9hdHRyLAogCXJldCA9IG9wcy0+
cGhhc2VfYWRqdXN0X2dldChwaW4sIGRwbGxfcGluX29uX2RwbGxfcHJpdihkcGxsLCBwaW4pLAog
CQkJCSAgICBkcGxsLCBkcGxsX3ByaXYoZHBsbCksICZvbGRfcGhhc2VfYWRqLAogCQkJCSAgICBl
eHRhY2spOwotCWlmIChyZXQpIHsKKwlpZiAocmV0ICYmIHJldCAhPSAtRU5PREFUQSkgewogCQlO
TF9TRVRfRVJSX01TR19XRUFLKGV4dGFjaywKIAkJCQkgICAgInVuYWJsZSB0byBnZXQgb2xkIHBo
YXNlIGFkanVzdCB2YWx1ZSIpOwogCQlyZXR1cm4gcmV0OwogCX0KLQlpZiAocGhhc2VfYWRqID09
IG9sZF9waGFzZV9hZGopCisJaWYgKCFyZXQgJiYgcGhhc2VfYWRqID09IG9sZF9waGFzZV9hZGop
CiAJCXJldHVybiAwOwogCiAJcmV0ID0gb3BzLT5waGFzZV9hZGp1c3Rfc2V0KHBpbiwgZHBsbF9w
aW5fb25fZHBsbF9wcml2KGRwbGwsIHBpbiksCmRpZmYgLS1naXQgYS9pbmNsdWRlL2xpbnV4L2Rw
bGwuaCBiL2luY2x1ZGUvbGludXgvZHBsbC5oCmluZGV4IDdhNmY4Nzk2Y2RhMi4uNDY5ODBiNDE5
ZTFjIDEwMDY0NAotLS0gYS9pbmNsdWRlL2xpbnV4L2RwbGwuaAorKysgYi9pbmNsdWRlL2xpbnV4
L2RwbGwuaApAQCAtMTIxLDEwICsxMjEsMTIgQEAgc3RydWN0IGRwbGxfcGluX29wcyB7CiAJaW50
ICgqcHJpb19zZXQpKGNvbnN0IHN0cnVjdCBkcGxsX3BpbiAqcGluLCB2b2lkICpwaW5fcHJpdiwK
IAkJCWNvbnN0IHN0cnVjdCBkcGxsX2RldmljZSAqZHBsbCwgdm9pZCAqZHBsbF9wcml2LAogCQkJ
Y29uc3QgdTMyIHByaW8sIHN0cnVjdCBuZXRsaW5rX2V4dF9hY2sgKmV4dGFjayk7CisJLyogLUVO
T0RBVEE6IG5vIHZhbHVlLCBEUExMX0FfUElOX1BIQVNFX09GRlNFVCBpcyBsZWZ0IG91dCAqLwog
CWludCAoKnBoYXNlX29mZnNldF9nZXQpKGNvbnN0IHN0cnVjdCBkcGxsX3BpbiAqcGluLCB2b2lk
ICpwaW5fcHJpdiwKIAkJCQljb25zdCBzdHJ1Y3QgZHBsbF9kZXZpY2UgKmRwbGwsIHZvaWQgKmRw
bGxfcHJpdiwKIAkJCQlzNjQgKnBoYXNlX29mZnNldCwKIAkJCQlzdHJ1Y3QgbmV0bGlua19leHRf
YWNrICpleHRhY2spOworCS8qIC1FTk9EQVRBOiBubyB2YWx1ZSwgRFBMTF9BX1BJTl9QSEFTRV9B
REpVU1QgaXMgbGVmdCBvdXQgKi8KIAlpbnQgKCpwaGFzZV9hZGp1c3RfZ2V0KShjb25zdCBzdHJ1
Y3QgZHBsbF9waW4gKnBpbiwgdm9pZCAqcGluX3ByaXYsCiAJCQkJY29uc3Qgc3RydWN0IGRwbGxf
ZGV2aWNlICpkcGxsLCB2b2lkICpkcGxsX3ByaXYsCiAJCQkJczMyICpwaGFzZV9hZGp1c3QsCi0t
IAoyLjM5LjIgKEFwcGxlIEdpdC0xNDMpCgo=
