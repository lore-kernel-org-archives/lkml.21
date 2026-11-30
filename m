Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079326;
	b=cMHdApnvkX0iTafTvA2D5fmSkBkPRE0QI+HgmMaK/WAqfsm7cPddUALzflVdJqh/QgIk
	 XLiycvHIfFwTa/fzR/UJDxZ5e6IV3Wr+V92WZrliwCAC9sBxV53/pxkcUI/XLbrO053fY
	 b9UdM0Cowf4RO46sggWjwUtHqm/rSBUf/iETSzSumDrkYFVFK8JtVjrcpCRH8lEpf+mTC
	 0o/XQdDolJ4oRdPZNP/n4T6TtsNAaOztNw4c7jxNqKEDEyFA6F4+nF+n7uN0EpL/TWQvg
	 /mW1ebLAI7OVItzHa/jrDwws1L77+0pPDQR7ChyTo8XOOxZs7dHlkGQ5fEYiOv0MQkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079326;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=CUVCX9cWf5n01U7FgmGzZ1PvxNeJD4z59S/FozQVl/A=;
	b=n2LtrFHUTZcEWByV381AivdGla69oF2OPTFnGRF/7MXEhfdRXn9XAKccKDj3kvHos6FG
	 dx91CzstZPhOb3nIdy5KTVAtG/GQSSogqN94MWslULk/jp+KqtsGli81ivi6Q5PVgILqN
	 5309NepR/4Izn3ghHLg7bVYm7eOM9nFJbiftRIwZ4rXMO8V4J4wJR8dGW5dVsfdaAvURT
	 2+1W3c1eFMe6sfGxPi/pdkzDQPjwd69obNgNCXbtLdptQylfc0zmPCPWZO3EGulDRSWK0
	 nEJs3S0YBzs505rdfZbAzybzyoQ81/QDvzB3Qcwpr52JPEdU1KDebI1D1caPzCSvoVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3SP0y3m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0963B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0963B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3SP0y3m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796079326; x=1827615326;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=CUVCX9cWf5n01U7FgmGzZ1PvxNeJD4z59S/FozQVl/A=;
  b=a3SP0y3m5bN5W54gMl+GtoTlq6cSR6boTGIgm5paLzDNvIKqr8JPoNSJ
   Qu6CqgESiNAa7MqmDWzglj2TQz64pE/+vUE7voaKK5wJU3zIQPs4s/pGC
   j+AeeV0JjY7GYrmDRY8xOP08EP7wt8MCrOP0YGanD05lrrIh7oNQuByUu
   +JWBWU/HEpHPjBcFs6NDsFtPucfny/13YMM6AyUN0b5qeQTPIsfKpgFot
   C6i2VSqNYEFmLcCrNsRXIOnRAoWQ7RC8oioZIKdQjjiZHc5TUoC/O/7Sv
   2NOR5qv4Awt/RTEkfBYFDLjYbFt0ETwKfzoks7kcRwCaKyCcB5FFogo+T
   Q==;
