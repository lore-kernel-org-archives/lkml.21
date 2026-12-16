Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797413825;
	b=cqYwx+dWofDzefUsCT0BBwOsllsYZN3AbOGT3cC+JPLah7uL58oaBmqYZHT6Pjd+QbFG
	 79aMGhL4jL5cwssOg0gwM0Z6Jani3Ea2D4U04WfyXkUwtflTxeTQWKoTZVNeEsqRsisy3
	 4BGkyPVb3mw0xW1oZXPA6cDx/IqSQPs0hvuMASwTlyTthtkWO+d0M6OgFM2huSdeM+Xd1
	 RiT6Jn31C3sKJqSh77IAjE9eSXOAodt/kWp5xmCVKhngxSbYe9TQfKJLZvlualRFKhrjr
	 mkRLXo0aLvB70OKQ3dOk0K9mWLtaFCMKEc8J+7enTucFsDGcwunen23kCJ2fFai7sGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413825;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-traffictypediagnostic:x-ms-publictraffictype:
	 client-request-id:request-id:x-ms-exchange-senderadcheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=P+GyDj5HqN09PqBOw5i+QEvJaElRZ8Y94ryWmB68hJQ=;
	b=kmUM7PRAGqSDLZIa58OChn75g/EW6BZDxeQ7AcMSZUkdY/qA9t9XPFZ9c8M2ubIGK4eT
	 9RfLKU/Ch7SlLy4r17z1ndEGGxZZI2i1UE5Y076Mb1G6YA7JUMf+t/0sIj+FGd4WuRb0M
	 Jnp6Ay1pWC7eT0pzxAqdTGmteRR/pj49OFM32zSGmXJ2QqlEagZ/NcBewqBQppS5b7I59
	 relruvb0/LNOB045G87x7AUBFPzCWayhgC8xcrCM5q6U0DuouIPBJSvBBju+e+u4wL3WR
	 o7EslW9UqNnQCl2Qa3vQ9LBvaCOfX6b8TSq5i4k2VsDlsWjq1JyfSZWy+o/1OsnNzkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=airoha.com;
	spf=pass smtp.mailfrom=airoha.com;
	dkim=pass header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=E099YVlo;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=LCervwdC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8880606A331;
	Wed, 16 Dec 2026 09:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8880606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=airoha.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=airoha.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airoha.com header.i=@airoha.com header.a=rsa-sha256 header.s=dk header.b=E099YVlo;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=LCervwdC
X-UUID: 39cf9e0af93411f1a7aecdb2598be72c-20261216
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=airoha.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=P+GyDj5HqN09PqBOw5i+QEvJaElRZ8Y94ryWmB68hJQ=;
	b=E099YVloXU0P4/RC0X0KgcdhIYUDelQ79V1yxAc/AVOq0mfJB+qAH+2GG4r47FCC55HFWDZrKfZWFBSiCkCsQxC364dWnv/tIsufUsV68MwYkxh4BswADRMT0FR3p2QDEwhOthp9bNBulbvgP07d0YoDGqbTni/OKAh8KETJCcI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:771c7d40-9548-49c7-b637-b700ddab658e,IP:0,U
	RL:0,TC:0,Content:5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:d36851b,CLOUDID:f8029bd6-1ae0-4233-a3e9-c82bf1fec21d,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:4|15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,
	QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0
	,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 39cf9e0af93411f1a7aecdb2598be72c-20261216
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <weiting.lee@airoha.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 771303116; Wed, 16 Dec 2026 17:36:52 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 16 Dec 2026 17:36:51 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Wed, 16 Dec 2026 17:36:51 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=svWu/OOqSRsNz/Wu04Ia9gEKF/hFlxiheFadf87/myZb+9DGlv+w4WEs3yne/fai3UP6aLT6pBACf4k++8cBL35yPTUBE20UDL/+9kqGoMbCoeocO1Ic1bFLTjqF/jOFlS5Pco2tYzHfIYuERC0sSIleh3n3fjlPIl0vCuPPzoyMhxZwUgcoXZNFXsUHCJLt3Vjto1OtsiHLst8PYaGxoU4wEHyR87j+RoE+G0Vk0GVTbU4N9zFA6T4wgrp7QgSo2OQiYc33M2MqVXlE9aBqVbgaYxLG6hXppn0Pf6YRb18lhTcy56594o3qAo0adk4YAaIlgOpK0Wtf1Dt0ZbVt/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P+GyDj5HqN09PqBOw5i+QEvJaElRZ8Y94ryWmB68hJQ=;
 b=Y5de7iESgHaAmbhz//+qyuG952Ut2H4giLYCcFX30ARsb248fz7CFhozQ7p9dtDOM2CrxkqV30XMppGiI1/yw/CiNqBCkPKXqmIIESABSm/iWiWHyQe7ENSgkVZvMauK8N6tKUvORQbq2Dc5kOj4we9yDmKpFqVcaWBKQ7JcjDtaaFBxfcrMr0+KDe+LVsH2usoTfuPBJKs2qnSF9M7Cs7AefyKCRJf9PD7ah3fonkn9wtOvqJLKgXo95Cymtw8v2yreAVj4uvSolULuvAhtAMUL2PIWIylvGaUI2phFj6lGlShvCHeThWuKg8wE1uFXL7sAuB5UQ5b7muJSfo6UoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=airoha.com; dmarc=pass action=none header.from=airoha.com;
 dkim=pass header.d=airoha.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P+GyDj5HqN09PqBOw5i+QEvJaElRZ8Y94ryWmB68hJQ=;
 b=LCervwdC573McD2D8rZN5kLtaD2SEtys53aVprGXIjrqMuYGB6FSv4fy7gTiCK65tM5zIGrdGiJxD5iVIBRRbBVJPv86fYv8vvsDUpDZpT0JLyB3x72RVOcml9GR4VvXsdAX3QiAoZj7McsaoeYwNpEHV+Sf9BwFaLy2/tuAExc=
