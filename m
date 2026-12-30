Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614382;
	b=bNNX9v6AVtwrs0X5u9EAaaKITD15IKqPeEqafDIoBuXE+0DoA7khGmhxtewFJjn/rCyV
	 e28erVt/x2fPyU42jpt7sABmCi2uzjMIKzvsfKltCoa3/IXl+bV/3UkHvbHfXWlALOwZJ
	 eU56fJHfzJ/J2ThzRaR01631z56unpXNUi3ZdZo0kLALjOwy7/DSnvJaDb4kgRKEA3ODf
	 KwSEAt+X8mrNMoX5ZNewxKHdRUx7kQtNDUEx/n71d4XZq64jCxiBFE1UCGiCP5CVQZIRm
	 vcpltvaSgXFSNMG0rfgH4cbxAwLq6Wcgc2n7+VXs4l9GqmHdD88Tz9V7ACOkREC9xkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614382;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=3ADLNHJrk+hxg4GYk0NVvh+ZmNhkxM2YaL+4ViErhas=;
	b=a6nhk4uZSWVabc2nV0q1Au5rhSRl8lJL5Q5dltxgJc8QvpRTt1IpmdcGMawTrbL0rPDN
	 gIddExRLFYKTWJTFK/xzlFNHb5bOFaa6YmnXLlq1qQR/fB+UlFjKvgMbz+md6HBledxJ4
	 BKITZEjs2UK5Vi5rmnjPuVNtfGQq6Rw2byl0/GmoE9DPiPz05tJnr/AyGsYNPkIseTR1I
	 SyHbwGnIdxccs7YEJWuq8zv2323po3UOiHFtsAkPpQ/TKq2FXgMcx9F3T4TJT3XR0BnrF
	 BvQehnkR+BI/EV7r+9iS9F+PjYyFpUi9IzXYBEs60f6GEfYVdMCkFo1kI1EsMuMQ5qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.95
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2095.outbound.protection.partner.outlook.cn [139.219.17.95])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6249B606A31F;
	Wed, 30 Dec 2026 07:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6249B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=TwRmBXqc1hox7mBK31dAz3zeXducYHMyYlyhGJdzQO/3YJqbTTR5aLB69b53J2HomWz3DZ6wqdXYWFMe6RTm+XQLyt0jDVOXNQn8rtx0JePxGgJYrNKSlnfnNaUn84qXOVogkzDMi2moa9rvEca7+o8HU3azL7KVfJyMh8huZ1fpQv4OLtFHu5g1mPB2n0bBwq11lFgS92G7AeykgeCbh67Q/rZAA2tlnLZIYxFDfLRNm2GkctTRzschQ2quBSNQVCDqwn1OiULMRu8HeNjkQjzGzmPPgHnndmeV9/HxOjYR8ZYOijd7KlhrhX7QbVHpzd7/+mEhDfovkQ+SnA+BeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3ADLNHJrk+hxg4GYk0NVvh+ZmNhkxM2YaL+4ViErhas=;
 b=LcMmLSn0K3OYBXDkA8OjnFwcaTV3SD+2qCZCLru9SsT1MXeLEtDrpvtmO7yJmO7mOd95fFrAgP7q3wAdoWGsrtceNtWOMyoLX97+P4xx1fyem1cwGLNpAOHwiZw0kae/5HhDSoRRNszWGah13yVr5aHD6FpPT+15XZkmFWSr3qrnE7jdZf6LIbxWfcQ6F20QP1ul5b4oQYPfhc9M92lqngC/p0MYRgiyeQFS6MAw0VmPte8GS5lqrbzQ5K1T1hxw3LZsWpfonBkiA8Tz5b9nxRNIM2Hqsix8mLei8u84SNG0IOTgBJ+l34hYFufa8B4tFFyfzeVeYeeuXILGRQkBLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1f::11) by BJSPR01MB0500.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 07:06:09 +0000
Received: from BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
 ([fe80::d75f:eae6:f1d7:efe9]) by
 BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn ([fe80::d75f:eae6:f1d7:efe9%6])
 with mapi id 15.21.0755.011; Wed, 30 Dec 2026 07:06:09 +0000
