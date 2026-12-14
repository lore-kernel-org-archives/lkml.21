Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233163;
	b=TYgDMIyebANWBwwGNdwFQoQpwWo+/Su2Yvmcke4kp85h6NQ6ipK+Wl6aHnvVUmgCUoD0
	 TVFS5PsRxdDc+s05cJh7RYBBBzNlkrmNfGRz7GfnThYNUPH4v3BRsEPJx4n945LM1ptRv
	 xuTTplzBrSaFcgzAiU5R0qYuEAzZqu8yk4AjbGt2iQ6dfCgyd6eI9sea0nlq7KDlSnWne
	 pEORWnRPnl09CY05vEuXXwIQ6qs5BPDIgD8V0QurPpAmz6F4OQ7JiP3FoWgyqC+o0kqli
	 w9LzWmn3Y37Abk7N2DRagU76lTfKyfxBOpNGI7cUZTiKnhzhXGKO5+mYQhiV7bi+muQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233163;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=vYoyPG+PeZf0+4Q/VsRXr+0xmy607RgCQEakZBhCqhM=;
	b=vznmSab7/B1X7KtPaSJIFupULYtjFlcD1PsO94/DHJxswWYm/s1EIjlrhoGy3fjpOMVj
	 iemdmZM3Aqnadriq+mdVO8nmFQJ6YVXeQA4M9ior+XHS9HemSiwWBVLFBwXNcvL2bjy3m
	 hoNL18EYQn/HkBBUcmc8LQO8KF4Z07FMvmt7cVOyo8CazTi1WbWa0PPrl+9PNRt8mlHQU
	 ShPpeunnY7pNdxfTaNMxXKmmlOh8HSKwozkEPeAS7xjMO6UAO2s1M5adKKUjoN/mLgUxq
	 tSa4RMF39d+80wg7nlT8jMUrXfhHVQJc+7PSDygE/C3oNL2i3Cijc5br0m5zWZLunsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=LT0zv9GA;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="dj/ClI2Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAE1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAE1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=LT0zv9GA;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=dj/ClI2Q
X-UUID: 9a488662f78f11f1a7aecdb2598be72c-20261214
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=vYoyPG+PeZf0+4Q/VsRXr+0xmy607RgCQEakZBhCqhM=;
	b=LT0zv9GAavVD+vQG7pYcpEAzPwX2NFHnYW/kKW4jzRmYMU7PCtj99P7u90j89/ftrcwjUuTYL7K7TOoh1gkqMT9i8HA3haSQfCWMetb0EVb7LKnessjY5uklUclJz49M9/M0kgdFEp3BfgKjSnATGddW/Y9uQe5X0yZGtvNtVZY=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3d58ef61-e524-4c34-99f6-ae1e15b94c3b,IP:0,U
	RL:0,TC:0,Content:7,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:7
X-CID-META: VersionHash:d36851b,CLOUDID:c98dc765-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:4|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 9a488662f78f11f1a7aecdb2598be72c-20261214
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <yong.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 219054782; Mon, 14 Dec 2026 15:25:56 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 14 Dec 2026 15:25:55 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 14 Dec 2026 15:25:55 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ak8CVsNW6QMzEr5iCzAnLt6h+ZAolD4BSnjxIWh95pGn2yR18nTePdEH7oezZsVogoRlEonYhWaFf8Y23TzWt1K2cY+bu6HwLQvdei4P4kAcJmFyCw5G8DEBCHC8ziSmxhqhdYKFSIBF/TlRk9jamgA74b36hLU1OJ/8Uh7M6OPC/r+G8/aFp/YuvDmUfgVarmsktoh3Etfdf8Yn+LLIMIqJMgCITANl5z2fW+7bO/7V2DDrvfQ+33/EQxbr2qXNbYG3H4iY5JzNpoclsqesBqzUFaSgUXcF2G1ek8HV/MXmVe3ydznlDYBraqs/6tTXl36wXlHN+9xuHAB0UvHFYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vYoyPG+PeZf0+4Q/VsRXr+0xmy607RgCQEakZBhCqhM=;
 b=wWkG1qfIMis/UbDDUR6DTWGCAh0cO1Wmd+BOzmZv1Y+6eP8bPn4MOn/m+s9O4vCwRcr0DYf7iKvzCr8IO5fe/ZS3as05UqyHfd3BbDCrOZfU/y1AeJiaZ64/28MH65Ay1mOSjk6pab5ko55Ym93jEAqDuVZ5ub98UfFV9Iq3ARPlsFAN/qdDMTFCWP7zxLVQbTurawW5i5/GkjTGs55mY1qvotilqOATljbfH94s+zL+IOLNp9qBQK7V+74ozCXqWB/NUiuLa/l3fd7QeqULz4QOITQjZFVPiaqnEvTjN2Q0iXSCrRlrrF03VpbX8V8eM/Bvk9IV94UH1/lVOEQjfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vYoyPG+PeZf0+4Q/VsRXr+0xmy607RgCQEakZBhCqhM=;
 b=dj/ClI2Q3s/LavdcomczsZy+hdWHXuaJCi3qaKFEpTlyh/H+bOkBmlenSGIpl/sb8JtWf8tVUTV/cLtAjBts4Ct3RyFTRZwOPj5F5/1GVLieuIRoW8UkD0siQv4VqZUys/rfc1/dQj9Pmred++Bjy4v/TXO62jNPgCCqu9pvIMA=