Received: from SEZPR03MB7899.apcprd03.prod.outlook.com (2603:1096:101:185::14)
 by SEZPR03MB7373.apcprd03.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 09:36:45 +0000
Received: from SEZPR03MB7899.apcprd03.prod.outlook.com
 ([fe80::504:b6df:9e2:87e]) by SEZPR03MB7899.apcprd03.prod.outlook.com
 ([fe80::504:b6df:9e2:87e%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 09:36:44 +0000
From: =?big5?B?V2VpVGluZyBMZWUgKKf1q8K+Xik=?= <weiting.lee@airoha.com>
To: Andrew Lunn <andrew@lunn.ch>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "andrew+netdev@lunn.ch"
	<andrew+netdev@lunn.ch>, "hkallweit1@gmail.com" <hkallweit1@gmail.com>,
	"linux@armlinux.org.uk" <linux@armlinux.org.uk>, "davem@davemloft.net"
	<davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>,
	"edumazet@kernel.org" <edumazet@kernel.org>, "pabeni@redhat.com"
	<pabeni@redhat.com>, "robh@kernel.org" <robh@kernel.org>,
	"krzk+dt@kernel.org" <krzk+dt@kernel.org>, "conor+dt@kernel.org"
	<conor+dt@kernel.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "bjorn@mork.no" <bjorn@mork.no>,
	"ericwouds@gmail.com" <ericwouds@gmail.com>, "frank-w@public-files.de"
	<frank-w@public-files.de>, =?big5?B?Sm9zZXBoIExpbiAoqky9q7fXKQ==?=
	<Joseph.Lin@airoha.com>, =?big5?B?V2Vuc2hpbiBDaHVuZyAowemw3axQKQ==?=
	<wenshin.chung@airoha.com>, =?big5?B?THVjaWVuIEpoZW5nICi+R7K7tnYp?=
	<lucien.jheng@airoha.com>, =?big5?B?QWxiZXJ0LUFMIExlZSAop/WuYae7KQ==?=
	<albert-al.lee@airoha.com>
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
Thread-Topic: [PATCH net-next 1/2] dt-bindings: net: airoha,en8811h: add
 AN8811HB and airoha,surge-5r
Thread-Index: AQHdi27A/LGeKeVQEEWqOr01ejaCarddG1AAgAJJH4I=
Date: Wed, 16 Dec 2026 09:36:44 +0000
Message-ID: <SEZPR03MB78992F5C9470A1A69916FB2D845E2@SEZPR03MB7899.apcprd03.prod.outlook.com>
References: <20261214015912.4000720-1-weiting.lee@airoha.com>
 <20261214015912.4000720-2-weiting.lee@airoha.com>
 <e5e1695c-9ae8-45a1-9ba8-600808e51204@lunn.ch>
In-Reply-To: <e5e1695c-9ae8-45a1-9ba8-600808e51204@lunn.ch>
Accept-Language: zh-TW, en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-traffictypediagnostic: SEZPR03MB7899:EE_|SEZPR03MB7373:EE_
x-ms-publictraffictype: Email
client-request-id: 42dd1440-7209-46e2-b09b-d54389228774
request-id: 778d7a27-b097-4335-bd14-08df5b581944
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|22082099003|18002099003|261028144727099003|10067099003|261022105027099003|56012099006|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|6133799003|4143699003|11063799006;
x-microsoft-antispam-message-info: nB2SjwEH7xjugPmbr1EM6jmXMZhWRt4sM3OCUfWQn8UvZnwExCotclGfjai6J/aJSC0QKqUPdlvpXLhsSCzz7y+e51bJ7Kd77rV0OcYDKHQ+0MZroFeTO3DQiP47R4wY/LdxwMmKpSnP2K9Btdm7Qz38H+3PvvbDU297kbcZXivS5xxi0/8629eg1RLwmzvii0dNsv9GuLpVmilTfWyxIvtcRPUOB5rLemkhCwxktU9DvZyOGl8qSOBxaHjmPQl6qJewbEobDOaYAWoMwndyqSeEIy8/CI9qoDznWR29azsAKx+iqGIxKp1tgi8ak2wSJIBvFvcOBdEpsbK+SVdcwOFDTIlKz3twoeQYPqgngW0i74mfrN2O9OkIsrnGPZf2eDzMslDYyS4rv/JJZBEkpUJRsMEmJmn4dFn17DxogjWBsWAM+QNVvwhPSVx8fk8SmIHTPIkxOBmkpD0ujgeOu2X0mQugB3Pg8Mt13AdFAw0ErULbS9NwReTc8vmVi921R3SsEwBV+UUVhVrkndK0bwFMBKRxdl66a7RWYjf5Eha+fa3yv4FDGdGv/GyCGs3NQaz39pmnNleeYaY1d0BRS/gDK3GI/1HIm+ZVv7MFf529uXSE3OTcb90JA/ye9Jz6ZZqXDU5sdLyn67UptXynsn+FqEPUQp7rFMcP0eRCLNU=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:zh-tw;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(22082099003)(18002099003)(261028144727099003)(10067099003)(261022105027099003)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(6133799003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?big5?B?WVlSWCtneHRBbnpuSTVLemN3R3NtaFJkVTd4MGFUWE5WVXlkZWQ1WUJEdGFNWFdF?=
 =?big5?B?U3VYY3lUKzFNU2xRSXhkVGgvc3k5VGVLNUxBNmgzZXpyZCtVaTVzRWtvNkpKVmJL?=
 =?big5?B?VVp5UGRNeVpZT0dmRVViSFM5UmF0RnVvVG5GVFlpMDJ2Z1Z3d1kxck9hbTZnR2VX?=
 =?big5?B?b3ppaDBzd3JDVDFEUmhxMFBTUnB6ek5XZzhCaHEzSGxGZXQzRTFBa2lyclpySVRD?=
 =?big5?B?ZlRubzF0VGVSSlZ5MEdSNllMdlNMeVFLeE0xa1UwWjAvOWI1N2FiUUgvZVkvc2dt?=
 =?big5?B?WkZGNXNzN1FrM1dxSjY5WllrNWkwRUgrcktSZFBhTkM3V0FWd3N0UVNsMFUyTVVl?=
 =?big5?B?Tk5XY3k3b3huL0FZWVZzM284RTQxdnVaZm1yV1l0U2I3YkxZTkFLQ0RPeU9pU21p?=
 =?big5?B?YXNYbkYweXFiSWZ4cnFSY3ZMWkdzU1g1c3c0K3h4NFJ4RXIzK3lYb0RnaWU4ckM5?=
 =?big5?B?M0NtdVIyTzE2MTkwNkVXQThLSTR0dDlkd1EzWk1wWkluZldaUzV1YlJkNlhNNkxq?=
 =?big5?B?cE90TU1OZmQ2c3pWaStCem1GODA0MEp6dVppeHY3bktvVm9kNEZEYng0MVA3K1E3?=
 =?big5?B?d3F0RCsvTExwNmswTUdiZklkSHdCU1poWjJ3bXN2N0NHcXVPWkdicndTM0RWZDg4?=
 =?big5?B?SEpnNXBoTng5WmQ0bElycFFDaFdsaHpWcG1RWUNIYU14L2VKNzJnMUxHbzVTQ1JY?=
 =?big5?B?OXVEZVpUTmNrbUZ0SVNyVVdPZUJhcXlONGVvcGQ5aUIzeFhrWFJ0SFppM2NvZWR6?=
 =?big5?B?WTFHK0JqQ0FJeDdBRWc0ekY4U3dPcFJHK0w2VlBDRmFDcTNaNVlsaUxlZG5SWW5p?=
 =?big5?B?bk94b1pmcTd2NGdiZUFJRGZvQ09sVzlKZDN2VWVtQXRSSGdlcVcrUzFxQlNEV0Nv?=
 =?big5?B?Wjc2S0xaRHRmWVd1WWovd1RDejBybXdCTklUeGhBazRaTUVQaXNVRlpTN3BNN3Nr?=
 =?big5?B?M0toeDVlVm9KZFYyanl5TExwSzB2dFZKNHpNWTNrTVY5RFljSWREN3FSNWh5TUlM?=
 =?big5?B?OEt2SzMvSTV2eDM0UmY2OUlkcXVrQ2RSaXZZNWFyWVByUWpIRklRZC9xWEowQVRv?=
 =?big5?B?NEc3K1ErRzEraldQK1R2QnR0RlFVazREZmp1RiszWTRQYS8vTlo3YjhiMU1OZ1hQ?=
 =?big5?B?ZXRTYVdYOUwvSFZPOTRjS3RZVXN1SWdKOWpRb1dNWWJZU0hRMTRuNzdhTWE1LzlV?=
 =?big5?B?a1FtZitoVXZERzdvOFE3S0VXTlc3NTZXcmluNE9Bb3puNE5vdEJVKzBJOWlZbUp1?=
 =?big5?B?Qk1rTVdjeHMvNk4rMk5RTmE4cDZrOTA5Yk0yclNSRSs5MFZQakxtR0ZZWmlIVFEz?=
 =?big5?B?V3F3R0FaQ2lyWEg3NjF3UXkxelMwWStUUzdjVWNBRWR4eHlzNml1ek5EdnU1RkJO?=
 =?big5?B?Z0hRdmZjaU5aUnEydmE5MTJmb2ZlekZlQ2g5ZWFMbnJSVnZtSXhVK3h1RkVMSmhj?=
 =?big5?B?d1FrTUx1ck4yNGw4OVNxd3d2bWtTYWpoZTVURUNDV05yand0ZGZ6WW82YlZkbHlz?=
 =?big5?B?eGFxRWJnRzNxSWRvZDJCZXlwQ0ZsTHdhMm1WQ1A4eEREZGRmT05IN051eXk0N3g3?=
 =?big5?B?SytwMW5NaC8rcC9NZUp3cnFhWVAyaVpaclo2cmJjalBFbVZ6ZU15NnY1eXdKYXdQ?=
 =?big5?B?OWpCWGdmWE9pL0RUWDM4N0NuUHI3Z3dFRlNRNnNPZHVITkRyMTJ2RGNHTlU2TURQ?=
 =?big5?B?eXBmdzZPdUwwUmJvaHptbTRjLzlDMkxhKy9oZ0FhdTI4VDhBY3FqbmlNZkRGWDVw?=
 =?big5?B?eEV1MktaZmtuYytGWklrVHhON0lwZTdYYmFZdjZTcGp4Y3BwUGtrUk11djk5TDN2?=
 =?big5?B?TjJrbTBRSkc1SjBMVytxTUp5MkRkZDhkcVRZeTN6bXdySmM4cUtPRGE0RUtHY1Mw?=
 =?big5?B?U1NWa2FsdzhzU0RIMzB3Z1hpeXFaUkNmTXNBdHRGUmxseWVYU0daWWMyWWh3N0Uw?=
 =?big5?B?ZDJ5K0xZeUx3WVhzUktsUm0xSWdVanI5cnlFc0FpUVdySWlGMXYvcHc2Y3d2ZmFO?=
 =?big5?B?ZTdWb1ZmNGcrNnVRU1B0K20zZEFvUHg4cjJZSHNkdVFqLzBvcWZwUEVnUWRWMHBx?=
 =?big5?B?aHNFc3B6OXRYWFBtQkF0QksrUytDU2hlM3NDZEVrTkRMTDRUY0pKNEIwT2Z5N2I3?=
 =?big5?B?WnBRVEtIUnVNUlM0NzVkZ2RWWmtXOFM4L0N6emc5UEdibVRpcjE0QjdBVFUyc1py?=
 =?big5?B?MG1SUzE5UU9WSnZsRjFzTVBaUDVXdz09?=
Content-Type: text/plain; charset="big5"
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
X-Exchange-RoutingPolicyChecked: Q82fuFJiOUg9K7wHsxqLjP54AMyRpXpANlDNDyxOPn0c87dNZON8R6wfXl9gKYsXPYuxWALd4O2ezZE2e2OrMTnQLFQmLitVdkVtivPblkUrUS1oW1gsRs51jyX13Ir6mNeMwslmUP0JpzOXRkyeqfnkbru/dzXB60/JJm3jZxaLlzMiqbyqUtFshXQlhY3Ut1QkXURv3iUmJjBRV+sjB/KfQQBnqfu+06hHd4P6YfsadPCkImwpa1HgfiUr6pownOIy6boBK3vT+kYIjeEXN/ocnJiNd7SiEeN6KjyulLm1fc2hE1T4U77u2P7PIvyx97idnq344MwZ2AA/r8C1CQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR03MB7899.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 778d7a27-b097-4335-bd14-08df5b581944
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:36:44.8454
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: llWoaDPIiNIyRzC0nl/2AmjzXEBlycjWVmHS8MdHVnx97ASJmSZ33iGIRXEV3dDmL08wiMdt9pZjmn76AWOEfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR03MB7373

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMDY6MTkgKzA4MDAsIEFuZHJldyBMdW5uIHdyb3RlOgo+
ID4gKyAgYWlyb2hhLHN1cmdlLTVyOgo+ID4gKyAgICB0eXBlOiBib29sZWFuCj4gPiArICAgIGRl
c2NyaXB0aW9uOgo+ID4gKyAgICAgIEVuYWJsZSB0aGUgNVIgc3VyZ2UgcHJvdGVjdGlvbiBtb2Rl
IG9mIHRoZSBBTjg4MTFIQiBQSFkuCj4KPiBXaGF0IGlzIDVSIHN1cmdlIHByb3RlY3Rpb24/Cj4K
PiBIb3cgaXMgdGhpcyBkZXNjcmliaW5nIGhhcmR3YXJlPyBEVCBzaG91bGQgbm90IGRlc2NyaWJl
IHRoZQo+IGNvbmZpZ3VyYXRpb24gb2YgaGFyZHdhcmUuIERvZXMgc3VyZ2UgcHJvdGVjdGlvbiBy
ZXF1aXJlIGEgZGlmZmVyZW50Cj4gUENCIGxheW91dCBmb3IgZXhhbXBsZT8KPgo+ICAgICBBbmRy
ZXcKCkl0IGlzIGEgUEhZIHNldHRpbmcgdGhhdCBpbXByb3ZlcyBzdXJnZSBpbW11bml0eS4gV2hl
dGhlciBpdCBpcyBuZWVkZWQKZGVwZW5kcyBvbiB0aGUgYm9hcmQ6IHNvbWUgYm9hcmQgbGF5b3V0
cyBjYW5ub3QgbWVldCB0aGUgc3VyZ2UKcHJvdGVjdGlvbiByZXF1aXJlbWVudHMgb24gdGhlaXIg
b3duLCBzbyB0aGlzIHNldHRpbmcgaXMgdXNlZCB0bwpwcm92aWRlIGFkZGl0aW9uYWwgc3VyZ2Ug
cHJvdGVjdGlvbiBvbiBzdWNoIGJvYXJkcy4gCgpUaGFua3MsCldlaXRpbmc=
