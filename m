Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796603810;
	b=0lksHwfLz6w6i/lN8daEWR7FCJeJK6ruZLfjLp0lOtHeggvL0q28A1Azb7N+JetkgKvh
	 q2m3WOkESgsnUa644h0gsUCC4v/S9AQobnPMhZi9qBupPNPcpJkeKXILZRzde35XvGHU5
	 1A5ON+26ozSmyXAK6ewqbq5ZiiWVnHKgnyrBkl7ahNaJRgGQKgAvsfVHs/he/vWuAi/c1
	 r9NoUZoWdkxjSClcNmJxdExcMcD2nUUmIiToMhIsxomzkB25TAhtbfnFJ2IsaEYYJJyQ/
	 hanv2+RB4l3zU880Y+6pV/tu1JlTL6S+6TGDEYIAGUo78ukgGQoriEUohun+k3LrPeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796603810;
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
	bh=0ff9QwXxmWpZ1afZHDKB6e9qeGn9ORyUybJZmb07Juk=;
	b=z8/9yXqkYfmRZAnHRhRf5rsST3JrTjVH8xHkGSX2M6gA3rE7rTU8cibJ0o4fjrMGnP2K
	 +Ozri8cs9zer+WB+NVEDLs3aukF5yfYfenXfLHu7pn67SkA4jMMHW1XnzXYA5NQ9rk4gK
	 7ZWx/u7Ea+HHl6W2KdHJ7fQ2dlLFPorW/7k/wNGBct00XFAdFxaJEfe5Nv2EDObWUxp7J
	 Bn8JFZlnzvC23Ka6pRQbVsDJZGYxPzgrgDCjM2YWdGQgemAHegEQESUfDOlmlRTgvu1/f
	 1tPkTAPLFOzCIx3vAbQcq0jIfH2/BOs6Qvl2GpjTKeBmvG09gZfijn9hCUZGTn8KTpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.103
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2103.outbound.protection.partner.outlook.cn [139.219.17.103])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079F7606A31F;
	Mon,  7 Dec 2026 00:36:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=jSSh38nRM4de5DtaXVBHk1sUsv4WQ7ttWCfBTeei//LYw2pvp090oodiov70QSkWtcI99Y/xNRwIu96RA7pzJlW1oEyW0+6G3fndnoa4zHPGYxl0rYe+sHIc8xkc0JQ4psgEOI9Sksz/JvX+WvOo6uqoopGM290LFGlF3JYMvrVMiFBZrT+0jCrTxupgolsw/xxptV8YBG2X82GH02M5TeXmVuJhhQuX3H0qzo8DlQgQFTuuByOqQcIt5YnmPxncARjA47K+58/Vea9LzE5XGaLEQl6lHPHEflmzWr8EvVfVnqbqG2OhAbcEHIzNIFF8dNST1i2g8r54aA/apzsMbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0ff9QwXxmWpZ1afZHDKB6e9qeGn9ORyUybJZmb07Juk=;
 b=DYWo6CroJkRrgRdiOkgSV6RicrO9dtUzpvUK0xoU56IBdGGkEr2LSBRgWNmMBOon76XGl1mBspmeRAkyDoHIyzXfxBz0R++gLJzrCrh6H02saEtL06ciUclAfSlIEq/bVdm8+NV0GjTqLnA4Kkpkleav3zsLgOrIgGfLcQh5LHHG6iws9V1RFaqnVFCb2NRmT5BSg82x3aKeKNfJFY7HWibk4kubjfuT9BRQ3XGzZ6DuS/AoYnzqmg9Xg/4PPZI6CtkL19uuCXTqMktL9z7/k66Qi+lYJS6pQBhNKBnSBked4HIlhMk3b2lq7/Hg6XlmmMcKJ68hYBhNfJcwRbyNkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0529.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.13; Mon, 7 Dec
 2026 00:36:36 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0639.015; Mon, 7 Dec 2026 00:36:36 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: =?utf-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
CC: Lee Jones <lee@kernel.org>, Corey Minyard <corey@minyard.net>, Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	<conor+dt@kernel.org>, "mfd@lists.linux.dev" <mfd@lists.linux.dev>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"openipmi-developer@lists.sourceforge.net"
	<openipmi-developer@lists.sourceforge.net>
