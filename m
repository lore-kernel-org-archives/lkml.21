Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796174105;
	b=p9InQYJsi7g26v7iHVweuCpBTzqXc9Nh3mPSodf5TM+h+mqwQmqgWBNzrlnAn6go+j5L
	 ey1cETwmeNU2jRrjVkKRdBrpaBGLREK45ZU3+FTenuQ3lwGQ9QtaZ8/eioRQdskDAkN/q
	 mwR9yM+3TOrDuZ8ldN0fLGOjg9u51GDfNtk6szUDKAQ327PEhHG9bBETYPKSZphio6Vs1
	 7wYiOQb+lUwFkU+Km+tGHDegB8myCNFypgPqYAU5cI/R90aKrEO866Og7HjdH1uaS5vAk
	 yzEQ+yNNCIxfebG5zmcuhgEk/cG+Kc8HLtWb+7Rn4rBgMH+EUhKSBxUwMqolVh5BsuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174105;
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
	bh=ssA0v3KGG/pZ9a7CcHd/PgLKkF4rAkLIGJCYEfYMdOU=;
	b=VWueqFdLYx+n0CyJuvLjovw61MWzE1DAefnfLS+5FUep+jFlI5g/Oc5izxOU61Z62btd
	 iqm8JQbUUMQF1HpxEgHYkQVO4D7Wlwbb3ksiM3IDskNbUip0bs2aRdxdSReiVRExZgvYr
	 D0Pa9Y92NX1aCy+JB8Pg5fWtq0ACDr7/XZdQDh2zDvLUooQ5lAZ3Tw4CM6cAoWqgLuN8v
	 FY0dXwBl3Z4kDml/wz4/HA27u439azm0slO1uLCky4g0P3rR2RTUGw1DT7XdfC4OLtsVe
	 vtdkdSGPtoVz8CE0VoPuyvDzYYR8D4UuHsPi3h1BGMGI12Cj984bb1rpqIa07+a+SRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=da4r4fpt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037E6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037E6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=da4r4fpt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796174104; x=1827710104;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=ssA0v3KGG/pZ9a7CcHd/PgLKkF4rAkLIGJCYEfYMdOU=;
  b=da4r4fpt4ti2jQ0HBsuPuJSAOanxlpaT2Tk/SxHzTCbnacTMWM4B1p2V
   86fUkd3D+JSXD2+HDVwneDRJk7DTvN9jwoT9mVFiqf1ijYrXWUS5dxIf+
   OjZ58gAPyyxkcJBiWFNGerzI6+b+ESZTuwDOfCvF6cM307s+lDtijTfkB
   imzptcEZFH/B2PNtGDEqN8bBtIsQvM8JyEw+2e+DtNRJwh2RdJ7zLcKL4
   YJjPJiTpXmSrCnSyPXybuuwtJ5HD55hfpt71H2IgW6nWXKGtuZ7dVjKMR
   P/OIdDjh0FDEPKxW49O4GlpJTVrqBK95m336ik0dunTvNSXOmw+jVAp9f
   w==;
