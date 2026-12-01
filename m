Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107113;
	b=JrJ18V5qt5iEhbD05PGXi9rltZgNSzB3ZGMrYXJZtNPbPRj1vkyBUxMseD/zFY0+9v0N
	 hHmGoKPXwlZkwEUFIKyuO4PJlQRkrOiva/Mze78nSCbekLAWo0T2GFh6/V++Tad20c8kb
	 4CbY+800pBWnhWXs0nc+kWyimHshKFKP0HR8aR0CRTCt5kPuI5RQI4AeJ070oy6Ve88am
	 PT/va9O7QH7wTqlrZBvOTrsIf7asQQgCMJ+xyMnfOpLF0b2sVxkHXtgrUEz1BDt4lJB8w
	 bXi67mZShRvzYBbUlxfHtZ6AHxr1aJkLoa1AV2JXUhqFN5nUR9MzbdFN0PMo4w7cn9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107113;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=uytV0931eHXxsgrmy1cSqrNp4swGNz+KUHPL9lhiswU=;
	b=DXRtIyw5quUAvwBsTFfoct+2SEFuwcSLGFTYxFhbBIHeGISw7V5uftaog8Pgoa3XDNzN
	 Z4tW0EijElKsUw7ZL2+XgcOmVgLWf4Az/Pgi5Eh7ybuTY7uRH2eUCn+QYvOtcGqPXYB31
	 dR9qo3mtiHcSCOqVh2qprPV66IljWCWWksPYZ3Q9Bar9G7fhNZsWSyfnw5DBw0NoChUMv
	 rlcT3DacWYR5s2XxWY3Hjq4Ho6jMN/mTID9xTldvmFCOLGLMCOSYHi0pvi6BhgAjy2Fpa
	 XldrF1Oh+KetXAFs20q5K9169rO7OOztPDc7g+3so4La7njhI3MGxJ8+PfoghxoRZ2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mp7DkNet;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C893A606A31A;
	Tue,  1 Dec 2026 06:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C893A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mp7DkNet
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796107113; x=1827643113;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=uytV0931eHXxsgrmy1cSqrNp4swGNz+KUHPL9lhiswU=;
  b=mp7DkNetxx6Try1XwUMBMaGTx/SaaRP6C/qo1TzIZ61CV/E3pjrSrYim
   28/x7IT6DK/+oRlsAZ3ecD8xrrmubIneHVZ7C6KBXWyPsskrNooCVi4YF
   iTlRN9gkPeC3BQ+v1EHGbBxCol9KHIWItiTsiBB0jBVc7IA8TrUfVmugc
   xPlKrG9F46qCrFwc3uEIoGUMXJBsPTjW2CMDVqOX6CwsRm0JuHPH1aE86
   R9+TOJlYKnVPNirFQpb0Xve+1wc0ABnJBtEfkEIRHj5Jjj2UMSHDx4BO1
   BowMWqfX81ktYHTOTVbqe/vLkt1YrAqJGaZi7GIH41s6f4eI1UpKNPU5X
   A==;
