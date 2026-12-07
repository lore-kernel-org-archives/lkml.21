Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671446;
	b=SufkpA/lNj6vBRCdaPW689b0accCoKGR5n/O5rW9RcAv+gV8H/0LIII7Sm6eHm4iXjiq
	 eipyjWqtjqDQNpjoKXExUNa9IDelS7cOM/1K8POmccwxddDJGkzD+9y+h4fRkZE/uMTWn
	 rs6ouWkby3YS2L8C1HwOXdBA9ZyyjTOuzSbu9iflSRrpCGQYkanf/TWlzTIs1TDG3gMpK
	 slwbcG5u3uS849mM0jrzZ1QyPUjvgfHlpzyuut/9OoVanj1L0Kj/yctoS7bF0xeJhXNQd
	 g1AvEZQX4g/nTih3Fw5HHB1RmjSrN0967g8XQm3r1O2D4FMCPt23NjDVOXzR7nAcYJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671446;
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
	bh=oLks0JU0CBjl/upMgyjgTsVMUoWZbCocYUQ3AZgBcBU=;
	b=f0gVs+GDY/V3Z+e1mVmyU8EnfCIy0IydvoEg2SNvlVJhh9H5/aP1FzU0/vh9tRXd50Gv
	 +OoHslfNcecqyNA2ostUEgUIMPIIGLr/UqnvvdAaJYhLFSsiP/bGKOivXJLNaIztt/4ov
	 rWBmcwmh/mcCEIiaCxvJKQnDRAHXLolNgG/a0nIwDZQk05mEFwGQgnnwNfWeoWG2U19mr
	 Jx+2MmbeXNiWfC/DTSt7rjkf97Z3g6wQv8jceGHqtJv6Ub+W9syrc9d+NueitCRyh0vLC
	 9VqJm1EsLyZgRkfuQj9bOQWJSmFFlGqS00jTXKgc38Hk/dPDnjCOdFShE3UjjbfVM6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VCywt+hL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54F8606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VCywt+hL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796671446; x=1828207446;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=oLks0JU0CBjl/upMgyjgTsVMUoWZbCocYUQ3AZgBcBU=;
  b=VCywt+hLVDZLp1vSRnjeH+DxDVQxj9iPC+H3oRvBHEJFKd4SRvsR/3G5
   y6h3a62rZdI1MBnKVI+qxHJAzHXSPym3O6qw4vuGhyI6veeSadEjtDY82
   ENqUcdtv2MmS8BgtSJjdJmi0gawSKB3ZOfjIzLFDmny+juI2zLwH9n7El
   QZJwjnAWrCh1CUwoRyfldjjSDTt4TpYOdW8L2DU8UmNdswV9YjBB99ZtN
   DQYmxR5GjzDwNxaNIklGlBKaNx8zQ5a8Rw0OHRQItOT31iEEaQEZr+PXw
   vBVW18vFKD6KJM460E6ejf4Yryo4JzcW/rgO3J6oF2tZhQQBYQ6njV7S3
   A==;
