Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798527819;
	b=kRwmnL0IUuE3D3sgZ0CLSz94+VT46qNLyT14BI+iExp5cs5rg0pg9V8p/lIeymnwc9+5
	 Ark0dvGyscHcvb+rNAiSGqFKhf7QgSPzau7G7AcaYxhhcwCdN6pXBZDO7k1LP2EjeWXMK
	 h68TKGBE88hurKLh6uIf1p9VimjnVut6UWaGmF0lcoIVNRoFh1t3ScO/VMAy5iPP28sns
	 fbCh/aBS1xCTOq1j5kN7LXqEq5sCMIiXkzKo8k3wf+/BtisRNQAB7G86E4v19E+Mwxyy2
	 Katkl4RuFgn+ir45lN+Z7dXSzAfSOarqTtIgx640nsD+5nZLK1A11v9Ua6uSJqzlPKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527819;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=pf/xM2TguNq/uZ6q5BnBctaWY7xQDQE2DGuLncl9scM=;
	b=Fhsb46UfHnk+h2Rih/MnfaA2t8+flokolsfCH45M62jFUQsendL74TcvSshrdiCJ0EAd
	 V7zXYreOrjjanpMqeZObOZ7YWkz3d4ciGDN7BkfBLnjcAlqr2vCNrSL+wkZhfpqFwdE+y
	 eIYe6NfZgIhYae1BPOtCDnjV4Jgsg2hrStAgL49EdLWSnWKo+2dwwIliYsLlLlCk1gB9f
	 8l3MXO1U/LnFVkWhRqVgliQDQP04B4r7GiFq7RXrFZOyH50JeS574W2ESsc37mYM1p2JG
	 N9Otr3PWNMZCbPZp0DdmaoI+BBH+sLh5mj25L9gtIcUZzjhNtZOhV6HqEqKKaEGkuTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Bwsay0mQ;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G4UTwDQD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9129606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9129606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Bwsay0mQ;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G4UTwDQD
