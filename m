Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638524;
	b=aD84R2TN60pZRCQvFS8c3RoVKeKaS7aHeVUBolop7zz6f/klkVdGPv7mcLyroz4Lz3v0
	 z6mk1q5WccykHMj7/XXw86BxGH8f2lgmALgxQpbMX7Hwm9S4jJ5dBi3N3Ouc8eU2RKDRG
	 LZCvxslKYqKfuv7w724Q2NAvQBJQqTGAu+/1smAN+Mz0HHVJEfECqniMef5mVgpx+tGzt
	 eELH8weDgKurmObdlWfprFPxG9jx7owjhFAqWHocgXnW4Zs3IzZfkKGndut4fg5uDlFvF
	 xyFKnv4ql/grnQHkAUOHWHHIXIwAjx8G0fwHE9iptFJR1V1LmMuFVtcNAMpqqCzi1pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638524;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-traffictypediagnostic:
	 x-ms-publictraffictype:client-request-id:request-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=3g+666h9RPFI2Y6BWjBCYpoEzWuNj99vCjTsc1cFwP8=;
	b=iMZMkEND4sijWNgcqdOV+xDUjjg4ujrZV40IlhpSXKyqX2Xs1k9vdF87Lykg39cBWup8
	 I7IAfyiXu4QyvsEAbVuP5TaKUS/CQW0nUtRzh1CoJa73t5G1fQE6zFJM4cQzu7b9Js+uB
	 Uf6Zgz3uVZnufdCRH4IgqzF7r9GapjR2z3Zeum3B0CQEBUnqglTukd2PAzkjBIt9KlxoL
	 z33eHnq8CP2FrztXufGjsuW9tRPGmzBlvRhc/KyGIzEwuzXP4E+3ztYtL3XShXnUICoKi
	 OS25JYh6FeS6S+Vd2uXWcV67sqxFA1KhqiveqRHokBGXwL2PAFiuf6G7NtbZacX5LzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OsKMAAJz;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="E4UOS/au";
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD279606A31D;
	Mon,  7 Dec 2026 10:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD279606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=OsKMAAJz;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=E4UOS/au
X-UUID: 1900dff4f22711f1b9cf3d4034dccee2-20261207
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=3g+666h9RPFI2Y6BWjBCYpoEzWuNj99vCjTsc1cFwP8=;
	b=OsKMAAJzsPpdMtnR/TzNqb5XvSdwK+WFHjXlFsD/brpdku8GBGPNhv7JEH3fxf2aAAtg8sIsxuxZH9R9ROXTRnCqqNKYH0QCo38G3gr2w2vRwtfmpFiInYWkgRix5p3a0BUzYxPQK+VLPZKFM9bjyXf8PR/emYC3j9hIwAWOER4=;
X-CID-CACHE: Type:Local,Time:202612071815+08,HitQuantity:2
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:1a20ecd7-e190-49e7-88db-c94ea1b5b2b0,IP:0,U
	RL:0,TC:0,Content:8,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:8