Subject: RE: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
Thread-Topic: [PATCH v2 2/3] mfd: Add StarFive JHB100 SuperIO driver
Thread-Index: AQHdg7WeZ3BqOr8fMECPXw+rBYE4tLdMi/oAgAQyBDA=
Date: Mon, 7 Dec 2026 00:36:35 +0000
Message-ID:
 <BJSPR01MB0577F045463A52FE9EBF29DE85572@BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn>
References: <20261204060623.2994008-1-mason.huo@starfivetech.com>
 <20261204060623.2994008-3-mason.huo@starfivetech.com>
 <axJ5xUOIotm8RR74@monoceros>
In-Reply-To: <axJ5xUOIotm8RR74@monoceros>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0577:EE_|BJSPR01MB0529:EE_
x-ms-office365-filtering-correlation-id: c73c7557-9855-4d4c-b516-08df53fa2661
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|4143699003|10067099003|261022075727099003|38070700021|261026121527099003|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info:
 lL3T9/XOYRJwvMhhvNHfyIdpZw2GUC1HBOucF/nhhMuzQN57vgG5hSIdftUksabZXOVFm6NMGj7H4DAqn/np4L2v+nCjLinwQWfdLWP0MClre62e5ReVCymzcUvHxywB34SdOrZbEQv8pHtyy3o9bKPVg7tw+bheP8ANJVHHFlLBiTXwLMQdr5/JUL21/9c89JmMEajx/TA2Nx+DQzpY+phZHiN2w1Y/qkTE7DsyJ7PWIKHB2lktsO2AVZKxjG5szTGY5Xr1YyKhdb+YfvoPp7hIOmwt9IN/6CWDjxUiZWqvpRiMwSothPkpZND8LHcI52nEErzSsq+i6HRGemO3KICQdmXV7OTbmrw1dAAu+KpporsuT+8rGKIucP1dcghSGGDp8N66qpzwgDA/PsxUub5hn1wX2hFDOtjhFFDxBTN6wMjzn2BgQgjX7X1FojgRiZ/Go8AH0G/my0XjerIxYJAK/Gt92z8+zlaruXetE0Rt1KJ6pxbmh4EkJivNUm8OFlGN11aYCsY+6X8Hu9gUOKrHnh+K7LhAd34Ovn80DN3BnrRx2RyPuHYeuaaCh8mP
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(4143699003)(10067099003)(261022075727099003)(38070700021)(261026121527099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bTRwMzBFMHh3eHhxYy9ndDZtR2pnRlhQYVF5cFA0TDY3NndxNFF5ajUzQzVo?=
 =?utf-8?B?K0hvVVFEVkg2KzNpNlVkZnpVci9QWnhYNEg3RDB5NGp1UFZDV0phZ3hBRWNH?=
 =?utf-8?B?bHc0Q1NPRHlNRXVwVEkwVzFVWnRza1hnLzBzZitBbzBhMXRRcHVoQk1ia3Zj?=
 =?utf-8?B?bE5zWGJNSGpXa2ZwUmN5VzZGa1lhQTRJaGIyaVlvdmxIUk5rUXdsdG5SZkZ5?=
 =?utf-8?B?Sm54TnBqLytENEM3RDdWTENuN1ArbGJjT2VVZzBZVE5LVWx6ZkZpK2hGNEww?=
 =?utf-8?B?cFVrd1E3QUtXOEtid0JIbWFQSXlUZmNFNFdYeDUrbGFtbU02SGVqRnVjMzhx?=
 =?utf-8?B?N3BBa2dwVUNrM0VNcGhINkJqSU9pMXEwaFlCRWhGNGpFRFR0M1pIdnkrSGs1?=
 =?utf-8?B?UFdwQ0ZPVmQxbGMxai9RakwzdnBheXdVMXBMUkh2VXFFUDRtdlEvQkN6bm9a?=
 =?utf-8?B?QlNZOHpTY0dHS01tZUYrNk5KZmIyQzhkWHhYNFNjK0lybTFNdExqRWFXWUsz?=
 =?utf-8?B?WHFpYWkzYkFvWEhkMCtJdG9lVlNsRGhjbDMrTEhUTDMyRWZ2eFRwbTBXa1R1?=
 =?utf-8?B?RDI4bGdIa2JJNncyRCtEcmxwL3ZISkJCSlZ1bmJsa0c3eTU1bkFENjk1aFNx?=
 =?utf-8?B?aHlPME9VL2VhQWVLL0hEK05NZDV3UVBVOFEyc0tQYTZvMXZYNDdHV0kyN2dL?=
 =?utf-8?B?QVJMcG4vZGo5dUl5blpEdy9JU2RzK3J0b2xCRWwrN2RnZjhwQXR3VDNnci92?=
 =?utf-8?B?YXZFbUZLWnIvVDdFc3BjODh0Z0pocmw1ckZmRHhsaE12NWFzNWNZMEJLWlVm?=
 =?utf-8?B?VnFaelRCQS9IMTFWK3hZMnRBUWpBMGIrcWptb3VUVHBxSzZVVW1rUjV4Q1p4?=
 =?utf-8?B?RlVEcnNRbkN2YUUvZStua29uSVRWVGZyOFVqdmJjZGtDdkYwc3FqY3ZJMDJL?=
 =?utf-8?B?eFRJN1l4MTdtSGZ0RkhqNUJDMm9BODhJUWpidml3RTVXcldDZW1xaFRuVmdr?=
 =?utf-8?B?ZWxwc2VPakF2bDk5YzhCUkxnV2w0aUwyMzBJaWFldXB1WVBjQUVZSThMOERx?=
 =?utf-8?B?a0Z2RUgxUkJKUE5TSWk2T1Y4c0lkQnF6d1QzbWFJVXJENjRWWlk4dmFpNXRr?=
 =?utf-8?B?WXp2ekZ0MVRkUENLK0lXZUhSVy96d1lMN3BjbVgxbXJNWmpZOFNsT090bDV6?=
 =?utf-8?B?U0FuTmhsQksvSTdpT0RUbC9xSjQ3S0VTdlR1N012MFNHaGlGNllkSFRjWS9w?=
 =?utf-8?B?STV0YVQ2NTR3UkpZTG9odkNIaW9zU2IzbXZrOTRlb0V6UUU5QjFudkNVOU9a?=
 =?utf-8?B?V2pxcHRpVGhvemNWL3pwZit0TENuMVhWMytsWUtPQk85SWtmQURKL3UvNkxw?=
 =?utf-8?B?emFPY1ZndmQ4K3B3dVBTZHRqaUZtSGxRYzJGdXVjZUVId0dHMlMyaFdIQlZy?=
 =?utf-8?B?MFByR2tDT0dnczJTRlFwYXpibExpQTZoZ0t3ZnhlY1RHS0RoemxURGxLUTlV?=
 =?utf-8?B?V0taK2tmaXFGYm0xQWNPbWNwSnhpSXg3eXFuNThIQzZCZXFIa1pyTVh0a3dl?=
 =?utf-8?B?M1RqYVBBSGFIcFBXUGVoNldibjZPV3Jsd3ZYWjFMejRnWTZTeVdkOHI5M0Nv?=
 =?utf-8?B?VVJvK2FvTzhiTjdSSUVWS1lyTSszdGx3bWlTd1FhaENRcTYzN3hTUTJhVkpF?=
 =?utf-8?B?ai9TYXVwS2ZGNFVCQTVndyszYlhBVVVtSWllZFhVSTExeGFWcVpaM3BPM1J5?=
 =?utf-8?B?czlHbmVLN2JaNktkUGRxRUVJVEh1bzNnV0svNWQ1TkdwbXZiL1ZVMlhOQ1ND?=
 =?utf-8?B?VzhPZExqOTI3dTRKZCtyVi9VUUdOZFhGU0IzdnJNdGd2c2VNTEZzdnhnL3Z0?=
 =?utf-8?B?b3M3WG56YlArRHp4L1FHMytHVTNKcnk2OUtlem0reUF2UkhGWDYyNjNHc3VQ?=
 =?utf-8?B?WDYyNTdQa1BkcyttOVE5eXVNYUVDYUlTWTRqRjdwbXJCN2lxVXNPemZ3NmZ0?=
 =?utf-8?B?SVVxb1paSlVXR0hpWlhoMU1VMXZPWSsyRDZjUTN2NmhpT1U5K0JDcFZ3VmRk?=
 =?utf-8?B?ZU9NSXlkUXU4S3c0L2NXN1F1dWpscHZPYndzTWZ6bFJVS3d0azNYZ0VXbS9M?=
 =?utf-8?B?cEpDV1ZIR0d0ZEZPdW9ybTlOZnVPQW5kZWIrM0VYZ2JFak02SVVndGJYeEdD?=
 =?utf-8?B?b0pvb2F6blo0VTJyckFGalFKZG1FV3g0aU91RkxoYVJRMUpzYVNING1jSjND?=
 =?utf-8?B?UC9XNWNwYlhnWjlHYTQyOG5UMUQ1a3U3ZUtIZmt2VFB3MWRoWCtneUJWa1RH?=
 =?utf-8?B?ZjAzTlBGdWNxTUNpNEZlZGN4Ymd4Sm1kRllUbFZZeVV3QzU3RiszZz09?=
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
X-MS-Exchange-CrossTenant-AuthSource: BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: c73c7557-9855-4d4c-b516-08df53fa2661
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 00:36:36.0236
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: +OmT7dVPhO482SoXzVNieLdXq+d1a4LymM7GozrEpQvIC9w779CZrsAkBX260z5evw2d1rz6p/q4B9Yr1NGr2V/9QZIQcHgEJthqqmx3FK4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0529

PiBGcm9tOiBVd2UgS2xlaW5lLUvDtm5pZyA8dS5rbGVpbmUta29lbmlnQGJheWxpYnJlLmNvbT4N
Cj4gU2VudDogMjAyNuW5tDEy5pyINOaXpSAxNjozMA0KPiBUbzogTWFzb24gSHVvIDxtYXNvbi5o
dW9Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4gQ2M6IExlZSBKb25lcyA8bGVlQGtlcm5lbC5vcmc+OyBD
b3JleSBNaW55YXJkIDxjb3JleUBtaW55YXJkLm5ldD47IFJvYg0KPiBIZXJyaW5nIDxyb2JoQGtl
cm5lbC5vcmc+OyBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+Ow0KPiBD
b25vciBEb29sZXkgPGNvbm9yK2R0QGtlcm5lbC5vcmc+OyBtZmRAbGlzdHMubGludXguZGV2OyBs
aW51eC0NCj4ga2VybmVsQHZnZXIua2VybmVsLm9yZzsgZGV2aWNldHJlZUB2Z2VyLmtlcm5lbC5v
cmc7IG9wZW5pcG1pLQ0KPiBkZXZlbG9wZXJAbGlzdHMuc291cmNlZm9yZ2UubmV0DQo+IFN1Ympl
Y3Q6IFJlOiBbUEFUQ0ggdjIgMi8zXSBtZmQ6IEFkZCBTdGFyRml2ZSBKSEIxMDAgU3VwZXJJTyBk
cml2ZXINCj4gDQo+IEhlbGxvLA0KPiANCj4gT24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMDI6MDY6
MjJQTSArMDgwMCwgTWFzb24gSHVvIHdyb3RlOg0KPiA+ICsjaW5jbHVkZSA8bGludXgvbW9kX2Rl
dmljZXRhYmxlLmg+DQo+ID4gWy4uLl0NCj4gPiArI2luY2x1ZGUgPGxpbnV4L3BsYXRmb3JtX2Rl
dmljZS5oPg0KPiANCj4gUGxlYXNlIGRvbid0IGluY2x1ZGUgPGxpbnV4L21vZF9kZXZpY2V0YWJs
ZS5oPiB3aGljaCBpbnRyb2R1Y2VzIG1hbnkNCj4gdW5uZWVkZWQgZGVmaW5pdGlvbnMgYW5kIHRo
dXMgdW5uZWVkZWQgYnVpbGQgZGVwZW5kZW5jaWVzLg0KPiA8bGludXgvcGxhdGZvcm1fZGV2aWNl
Lmg+IGFscmVhZHkgZ2l2ZXMgeW91IG9mX2RldmljZV9pZCwgc28geW91IHNob3VsZA0KPiBiZSBz
ZXQgdG8ganVzdCBkcm9wIDxsaW51eC9tb2RfZGV2aWNldGFibGUuaD4uDQo+IA0KPiBCZXN0IHJl
Z2FyZHMNCj4gVXdlDQoNClRoYW5rIHlvdSBmb3IgcmV2aWV3LiANCldpbGwgcmVtb3ZlIHRoZSBo
ZWFkZXIgZmlsZSBpbiB2My4NCg==