X-UUID: f4bac048035511f2b9cf3d4034dccee2-20261229
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=pf/xM2TguNq/uZ6q5BnBctaWY7xQDQE2DGuLncl9scM=;
	b=Bwsay0mQZulyVBeFvbWXQcqy38fzfPDqH0+dnhuBf9gUl0BwJe/sd2+3GvQ2FlKjSpie+rCWRNW/9Deg7cn6c6622cfaIc31X5FIG145aIe6DbyyI+QVRtu2GBGhmhDb9cOKpRN0TIsc9Uocqa/veH9UPIB3SjrXaEEXyt2EHeA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:be3ba165-5f7d-4171-8479-a1da27939acb,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:118adaae-948d-4265-9e20-dd2e93f645b7,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|836|865|888|898,TC:-5,Co
	ntent:0|15|52|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: f4bac048035511f2b9cf3d4034dccee2-20261229
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw01.mediatek.com
	(envelope-from <congcong.yao@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 340961924; Tue, 29 Dec 2026 15:03:31 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 29 Dec 2026 15:03:30 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 29 Dec 2026 15:03:30 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxqZyeFRCrIkhnrVzBqCP0eTo5kJoFEZ/fE0w3fbratF8x3k5oS9SwlhYH9DUZLS3uAPZW8u/GeO5bnGdZ8lCDWwElhp9oqxDLljjq6Nxq1pb9HlyIIHn4FxQY5cKt0c1aJNUWZ+3DIkOSwXCOsY+fdUAJuho9jLqivtca/lp1ayIVPNEmZz3bdimr/R860TorbqKb7u4FK5rP8bsM/5GYPYiTAQaAiqodpdtw29z6hp8kFzihstatlphBWeU1zdUmQecAXoc9dHPnXG8ID/ocLt2TTq785iTtfXu4XiR+ZfduREj99NBPdTBCbkij28z8StI+/JM+EzP/ZKlWGobw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pf/xM2TguNq/uZ6q5BnBctaWY7xQDQE2DGuLncl9scM=;
 b=wAUZj79/yymHA8pSGUgIsY9Jk8nGBJNjKN5BHmMaI1gOj4MNp2mXdHpCZiY+ttbhrM7tqTLG40cBBT/Ot530yLaHDZRdmc5Sfxdus32WLZ9E7MfTDHCZUovn0/Z+nR1HwP+lw5F001L+TBi09ZKPGWN+Fk3iVkBNT7H78dVuDyps1ckHbn7zUkr/Os93XFai6NYjM4gcNE62Nossn7iccUuorubO5T3k3QDf+/3+5RvZ8gqS+QswTA594TLrci8jYEwJ2R/XQJ8Ni6CyYWIn+b7CjQwt1j7zeR8QDyfMRsNxiXXNBICFNzBNIGPO2mx2FLJdUptyBaFnJvshZ6v9zQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pf/xM2TguNq/uZ6q5BnBctaWY7xQDQE2DGuLncl9scM=;
 b=G4UTwDQDR7QHTnWKxRLXVdV+ieodseWqvXHygyxyBW64WF4Sg4TZj4wqgbO37is9heiQvLTvJc9VAoVoFEl0C9MInzjh020ezqIsOGjrwo8JtSucTZ9w1LYu6UpP1yMT5EoROfgoSAGbh3+B3Al/gU/ahsqgCkzSLeUH93L2ZO4=
Received: from SEYPR03MB7816.apcprd03.prod.outlook.com (2603:1096:101:166::7)
 by KL1PR03MB7826.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 07:03:27 +0000
Received: from SEYPR03MB7816.apcprd03.prod.outlook.com
 ([fe80::84bd:8c8:6669:c784]) by SEYPR03MB7816.apcprd03.prod.outlook.com
 ([fe80::84bd:8c8:6669:c784%4]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 07:03:27 +0000
From: =?utf-8?B?Q29uZ2NvbmcgWWFvICjlp5rogarogaop?= <Congcong.Yao@mediatek.com>
To: =?utf-8?B?WW9uZyBXdSAo5ZC05YuHKQ==?= <Yong.Wu@mediatek.com>
CC: "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "matthias.bgg@gmail.com"
	<matthias.bgg@gmail.com>, "krzk@kernel.org" <krzk@kernel.org>
Subject: Re: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Topic: [PATCH] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Index: AQHdl2KzBXv1vyhoD0CQj+86c1f2SQ==
Date: Tue, 29 Dec 2026 07:03:27 +0000
Message-ID: cc87f87ccc5d87c49bb57edb6a470d6b726c6d68.camel@mediatek.com
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SEYPR03MB7816:EE_|KL1PR03MB7826:EE_
x-ms-publictraffictype: Email
client-request-id: 08d45606-ea10-403a-98e2-3b0b3aa12fd0
request-id: 9fbd2cdc-6a36-4377-e259-08df6579d677
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|376014|261223233116899003|18002099003|10067099003|261021123027099003|261021135927099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: r7JxyBBcfGGe+6smXupEAyNf3/D5FZ6XBzsTW0T6gghrO3ROZVxZtoHWMWu+ZjANBrS/9kqC/30Mgm3hjDoNmwliCv7yw8zamLn+CD3HtHEjBmOsEvskU2BDi9I6COUX043kaGvFIsy/pgDs2SZ/RxT7rfrMn7H4SZ7EI/GMIUGSbkbnMG+xtIF5WK0koHFQ+JDy8lUYibk3duqmtiZ61Jw3WrDhjKpyes/u/i2XsfHBpJHmRcbX7ISNYG264G9G/wCAgZW4O0E7knLv8nf4cfUoTs1yEh/m3QzZUcLEQV9DUgCAklg/t8lKWc790O9ueVj/BZo8OdPlmqFAFXA4i2xjTk5FGQYkvPnkT9PdZzrHMsM1GaLdoW/96IR8X6wOuugpGysjlr2BaoYL7zEjHdCpI2VTvvryZuPvlYB8aelo18c+FD+QvfHCPwBn2hkrcidTE8Xp4sG6EnYwkExBFGNI45xWKuVPGdybLBhBHsD5GAY95B6y2EQPJENMcsTVbzuMl6XTdfuTVlRDRIEsBlMjogYl/KLvONmPD2pN2EWLo+UzHvMrcvC2JaYGDFxbrjZvV8HJh2PQhFTn0B8GcClnkPN7u0fWmPUqdOitI7cvrS5/MnPKluB9pNjKaDHNF++yo0PUDOWG/mv9/V0Q+NdQYmKhs9v+r+OQJJ8boDU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(10067099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MXk0c3RaNEhWRHNmaFNYQ0NmQ1o4RDhjd3ZDK2kySkZnRU5QaDhWcElBTFI3?=
 =?utf-8?B?WUNoZkloeGo0R2FlUjV1TWNCcFBibnpvSUVlbkNkNXI5YTkydVI5V0xBNm9U?=
 =?utf-8?B?RjVreDhBQTJmZ3NEMElRSUNUVnhscGJuNFZVcTVpNHhEMlIyN3VORVRqTGVD?=
 =?utf-8?B?SE90Ni9Ka3g4NWZpSnBES1N6blBhQkdYUGdFeE5zVVljVFkvK05EWUFRRW02?=
 =?utf-8?B?eDIxTGt3ekxNY0hSMmd1K0xMa3UwMWpKR1BtcGp6U2srRndacVNZRVFVSFJ5?=
 =?utf-8?B?Ui8vZXM1M3RrbU9uZ2FlWktwZUVDUGJXQ3ZndS9MYUw1dllGR0QvdUk4UnVO?=
 =?utf-8?B?VVpTaUtjenBnSEZpdTFkMVd4Wkd2Skd0NDluS1ZiU1NnSmtFZzRyem8raEZQ?=
 =?utf-8?B?L3VxdmJlWk82YjYrcXpRRnVzTWxveFZUVm1scWQzSi9CdFJqVjl3MVJDMmlB?=
 =?utf-8?B?aXFSdVNvSTEyazlUNUlKMHd0dkMvNGJiZDJ5YUFvQU84WTNxQ3BtdDNFT2o3?=
 =?utf-8?B?WUwvQSs2eGpsYSt3dzhtZ2RnbzR4V2hJWmkwenNIY1lycXByZ21ZdDNmcnM0?=
 =?utf-8?B?S2hLVGJob1dvSCtYa0FyZWxlMlp4cll0MzdValNBdTJjTkYzUTIzSXVHazUw?=
 =?utf-8?B?RkVXdEtQU2ZzM3pMQUdQRmxqcGR2VkhSaWt0Q1QwNDRabnkvOG96UWRzVFRH?=
 =?utf-8?B?OXhYUVFTbk4vZVNYWDdKT1NCVHhBb3htL1I1TUtQZENWNDUvUTlqY0ZhVHp0?=
 =?utf-8?B?WGh5MXZIa3lvY2M4NHpQNHFvdkg5dDNkcXZQU0czb3FKWmU1dWh2ZHZBVUx3?=
 =?utf-8?B?a0FNenBBWjhkaTY1N09zZUdpWWI2cVpicHJ3Vmd6c3BCQ0E2YStyMlo4R0Qx?=
 =?utf-8?B?ZURXTGZ6MmNiVlZOMm42am5Md3ZhbzVkZjhzMmpxZi84TkZLYkFiMVhZdTNL?=
 =?utf-8?B?N3ovV0Fma2h6ekhuZW9TWWgva3lLUlRnTHJ6Rm9BOWphVDJMNkozZTQ1Smtw?=
 =?utf-8?B?Um5yYnlYRE5OTkV6S3BmSmJiNzFrV0JZYStKTTVwN0JzdlFvM25VNDNCYStQ?=
 =?utf-8?B?b0lDeG1zOUxtRE9lL1ZEemZ3WU9Gd29wc1UrWkY3YkxzY3FveDcyU2o4Z2lT?=
 =?utf-8?B?aTVKV1lpbzI3VWQ5MUFrMHl3Y1VoNHF0STR5Njd2OG5QdU5IVnZPakZrMzhZ?=
 =?utf-8?B?K0ZzdVY5ZExHeDZKdDZsU2FqUHlLQXBJb3lBVnVoVTNhSjNoMFRhUTFnWnlI?=
 =?utf-8?B?NkQwdzhSSmNJaDRYNnh5bmFuTWVyOVZaMStPT0JWSWo5eC9JKzVTT1dDSkd2?=
 =?utf-8?B?dWZ2R2J5L0l4dzR4WmQySTdnWDV6NThJbTg0WU93RlA3Qy9BSnhMZkJNNEtV?=
 =?utf-8?B?YkRBYVVOWlE5R2wxVlVLUitBRGgyVklPQ2xGcXhCLzI5WVVDbUpPeDF5YUFF?=
 =?utf-8?B?L0hESVNEVElJR1lLSiswZG5OdE5PY2lNSGxlcVJETDU2MWdlM0E2alBFL3Vh?=
 =?utf-8?B?TEEwYXZZTDdzT2tiaWoxR3hxVkZrQWdzMTNvNzd0U2dMdEtJNFJ1YkRtYlZq?=
 =?utf-8?B?UE41ZmJmaEwxWkNQa0NLcml2RFUycmxRN2NxQ3ZodEo4a1lyeVVkZmhqbjFx?=
 =?utf-8?B?ZlhEWnV1SFpValZWOHRTTG5qV2dkWGhDeDBLazJsVmFoV045S1MzTHhISTdr?=
 =?utf-8?B?a21KSnJ0UW1WUjV5cUZUK3VtVnE2NVRyR1YveXplcjlWWDZ4T2U2bmF5bEVP?=
 =?utf-8?B?WEZheDZGdFpBQmRxNitCSklTSEMyVC8rOW5GZHREUHBsUHh5N2NJakNTVXdu?=
 =?utf-8?B?bGF2SFZqajcrWjFhRkd0anpJTTBqVHhYc3lab1E3dU14UTBSanZNZkVZVDQ0?=
 =?utf-8?B?QkpNR3dMVGpWOGpqTHZtZDFGeUE2Z2pwTHcvMFNlQ09nbG5sS1JBRGU1MVQ3?=
 =?utf-8?B?TURBU3F0dTRUL3AvbmVVTkJqcmtxczVqWkxWMlZGWmpyNnc0OGJHckNtc3dC?=
 =?utf-8?B?dGRFb0d1WGVsNTByUmFGN0JNaytYUXNDNit2M2dlc1oycnhuK1phSmdZd05k?=
 =?utf-8?B?T2FaTFZqZXFCS3hkVjNPRkdTZnYwTkJWMi9Hci9ZN1F5VHVLcHVTUG9hbHBI?=
 =?utf-8?B?YzV1SHVkVW1mNFAycCtHbWFnZ1hJcEllYUJLZlhWUjF1K05kVWIvaGxycmVI?=
 =?utf-8?B?ZmVaNjlieVBRSkRlZVVUSTZiMzRKT0Zmbmh0SUxtNERSaVArblJWQzVjUDVU?=
 =?utf-8?B?d2l3Z0hNRllFdjJXNzRxemd3YklRT3B4d3piRzRWVHlwTVhMVkVtTmlrU0VL?=
 =?utf-8?B?MFJrY3BOa3cwbjFXQnpzdXdTcnpwVFRaUkNieEdiVGY1dmpCd0FHUT09?=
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
X-Exchange-RoutingPolicyChecked: lPUHXaDQu185AtNcs+SxRfQ3dbo1IUGl3ENZYKZuqXbEjA/cdznpwjyzS78MhGjJMfgiMrpPi20ETldaTNTuHKWgiGIzE7TCmcO9JBIujMFAecvpvHKwdywZOJF4snGt8ZsOgY9GIQhz/P4w77ympCS57kzLfRFskApLOVE3cGLlf7TGrR628WBfXwUjMnU4hmzdwU6EXFWqnRy7UpmDMUvtaJZxEjYmDnJS3CvY1ilcENvJVqyhBHo1ydrXZD2rvE6fMrS2GXNrjVP+R9hpAgc/0a2/iuoDpI/4CU6qlZIG07Zl0ARLDWtYNN8xxN2H/DHWvQomZupwHpR4JhcY5Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEYPR03MB7816.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fbd2cdc-6a36-4377-e259-08df6579d677
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 07:03:27.2778
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Xi2krauOaLMaH3kxGETHiBQFnz4p9Z7DtbiZv1LyvIkzRTZizwGqXURLecqiAzPRCcvONPDrqhRYNVYaZ1CTAX6Qv3qjitpzc8KL4t05Ds8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KL1PR03MB7826
X-MTK: N

T24g5LiALCAyMDI2LTEyLTE0IGF0IDA3OjI1ICswMDAwLCBZb25nIFd1ICjlkLTli4cpIHdyb3Rl
Ogo+IE9uIOS4iSwgMjAyNi0xMi0wOSBhdCAxOTo0MSArMDgwMCwgQ29uZ2NvbmcgWWFvIHZpYSBC
NCBSZWxheSB3cm90ZToKPiA+IEZyb206IENvbmdjb25nIFlhbyA8Y29uZ2NvbmcueWFvQG1lZGlh
dGVrLmNvbT4KPiA+IAo+ID4gVGhlIE1UODE4OSBtZW1vcnkgcG9ydCBiaW5kaW5nIGFzc2lnbnMg
SURzIDAgdGhyb3VnaCAxMiB0byBpdHMKPiA+IDEzIFNNSSBMQVJCcywgd2hpbGUgdGhlIE9TVEQg
dGFibGUgdXNlcyBwaHlzaWNhbCBMQVJCIG51bWJlcnMuCj4gPiBJbmRleCB0aGUgT1NURCB0YWJs
ZSBieSB0aGUgYmluZGluZyBJRHMgc28gdGhhdCBlYWNoIExBUkIgZ2V0cwo+ID4gaXRzIG93biBz
ZXR0aW5ncy4KPiA+IAo+ID4gU2lnbmVkLW9mZi1ieTogQ29uZ2NvbmcgWWFvIDxjb25nY29uZy55
YW9AbWVkaWF0ZWsuY29tPgo+IAo+IElmIHRoaXMgaXMgYSBidWcgZml4LCB3ZSBzaG91bGQgYWRk
ICJGaXhlczoiIHRhZyBhbmTCoENjOiBzdGFibGUuCgpZZXMsIHRoaXMgaXMgYSBidWcgZml4LgpU
aGUgbmV4dCByZXZpc2lvbiB3aWxsIGluY2x1ZGU6CkZpeGVzOiA3NzFjMDM2ZDcyZWUgKCJtZW1v
cnk6IG10ay1zbWk6IEFkZCBNVDgxODkgc3VwcG9ydCIpCgogTVQ4MTg5IFNNSSBzdXBwb3J0IGZp
cnN0IGFwcGVhcmVkIGluIHY3LjQtcmMxLiBCYXNlZCBvbiB0aGUgcmVsZWFzZQp0YWdzIEkgY2hl
Y2tlZCwgdGhlIGFmZmVjdGVkIGNvZGUgaXMgb25seSBpbiB2Ny40IHJlbGVhc2UgY2FuZGlkYXRl
cywKc28gdGhlcmUgaXMgbm8gc3RhYmxlIHJlbGVhc2UgdG8gYmFja3BvcnQgdGhlIGZpeCB0by4g
SeKAmWxsIG9taXQgdGhlCnN0YWJsZSBDYyBmb3Igbm93LgoKPiAKPiA+IC0tLQo+ID4gVGhlIE1U
ODE4OSBPU1REIHRhYmxlIHVzZXMgcGh5c2ljYWwgTEFSQiBudW1iZXJzIGFzIGluZGljZXMsIHdo
aWxlCj4gPiB0aGUKPiA+IG1lbW9yeSBwb3J0IGJpbmRpbmcgYXNzaWducyBjb250aWd1b3VzIElE
cyAwIHRocm91Z2ggMTIgdG8gdGhlIDEzCj4gPiBTTUkKPiA+IExBUkJzLiBSZWluZGV4IHRoZSB0
YWJsZSBzbyBlYWNoIExBUkIgc2VsZWN0cyBpdHMgaW50ZW5kZWQgT1NURAo+ID4gdmFsdWVzLgo+
ID4gVGhlIHBlci1wb3J0IHZhbHVlcyByZW1haW4gdW5jaGFuZ2VkLgo+ID4gCj4gPiBCYXNlZCBv
biBjb21taXQgMjliZWIyMWMyMWFkICgiQWRkIGxpbnV4LW5leHQgc3BlY2lmaWMgZmlsZXMgZm9y
Cj4gPiAyMDI2MTIwNCIpCj4gPiAKPiA+IENoYW5nZXMgaW4gdjE6Cj4gPiAtIFJlaW5kZXggdGhl
IE1UODE4OSBPU1REIGVudHJpZXMgdG8gbWF0Y2ggdGhlIGJpbmRpbmcncyBMQVJCIElEcy4KPiA+
IC0tLQo+ID4gwqBkcml2ZXJzL21lbW9yeS9tdGstc21pLmMgfCAyMCArKysrKysrKysrLS0tLS0t
LS0tLQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTAgZGVsZXRpb25z
KC0pCj4gPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21lbW9yeS9tdGstc21pLmMgYi9kcml2
ZXJzL21lbW9yeS9tdGstc21pLmMKPiA+IGluZGV4IDVlYzI3N2ZlYTA0Zi4uYjY2MjkyZmUyZjdm
IDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9tZW1vcnkvbXRrLXNtaS5jCj4gPiArKysgYi9kcml2
ZXJzL21lbW9yeS9tdGstc21pLmMKPiA+IEBAIC00MjYsMjQgKzQyNiwyNCBAQCBzdGF0aWMgY29u
c3QgdTgKPiA+IG10a19zbWlfbGFyYl9tdDgxODlfb3N0ZFtdW1NNSV9MQVJCX1BPUlRfTlJfTUFY
XSA9IHsKPiA+IMKgCVswXSA9IHsweDgsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsIDB4
MTAsfSwKPiA+IMKgCVsxXSA9IHsweDgsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsIDB4MjAsIDB4
MTAsfSwKPiA+IMKgCVsyXSA9IHsweDcsIDB4NywgMHg0LCAweDQsIDB4MSwgMHgxLCAweDIsIDB4
MiwgMHg3LCAweDcsfSwKPiA+IC0JWzRdID0gezB4MmYsIDB4MWUsIDB4OSwgMHgxLCAweDEsIDB4
MSwgMHgxLCAweDIsIDB4MiwgMHg1LAo+ID4gMHgxLCAweDE3LH0sCj4gPiArCVszXSA9IHsweDJm
LCAweDFlLCAweDksIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgyLCAweDIsIDB4NSwKPiA+IDB4MSwg
MHgxNyx9LAo+IAo+IFRoaXMgaXMgYWN0dWFsbHkgbGFyYjQsIEp1c3QgdG8gcmVkdWNlIHRoaXMg
YXJyYXkgc2l6ZSwgd2Ugc2V0IHRoZSBpZAo+IHRvIDMgaW4gdGhlIGJpbmRpbmcuIEl0J3MgZWFz
eSB0byBvdmVybG9vayB0aGlzLiBQZXJzb25hbGx5IEkgd291bGQKPiBsaWtlIHRvIGRlZmluZSB0
aGlzIGV4cGxpY2l0bHkuIFRha2UgYSBleGFtcGxlOgo+IAo+IC0tLSBhL2RyaXZlcnMvbWVtb3J5
L210ay1zbWkuYwo+ICsrKyBiL2RyaXZlcnMvbWVtb3J5L210ay1zbWkuYwo+IEBAIC00MDUsNyAr
NDA1LDggQEAgc3RhdGljIGNvbnN0IHU4Cj4gbXRrX3NtaV9sYXJiX210ODE4OV9vc3RkW11bU01J
X0xBUkJfUE9SVF9OUl9NQVhdID0gewo+IC3CoMKgwqDCoMKgwqAgWzRdID0gezB4MmYsIDB4MWUs
IDB4OSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDIsIDB4MiwgMHg1LAo+IDB4MSwKPiAweDE3LH0s
Cj4gK8KgwqDCoMKgwqDCoCBbTVQ4MTg5X1NNSV9MNF9JRF0gPSB7MHgyZiwgMHgxZSwgMHg5LCAw
eDEsIDB4MSwgMHgxLCAweDEsCj4gMHgyLAo+IDB4MiwgMHg1LCAweDEsIDB4MTcsfSwKPiAKPiAt
LS0gYS9pbmNsdWRlL2R0LWJpbmRpbmdzL21lbW9yeS9tZWRpYXRlayxtdDgxODktbWVtb3J5LXBv
cnQuaAo+ICsrKyBiL2luY2x1ZGUvZHQtYmluZGluZ3MvbWVtb3J5L21lZGlhdGVrLG10ODE4OS1t
ZW1vcnktcG9ydC5oCj4gQEAgLTExLDcgKzExLDcgQEAKPiDCoCNkZWZpbmUgU01JX0wyX0lECQko
MikKPiAtI2RlZmluZSBTTUlfTDRfSUQJCSgzKQo+ICsjZGVmaW5lIE1UODE4OV9TTUlfTDRfSUQJ
CSgzKQo+IMKgI2RlZmluZSBTTUlfTDdfSUQJCSg0KQoKT0ssIEkgd2lsbCB1c2UgcHJlZGVmaW5l
ZCBtYWNyb3MgZm9yIElEIGluZGV4aW5nLgoKPiAKPiA+ICsJWzRdID0gezB4MjAsIDB4MiwgMHgx
LCAweDEsIDB4MSwgMHg0LCAweDIsIDB4MSwgMHgxLCAweDIsCj4gPiAweDMsIDB4MiwKPiA+IMKg
CcKgwqDCoMKgwqDCoCAweGEsIDB4ZiwgMHg0LCAweDYsIDB4NSwgMHgxLH0sCj4gPiAtCVs5XSA9
IHsweDYsIDB4MywgMHhjLCAweDYsIDB4MSwgMHg0LCAweDMsIDB4MSwgMHgyLCAweDQsCj4gPiAw
eDUsIDB4MiwKPiA+ICsJWzVdID0gezB4NiwgMHgzLCAweGMsIDB4NiwgMHgxLCAweDQsIDB4Mywg
MHgxLCAweDIsIDB4NCwKPiA+IDB4NSwgMHgyLAo+ID4gwqAJwqDCoMKgwqDCoMKgIDB4NCwgMHgy
LCAweDMsIDB4YiwgMHgxLCAweDQsIDB4MSwgMHgxLCAweDEsIDB4MSwKPiA+IDB4MSwgMHgxLAo+
ID4gwqAJwqDCoMKgwqDCoMKgIDB4MSwgMHgxLH0sCj4gPiAtCVsxMV0gPSB7MHgxLCAweDEsIDB4
MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLAo+ID4gMHgxLCAweDEsCj4gPiAr
CVs2XSA9IHsweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEsIDB4MSwgMHgxLCAweDEs
Cj4gPiAweDEsIDB4MSwKPiA+IMKgCQkweDEsIDB4MSwgMHgxLCAweGIsIDB4MSwgMHg0LCAweDYs
IDB4NSwgMHg2LCAweDEsCj4gPiAweDUsIDB4MiwKPiA+IMKgCQkweDksIDB4NSx9LAo+ID4gLQlb
MTNdID0gezB4MiwgMHg4LCAweDgsIDB4OCwgMHg0LCAweDQsIDB4NCwgMHg0LCAweDQsIDB4ZSwK
PiA+IDB4NCwgMHgxLAo+ID4gKwlbN10gPSB7MHgyLCAweDgsIDB4OCwgMHg4LCAweDQsIDB4NCwg
MHg0LCAweDQsIDB4NCwgMHhlLAo+ID4gMHg0LCAweDEsCj4gPiDCoAkJMHg2LCAweDYsIDB4Mix9
LAo+ID4gLQlbMTRdID0gezB4MSwgMHgxLCAweDEsIDB4MjAsIDB4ZSwgMHg0LCAweDgsIDB4OCwg
MHg2LAo+ID4gMHg0LH0sCj4gPiAtCVsxNl0gPSB7MHgxZSwgMHhjLCAweDIsIDB4OCwgMHhlLCAw
eDIsIDB4MWUsIDB4MTAsIDB4NCwKPiA+IDB4MiwKPiA+IDB4MiwgMHgyLAo+ID4gKwlbOF0gPSB7
MHgxLCAweDEsIDB4MSwgMHgyMCwgMHhlLCAweDQsIDB4OCwgMHg4LCAweDYsCj4gPiAweDQsfSwK
PiA+ICsJWzldID0gezB4MWUsIDB4YywgMHgyLCAweDgsIDB4ZSwgMHgyLCAweDFlLCAweDEwLCAw
eDQsCj4gPiAweDIsCj4gPiAweDIsIDB4MiwKPiA+IMKgCQkweDIsIDB4MiwgMHg0LCAweDIsIDB4
NCx9LAo+ID4gLQlbMTddID0gezB4MWUsIDB4YywgMHgyLCAweDgsIDB4ZSwgMHgyLCAweDFlLCAw
eDEwLCAweDQsCj4gPiAweDIsCj4gPiAweDIsIDB4MiwKPiA+ICsJWzEwXSA9IHsweDFlLCAweGMs
IDB4MiwgMHg4LCAweGUsIDB4MiwgMHgxZSwgMHgxMCwgMHg0LAo+ID4gMHgyLAo+ID4gMHgyLCAw
eDIsCj4gPiDCoAkJMHgyLCAweDIsIDB4NCwgMHgyLCAweDQsfSwKPiA+IC0JWzE5XSA9IHsweDIs
IDB4MSwgMHgzLCAweDEsfSwKPiA+IC0JWzIwXSA9IHsweDcsIDB4NywgMHgzLCAweDMsIDB4MSwg
MHgxLH0sCj4gPiArCVsxMV0gPSB7MHgyLCAweDEsIDB4MywgMHgxLH0sCj4gPiArCVsxMl0gPSB7
MHg3LCAweDcsIDB4MywgMHgzLCAweDEsIDB4MSx9LAo+ID4gwqB9Owo+ID4gwqAKPiA+IMKgc3Rh
dGljIGNvbnN0IHU4IG10a19zbWlfbGFyYl9tdDgxOTJfb3N0ZFtdW1NNSV9MQVJCX1BPUlRfTlJf
TUFYXSA9Cj4gPiB7Cj4gPiAKPiA+IC0tLQo+ID4gYmFzZS1jb21taXQ6IDI5YmViMjFjMjFhZGE3
MjA3NjkyYjJkNjlmYzU4ZGNkMTVkYWI2ZTkKPiA+IGNoYW5nZS1pZDogMjAyNjEyMDctODE4OS1z
bWktb3N0ZC1pZC1maXgtZGFlNDcwZmM0MDY1Cj4gPiAKPiA+IEJlc3QgcmVnYXJkcywKPiA+IC0t
wqAgCj4gPiBDb25nY29uZyBZYW8gPGNvbmdjb25nLnlhb0BtZWRpYXRlay5jb20+Cj4gPiAKPiA+
IAo+IAoK