X-CID-META: VersionHash:d36851b,CLOUDID:66af4885-01ef-4607-8b29-98b79568e930,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:4|15|51|99,EDM:-3|-100,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:
	nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,AR
	C:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1900dff4f22711f1b9cf3d4034dccee2-20261207
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw01.mediatek.com
	(envelope-from <yong.wu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1214231551; Mon, 07 Dec 2026 18:15:16 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 18:15:15 +0800
Received: from SG2PR04CU010.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Mon, 7 Dec 2026 18:15:14 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jBjd6xRCTMPTaF748WNkr1OBAdvW7ufIVDBN/h1Vc8tBQfsEwNCN1tSoEtNkJd8EAJYN/Q35r5P1aoA54pvD5Q5OgDrsq4vtITfpKV+1zug2YrsxIl/AGcUkn70OJUrthbS8Wp+RXzufQXVkjct4o2r9k9gVR7uE3WMxqC508HiRCXIVqqI1I1am4RPQht9sm7B85mwKMoIIv+O40yzjnknOLfGtFe7psxXGnghxrsakQ9yQEJHkXS890nbtA3mxpxNvlCQjrs1ZPrkoUDVyMJAkV/zthsjLwT0ae2a82fr9khesVEnqfiD1gqcgYHoHJG1lJoCVXBs8uxJKRDEtrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3g+666h9RPFI2Y6BWjBCYpoEzWuNj99vCjTsc1cFwP8=;
 b=ZI7puSzgO343Nsa0wZ99y82qzJfsYc6UfR1jq/h1KjQGtMr2NtjmFyMleAGtWRCZhZ1PNxCism+SyFWTcFykN9Xpx/o455WVW6hccqC1Rm8bnJCDSFyC3TUeXXICV9RhmbrVdcdbKwuXQwh/EJRp6j4u74rEWLUxmJFDPMfcOf3PQM5MtxHfcdO3UUuP26neRNFUkNzuKrr6Px3U3HJ3fkeRtQMAJcHFlOErC+3RxJ8Wo8LFSdQzWsOg6SlcEJqgsH3D/dJ5MN+0kVFyPJtlqpxKGTw9WvMa1ccuGSfCM/oMu+hUtoEzjeNuGhcOXMGu/auOh6QhVuUNzXtxb7n0Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3g+666h9RPFI2Y6BWjBCYpoEzWuNj99vCjTsc1cFwP8=;
 b=E4UOS/auCx004s3otzxllQtPq2h1DZN/JOU5iaenPIc9jwIB4i3+CWcJDQuYTohA0dy0gsSH4vLqgE/j1/AkaFa3xPBRPfyZ5VtzP17M3f8Jg8HCVdfsJcCtlN0hBqkf8Dq+QDCMQjLwDXisggY5LKgazLgFxEHA5UaDSFhV3Mo=
Received: from TYSPR03MB9067.apcprd03.prod.outlook.com (2603:1096:405:bf::14)
 by TYNPR03MB10378.apcprd03.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 10:15:12 +0000
Received: from TYSPR03MB9067.apcprd03.prod.outlook.com
 ([fe80::e898:c669:3d82:ed4f]) by TYSPR03MB9067.apcprd03.prod.outlook.com
 ([fe80::e898:c669:3d82:ed4f%5]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 10:15:11 +0000
From: =?utf-8?B?WW9uZyBXdSAo5ZC05YuHKQ==?= <Yong.Wu@mediatek.com>
To: "robh@kernel.org" <robh@kernel.org>, "rva333@protonmail.com"
	<rva333@protonmail.com>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "krzk@kernel.org"
	<krzk@kernel.org>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/3] memory: mtk-smi: mt6797 support
Thread-Topic: [PATCH 0/3] memory: mtk-smi: mt6797 support
Thread-Index: AQHdgoj9r4Y1qI2V+k+s7dPlg/iS6rdRYpqA
Date: Mon, 7 Dec 2026 10:15:11 +0000
Message-ID: <c184c48a805f165e03ce087f133e3bf8726e77b2.camel@mediatek.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: TYSPR03MB9067:EE_|TYNPR03MB10378:EE_
x-ms-publictraffictype: Email
client-request-id: d6ddbd73-5858-4d30-ac74-b48034219d38
request-id: c7d0ce10-1a72-4adf-fa7c-08df544afa62
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
x-microsoft-antispam-message-info: muKleU6/I4sfKKYRPWRqITnmETIs5Zw/M3fzLoDVIDgOYAfFbWmags7JUeViftWDnjJxMHDBGP0YQWqrU6WgpBwQ6caAC/zGHWlSBLysy0ClcwKvHP6ZsJwYCtAbgJplzBbYAjstWMLsw0Z3cHM98pRJAiwLjcLLpx0Qo5SPL6cbk0INRXWYVweoOs/n8H0NfdsUgp54m/qx3xRpwFwOTlpRtkrZrdhZb9+5BUrB8M9PXk0WeeWg9ba5H+JVZBFWP0hq43PRLDY6gEPL2RA4MNmJJTxhiF15IsZmxt5WRFW8Grtr0p9QmQm8jgV7xlXLzIixldSZPJH+kqFjTrRWXK03JI1pH665F4m98Sf8WBRiyb05aj0O7q4P9Ysg4lJ3MTwZA37tpD6KPqzFDjYyZBD7c6v9ubETjysgRjUUda4Fts3etwqLBTdnmSridHvKb8fe9YE/WseFejyGJfiQxHQEEyGkIB41T3XtMz1ayOaDfuBUFD5qP4KHSF7rJ8EZ+TYD17QjPkLBka18ZesVXU7LlnaS5z1Aax03ujIlV7paWodAOw4eMS7dupbPmNK0TkINHKu6SDuT7hueBf0I2ddjlzWyzo3hgg/lFhzxl6dN8ogCA+yFewbdZcag58LTfaTsXXBRBTDp15F6BpPV7QePf9YfvyYe8FzF5b3mVww=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MlBIS0Q2V2E2VTVkY0pHdFdtNnllR2pOZVZqRk1NRXY4dW5zdjJyUWFyN0JZ?=
 =?utf-8?B?WGhaRFBoc3dLd05RQ0tIR3dIUCtoRStHakVQUVdxaHlyTG9pWkdWYW9JWDl0?=
 =?utf-8?B?WEIrd0loZGlsSVliaEN0czJEQjdFdUFmbktTVHFVWGpWVHd1SzZScTFaZkdP?=
 =?utf-8?B?TnVHUDdhVmpwbUYzK2x1ZllmOTREQ2hFWHo3Y3JrTWhKVHRpNXo4YTdZUXIx?=
 =?utf-8?B?SElIQ1RHZTk3L3pubXk1cUlYZXV0Rk1uRlpNSVhsWWh6d09TUE5mTUNaa25z?=
 =?utf-8?B?REpicE41VElYMkpiRkRJc2RNWXp4aTNBMEJ6UkU2cVdUbUdWRkN4Mis4dkN3?=
 =?utf-8?B?ZnJkVDA0WmdmZEdHTThmaXVrWTI0dTR1RHBFSHBUMlpxOE9hMmpnZU45aFhC?=
 =?utf-8?B?MzVmcFp3Vjc5NDVISlZPeFNIRXJsdjREYkV4Q2s0WkhxbmxBZEdFLzFEVksx?=
 =?utf-8?B?SHNiMG5HMjhvM3YzMDhsWXR3dEhmUmVPSkNqaE1aYXRyQ0c3V2VITzI0eXJn?=
 =?utf-8?B?aEFwdW1WTGU0eFp6OVdyMWE0MGwvZzkwbU0zYVFjbXRub05KbEJmbW1VdUdL?=
 =?utf-8?B?aXB4WTIvQkIvbk5CWkcreTcxOUxMNno2Y1orV1UzVlo2b1dsQ0lVUXNsS0x4?=
 =?utf-8?B?UjRDcEZDbnBidTEzL1ZNMmkxNXhhQzVjSWFRNG1HejU0cEdhOVRmbmZ0TS91?=
 =?utf-8?B?Z2VuMTFTd1plL1crUmlnQ1E2T1htaW9LVi83dEtyQlJuZy9vLy9QbGJQUEgy?=
 =?utf-8?B?cHo1WXZzSVpQRWp5R04ybWRzTmJaNlBDS0NyUHpwQStIR0FkcXY5T3ZFMktv?=
 =?utf-8?B?S01mYlVMUGM2WmxkNSsva1FVL1RvcmcwbE5ycDJaQ1p0NnFXWTVVSXNLS3BQ?=
 =?utf-8?B?ZWk5QXhwRXhpYVZtUkRQTEFtZ21pd0UxM0wrTCtFRjVyOFRTOGFYc2pSOExJ?=
 =?utf-8?B?OWE1VUJpSkNYRVVIUlMxbmJObkw1Y2k5NmMzSjMrSyt1bmpHVVI2V0pyODcv?=
 =?utf-8?B?alZEbUlzcDF1RW9BalQvT2srTTdQNXIyTFRzUkZVK2ZzdU1ST25MUkJQd2tC?=
 =?utf-8?B?OFFmOGVrUzBZZ2IrQWtOaEtDQkVqc2taOWdqR05PSlA4TU1zdEtydWlJdjB5?=
 =?utf-8?B?YTJxRHQvQ3NSTGMwdVk3aEZBS3hKcWttTUt3b2tXZG15Ni9uaXM2eVpUajRF?=
 =?utf-8?B?eDBXMWhiTGQzM296UjdUK1VFYjdiUkRnSHp1RGF1b0NGVDNDNmlOVVY5V0o5?=
 =?utf-8?B?b0lXcnZvamF3UEVNdUM1dVh0dE5Td2JYUU1DRTJXS1ZGQ1RVekVuZ2t2dU5k?=
 =?utf-8?B?VGJzWkpoVVV6RHZzZGNTWWtwaXV4czZrM2U0NlNzZXRiTzdBNVp4eDc2QUhl?=
 =?utf-8?B?OGY3bEFsUnllMnFScStVQjhqdTFRYmdhaGs5ZS9lQnpudEp6TWRWbXUybW1J?=
 =?utf-8?B?TjVoVGdBaWh0b285T2NIWnJha2NLa3czYnBEQUZhSEtpc1pPZy8wdHcrVU1l?=
 =?utf-8?B?SkdlNEpyOENwdHFNYlVrRmxmRU9DNnY2RWNRSmxISUVLUUMyLzF1RSsxRW11?=
 =?utf-8?B?NFVtdFBURjhjdVJWTTlMVzVUTVZtcWtEd29CcWlwRlo5QjZUTElPdzNwTzZC?=
 =?utf-8?B?bzUyWGM0cHpFMWdwUnhTSm9aQzVOMUdhemdWYklWUmRaRVpYV1o4MXY5aDdm?=
 =?utf-8?B?eUZLaXVwWXYzekdia2JUR1hlbDQ5OTlnLzFWRHo5TmpsVThvV08rVngvdXpl?=
 =?utf-8?B?eTlYWVhLb1BWWkU3OUN0ZXM1WmlucCtSdnduQnBXWFh0dmM4eUtDOEwvMURy?=
 =?utf-8?B?WFhTMFdFb2pvdmJHQ3AzQ3B2b1lJK3lCekVRYjlQbitLWDNkdHBXODEwRkhL?=
 =?utf-8?B?VjBzZXdMTlQ5M2p6M1M0SU1mQ2FXL0FtMndsQkczelFuLzRUNVU1clBnL2Vh?=
 =?utf-8?B?QnpkSHowVzlOQ2FoalRQa2JVRnRlSFVrZ3dnd2VXS3FsUlo1Ty9KdzBiRHRE?=
 =?utf-8?B?bTZnOGZ6YnU5OW5RRHhYajAvSFlaUENBS0NreU82UXNXQVQ3QlRwcTYyREZI?=
 =?utf-8?B?UXp3Qzh6SGh5TnpsWURMWHRoaWhydk9hcGlDRXRwM1FaMlFiQjNBT2pnTmFj?=
 =?utf-8?B?dWV0T0N0dE8rRXE1UFpZSWExZnlRcmVZZDNsZkp1NG1ndC8ycm9hTWpvdFdS?=
 =?utf-8?B?eG9YTXJxOG94MVprd1NPdDNNL090bFRuOVFNdytwZjl2RVE5Y2V2OVZjazhS?=
 =?utf-8?B?bHp5NS9qRU1mR0tzdkFNYVg1V3c0Tm95aHBTMm1TZ0w5bDRHQ2xETnF5bVZv?=
 =?utf-8?B?aEZ5QXpZSUtWZnA5NjNtWjJWbGpJTDVVRzV6eTZDaC9MOXBBYVc3UT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <71E1396CE877404EA19016C11DD1E918@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: grallyNnzrLkGvwF3yyzwAMbUb5tK7Nsmbz70HBzfBvkKlZ6KJ5KZ+Hf8DYLs/YPEtUO/Z9RZKZ0Do25nWQO9zO+Zwc6laGW70jERK8JlAR8/VeOJ8OgpTZv1/rMgAptHhUyzHoPmVhPAxjNNckissvun/uBluhKrl3t4ZwbLAhlp6cP7Q6Gq9LfbnYeAIWuP98SHthdlWX2PLKP3j53CyLeenEtyGIgSTo6B2pArw8Wzrp6omM4pWW3zktwCC3NMP/A6Nx/lHnNKwuRlkofzKu8X8m03ZAuYbP1J7YLvyJkQ4zNx+Jx0EupZyCx2ZLfVlT/qQuNOONXVGXGSpgXqQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYSPR03MB9067.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c7d0ce10-1a72-4adf-fa7c-08df544afa62
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:15:11.4438
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: yeRShIwN1S0R4N+dcRLfFB2S8bKoJznWS/7cQcru4cW+acPwFbqnC8PtMO+1Z1v97x1g6R8LvOcvuU83Gy2IVA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYNPR03MB10378
X-MTK: N

T24g5LiJLCAyMDI2LTEyLTAyIGF0IDIwOjExICswMjAwLCBSb21hbiBWaXZjaGFyIHZpYSBCNCBS
ZWxheSB3cm90ZToNCj4gVGhpcyBzZXJpZXMgYWRkcyBtdDY3OTcgU01JIGNvbW1vbiBhbmQgU01J
IExBUkIgc3VwcG9ydC4gU01JIGNvbW1vbg0KPiByZXF1aXJlcyBib3RoIGR0LWJpbmRpbmdzIGFu
ZCBkcml2ZXIgY2hhbmdlcywgd2hpbGUgU01JIExBUkIgb25seQ0KPiBuZWVkcw0KPiBhIGR0LWJp
bmRpbmdzIHVwZGF0ZSBhcyBpdCBmYWxscyBiYWNrIHRvIG10ODE2Ny4NCj4gDQo+IFRoZSBzdXBw
b3J0IHdhcyB0ZXN0ZWQgb24gWGlhb21pIFJlZG1pIE5vdGUgNCAoTVRLKSB3aXRoIG91dC1vZi10
cmVlDQo+IERSTSBzdXBwb3J0Lg0KPiANCj4gQmFzZWQgb24gS3J6eXN6dG9mJ3MgZm9yLW5leHQg
dHJlZS4NCj4gDQo+IFNpZ25lZC1vZmYtYnk6IFJvbWFuIFZpdmNoYXIgPHJ2YTMzM0Bwcm90b25t
YWlsLmNvbT4NCj4gLS0tDQo+IFJvbWFuIFZpdmNoYXIgKDMpOg0KPiDCoMKgwqDCoMKgIGR0LWJp
bmRpbmdzOiBtZW1vcnktY29udHJvbGxlcnM6IG1lZGlhdGVrLHNtaS1sYXJiOiBhZGQgbXQ2Nzk3
DQo+IMKgwqDCoMKgwqAgZHQtYmluZGluZ3M6IG1lbW9yeS1jb250cm9sbGVyczogbWVkaWF0ZWss
c21pLWNvbW1vbjogYWRkDQo+IG10Njc5Nw0KPiDCoMKgwqDCoMKgIG1lbW9yeTogbXRrLXNtaTog
YWRkIG10Njc5NyBTTUkgY29tbW9uIHN1cHBvcnQNCj4gDQo+IMKgLi4uL2JpbmRpbmdzL21lbW9y
eS1jb250cm9sbGVycy9tZWRpYXRlayxzbWktY29tbW9uLnlhbWwgfMKgIDUgKysrKy0NCj4gwqAu
Li4vYmluZGluZ3MvbWVtb3J5LWNvbnRyb2xsZXJzL21lZGlhdGVrLHNtaS1sYXJiLnlhbWzCoMKg
IHzCoCA0ICsrKysNCj4gwqBkcml2ZXJzL21lbW9yeS9tdGstc21pLmPCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHwgMTYNCj4g
KysrKysrKysrKysrKysrKw0KPiDCoDMgZmlsZXMgY2hhbmdlZCwgMjQgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQ0KDQpGb3IgdGhpcyBzZXJpZXM6DQpSZXZpZXdlZC1ieTogWW9uZyBXdSA8
eW9uZy53dUBtZWRpYXRlay5jb20+DQoNCg0K