Received: from TYSPR03MB9067.apcprd03.prod.outlook.com (2603:1096:405:bf::14)
 by TY2PPF45B8CB2DB.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 07:25:51 +0000
Received: from TYSPR03MB9067.apcprd03.prod.outlook.com
 ([fe80::e898:c669:3d82:ed4f]) by TYSPR03MB9067.apcprd03.prod.outlook.com
 ([fe80::e898:c669:3d82:ed4f%5]) with mapi id 15.21.0688.009; Mon, 14 Dec 2026
 07:25:50 +0000
From: =?utf-8?B?WW9uZyBXdSAo5ZC05YuHKQ==?= <Yong.Wu@mediatek.com>
To: =?utf-8?B?Q29uZ2NvbmcgWWFvICjlp5rogarogaop?= <Congcong.Yao@mediatek.com>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "krzk@kernel.org" <krzk@kernel.org>
Subject: Re: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Topic: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Index: AQHdh9I6fJIIm2AH90S3bq5fLZSi/7dcKQIA
Date: Mon, 14 Dec 2026 07:25:50 +0000
Message-ID: <effec57853acb9ced011e883014a8420cc4ad2c9.camel@mediatek.com>
References: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
In-Reply-To: <20261209-8189-smi-ostd-id-fix-v1-1-e5658ef3eb54@mediatek.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB9067:EE_|TY2PPF45B8CB2DB:EE_
x-ms-publictraffictype: Email
client-request-id: aa8c4a5c-7056-46a7-8a59-2a3b49568103
request-id: d3347637-6e8d-490e-3400-08df59b37af8
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: thuf589GI+5Z+/WQEez4cWaezt0pNhQOOsxRWrjcMa4MA4F60jR27ng42/QVadkqOcFkvQRcrM9qjD+9j30p5C3dKuMtG88o01LNhTxsBmurGSzmxY5giF4d60nKMAaH4HJbbqJw8wHAtpJZx0NRvNM3xCBAk7CmNJawe6047s30Wzrwb4CvZ+M8zu1R+wY8+aZbcErgdXDznmlLKk1hBvc3F4PCd3Vl/Q1fJTI//qBvTaHT9MYlNfb5rwG9l5fe20MblESUGvb0ASIxJbhc5Jg2aqUR0j3UVov7LqM51kZTSmI9ZLsZt6SIEKfxUDP4spE44vw5sS1czwwSjDN0RqTUuvbROe+KaBA7CBXmqB9QxfBFoh1svfPZ7iNTKTWWajZxmSibCiyzpqQ+fOLvtyHCTTSWmY9M5LWdxIxMpTJOTqUUL/R5co+Srcx82kjCjXitoco3UncO1vscKmwBJ4fPVildyQoUuK5e0UKXvOXNNJdmVcykZNlkbPysiVBYudYEb0Yoqw2CQLfOxrH+Kg08RF3PzOQtTNupWGmKF+KoBxQzhqX40CR9WsLiGKeceOVEeGVRuz9miJTY+1LbfGEXIHvIosbpzGHhtDpeBOdeBd5hGlSu6TLubD0pcgXX5KEdKwdYuZ4JBG+G+Yy8j68vig/rPdOWTnxepVFZFK8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cXczT1RvODJmSmpYTy8yN0dMa0t5bXZBbDVlRGtUc3FpaVV2cVJqcFkwWlhy?=
 =?utf-8?B?SVB1RTFXck13YWx3ZlF6WU1VRWFUaTlrL2FkaG5kNDBwNnV3b0k5OEJBc052?=
 =?utf-8?B?cXF4aXR4R05YQTZCT01LcnEyU242VXhMOExRMHpxMGxubUJYTFR2NTgwK25o?=
 =?utf-8?B?MjZndjV4WnRxWUt2SHArWkNXWlR2ajNWbWZNcnVUOG1yTTR5VWh0QW05eVAx?=
 =?utf-8?B?SDlYbUl0SFhreHIxenRxdko2RGtEMmV1dkgwYmlZNG5wckVZc05MMkk4UE9l?=
 =?utf-8?B?dnhTcSthRVp2WC9iWTJiZ3V2ZlU2TnExWWw3QzNxWmZ2aFlNQlR6Y0hOY21t?=
 =?utf-8?B?RHJuVVpMQmlNeGVqclBYdS85bVFBVGx4WEE1SGRRUWRSOUNpQjdYY0NWUEQ0?=
 =?utf-8?B?ckx4bTA4bTk1SHJjQXBJbUsrTEpHSGVUZW9DYVZNQXZXK3R1bXNMeXVrZjdh?=
 =?utf-8?B?OUIydk1VMEdpTC9lUzh5Rk5jVzREZzJHU2Q3bWR6TDlqS0F0ckVsZGl5MkJs?=
 =?utf-8?B?eElTNUZtU1BUK0xqanBXcVpiYmpGUnR5QmZNTEQ1dXhvWkt2a0Y2REJzbGNB?=
 =?utf-8?B?VnZVMEt4VTNIWlR0WW5NanROdEtURU9nY1lYOTM3ZHdXc2VqSSsvUkE1cjJG?=
 =?utf-8?B?U2ZHcFNzZTRxN0tlMVJUN2NoWml4TGhRSWQ1MS9CZ1lTdlhralB2ZTBXZ2w1?=
 =?utf-8?B?VENXS0tXM0I3TXZiK1hPQzd6ZHpPejB0bUV3SXo5NzNxczVlRUkxM0EwemdJ?=
 =?utf-8?B?dlRtTnZxVm9lSUVIUHExNGJ2MmI5amhsZEt5aUduUjljcW1ZQmtJbGZ1bm9w?=
 =?utf-8?B?d01YeVYzNkxnWGIydS9xcktFb1Y4YUUxZTFhQ1BxYWVVN1gvalVCOFFZQTB1?=
 =?utf-8?B?QjRmVmlkWHlmSkdWL0Via0tWeDlrK0k1RTd4cERKMFJTWFpEaU1TeFNzWXhB?=
 =?utf-8?B?Z3ZSV29tSm1iTCt5Q3d5R0ZGSmdaRFppeG9raEtxQ2V0dWhsWUViZ2NSaWRE?=
 =?utf-8?B?a3J1VXJFV1dPSGpWQmFQS09saUZ2Z1ZCSVZYWE8yVTQvRFBxN2IvUGZpVlMv?=
 =?utf-8?B?c0FxVXl5SGdkenNYZGZncytKNTMwTTN6MGkyVVMxVmJuUXQ4MUVSeUY2bGY1?=
 =?utf-8?B?SlBIMXhSbkptTm4wN3Fwb0x4enlHa0N3bFFrTUpZS0tEU0l6TlJiV2FFMFU1?=
 =?utf-8?B?OUhwTkFQZ0hsaUxaNVh6V2xhQkxKU2xvaktVR0RadVlnZkNwamZ2ekY3ZGRt?=
 =?utf-8?B?OTBJT2NicVNrY045OUcxMGw0eTFvUHpzZ3plZDkydGdrdjNvdkFCSEtoUXkz?=
 =?utf-8?B?QkM2c0haUWhEdktsUG4wdXRhQllrOVNuZ2o4RWN0ZE54TEpQRGNDVHIxMHdU?=
 =?utf-8?B?RWZVRm1vM1lWMFVlS3Ntb2RmREdxMFVSVitkcGRGdUJPQkFnWnR0NmhTUm8x?=
 =?utf-8?B?NUdOb081aEVXbTF6VFpjL0p3ejBob2gyc0MrU2IzN1JqYUsxUS9zblRQbDhK?=
 =?utf-8?B?MlhLb3BhOHpxUEdIQkl6SjFJQXFQQ1ZDUXFQUXc4OWVzR29LTWRpU0Zid3Ux?=
 =?utf-8?B?RW1kODFLM0xZNUhMbUlrOTZZTkhISkJDZ3drTlpsUjhUSjhrVDV6cFBzUzNR?=
 =?utf-8?B?MnNCNWV3bytmcndteFlKTkZ6Y0Vnd0hmZmJwQ2ZaNE02ajk5Z3F5alZURHVM?=
 =?utf-8?B?MGlaWWJWbm9hRUF4bjU2UHM1d0FXV2IyZzZJdlBlTkFKWTNDM0dIektnMGZ5?=
 =?utf-8?B?aC9oMHRUUTVCYUFxVW40MXJ1N093dnExMVFzZ2VIMDYvS2lhc0cxeWFkSnh0?=
 =?utf-8?B?WFFSMFhvSVEyVkdwcVphcmIzWnZ5d29UQ1gyMzFuS0ozZWFKZkFmcFJSd3l2?=
 =?utf-8?B?dGlpL0VObDJUTWwrQ3NiVHhwTHRFUVIyUDR6a2laazg2a1BVeWFhRWxEQ08w?=
 =?utf-8?B?MXlwNVlnYXJXZENoMG9WalJJZHZaWExYa2E1dnovUTZUV01jZ0V4TUV6YjQ3?=
 =?utf-8?B?VjdBK2s3MXpTU21RcE5kY1F5MWhscFE2QUZNaE9YSVRTSGNXaVFUZlBKMmRo?=
 =?utf-8?B?WWJYcTNlaTdLYm1zZ3dqQ1ltenRDcldEUlZnc3YyRSsyVGNRbWhEMHkwWVJT?=
 =?utf-8?B?aGhDVEhhZm9Fc3F5TG95Qk5DTFRuMXFabURkdVNMb2NJbkY3NmhJSXlFK1NR?=
 =?utf-8?B?c205ZHhPdnNwZGg3N2ZGRlQ0em4zd3RkaUhwbmVzNDhBS3pUZFN0WWNlL0pl?=
 =?utf-8?B?VHlPZ3lHanJXbUlIL2VYL1QvTE5GWmk5TVZYTFY5VGFwNStrREQ4SGhYTGRO?=
 =?utf-8?B?dGhUNnR3czVxeXlESmYxanNtbEQ3UXFEQnpveHBRUEdUNWNsVFliQT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <7F05EF77D34D3E43A6F9545B06FD3EA0@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: byzN3Bcm288L6VlmjXRhYGlwq2dnm46Dvg7j3ubPotQhVzR7Y3wNadB0/vh9WIVcd3GVvyni+ijIiL7yRm50U2Ocu1FTEBpJMJZV7KZ6A6oofK2cp73zrL8GrvLlpF39+p+etFxbSb5iKFxi4E/elwp8scTse0Sx/y+O4Q17YGtf4dmomQ+dWnlWOzxS39Y0POfN7EAg8ndELoTYkOoeuyfuV7qQ2CFNEiRYwiXKU0KeO4BykExznhFGkD8ZDEUh1J/XnLV3elMluPmZHD3PMhoEJZPBmpprLdxWVlLph6nkWSw49TY170xv+k9sWjbXR9GzAwnvy3RpBlCXw31zzw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB9067.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3347637-6e8d-490e-3400-08df59b37af8
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 07:25:50.6954
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Q+8Iu/l964Yvvi5cvtgm35cPbjxienpF58YPDBPBIIKg5K1GtTnOkXd6VSOn6YzkdAmE7K6wqkSfbdXtTMaHjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY2PPF45B8CB2DB
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTA5IGF0IDE5OjQxICswODAwLCBDb25nY29uZyBZYW8gdmlhIEI0IFJl
bGF5IHdyb3RlOg0KPiBGcm9tOiBDb25nY29uZyBZYW8gPGNvbmdjb25nLnlhb0BtZWRpYXRlay5j
b20+DQo+IA0KPiBUaGUgTVQ4MTg5IG1lbW9yeSBwb3J0IGJpbmRpbmcgYXNzaWducyBJRHMgMCB0
aHJvdWdoIDEyIHRvIGl0cw0KPiAxMyBTTUkgTEFSQnMsIHdoaWxlIHRoZSBPU1REIHRhYmxlIHVz
ZXMgcGh5c2ljYWwgTEFSQiBudW1iZXJzLg0KPiBJbmRleCB0aGUgT1NURCB0YWJsZSBieSB0aGUg
YmluZGluZyBJRHMgc28gdGhhdCBlYWNoIExBUkIgZ2V0cw0KPiBpdHMgb3duIHNldHRpbmdzLg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogQ29uZ2NvbmcgWWFvIDxjb25nY29uZy55YW9AbWVkaWF0ZWsu
Y29tPg0KDQpJZiB0aGlzIGlzIGEgYnVnIGZpeCwgd2Ugc2hvdWxkIGFkZCAiRml4ZXM6IiB0YWcg
YW5kwqBDYzogc3RhYmxlLg0KDQo+IC0tLQ0KPiBUaGUgTVQ4MTg5IE9TVEQgdGFibGUgdXNlcyBw
aHlzaWNhbCBMQVJCIG51bWJlcnMgYXMgaW5kaWNlcywgd2hpbGUNCj4gdGhlDQo+IG1lbW9yeSBw
b3J0IGJpbmRpbmcgYXNzaWducyBjb250aWd1b3VzIElEcyAwIHRocm91Z2ggMTIgdG8gdGhlIDEz
IFNNSQ0KPiBMQVJCcy4gUmVpbmRleCB0aGUgdGFibGUgc28gZWFjaCBMQVJCIHNlbGVjdHMgaXRz
IGludGVuZGVkIE9TVEQNCj4gdmFsdWVzLg0KPiBUaGUgcGVyLXBvcnQgdmFsdWVzIHJlbWFpbiB1
bmNoYW5nZWQuDQo+IA0KPiBCYXNlZCBvbiBjb21taXQgMjliZWIyMWMyMWFkICgiQWRkIGxpbnV4
LW5leHQgc3BlY2lmaWMgZmlsZXMgZm9yDQo+IDIwMjYxMjA0IikNCj4gDQo+IENoYW5nZXMgaW4g
djE6DQo+IC0gUmVpbmRleCB0aGUgTVQ4MTg5IE9TVEQgZW50cmllcyB0byBtYXRjaCB0aGUgYmlu
ZGluZydzIExBUkIgSURzLg0KPiAtLS0NCj4gwqBkcml2ZXJzL21lbW9yeS9tdGstc21pLmMgfCAy
MCArKysrKysrKysrLS0tLS0tLS0tLQ0KPiDCoDEgZmlsZSBjaGFuZ2VkLCAxMCBpbnNlcnRpb25z
KCspLCAxMCBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lbW9yeS9t
dGstc21pLmMgYi9kcml2ZXJzL21lbW9yeS9tdGstc21pLmMNCj4gaW5kZXggNWVjMjc3ZmVhMDRm
Li5iNjYyOTJmZTJmN2YgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvbWVtb3J5L210ay1zbWkuYw0K
PiArKysgYi9kcml2ZXJzL21lbW9yeS9tdGstc21pLmMNCj4gQEAgLTQyNiwyNCArNDI2LDI0IEBA
IHN0YXRpYyBjb25zdCB1OA0KPiBtdGtfc21pX2xhcmJfbXQ4MTg5X29zdGRbXVtTTUlfTEFSQl9Q
T1JUX05SX01BWF0gPSB7DQo+IMKgCVswXSA9IHsweDgsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAs
IDB4MjAsIDB4MTAsfSwNCj4gwqAJWzFdID0gezB4OCwgMHgyMCwgMHgyMCwgMHgyMCwgMHgyMCwg
MHgyMCwgMHgxMCx9LA0KPiDCoAlbMl0gPSB7MHg3LCAweDcsIDB4NCwgMHg0LCAweDEsIDB4MSwg
MHgyLCAweDIsIDB4NywgMHg3LH0sDQo+IC0JWzRdID0gezB4MmYsIDB4MWUsIDB4OSwgMHgxLCAw
eDEsIDB4MSwgMHgxLCAweDIsIDB4MiwgMHg1LA0KPiAweDEsIDB4MTcsfSwNCj4gKwlbM10gPSB7
MHgyZiwgMHgxZSwgMHg5LCAweDEsIDB4MSwgMHgxLCAweDEsIDB4MiwgMHgyLCAweDUsDQo+IDB4
MSwgMHgxNyx9LA0KDQpUaGlzIGlzIGFjdHVhbGx5IGxhcmI0LCBKdXN0IHRvIHJlZHVjZSB0aGlz
IGFycmF5IHNpemUsIHdlIHNldCB0aGUgaWQNCnRvIDMgaW4gdGhlIGJpbmRpbmcuIEl0J3MgZWFz
eSB0byBvdmVybG9vayB0aGlzLiBQZXJzb25hbGx5IEkgd291bGQNCmxpa2UgdG8gZGVmaW5lIHRo
aXMgZXhwbGljaXRseS4gVGFrZSBhIGV4YW1wbGU6DQoNCi0tLSBhL2RyaXZlcnMvbWVtb3J5L210
ay1zbWkuYw0KKysrIGIvZHJpdmVycy9tZW1vcnkvbXRrLXNtaS5jDQpAQCAtNDA1LDcgKzQwNSw4
IEBAIHN0YXRpYyBjb25zdCB1OA0KbXRrX3NtaV9sYXJiX210ODE4OV9vc3RkW11bU01JX0xBUkJf
UE9SVF9OUl9NQVhdID0gew0KLSAgICAgICBbNF0gPSB7MHgyZiwgMHgxZSwgMHg5LCAweDEsIDB4
MSwgMHgxLCAweDEsIDB4MiwgMHgyLCAweDUsIDB4MSwNCjB4MTcsfSwNCisgICAgICAgW01UODE4
OV9TTUlfTDRfSURdID0gezB4MmYsIDB4MWUsIDB4OSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDIs
DQoweDIsIDB4NSwgMHgxLCAweDE3LH0sDQoNCi0tLSBhL2luY2x1ZGUvZHQtYmluZGluZ3MvbWVt
b3J5L21lZGlhdGVrLG10ODE4OS1tZW1vcnktcG9ydC5oDQorKysgYi9pbmNsdWRlL2R0LWJpbmRp
bmdzL21lbW9yeS9tZWRpYXRlayxtdDgxODktbWVtb3J5LXBvcnQuaA0KQEAgLTExLDcgKzExLDcg
QEANCiAjZGVmaW5lIFNNSV9MMl9JRAkJKDIpDQotI2RlZmluZSBTTUlfTDRfSUQJCSgzKQ0KKyNk
ZWZpbmUgTVQ4MTg5X1NNSV9MNF9JRAkJKDMpDQogI2RlZmluZSBTTUlfTDdfSUQJCSg0KQ0KDQo+
ICsJWzRdID0gezB4MjAsIDB4MiwgMHgxLCAweDEsIDB4MSwgMHg0LCAweDIsIDB4MSwgMHgxLCAw
eDIsDQo+IDB4MywgMHgyLA0KPiDCoAnCoMKgwqDCoMKgwqAgMHhhLCAweGYsIDB4NCwgMHg2LCAw
eDUsIDB4MSx9LA0KPiAtCVs5XSA9IHsweDYsIDB4MywgMHhjLCAweDYsIDB4MSwgMHg0LCAweDMs
IDB4MSwgMHgyLCAweDQsDQo+IDB4NSwgMHgyLA0KPiArCVs1XSA9IHsweDYsIDB4MywgMHhjLCAw
eDYsIDB4MSwgMHg0LCAweDMsIDB4MSwgMHgyLCAweDQsDQo+IDB4NSwgMHgyLA0KPiDCoAnCoMKg
wqDCoMKgwqAgMHg0LCAweDIsIDB4MywgMHhiLCAweDEsIDB4NCwgMHgxLCAweDEsIDB4MSwgMHgx
LA0KPiAweDEsIDB4MSwNCj4gwqAJwqDCoMKgwqDCoMKgIDB4MSwgMHgxLH0sDQo+IC0JWzExXSA9
IHsweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEsDQo+IDB4
MSwgMHgxLA0KPiArCVs2XSA9IHsweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEsIDB4
MSwgMHgxLCAweDEsDQo+IDB4MSwgMHgxLA0KPiDCoAkJMHgxLCAweDEsIDB4MSwgMHhiLCAweDEs
IDB4NCwgMHg2LCAweDUsIDB4NiwgMHgxLA0KPiAweDUsIDB4MiwNCj4gwqAJCTB4OSwgMHg1LH0s
DQo+IC0JWzEzXSA9IHsweDIsIDB4OCwgMHg4LCAweDgsIDB4NCwgMHg0LCAweDQsIDB4NCwgMHg0
LCAweGUsDQo+IDB4NCwgMHgxLA0KPiArCVs3XSA9IHsweDIsIDB4OCwgMHg4LCAweDgsIDB4NCwg
MHg0LCAweDQsIDB4NCwgMHg0LCAweGUsDQo+IDB4NCwgMHgxLA0KPiDCoAkJMHg2LCAweDYsIDB4
Mix9LA0KPiAtCVsxNF0gPSB7MHgxLCAweDEsIDB4MSwgMHgyMCwgMHhlLCAweDQsIDB4OCwgMHg4
LCAweDYsIDB4NCx9LA0KPiAtCVsxNl0gPSB7MHgxZSwgMHhjLCAweDIsIDB4OCwgMHhlLCAweDIs
IDB4MWUsIDB4MTAsIDB4NCwgMHgyLA0KPiAweDIsIDB4MiwNCj4gKwlbOF0gPSB7MHgxLCAweDEs
IDB4MSwgMHgyMCwgMHhlLCAweDQsIDB4OCwgMHg4LCAweDYsIDB4NCx9LA0KPiArCVs5XSA9IHsw
eDFlLCAweGMsIDB4MiwgMHg4LCAweGUsIDB4MiwgMHgxZSwgMHgxMCwgMHg0LCAweDIsDQo+IDB4
MiwgMHgyLA0KPiDCoAkJMHgyLCAweDIsIDB4NCwgMHgyLCAweDQsfSwNCj4gLQlbMTddID0gezB4
MWUsIDB4YywgMHgyLCAweDgsIDB4ZSwgMHgyLCAweDFlLCAweDEwLCAweDQsIDB4MiwNCj4gMHgy
LCAweDIsDQo+ICsJWzEwXSA9IHsweDFlLCAweGMsIDB4MiwgMHg4LCAweGUsIDB4MiwgMHgxZSwg
MHgxMCwgMHg0LCAweDIsDQo+IDB4MiwgMHgyLA0KPiDCoAkJMHgyLCAweDIsIDB4NCwgMHgyLCAw
eDQsfSwNCj4gLQlbMTldID0gezB4MiwgMHgxLCAweDMsIDB4MSx9LA0KPiAtCVsyMF0gPSB7MHg3
LCAweDcsIDB4MywgMHgzLCAweDEsIDB4MSx9LA0KPiArCVsxMV0gPSB7MHgyLCAweDEsIDB4Mywg
MHgxLH0sDQo+ICsJWzEyXSA9IHsweDcsIDB4NywgMHgzLCAweDMsIDB4MSwgMHgxLH0sDQo+IMKg
fTsNCj4gwqANCj4gwqBzdGF0aWMgY29uc3QgdTggbXRrX3NtaV9sYXJiX210ODE5Ml9vc3RkW11b
U01JX0xBUkJfUE9SVF9OUl9NQVhdID0gew0KPiANCj4gLS0tDQo+IGJhc2UtY29tbWl0OiAyOWJl
YjIxYzIxYWRhNzIwNzY5MmIyZDY5ZmM1OGRjZDE1ZGFiNmU5DQo+IGNoYW5nZS1pZDogMjAyNjEy
MDctODE4OS1zbWktb3N0ZC1pZC1maXgtZGFlNDcwZmM0MDY1DQo+IA0KPiBCZXN0IHJlZ2FyZHMs
DQo+IC0twqAgDQo+IENvbmdjb25nIFlhbyA8Y29uZ2NvbmcueWFvQG1lZGlhdGVrLmNvbT4NCj4g
DQo+IA0KDQo=
