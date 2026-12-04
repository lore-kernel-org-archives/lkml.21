Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796409901;
	b=5N4uC5K+DxFT0SmG0PDkYnVMIYBAJHhdxTuwtknmlItfx6diEyQNyI4TV0ouc3BDPWqc
	 EDlZHH3lHhMRaZjeIlUt/cIk+c448q2H4BNKzfzE3+7dDwqZYhJgwMloyfWzyVbsiwTCT
	 LPdl/BRSzJy52NbUcv/bIeu1gxGjmd8UoEEPpwKZoN2agjzH5pD81Qv5ofmsQQvoCrrvD
	 X5nyz6AFjIJXnUUDc5oHWj+u5zgUb65RWkdsTEI+kDIvavwidI9M7wRsN6kP566RLq478
	 Db9bPGeFazoo2v5tkfDyRS7ifCWVw4Tf4ziWYteajAfDOrYtAp8Dy665V0HV9J2gfNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409901;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:user-agent:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=KV9H829NVFLlOC10WIW5T1Af6WLws4HR8cRURBf83mw=;
	b=NFpy7VwYi0VSzoU+lLP7eWDAiLk81WV76laKqny/JIOIM4sjgQv5gobx2bsYlbEH5qwf
	 pDdCjCCjjoEhUYxfA35ek9slIouEhCvsJuG4x6kz7jdARfnjLwNOxNSKJnQuFLG5qj1Li
	 R3ffCNSbKtii9KsyJ4U4oeclhCzJWYKgJWut/oeAwtYJ8HLMTvxSnMQM8jJnvTR2IN87E
	 oktOCfG5dWUbxtmeU/T7QD4sJ/DKrGV6V1Uh88RfqMaxeDVsUSwGNc8Aecsxwiqjfu3eb
	 iw/CP4CzTrsNEi9kc3PIZQefJfdXIGvAqTFse/g9seCqSq2K0mPu7f/gZdr341YgqHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3q1grKa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C06606A693
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C06606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c3q1grKa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796409902; x=1827945902;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=KV9H829NVFLlOC10WIW5T1Af6WLws4HR8cRURBf83mw=;
  b=c3q1grKaP2Rm2xaBubLAD8khMiG5h5tj5e6/aSf6uShmpZeepmcav/JU
   y+RasXeamAiE36fnpTQMmjQrwlNbpzpOSD+sfKwZKL/t25yJXdBvkglQX
   ADPU1r1kwpsbCbRQBNtQ4HoNLd1sRZSBt7acK+8vimiy94hbzfAmBseO/
   VxYkaKzaPA3kC0qW2J/4Etuu+u4hEgCldcSoKEokZw6nJkBKKVf7GU9E9
   FvqOv2cviEevoJAfmsEO5p0V8q+dMWQLuMPY6QTbqpyshXdvdmEhQlBu4
   5mSifik5XZy9JdDuc+hEWF2gTRUaJLPTb7ra+YwkPni4vq30aNYucrqY9
   g==;