X-CSE-ConnectionGUID: EuDYUpRuTgeM89tFv2pdLQ==
X-CSE-MsgGUID: q8+9yWTQRPKQrOK2H6/DNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4951016"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4951016"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:55:25 -0800
X-CSE-ConnectionGUID: rL8KVny8S8StHQGrPFo0WA==
X-CSE-MsgGUID: anMsZWtHTIu1onTBr8JN9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13556714"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 14:55:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:55:24 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:55:24 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:55:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nH3SU6Rvm/wldoNEBfpIXOaW9kNHNNYy/Uy8mT0nTwBm+aeeOkjpeDzIHG0cWcFHamgr6iB+VNQJiz/pHk5OulK+AGyJTGFtELO+qriWoNz8KFcM6ZMr0yPXujME/in+TMbvtCbcQFWxWLlMNTcqbmVpkIfv9sF1Kd39qXzQMWL1kOMQ4SqiGRg3cpiKlcwTEv3BgaYM90ejHLzLwNmFYwQreslwAJZZX4qaEaS6ZxoO23z8ci+zfcfGeDSqxZQkEzUkI0lbF+Axw1rv7/TQE+Qn2ekNcAqgWsbKG5TZz+6DUCb89dFUB7pDOfJDe2RQYJqNg6BgFTpJvlkVG18NMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CUVCX9cWf5n01U7FgmGzZ1PvxNeJD4z59S/FozQVl/A=;
 b=wuJ7FIVsUGpe1mYJMWyJnWe0dsRo+csSvbvLoDvqm61fu29hm5NVQwq3DwWgYvJDBphhhRKO8Tv66GlTVRlTbqB0kL0Lwot8FFx7kePeJekU4WKt0JjFTIPpyyXOLE1kMYSIF3TObjp6RqdLhDj0UwTeWy40ZBbuWFUYz+xALsP2qMwg5xLs6c8eKs4PWSUdHlYm2sUtAa80ro/p+K4i0mQ4WzFvRJadxOH/lpQnPWMR46kvhp42soeCn4ULCoAEAa+S4yT8ZC7Y4FryHxUHKPWJpCzrNpnzz3v+c49ryJTev3iuziQSXbLrDzX0I+CiN5fTKBVqpxkBRQVbAM46vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 22:55:15 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:55:14 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "rppt@kernel.org" <rppt@kernel.org>
CC: "luto@kernel.org" <luto@kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>,
	"peterz@infradead.org" <peterz@infradead.org>, "hpa@zytor.com"
	<hpa@zytor.com>, "mingo@redhat.com" <mingo@redhat.com>,
	"thomas.lendacky@amd.com" <thomas.lendacky@amd.com>, "bp@alien8.de"
	<bp@alien8.de>, "tglx@kernel.org" <tglx@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/9] x86/mm/pat: flush the TLB when only an alias mapping
 changed
Thread-Topic: [PATCH 1/9] x86/mm/pat: flush the TLB when only an alias mapping
 changed
Thread-Index: AQHdcsNTwQm1C6E9DEuvLmaIGq2Pnbc95pgAgACqkACAAMMegIAAt2yAgAdKfQA=
Date: Mon, 30 Nov 2026 22:55:14 +0000
Message-ID: <140c921f0582728b590ded89772a6bc55ca42058.camel@intel.com>
References: <20261112-fixes-x86-v1-0-791adb8d6670@kernel.org>
	 <20261112-fixes-x86-v1-1-791adb8d6670@kernel.org>
	 <b7bd4a18c420fe65728f4d50b69e2be0d1d39aaa.camel@intel.com>
	 <awajjPwS-dKPnsKT@kernel.org>
	 <6b5c846e80f8bc0f8239a553caad57bcf9b7117d.camel@intel.com>
	 <awfhF2GIwALm1dD0@kernel.org>
