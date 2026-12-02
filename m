Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.98
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796172494;
	b=0fjDDWbMQLFhD1vum+u9ofz1YPybqhrL7ulSkebjAt80BrK/luWnMm0pn5C5OzmgF5e9
	 f2x/WwE+qxapmWDe3Sd9r9WWP6GVVAzUPLCjTbvqcfyW1FEXcOaLCniZABjn3kHlm72c/
	 NK0W4TVedgl7GYelxoyh/PNUmvYY+ITCzYmEGyPWWN7oLDD8BR5SNmnKQkIVvGf3fDMsn
	 stNM6Opa9lsT85RQsJUjQ+d93bZHrL787EFHPL7OngTS+TXqJwkELO4h2pKzFMvXLaAxO
	 +ocENcXtbGNUGDKiSGgqngRopIC8voDGP0aqxofT723zk/GaCHBx0kzF6DHWPKS+YHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172494;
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
	bh=w/5j9tFIMSJg+sgre92U1gOpAX0arFR+Zyon9rgC7cY=;
	b=TQkbpNfJ7+zcrNR2Nna7lsGiEmN5mMB+nO+VnUqPrnHkPlDh83rIGaAGQu2xqNBILBys
	 YI+s49cEoZD6ncsRIxAqa/TfvDLEW13RddorhEHM2IJhkbOlHDP8r2FlEdZmE+KQ5Hf4U
	 Uh0L9Rg83rLbedVHRQEIWNNE1Og7RUnK2w/w9JTesKcb7YlEXzA0MLTPLp3tvrzPQJf33
	 /ylt2IC9y5/SePmi/wDfdszZtmDlJdpdJ689BtnWYScxJ/oDqvjleePs/lqhcUne/35/d
	 knjC1i3UrO9AgLmL8APBGjCkG0yuDpQfoJeQj44I7bpOc7aYzw5EtV4slVl8aMs+BBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.17.98
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn (mail-bjschn02on2098.outbound.protection.partner.outlook.cn [139.219.17.98])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C2F606A31A;
	Wed,  2 Dec 2026 00:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=VcsXXeKSXZQWRB2uJkxkdZRVQDuoQze50vWcm6SoMAsVUTxWJQEQeRFkGliPKytTMzMTeVha8IMK+B/fFg+GeuZ0+dYfv+xAFbdDPX374qYyevhFf19Vad8CPgd4EyzdnxkPnmM98v+3eEz1mQ/da3AgH6XkrNg+cqnfRbVDNQU8gBhE7SKFLc3Kj2c3CEoGLeSx4YXWE8ZJYelkrAuwy/NVjRzG+SVbOxhvy6DuUcybZy2wfhgsWBgd3WFlDf44AbL3/3LABeHdoLahSBRAxFaxB82lk3M5PKmhchbdvP4EP8QsPyOdiFXDjDKUDEmqgjzDfhAzP4xBBrtX5ugiJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w/5j9tFIMSJg+sgre92U1gOpAX0arFR+Zyon9rgC7cY=;
 b=ZA4c8fRM6hf5eAyacYT63AZQkvJriuO5ABuoW6wMpCcoc+Si+fuGusooS5C5KY8o4YrnH5HFELP4iXWX6CvEkacfPAHRJbJBJ7sSi/07sf1/hhBd0eB3F8v3DE3a4r4N3NHkN6s2D+AUkWTY1WW9sIrCrte+3VQl2mXNtjlruQ2n67n843CRc/peT40qGMs0qzBdTWylI7hXtI5v3e6r3AOojqNy5E/+neiO+ACJMOh2jTCAXrSnSTPLBEOtGpQph2QMeOJXkR/3FluZfM9Bk+LS2ubwyDg5K7OD59eKSd3asjF/ylDrIxvaPSt4Ox4p3kzuQ6eUfyp7izY9SENAQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:d::12) by BJSPR01MB0499.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:f::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.17; Wed, 2 Dec
 2026 00:47:54 +0000