X-CSE-ConnectionGUID: nnNXVmylQpyl32sUnpM3Ww==
X-CSE-MsgGUID: TvrpNt92TYOaKey2Vl4mJQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4859511"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4859511"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:38:33 -0800
X-CSE-ConnectionGUID: RopBuprXSvuFwAtK0ezndw==
X-CSE-MsgGUID: Lu5m1lzBREqHTz/oKPVhHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="14900193"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:38:32 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:38:31 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 22:38:31 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.48)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 22:38:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nal4tG8PQkKSofR+qxMXwaNO2US4F4RiDa3TYfBqKgD3BFTNyl/X/cZXbYzxIfz8cQPByPhmtL/3k75+CbXGCNyFfG6DBDYDg1ZMTm5d4FoyTa2RiC+X1Uqa6nCrjBicpURBf/hSrfMUiVFWAcynMoXnmvzjlDijVamYDlTTzLCQBmdv+umZVk19fqqIsTm+2Kl9447sTlNdf791LZIY75mk+ukpfv8u6z442sthaxZTZ4nkPRiXWwei9bTv0tSQo1zCGhy0Ng83y94i6g4zj0HXJOkaYFO1vFjFtwoyic/wpFoE78p5wjFENc+sM7qcY2rLt9sdkEG0QJz15XuG7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uytV0931eHXxsgrmy1cSqrNp4swGNz+KUHPL9lhiswU=;
 b=MZiGg5H5iRT0M6QKseHg+9fuwZMoMjuZ+sW4B0xeHUiE7GSWrOd7vcI8Pz9s2aP3esaojjO9OMjzBwyDEXmg+jN6y3nYniCNULwOMxilfpfG4d3CLT+gUuHqrzN7wuME2q0qwQOxTuIlDW0iI9QxpdT+pHBr3mujyuJpv5cCbRjz0UF5+rNaT8CTw/hHhWCsYxoJyjT8BlouAisPqnvsmKiFVl6OQMIBgWCOkVcAdYFsYNFGiGlQRiza9ggTlx2xFW+lufgXlhIZiAM0Dw8a6SVjNnPmRz5cRHQYhx2fD8aoA4fIMaAbr1d4tIrDW8lyf9mMQDF+cjag5SXSfmXl+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH3PPF310D5CFFC.namprd11.prod.outlook.com
 (2603:10b6:518:1::d14) by IA0PR11MB7403.namprd11.prod.outlook.com
 (2603:10b6:208:431::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 06:38:20 +0000
Received: from PH3PPF310D5CFFC.namprd11.prod.outlook.com
 ([fe80::f9fe:d1d:e4bb:b980]) by PH3PPF310D5CFFC.namprd11.prod.outlook.com
 ([fe80::f9fe:d1d:e4bb:b980%7]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:38:20 +0000
From: "Gao, Jianfeng" <jianfeng.gao@intel.com>
To: Borislav Petkov <bp@alien8.de>
CC: "Luck, Tony" <tony.luck@intel.com>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Wang, Jie"
	<jie.wang@intel.com>
Subject: RE: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Thread-Topic: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Thread-Index: AQHdgVsNqvudb5LmOk+/lUtMkqnhXbdHtCmAgAADbrA=
Date: Tue, 1 Dec 2026 06:38:19 +0000
Message-ID: <PH3PPF310D5CFFC32EB778FEFB16C2870908E4D2@PH3PPF310D5CFFC.namprd11.prod.outlook.com>
References: <20261201053952.3686899-1-jianfeng.gao@intel.com>
 <20261201061237.GLaw5lVWS-zUBChJy2@fat_crate.local>
 <20261201061601.GMaw5mIcDzKR7q2jS1@fat_crate.local>
In-Reply-To: <20261201061601.GMaw5mIcDzKR7q2jS1@fat_crate.local>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH3PPF310D5CFFC:EE_|IA0PR11MB7403:EE_
x-ms-office365-filtering-correlation-id: 76cc2549-f06b-43e4-a9ed-08df4f75b076
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261022105027099003|261028144727099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: QQMz6BL/bOrCm7tvkEsrDqddQoWEWtcF197MKVEgk9qBOyXWWYjgRTjNlDBcFksNpPJouClVX+5Pc6p30LLvOm/Vj6UycRCoXsF7ZqgSuOLlr58YOGdFDKiKJcv/3SmvTU8rK/nPez25UuL8meExpjwQXAHTXoDszT7Gdjmj4mFWdxLJNhSCjTZNtZzlZhUOPatH+ahZC4v3Dz3n3i12Xmknz0g8w3Zo5DmrtQ9PT3BlSieWVqIdb2IDS7P0BvQdi0ERu5u6rcxXzQ9x76Zgfv0LqomjPYsNUjSMLh0Ww0FozK7bs71wz8/VnoCMf32JiAFH/5z4tRzsvlLKPlKz+gb7jMGJlN/8lFZzaCnCxlhahSsarv4sdrqKM0H+9giXCpLVZRi8IbYs4AQZ4nFLt50215cAfMqi94pyMHtnEEmsW/mU+s/o/9z9yHdLzufBeeV2vPPS/Ebp8HNsaBTgEpnOBJPmJGN4beeRQCrs52MIl/pzfx/lNTd+nFfn1F9ko4JzDRkiVaYlHzXuUTcN7PIsm8b07jaMiEm6qlr63gQdeQAgC+mKs5cZH5s80X/0puUa93YPkiVRaoE0cIUoBUlmhxsrVgRCouo+HM7vJm3QVRgwzZbQJGPDSINpjT/spGjU/LQzRcVTT4hgAn3JTeDiio2UItEW0mQV/3VcRUTY+Q6kp6KVAN6OuLdae5Jd
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF310D5CFFC.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dkxZSUJKSUp6dkdDcWZTZ0xUWVZuMFBLcElmSXJQNG9DUDdMVS95ZjM3MTNz?=
 =?utf-8?B?L0JRMG5ZYnZpNUEvQ2VVMWZUajRVNXFCQWNIY21ucVJJWW9WalZ6bU1sdjdZ?=
 =?utf-8?B?MzdHVnBIb0NoS2pTWU9QTGovSHdpRm5LendtTjBoT0hQVUVBRmRnRStSWnh1?=
 =?utf-8?B?R3NaNFZ0cUpFdUorY0xreGFOdElJSkdRbkNRMmN5NTNTMzVKMFlVZGh6YVYx?=
 =?utf-8?B?UUxFTkJhNEh0YllFWDRTcysyWWs4VkVEeDdTU216ek5Ud2lvcFc4bzRwUHdH?=
 =?utf-8?B?RFYwbWwwUVdMYzA1K1dabWRHZXcxMkh6ZGVpME5IOUNoTXZXZzBaN2ZuUno2?=
 =?utf-8?B?bm5YaVFiR0hUeHBiVWNORXFmbUFXdzBjcGVRUUsyRGozMGhON0lScWhLSmgw?=
 =?utf-8?B?eVlNRXZodFFhUWR4UmFhT2kyWVgwMzJrN1JwKzE1UlhGcmVnN0l5a0FGbU1C?=
 =?utf-8?B?Y3VkMGpIYitDY0ZrUXRrWEN6VHZxNW9uL3ZVWEg5Z2FMQ05oRDR1SDh3SCtl?=
 =?utf-8?B?cVZqUElvNTZFd1RUdGlMYjh5MVVTSmxmM1oxU3Uyak5YdnF4cjVKVG1DcHNJ?=
 =?utf-8?B?b09UdW1qY0F3Yi9keDlXSjg4WmRLa3ROU1hKSDFXaXY0NnI5STE4TXhtN1Nv?=
 =?utf-8?B?Wld1RmVLeHhnQmE2K2pwMUJHbFB0enYzWkI2R3FRSGNwT3NmV2tmSDlPUEVS?=
 =?utf-8?B?dWlQVXJTT2pLcTFkZGF0TWp0TUJoUExoRXBQRTE4enU0bVViMklKb3JjOWU0?=
 =?utf-8?B?bnRONTVCVjVwNnBXOXF3ckhVaGNRd0FrQXdxdmVHRml6cHFNTitMOU9OWldB?=
 =?utf-8?B?dlBIVGxYOVUyVngxQmFwZjJnK0x5Y3k1bUd3MCtBYnd2U0NhUC9vODJhRzBv?=
 =?utf-8?B?Z0h2dWpzbFZDYkNiTDNPenVRV2dxenZ4dk1MNWUvN3BiVWtHc0tQd2NWVWgr?=
 =?utf-8?B?V2JyTU14NURiSkVTTTFONisrSEFnSUlvOGk1S3gzNlpCUXNLdWRqM3J5Vkdy?=
 =?utf-8?B?UktBNDFTcWxVRGFONzhkTlBZUmZraDJJa2wybXd1cmwyRVgrV2Jxck00YjFu?=
 =?utf-8?B?T3pNZVVPdGY5NXF6djhpVjJQQUVWQ0xSMGlkUFg3bk5WazJSaENDaG54bHVG?=
 =?utf-8?B?UVQ1d2xiN0ZHbGo0a3pXak1tdFlFSk5mZFQ0Q24rd2JHcU44dVR5a0NkQmFk?=
 =?utf-8?B?ZFdFMmdQK1lUZ0lQYThHaFpkMzFxN2I0ampLR2JqeTJINFlxMlFzTm5iZzZ2?=
 =?utf-8?B?WENabXhKQVNzVWlCMmxOTng5eWZmaFFXZHZjTjZ1cUNpOWhhczRZSGMweXVT?=
 =?utf-8?B?aWdqbFF0YUNQSDhoc2ZsVk8zNFRDTkZ3Nk04UUhMZGRWaXFNSFdiUWd1bWdS?=
 =?utf-8?B?UXRIanh5aktVWkdoaUxrV1BTM3lwTmJYK2ZsWVB6QXhsWDVtc2dMUUI0aVhO?=
 =?utf-8?B?MXlLYXNZMGNWM0xyVjE3UWdHZUxid1J2RnBDOXJZdXJyN2UvSWFMbmwxa3ZP?=
 =?utf-8?B?WXdoMDVuZ0htOXpCK3ovYXFQNDJnU3RsbHZEU3lDdjI3aEpXQ242Q0RSbGRK?=
 =?utf-8?B?S29KN1AxOVFQNVAweXN1YTFRazlSZUdVRE9Vb2djSkF2VHVQUS9sVFNKY3JM?=
 =?utf-8?B?MGFLVlhucEtJdS9KUTNyZ29TU3k0Q2FkRzkrQUtGNmxvSHF0bU55Z0xKOWgv?=
 =?utf-8?B?VEljZFh4VkNDRXhvWEZsdEY3ejlFSmRCY1FZMzl2cE5rMWtoeEdYdUIrOS9R?=
 =?utf-8?B?NU9iTVdGMXV1SmNYdHhqZitCVmo2ZFZSRldqTklJK1BtcDlnd3JBT1ZNVDlO?=
 =?utf-8?B?dXJkWGtoV2QrNFBZWTJZK2krZXhVZFUva0dPVFRxUjVaOUtEQ1Jyck9pSlBz?=
 =?utf-8?B?YmJQUmF6eWlQTUVOQTYyVEFZTmQ4RWpWUWMrNXFFR2diM2p6UldrWHVNNEpr?=
 =?utf-8?B?ekVwaGZFd1FCelZJdzhWdEdvc2pNQjE0ci96NTZzTEhKeUJUYXI1OUNZVFE5?=
 =?utf-8?B?TXR0SWRpTkJiVHJqTFN2SUtYZ2RsTXpLTHpxK25vRC9vWUkwdlNvWlFtV2FQ?=
 =?utf-8?B?RUZZd3JYTEJYeVZ1QzF5OTJteHRheUUvak1zZFFOSjhNK3BvSFVJYVJUdWR3?=
 =?utf-8?B?VE0va3ZiWXRpK1pjT1oyOEtYbHpkbFhxTkNhTkVBN0dvb0s1K1NSQXNyMkFL?=
 =?utf-8?B?UzN6T1VEeVhocEVNVC9lbE55QU9mbGR0eWQwRWJWa0M3b0w0NG5WMkhCdTUx?=
 =?utf-8?B?RkdUcVBjalFyMHpaWDBpL3BEVm51K0Y1UGY5QXd5ZXcra1dRQ2dmelJTeXoz?=
 =?utf-8?B?eGtBejJ2b1ExSit1V1RrZ1lDa3MyTWlyNE5yVTI2REs0dUI1azY3QT09?=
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
X-Exchange-RoutingPolicyChecked: h5qUxxgvg432Mj3pxequovbnXVN+Zj2VivxrfDTh5dMpQJfL28scDcBoq0ETZ7HypqSmDzjLfsGN6nPOUsDZNUFuRpyzkqUfbmpqySl0ZunB7mLZqibORXN/FXTTN3Z5a8qj3wh29BNum15A8mQM1VBaQDBWDhSZklOubxJxIsfoJc9MwIEVdo9ZSsKKffPwmbUtwj463+dspeiYu9FO2+MjVKC6CCfOuEU2xDDBxYpLHcAscIDhlpVARl8L0Xpt7BRiOzSc1l6xkCLc5khQOTtYEeBiiwmrVs4RCBAVKHquDSBN8tBSMnNewiPQIDSFW3a+AYescekuWmMeNPCXbA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF310D5CFFC.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76cc2549-f06b-43e4-a9ed-08df4f75b076
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 06:38:19.9431
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 37m/oxG44Z5RwphiFKvoKETfONgtAcer5lnnApkGFl1+JLUxu7N7ioUZljEx+Tq8dwT8DF3zS3vLMde/OBfbbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7403
X-OriginatorOrg: intel.com

SmllIHdpbGwgcHVyc3VlICBhIG5ldyBsaWZlLiAgSGVyIHRyYW5zZmVyIHRoaXMgcGF0Y2ggdG8g
bWUuIGJlZm9yZSBJIHNlbnQgdG8gDQpMaW51eCBlZGFjLCAgSSBuZWVkIGNoZWNrIGlmIHRoZSBp
ZCBjYW4gd29yayBpbiB0aGUgcmVhbCBXQ0wtUiBza3UuDQpTbyBqaWUgbGV0IG1lIGFkZCB0aGUg
dGVzdGVkLWJ5Lg0KDQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IEJvcmlz
bGF2IFBldGtvdiA8YnBAYWxpZW44LmRlPg0KPiBTZW50OiBUdWVzZGF5LCBEZWNlbWJlciAxLCAy
MDI2IDI6MTYgUE0NCj4gVG86IEdhbywgSmlhbmZlbmcgPGppYW5mZW5nLmdhb0BpbnRlbC5jb20+
DQo+IENjOiBMdWNrLCBUb255IDx0b255Lmx1Y2tAaW50ZWwuY29tPjsgUWl1eHUgWmh1byA8cXpo
dW9AbnZpZGlhLmNvbT47DQo+IGxpbnV4LWVkYWNAdmdlci5rZXJuZWwub3JnOyBsaW51eC1rZXJu
ZWxAdmdlci5rZXJuZWwub3JnOyBXYW5nLCBKaWUNCj4gPGppZS53YW5nQGludGVsLmNvbT4NCj4g
U3ViamVjdDogUmU6IFtQQVRDSF0gRURBQy9pZ2VuNjogQWRkIEludGVsIFdpbGRjYXQgTGFrZS1S
IFNvQyBzdXBwb3J0DQo+IA0KPiBPbiBNb24sIE5vdiAzMCwgMjAyNiBhdCAxMDoxMjozN1BNIC0w
ODAwLCBCb3Jpc2xhdiBQZXRrb3Ygd3JvdGU6DQo+ID4gT24gVHVlLCBEZWMgMDEsIDIwMjYgYXQg
MDE6Mzk6NTJQTSArMDgwMCwgSmlhbkZlbmcgR2FvIHdyb3RlOg0KPiA+ID4gRnJvbTogSmllIFdh
bmcgPGppZS53YW5nQGludGVsLmNvbT4NCj4gPiA+DQo+ID4gPiBBZGQgb25lIEludGVsIFdpbGRj
YXQgTGFrZS1SIFNvQyBjb21wdXRlIGRpZSBJRCBmb3IgRURBQyBzdXBwb3J0Lg0KPiA+ID4NCj4g
PiA+IFRlc3RlZC1ieTogSmlhbkZlbmcgR2FvIDxqaWFuZmVuZy5nYW9AaW50ZWwuY29tPg0KPiA+
ID4gU2lnbmVkLW9mZi1ieTogSmllIFdhbmcgPGppZS53YW5nQGludGVsLmNvbT4NCj4gPiA+IFNp
Z25lZC1vZmYtYnk6IEppYW5GZW5nIEdhbyA8amlhbmZlbmcuZ2FvQGludGVsLmNvbT4NCj4gPg0K
PiA+IFRoaXMgU09CIGNoYWluIGlzIHdyb25nLCBzZWU6DQo+IA0KPiBPciByYXRoZXIgc2xpZ2h0
bHkgY29uZnVzaW5nOg0KPiANCj4gSmllIGlzIHRoZSBhdXRob3IgYW5kIHlvdSdyZSBzZW5kaW5n
IGl0IGJ1dCB0aGVuIHlvdSB3YW50ZWQgdG8gc2F5IHRoYXQgeW91DQo+IHRlc3RlZCBpdC4gSSBn
dWVzcy4uLiBhbHRob3VnaCB0aGlzIHNob3VsZCBiZSBpbXBsaWNpdC4NCj4gDQo+IDopDQo+IA0K
PiBPaCB3ZWxsLg0KPiANCj4gLS0NCj4gUmVnYXJkcy9HcnVzcywNCj4gICAgIEJvcmlzLg0KPiAN
Cj4gaHR0cHM6Ly9wZW9wbGUua2VybmVsLm9yZy90Z2x4L25vdGVzLWFib3V0LW5ldGlxdWV0dGUN
Cg==