In-Reply-To: <awfhF2GIwALm1dD0@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SJ2PR11MB7546:EE_
x-ms-office365-filtering-correlation-id: 88fc71ef-9afd-4bdb-7b73-08df4f34feff
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|4143699003|6133799003|18002099003|22082099003|10067099003|11063799006|56012099006|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|261009221227099003|261021121427099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: YE/LSPJ2mlSQPr99YCUnSxoC2U8y+GUZIo8Dh+XRbwDbtMaAVD+pIcqWKOikPjI+676xiZ6RAjXKqOIrz2Y9HWRmdKHOkNhptAWk91PkBqYIUHDbZ6nzlzzaqohs4hPVQF2qS2U73Uct4MxZvxMT7b55I/eFL+RU3vTWvEFOQdtaa432Nyzph9mnoMgqUDxrtTlllsBCa8jUkgh+6QTSuNk5pia1oozSiyilY4AnQ+Oa6zjgWSf2J3p48qIrI+Egh1v7iVoZXtQ61KM8csRHNOBPM+dEH/WMH7Y1CLHO+2TQ1lrwZA85b9FlbIl6QXDlZ+k4b1rwt8vIwWrlruEF+i7B7K+VlX5ODEZtM1gmw0CyKn0CqSSt3Km0hKmJ9z5Sivyn2p75haPG948K6Uo8+2VjwO9HO1fMJcZwkk48/4wAvR6htQGri+7Gv8VVlISaFxza9KtqPm044+0bAwwAKvxccA6uZZJn9wwHN5ri+hTqoiXeOmBOh3DEIhjfUE5jL7mKsCimQqvFz+T93Z1deHC/1b8UuMcz1s/EYhMsSjNjHpVjX/7h/BrKD2aFZHfLuShYBySFBWvQAwO1xqvxbHicn4JtpEq0bkQbUQCej1lF8OqUewn3ckGWGdMrpM3om8L8l/yj0dvzIqS5m/KK7dXxmHHiiahqqmW6UVvNcKA=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(11063799006)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(261009221227099003)(261021121427099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZW1LK1RQVWNyUTlyQ0tOajgrUG1QM2xnU3ByL0tZd1RjRmxFd2FvRkovU3Bl?=
 =?utf-8?B?MTlZRG84VmJNT3NoaDhzUHd5bTZoWFovc2xPc01SdGpLYXlUTmY3azFhbjgx?=
 =?utf-8?B?Q0lRTUFpN2tXOE11TUhWVCt4Wk1vL0pNMlVrcHJPaGtvNm9HcER0ZVIyYnBs?=
 =?utf-8?B?cHRuOUljTjJGLzBZRFRNVTRGVFFjb3dyZmxwRnFTcWpkY2xwOXZoSXBOeVZ3?=
 =?utf-8?B?V2h1SE1wNDRiemM1T3c1Q2ZhdGdveHNOMnBEME9JVDk2UmhNK25CRy9xVGoz?=
 =?utf-8?B?TkNuc3ltM2xzRUhxQnZZYUJwRVFBNjc0RVo4ZHlWVVBzTy9USE8zeFhLUENi?=
 =?utf-8?B?eEo2cnRibW0rVW4ySzdMWmR2VmR1bGpzdUUxYWlUbm5iaEdiUTlPQWhJQms5?=
 =?utf-8?B?dEtVR0Q2a2J4RjgrSHB2NGF3ekEwNDE2ckdJc2FNbW9lYnQ5Z3ZVZGxFa00v?=
 =?utf-8?B?MVZjdEc1cTNqbGppQmhJQWcyeVVtTndpb1E3OHFwMjBUSjVGWjV0ZkRncVNT?=
 =?utf-8?B?TnNZS25KRE5xRWhpaEZybGc2OXQ1VzAzbmZRb0tYQ0gyRUh0OUc5YjZiOXNM?=
 =?utf-8?B?VWE3c01md2FOb1NOT1FZR29FbVdWRGRLRGdzRXF0Y1ptT0pQVXpuRVR1TEpY?=
 =?utf-8?B?dklCY0VMZVJkYi9iZzF2cXN0R3NlMDN4UHh3UGZCSmJTNG9laE40cTc1c3Vm?=
 =?utf-8?B?U1hPT1BKdkJ3MlRsNnVGMTduWDJSM2JadjNScHk2eTZsYW1mSFZpYVhtc1BF?=
 =?utf-8?B?ZGVRSVgyWk9GclhFbUt0TEdsZWpBUmlPSG9XU2tnYXc0QXVzbVFuMmM1aWg4?=
 =?utf-8?B?MDduKzJjeTQwNFEvSXhEVHptMVV0TjNpY0Z6MmdVR0RNMC9xUVgzZFVjcysw?=
 =?utf-8?B?T2xYaUhmSkpUQ1FzQnJlTVRmTU5aUE50VkVRY0RPQ0VETWFJL1llL1gyc1FY?=
 =?utf-8?B?aW5WK2o4Ym1PRkNmMENBM2xTQlhRK3V6SldqcUhwTGdkNEVCOHArV2tDVncw?=
 =?utf-8?B?VFRZY29vd3ppRHlmK0FPQmZUaXN0OU5hSms1K1BGMGpDNHowUlJXckpHclRX?=
 =?utf-8?B?bkZzZElZTEtKdG0yU3NpbzVrZlpWZ3lPQ1JaTkdDVWxiK1FHNkpsNENUZzBJ?=
 =?utf-8?B?VlhTNWtQWUF3d2hyV0dOalhmYW1CWUhGdnl3VlFlNVowd3ZsRG5Fek52SmRM?=
 =?utf-8?B?ZG4wNnc2TjhPdGNneDYxelFjcHV1eitXTXd1VGgvUThaVGVYQ1V4ZGN6Zlkw?=
 =?utf-8?B?WHlxelgxUmFqUHRhK1kya0lUMDE0RytYM3dYUTNrTG5QRmp5YUFCRHBxR2Vp?=
 =?utf-8?B?OXJFcCtqL3prV3RxMHdIaFRVQU0xTVdLMmhMblc0ZkFsY0JNTytMNmRaZUly?=
 =?utf-8?B?eWh2cUxaekZzcXJjUHh4TWQxcVhQR2RLTDVaNnF5b0VOaUNGdkRhRW15T0l1?=
 =?utf-8?B?dGp0S05yYUNka3dGdUNIa0lNTUVBWE5WUUE2S0xMQjRUVGFlcUZ3OEJqVmRj?=
 =?utf-8?B?WnFNLzBSMU8wSGhORDloS1BSb0gxbmFKS3IxOHpDd0hUWmpLQm9OVGRNUUhV?=
 =?utf-8?B?ZnFFRjlZVlNaSEN5dnMwVUtGcUI2cDlHTVpwT2lRakxveTdBWXdVMWdLQ05P?=
 =?utf-8?B?VmU4ZE9sRVJFbDZvU25DT2pIYlBOdUFQWEN6NTEzQ1ZmWC92UlBpdEtRcjE3?=
 =?utf-8?B?N2hXams4d1lsNmszMktza1J1T044ZlVhWVNZOG52SVlUZzJ6RnRtMWV5RVB0?=
 =?utf-8?B?b0RxZjJ5VVV1L285aC83T3dKZ2ZiSDE5WFc2RzRnYzVSRm9yVEExdjJNYkty?=
 =?utf-8?B?YU04ckhOSjNoNUtYYlBWVmpSN3dMNmhOYWZVSSs3NjRZbCtxWkc0aHgwbDBB?=
 =?utf-8?B?c0kxam9NVlRxUzNTbTc0cTFuMmVKUlFVWG9ZYkgraitkc2doVlNLdUtnRk9r?=
 =?utf-8?B?WFRVejhJYUFNMjlEc05tSGQzWGE5b3pUQmpoRUlGZTN0bVVaQ0JScFlxSFZt?=
 =?utf-8?B?QVUraVptVEhFZ1FiRUZ4ZXNFMXAyK2lrMFZ1RGVteUhtN2ZFblIxYjJoVnF5?=
 =?utf-8?B?bHdJeTJ1SzA0ZVRwNWtGVjNOZ0JIdmxmOVgzWmVIdnhZRWl6dkpTZU4zU0Qw?=
 =?utf-8?B?b1ZETmJYdTRONGUzRnhLRGRNWkFjdDVmaDNLLzZRS0dMTzBIOHlEMURHVytW?=
 =?utf-8?B?UElVSjhmUXYxWlUyanUzUW00MDJyamVtY2F0RVVqSEYydVhsMHl3RTJBem9s?=
 =?utf-8?B?Z3BhejhZbFBYYWVadnlZTjZkaE90TE5tSWlzeWk2VU1YVUJvQ0s5YjRkd2Ji?=
 =?utf-8?B?QmxqbzUvYkRmWXRIYWNOR3BPWDFWckY5WjBZU2tCNzZkR1U2U3pFZFNuTXMw?=
 =?utf-8?Q?iPmADr3HHKnvEogE=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <898D4DDC44B2DE46814D902094357A94@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: KSXjJlWVV5RqzxtEDd3FUMEtJZLmr3LOcSQzGwl7P8D+tUxig+EgUjpRibu4cUm0PumLNbU4awembZSidV99BSnsyuoDOWBYQYRSeeco4Qg/jVGT5ApjzedUe/EH8upadOVSs55z/vMVG7oJYhpdT9PxYICrd4WIyV7gf8npf9ww56IFHgYojjS7f7R3JDitUhFTm2l4gKFyDu73k8ULGG15GAkbuPszTFDR0deTWhzdUUKd590SPuZl86Y7AGh/HO2qzOoVUxETxl0n/wzopIMa+2YiRCM3rke58sxP+GEpjR3cU97hbWZb5K8w0hI1wnA5O8is4ivUr9QqBzxzKQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 88fc71ef-9afd-4bdb-7b73-08df4f34feff
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 22:55:14.4756
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BdoGI3Tmstrc0IKIqqi9Ox0KTQcMRPW5sQ4j3WvLNT411JAUVEA4zEL9Iv0XhwMi9Q+sxlhGVA2+59GdBt9xP5GLTn4+uZBc0LqftMRRDiY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7546
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTExLTI2IGF0IDA5OjM0ICswMjAwLCBNaWtlIFJhcG9wb3J0IHdyb3RlOg0K
PiBPbiBXZWQsIE5vdiAyNSwgMjAyNiBhdCAwODozODoxOFBNICswMDAwLCBFZGdlY29tYmUsIFJp
Y2sgUCB3cm90ZToNCj4gPiBPbiBXZWQsIDIwMjYtMTEtMjUgYXQgMTA6NTkgKzAyMDAsIE1pa2Ug
UmFwb3BvcnQgd3JvdGU6DQo+ID4gPiBMaWtlIHRoZSBjb3ZlciBsZXR0ZXIgc2FpZCBpdCdzICJ1
bmxpa2VseSB0byBoYXBwZW4gaW4gcHJhY3RpY2UiIDopDQo+ID4gPiANCj4gPiA+IEN1cnJlbnRs
eSB0aGVyZSBhcmUgbm8gY2FsbGVycyBpbiB0aGUgdHJlZSB0aGF0IGNvdWxkIHRyaWdnZXIgdGhh
dC4NCj4gPiA+IA0KPiA+ID4gSSdtIHdvcmtpbmcgdGhlIGdlbmVyaWMgc2V0X21lbW9yeV9jb3Jl
IFsxXSBhbmQgdGhlIGJvdHMga2VlcCB5ZWxsaW5nIGF0IG1lDQo+ID4gPiB3aGVuZXZlciBJIHRv
dWNoIGFueXRoaW5nIGFyb3VuZC4NCj4gPiA+IA0KPiA+ID4gU28gd2hpbGUgaXMgYSBkZWZlbnNl
IGFnYWluc3QgcG90ZW50aWFsIGZ1dHVyZSBpc3N1ZXMsIHRoZSBjaGFuZ2UgaXMgc2ltcGxlDQo+
ID4gPiBhbmQgSSB0aGluayBpdCdzIGJldHRlciB0byBoYXZlIGl0LiANCj4gPiA+IA0KPiA+ID4g
TWlnaHQgYWxzbyBzYXZlIHVzIGZyb20gcmV2aWV3aW5nIHNldmVyYWwgTExNIGdlbmVyYXRlZCBy
ZXBvcnRzIHRoYXQgd291bGQNCj4gPiA+IGZpbmQgdGhlIHNhbWUgdGhpbmcgOy0pDQo+ID4gDQo+
ID4gWWVhIGR1cGxpY2F0ZXMgYW5kIEFJIGZhbHNlIHBvc2l0aXZlcyBhcmUgYSBwcm9ibGVtLiBC
dXQgY2hhbmdpbmcgdGhlIGNvZGUgdG8NCj4gPiBwcmV2ZW50IHRoZSByZXBvcnRzIHNlZW1zIGJh
Y2t3YXJkcy4gVGhvdWdoIEkgZG9uJ3QgaGF2ZSBhbnkgb3RoZXIgc29sdXRpb24gdGhlbg0KPiA+
IGp1c3QgZHJvd24gaW4gdGhpbmdzIHRvIGNoZWNrLg0KPiANCj4gVGhlIGNoYW5nZSBpcyBtb3Jl
IHRvIHByZXZlbnQgYSBwb3RlbnRpYWwgZnV0dXJlIGlzc3VlIHRoYW4gdG8gc3RvcCBBSQ0KPiBy
ZXBvcnRzLg0KPiDCoA0KPiBXaXRoIG1vcmUgYW5kIG1vcmUgdXNlIGNhc2VzIHVzaW5nIHNldF9t
ZW1vcnksIGFkZGluZyBjb2RlIHRoYXQgZW5zdXJlcw0KPiB0aGVyZSBpcyBubyBtaXNzaW5nIGZs
dXNoIG5vdyBpcyBiZXR0ZXIgdGhhbiBodW50aW5nIGl0IGRvd24gd2hlbiBzb21lIG5ldw0KPiBj
YWxsZXIgaGl0cyBpdCA6KQ0KPiANCj4gPiA+IFsxXQ0KPiA+ID4gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvYWxsLzIwMjYwNzIxLWdlbmVyaWMtc2V0LW1lbW9yeS12MC0xLXYxLTAtMmMxZmM2MjMw
NmIzQGtlcm5lbC5vcmcNCj4gPiANCj4gPiBOZWF0Li4uIEJ1dCBJIHRoaW5rIHNldF9tZW1vcnko
KSB3YXMgbmV2ZXIgdGhlIGlkZWFsIGludGVyZmFjZSBmb3Iga2VybmVsIG1lbW9yeQ0KPiA+IG1h
bmFnZW1lbnQuIE1heWJlIHRoaXMgaXMgc3RlcCB0b3dhcmRzIHRoYXQ/DQo+IA0KPiBUaGUgdmVy
eSBmaXJzdCBvbmUsIHllcy4NCg0KQ29vbC4NCg0KPiANCj4gUmlnaHQgbm93IGl0J3MgYSB0b3Rh
bCBtZXNzOg0KPiANCj4gaHR0cHM6Ly9kb2NzLmtlcm5lbC5vcmcvbW0va2VybmVsLXBhZ2UtdGFi
bGVzLmh0bWwNCg0KSGEhIFllcy4NCg0KPiANCj4gYW5kIHRoZSBmaXJzdCBzdGVwIEknbSB3b3Jr
aW5nIG9uIGlzIGF0IGxlYXN0IHRvIG1ha2UgYWxsIGFyY2hpdGVjdHVyZXMNCj4gYmVoYXZlIGNv
bnNpc3RlbnRseS4NCg0KSXQgd2lsbCBiZSB0cmlja3kuIEknZCB0aGluayB0byBzdGljayB0byBq
dXN0IHVuaWZ5aW5nIHRoZSB2aXJ0dWFsIG1lbW9yeQ0KcGVybWlzc2lvbnMuIFRoZSBjYWNoZSBw
cm9wZXJ0eSBzdHVmZiBnZXRzIHZlcnkgeDg2IHNwZWNpZmljLiBNVFJScywgZXRjLg0KDQpXaGF0
IGlzIHRoZSBpbnRlbmRlZCBzY29wZT8gRGVwZW5kaW5nLCBpdCBtYXkgYmUgYmV0dGVyIHRvIGJ1
aWxkIGEgbmV3IHRoaW5nIGFuZA0KdGhlbiB1bmlmeSBpdCwgcmF0aGVyIHRoYW4gdW5pZnkgdGhl
IG9sZCBpbXBsZW1lbnRhdGlvbnMgb25seSB0byByZWJ1aWxkIGl0Lg0K
