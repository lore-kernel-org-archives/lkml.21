Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221661;
	b=pHSSGKrCaP9NxGF2aDIPFxJSuRTRKPOO7y2L6P7/JfmGnFwDDYGvelICP+A7vSP/47zY
	 z1iXSozfrdRkP9CUbiku28pvrFQXQCXZbWUKDQwx7Au5pRbFz0E7FoehuGHuiWz81h9UZ
	 vTf7GQrPe3vq3Zkeb8Xv/0Vfym2WIlQ1tTqPMW8uebY6P6yG+kzKTcL40gRKky1ModR1v
	 Vj6I4GA0MnMiFDjokF86HvtLD9CcX1HUXz6okefkBF8WgVxWl3iz/mnoluJVXoa/M0Yd7
	 cIoJa4TFqiOllKaqN1+GOIrTiqf6PF5IXY3c45jTVyFc3uTt+dV808QpqD1oOuBqBYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221661;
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
	bh=xHfK7CqHOl2cRJ38a2itCzsQUuKRgEHu++a2JnZkIGg=;
	b=vDfnsJ5lWfcizRKLOe2zeJyf3/hIdVGoyLLROuw/4mBiI1PRTljw9s9ztJdJEnZFCytO
	 bVPPpc6G9jsSmApxYIMLCImpLQjijUKUTl6Cwxsyyxo8g0P9xVkGPNTkyb4CHh9kIuMwX
	 ogF5oJohXVW1XEc7XvN8l3yhV0JG9Mr/4i/weSFP391BqViKUpFUMeUX8/O4ragRAxd2i
	 MudoY6oerftZTIK4J3EbVpf4QuBO1un2lk7uTwMHfnW6396ugzMTJ/cW2wB9t/qP8JRSt
	 k0TUi/AzUGNx3rgO409CSd3ZtkaEmhV6G3QLRZ2askuUmmER96ZbW4uIPuVZauw5IdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXm5Uudt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F39B606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:27:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F39B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lXm5Uudt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796221661; x=1827757661;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=xHfK7CqHOl2cRJ38a2itCzsQUuKRgEHu++a2JnZkIGg=;
  b=lXm5UudtHGPpITmgaFGlDsfIX/fJkF1BuIbTIgOKaCXvFjBi9b74Zv50
   ZLCj/JFi/to9Y0S3U6QqNbgAVZ2yAo3R5ooEDkxbCohYUQ1I/82H8u5OO
   /Uu54KtsdU90sZx6pUANEACQ2zITCgy0uvF1xCu8WDyaubWK4x5ME9xdm
   x+dPsZY4PDnmaYP5rVy2MWQLLpR9lvCbE93TGGKhYhZ/ZVi8R27ZWE1mo
   TdudTD+c4uN5U83jOcv1EwQjcNWtgxXc4XFixa5QmDWLstAhzEEgE6NGX
   Fy/LoQnacZ+FLbS9rNDkvW6PeT9ykWUehSvvocY0u+3rxL4U/UdXctoZd
   w==;
