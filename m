Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975544;
	b=LFRdAVwfsqEyoCBx7bGVVoCFzUnqbzJBGO4CLG94bn39AI+FYBVr02kqBLRflsKho6GT
	 SGIGyUYDp9mB7dn73JWIDkb7Jicg6SbG/wz0ezE4A8vW/dbeyErlRmR6WMkuGrIJFyqiv
	 U/gVDqs6SLsdUR6F/4DOaAAwkfhdKtaAVm25F7ZAOytjJnjVsvsluaJSwhDBQJEIoQLVS
	 7ffKahbiB5I66uQJNULA2RbNVa6mmoGsHrFnuWuvS3cj5ocq0/b+1ubVi69+Q/ZH2YhiE
	 P75zQBcFuA1etqtx9Ob7MN/h1LkypZFwWBhrhDlSd1Cv4H3w4cbCv9WzJg7CdCAR86A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975544;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 user-agent:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ld-processed:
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
	bh=7nUL2q+97ETOnBAyyHI7H0QlKXKpNsAhHzYcSSgmPUI=;
	b=fF9cjRhYIdYTnqZ+wyu3rfhXReZ9ZOg0BYrWqLVENrMWjkEIH7n8Y3UHZodHCK4/Fx3B
	 IPDyo0iztRguKWEjq1ah7uPk4esNFDc8TiXL5cZnN9oEfQisIs23XGeqBk9/gpeQbMqFz
	 94KO0e6aKMfMHXJFp+7ZSSoZl2BYPrUw3h5LMgD6pR9oYGCwPQVdOvDXPXxXau8n0LjnL
	 0A0+ic687tSDzmzRPN5PiLivstmL5QiYC+EcwF28Vvmr3JzKt1Oxko2HtyJGE9qgyCzO5
	 +1Ozf65EKLDKN6t+JBaRgci+h+RFBmeiR8JI8CYQaY1SbgUZ7uaXgZUBaCuy+YNCKNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Xb71ymx1;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G8e36c8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBADA606A31A;
	Fri, 11 Dec 2026 07:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBADA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Xb71ymx1;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=G8e36c8V
X-UUID: c7d4800ef53711f1b9cf3d4034dccee2-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=7nUL2q+97ETOnBAyyHI7H0QlKXKpNsAhHzYcSSgmPUI=;
	b=Xb71ymx1h2wYpLv/5M8UbRZVBoZOHfZcfa5M9Cqmy3rPEsX5elIZclZzRYbF4GpukD9n47NQn7h6le2lOHi5LJeAvgfMaP6Q6hSGPmqP4XCG0AsnA4WcEOrspPnjmgnyNi5fyxyhVAfRytVQtuTPxT+kzzRkKSAcMJYDVqenb6Q=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:ef54a7ac-df92-4a4f-8a00-f240b43db666,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:b47d32d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|136|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3|-100,IP:nil,URL:99|1,File:130|132|133,RT:0,B
	ulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR
	:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_ULS,TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: c7d4800ef53711f1b9cf3d4034dccee2-20261211
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <ck.hu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 226503274; Fri, 11 Dec 2026 15:52:14 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 15:51:54 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 15:51:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X1t07JBa1gKpaC+tZK6Mj550+SVTT1RFohNiwgokwkKDLQ1db+K3cFP9XcofoSilCsA4iF8QDihWc/rxMAExdrENhf5EuI3N/5PHUSxcSIAeY/8rw2ERDlQ2eAK1dSIZsUQYzxVcEhpqtRKzvoXaAQINoRnRnsOm2/DNH5iOOHJbcnVZv9h0VWX1AVTPPLsxvy5sOYi7ZKrK4h6LmWe1cf1tT79GXxySIYWOdgQQTKf9shOLDdz7KEXPFe0+tlQEfPbBW3z2R92CJUXzK+LEMkmjm/S/TV1TPajEXXI0z80w0mJNlq8FeENYAL2wReisdhWm4QInIgj/e0ZxbX61CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7nUL2q+97ETOnBAyyHI7H0QlKXKpNsAhHzYcSSgmPUI=;
 b=uvhZWx1OYCfh6THHlxO3x4wDQe4XhSckBERYFS/XNiIqP456Q9XtUJ+Lp4N+kMwYSR72nShtmn8F84U5z0TX+VAIH3nzflYyZ2lP49k/lC6USpxxcYfhOUjpLFDmsbbd6EYRCaufonyrBIcSlyZaU/TpfK6cOBtmqmYydDi3ZtrGtJ3zdXV6jSFZIm8CbKQ6z9KccLp5JX4DMQR7TFzsBlUIitfxmTuOaNFTTjPC2DWltZ+FoMp7qsna1zaehg4+QSLdJOaBZKgOiMrgGa3OfpAmMem8mr/GbCbznklk2WbxoTNw3FAutU8pNgH4XFn3b7zZTklc6yvz54hvsMZnCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7nUL2q+97ETOnBAyyHI7H0QlKXKpNsAhHzYcSSgmPUI=;
 b=G8e36c8VwKgulkmQHLmUhEvrQGV14tJ3qZvAbP5PFQvS+fc2U7MFvSbQqaw3lP2Zteed9fOWYXWBm7/HisAm9EghrpeZwbac7Jy5lwVC2HGMU4E34qo0FW72iiLyPzP79K8yziSRMfsknNeT/tjTzWlwcytXzqN75SOThiYSSuw=
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com (2603:1096:d10:91::20)
 by OSQPR03MB8600.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 07:51:50 +0000