From: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>, Palmer
 Dabbelt <palmer@dabbelt.com>, Alexandre Ghiti <alex@ghiti.fr>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, Albert Ou
	<aou@eecs.berkeley.edu>, Paul Walmsley <pjw@kernel.org>, Rob Herring
	<robh@kernel.org>, "linux-riscv@lists.infradead.org"
	<linux-riscv@lists.infradead.org>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUEFUQ0ggdjMgMS8yXSBkdC1iaW5kaW5nczogZWRhYzogQWRk?=
 =?utf-8?Q?_RISC-V_RERI_error_bank?=
Thread-Topic: [PATCH v3 1/2] dt-bindings: edac: Add RISC-V RERI error bank
Thread-Index: AQHdkg+AoKmF3bp8Rk2tZceqdpnOa7dqZM2AgArPaQA=
Date: Wed, 30 Dec 2026 07:06:09 +0000
Message-ID:
 <BJSPR01MB07565EF18BC4528923BC38E382202@BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn>
References: <20261222122507.3572-1-lianfeng.ouyang@starfivetech.com>
 <20261222122507.3572-2-lianfeng.ouyang@starfivetech.com>
 <20261223-wise-tested-bull-941ef4@quoll>
In-Reply-To: <20261223-wise-tested-bull-941ef4@quoll>
Accept-Language: en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0756:EE_|BJSPR01MB0500:EE_
x-ms-office365-filtering-correlation-id: 9864d36e-3c78-4a20-d412-08df6643614e
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|10067099003|38070700021|261026121527099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 QaFJ4hpWqsE39SGufXfEk/ynmLA0Jwaw3ApFAcmOG8DTEf35XXQF1VhlWAlbl4IoPwE/o3HTNpI7RbLE2sISIbDDphzjtzEQ3ucYMJyN3huphXAnQ/yIEC1ogEDkwhdhsaaAwDKvAcN9IDECM1X9bO7+sKn1yS4nTSPdc+wQ4gKlTFiwPWy0qm0kCXdO6Ka+JIUXgoc62yoq1BeKYhWL/ree7nmCCg8HAFkeO8gN0DIbk27yKTCTXLY2kIyqkvncEO76Oz4Q2UHa2T3u60KvVgJa2r6YEpMA4QsWNO5kZydwzZ2gMYNLmMTDlmJ6NS6wy0P/vWLonwoHWlXxzKeqhYOuVVYUojYBnYmaG5B90PWvYrWQkWdmAeC55QnC6RPVJGQfeAc4Nz98R8nbvl3Uflyye3Raf7MImzjlUvHMFwvLqxf+m3gasKozLn7Lt5Sx2IFYwiIXEHjwuqRc57SeGKnDsfbjX4mKrpfXDvneyh4Dm1Ee49a6296P4EDzZEogpe/HvzbaWoUVrut4pRgmW5cpnM8eAJ93DrXVPCn7/G1lQwkaTWmtEsof127ZtEdv
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:zh-cn;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(38070700021)(261026121527099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b1MvRTUwWmFGcWd1WkVaTFh4cmtmeFpLT2UxQWk1eWdxalM5azU3UGJ4ZEJt?=
 =?utf-8?B?WmJQSHZYbHZ5ZGVaQXNUOXBRb1p4TW1lU1g0VjJwcFY1RnJBRmpXbkM2OUZu?=
 =?utf-8?B?bWhrb2tSSjV6b3dQRUZTL0UyQWlXZ2tBaGNTREVhTk1haWxrZUFqK0VwQXdC?=
 =?utf-8?B?WEN1UnRTeWd6eW1EcHlQTDNpT1oxUGtZTy9ibWs4MlBZeEZzb29ETHVSSFhu?=
 =?utf-8?B?aHMwVkxyY0dEa0hBM1FyTG5iaTArU0xZLzVJYU41M3l0MjVJdGZRMFNQcDJh?=
 =?utf-8?B?Y1JUVjFWWkh0aDJhVnpnK1FrNk0yNzMrOHJvcC8zQ01EZTRTYzlaTFo0SDhN?=
 =?utf-8?B?U1dneFpoQldzU1dLNFlNcUk1b0RSWm9oVGx3M3BNNWV0M3lQOHdMVm93QXpx?=
 =?utf-8?B?d29jVXVFNDdTanJpSTlFRzZyZ1ZoczRpd1RYck45QVdGSThTVjhKZ2ZaTGFZ?=
 =?utf-8?B?SG1WWnNTMDU5RUFBcEZ2ZzVBNHJyUk1aYTZzbytiVEUwMkVlcDZVVHNoN3Vk?=
 =?utf-8?B?WkMweW1iUzdVUmIyQTFCZ0VpNi9aV3RxSEZDTkFwdzZ0RGkydkZOejVTS1FB?=
 =?utf-8?B?cU5tdVBxMVVyMTJRMzN5OTZTY3ZpTmhRR0ZnTGNKMlZ4YzdCVDBlQm5QTUJs?=
 =?utf-8?B?QjBQa2tOSGVOQmJxT2JjRmhMT24wZXNNSzUrMXpiSFlQbXFEQURZMjBMNFd4?=
 =?utf-8?B?Sm9WMEZ2dTg0eVh3QjFiRFB5UUhURWFHTDJMaWsrTWw2SGZNTk15QWJsa2Vn?=
 =?utf-8?B?WWROV0ZwcSsxRUhIeFNxZFJNUWlHUWI0ejNFSWVTamN4S2lUVXYrUVZleGht?=
 =?utf-8?B?QS81M083MXV0YXprNVl6c1d2U2J4QUY1WGgyYmNUbVkzUWxwU2JKTGVpandp?=
 =?utf-8?B?YlVhUVZZeFdTNmRwbnRoSHpXdVBNMUNiZmVMRXJPT0hHVTRsL0lBR25HVng2?=
 =?utf-8?B?UTd3SFBGalF5blBKdTBOLy9Oc1BmSElLeWhvN2pid3RvazY3VFBJWE1rYXhE?=
 =?utf-8?B?S1dtUldRNDFub0Fwd0xpcGkydzJTS2xMWG1Rd0ZseFlyRER4TjNheHVBTGNL?=
 =?utf-8?B?YUg2YUQ1NTdHZEVnRDV6ZXdaa2x6N0pqK0xNcFR4NkJGcUNwUnBlWjZzR3pL?=
 =?utf-8?B?TXdacC9KRUVHNFRqc21iYTUyMjFYNEgzd0ptbjZiNWpwYlFBVTh1ODVaVUNm?=
 =?utf-8?B?bnVEV1diZFNRMENiSVNqZFFOU3NBTGdjbUM2ZmhyOVFMS0xvTG54RUlrV2RF?=
 =?utf-8?B?cWMvQ01tSDJoUjJBbHJsczZucTFNNDJoTGlaODJvQTNVYVJMUjdNeEFoSEFw?=
 =?utf-8?B?dklrYXZ6UnllZ2Frc1dWdlhuTmY5MHpyaml4U01KanNDbHlTd3NhdVByVExE?=
 =?utf-8?B?VGNOaUh3a0lWZ1FqczBTMGhRSzF4MExid0VsbjlocThmdXl3UkRkc2c4MU5v?=
 =?utf-8?B?VHZwVXRpYTFzMGd1SG50cndHWHlkcnkvNk01T2V5eGFvSlNWczRYZmk4VndU?=
 =?utf-8?B?aWJOaUd4UDR4RndzT3BPTTZZRzlmUVhlOEFRNThKMW5DSjhsWmF2UDR2VjI4?=
 =?utf-8?B?clQ5RTVCdGRubWJOTzFQbFAyZUhyOS83Wk9KNXBiL2FONzlKVlNkU0NqMWZu?=
 =?utf-8?B?dENPekNJbkhhOUduemFOSVlBaVdxQjNkT3F4ZGxzWEFmNGJVcnlsR0VwWnpH?=
 =?utf-8?B?UDd6SVh1QnhTbGczN3l4ZW5jQXRrYUk1T0NjdDFXMFJCamZuUjIyUzRBQysx?=
 =?utf-8?B?Skp5S1M2REdOYXYxL2g0WVprT2R3UUZ2Zm5mMnp6Mnh3UFM5T1RkV3pMd0NH?=
 =?utf-8?B?alFqU2pHbzdSdWxRUDJ1b1dLZUliL2NDalpYSXpNVjZhTHFUVUtWYnVBQVo4?=
 =?utf-8?B?QmYzS3lhT3ArRW85TTZhZ0ZwUWY0OU9CdEZUeE54V2ovWnpJYzV4cS9icUky?=
 =?utf-8?B?U05OeXcvcXhvWDhzVDlGSGZCdlAzUHlML2d5L3FERGhwK0dCZG9kdDc1TVRS?=
 =?utf-8?B?dDNIVlNHWmhqYTlxMURYQUIzQndVK2tETHpDeUNVSUZ1a05JOWNJQUJPdGVs?=
 =?utf-8?B?U2VLSmJFQ0sxZ3hZbmRjRFNvTGdlWXVSWDQ0THBBRHdYOHdSZUw4blFkOUlL?=
 =?utf-8?B?SUtCZFNHVnVDSzNXZVIrS1R2d2FCOVRBa3VDZzhFVU9BRVdsOEVjanBnTzlM?=
 =?utf-8?B?UU83cnFnc1pYc05iazhDMDN2bE9WczlOeUpMbXlHWlVwcVJLM0o0eVE2U29T?=
 =?utf-8?B?d256TytkUGJWT0ZHNnFKcVhjbVVtUFR4L0s2eWZNc3g0eUdEOGkyUkNMb2ZQ?=
 =?utf-8?B?UGlyZC8wODJ1WE56MWlZWTd2bjlKbG9nQTM0SnNTSG9nNkE3U2xRc1ZWcGNk?=
 =?utf-8?Q?b7N6koUiDOWXlunI=3D?=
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
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0756.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 9864d36e-3c78-4a20-d412-08df6643614e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:06:09.0226
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IGuxVdAYJDwrK1DpF83Pv7feSUtvi0wCxaPFiUassyoZrcbI20dNaESwSSjOynBD1tfKAiCQuvcnhKaTOzTo64Owlq/aA6E9hG3FVf++1RIm+AtN/JjmnbxTZyd3f5ZP
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0500

DQoNCj4gLS0tLS3pgq7ku7bljp/ku7YtLS0tLQ0KPiDlj5Hku7bkuro6IEtyenlzenRvZiBLb3ps
b3dza2kgPGtyemtAa2VybmVsLm9yZz4NCj4g5Y+R6YCB5pe26Ze0OiAyMDI25bm0MTLmnIgyM+aX
pSAxODowMQ0KPiDmlLbku7bkuro6IExpYW5mZW5nIE91eWFuZyA8bGlhbmZlbmcub3V5YW5nQHN0
YXJmaXZldGVjaC5jb20+DQo+IOaKhOmAgTogQm9yaXNsYXYgUGV0a292IDxicEBhbGllbjguZGU+
OyBUb255IEx1Y2sgPHRvbnkubHVja0BpbnRlbC5jb20+Ow0KPiBQYWxtZXIgRGFiYmVsdCA8cGFs
bWVyQGRhYmJlbHQuY29tPjsgQWxleGFuZHJlIEdoaXRpIDxhbGV4QGdoaXRpLmZyPjsNCj4gbGlu
dXgtZWRhY0B2Z2VyLmtlcm5lbC5vcmc7IEtyenlzenRvZiBLb3psb3dza2kgPGtyemsrZHRAa2Vy
bmVsLm9yZz47DQo+IGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc7IENvbm9yIERvb2xleSA8
Y29ub3IrZHRAa2VybmVsLm9yZz47DQo+IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOyBBbGJl
cnQgT3UgPGFvdUBlZWNzLmJlcmtlbGV5LmVkdT47IFBhdWwNCj4gV2FsbXNsZXkgPHBqd0BrZXJu
ZWwub3JnPjsgUm9iIEhlcnJpbmcgPHJvYmhAa2VybmVsLm9yZz47DQo+IGxpbnV4LXJpc2N2QGxp
c3RzLmluZnJhZGVhZC5vcmcNCj4g5Li76aKYOiBSZTogW1BBVENIIHYzIDEvMl0gZHQtYmluZGlu
Z3M6IGVkYWM6IEFkZCBSSVNDLVYgUkVSSSBlcnJvciBiYW5rDQo+IA0KPiANCj4gT24gVHVlLCAy
MiBEZWMgMjAyNiAyMDoyNTowNiArMDgwMCwgbGlhbmZlbmcub3V5YW5nIHdyb3RlOg0KPiA+IEZy
b206IExpYW5mZW5nIE91eWFuZyA8bGlhbmZlbmcub3V5YW5nQHN0YXJmaXZldGVjaC5jb20+DQo+
ID4NCj4gPiBBZGQgYSBiaW5kaW5nIGZvciB0aGUgZXJyb3IgYmFua3MgdGhhdCBpbXBsZW1lbnQg
dGhlIFJJU0MtViBSQVMNCj4gPiBFcnJvci1yZWNvcmQgUmVnaXN0ZXIgSW50ZXJmYWNlIChSRVJJ
KS4gQW4gZXJyb3IgYmFuayBsb2dzIHRoZSBlcnJvcnMNCj4gPiBkZXRlY3RlZCBieSBhIGhhcmR3
YXJlIGNvbXBvbmVudCBpbiBpdHMgZXJyb3IgcmVjb3JkcywgYW5kIGNhbiBzaWduYWwNCj4gPiB0
aGVtIHdpdGggYSBoaWdoLXByaW9yaXR5IGFuZCBhIGxvdy1wcmlvcml0eSBSQVMgc2lnbmFsLiBF
YWNoIGVycm9yDQo+ID4gc291cmNlIG9mIHRoZSBjb21wb25lbnQgaXMgd2lyZWQgdG8gb25lIGVy
cm9yIHJlY29yZCBvZiB0aGUgYmFuay4NCj4gPg0KPiA+IFRoZSBSRVJJIHJlZ2lzdGVycyBkbyBu
b3QgdGVsbCB3aGljaCBlcnJvciBzb3VyY2UgYSByZWNvcmQgYmVsb25ncyB0by4NCj4gPiBEZXNj
cmliZSB0aGUgY29tcG9uZW50IHdpdGggdGhlIHN0YW5kYXJkICJsYWJlbCIgcHJvcGVydHkgYW5k
IHRoZSBlcnJvcg0KPiA+IHNvdXJjZXMgd2l0aCAicmlzY3YscmVjb3JkLW5hbWVzIiwgb25lIG5h
bWUgcGVyIHJlY29yZCwgc28gdGhhdCBhbiBlcnJvcg0KPiA+IGNhbiBiZSBhdHRyaWJ1dGVkIHRv
IHRoZSBoYXJkd2FyZSB0aGF0IHJlcG9ydGVkIGl0Lg0KPiA+DQo+ID4gVGhlIGZpcnN0IHVzZXIg
aXMgdGhlIFN0YXJGaXZlIEpIQjEwMCBTb0MsIHdoaWNoIGNvbGxlY3RzIHRoZSBTUkFNIEVDQw0K
PiA+IGFuZCBkYXRhcGF0aCBwYXJpdHkgZXJyb3JzIG9mIGl0cyBwYXJ0aXRpb25zIGluIFJFUkkg
ZXJyb3IgYmFua3MuIEl0cw0KPiA+IGVycm9yIGJhbmtzIGFyZSBjbG9ja2VkIGFuZCByZXNldCBi
eSB0aGUgUGVyaXBoZXJhbC0xIGNsb2NrIGFuZCByZXNldA0KPiA+IGdlbmVyYXRvci4gVGhleSBk
byBub3QgcmVjb3JkIGVycm9ycyB3aGlsZSB0aGUgY2xvY2sgaXMgZ2F0ZWQgb3IgdGhlDQo+ID4g
cmVzZXQgaXMgYXNzZXJ0ZWQsIGFuZCBhc3NlcnRpbmcgdGhlIHJlc2V0IGNsZWFycyB0aGUgZXJy
b3IgcmVjb3Jkcy4NCj4gPg0KPiA+IFJFUkkgZG9lcyBub3Qgc3BlY2lmeSBob3cgdGhlIFJBUyBz
aWduYWxzIGFyZSB3aXJlZCwgc28gb25seSByZXF1aXJlIHRoZQ0KPiA+IFsuLi5dDQo+IA0KPiBS
ZXZpZXdlZC1ieTogS3J6eXN6dG9mIEtvemxvd3NraSA8a3J6eXN6dG9mLmtvemxvd3NraUBvc3Mu
cXVhbGNvbW0uY29tPg0KPiANCj4gQmVzdCByZWdhcmRzLA0KPiBLcnp5c3p0b2YNCj4gDQpIaSBL
cnp5c3p0b2YsDQoNClRoYW5rcyBmb3IgdGhlIHJldmlldyBhbmQgdGhlIHRhZy4gSSdsbCBjYXJy
eSB5b3VyIFJldmlld2VkLWJ5IGludG8gdGhlDQpuZXh0IHJldmlzaW9uLg0KDQpCZXN0IHJlZ2Fy
ZHMsDQpMaWFuZmVuZw0KPiANCj4gDQoNCg==
