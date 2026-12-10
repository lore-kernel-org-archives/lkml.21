Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882433;
	b=NGZwTgjqAXxRvznpQI90YZBSNiem5hJRPi+U2PFdWUPnqaOy/d3KY1pANJHf1s4eD/12
	 liooT1YRU2L+9DOcRNIbTZBpwHh5/KCsU8tGwZDB7L2TXrB/iNy3xpYfeWldHkpuvH8g6
	 f0A+/V3x/NoXGtoVZNZKxtluh1Q2D4vHUnSbKTvuM02Nt2f2YPBZZI4ZjwYDvmqO/1Ejh
	 F1L+Ba+CndhVm3hx/IN2OV/h36+zT/hCignOonuMBpQnQFj3XoFhjfbnOsW92bM//iamn
	 dExX2XXDbfg4zxfSFpj21oYTTXvEF3TVZ1RGYGpaNzcl8UOW653YcT1pZ10uxumYXZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882433;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=F/wGRE1MjNKJ77CRhqkNcIfuM9ckQUrd96ChsRVo0Z0=;
	b=13hnp0MtYdz6Ao+d+oEMnH85abiIhhWTIYgpol6/CbSt/uNqOCRGdyXXfI9YNwaWlReh
	 n0QY9I5mxhds9bZJhgZEGbUwcTb3XRaRcv9lV3zDQGl7KLt0nsqUeuBSVRLADRH2DFuGl
	 EEfs1po+JXyY11hFTuBaaJWTZeaPhhoClcRm77Ix7FuzoAQkyUJSIj6tY8dhJOhxzi5LT
	 1tFBVA+Yk8JPoBONKRGdElgfiMZSmI4wp1ysbz7dnXT51QYBSKuHqiqxk5/tM8Jk26qNK
	 SsvxZlqlClWN2wySgw1ZvlvW7b1u3rUB5pVQR8f9rWLwzks3feN5XXEM7UGrhoCZI6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=ltKidLUV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.53
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010053.outbound.protection.outlook.com [40.93.198.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37695606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37695606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=selector1 header.b=ltKidLUV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vulYP2lENdexcvP0b9f9S1pn1zZ+ryYrLCGD5XC+JoqI1SqvQKkATpA00gKg3tl8COAzFjL0IEkbAY5OwuT4yvJ9absTWru5n0mVWQwVOW4gqwAyqtNr9y1VnArAnCMFL1v1Xmfn19QHC47vcpWZRCaQXC8Fy9ZI3t0z7SiDQ9ndoX+8yU76189wLLPfUb6JsGuZj75uUr6XdJFZFXRUhbGE7hHhgVFqrVKpCC4FAIHP1goq/RtLR1n6uPsH4MUN2ISc7Y2JbpC5f2ScSQQu46n8oHYI8AnCPHIRxDJcGK82ZhhFUW3t4MUUWUaMXyjA+STZ8a1Rf5qs/z0Oizh7Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F/wGRE1MjNKJ77CRhqkNcIfuM9ckQUrd96ChsRVo0Z0=;
 b=ID+fyxYCE54LH3RsRTLzxLYeuo/Io3WAbpqAyBD4+q+MM3EXosS+/MfF8o6PSXZGg0k6MnN6fIRoxo2KMDGkv2b9VL+owRSLnfCjrrFMqXcDexR0s3yw5oAfqP5b7+a8vGhQ+dyw9nDUGsyYbfEdMaMtXum8h7MBP0e+48gxb9TUnfV6aE197nk6zoLgVADFAP9PboGJB/8Z2RehaqOwPDlaXsj3FY9ivG/0IG8Vr3DyJML5r06AbaJXUk6h5660IiFZ5gBPZ3g1725ZrvQb8//ZHG1jtqlnAXpo80NvBaCsuu+6JxZr8hNW88Zupm/p2qF8xL+m72SPBuM8RGW2KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microchip.com; dmarc=pass action=none
 header.from=microchip.com; dkim=pass header.d=microchip.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microchip.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F/wGRE1MjNKJ77CRhqkNcIfuM9ckQUrd96ChsRVo0Z0=;
 b=ltKidLUV/UM7GT4DWnWBAyIjpMwtUyYP0cdIxRwDqQeJcgO/Om/5bef3lS5Z4ejFGXDDNsjcXnI82EfqLwpkV2i8wAHuOE3lFjcUGf/WRyWNdKV41zfjxXgmNm8dXthSdxIkavUH1ZxA9Y2bsR0t4ZpYvlERHjQ0t33FPAmluyc8wNSs5S8XIpvn6J0bpZFxc8vnYo5qh1DUOWEWZ1jTO1KItxICOatyt+cKTkUdLdps9XKxEHBYaWLOL+vQjWjBw5IEV8Oraoh8U3kx2fBJx1K0vzUVmHAnXCvDghSZb/exsBb/ih0VMzZ7uxFY6GAjJi1HvBp/BLUIe3nb/YRxHw==
Received: from DS6PR11MB523643.namprd11.prod.outlook.com (2603:10b6:8:468::12)
 by PH7PR11MB6556.namprd11.prod.outlook.com (2603:10b6:510:1aa::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 06:00:25 +0000
Received: from DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954]) by DS6PR11MB523643.namprd11.prod.outlook.com
 ([fe80::1cc0:e019:a70b:f954%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 06:00:25 +0000
From: <Manikandan.M@microchip.com>
To: <Frank.li@oss.nxp.com>, <Guruvendra.Punugupati@amd.com>,
	<krishnamoorthi.m@amd.com>, <Shyam-sundar.S-k@amd.com>
CC: <alexandre.belloni@bootlin.com>, <Frank.Li@nxp.com>,
	<adrian.hunter@intel.com>, <Jm_Liao@asmedia.com.tw>,
	<Patrick_Yen@asmedia.com.tw>, <linux-kernel@vger.kernel.org>,
	<linux-i3c@lists.infradead.org>
Subject: Re: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Topic: [PATCH 3/3] i3c: mipi-i3c-hci: add Microchip quirk to set
 response buffer threshold
Thread-Index: AQHdg8puTOBHv2o7TkC/KqZfGdvztbdNVgEAgAh56YA=
Date: Thu, 10 Dec 2026 06:00:25 +0000
Message-ID: <fa3db99f-9605-42b4-86fc-6d3e762d12c1@microchip.com>
References: <20261204083449.933526-1-manikandan.m@microchip.com>
 <20261204083449.933526-4-manikandan.m@microchip.com>
 <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
In-Reply-To: <axMjuCpig4vGZTzh@lizhi-Precision-Tower-5810>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microchip.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS6PR11MB523643:EE_|PH7PR11MB6556:EE_
x-ms-office365-filtering-correlation-id: 43f6f554-c35a-4d2a-fd81-08df5682e276
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|10067099003|38070700021|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223327099003|261009221227099003|261009221727099003|261009220027099003|261009223027099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info:
 aOzg1fWmDAyJqrYix0wHP7E+cVe3ai0fFJ4EFL9rQZAqIOIUSyDl64Ing7OJ98IIFukNfHzkaQyvZTtoBV61Eu6WPkKs+uhz4FR8zX1wwKcYzwZbF+IWY3o7uEG8ToFLt9q14/h87DFnGhmeMWWhs1/3eIAQ+DcNL7aeFTYBU/RWG3cz0PZfUgEA8JIlf4719gs/AylNcH2mjzxFsFlGgRK/dccvH5o7yZ/+LM4tW8x7yuNS5Zc94ha2B5oeYPRjjlwHWODnuuh4+Cjihs0YondNbB0A8E570rh4tkssVrh2EE2Lp3LlcT3oo5CMPK6oaOq+/v0QMaS88PHaDpKLRRAum/HVl+ArIPTESW+Ct6YWZJAvhJPQXrLJDwSxbXJIQTbDhzPhoIK3RJZS+rp5Zj3YAMn+osDK+I/mJPFOAR5iUmWx71pz4Lb+nmE1QyXuQovfN+1w55fB4b2ldQOB28sjsT4UGMeth3znx2TVT3zueip/wz/v45Cfnwqmx5xFqxzZP/0ndJwLSjdOugmgUbfjOaNJx2TVc+EMbH+qxEoKcrXaiFZ0q167ZfBAljam+LvscGWnKUAyZUA5qfSiC0xFmqCGC3AkI85NZ/NVQBfkfx2P4n1HnkqkP7OzmIWdJPGnXFRmDHm6xqSkkyEsgdGese5U2Cnm/oPcH0kyX74Uv61GwuO2jJP/h3d8FsFHbB950pPaY0t6Gtz5ET0x6k+i0Jmsvx+urCwRUqSbTHs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB523643.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(10067099003)(38070700021)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009220027099003)(261009223027099003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bFp5d2xQczRxZU5WaExuK3pwYUxjWTRNWjE3dnJKQ0taaDFZTGlHUnJnRzFm?=
 =?utf-8?B?R1pSRFhkaU0xbTg2Vmcyby9taXQ5VlBOMU91cnY4UEc2R3lZRjJQc2prU0VD?=
 =?utf-8?B?MStuT09DUXFURUlPMEZhZDg5ekNOOWFPbW5ZZWc1TGVmWTduZGN6NzE0a3po?=
 =?utf-8?B?dktZcWVBWlZSeTUyazIzRnNVZ0VHREF1dUt3Z0M3ay9tb1g0K3FnT2RXVTJn?=
 =?utf-8?B?YnBkMlJsSThOQThJODZ6M2llaVpIY0tET1VCTjQ3NHhUTlZWUzd4K2x2VjJT?=
 =?utf-8?B?U0Q0aGFsTldKZUFnZWlqUjdOVmhCQlZNQ0ZOSFVJT3p4YkVkRnk3QnV2TFIr?=
 =?utf-8?B?aExadk1XeG1nalFLK0FPdzNJV05OdHMwVy9NWVBvbnh1NUFBejNSRnl6K21R?=
 =?utf-8?B?NzJGMnhieFRvOTdPTmIwS1NkeTZjN1FqQURGYkFBc3ozVkFEdmtnNlIxZjNC?=
 =?utf-8?B?anVtQ3FBMlhZWWhNZ3EzT3lncC9NdlFJOTJNcjJUcm5YSHp6VlpkeEJSK2Rh?=
 =?utf-8?B?a3MxdjViOXpKOENlbCtUQXpIK3FYckR2cHg0amJtVGpXWWh1R0JRdlVZVlhX?=
 =?utf-8?B?UVhBekRUUE9ZR3JiekJSQVcvMnN2U3BKQzhMZkdBNGhPQTBTZDlHZ3lZbW5m?=
 =?utf-8?B?bFNPL3d6eXB0ckl6ZVo4MWgwZndVMC9vUkVRanpCWjRRNkt4MHVlV2VMckFN?=
 =?utf-8?B?T3JWalE0aGJSbzJBbDdzTFZwUS9xOWlKL1Vwai9nSEpxRWJWTytlbUZway9t?=
 =?utf-8?B?elJ5ZVUyMmZXR3AyNHdPN1E0YWhWZXJCZW9oK1N6V3RrRkREMFVFa2E4ZzFj?=
 =?utf-8?B?NTJ5TGJmS0JiSWdoTTFYRGlhTkNMVEV0Y21zM1QrVk9IcHo1QUFoTWJ2K1lK?=
 =?utf-8?B?VnFwRVI5ZUZ4RHRDSm03cXJHNUxzdU1VY3BZaCtLUnVqQUxBbVM5OXJSeGRW?=
 =?utf-8?B?TnNKOHBYMG1QR0JIdFBnZlN3TkJDRVBRejZyc1dVWWxqdC9IOHQ0V3ViTUJF?=
 =?utf-8?B?cUE5Y3dEa3NEV0pLai9saG5qWFJEZ0IwaHFVaExhVnM1aHFXWVdFa1piWnlC?=
 =?utf-8?B?SzMzaERNYzV4bkdzK0VxYWo0emxScHg4MklmZGtPdVJWNlVPV1htZzNTZ1Nh?=
 =?utf-8?B?Unp1WkVGLzBpem1QT2JvbjJSUTVrT0dQSDhGT2owaE9VUnB0Sy9WbE9YUjhz?=
 =?utf-8?B?Z1JpY3QyL2FjdzhSMUUvejhWNDlpeFRqbFJPQ1pzVklkd0VUNUkrNHp1OUR5?=
 =?utf-8?B?bGdlRklxRUY3RnVwbDk1TWI2ZzFKakdVK2dXanZvc2pKMzc4a1RFcG9RTW5W?=
 =?utf-8?B?YWlKRG04NkhTMnp1TkREQTNiYWlHZC90UGZpR0E3Rnk3UTNaVUxXeUJ1RjRM?=
 =?utf-8?B?N2R1V0lJYVhqM2ZibWlNV3Q1R0Nrc25Hb0l6N1VKY0tMVHJlOUluNzBib3RI?=
 =?utf-8?B?MU1DeFRMYTlSYTBLSmsrandEeEVTT1V5TVNzRWpxUU40aHdPeEdGZnprR24z?=
 =?utf-8?B?KythT1hhWElrMnMzL3htMHlWRDBYcWdwTHVkV0tMQ1g0WDhLOWhiVTNGNElE?=
 =?utf-8?B?OXRUVlRSVEZ4RTYzNmQvSiswY01wdExNOGZjV0xrSmltWHl0cEVhTlVOTjhN?=
 =?utf-8?B?Y3RqeXFSQWM0QU0zL1hPdnMwaUpnZ0NUNVM1NVNpYXBLbndVV2FyNENQOEV1?=
 =?utf-8?B?K0RPd1MzK1NienRsK2sveHErV04vaUFTQUF0K204NnF5Vll0eVVia3V2T0dW?=
 =?utf-8?B?cXdDU3gzdWZKS3YrQlMxRmxpSysvdXBLNlVPMm01c0hCYlRZNUw4bGYxWllx?=
 =?utf-8?B?ZmNXY0xkeWVCNENvNWZKSldrMk1nTk5Kd0dMOGtKMjI4bVlyWGs4ZGdGZUky?=
 =?utf-8?B?RWg2R0o1MWdqVDZVTVRXU0JiTzBIMmtFRTlYcDJMZ1RIWHY3eDYvMkg4eVJv?=
 =?utf-8?B?Y2VsR3VGbXlrTHFWd3JTRnF3K0lNcjJOaFR0RTYyaXRNVDI1a253dCt3MnIr?=
 =?utf-8?B?MzdxdlJvbVplSEtMU3lqT3NPdDA5MHEyaUV0N1c5eEhidEdIbW9ta0VwZUdr?=
 =?utf-8?B?cjEzMStMZ255RG1BZStuNFZIUUZ4bUxmYzR4aGxLS01QSGlUREdWSkpLL25U?=
 =?utf-8?B?OFk2Tnc1T2xuNHpvSURqT0w2V3cxMGg2U0tMWVJ3Z0JBTFh4SVlTdDZzTjNt?=
 =?utf-8?B?OXN5dE1FU0F5UEx6cExNYk8yQXhUeXBzQUNwWEhtR2xzNExOY21GajdrcTJz?=
 =?utf-8?B?RDU5ZitTL3NZQVNLSWg5TldRVEsrczByblBHQ2U3OVBhaWN3b1pTcSt6SXlM?=
 =?utf-8?B?MCtnMTh3OVdDNkJSY29KQWNIckoxYVQ1N2NzVTE1TmdiOTN3RVlwdz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F1944A8388A6F24994BDE553379D46C8@namprd11.prod.outlook.com>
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
X-OriginatorOrg: microchip.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB523643.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 43f6f554-c35a-4d2a-fd81-08df5682e276
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 06:00:25.4971
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3f4057f3-b418-4d4e-ba84-d55b4e897d88
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RLQhBa2jzif/599OwPzODG8c1ZZfojSp7vHa4rKuCzzxqbXvEUAvEc5ls5gOgIcoDZrWVUqpn8dCo1yfhLJzrUWToyW2C8zEiLOUQ4ivL0k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6556

SGkgRnJhbmssDQoNCk9uIDEyLzUvMjYgMjowNCBBTSwgRnJhbmsgTGkgd3JvdGU6DQo+IEVYVEVS
TkFMIEVNQUlMOiBEbyBub3QgY2xpY2sgbGlua3Mgb3Igb3BlbiBhdHRhY2htZW50cyB1bmxlc3Mg
eW91IGtub3cgdGhlIGNvbnRlbnQgaXMgc2FmZQ0KPiANCj4gT24gRnJpLCBEZWMgMDQsIDIwMjYg
YXQgMDI6MDQ6NDlQTSArMDUzMCwgTWFuaWthbmRhbiBNdXJhbGlkaGFyYW4gd3JvdGU6DQo+PiBU
aGUgU0FNQTdENjUgSTNDIGNvbnRyb2xsZXIgaW50ZXJwcmV0cyBSRVNQX0JVRl9USExEIGluIFFV
RVVFX1RITERfQ1RSTA0KPj4gYXMgTisxIGVudHJpZXMsIHNvIHRoZSBkZWZhdWx0IHRocmVzaG9s
ZCBvZiAxIGRlbGF5cyB0aGUgcmVzcG9uc2UNCj4+IGludGVycnVwdCB1bnRpbCB0d28gcmVzcG9u
c2VzIGFyZSBxdWV1ZWQuIEl0IG11c3QgYmUgc2V0IHRvIDAgdG8gZ2V0IGFuDQo+PiBpbnRlcnJ1
cHQgYWZ0ZXIgZXZlcnkgdHJhbnNmZXIgY29tcGxldGlvbi4NCj4+DQo+PiBBZGQgSENJX1FVSVJL
X01DSFBfUkVTUF9CVUZfVEhMRCBhbmQgc2VsZWN0IHRoZSByZXNwb25zZSB0aHJlc2hvbGQNCj4+
IGRpcmVjdGx5IGluIF9faGNpX3Bpb19pbml0KCksIHNvIHRoYXQgdGhlIHJlZ2lzdGVyIGFuZCBp
dHMgY2FjaGVkIGNvcHkNCj4+IHN0YXkgY29uc2lzdGVudCBhY3Jvc3MgSUJJIHRocmVzaG9sZCB1
cGRhdGVzLCBydW50aW1lIHJlc3VtZSBhbmQNCj4+IGNvbnRyb2xsZXIgcmVzZXQgYW5kIHJlc3Rv
cmUuDQo+Pg0KPj4gU2lnbmVkLW9mZi1ieTogTWFuaWthbmRhbiBNdXJhbGlkaGFyYW4gPG1hbmlr
YW5kYW4ubUBtaWNyb2NoaXAuY29tPg0KPj4gLS0tDQo+PiAgIGRyaXZlcnMvaTNjL21hc3Rlci9t
aXBpLWkzYy1oY2kvY29yZS5jIHwgMiArLQ0KPj4gICBkcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1p
M2MtaGNpL2hjaS5oICB8IDEgKw0KPj4gICBkcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNp
L3Bpby5jICB8IDggKysrKysrLS0NCj4+ICAgMyBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMo
KyksIDMgZGVsZXRpb25zKC0pDQo+Pg0KPj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvaTNjL21hc3Rl
ci9taXBpLWkzYy1oY2kvY29yZS5jIGIvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhjaS9j
b3JlLmMNCj4+IGluZGV4IGJjNzE4NzFiZTJmMC4uMTU5NjQ1YjIxMzYyIDEwMDY0NA0KPj4gLS0t
IGEvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhjaS9jb3JlLmMNCj4+ICsrKyBiL2RyaXZl
cnMvaTNjL21hc3Rlci9taXBpLWkzYy1oY2kvY29yZS5jDQo+PiBAQCAtMTI4NCw3ICsxMjg0LDcg
QEAgc3RhdGljIGNvbnN0IF9fbWF5YmVfdW51c2VkIHN0cnVjdCBvZl9kZXZpY2VfaWQgaTNjX2hj
aV9vZl9tYXRjaFtdID0gew0KPj4gICAgICAgIHsgLmNvbXBhdGlibGUgPSAibWlwaS1pM2MtaGNp
IiwgfSwNCj4+ICAgICAgICB7IC5jb21wYXRpYmxlID0gIm1pY3JvY2hpcCxzYW1hN2Q2NS1pM2Mt
aGNpIiwNCj4+ICAgICAgICAgIC5kYXRhID0gKHZvaWQgKikodWxvbmcpKEhDSV9RVUlSS19QSU9f
TU9ERSB8IEhDSV9RVUlSS19NQ0hQX09EX1BQX1RJTUlORyB8DQo+PiAtICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgIEhDSV9RVUlSS19SRVNQX0JVRl9USExEKSB9LA0KPj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBIQ0lfUVVJUktfTUNIUF9SRVNQX0JVRl9USExEKSB9LA0K
PiANCj4gSXQgd29ydGggdG8gY2hhbmdlIHRvIGRydmRhdGEgbGlrZQ0KPiANCj4gc3RydWN0DQo+
IHsNCj4gICAgICAgICAgdTMyIGZsYWdzOw0KPiAgICAgICAgICBpbnQgYnVmX3RobGQ7DQo+IH0N
Cj4gDQoNClN1cmUsIEkgd2lsbCBhZGQgYSBzdHJ1Y3R1cmUgdGhhdCBjYXJyaWVzIHRoZSBxdWly
ayBmbGFncyBhbmQgdGhlDQpyZXNwb25zZSBidWZmZXIgdGhyZXNob2xkIGZvciBhbGwgcGxhdGZv
cm1zLg0KDQpUaGlzIGFsc28gYWRkcmVzc2VzIHRoZSBwb2ludCB0aGF0IHRoZSBuZXcgcXVpcmsg
ZHVwbGljYXRlcw0KSENJX1FVSVJLX1JFU1BfQlVGX1RITEQuIEkgcHJvcG9zZSB0byBzZXQgdGhl
IHRocmVzaG9sZCB0byAwIGZvciBib3RoDQpBTURJNTAxNyBhbmQgbWljcm9jaGlwLHNhbWE3ZDY1
LWkzYy1oY2ksIGFuZCB0byByZW1vdmUNCkhDSV9RVUlSS19SRVNQX0JVRl9USExEIGFuZCBhbWRf
c2V0X3Jlc3BfYnVmX3RobGQoKS4gV3JpdGluZyB0aGUgdmFsdWUNCmluIF9faGNpX3Bpb19pbml0
KCkga2VlcHMgUVVFVUVfVEhMRF9DVFJMIGFuZCBpdHMgY2FjaGVkIGNvcHkgaW4gc3luYy4NCg0K
U2h5YW0sIEtyaXNobmFtb29ydGhpLCBHdXJ1dmVuZHJhLA0KDQpBcmUgeW91IGZpbmUgd2l0aCBy
ZW1vdmluZyBIQ0lfUVVJUktfUkVTUF9CVUZfVEhMRCA/DQphbWRfc2V0X3Jlc3BfYnVmX3RobGQo
KSB3cml0ZXMgUVVFVUVfVEhMRF9DVFJMIGF0IHRoZSBhYnNvbHV0ZSBvZmZzZXQNCjB4RDAsIHdo
aWNoIGlzIG9ubHkgY29ycmVjdCB3aGVuIHRoZSBQSU8gc2VjdGlvbiBzdGFydHMgYXQgMHhDMC4N
Cl9faGNpX3Bpb19pbml0KCkgd3JpdGVzIGl0IHRocm91Z2ggaGNpLT5QSU9fcmVncywgYXQgdGhl
IG9mZnNldCB0aGUNCmNvbnRyb2xsZXIgcmVwb3J0cyBpbiBQSU9fU0VDVElPTi4NCg0KPiBGcmFu
aw0KPj4gICAgICAgIHt9LA0KPj4gICB9Ow0KPj4gICBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBp
M2NfaGNpX29mX21hdGNoKTsNCj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlw
aS1pM2MtaGNpL2hjaS5oIGIvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhjaS9oY2kuaA0K
Pj4gaW5kZXggMDEzN2M5MWU4NGNmLi4xMDAxNWE0M2NjN2UgMTAwNjQ0DQo+PiAtLS0gYS9kcml2
ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNpL2hjaS5oDQo+PiArKysgYi9kcml2ZXJzL2kzYy9t
YXN0ZXIvbWlwaS1pM2MtaGNpL2hjaS5oDQo+PiBAQCAtMTgxLDYgKzE4MSw3IEBAIHN0cnVjdCBp
M2NfaGNpX2Rldl9kYXRhIHsNCj4+ICAgI2RlZmluZSBIQ0lfUVVJUktfRE1BX0FCT1JUX1JFUVVJ
UkVTX1BJT19SRVNFVCAgICAgICBCSVQoOCkgIC8qIERvIFBJTyBxdWV1ZSBTVyByZXNldHMgYWZ0
ZXIgRE1BIGFib3J0ICovDQo+PiAgICNkZWZpbmUgSENJX1FVSVJLX0RNQV9SRVFVSVJFU19IQ19B
Qk9SVCAgICAgICAgICAgICAgQklUKDkpICAvKiBVc2UgSENfQ09OVFJPTCBBQk9SVCB0byBhYm9y
dCBETUEgKi8NCj4+ICAgI2RlZmluZSBIQ0lfUVVJUktfTUNIUF9PRF9QUF9USU1JTkcgIEJJVCgx
MCkgLyogU2V0IE9EIGFuZCBQUCB0aW1pbmdzIGZyb20gZ2NsayBmb3IgTWljcm9jaGlwICovDQo+
PiArI2RlZmluZSBIQ0lfUVVJUktfTUNIUF9SRVNQX0JVRl9USExEIEJJVCgxMSkgLyogU2V0IHJl
c3AgYnVmIHRobGQgdG8gMCBmb3IgTWljcm9jaGlwIHBsYXRmb3JtcyAqLw0KPj4NCj4+ICAgLyog
VmVuZG9yLXNwZWNpZmljIFNDTCB0aW1pbmcgcmVnaXN0ZXJzIHNoYXJlZCBieSB0aGUgcXVpcmsg
ZmlsZXMgKi8NCj4+ICAgI2RlZmluZSBIQ0lfU0NMX0kzQ19PRF9USU1JTkcgICAgICAgICAgICAg
ICAgMHgyMTQNCj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlwaS1pM2MtaGNp
L3Bpby5jIGIvZHJpdmVycy9pM2MvbWFzdGVyL21pcGktaTNjLWhjaS9waW8uYw0KPj4gaW5kZXgg
NDM5NTc4YTZlYjU0Li5jZjZlOTc3MTFlYTIgMTAwNjQ0DQo+PiAtLS0gYS9kcml2ZXJzL2kzYy9t
YXN0ZXIvbWlwaS1pM2MtaGNpL3Bpby5jDQo+PiArKysgYi9kcml2ZXJzL2kzYy9tYXN0ZXIvbWlw
aS1pM2MtaGNpL3Bpby5jDQo+PiBAQCAtMTQ2LDcgKzE0Niw3IEBAIHN0cnVjdCBoY2lfcGlvX2Rh
dGEgew0KPj4NCj4+ICAgc3RhdGljIHZvaWQgX19oY2lfcGlvX2luaXQoc3RydWN0IGkzY19oY2kg
KmhjaSwgdTMyICpzaXplX3ZhbF9wdHIpDQo+PiAgIHsNCj4+IC0gICAgIHUzMiB2YWwsIHNpemVf
dmFsLCByeF90aHJlc2gsIHR4X3RocmVzaCwgaWJpX3ZhbDsNCj4+ICsgICAgIHUzMiB2YWwsIHNp
emVfdmFsLCByeF90aHJlc2gsIHR4X3RocmVzaCwgcmVzcF90aHJlc2gsIGliaV92YWw7DQo+PiAg
ICAgICAgc3RydWN0IGhjaV9waW9fZGF0YSAqcGlvID0gaGNpLT5pb19kYXRhOw0KPj4NCj4+ICAg
ICAgICBzaXplX3ZhbCA9IHBpb19yZWdfcmVhZChRVUVVRV9TSVpFKTsNCj4+IEBAIC0xOTIsOSAr
MTkyLDEzIEBAIHN0YXRpYyB2b2lkIF9faGNpX3Bpb19pbml0KHN0cnVjdCBpM2NfaGNpICpoY2ks
IHUzMiAqc2l6ZV92YWxfcHRyKQ0KPj4gICAgICAgIH0NCj4+DQo+PiAgICAgICAgcGlvLT5tYXhf
aWJpX3RocmVzaCA9IGNsYW1wX3ZhbChpYmlfdmFsLzIsIDEsIDYzKTsNCj4+ICsNCj4+ICsgICAg
IC8qIE1pY3JvY2hpcCBlbmNvZGVzIFJFU1BfQlVGX1RITEQgYXMgTisxLCBzbyAwIG1lYW5zIG9u
ZSByZXNwb25zZSAqLw0KPj4gKyAgICAgcmVzcF90aHJlc2ggPSAoaGNpLT5xdWlya3MgJiBIQ0lf
UVVJUktfTUNIUF9SRVNQX0JVRl9USExEKSA/IDAgOiAxOw0KPj4gKw0KPj4gICAgICAgIHZhbCA9
IEZJRUxEX1BSRVAoUVVFVUVfSUJJX1NUQVRVU19USExELCAxKSB8DQo+PiAgICAgICAgICAgICAg
RklFTERfUFJFUChRVUVVRV9JQklfREFUQV9USExELCBwaW8tPm1heF9pYmlfdGhyZXNoKSB8DQo+
PiAtICAgICAgICAgICBGSUVMRF9QUkVQKFFVRVVFX1JFU1BfQlVGX1RITEQsIDEpIHwNCj4+ICsg
ICAgICAgICAgIEZJRUxEX1BSRVAoUVVFVUVfUkVTUF9CVUZfVEhMRCwgcmVzcF90aHJlc2gpIHwN
Cj4+ICAgICAgICAgICAgICBGSUVMRF9QUkVQKFFVRVVFX0NNRF9FTVBUWV9CVUZfVEhMRCwgMSk7
DQo+PiAgICAgICAgcGlvX3JlZ193cml0ZShRVUVVRV9USExEX0NUUkwsIHZhbCk7DQo+PiAgICAg
ICAgcGlvLT5yZWdfcXVldWVfdGhyZXNoID0gdmFsOw0KPj4gLS0NCj4+IDIuNDMuMA0KPj4NCg0K
DQotLSANClRoYW5rcyBhbmQgUmVnYXJkcywNCk1hbmlrYW5kYW4gTS4NCg==