Received: from KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b]) by KUYPR03MB9902.apcprd03.prod.outlook.com
 ([fe80::9598:2e59:20dd:960b%3]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 07:51:50 +0000
From: =?utf-8?B?Q0sgSHUgKOiDoeS/iuWFiSk=?= <ck.hu@mediatek.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	"chunkuang.hu@kernel.org" <chunkuang.hu@kernel.org>
CC: "robh@kernel.org" <robh@kernel.org>, "tzimmermann@suse.de"
	<tzimmermann@suse.de>, "simona@ffwll.ch" <simona@ffwll.ch>,
	"mripard@kernel.org" <mripard@kernel.org>, "kernel@collabora.com"
	<kernel@collabora.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "maarten.lankhorst@linux.intel.com"
	<maarten.lankhorst@linux.intel.com>, "dri-devel@lists.freedesktop.org"
	<dri-devel@lists.freedesktop.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "conor+dt@kernel.org" <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "p.zabel@pengutronix.de"
	<p.zabel@pengutronix.de>, "airlied@gmail.com" <airlied@gmail.com>,
	=?utf-8?B?SnVzdGluIFllaCAo6JGJ6Iux6IyCKQ==?= <Justin.Yeh@mediatek.com>,
	"matthias.bgg@gmail.com" <matthias.bgg@gmail.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>,
	=?utf-8?B?SmFzb24tSkggTGluICjmnpfnnb/npaUp?= <Jason-JH.Lin@mediatek.com>
Subject: Re: [PATCH v2 00/46] drm/mediatek: The Huge Restructuring and MT8196
 support
Thread-Topic: [PATCH v2 00/46] drm/mediatek: The Huge Restructuring and MT8196
 support
Thread-Index: AQHdE4ZM3owdosu1akSriseAoe6kQLdYYeeA
Date: Fri, 11 Dec 2026 07:51:50 +0000
Message-ID: <2b9abc07ee346cfb713a0d1de732daaba372345d.camel@mediatek.com>
References: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
In-Reply-To: <20260714114414.184512-1-angelogioacchino.delregno@collabora.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
x-ms-traffictypediagnostic: KUYPR03MB9902:EE_|OSQPR03MB8600:EE_
x-ms-publictraffictype: Email
client-request-id: dff8e1d1-9bd7-4d46-8ec9-03cfe4797b74
request-id: 1a5d7baf-0fb8-4a06-eda1-08df575b9d49
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|42112799006|7416014|376014|1800799024|5023799004|11063799006|22082099003|18002099003|261009223027099003|261021123027099003|261021121427099003|56012099006|261102123227099003|261022075727099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: zure2nYy59dP/WOSsJlwW8IvNOa7EtQXb78ToRv+U3tdDIBFWlz8D/9qcdLcNWfej/Lca1tgZhhH5yGDu7hVs3yAYGiENG9whzPXYVNxbyZX5AnVaLdQgc15dO0lvoXnlt/c5HQJOBCMWl4SlixKCtR4z8LJgyHifmlAC9Q5ledhbBS+3T63VKkMNWbAaSr7B9nxBE190neUS3XWUaQYBQo4Lh3ZS5tinHNeKDomhKBKStIR9+sADrKyiLn0BbUoE7+AGswrVuHdH12QCQKbLdmkIuvefU/4W5A4E2ESXMmkH67ocld0RkXT6zkK5aqfobNLMpstd6xaVJd4HUDw+96TtePJbp6p8TEXU61SJ9vKJ4MLqda5iQFw7q5xHNLCxYT1ZmVE05fD4PdxWEwGXCZmvNe/Z0oL7UrTmKjN2ISSVuzDGCeYi2T3wQBPtizUDMkY0aILFVV0fM50qstYnHIKpYJJ5YlQemCE5PyHFeP4N0S8N86Bs96N7TmnvmxCoUtE8bc4ewt0W7O3hCojil7DmkWqCLLMfmgrQSOnESL7ED3S3SBHuxTpNXWnWGudOzoHx1wPF34P7uSW1skKwFIVXkT5/MdyxanfErkhfyIcWMiuvsZvZz/V54MuyD08
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(42112799006)(7416014)(376014)(1800799024)(5023799004)(11063799006)(22082099003)(18002099003)(261009223027099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?LzdHekVyY1U4Q3lCb3JWekk0eXFGYURMN05DYUJqc0EzR09va1FLakYvWDVR?=
 =?utf-8?B?cU5oWHluNVpnMS94UTFZSXIxYTFuZkxvRkNTU3RremtZMHVUdGptZ09ZTEk1?=
 =?utf-8?B?SWx5S2ZJSHZwUjdJT2crQU9ESFVobk9qNEt3ZkZwc1N1OVJnNmNrN0VxdENo?=
 =?utf-8?B?VS9yUUk4eFg0ZUtNQXl2Tnh2V2dpK3NEaUd2R254bjRyei9EUHB1eUF4b2s2?=
 =?utf-8?B?MzBDNUlpcy9GTU1yYjNJOWYxSWtCZE50V1hCQml0SWdYcDNzenBhc2xUaFZG?=
 =?utf-8?B?NnNpNENOUlFHaWRMcDk4VFVDN3lnWHlvNERmMUVFL3hHeUJxRmNIK1laTXBM?=
 =?utf-8?B?KzhGeUVEMEVmMXp2S0pwbUM0US9DeXVyVHRsQmdxdC94Q2s4Z0VQNFRDZWgv?=
 =?utf-8?B?d3Yyb1hwa0dXVTN2NWJvZlZqQWp4ZzF4TTVBWjNybUxPVTU4MGV1NENRSXNX?=
 =?utf-8?B?TG9VK0F3R2F1allINi82K1JReE13MVlKd25NL2RQZ0IzUlM1bUNvZm1OTHRq?=
 =?utf-8?B?cm5OcGYyOWtINGl4ZWxaV0pBMzlCRE5lNUlsU21aSUJENHRGTm1ybmdoRGdD?=
 =?utf-8?B?TmI5ME1uSGlwNmlRUnd5czhEdzAyU2NqSkYxM2MrT3BHSFl3T2xIQUtKakNU?=
 =?utf-8?B?bFRzbXpsNjdwdUF0NHFYQVRKcDlrNWZ4Q0FXcDMzTXVxNURsUEc2VFpDR2hX?=
 =?utf-8?B?cEtaODR6ZEhmb3VNLzJqcHRxR2NBTHI1bHR1Nk1XMWNnYjYwOWhyQVFralor?=
 =?utf-8?B?ay94UkVPSm9EQVpYZ3o1T290aCtNSjh3MlpBK2NFOXVLSUR0eEIrYjkzT0VH?=
 =?utf-8?B?TU55bEw2NDFqaG9UVDdKVXVrL1ZhQ0dnSndaaXRNK2ZBc3RPdzdaZEJ4aE1N?=
 =?utf-8?B?clk4QjUvODFCUHAxQTRjZmZJcVBKdVVVdDl5VWxiN1ovZk9tN1ZwZHZhc0d3?=
 =?utf-8?B?OUtTbENsaFZFQXJrWUF5ZEdmaHE4WWFybGxtZDhQZkg1Q2tla0NkMUltMlZv?=
 =?utf-8?B?WWZKWWNKRmFhay9iYWpsZFNoUmxaOXNuYmxqZjVTQmkwa2RUWG5ER1ExcXRk?=
 =?utf-8?B?ckZJdjJ1Y2VJVzAvdHhsT2ltTlNNSUdkd0d6Sy9oQ3hDV0tQSzlIQjFyZXhC?=
 =?utf-8?B?VGZCODZYL0NQeUxXckx3S2lieFc2TTIyUWdxRW5GT1c5YTFUOFd6NjhwZnlR?=
 =?utf-8?B?b0VNbEQ0eXkySVJGQWN4VzZicG1xWHlUQ2s3TUw0RlZ4UWtvTzVsR2hKVjkx?=
 =?utf-8?B?MWdLMi95bWU5Wm9rWFI5MTlJaVFqTkVSSldHYitpbmcrU28xaGQ4ellVc00w?=
 =?utf-8?B?WGtqMWV3dVY3SmVYTnhTTnAvSHZqLzI2TDRJNkpFcU5wZ0xYV3Nxbi9VMitr?=
 =?utf-8?B?YVNLVjRVc2lmYW5lbElxcmVjbUpnQm96RjZhdjlyUGZTMmhYc1BiRkR2Q2Fu?=
 =?utf-8?B?WWtCUnhFREx0UG01UVhwWm9pNkJCYVJ6VmV5RmVhdVFTVHEvdGNDS29Cem4w?=
 =?utf-8?B?Smk0QTlDNXFUWm0vODZaS3hyRzNZVk1hMHlPMjF5aVJVN1ZkbDFkai95VnhS?=
 =?utf-8?B?L3BvTUNoNVRXZlNQU1Z0dHM2RjNJTStoRmQwa2E1bzFqM3E5R05aUWtSdTRV?=
 =?utf-8?B?aEVWc3lVTEMrWnpwcXBKVmhxWUxRNXFXR0k3bVN4RWtmaW9ORDZGWEoreHB6?=
 =?utf-8?B?ZGY0OC8xa3RYZzJjZlJ5MlRiSGtwTkx4RGxoS1pkSm9hZkszRjNLcUdVN25Q?=
 =?utf-8?B?c1QvZy9RUmhqNjR6Yk5EZFhEeUdEWFNsOHZuaDZLdnRtQjJ1ZDJVclhBcm1w?=
 =?utf-8?B?V0lzUUN4SkZONWxqYkpXb2x3SVg5QkNGN1JzSjh5elBzeE0wY0NZVjkvNW0z?=
 =?utf-8?B?d0VsYlRGRVE3YXVqYytab0Q5UUlkQUpOR2hlM2lNckIybklmNG14bUR6K3NQ?=
 =?utf-8?B?OTUxMEFCcVA1dEV0NEZGSFlEbkwzVnZ1T3Z5d21XNEM4SFZ1dFR5Wkh6MWFx?=
 =?utf-8?B?VTNmWHpjY0VFL1MwKzJkOUFOZVUwSCtIK2pLbzhmUXZoN1ZyNEZwSmdlTExm?=
 =?utf-8?B?UXQxejRhcmlnMjBTVG1iSVNFb3dHbmhPR0U3a2gyZjBqZ3BOZzMwY3lMSVNT?=
 =?utf-8?B?T1IwL2lwdU40TWd0d0t5cDFCU1pMNVBQTHZnUEN4c1EwOEFqekZWZ20ybk9C?=
 =?utf-8?B?YndYMGxTaldMczQ5NlFOMTU0dmw5Ry9ma0RSem1kTDAyOEFBdk9VOHQ1bnNk?=
 =?utf-8?B?eUFNMCtZNnBLYkp5c1Y3N3pPMFBkTlFaT3JrcmNDaGwxcmU1ZkdwbTUrV1ZI?=
 =?utf-8?B?OUViczVYQlMrcHhhRHBQMWtTellHNGlYbEc3dzhZRTJJbUVIbE13dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <52A4699C1D6A094189589FF97AC72301@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: oJVulCvi/mp2scs71Z1gCucqbWHPFgtR8unY22gcIVipp/Z6+hs01WMfG+cZR87jo9YAQH5ucqAUEc/72ggQxna4BrenT32QoH34nNA5peS6HdfUl3UNhITuGwBOgKn8YP0bArrcgTmzDwl09y16YH9vUh8U+69bfh11AH8IT3/lSKVRzUYLDstgRJlJ/5oceaVK/1u2pq+ELbb17VTaAMsBvKD7rQXUt0pUFCSuI3kPtrCldpiVefsVcoHpycT6onzNZnis+FFcDfVL+55enRAaaBodBtSs4pRta2USHNgiqlZsp1q3Vn3jvsBK5GZ0G+HaDAZc1+YB/0CEbA8IRA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KUYPR03MB9902.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1a5d7baf-0fb8-4a06-eda1-08df575b9d49
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 07:51:50.2303
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8wRitFSxmmQGpD5QkPEsB/LBxhhuPD4jtRUEIMEd2ihCeXfEzx9SQ/D4ZZTdkz9+R9FW7AK0QxAN954SQivtpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSQPR03MB8600
X-MTK: N

T24gVHVlLCAyMDI2LTA3LTE0IGF0IDEzOjQzICswMjAwLCBBbmdlbG9HaW9hY2NoaW5vIERlbCBS
ZWdubyB3cm90ZToNCj4gTk9URToNCj4gIFRoaXMgc2VyaWVzIGRlcGVuZHMgb24gYW5kIHdpbGwg
bm90IGFwcGx5IHdpdGhvdXQgdGhlIGZvbGxvd2luZyBzZXJpZXM6DQo+ICBkcm0vbWVkaWF0ZWs6
IEFkZCBEU0MsIFdETUEsIE1UODE4OS85NiBEU0kgc3VwcG9ydCBbMV0NCj4gIFsxXTogaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2MDcxMzE0Mjc0Ni40MDI1OS0xLWFuZ2Vsb2dpb2FjY2hp
bm8uZGVscmVnbm9AY29sbGFib3JhLmNvbSANCj4gDQo+IENoYW5nZXMgaW4gdjI6DQo+ICAtIFJl
YmFzZWQgb24gbmV4dC0yMDI2MDcxMw0KPiAgLSBDaGFuZ2VkIERWTyB0byB1c2UgYXRvbWljX2Ny
ZWF0ZV9zdGF0ZQ0KPiAgLSBGaXhlZCBwYXJ0aWFsIFJTWiBhZGRpdGlvbiBpbiB3cm9uZyBwYXRj
aA0KPiAgLSBUcmFuc2ZlcnJlZCBiaW5kaW5ncyBhbmQgbXV0ZXggY29tbWl0cyBmcm9tIHNvYyBz
ZXJpZXMgdG8gdGhpcw0KPiAgICBvbmUsIGFzIHRob3NlIHJlcXVpcmUgc29tZSBjaGFuZ2VzIGZy
b20gdGhpcyBzZXJpZXMgaW4gb3JkZXIgdG8NCj4gICAgZXZlbiBjb21waWxlDQo+ICAtIEZpeGVk
IGluZGVudGF0aW9uIGluIHBhdGNoIDENCj4gIC0gRml4ZWQgdXNpbmcgYmxlbmRfbW9kZSBpbiBw
YXRjaCAyDQo+ICAtIEZpeGVkIHdoaXRlc3BhY2UgaXNzdWVzIChvb3BzKSBpbiB2YXJpb3VzIHBh
dGNoZXMNCj4gIC0gRml4ZWQgYmluZGluZyBlcnJvcnMgZm9yIGJsZW5kZXIsIGV4ZG1hLCBvdXRw
cm9jLCB0ZHNocCwgcmVzaXplcg0KPiAgLSBDaGFuZ2VkIGNvbW1pdCBtb3ZpbmcgbXRrX2RkcF9j
b21wX3R5cGUgZW51bWVyYXRpb24gdG8gbXRrLW1tc3lzLmgNCj4gICAgdG8gYWN0dWFsbHkgb25s
eSBtb3ZlIHRoZSBlbnVtZXJhdGlvbg0KPiAgLSBBZGRlZCBjb21taXQgdGhhdCBpbnRyb2R1Y2Vz
IHRoZSBtaXNzaW5nIGNvbXBvbmVudCB0eXBlcyBpbiB0aGUNCj4gICAgbXRrX2RkcF9jb21wX3R5
cGUgZW51bWVyYXRpb24NCj4gDQo+IA0KDQpUaGlzIHNlcmllcyBkb2VzIG5vdCBoYXZlIGRldmlj
ZSB0cmVlIHBhdGNoLg0KTWF5YmUgdGhlIGRldmljZSB0cmVlIHBhdGNoIGRlcGVuZCBvbiBvdGhl
ciBwYXRjaCB3aGljaCBoYXMgbm90IHVwc3RyZWFtIHlldC4NCldpdGhvdXQgdGhlIGRldmljZSB0
cmVlIHBhdGNoLCBpdCdzIGhhcmQgdG8gdW5kZXJzdGFuZCBob3cgdGhlIG9mIGdyYXBoIGxvb2tz
IGxpa2UuDQpNYXliZSB5b3UgY291bGQgYWRkIHRoZSBkZXZpY2UgdHJlZSBvZiBtdDgxOTYgZGlz
cGxheSBwYXJ0IGluIGNvdmVyIGxldHRlciBzbyB3ZSBjb3VsZCBiZSBlYXNpZXIgdG8gcmV2aWV3
IHBhdGNoZXMuDQoNClJlZ2FyZHMsDQpDSw0KDQoNCg==