X-CSE-ConnectionGUID: 8wv6G7d9T+m974p1K/sw/A==
X-CSE-MsgGUID: 0fCYJ3lcR52GAdVZVu9MUw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5313309"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5313309"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:01 -0800
X-CSE-ConnectionGUID: CfzMb1/6R7SQ5CQWiopMQw==
X-CSE-MsgGUID: iSLX6ffERFS6x8vjT6RWJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14046163"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 10:45:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:45:00 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:45:00 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.7) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:45:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XGiYbwrl13W3KtPofwyGXA/1OmeNxIAU5tOYz42HESNc5kehO0J5FjO2QpAvALprWXQ/epdY1dUlEkznVyoucYpNLLqon+H+9u1E/oB18lojzBr+o+E772q0I9yR5prH8fNPcdRzLSzqWr+WkcJBNYK08B+Hy8QG3iqLXSLulJDRvI9qcBdXHiNjc4tyeQxhNoAU3BdxsBlct7s52+gUl+5Jw8zmlPeux8AxB57hd3wu4w/8X2MqNVck/8zimU/wpSKdP9AdiaQ8HPlatR9vDBmBIrSCh6DtmzXoVf4wpz4sebADKpvVt8vX4oB+OXFYHOzAKXArMiB9ZHQJMOvCew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KV9H829NVFLlOC10WIW5T1Af6WLws4HR8cRURBf83mw=;
 b=voMU12P3h6nPtOJ3v2QwP8gxtKAtHF7Qe5ruq2rBtjISkZJTKMjwGpRB2IjbVBkKL3RE6iZyFTy6l7CmXHE8KmCbTFiSqzS+a5BOUEn79RTp6vTikfiOYSffbZUvjbRIHqs7lGr/qhzo8Cn9ZXkemdZfDsWzjaSiRFvNu2YOlUXlD0O5mtIQLXmlMevHTOz/0M9dsKbHJmcAF9nW41r2luZPM1G0GGrgNYQsiM/UMpt8ePT8XQxi/Ue9zqH6Cjh4rdSFMmIiA5ktnVIUyF/fYIj6YCcBEgNsBDzBQ9Oy/5R1qjjEpDkSfhqWdKsXKThHiDRT/g0yRM0y3AV4gR0j4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SA1PR11MB8475.namprd11.prod.outlook.com
 (2603:10b6:806:3a3::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:44:56 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:44:55 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Hansen, Dave" <dave.hansen@intel.com>, "Zhao, Yan Y"
	<yan.y.zhao@intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Xu, Yilun" <yilun.xu@intel.com>,
	"seanjc@google.com" <seanjc@google.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "ackerleytng@google.com"
	<ackerleytng@google.com>, "hpa@zytor.com" <hpa@zytor.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Annapurve, Vishal"
	<vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdAAYOAgAjnoICAAhDLAIACKdkAgAAg0gA=
Date: Fri, 4 Dec 2026 18:44:55 +0000
Message-ID: <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <awfqJfLIZkxprFiY@yzhao56-desk>
	 <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
	 <axEeBMXp+0XsGCDr@yzhao56-desk>
	 <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
In-Reply-To: <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SA1PR11MB8475:EE_
x-ms-office365-filtering-correlation-id: 36c83a27-7d48-42e2-656a-08df5236b0e7
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261022075727099003|11063799006|261102123227099003|261102130727099003|38070700021|4143699003|56012099006|10067099003|261009223027099003|18002099003|22082099003;
x-microsoft-antispam-message-info: vq62NdI1FruLwC7/icf7x41K4iT+4ey/8aR5o7BoAX1oThaj7SJLzbQ6NvLo5nBgiI3Gcb7609eskS8PlfpU4NWtnuxRlkgvW+PwBzaajk0zNZ9JGO1zIOpLaJc+r0n4qQ0/wypnHyxpCHrpfIw6wB8eb9Qcxc21uh8+6HHz2VsD8WAyY8Idxo7Gw0T03oOBrl/YPqVV7bBiSt02voJpj33nS2BJQ1XDXCQHtQRYndRNsBhQ9qfvTbKBnI0Pbc3awGpnFtQuGdZhLlprp7PmUk7QPD0iTAnNjYjqfkoj/p3sz0ctVoxhjEE/qPIRRVgZaTYvBUNmiYLLt/BLy9ketQP0s086k9D/rQ53Pu1f09CWzTbn78FVzq2LXLoYNB+2XWD3UF9G/hpk3MW3zep4kR5gPKkrn3D7qj5Gx90h0BZQn91zHWqqjO2FT51h8ZVQvucElKhiszzTN/1ImdxOzkJjxtq5LRU3Dws5BPpDu9SKyC0FAlwglRS6/HWD+U1xtpXAQhYt696//cyS9gih4JHtd38Ov6w3l5wXs8sLJXjQ/7lnR+YtM1QYB4HbI1DqiAt4Brs9iGpLOImx5JPiAvMY5nlkZz/8vF5uYenqt9omum8ocTJp+EnxNErajXbYQOFWr17ECKSCUpIyrXY2LXzife1pRPmm5Zzdu94vSfo=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261022075727099003)(11063799006)(261102123227099003)(261102130727099003)(38070700021)(4143699003)(56012099006)(10067099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MEt3NG5aWGNrNGJKdkZaL2RxeEtSYzg0N0JZaG0yMXo4Nld0UjNlWGlzck85?=
 =?utf-8?B?VnFsMXBhZzdPQkFFMEdIZFBCSlZKQ0lJOW1wd2pYTXB0S1hTU1lHekp4Q3Q5?=
 =?utf-8?B?K1JjU1pIbVJvMjFuQVozQS9VYlkvMHp6ei94YnBaWjZsaFlUYmNQcE9tZGNW?=
 =?utf-8?B?dUxIKzYySU9iclhrSTVZR3NvbDJDSTgzVTJEaWsrdlFjdHRucHdvWWRwakM5?=
 =?utf-8?B?K1FRaCtLQWVKdGNKM0tWa0VzNzg4TnZhOXFHTWI4YW1GY3BFVGFtOWRPcGVx?=
 =?utf-8?B?TUF0dmNKTWVWTG1tYWpiVmVER29OWmZUMDErS3hSMWF0cXZCVUQ5QzJZTlkz?=
 =?utf-8?B?bDA5T0RiTndiMEdnMTJxV2Fnbjc1dDNQZ0oxeXJqaWZFQ2x3SjlSVyt1R2Jj?=
 =?utf-8?B?N21nck5idy9YNVgzdm15cFg5UE1KSGdPRWMwSGpwelF3UEFKT0RqMk00L0pn?=
 =?utf-8?B?cUNNU20vVE05bXdiZHdWMGc1eTJ0YkJLOHVjUWxvb1REejEzVVVjdk1tZXhJ?=
 =?utf-8?B?YWdrYW5ocmg5YnQzWlRjMUQwZ2MzT2MvNmhYcGF4anErQXpXZXJjSXhVVWlL?=
 =?utf-8?B?YTdBbUl1cHhrbHlhcCtqVCtLMUdya2R0THZwVnMySUwrczRpWUNVQldUQzBM?=
 =?utf-8?B?eklxT0JlQ2xCZjd1bmhkWFE2VXBJWjBYdVlOTmZvK0ZPUk1xNGExYlNZTzNT?=
 =?utf-8?B?aCs3NkptbjFrVmhYUllFRHVlU1E2UEJuMDF1UVo0UHh1T3NDZDcxQ3djUHpZ?=
 =?utf-8?B?ZTB6dC9qdldRUkJpM1pOcXp1bjhmSVFuTlRrRU92VXIzVkcvWmdzS3lQWVQ0?=
 =?utf-8?B?ZUVuM1MwMENNK0FHWm1IdnJZdWpYa0xQT1hQTXl1VHRXMUVlWmxlMlZoYWZv?=
 =?utf-8?B?dUIxbXRDVVg1SlgzOFNCZDVWV0QrMlRyTUtKUFNhWE5NdmZtWjYyY09IVG9u?=
 =?utf-8?B?ZzJjMmptc2VyK2J5WFJjNXBSdXFNTW9VM3E2ZWtNR2s1cFNKQ1B5eGlUdGtC?=
 =?utf-8?B?Q21RdERvRDRQN2lITVppS2VBd3U4LzhyWjRST3E0VXpnYWswU3FHVURTL3Nw?=
 =?utf-8?B?c0g1S01qbTY5TG42TW9BRzRWWFBiUFlWMnR3TzRhcExkRXJTL21IQjNVd1F3?=
 =?utf-8?B?SFNnVFd2NnNIWmpOZGtVUnNGeTVPSTYvQjl2dzJHbGFnZ3pVWFA1SVRlSGZ4?=
 =?utf-8?B?cTlmaTJlTDVpODFHc1h2Qkg0YnRtTUZFbHNQTEZkR2tWMjlkQ0NHL0ExSC9q?=
 =?utf-8?B?KzIyZ24yMWY0YjdncnNrMi8rS2hYK1c3VHp6SitSU3d1ZlNDUzlEQTJwak82?=
 =?utf-8?B?QklDYUEvUzFvM3dFL2lnblgyNFpJcnBWOVhqVWtBTUNQQXdsUzA1K1o2NEhX?=
 =?utf-8?B?RE15SDFDYUVoMmdWb1lQSVBXcUM4SjdGY0JKdy80RzErQ2IxV1pmRGdKVEpR?=
 =?utf-8?B?TzY4UjN0VmlDTmdaQWpONkJjRGVBenNnT0NGS1dLbWVna2NuYStiMVpDVGpR?=
 =?utf-8?B?ck8wS3FKbk14dks4NmhUdWFUclZhbkRLLzhBa3BWQXVoekUrY1F1OCtCeDVD?=
 =?utf-8?B?NHdVejJPcWh0QzJwRFFhVkR0LzZEMzZ1V2h1WDhCOStaREd3SlE1b3dkMUtH?=
 =?utf-8?B?RkJ6STBXNUczK3dXMGZXL3JTeDFYMzlDSndBWUtNQTNQbHNiMXRTYnF6VDlv?=
 =?utf-8?B?K25pUXVnRW5UMmlWK2VQSWovVFg4Y3NsL1VXSWRPbkdnaC9rV3RZcm1VeEh0?=
 =?utf-8?B?cGZoOE05MzZtSlI1TE80Q1VCRDdLV3NBdjQwRE1YYVd2dzc4dXM2MDRjYVZM?=
 =?utf-8?B?VGlOdVVnbXZmT3BYc0YyMmdlZEM5OHJzQU5OQVhFTFlEUFVPVlF3bVlIbHpQ?=
 =?utf-8?B?SGRNbHd3WUI1RVgxMW5NbGlhUjVsOFdGOW1XUEZEN2h2bkZGQlpDRWsxODBO?=
 =?utf-8?B?NFAvR2tHd2lLejRkMUFlamI5dkFTTnp5RmZINFoxcWgydHp0dk04VWFQL0RN?=
 =?utf-8?B?NERySTBjNHhPQ2NZMFVxZW1jR1BlNkErZ1dVZTQrUEF5UHFKZ0x4dG9sYlJP?=
 =?utf-8?B?ajBiV1RNVXBiMjhEVkhPZ2ZLQjZSYUE1dmlGUHo5ZmpySUdrT1JrQXR0cG9E?=
 =?utf-8?B?NGorS25zb0FOY3Rka0sySFJDdmdYNVc3NkFQMVJxMWJTMEt2bEdhazB5YmFa?=
 =?utf-8?B?WHFDU1FDQTgxbEZaM0hMUjBzMGVBTEhIUTlqKzNqZm01dWZKbklhQ3BBNTdZ?=
 =?utf-8?B?VGxmdXEyb1ZMWmJtQ3VQSEtreHA3aHJFT3lmcWU4Zmo2ZnZMemlaU1pMdkoy?=
 =?utf-8?B?SHhzTVF6eXNLK2VoaTlpY3hLMGpZSUVBaGZrMjBiQzJPaVFwVC9aTk5rbUYy?=
 =?utf-8?Q?FVTrxXaLWs5vxWW8=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <25B4C047C68C8047A279317838E5210A@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: T2xygl5vobYZDKbHsO0ZeprPkuQZa8gt8aTl1pSjub8HOcCX3ng7kpAOGx/TZbnfKWDo0DwT62+J6/PlrpR6zo8SUjtB1OyCDN4Bx0mOMB1rGf+EsRwcAdZ0q0J+QT69iQfKCy+8GnThlvNzAR9n/MFsSaJlmxAROyqVtJUlwGXy4p8fTjzeUAJ7EeSFvO/9mGOQ8joec6PLvXY8ycbCu2uCoeTKXptXy77CV6cicApwAsyxHOpzwk8rmb9+rUifOvI31rjLLKhMAped2FmmU5PkxpVuOgF2gl8NsLtkizwxu+zHpKh3PJtVh3r1t6K2u3cHFZtplTPbKfoyzXgX9A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 36c83a27-7d48-42e2-656a-08df5236b0e7
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 18:44:55.9492
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Yauq5DaX0IRIWsMZNc1KAktyidoj5w9mqRhBjazTxL3ERi0SjVrA9u0yCVqHn5IGcxR5T4cqrPKthW81HQIFSmDmFNdXvhxSYGLa/L4oIDo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8475
X-OriginatorOrg: intel.com

T24gRnJpLCAyMDI2LTEyLTA0IGF0IDA4OjQ3IC0wODAwLCBEYXZlIEhhbnNlbiB3cm90ZToNCj4g
T24gMTIvMi8yNiAyMzo0NSwgWWFuIFpoYW8gd3JvdGU6DQo+ID4gQmVzaWRlcywgU2VhbiBwcmV2
aW91c2x5IHBvaW50ZWQgb3V0IGl0IHdvdWxkIGJlIGJldHRlciBub3QgdG8gYXBwZW5kIERQQU1U
DQo+ID4gc3VwcG9ydCBhdCB0aGUgZW5kLiBodHRwczovL2xvcmUua2VybmVsLm9yZy9hbGwvYVhx
U2cyblVTWUpNYmNYVEBnb29nbGUuY29tLg0KPiANCj4gSSB0aGluayB0aGlzIGlzIG9uZSB3aGVy
ZSBTZWFuIGFuZCBJIGRpc2FncmVlLiBIZSBvYnZpb3VzbHkgb3ducyB0aGUgS1ZNDQo+IGNvZGUg
aGVyZS4NCg0KSSB0aGluayBZYW4gaXMgYSBsaXR0bGUgb3ZlcnNlbGxpbmcgd2hhdCBTZWFuIHNh
aWQgdGhlcmUuIA0KDQpIZSBkaWQgd2FudCB1cyB0byBtYWtlIHN1cmUgdGhlIGNvZGUgZGlkbid0
IG5lZWQgdG8gYmUgaW1tZWRpYXRlbHkgY2h1cm5lZCB3aGVuDQpodWdlIHBhZ2VzIGZvbGxvd2Vk
IERQQU1ULiBUaGlzIGxlYWQgdG8gYSBwcmVwYXJhdG9yeSBNTVUgcmVmYWN0b3Igc2VyaWVzIHdo
aWNoDQppcyBub3cgbWVyZ2VkLiBCdXQgdGhlbiB3ZSBzcGxpdCB1cCBEUEFNVCBhbmQgaHVnZSBw
YWdlcyBhZ2FpbiBhbmQgdXBzdHJlYW1lZA0KdGhlbSBzZXBhcmF0ZWx5LiBTbyB0byBzdWdnZXN0
IGhlIGhhcyBtYWRlIHNvbWUgbWFuZGF0ZSBhZ2FpbnN0IHNwbGl0dGluZyB1cA0Kc2VlbXMgbGlr
ZSBhIG1pc3JlcHJlc2VudGF0aW9uLg0KDQpCZXNpZGVzLCB0aGF0IHJlYWRzIGxpa2UgYSBjb21w
bGFpbnQgYWJvdXQgcmV2aWV3YWJpbGl0eSBpbiBnZW5lcmFsLiBUaGUgaWRlYWwNCnNwbGl0dGlu
ZyBmb3IgbWFraW5nIHNvbWV0aGluZyByZXZpZXdhYmxlIHRha2VzIHRob3VnaHQuIEl0IGlzIG5v
dCBzb21ldGhpbmcNCnRoYXQgY29tZXMgZnJvbSBoYXJkIHJ1bGVzLg0KDQoNCk9uZSB0aGluZyBJ
J2QgbGlrZSB0byBoZWFyIGlzIHRoZSBkaWZmc3RhdCBZYW4gc2hhcmVkLCBzcGxpdCBiZXR3ZWVu
IEtWTSBhbmQNCmFyY2gveDg2LiBBbmQgbWF5YmUgc29tZSBtb3JlIGNvbnRleHQgb24gdGhlIEtW
TSBzaWRlIGNoYW5nZXMuIElmIHRoZSBhZGRpdGlvbg0KaXMgc21hbGwgb24gdGhlIEtWTSBzaWRl
IHRoZW4gdGhlIGNvbmNlcm4gbWlnaHQgYmUgZXZlbiBsZXNzIHJlbGV2YW50Lg0KDQo+IA0KPiBC
dXQgYWxsIEkgaGVhciBmcm9tIG15IGRlYXIgY29sbGVhZ3VlcyBhdCBJbnRlbCBpcyB0aGF0IHVz
IG1haW50YWluZXJzDQo+IGFyZSBtZXJnaW5nIFREWCBjb2RlIHRvbyBzbG93bHkuIEknbSBob3Bp
bmcgdGhhdCBzbWFsbGVyLCBtb3JlDQo+IGRpZ2VzdGlibGUgc2VyaWVzIG1ha2UgaXQgZWFzaWVy
IGZvciBtYWludGFpbmVycyB0byBjb25zdW1lLiBCZWNhdXNlIHRoZQ0KPiBiaWcgcGF0Y2ggYm9t
YnMgd2l0aCB0aGUga2l0Y2hlbiBzaW5rIHVwIGZyb250IGFyZW4ndCB3b3JraW5nLg0KPiANCj4g
U28sIEkgZG9uJ3QgX2tub3dfIHRoYXQgU2VhbiBpcyB3cm9uZyBoZXJlLiBCdXQgSSBzdXNwZWN0
IGhlJ2xsIGJlIGENCj4gaGFwcGllciBhbmQgbW9yZSBwcm9kdWN0aXZlIHJldmlld2VyIGlmIGhl
IGNhbiBjb25jZW50cmF0ZSBoaXMgcmV2aWV3DQo+IGF0dGVudGlvbiBvbiBzbWFsbGVyIHBpZWNl
cy4NCj4gDQo+IE1heWJlIEknbSB3cm9uZyBhYm91dCBEUEFNVC4gTWF5YmUgSSdtIGp1c3QgZ2Vu
ZXJhbGx5IHdyb25nIGFuZCBJIGRvbid0DQo+IGhhdmUgYSBjbHVlIGhvdyB0byBnZXQgYmlnIHBh
dGNoIGJvbWJzIHRvIHBhc3MgbXVzdGVyIHdpdGggTGludXgNCj4gbWFpbnRhaW5lcnMuIE1heWJl
IHRoZSB3YXkgS1ZNIGlzIGRvaW5nIHRoaW5ncyBpcyBfYWxyZWFkeV8gb3B0aW1hbC4NCj4gDQo+
IEJ1dCBJIHN1c3BlY3QgdGhlcmUncyByb29tIGZvciBpbXByb3ZlbWVudCBzb21ld2hlcmUuIEFu
eWJvZHkgZWxzZSBoYXZlDQo+IGlkZWFzIG90aGVyIHRoYW4sICJqdXN0IGtlZXAgZG9pbmcgd2hh
dCB3ZSd2ZSBiZWVuIGRvaW5nIj8NCg0KSSdtIG9uIGJvYXJkIHdpdGggdGhlIGN1dCBtZXJjaWxl
c3NseSBhcHByb2FjaC4gSSB0aGluayB3ZSBhcmUgc2VlaW5nIHN1Y2Nlc3MNCmZvciB0aGlzIGFw
cHJvYWNoIGV2ZW4gb3V0c2lkZSBvZiBURFguIFRoZSBleGFtcGxlIHRoYXQgY29tZXMgdG8gbWlu
ZCBpcyB0aGUNCkxBU1MgdXBzdHJlYW1pbmcuIFRoZSBpbml0aWFsIHZlcnNpb24gaGFyZGx5IHdv
cmtlZCBmb3IgYW55b25lIGJlY2F1c2Ugb2YNCnZzeXNjYWxsIGNvbmZpZyBleGNsdXNpb24uIFRo
ZW4gdGhlcmUgd2FzIGEgc21vb3RoIGZsb3cgb2YgZW5oYW5jZW1lbnRzLiBJbnN0ZWFkDQpvZiBv
bmUgZ2lhbnQgdW53aWVsZHkgc2VyaWVzIHRvIGhhdmUgdG8gdHJhY2sgY2hhbmdlcyBpbi4NCg0K
V2UgcnVuIHRoZSByaXNrIG9mIHRoZSBkZXNpZ24gbm90IGJlaW5nIGFzIGlkZWFsIG9uY2UgeW91
IGdldCB0aGUgd2hvbGUgdGhpbmcNCnRvZ2V0aGVyLiBTbyB0aGUgZXhjZXB0aW9uIGZvciBjb25z
aWRlcmluZyB0aGluZ3Mgd2lkZWx5IG5lZWRzIHRvIGJlIGFueXRoaW5nDQphcm91bmQgdUFCSS4g
RXZlcnl0aGluZyBlbHNlLCBJIHRoaW5rIHRoZSB0cmFkZW9mZiBvZiBzcGxpdHRpbmcgdGVuZHMg
dG8gd2luLg0KQnV0IHllcywgbGV0J3Mgbm90IGJlIGRvZ21hdGljIGFib3V0IGl0LiBFdmVyeXRo
aW5nIGNhbiBiZSBjYXNlIGJ5IGNhc2UuDQoNCg==