Received: from BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn
 ([fe80::c362:8d6f:de71:524d]) by
 BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn ([fe80::c362:8d6f:de71:524d%7])
 with mapi id 15.21.0592.012; Wed, 2 Dec 2026 00:47:54 +0000
From: Mason Huo <mason.huo@starfivetech.com>
To: Conor Dooley <conor@kernel.org>
CC: Corey Minyard <corey@minyard.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"openipmi-developer@lists.sourceforge.net"
	<openipmi-developer@lists.sourceforge.net>
Subject: RE: [PATCH v1 1/2] dt-bindings: ipmi: Convert starfive,kcs-bmc to DT
 schema
Thread-Topic: [PATCH v1 1/2] dt-bindings: ipmi: Convert starfive,kcs-bmc to DT
 schema
Thread-Index: AQHdfHlhfVp2ok8hpEyKC19VHjhwybc/FnCAgABokVCAAS0dAIAIRp/g
Date: Wed, 2 Dec 2026 00:47:54 +0000
Message-ID:
 <BJSPR01MB05776CCE1E80B0E868F3D014854C2@BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn>
References: <20261118062526.1436893-1-mason.huo@starfivetech.com>
 <20261118062526.1436893-2-mason.huo@starfivetech.com>
 <20261118-repackage-backlight-1bdc5955a8d2@spud>
 <BJSPR01MB0577DD87B6BE14E93640FD3A85432@BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn>
 <20261125-outbid-ritzy-705bdb883059@spud>
 <BJSPR01MB05775189EDBFDD5307F1003585422@BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn>
 <20261126-exclude-roundish-2cf1cf4874a9@spud>