X-CSE-ConnectionGUID: XhmKQU2nT32hYSrE65rbTA==
X-CSE-MsgGUID: 9+dBhl6gRlS8Xv+NowFb3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="205052"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="205052"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:05 -0800
X-CSE-ConnectionGUID: DPKrCQgFRDanPHypsxIQ5A==
X-CSE-MsgGUID: Xv2VBDtoS/Okgy2YLc81RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16425392"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 11:24:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:04 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:04 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xm0ft7bGS/OyDd1WWI5wI7O2s8HzXmI7kSzkMoFs4ZAKoRxqEpavw4nsAwQRgU3gasnjLPUZlNhcjMtFMkvHt/WuGTzALekj707B/HTbGCWk8mOl27K5v5I9zPLWQ6XJRuKLOnnOAh5QiJ4JQhjBcERbHSBKHanw84Xi8VN88qJTGXVB7KZ+dgyde12XqT/0pOPmo7OdEZygTyVF5dROQj3+ibEkJ3dLycNt/0cAmlbT7NXQpFJH3SAkn1Z0w32rkAbsBN804bEZhaEraUhXkV/kjBVUb3vBsGCwqesTH9JB2QQoq0BBg7EY2xPa3m4pNd8Lf50HlU7+cHttM0OAlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oLks0JU0CBjl/upMgyjgTsVMUoWZbCocYUQ3AZgBcBU=;
 b=sxCthDjm6ze2KTmBQwhG12ALOhcFDYIgtOZ9WLn2p18gsxfJ285kkKNQuGHDaF9eKpRsU4t8yzHgFqnn8NEYhkm/2KDXQWyP1wH+KTZ6x0wpobe0sw0HjBYCJtA/+hcsIOewXSR5qCmEhwtDMPCYV9VsRYbiIFDYrvu8CfWKq0Cx8cT/B/hxpYAhHA1Cb2PiXTCqMeL5beaGmLPC7dGfg++BAKRjZuV9buaCmZJYepebLwqkjpKeinqxYCY7QZuS+KIoiTTb2XPQND+p15qNT4FfPiuVZ3KVr8TNsFp7Yf5+D/kes0UG2Mx+qP15RJJoV3cmB0s95425fGR7lh0fyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DM4PR11MB7373.namprd11.prod.outlook.com
 (2603:10b6:8:103::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:23:59 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:23:59 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Zhao, Yan Y" <yan.y.zhao@intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "seanjc@google.com" <seanjc@google.com>,
	"hpa@zytor.com" <hpa@zytor.com>, "ackerleytng@google.com"
	<ackerleytng@google.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "tglx@kernel.org" <tglx@kernel.org>,
	"nik.borisov@suse.com" <nik.borisov@suse.com>, "Annapurve, Vishal"
	<vannapurve@google.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdAAYOAgAjnoICAAhDLAIACKdkAgAAg0gCABBKOgIAAr1oA
Date: Mon, 7 Dec 2026 19:23:59 +0000
Message-ID: <2a50141dfe096ba4b664c583ca3e9285f6711ffa.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <awfqJfLIZkxprFiY@yzhao56-desk>
	 <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
	 <axEeBMXp+0XsGCDr@yzhao56-desk>
	 <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
	 <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
	 <axZ0tfDRAEFOlhyD@yzhao56-desk>
In-Reply-To: <axZ0tfDRAEFOlhyD@yzhao56-desk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DM4PR11MB7373:EE_
x-ms-office365-filtering-correlation-id: a9840a17-299a-4e74-5f4e-08df5497a4f3
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|23010399003|7416014|366016|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022115727099003|261021123027099003|261022105027099003|261021121427099003|261102123227099003|4143699003|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info: g4KL3xD9oB/nmG+TEpouDnveHL3FTnUHbdgkDbLUbooPlkFUt/vFmJDfokN+dEHMk0zcOtRJCwu4mI8OZxaQlXn93O+QmfXfJcDrEBHLkfKWYnxRWbwERvVfhqDfJrfsylxSil0DjNHrkS2Cmk6ApNeYC7Z83vCdtrv6CiiM+rAWCOYjfS/gdDcS4otj6IeN2QNJvgHXtBiNp5kB8Bg0Y9PlN3e+xjXaT1Cih0Bx2qRfKjYp3y+Uwmm7V2VqsXIR2jrCojUbjIsfeCwO1L79LmLaXJ32rb3OQbCJUpTWtK5KajXmzNhjdDjo0E+MEpXE0Tz1qgHwMlWEnO2j9NnL0ZmfAbap7bfB//RrKOKW7Val2eF343k8jP6LWRILPaZ7ry9drYLS9Rc2NIFqCM09QNlvmf76rmqspoiEPjKjcH+YPOuC/zLl3j3GOUe7u0w1QScVXkT39KjBezT61wsYe/GjccFWDTm9SxuZorvhKi02E2hvY/7nG/Ox9d6l0QnyZsnAQ71muayHrD995a2YQtRprlMlj2Ou3E/f1NZJ8WNeNZKA0yf7sUqeNuuBK+VJkURRy7Z2EPLDs2r6hN0+nBr/Q6ce6UYSIJawkTs7WtF6gT8ajDTosuEiMz9+8Cj+3FXqnMLur4ZFMnvzFKruF+RbMqLUnihsvV1545RtYeNFu5JHtOUkf0eZDyUGCDU80bQ5V8Iwj7ctvUtt/ipZWGGTBQDilz7AsIcipGyjUhw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022115727099003)(261021123027099003)(261022105027099003)(261021121427099003)(261102123227099003)(4143699003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VHVsWUtCZDh1SkEyNi9Jd2J5YytVWW9KaGV2Z2dwb1QrcGU5Y0JKVlVzTzZn?=
 =?utf-8?B?STVqM1lDQkNlOU5UL0xqN2Q5K1pFdG93SFdSdWkvdm9Hd2FnQ0xyZzBzUHF2?=
 =?utf-8?B?b3BDb2Zjd1BEOWJkVVltZ2NBMlhoVmVGMWlIMnlMZEtqbUhmWmVPUGNva1VM?=
 =?utf-8?B?MHRtb0IydjY4dHJ5bTJ5cnZGUTJDRWJYaE9qU3ZCNVBBN1ZjZHlhMExSU3dK?=
 =?utf-8?B?MUc3YTROczVLeExNbDRScnNKUnFZcWpWU3RpZnlSY20yZWdFMjhjaHllbXJD?=
 =?utf-8?B?RkdNZkQ5allOb0xQYVlUM1k2d1cxV3VwVVRuV0xFQ25UYThMN3JHbWxFengx?=
 =?utf-8?B?TzhjOVUybUJiekNyeWtGUE4wOElDVlFFTURtc0Vqd0Uvck9HRSs0TDVqOFhZ?=
 =?utf-8?B?NUljT2EveXliYk5nMUVqUTA3ZTZrV0JKWnRGZmdQWm1VU1ppcGpiaFM4cDhm?=
 =?utf-8?B?ZWhkRS9uN1NYRmh1NkQyVTVGR3Z0U3lYU2xFTDF4USsvclN2YlVRSjZWZTdZ?=
 =?utf-8?B?MjZnZVE1QmtPZmczNlJveGdGTGd6WU02TWM5R09rZFRCUGV4NTJJVnVPcTU1?=
 =?utf-8?B?MDF6VzVBUE9KSTRRK2o4ODZJTTBRekd0VlcvRW5TQWVDM0xRTUtOZjEySEhw?=
 =?utf-8?B?Y2c4U2dBMW8xVmMxa2pQRk9XOHFCcjVQSVlyY1pncE5xYjdTeWJVekIrbjds?=
 =?utf-8?B?cDlqTHRsaXlscnZWZXFTdnBmT2hQU21NSkJodlJ2ZTF1dXJQdG5tN2xIMjBT?=
 =?utf-8?B?SVV3cmJLMlBWTWZMemZSTjM2Z3dFbms5QWVaaUVtaHlFMHhkOUQvMnJrS1kw?=
 =?utf-8?B?SmQ4cnlpUEF5QmpxcVJYMGFZR0JJZTFkR0FNelkvQlNyKzRJazU0SWJNRmlZ?=
 =?utf-8?B?YXhjUWFJMGFhTVJMWWpUZEw2WVVsd0EyRFhEYUMrV09vM3c1eTQ2bmx2MGpV?=
 =?utf-8?B?QkVGU0dpL3JZVmMxOE0zNk9SV093ZFRvVWFpL0M5cXd5c3FFRitmQkxBbkVS?=
 =?utf-8?B?NkpiaVYvc0pLRTlqU25YL0wvcllrYXQ3WjVoREc2OFV5Rm1kaXJKSmdDT1dW?=
 =?utf-8?B?QkV2UXBCYzNsVVZ4Q3V0NDBVRFhRL1VmSm1jblhGOVh1SFVtNjVqeEx2bTV4?=
 =?utf-8?B?aUU4Q1NkN2FzcEkyZ0JCSXpYTExiWE5YMkI1WHdPN2pKRGdTRGJSVCtuOVJs?=
 =?utf-8?B?dS9QSERhZmkzaTB1ODFmUEJ5c1UvQlV3SjdnakdtTXB1UUZXbEVwSlRwWUZ5?=
 =?utf-8?B?clVsS0lXaFdHY25zeEdlKzdhbEpySWhueEdEL0dLeVFKbC9VTkhjMTlKY2VS?=
 =?utf-8?B?cG9iaVdjVFRzV0czQkVJR1ZsWk5LUE5TYUFIcU1xTVBOYnZyOGhOK0J4SjlM?=
 =?utf-8?B?OStYT3dqeHhleSt4aGVKdGpFUnRKVEdRN3BqMmdxNEQ0THNtcWVQUDJuUUFI?=
 =?utf-8?B?bWNpakFmaEl2WUdBVHE4cFk0WUtKRzl2dlBIQlB1TUNPbll4SEIvWm1YTVZx?=
 =?utf-8?B?bWtkZWhYckZCQTVOMkpwWUdyQUVPYVJ4a0RJUVNiTVBMZmYveFNiYUcvUi83?=
 =?utf-8?B?S2FpMGRIUU05QzBOMEN3ekxZSE1pVEVVYlF0RTB3U0orSHJRTVNVVmFHZ2x5?=
 =?utf-8?B?K05BSGk0RXJYOVRUU3RyM2pzR2NjOFN3MmdiMU1uZWd1UllxeEJHdlBJZDQ0?=
 =?utf-8?B?UlUraXRmZTM1REpjVUthQkdMZ3NJK1Z0T1BXa3h0UlpXRTVlNE80V2duK1lT?=
 =?utf-8?B?Wnk5Z2dvR0VjSjF6RjRaU2JtMWQ0VE9RMzJNMElSV2crMFZhSTI2L3dmZExY?=
 =?utf-8?B?aVJUQlNEa2lQRlFRK29pRjcvL0FqbUwzeFA0TEpmbEpJZFU1emFFVUFsTWp0?=
 =?utf-8?B?NVY1T0RMaS9XNWhvNnY2TEg5SktacWwyMWRlVXhVNHE1Nk5PT2M5RlJwb1pG?=
 =?utf-8?B?N3Naby9aZktqTFVXRzNxdWsvTkdjaDNpeGp1dnltS2c5bmJWMGdUK09hUW95?=
 =?utf-8?B?bjdGOFA5RkUyNFJ6OGVBeUJzTjZQM1laRWpuUmtaUG1BWXJNU0Z1Tlc2TjYz?=
 =?utf-8?B?Rm84eE9UemxMNU41RXdLK3oxM255ekdObkU5OGNCV3pPZ2VEUytOMXpqNlpZ?=
 =?utf-8?B?UzByZ0x0Rzk2K3REcjNvQkU0Rzk5bytzZzRjZFZjVTZydE5OTkx0a0p1MlJi?=
 =?utf-8?B?YWQ0SGFtVExwcnpCUHA3VC8rVElUUm9OR0gxZFRyblVkc2NuaUg0VDMxOVp3?=
 =?utf-8?B?aUNtU1FBSnZZdk5JcldLWkNjZmQ1U2p2UXZOUjltN2N2bGVOMWxJU1gxQTdS?=
 =?utf-8?B?eGVvSHF6MEMvdUo2czlrYlNoQTl5WlM4Wnk2MXpYMHV1eEdzS2FhNzk2R3ho?=
 =?utf-8?Q?/9uQ3FRzgT6NRmso=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <233A95DFB1E1864D82C3FAD4308383FF@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: ondxbWzSPhXryCISh7dOWa3uczmdbC8aN6vRO3UOytL68ABSzWA07616ycAXHY/0xVTP1VBZpsuZySUYMcie2sm2zNtcOch/SSl6df3ccuH4WTfABNHZNppt1l6tjBdn7Iw4+hKNiWTESQcBfdBHxAH+yOtDkkqovPiYS9WqETazuHsKauJLpkv4/+FyH9OmEsyNSkH78bl3k4/dvkQFfk16ltEFRWlGAGtkBCRPaxJ4NK4tpiA8Rfof6cuT7eB7rjsoiec5T2QlYIrF8Wr3pKr6m6emu1/kUtHgIfNTU2wfaU42EbAg3dlGp8cVq4VMQcLzZFH8+wuqmMkn9SeIEQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9840a17-299a-4e74-5f4e-08df5497a4f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 19:23:59.4063
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QRjWvrnKtE6h/I3xnqejsIF3kIeTF6ZdwlMuDW084wX8Si4RW9H8A9u1e0eccOcfS12xbHJ0WsKNWiMahaKV7a08f6KH908DhOgoZYL7X6U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7373
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDE2OjU2ICswODAwLCBZYW4gWmhhbyB3cm90ZToNCj4gQ3Vy
cmVudGx5LCB3ZSBoYXZlIDMgb3B0aW9ucyBmb3IgdGhlIGluaXRpYWwgcGF0Y2hzZXQ6DQo+IDEu
IERQQU1ULW9mZiBvbmx5DQo+IDIuIERQQU1ULW9uIG9ubHkNCj4gMy4gRFBBTVQtb2ZmICgxc3Qg
aGFsZikgKyBEUEFNVC1vbiAoMm5kIGhhbGYpDQo+IA0KPiBUaGUgZGlmZnN0YXRzIGZvciB0aGUg
MyBvcHRpb25zIGFyZToNCj4gwqDCoCAjb3B0aW9uwqDCoMKgIHzCoMKgIGFyY2gveDg2wqDCoMKg
IHzCoMKgwqDCoMKgwqAgS1ZNwqDCoMKgwqDCoMKgIHzCoMKgwqDCoCBnbWVtDQo+IC0tLS0tLS0t
LS0tLS0tfC0tLS0tLS0tLS0tLS0tLXwtLS0tLS0tLS0tLS0tLS0tLXwtLS0tLS0tLS0tLS0tLQ0K
PiAxLiBvZmYtb25secKgwqAgfCA0MyAoKynCoMKgwqDCoMKgwqDCoCB8IDM2NSAoKyksIDMyICgt
KSB8IDExMiAoKyksIDE3KC0pDQo+IDIuIG9uLW9ubHnCoMKgwqAgfCA3OCAoKyksIDQgKC0pIHwg
NDM0ICgrKSwgNDIgKC0pIHwgMTEyICgrKSwgMTcoLSkNCj4gMy4gb2ZmK29uwqDCoMKgwqAgfCA4
MCAoKyksIDQgKC0pIHwgNDI5ICgrKSwgNDIgKC0pIHwgMTEyICgrKSwgMTcoLSkNCj4gDQoNClNv
IGdvaW5nIHdpdGggdGhlIHN1Z2dlc3Rpb24gdG8gZG8gaXQgaW4gcGllY2VzLCBpcyBpcyA2OSBs
ZXNzIExPQyBpbiBLVk0/DQoNCkkgdGhpbmsgd2UgY291bGQgZXhwZWN0IHRvIGJlIGFibGUgdG8g
c3dpdGNoIGh1Z2UgcGFnZXMgdG8gRFBBTVQgb24tb25seSBhdCBzb21lDQpwb2ludC4gSW4gdGhl
IGVuZCwgaHVnZSBwYWdlcyBhbmQgRFBBTVQgYXJlIGJvdGggb3B0aW1pemF0aW9ucy4gV2UgYXJl
IG5vdA0KbGlrZWx5IGdvaW5nIHRvIGJyZWFrIHVzZXJzcGFjZS4gVGhlbiBJIGFtIG5vdCBzdXJl
IHdoYXQgdGhlIHBvaW50IG9mIG9mZitvbg0KYnJlYWtkb3duIGlzLiBVbmxlc3MgaXQgaXMgc2F5
aW5nIHRoYXQgdGhlIGV4dHJhIGNodXJuIG9mIGRvaW5nIGl0IGluIHBpZWNlcyBpcw0KNSBMT0M/
IEJ1dCB0aGF0IHNlZW1zIGxpa2Ugc3Ryb25nIHN1cHBvcnQgZm9yIHRoZSBwaGFzZWQgYXBwcm9h
Y2guDQoNCj4gTGVnZW5kOiAoKykgc3RhbmRzIGluc2VydGlvbiwgKC0pIHN0YW5kcyBmb3IgZGVs
ZXRpb24uDQo+IA0KPiBPcHRpb24gMSAiRFBBTVQtb2ZmIG9ubHkiIGhhcyB0aGUgbGVhc3QgY29k
ZSBhbmQgc2F2ZXMgMSBwYXRjaCB1bmRlciBhcmNoL3g4Ng0KPiBjb21wYXJlZCB0byBvcHRpb24g
Mi4gRm9yIHRoZSB0aXAgc2lkZSwgb3B0aW9uIDEgaXMgYSBjbGVhciB3aW5uZXIuDQo+IEhvd2V2
ZXIsIGl0IG1heSBpbnRyb2R1Y2Ugc2xpZ2h0IGF3a3dhcmRuZXNzIGluIEtWTToNCj4gLSBJdCBz
dGlsbCByZXF1aXJlcyBEUEFNVC1yZWxhdGVkIGNvZGUgdG8gcHJldmVudCB0aGUgbWFwcGluZy91
bm1hcHBpbmcgY29kZQ0KPiDCoCBmcm9tIGludm9raW5nIHRkeF9wYW10X2dldC9wdXQoKSAoaW5z
dGVhZCBvZiByZWx5aW5nIG9uIHRkeF9wYW10X2dldC9wdXQoKSB0bw0KPiDCoCBiYWlsIG91dCBp
bnRlcm5hbGx5IHNpbmNlIERQQU1UIGlzIGRpc2FibGVkKS4NCg0KV2Ugd2VyZSBhbHJlYWR5IHBs
YW5uaW5nIHNvbWUgY29uZGl0aW9uYWxzIGZvciBLVk0gdG8gYXZvaWQgY2FsbGluZyBnZXQvcHV0
IG9uDQpodWdlIHBhZ2VzLCBzaW5jZSB0aGUgdGlwIEFQSSBzZW1hbnRpY3MgZGlkbid0IG1ha2Ug
c2Vuc2Ugb3RoZXJ3aXNlLg0KDQpCdXQgSSdtIGhhdmluZyB0cm91YmxlIGltYWdpbmluZyB3aGF0
IHdvdWxkIGJlIHNvIG5hc3R5IGFib3V0IHRoZSBhYm92ZS4NCg0KPiAtIFRoZXJlIHdvdWxkIGJl
IG5vIC50b3B1cF9leHRlcm5hbF9jYWNoZSgpIGZvciBzcGxpdHRpbmcsIHdoaWxlIHRoZSBvbmUg
Zm9yDQo+IMKgIG1hcHBpbmcvdW5tYXBwaW5nIGhhcyBhbHJlYWR5IGJlZW4gdXBzdHJlYW1lZCwg
Y2F1c2luZyBhc3ltbWV0cnkuDQoNCldlIGRvbid0IG5lZWQgdG8gdG9wIHVwIGZyb20gc3BsaXR0
aW5nIGZvciB0aGUgUy1FUFQgcGFnZT8gQnV0IGFueXdheSB3ZSBuZWVkDQp0aGUgTU1VIGNvZGUg
dG8gbWFrZSBzZW5zZSB3aXRob3V0IGtub3dsZWRnZSBvZiBURFggZGV0YWlscy4gU28gd2hldGhl
ciBURFgNCm5lZWRzIGl0IGlzIGJlc2lkZXMgdGhlIHBvaW50LiBBcyBpbiwgaXQgZG9lc24ndCBt
ZWFuIFREWCBuZWVkcyB0byBkbyBhbnl0aGluZw0KZm9yIHRoZSBvcCBjYWxsLiBUaGUgY2FsbCBj
YW4gYmUgdGhlcmUgdG8gbWFrZSBzZW5zZSBpZiB3ZSB0aGluayBpdCBpcyBuZWVkZWQNCmZyb20g
dGhlIE1NVSBzaWRlLiBBbmQgaWYgaXQgZG9lc24ndCBtYWtlIHNlbnNlIGZyb20gdGhlIE1NVSBw
ZXJzcGVjdGl2ZSwgdGhlbg0Kd2UgZG9uJ3QgaGF2ZSBpdC4NCg0KSSB0aGluayBEYXZlIGFuZCBJ
IGFyZSBwcmV0dHkgaW4gZmF2b3Igb2YgZ2l2aW5nIHRoaXMgcGF0aCBhbiBob25lc3QgdHJ5LiBB
bmQNClNlYW4gZG9lc24ndCBvYmplY3QuIFNvIEkgd291bGQgaGF2ZSBleHBlY3RlZCBhIHN0cm9u
Z2VyIHBvaW50IHRvIHRyeSB0bw0KcmVkaXJlY3QgdGhlIG1vbWVudHVtIGF0IHRoaXMgcG9pbnQu
IEdpdmVuIHRoYXQsIGF0IHRoaXMgcG9pbnQgSSB0aGluayB5b3UgbmVlZA0KdG8gcHJvdmUgaXQg
d2l0aCBjb2RlLCBpbiB0aGUgd2F5IHRoYXQgRGF2ZSBzdWdnZXN0ZWQuDQoNCj4gDQo+IA0KPiBG
b3Igb3B0aW9uIDMgIkRQQU1ULW9mZiAoMXN0IGhhbGYpICsgRFBBTVQtb24gKDJuZCBoYWxmKSIs
DQo+IC0gVGhlIGltcGxlbWVudGF0aW9uIGluIHRoZSAxc3QgcG9ydGlvbiBpcyB0aGUgc2FtZSBh
cyBpbiBvcHRpb24gMSwgc28gdGhlcmUgaXMNCj4gwqAgb25lIHBhdGNoIGluIEtWTSB0byBwcmV2
ZW50IHRkeF9wYW10X2dldC9wdXQoKSBmcm9tIGJlaW5nIGludm9rZWQgZm9yIGh1Z2UNCj4gwqAg
cGFnZXMuDQo+IC0gVGhlIDJuZCBwb3J0aW9uIHJlcXVpcmVzIHRoZSBmb2xsb3dpbmcgY2hhbmdl
cyB0byBlbmFibGUgRFBBTVQ6DQo+IMKgIDEuIHg4Ni92aXJ0L3RkeDogUmVpbnNlcnQgdW51c2Vk
IHBhZ2VzIGJhY2sgdG8gdGhlIFBBTVQgY2FjaGUNCj4gwqAgMi4gS1ZNOiBURFg6IEhhdmUgdG9w
dXAgY2FsbGVyIHNwZWNpZnkgd2hldGhlciBtaW5fbnJfc3B0cyBpbmNsdWRlcyByb290IFNQVA0K
PiDCoCAzLiBLVk06IHg4Ni9tbXU6IEFsbG9jYXRlIERQQU1UIHBhZ2VzIGZvciB2Q1BVLWluZHVj
ZWQgcGFnZSBzcGxpdA0KPiDCoCA0LiBLVk06IHg4Ni9tbXUsIFREWDogSW50cm9kdWNlIHBlci1W
TSBEUEFNVCBjYWNoZQ0KPiDCoCA1LiB4ODYvdmlydC90ZHgsIEtWTTogVERYOiBIYXZlIERFTU9U
RSBTRUFNQ0FMTCBzdXBwb3J0IERQQU1UDQo+IMKgIDYuIEtWTTogVERYOiBUdXJuIG9uIERQQU1U
IGZvciBodWdlIHBhZ2UNCj4gDQo+IMKgIEFtb25nIHRoZXNlLCBwYXRjaCA1IHJlcXVpcmVzIG1v
ZGlmeWluZyBib3RoIEtWTSBhbmQgYXJjaC94ODYgaW4gYSBzaW5nbGUNCj4gwqAgcGF0Y2ggdG8g
ZW5zdXJlIGNvbXBpbGF0aW9uIHBhc3Nlcywgd2hpY2ggSSB0aG91Z2h0IHdhcyB0aGUgc291cmNl
IG9mIFNlYW4ncw0KPiDCoCBwcmV2aW91cyBjb21wbGFpbnQuDQoNCkEgYmlnIGRpZmZlcmVuY2Ug
aXMgdGhhdCB0aGlzIHdvdWxkIGJlIHVwc3RyZWFtZWQgYXMgYSBzZXBhcmF0ZSBzZXJpZXMuIFRo
ZQ0KcG9pbnQgb2YgcmV2aWV3aW5nIHRoZSBlbmQgb2YgdGhlIHBhdGNoZXMgaXMgdG8gc2VlIHdo
YXQgYSBzZWNvbmQgc2VyaWVzIHdvdWxkDQpsb29rIGxpa2UuwqBQcmV2aW91c2x5IGl0IHdhcyBi
cm9rZW4gb3V0IGluIHRoZSBzYW1lIHNlcmllcyB0byBiZSBtZXJnZWQNCnRvZ2V0aGVyLiBCdXQg
SSB0aGluayB5b3Ugc2hvdWxkIHN0b3AgdHJ5aW5nIHRvIHJlYWQgdG9vIHNwZWNpZmljYWxseSBp
bnRvIHdoYXQNClNlYW4gd291bGQgd2FudCBiYXNlZCBvbiB0aGF0IHByZXZpb3VzIGNvbW1lbnQg
YXQgdGhpcyBwb2ludC4NCg0KPiDCoCBJZiB3ZSBnbyB3aXRoIG9wdGlvbiAyIGRpcmVjdGx5LCBw
YXRjaGVzIDQtNiB3b3VsZCBiZSBtZXJnZWQgd2l0aCB0aGUNCj4gwqAgY29ycmVzcG9uZGluZyBw
YXRjaGVzIGluIHRoZSAxc3QgcG9ydGlvbi4NCj4gwqAgSSBhbSBhbHNvIG5vdCBzdXJlIHdoZXRo
ZXIgdGhlIHByZXZlbnRpb24gb2YgdGR4X3BhbXRfZ2V0L3B1dCgpIGluIHRoZSAxc3QNCj4gwqAg
cG9ydGlvbiBhbmQgdGhlIGFkZGl0aW9uIG9mIERQQU1UIHN1cHBvcnQgaW4gdGhlIDJuZCBwb3J0
aW9uIHdvdWxkIG5lZ2F0aXZlbHkNCj4gwqAgaW1wYWN0IHJldmlld2FiaWxpdHkuIEF0IGxlYXN0
LCB3ZSBuZWVkIHRvIGJlIHZlcnkgY2FyZWZ1bCB3aGVuIHdyaXRpbmcgdGhlDQo+IMKgIHBhdGNo
IGNvbW1pdCBsb2dzIHRvIGF2b2lkIGJyaW5naW5nIGNvbmZ1c2lvbiB0byByZXZpZXdlcnMuDQoN
Cg0K