X-CSE-ConnectionGUID: cJuBBdzBRcmtRmHU827DBA==
X-CSE-MsgGUID: SRoXFk0TRFervNgkHPi80g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4984129"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4984129"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:15:03 -0800
X-CSE-ConnectionGUID: cNvSZnYvRZuBMYQA35VEqQ==
X-CSE-MsgGUID: S+5ev45LTb2KpZtREFgr1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13170441"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:15:04 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:15:02 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 17:15:02 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.67) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 17:15:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EBEihiV4gb8mZCukDVOc0uKBhMwp/EPKk5cA00NhNoOppQl2FZoNaopLiC4+kG3CesF7Okv4crZSrqmz8/420jWaT3qkCYNDMcjS5eBIGOAl02gXlxUR/DqKvQjQpF29VFKmw0JUNvwzCIl5P8hcjnBIsN4r76K+pXFw0cPIafHWxhY/s5YoomHeQ010pGWvACRlYMyeyu57yrlSj+raje+TX1xpTXNyrIQkle2D4UAvHyAJ/TBTUvV7iwOpBdUc+n8TfNN16WtWKAuhp8o/7rV/SWtkiU40CPKpL7/sRfRDIyyaoE9mEfEM5kEzPeJoNXcv4ZyWCSBIxZ13JVcsgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssA0v3KGG/pZ9a7CcHd/PgLKkF4rAkLIGJCYEfYMdOU=;
 b=SUw9/fjclKv/Ynkj8Lt2k+i88lM1AuSQ/C4GFsRwN3DLPewISntPIzVhdG57rDV01E5tl6slyDFdOYd1lgCqzgx7A/j0igwkp0+1Xtwhmn+wryEZtiP0C3NBINPqM00byHdlI+NoLdoP+J4CDeHqNnwnmmdH6g1PuHeNK+x4SKCE9PfW8F8+9wZ2jAXr9I1BjVdP2fUwOgKzv8au/sBUsFZ5CNvdEDFMtuxSbaxZbLMlHGgQaRV9OllePZi6REHzMnrNm8J8kzbL+VxfLxjZ4ggK21IE3NeYcFASvdmZFOImhZA2LapAayV/v2iXh/5gavm/ylk3iGMjGVgnQMrq6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by SAVPR11MB9549.namprd11.prod.outlook.com
 (2603:10b6:806:4e9::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 01:14:53 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 01:14:53 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "Zhao, Yan Y" <yan.y.zhao@intel.com>
CC: "Gao, Chao" <chao.gao@intel.com>, "Hansen, Dave" <dave.hansen@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "bp@alien8.de" <bp@alien8.de>,
	"kas@kernel.org" <kas@kernel.org>, "ackerleytng@google.com"
	<ackerleytng@google.com>, "hpa@zytor.com" <hpa@zytor.com>, "mingo@redhat.com"
	<mingo@redhat.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, "Annapurve, Vishal"
	<vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>,
	"seanjc@google.com" <seanjc@google.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Topic: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Thread-Index: AQHdfUC1liYyVVDmvkqcHEdWEarycbdAAYOAgAj5DAA=
Date: Wed, 2 Dec 2026 01:14:53 +0000
Message-ID: <4b613304a9bf823c4045adfc9da7b3bcd1fee474.camel@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
	 <awfqJfLIZkxprFiY@yzhao56-desk>
In-Reply-To: <awfqJfLIZkxprFiY@yzhao56-desk>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|SAVPR11MB9549:EE_
x-ms-office365-filtering-correlation-id: fa2b0230-df05-4d52-d298-08df5011abc0
x-ld-processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|1800799024|7416014|376014|23010399003|22082099003|38070700021|56012099006|261102130727099003|261021121427099003|261102123227099003|261026121527099003|261021135927099003|261022075727099003|10067099003|261009223027099003|4143699003|11063799006|5023799004|18002099003|3023799007;
x-microsoft-antispam-message-info: +fyiPFJu1Cjz7jmpXEgEhNtlK2WokoqlQT4iB9Dft006oA2AYvIAR/g8yPMV07FwSlxxyIDa+3iG7sWoUJQtgyVErFqPhPhWYpC6kvDQoU9dGzy1JfAyeXBYn1oGpM9V58TrUCsn7qaChCWzjPUpHDVQAZNm/IMNqqZGKaJAjyEReDy2DoqsKfmtQQ2YFZCSMLSo6S9Y+Axc0zuVJegyRxBCFXEpTpVQM5LUFk+I5Kmr/MHY4lD6aKpYHV21fEtDf+rNwcjEPHZGfuYcA+4c/1xN1zz0c4fWOElPdaBYiP8pB5r0T3u73hNwdWrVV2OlcpLScAoVY38v6T59oRsDgpmFqa5mLw87ZRyLqC9M/QKtkXHpbavJWN/pxT6ZoySuytCeQyavGlLavZFmtbm5eP7LMYz4OhmIJEtUiMvuQRTZCLTsEStK4tQ+v0iZuDizkc0ZCN/MpoDDuwwA7lwn5ybqxpgYFCi6dP5II+R1BWVP7H4SXP0Aizn74JLmqIF3MoB+NQ6Opx5JvksLgSP5qAOPrA+2icdl4OFyaiXDyhbJBtrzqvMC02+nGP+aVjg7B+F3gLV5R/WFvjJO1jkZs7kHcpKEqb3Rf/E4boDTM3iDAURsy05kYNJ4g42N/h/GtS1ywy0Ku3Iwy++6UsWLr0swKr8KnAYHgm37UcNQ2CmE/rOUQ2o/GGgC+OlwlbPqr1KvWjZjeL3gtEAItUXryfuwWYtVyvgWdZ9kU0zqP2I=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(22082099003)(38070700021)(56012099006)(261102130727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021135927099003)(261022075727099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(5023799004)(18002099003)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QnZySjg1RFg5bWoyalhlc0NaR2dIdEp1SEpaWDFmaGNTaWRmK0RNekkzbFVz?=
 =?utf-8?B?akxNbXBvWVl0YjUvV0VVQ0RQWENYYTNFN3UwYi8vZllaSnYrNnhGWDJlcjVI?=
 =?utf-8?B?dTlCSXB2QUxQSWFRajIvSXpYMmVWZi9ZWnh6eXFZQllaWnB2ZHpGZU1RMmhp?=
 =?utf-8?B?VjhWa1oxTUNFL3pZNnBxUXB5MW9sWUg2eXIxNlZzTEpBQkRuNDFsb0dDQWps?=
 =?utf-8?B?czB1UnhHcE1vVzBldGxkK3JnenBYRnBWK0FmWXdHdU5CNmp0blFWTFRsY016?=
 =?utf-8?B?MmxrTG9wanppY3hCOEV6bnZGeGl2bEF3cjJ2eGhNcnJIeXA2UVE5RFl1YUY5?=
 =?utf-8?B?YVpIYzlHYkZsY0JFQ2dMWE5MNXpLQ3pKUHd1WkNLZUNPVjRVektpc1RMeGxL?=
 =?utf-8?B?dFZQekRURGgyTjZQV0dyZVNGMmRHcDV4YlVvOGJTdVZmak5NUUhwNERoR1hV?=
 =?utf-8?B?ajV3cGlOTVRRTnc2UGRwVWJjSmVlS043dFRDYlBjVkRVOW9hdnJaRE42QWZp?=
 =?utf-8?B?WUM2SW9EKzg2dHVkdS9VUGhXN3piRzhNR0xDbVN6SUlZYjhFTHo0ck1zU2My?=
 =?utf-8?B?cVZzY0x3MFNLeWR4NUcvQkp5U1pnTVVBNmFpN0pjb0RESmZHeURzSEhRWS9v?=
 =?utf-8?B?ZzNlNUZ3eDJJcnBydC85Wi9KUWZENXhOWUp1VzYvVnMvUHh1WDhReU9vd0pi?=
 =?utf-8?B?eHZib3NEbURCSHYxL1A4ci9zSDJ2VmZLdHFuR2RzbXJTbHZxcFh1L0cyVHlq?=
 =?utf-8?B?STQxWVZydTVZWjk1MWJ2b1pmQkF4OS8xUG9nWUFwSXpqR0lUT0FMUzdQajl6?=
 =?utf-8?B?SXB2RSs0UW5EM3ZON2NkZ0VoUGtBVUxXdTAyZ012YkxqcFFhK1RPRjVhZHh6?=
 =?utf-8?B?RjhaZlpvNTlRK2hERjU2aWFtRXVkcHk1OUVYV1pTUEp3dnhEbjIxdUxFdXFh?=
 =?utf-8?B?WU1COEczblBZdFRkOWdMUUtLT2dlT1hZS20xNXlEbE93Z3lBV0xlRW5PMVZY?=
 =?utf-8?B?RDNFeXFWQTZvc3JiM3dwQ3dOTzY0LzRyRUUwUXJJVkRBblFGT084aEJtY0sz?=
 =?utf-8?B?UDN3bUtXY0wzVE1SemJXME9GRENFZzErVkdTRUJ0N3JzNVpDME1CZTM4WGRX?=
 =?utf-8?B?WkFzWGRPTUlXbFVPZXNkaEg4Mll4RHRKZmdwdlVtMDk0V1czZHoxUVByZmJW?=
 =?utf-8?B?aEN6ZzF1VHpwcGVuM1V3clZWZjEyVWd6b3I1M2Jobk1kVFdnbHVBbWtJWkl5?=
 =?utf-8?B?c09KZFVxSmg3OGltVWdPdFQ3MTQxYzNDdUsvc1NkTGdRY0FRRXR5d2txU0RF?=
 =?utf-8?B?Qys0R0JyTDg4bmlmZ0R6aFVMYytaVHpHbDg3THhCcDlicTMwMkM4VWMyU0pl?=
 =?utf-8?B?cmQ2ODZ4cXp2WDdsRDFDZUNXbTB6TTFRVWRsWnBoRENyZHpKNnRzNVNQQlFa?=
 =?utf-8?B?OVZJVWhCSUh5STdZS2t4N3FJY3JZdE5KSE9tNnViRk01STBQektCSW0rYTBH?=
 =?utf-8?B?WSs3cDc4R2hnZ2toUFZrbkwvdmxQSHZvVGtOQ1R5VUE5SG9GaThDQTFCRWpV?=
 =?utf-8?B?WDdIaTJZOGt2RFpJd3BTbnlCc1hYZUFUbWtySUdDQXNueDc4VWEwVWI1ZXUx?=
 =?utf-8?B?RUZNREdiQ1FKUXhHS3doQTRidGJPcW5acTNhaTBIMnNwdFVjUjhmVmxrNzVB?=
 =?utf-8?B?d3V4eEFOQlNIbW1DNTJLTGFSNERGTHNUalBEd2piUFNFSzNhaDFDdlI1WG12?=
 =?utf-8?B?Y0dHeXZTb0dXOHQxL2F6VWFHMktUUUhZSTF6Vy94c1pzL0czSHpYejdXbFVo?=
 =?utf-8?B?dmovaXQzNElTc2wzQmJBNE5hTjZGeUJFL0ZKRFV6SzJIMFBFOFQ5RXNCTlU2?=
 =?utf-8?B?YUpaeERWL1VMOVphRGl4RkZqcWRWU1Bqb2g3OHhqVU5tblRLd0RLbzcrWjZu?=
 =?utf-8?B?KzNid3E5VFFKTDZ6WVQxZW9iUXlHTGxnb3pXK0pTQWJZNlFudWxKd3pEd2Yr?=
 =?utf-8?B?MyszSHgvamhHd1ozTjE4Q20rQU5sR050NlVPQnZLV21vVkFmRTg2Y0NhV1di?=
 =?utf-8?B?ZXZxblo3cmFySmJReGRpWFhIVXEzYmI2SmFIWjhqSDZwblRtc01TeG8zbGNZ?=
 =?utf-8?B?VTBsVGhCa3dmS0xBVTR0UkdRWFB6M2xzc2RhMm1ZZ0s4Ym5EVGtVSXdIazM4?=
 =?utf-8?B?R0RYYjY0SVlES3BHVmtBaTlkTFBGbFNxcVZjZmxJK0FnODFVdmFXUDFOcTRE?=
 =?utf-8?B?UUR3d3pBaWhJTURUSEtMNlhzcHJ6TjA2MzRTOUhOd1hhQWkwclY1VTBKNWlk?=
 =?utf-8?B?UDBJTGFlTFVkbXFPM2Y1eWUvdjh2L2tDdDlBQkE3dzU2YUZRZnRhd0RaaW5p?=
 =?utf-8?Q?RlgRLDAugF6o17p4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <BDEEE2452EFADA43833CC9C7B502B99F@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: DeD9Vr+eqvLqaiB5oU5ukH+g/OEvwgzyNjKAPBG9VZWQGmLmxthP62dPTclIZWWDlSouMeD+CZVu5BxpxWIkOyufuMD87qRoWXom+k+G0VtFOzk0pp80P6AJCFMnLz11+VU5leuTgqtDIkVQVv+9LbbKJlsVuScnGbNHi6i5NVVp2l84d1RhmT76fY3R4mSlOjKEdyMDapgiHm5KrmA+sST+0KaLUmlXWUhT8xzk3njDL6yW4GUjPwxKkBtnNKZDvkn5bDGtWxEhoo0asPNp2/g7LjUsPOb/lLudTOdEaB/oFgxT2+KOb/s3f4imFDxVg5u3cxfqqINjZZBzlT9n7A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa2b0230-df05-4d52-d298-08df5011abc0
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 01:14:53.5976
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dn4SX3mRTl/c8mIKZ6TRkM12bJGx68BI81Br0TMNh1ICwkhErNK3FvButcuVerFSnYDti5pyZt0Ovq4Wn9+hxSK1dM8Fuyk5wXClMizc0g0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAVPR11MB9549
X-OriginatorOrg: intel.com

T24gVGh1LCAyMDI2LTExLTI2IGF0IDE2OjEzICswODAwLCBZYW4gWmhhbyB3cm90ZToNCj4gPiBB
bHNvLCBJIGNoZXJyeS1waWNrZWQgdGhpcyBmcm9tIHRoZSBsYXN0IERQQU1UIHBhdGNoc2V0IGFu
ZCBkaWRuJ3QgcmV0ZXN0IA0KPiA+IGl0IG9uIHVwc3RyZWFtIHlldC4gV2lsbCBkbywgYnV0IEkn
bSBub3QgZXhwZWN0aW5nIHByb2JsZW1zLg0KPiBUZXN0ZWQgd29ya2luZyB3aXRoIGt2bS14ODYt
bmV4dC0yMDI2LjExLjExLCB3aGljaCBpcyBhdCB2Ny40LjAtcmMyLg0KPiANCg0KVGhhbmtzISBE
aWQgeW91IHRlc3Qgb24gYW5kIG9mZj8gQ2FuIEkgYWRkIHlvdXIgdGVzdGVkLWJ5Pw0KDQo+ID4g
LS0tDQo+ID4gwqAgRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9rZXJuZWwtcGFyYW1ldGVycy50
eHQgfMKgIDcgKysrKysrKw0KPiA+IMKgIGFyY2gveDg2L3ZpcnQvdm14L3RkeC90ZHguY8KgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfCAxMiArKysrKysrKysrKysNCj4g
PiDCoCAyIGZpbGVzIGNoYW5nZWQsIDE5IGluc2VydGlvbnMoKykNCj4gPiANCj4gPiBkaWZmIC0t
Z2l0IGEvRG9jdW1lbnRhdGlvbi9hZG1pbi1ndWlkZS9rZXJuZWwtcGFyYW1ldGVycy50eHQNCj4g
PiBiL0RvY3VtZW50YXRpb24vYWRtaW4tZ3VpZGUva2VybmVsLXBhcmFtZXRlcnMudHh0DQo+ID4g
aW5kZXggMTc2NjQ4OTQxYWVjMi4uYWY4YjhlYjU0MjI4ZSAxMDA2NDQNCj4gPiAtLS0gYS9Eb2N1
bWVudGF0aW9uL2FkbWluLWd1aWRlL2tlcm5lbC1wYXJhbWV0ZXJzLnR4dA0KPiA+ICsrKyBiL0Rv
Y3VtZW50YXRpb24vYWRtaW4tZ3VpZGUva2VybmVsLXBhcmFtZXRlcnMudHh0DQo+ID4gQEAgLTc1
NjQsNiArNzU2NCwxMyBAQCBLZXJuZWwgcGFyYW1ldGVycw0KPiA+IMKgIA0KPiA+IMKgwqAJdGRm
eD0JCVtIVyxEUk1dDQo+ID4gwqAgDQo+ID4gKwl0ZHhfZHBhbXQ9DQo+ID4gKwkJCVtYODZdIENv
bnRyb2xzIHdoZXRoZXIgVERYIHdpbGwgdXNlIER5bmFtaWMgUEFNVA0KPiBbWDg2XSAtLT4gW1g4
Ni02NF0gPw0KDQpPaCB5ZWEuDQoNCj4gQW5kIGlzIGEgIktOTCIgdGFnIG5lY2Vzc2FyeT8NCg0K
T2ghIEkgaGFkIHRob3VnaHQgS05MIHdhcyBrbmlnaHRzIGxhbmRpbmcgZm9yIHNvbWUgcmVhc29u
LCB0aGUgWGVvbiBQaGkgdGhpbmcNCnRoYXQgaGFzIG5vdGhpbmcgdG8gZG8gd2l0aCBURFguIE5v
dyBJIHNlZSBpbiB0aGlzIGZpbGUgaXQgbWVhbnMgIklzIGEga2VybmVsDQpzdGFydC11cCBwYXJh
bWV0ZXIuIiBzbyB5ZXMgSSdsbCBhZGQgaXQuIFRoYW5rcy4NCg0KPiANCj4gPiArCQkJdG8gc2F2
ZSBtZW1vcnksIHdoZW4gc3VwcG9ydGVkLg0KPiA+ICsNCj4gPiArCQkJVmFsaWQgcGFyYW1ldGVy
czogIm9uIiwgIm9mZiINCj4gPiArCQkJRGVmYXVsdDogIm9mZiINCj4gPiArDQo+ID4gwqDCoAl0
ZXN0X3N1c3BlbmQ9CVtTVVNQRU5EXQ0KPiA+IMKgwqAJCQlGb3JtYXQ6IHsgIm1lbSIgfCAic3Rh
bmRieSIgfCAiZnJlZXplIiB9WyxOXQ0KPiA+IMKgwqAJCQlTcGVjaWZ5ICJtZW0iIChmb3IgU3Vz
cGVuZC10by1SQU0pIG9yICJzdGFuZGJ5Ig0KPiA+IChmb3INCj4gPiBkaWZmIC0tZ2l0IGEvYXJj
aC94ODYvdmlydC92bXgvdGR4L3RkeC5jIGIvYXJjaC94ODYvdmlydC92bXgvdGR4L3RkeC5jDQo+
ID4gaW5kZXggOTZjZWQwNDk0YjY4Ny4uZWQ1ZjM3ZTVlYmIyOSAxMDA2NDQNCj4gPiAtLS0gYS9h
cmNoL3g4Ni92aXJ0L3ZteC90ZHgvdGR4LmMNCj4gPiArKysgYi9hcmNoL3g4Ni92aXJ0L3ZteC90
ZHgvdGR4LmMNCj4gPiBAQCAtNTAsNiArNTAsOCBAQA0KPiA+IMKgIC8qIE51bWJlciBvZiBEUEFN
VCBwYWdlcyB0byBiZSBwcm92aWRlZCB0byBURFggbW9kdWxlIHBlciAyTUIgcmVnaW9uIG9mIFBB
DQo+ID4gKi8NCj4gPiDCoCAjZGVmaW5lIFREWF9EUEFNVF9FTlRSWV9QQUdFX0NOVCAyDQo+ID4g
wqAgDQo+ID4gK3N0YXRpYyBib29sIHRkeF9lbmFibGVfZHBhbXQgX19yb19hZnRlcl9pbml0Ow0K
PiA+ICsNCj4gPiDCoCBzdHJ1Y3QgdGR4X21vZHVsZV9zdGF0ZSB7DQo+ID4gwqDCoAlib29sIGlu
aXRpYWxpemVkOw0KPiA+IMKgwqAJYm9vbCBzeXNpbml0X2RvbmU7DQo+ID4gQEAgLTIwNTUsNiAr
MjA1Nyw5IEBAIEVYUE9SVF9TWU1CT0xfRk9SX0tWTSh0ZGhfcGh5bWVtX3BhZ2Vfd2JpbnZkX2hr
aWQpOw0KPiA+IMKgIA0KPiA+IMKgIGJvb2wgdGR4X3N1cHBvcnRzX2R5bmFtaWNfcGFtdChjb25z
dCBzdHJ1Y3QgdGR4X3N5c19pbmZvICpzeXNpbmZvKQ0KPiA+IMKgIHsNCj4gPiArCWlmICghdGR4
X2VuYWJsZV9kcGFtdCkNCj4gPiArCQlyZXR1cm4gZmFsc2U7DQo+ID4gKw0KPiA+IMKgwqAJcmV0
dXJuIHN5c2luZm8tPmZlYXR1cmVzLnRkeF9mZWF0dXJlczAgJg0KPiA+IFREWF9GRUFUVVJFUzBf
RFlOQU1JQ19QQU1UOw0KPiA+IMKgIH0NCj4gPiDCoCBFWFBPUlRfU1lNQk9MX0ZPUl9LVk0odGR4
X3N1cHBvcnRzX2R5bmFtaWNfcGFtdCk7DQo+ID4gQEAgLTIzMTYsNiArMjMyMSwxMyBAQCB2b2lk
IHRkeF9mcmVlX2NvbnRyb2xfcGFnZShzdHJ1Y3QgcGFnZSAqcGFnZSkNCj4gPiDCoCB9DQo+ID4g
wqAgRVhQT1JUX1NZTUJPTF9GT1JfS1ZNKHRkeF9mcmVlX2NvbnRyb2xfcGFnZSk7DQo+ID4gwqAg
DQo+ID4gK3N0YXRpYyBpbnQgX19pbml0IHRkeF9kcGFtdF9zZXR1cChjaGFyICpzdHIpDQo+ID4g
K3sNCj4gPiArCXJldHVybiBrc3RydG9ib29sKHN0ciwgJnRkeF9lbmFibGVfZHBhbXQpID09IDA7
DQo+ID4gK30NCj4gPiArDQo+ID4gK19fc2V0dXAoInRkeF9kcGFtdD0iLCB0ZHhfZHBhbXRfc2V0
dXApOw0KPiBJdCBsb29rcyBsaWtlIGNvcmVfcGFyYW0oKSBpcyBwZXJmZXJyZWQgb3ZlciBfX3Nl
dHVwKCkgZm9yIGEgc2ltcGxlIHR5cGVkDQo+IHZhcmlhYmxlIHNldCBmcm9tIHRoZSBjbWRsaW5l
Pw0KDQpIbW0uLi4gSXQgZG9lcyBzZWVtIG5pY2UsIGJ1dCB0aGVyZSBpc24ndCBtdWNoIHVzZSBp
biB0aGUga2VybmVsIGFjdHVhbGx5Lg0KDQo+IA0KPiBIb3cgYWJvdXQ6DQo+IGNvcmVfcGFyYW0o
dGR4X2VuYWJsZV9kcGFtdCwgdGR4X2VuYWJsZV9kcGFtdCwgYm9vbCwgMDQ0NCk7DQoNCkknbSBu
b3Qgc3VyZSBhYm91dCAwNDQ0LiBXZSBkb24ndCBldmVuIHdhbnQgYSBzeXNmcyBrbm9iIGZvciB0
aGlzIGVpdGhlci4gSXQNCmxvb2tzIGxpa2UgaWYgeW91IHBhc3MgMCBpdCBza2lwcyB0aGUgc3lz
ZnMga25vYi4NCg0KPiANCj4gPiDCoCB2b2lkIHRkeF9zeXNfZGlzYWJsZSh2b2lkKQ0KPiA+IMKg
IHsNCj4gPiDCoMKgCXN0cnVjdCB0ZHhfbW9kdWxlX2FyZ3MgYXJncyA9IHt9Ow0KPiA+IC0tIA0K
PiA+IDIuNTYuMQ0KDQo=