In-Reply-To: <20261126-exclude-roundish-2cf1cf4874a9@spud>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJSPR01MB0577:EE_|BJSPR01MB0499:EE_
x-ms-office365-filtering-correlation-id: 99599526-386d-4dde-b5e1-08df500de684
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|4143699003|261009223027099003|18002099003|22082099003|3023799007|56012099006|10067099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261021121427099003|261026140227099003|261021135927099003|261021123027099003|38070700021;
x-microsoft-antispam-message-info:
 PYSvCMT++W6mqOc2BTA/peBD1wAox5CUCjx4O3IYsRjLVcb481RaKcIvSRGpOLxLhT5kN7kGNcC7fHXDdtuXebdku8Ys04G/eKp04PPwxlp797VCKo4knnvdPsn155FuiRsAz+xBl57wt1uQiRmp0YqOyb+xkGwFd+Rn9pIR8CYjTQFFl86GAQsntUQx+EaCgNJX3Fyb134i9lJMRILFaJ0aRYxvrAVmeozyOOD0ZZVWl1W8RXIrY+BzXSm1Eum/Awls9a5IAwlh7qzeR+q5CexGqlsL2m0R9ztLN5qzpEIkCfGwT6EdJdfMpxJNlIzKXVXKEsNXfPsRpIZcEuzAXT1sAHbTUUzmZc03HeLZeq55T0D5pMBgRqQTQnOogFsBDxGemKmIh2A0ny0i2DuVWE0vOMgBMm+KUIhvIStFrI1LSoIuJWpaQyDJPWZKDPlU1oYP6YrtcPGHYE5qeA0CBHLmkJg4DYt7Ixve5hNa79t1NNFt1hk624ngeIy/7+1OT9ouIqvSJJyNFxYgA1JvQyKlbGbheZLC548+eUJhD7nnLtIGgEhrwQpFhASJgXwN
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJSPR01MB0577.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(261009223027099003)(18002099003)(22082099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261021135927099003)(261021123027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RUh6ZC9XMnlKT0xTOUltRW56NUk2REFHTHVSakNITitMNzhxTTRJODNGelBL?=
 =?utf-8?B?djlvZzNjYnk3ck43VllucWlXVnAwSDZkbFc1bmM4TG01WDNuaEI2SXdXZlgy?=
 =?utf-8?B?YlhVc2pkRklycDExWE54aW93WW9rck5vNTVEdlVIOURVdVhiWHgraEpHTWJw?=
 =?utf-8?B?WFFyalhrdkVhOG00TVV6UlE3bUVWUWlZQU02ejVaUU1QZWVKdGdLVEV3RFo5?=
 =?utf-8?B?bGpZbzVkZW9reTNxYWZBKzhSRk9nUGVrVlJ1cldwQzd1d2JOT0VURTdHOERn?=
 =?utf-8?B?ajVEcFN4d2l1Z2hReDB1dnd3VnltZHlDOTFKWUdnU05wVXp6Y2M1RW13QUhu?=
 =?utf-8?B?UndzUGN3U1dKZFRSQ2xKTldORmdhdjlmWXVBU3ZCWUNucHVrN0Faa0dSdEJ0?=
 =?utf-8?B?Y1BpNEVhaFhDY3NSL0dRcWtxZGVjM2VYak4vbnFZczNYWFZLajR3NlYzT3BB?=
 =?utf-8?B?NFJUUzJMU0M5bHV2QVJwaUNSdkZ0VTFEUjJLekhJNWJjbXZSM0RiNmJOTkpC?=
 =?utf-8?B?RVhQWnVqU0RSeVdaOEJvQVc5MUVxeGd1SUt0K1RQdEdlM3p6alJiQXloSHh5?=
 =?utf-8?B?M1N5Y1BWTzVRNGpqMGo5bVY3RVp1YUxrUFl2OEljUEk3bVhaWFJ5MDZYZGI0?=
 =?utf-8?B?K3NEQnB3cUJSekszY0hQTmJmSjFCbWhkL1RUVGZsTmJCdTJXOE5DcnhIaHpv?=
 =?utf-8?B?MWlCRUdsdmVzYzBINDFWTkZwSndIRTFVWndid3hZK3BzakxHZklObnVtKzly?=
 =?utf-8?B?UzJ2bUpML1FIZ0NDdU92MVRXMmNhMG02L1ZKbjFLWk5JcEF4ODQwZ2pmZWE5?=
 =?utf-8?B?blRuWUZxYW9lNmQ2dVRQUThWOEFnamNsOXNBWVV6R0tYM2x6Z3NGQmcvcVp4?=
 =?utf-8?B?QTNUdmJoTk5sSjI1emEwa0lTY0lSY1A3cUNlZWJZNy84Y3RCNmt4dkFGNENG?=
 =?utf-8?B?ZzRWSGRmWWpqTndwYkN6UVJ4SEt1N09MN2tGQjh0UjM4M3F3UWROK2YzQ2Zu?=
 =?utf-8?B?ODl0UEJOZHFkdXRhQk9zam95bFRMZEdwQWVENW9tOGlSc3U0clQxK3BlVnlx?=
 =?utf-8?B?VFJhNmdtRkVIdTI4WU00dVJBNE9zc3RkeWVlUi8xRGpIZVdyNXNEdmFjcVdW?=
 =?utf-8?B?LzJzV3lDSTRweVBkME4wTWFDTXExWm1pUUhJdGNsUHg4R2VlNTkxamRYeEw5?=
 =?utf-8?B?bjhDdlluemRHZktGQ1ZJcGFndkJJSzY1Ly9TYVlEMnZzVHZyWFZ1dk1GSFJr?=
 =?utf-8?B?bzByWkU2VGk3c0s5TlRFazVobDl4VG9xSmFjc3ZCVW9MYitKTVlhVW5TVzBz?=
 =?utf-8?B?WjNWZm4rWlJucngrRXJvYm1SbGxUUGZ0RDFWaHNvRUxWRzZ4TUY5Z2cvbmh4?=
 =?utf-8?B?WnliYnY4YWdqSllsbHdKNkhpeEVEY0x2NmFSTXFMOHZyOXBlcGwzelQvd3M5?=
 =?utf-8?B?bjRwTXI0d243REVXSmxzc0oxZXdJYVVUZXl6MEVVaWZFaWUreU9XckpqNlV4?=
 =?utf-8?B?Zkg5VmplNmw0WkdjOHdYb2lXdGdWUmtVWmlBNXI0NmwxZXcrRzJWSEovaDEy?=
 =?utf-8?B?SkxNdjlUYXltcHhRNmlYTFFtL29FYlk5WVZ2VlpVNkhTNkl4d2YrdVN1U3Ra?=
 =?utf-8?B?RnZDM3pzaTgwcmFPNnhQNnFqWC9vNk5TUFUyMmNTS0QvVWZJRHE2Z0R6NmUw?=
 =?utf-8?B?bU9xUEEvZ3JVMVY2akNmNWZRNE1oTFRQc2s4Qmd0ZTBpOXk4WnhTS01hMjd6?=
 =?utf-8?B?ME5VMDJZS2kwWE5ENVE0VTltVEZ0MlY2bXVUU1NPQVBmcUV6dm9DSE1xaHgx?=
 =?utf-8?B?cHdoYlVpQll2ZkxycnY0LzNXNkdtcU1aVHR3ZldlWTZmOUd2V1U3YW5MakhT?=
 =?utf-8?B?TTljVE90K3pRa2R0Z2hzRnByRFpjcHRGaEYwVmpTMy80L1l6N3JSdUJaVkJy?=
 =?utf-8?B?SlNZMnBtY1UyeVNFLzJwWDErSkVGVzZoN2FISTE0bnEySC9lYWRCU1J2S0xu?=
 =?utf-8?B?QnNJU1VQZTVOcVlJZHBFYldsbzZDRitydkZqZzJyTWFRY3ozSGt4SndnUEFS?=
 =?utf-8?B?WjFSWnJYM2dmL29HUS8vQ3c5NUNONy9BU3V0eCtldUFLTzVoMU9wSG9rOVVw?=
 =?utf-8?B?b3lhb1c1NU5pTmhscWFXVExEUE1jQVF2VXhtYkpEVWRueHljOVkxNndHTGhP?=
 =?utf-8?B?aWJ4bTF1eTB1V2lSWFlkYXRnQ01vUStFTFZ5MXdsOGZUY1U5UnBaejB1MitS?=
 =?utf-8?B?Q1NIRk1BdnpLL2NGT1lDY2hXTEw1Tm0vcUNYNjBmMXBKS0ZVaG1QU1YxMnA0?=
 =?utf-8?B?OStVQ0trNTJlaG5EV1NIYmZVazRSdHZVblFOWVAraWIrWmtSeTVNQT09?=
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
X-MS-Exchange-CrossTenant-Network-Message-Id: 99599526-386d-4dde-b5e1-08df500de684
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 00:47:54.2100
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Fw77qV/vaBdpuQkYwPWHgficax9xQne8l9Uy8SIuxFUusjqpdjoNeQfM/Y5tun/KSTzcfEk96Rzm7HJWw51/SA5vvQo4J3JLqr66KVsS+wc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJSPR01MB0499

PiBGcm9tOiBDb25vciBEb29sZXkgPGNvbm9yQGtlcm5lbC5vcmc+DQo+IFNlbnQ6IDIwMjblubQx
MeaciDI35pelIDI6MTgNCj4gVG86IE1hc29uIEh1byA8bWFzb24uaHVvQHN0YXJmaXZldGVjaC5j
b20+DQo+IENjOiBDb3JleSBNaW55YXJkIDxjb3JleUBtaW55YXJkLm5ldD47IFJvYiBIZXJyaW5n
IDxyb2JoQGtlcm5lbC5vcmc+Ow0KPiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprK2R0QGtlcm5l
bC5vcmc+OyBDb25vciBEb29sZXkNCj4gPGNvbm9yK2R0QGtlcm5lbC5vcmc+OyBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnOw0KPiBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZzsgb3Blbmlw
bWktZGV2ZWxvcGVyQGxpc3RzLnNvdXJjZWZvcmdlLm5ldA0KPiBTdWJqZWN0OiBSZTogW1BBVENI
IHYxIDEvMl0gZHQtYmluZGluZ3M6IGlwbWk6IENvbnZlcnQgc3RhcmZpdmUsa2NzLWJtYyB0byBE
VA0KPiBzY2hlbWENCj4gDQo+IE9uIFRodSwgTm92IDI2LCAyMDI2IGF0IDEyOjM5OjAyQU0gKzAw
MDAsIE1hc29uIEh1byB3cm90ZToNCj4gPiA+IEZyb206IENvbm9yIERvb2xleSA8Y29ub3JAa2Vy
bmVsLm9yZz4NCj4gPiA+IFNlbnQ6IDIwMjblubQxMeaciDI25pelIDI6MDYNCj4gPiA+IFRvOiBN
YXNvbiBIdW8gPG1hc29uLmh1b0BzdGFyZml2ZXRlY2guY29tPg0KPiA+ID4gQ2M6IENvcmV5IE1p
bnlhcmQgPGNvcmV5QG1pbnlhcmQubmV0PjsgUm9iIEhlcnJpbmcNCj4gPHJvYmhAa2VybmVsLm9y
Zz47DQo+ID4gPiBLcnp5c3p0b2YgS296bG93c2tpIDxrcnprK2R0QGtlcm5lbC5vcmc+OyBDb25v
ciBEb29sZXkNCj4gPiA+IDxjb25vcitkdEBrZXJuZWwub3JnPjsgbGludXgta2VybmVsQHZnZXIu
a2VybmVsLm9yZzsNCj4gPiA+IGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnOyBvcGVuaXBtaS1k
ZXZlbG9wZXJAbGlzdHMuc291cmNlZm9yZ2UubmV0DQo+ID4gPiBTdWJqZWN0OiBSZTogW1BBVENI
IHYxIDEvMl0gZHQtYmluZGluZ3M6IGlwbWk6IENvbnZlcnQgc3RhcmZpdmUsa2NzLWJtYyB0bw0K
PiBEVA0KPiA+ID4gc2NoZW1hDQo+ID4gPg0KPiA+ID4gT24gV2VkLCBOb3YgMjUsIDIwMjYgYXQg
MDE6MDc6NDZBTSArMDAwMCwgTWFzb24gSHVvIHdyb3RlOg0KPiA+ID4gPiA+IEZyb206IENvbm9y
IERvb2xleSA8Y29ub3JAa2VybmVsLm9yZz4NCj4gPiA+ID4gPiBTZW50OiAyMDI25bm0MTHmnIgx
OeaXpSAxOjU4DQo+ID4gPiA+ID4gVG86IE1hc29uIEh1byA8bWFzb24uaHVvQHN0YXJmaXZldGVj
aC5jb20+DQo+ID4gPiA+ID4gQ2M6IENvcmV5IE1pbnlhcmQgPGNvcmV5QG1pbnlhcmQubmV0Pjsg
Um9iIEhlcnJpbmcNCj4gPiA+IDxyb2JoQGtlcm5lbC5vcmc+Ow0KPiA+ID4gPiA+IEtyenlzenRv
ZiBLb3psb3dza2kgPGtyemsrZHRAa2VybmVsLm9yZz47IENvbm9yIERvb2xleQ0KPiA+ID4gPiA+
IDxjb25vcitkdEBrZXJuZWwub3JnPjsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZzsNCj4g
PiA+ID4gPiBkZXZpY2V0cmVlQHZnZXIua2VybmVsLm9yZzsgb3BlbmlwbWktDQo+IGRldmVsb3Bl
ckBsaXN0cy5zb3VyY2Vmb3JnZS5uZXQNCj4gPiA+ID4gPiBTdWJqZWN0OiBSZTogW1BBVENIIHYx
IDEvMl0gZHQtYmluZGluZ3M6IGlwbWk6IENvbnZlcnQgc3RhcmZpdmUsa2NzLQ0KPiBibWMgdG8N
Cj4gPiA+IERUDQo+ID4gPiA+ID4gc2NoZW1hDQo+ID4gPiA+ID4NCj4gPiA+ID4gPiBPbiBXZWQs
IE5vdiAxOCwgMjAyNiBhdCAwMjoyNToyNVBNICswODAwLCBNYXNvbiBIdW8gd3JvdGU6DQo+ID4g
PiA+ID4gPiBDb252ZXJ0IHRoZSBzdGFyZml2ZSxrY3MtYm1jIGJpbmRpbmcgdG8gRFQgc2NoZW1h
IGZvcm1hdC4NCj4gPiA+ID4gPg0KPiA+ID4gPiA+IFRoaXMgaXMgbm90IGEgY29udmVyc2lvbiBz
aW5jZSB5b3UgYXJlIG5vdCBkZWxldGluZyBhbnl0aGluZz8NCj4gPiA+ID4gPg0KPiA+ID4gPiBU
aGFua3MgZm9yIHRoZSBjb3JyZWN0aW9uLCB3aWxsIHVwZGF0ZSB0aGUgY29tbWl0IG1lc3NhZ2Ug
aW4gdjIuDQo+ID4gPiA+DQo+ID4gPiA+ID4gPg0KPiA+ID4gPiA+ID4gU2lnbmVkLW9mZi1ieTog
TWFzb24gSHVvIDxtYXNvbi5odW9Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4gPiA+ID4gPiA+IC0tLQ0K
PiA+ID4gPiA+ID4gIC4uLi9iaW5kaW5ncy9pcG1pL3N0YXJmaXZlLGtjcy1ibWMueWFtbCAgICAg
ICB8IDUzDQo+ID4gPiArKysrKysrKysrKysrKysrKysrDQo+ID4gPiA+ID4gPiAgMSBmaWxlIGNo
YW5nZWQsIDUzIGluc2VydGlvbnMoKykNCj4gPiA+ID4gPiA+ICBjcmVhdGUgbW9kZSAxMDA2NDQN
Cj4gPiA+ID4gPiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvaXBtaS9zdGFyZml2
ZSxrY3MtYm1jLnlhbWwNCj4gPiA+ID4gPiA+DQo+ID4gPiA+ID4gPiBkaWZmIC0tZ2l0IGEvRG9j
dW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2lwbWkvc3RhcmZpdmUsa2NzLQ0KPiA+ID4g
PiA+IGJtYy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2lwbWkvc3Rh
cmZpdmUsa2NzLQ0KPiA+ID4gPiA+IGJtYy55YW1sDQo+ID4gPiA+ID4gPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NA0KPiA+ID4gPiA+ID4gaW5kZXggMDAwMDAwMDAwMDAwLi4yY2I5MWQzMjFhMzINCj4g
PiA+ID4gPiA+IC0tLSAvZGV2L251bGwNCj4gPiA+ID4gPiA+ICsrKyBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9pcG1pL3N0YXJmaXZlLGtjcy0NCj4gYm1jLnlhbWwNCj4gPiA+
ID4gPiA+IEBAIC0wLDAgKzEsNTMgQEANCj4gPiA+ID4gPiA+ICsjIFNQRFgtTGljZW5zZS1JZGVu
dGlmaWVyOiAoR1BMLTIuMC1vbmx5IE9SIEJTRC0yLUNsYXVzZSkNCj4gPiA+ID4gPiA+ICslWUFN
TCAxLjINCj4gPiA+ID4gPiA+ICstLS0NCj4gPiA+ID4gPiA+ICskaWQ6IGh0dHA6Ly9kZXZpY2V0
cmVlLm9yZy9zY2hlbWFzL2lwbWkvc3RhcmZpdmUsa2NzLWJtYy55YW1sIw0KPiA+ID4gPiA+ID4g
KyRzY2hlbWE6IGh0dHA6Ly9kZXZpY2V0cmVlLm9yZy9tZXRhLXNjaGVtYXMvY29yZS55YW1sIw0K
PiA+ID4gPiA+ID4gKw0KPiA+ID4gPiA+ID4gK3RpdGxlOiBTdGFyRml2ZSBCTUMgS0NTIERldmlj
ZXMNCj4gPiA+ID4gPiA+ICsNCj4gPiA+ID4gPiA+ICttYWludGFpbmVyczoNCj4gPiA+ID4gPiA+
ICsgIC0gTWFzb24gSHVvIDxtYXNvbi5odW9Ac3RhcmZpdmV0ZWNoLmNvbT4NCj4gPiA+ID4gPiA+
ICsNCj4gPiA+ID4gPiA+ICtkZXNjcmlwdGlvbjoNCj4gPiA+ID4gPiA+ICsgIFRoZSBTdGFyRml2
ZSBCTUMgU29DcyB1c2UgS2V5Ym9hcmQtQ29udHJvbGxlci1TdHlsZSAoS0NTKQ0KPiA+ID4gaW50
ZXJmYWNlcw0KPiA+ID4gPiA+IG9uDQo+ID4gPiA+ID4gPiArICB0aGUgZVNQSSBidXMgZm9yIGlu
LWJhbmQgSVBNSSBjb21tdW5pY2F0aW9uIHdpdGggdGhlaXIgaG9zdC4gVGhlDQo+ID4gPiBLQ1MN
Cj4gPiA+ID4gPiA+ICsgIGNoYW5uZWxzIGFyZSBwYXJ0IG9mIGEgU3VwZXIgSS9PIChTSU8pIGJs
b2NrIGFuZCBlYWNoIGNoYW5uZWwNCj4gPiA+IG9jY3VwaWVzIGENCj4gPiA+ID4gPiA+ICsgIDB4
MTAwIGJ5dGUgcmVnaXN0ZXIgd2luZG93LCBzdGFydGluZyBhdCBvZmZzZXQgMHgyMDAgb2YgdGhl
IFNJTw0KPiA+ID4gcmVnaXN0ZXINCj4gPiA+ID4gPiA+ICsgIHNwYWNlLiBBIGNoYW5uZWwgaXMg
aWRlbnRpZmllZCBieSBpdHMgcmVnaXN0ZXIgb2Zmc2V0IGFuZCB0aGUNCj4gPiA+ID4gPiA+ICsg
ICJzdGFyZml2ZSxzaW8taWQiIG9mIHRoZSBwYXJlbnQgU0lPIG5vZGUuDQo+ID4gPiA+ID4NCj4g
PiA+ID4gPiBXaGVyZSBpcyB0aGUgYmluZGluZyBmb3IgdGhlIHBhcmVudCBTSU8gbm9kZT8gSGFy
ZCB0byByZXZpZXcgdGhpcw0KPiA+ID4gPiA+IHdpdGhvdXQgdGhhdCBJIHRoaW5rLg0KPiA+ID4g
PiA+DQo+ID4gPiA+IFNvcnJ5IGZvciBtaXNzaW5nIHRoZSBTSU8gbm9kZSBjb21taXQsIHdpbGwg
YWRkIGl0IG5leHQgdmVyc2lvbiwgYW5kIGl0DQo+IGxvb2tzDQo+ID4gPiBsaWtlOg0KPiA+ID4g
PiArICAgICAgICBzdXBlcmlvQDEwNTgyMDAwIHsNCj4gPiA+ID4gKyAgICAgICAgICAgIGNvbXBh
dGlibGUgPSAic3RhcmZpdmUsamhiMTAwLXNpbyIsICJzaW1wbGUtbWZkIiwgInN5c2NvbiI7DQo+
ID4gPiA+ICsgICAgICAgICAgICByZWcgPSA8MHgwIDB4MTA1ODIwMDAgMHgwIDB4MTAwMD47DQo+
ID4gPiA+ICsgICAgICAgICAgICAjYWRkcmVzcy1jZWxscyA9IDwyPjsNCj4gPiA+ID4gKyAgICAg
ICAgICAgICNzaXplLWNlbGxzID0gPDI+Ow0KPiA+ID4gPiArICAgICAgICAgICAgcmFuZ2VzID0g
PDB4MCAweDAgMHgwIDB4MTA1ODIwMDAgMHgwIDB4MTAwMD47DQo+ID4gPiA+ICsgICAgICAgICAg
ICBzdGFyZml2ZSxzaW8taWQgPSA8MD47DQo+ID4gPiA+ICsNCj4gPiA+ID4gKyAgICAgICAgICAg
IGtjc0AyMDAgew0KPiA+ID4gPiArICAgICAgICAgICAgICAgIGNvbXBhdGlibGUgPSAic3RhcmZp
dmUsamhiMTAwLWtjcy1ibWMiOw0KPiA+ID4gPiArICAgICAgICAgICAgICAgIHJlZyA9IDwweDAg
MHgyMDAgMHgwIDB4MTAwPjsNCj4gPiA+ID4gKyAgICAgICAgICAgICAgICBpbnRlcnJ1cHRzID0g
PDI4Mj4sIDw1Nz47DQo+ID4gPiA+ICsgICAgICAgICAgICAgICAgaW50ZXJydXB0LW5hbWVzID0g
ImtjcyIsICJlc3BpX3JzdCI7DQo+ID4gPiA+ICsgICAgICAgICAgICB9Ow0KPiA+ID4gPiArICAg
ICAgICB9Ow0KPiA+ID4NCj4gPiA+IFdoeSBjYW4gdGhpcyBpcG1pIGRldmljZSBub3QganVzdCBi
ZSBwYXJ0IG9mIHRoZSBwYXJlbnQgbm9kZT8NCj4gPg0KPiA+IEluY2x1ZGluZyBrY3MsIHRoZXJl
IGFyZSA1IGtpbmRzIG9mIHN1cGVyLWlvIGRldmljZXMoa2NzLCBidCAuLi4pIHdpdGggZGlmZmVy
ZW50DQo+IGRyaXZlcnMNCj4gPiBpbiBKSEIxMDAgU29DLiBGb3IgZWFjaCBzdXBlci1pbyBkZXZp
Y2UsIGhhcyBpdHMgb3duIDB4MTAwIHJlZ2lzdGVyIHdpbmRvdw0KPiA+IGFuZCBkZWRpY2F0ZWQg
SW50ZXJydXB0IGxpbmUuDQo+IA0KPiBJIGRvbid0IHNlZSBob3cgdGhhdCBpcyBhIGJsb2NrZXIg
dG8gc2ltcGx5IGhhdmluZyB0aGUgcGFyZW50IG5vZGUuDQo+IEEgZHJpdmVyIGZvciB0aGUgcGFy
ZW50IG5vZGUgY291bGQgcmVnaXN0ZXIgYWxsIG9mIHRoZSBjaGlsZHJlbj8NCg0KUmlnaHQuIFdp
bGwgYWRkIGEgbmV3IG1mZCBkcml2ZXIgZm9yIHRoZSBwYXJlbnQgbm9kZSwgYW5kIHJlZ2lzdGVy
IHRoZSBzdXBlci1pbyBkZXZpY2VzLg0KDQpUaGFua3MNCk1hc29uDQo=