X-CSE-ConnectionGUID: x2DgbC7hTDCp3fW5vINDLA==
X-CSE-MsgGUID: n7eoQN2kTdmyX5e5NRhqbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5188971"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5188971"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:27:40 -0800
X-CSE-ConnectionGUID: 4K2O1nL7QyC35uDhyL6Eag==
X-CSE-MsgGUID: 7ODv2lIuQ5y2ADrSkseIMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13757722"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 06:27:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:27:38 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 06:27:38 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.13) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:27:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h5ghJYrCQzeY80L4c+3Vem3MJA0522h0yysfKTJ95UY1WXgUkj1H+vxf2lSxnwDeM9gS4yP+upizDJod9kI+SU0xNcv8mg2lUoeniTdlFfrommWjRg4Dl1ilcP4h0oPEqqkx1fGyWNi+oAxhKEEdFRFxaRWmYymCB4u7xhNLHrzfUPYRnVGQzSr69MQhA7pAc/AqDnAdIYu+d+4eLTEP5Il53s/PrLfLllT4VBfLJynb/WXYpQVOhOTheGPAFaqKlKwKkrVGwb12PJamc1YE1T/5PfN4SAnkkqAo2fg4SNakzLwxAkTSCKTZGkmJrhKCPEBBSLgbJd+MbXRmR3aQeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xHfK7CqHOl2cRJ38a2itCzsQUuKRgEHu++a2JnZkIGg=;
 b=KolsS7OdbEQiUhEQR3c5pfx2+lwIdBjowPYpMlX39lf96iuXHt4MBq6FhrAKCUilP9d2AXEMNm7j+iXUrgykHrjcWW8wjUA8dq/khcqzofJbmL2lhG998iud6mgSUzoxzDvm05V+8K70tY9NH/ZnYahCxxWjyL9DkAfJPCyVv0CYiatrcDpLGsQiJAi0vorcjb3RV2JaizPQSfmCyQy//3LMJ4s5RI4hRLVwYD7WoETLOYdHP5KS1xF9Y9bOyieZqjlpYiftJlAepimD0Pm/Krqm9ObC+RHShIMIYb45kslQLs0lSCp7JkdcopG3o8HWOV4LakS1ICSIVy7D3bFeAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by MN2PR11MB4517.namprd11.prod.outlook.com
 (2603:10b6:208:24e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 14:27:35 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 14:27:35 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Zhao, Yan Y" <yan.y.zhao@intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"ackerleytng@google.com" <ackerleytng@google.com>, "kas@kernel.org"
	<kas@kernel.org>, "hpa@zytor.com" <hpa@zytor.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Annapurve, Vishal"
	<vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>,
	"seanjc@google.com" <seanjc@google.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdAAYOAgAj5DACAAAKogIAA2tiA
Date: Wed, 2 Dec 2026 14:27:35 +0000
Message-ID: <bd89d182dafe73ca60f6b2532b44c133543dbc8a.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <awfqJfLIZkxprFiY@yzhao56-desk>
	 <4b613304a9bf823c4045adfc9da7b3bcd1fee474.camel@intel.com>
	 <aw9zR0QE2Kalg083@yzhao56-desk>
In-Reply-To: <aw9zR0QE2Kalg083@yzhao56-desk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|MN2PR11MB4517:EE_
x-ms-office365-filtering-correlation-id: adebfb58-428a-4882-43cd-08df508068dc
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|38070700021|10067099003|56012099006|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: x4ozi8kr3ai62+2lx171bu/L3D4UGMnWXDKo81cmHQFdxSO6NsUHV/p4AiBxXValOyrQo9LCu96D2hWfWM6jjua1t7lBJyT8Lq45dh5Ig7st4MtAXEdS5Rh13tR6tF3+KmvfzS2ZAbi5D0v/iLMu3hNop6ZvARtw6P6jDEt1x3OLGEOt3w1SQksbtTF1gW1d67eAVKmol5SVFkNczLJNHvjiqiHdYIZr+ry2y0Cvme47kNiqtAN4buVYEiO12gY2nIKZ4JqninFdiHI1L3DoeyttnaHEt6Yg+J8gjA+IqEvyzRSmVxkFB6H1jSCSrHb0KVmiq/0p85pMBnzed2hgO4jbAtbcLlM86s69dBu5TaEVPRlDfH4VEDHOAs7so7n5vooj2z9c7SvX4wrw9F02C2yKoc1f1eGRXGmCqsGj+V1aXSBGZyy0fftQKuXM2LZRg+g9Ijq1CWgF3yjyZN1ycD/3vvr7OAyNVnpqrse2lkxgjXrSoMZBQIkvTT5isVgg26bu51tkl8Jxll0lEor9Q8XNZyTYWHvEaz/ePaswS8ivZMQRl8SpBRE6lPsB44rQGPU2GqbFEb73Nh9KWOrlmyfAGa7EiPNKXJTgpdwAkRsbiBIgXRSXBLvuvIJ9Lyyk1qGcVKRFHnBvD8l9c1YjO7RSFRNANnK+RRmJSZe5CWCjiJNx10IIhdkLwc5FNkTSL2S3EEdORXB6rVihG5CpfsGofGPnUMNRoMedfmToLjI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(38070700021)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N1Q4V2RReGJ5L0hmbDFHWmZrdFRXZzNlaVdNYnpXMmV3SVFqWlhFMmkza0pK?=
 =?utf-8?B?eW9iSUpLdmdWUXB2QzhrZ0ZVSVVLMFU0aDlydmNTSUF4ejZhLzkrN3pNUHUr?=
 =?utf-8?B?LytGcUJPV0gyaU9tYmhBQkhVdkFhbytRamRVaXlTYTh1cVkwM1RtYzh6NXRX?=
 =?utf-8?B?a3YveEMycVpzQUx0Y3kyTDRMZkJxaEZ4d0dES29rckpuL3NnUzZVN1Fab043?=
 =?utf-8?B?WEc4TG1OcmFQQnFnT2NmeVgwcDZMVFBSbndxWU96aUFpbHF3Sm5SS2tLWU9K?=
 =?utf-8?B?UFgzZkNwT296TWVWN2Z3TXVtY3doWXV3c01icEM1R053TEhoQ3FkWnNXNlJP?=
 =?utf-8?B?R2ZPTHNJMlc1Z3lhUkRHTGVEeVFRYzFRZ1VQbzZwOXBEQVBhRGwwZzdmMG9Y?=
 =?utf-8?B?ZWwyNjV6UU5adGhRUnRNZDhjYXJRaGdhbWZnVmduVHpRNWQ4TlNoUXFZaTdk?=
 =?utf-8?B?L1ZRU1Y0QUVvQmI2ZEw2d05TUkxtdmZCRjhZQTcvTGhyQUNra3hTUG05dkc4?=
 =?utf-8?B?NnV3N0ZxZ2hHbXV5UEdUaXNUcUZZMmY4NUZ6dlcxVjZHeEhmQ29CeTBUYjE5?=
 =?utf-8?B?UVhJMW5FU0lTeUtpTXZOVS9ETnk1NGtsZ0xOSjI1dlkreWF3THN5bFdIQ0N5?=
 =?utf-8?B?bkRCQ1RmQWtTNUFyY0I2blRaTTQ1YWIyZmRnWmdpSk1PbWdZVnV3eDJGVlRG?=
 =?utf-8?B?NitRTFpHTmk4UzcvQXp3NGVTMXMyckphc1ZCUHRIYTQzQnZRODg5UEY3dnhI?=
 =?utf-8?B?bVczeGRuTFRSeVk0cEp0UXpxRC9kQzRLZ0tHMlZXaEpqYmNwVjhocXplM2Fs?=
 =?utf-8?B?QnBHdmR5Uy9kbmFjN09NaGJmd1FKanFpdWd2enBINGtCc1ExNmcyWk1VM3cx?=
 =?utf-8?B?dm5HUm5lRXg4dXVoditXdGpHRlpQeFVPRDFDTEhac3hyZ0xvUEowVDdYUVJm?=
 =?utf-8?B?RVl1Ky9pb0RXaCttU2RmV1hPbEM3ak96QkxmZFNHbHpKNjRaQk0wUUowL3dz?=
 =?utf-8?B?UzhLNmJzeEJYUUNtOHRVVXhKYU9tUUpmUGgrUjFpNjBpTWZKcTdDNENUZW5w?=
 =?utf-8?B?clQ1N0tSTm9PbFZxbHZzTWE0R2d6S1ViVE9EQUNram9aUVVMMGQwdjBBZVh1?=
 =?utf-8?B?cmg2UDR0aCtsT1FieHVPdE1mL05rV1RpVSswcGI5N1dUQTFFN1JRUkh1bEVz?=
 =?utf-8?B?Y2dwbEN3azVMQWVaVlUvdzhjcjc3RDIrdHNIeHN1aW5kYmpmbXFKcHBTcGFx?=
 =?utf-8?B?ZmZNb2dJVmdVcWQ2c3RocjNRejlyWm9PTkdzZmRYZUozQlYwK0hidlNwTVpQ?=
 =?utf-8?B?Wlc3S1REcGhiK2I4YUlyVUV1NElFVjJpYjN0TjZTV0ZFWWNRQ1hBenJJdnMy?=
 =?utf-8?B?cERvdkFwK3p4K2RmaldpN2c2Zlg4ZW5wU205ellVWnVLcTA4WjU5NzJIcElr?=
 =?utf-8?B?MlRsUE1zWm9DOU1ZSkdzM0JTL0ZGLzhkWk1tb3ByY3FYK0phUHVlUE1jNHIz?=
 =?utf-8?B?ME83VmJUb1NPQTZHVmNtQklFdE9LaEsrdExQTGROT0dDdSt6MXgvam9LRjh4?=
 =?utf-8?B?UG5HclpvanBRQkRvNGFSR1RORTZwWDdDWVBMeks4UFJWNEFad01xYWhldS9h?=
 =?utf-8?B?dEthZkRwdStDczBINFBKZlAwbTB2eDR4ektOOEtNR2p4eE1NZHk1TURPSWRI?=
 =?utf-8?B?dHlEWmZJSGpndlYyZlNCMTgzb3JZNlVhYWxPUjU3NTJDd2ZFQWRoRHdGSXJB?=
 =?utf-8?B?V0IzR2dWaXUxTnBQa2pKb1RUQXVHb3QwMndyUjFiTDdIeVYwQU1UVDBFRFkv?=
 =?utf-8?B?Sno4MHpMT1RhL0pYUXlzWUpGckk0Ky9zRmYzQktpMi84QnY3U3M0c0ltSTJY?=
 =?utf-8?B?enlLaUFOcVNoaHJhN243bWhYNS9vVjlUOHJ3MU5kdkVCWUdPS2pVWkxXVTM1?=
 =?utf-8?B?M0xSMHhwMnJncjdhZ3dGMDQ3QmQ5QzZvOE5XNnIvZXNPN1kvaTFNSzFvZXk2?=
 =?utf-8?B?MHEzdnoxU3hlTFZ2TWxYN2ZORWM3RGFtQW1rUnBWY2lBbDl3enc0eFdFRjNP?=
 =?utf-8?B?azEvc1p3REd4bjZmS3NwL3FqMkp2NzhUK3FIcStNSDl6OXltYXhVbXM3bU4r?=
 =?utf-8?B?WUgwQ0hYczFuNkdBVnRzUVdCR0w2cU9iU0VyWjRkUGsxSlVXWGxuNUc1dXls?=
 =?utf-8?B?YkhrcU4vRGYyci9HMkRUcEo4bHhPT3FLQXZabHNQVEtZS0VGN3BTYlRWMkJC?=
 =?utf-8?B?Sm5jUGhnYzdLa2dZRkFTV3N3QjEyTFdqa1QvRnFwYlJ4UGZSb2ZNdU1Edysr?=
 =?utf-8?B?VGJQdmNlSTNKSXhMQU9zOWNIYWl0akt4Z3cydm51SFRZMzVuRUZ0SmUybTlU?=
 =?utf-8?Q?mr4POrv/vVBElhMA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <D8E05E91440D184D81AFF5D7D03BE80C@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: KOLjuvZSuK54UH1EYPvlllLTNSxMVhhDV9dAys9dej294ZOYU6Xq/ICPf+ksbrsTXwqvqN5DRzPVyUhndiZyPmW72LTH7GyNR0r6jOfxXiUaCSAKbvj2rql9WJTcfr4j110atukzMF3YX3PdnJZUES7HVQkh32HQ17Kyq5ku7NjYTDs/IeYrFIEZPuKoeDTITyDIP8qEdlFUcmeDIIN1sedemczNCWuG7rMTSculEizp1qVowZWeB9u0cVOn4dxmOR/FkKZfhIFmzpBcv2OioR646alhCHIWyoovitor1Aa2QE0pwS00YcQ/tFGltPWzQG7SCM8ndZ3dUrujKb+oyQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adebfb58-428a-4882-43cd-08df508068dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 14:27:35.4491
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: gG1A1zflgKJBInnKdTz5lYsEcRxQhaBhBmAfy6HoZ47mRthO9VgNJnGuW4c9SmkQwKDhx99xNI3Ouvaui1Bj1iu3NHuSGSfOjK+qDbzqc4c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR11MB4517
X-OriginatorOrg: intel.com

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDA5OjI0ICswODAwLCBZYW4gWmhhbyB3cm90ZToNCj4gPiA+
IEhvdyBhYm91dDoNCj4gPiA+IGNvcmVfcGFyYW0odGR4X2VuYWJsZV9kcGFtdCwgdGR4X2VuYWJs
ZV9kcGFtdCwgYm9vbCwgMDQ0NCk7DQo+ID4gDQo+ID4gSSdtIG5vdCBzdXJlIGFib3V0IDA0NDQu
IFdlIGRvbid0IGV2ZW4gd2FudCBhIHN5c2ZzIGtub2IgZm9yIHRoaXMgZWl0aGVyLiBJdA0KPiA+
IGxvb2tzIGxpa2UgaWYgeW91IHBhc3MgMCBpdCBza2lwcyB0aGUgc3lzZnMga25vYi4NCj4gSG1t
LCBhIGxlYWRpbmcgMCBpcyBub3QgYSBwZXJtaXNzaW9uIGJpdCwgYnV0IGEgQydzIG9jdGFsIHBy
ZWZpeC4NCj4gDQo+IE9ubHkgYWxsIDAgd2lsbCBza2lwIHRoZSBzeXNmcyBrbm9iLiBXaXRoIDA0
NDQsIHRoZXJlJ3MgYSBzeXNmcyBrbm9iOg0KPiAvc3lzL21vZHVsZS9rZXJuZWwvcGFyYW1ldGVy
cy90ZHhfZW5hYmxlX2RwYW10LCB3aXRoIHBlcm1zICItci0tci0tci0tIi4NCg0KUmlnaHQuIEkn
ZCB0aGluayB0byBub3QgZXhwb3NlIGFueXRoaW5nIHRvIHVzZXJzcGFjZSBmb3IgdGhpcy4NCg==
