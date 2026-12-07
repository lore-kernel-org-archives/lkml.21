Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667912;
	b=cND+aVli183s9ZVi07zHpUczp1cXp4OZeXurNI/FuAYBGmurbHxmQ+dcPma9XCOq+16u
	 u3CcMkdkQZgxRp84ztP6qjBIjmNZ+AeFqWRtJY3br7sxlWXszuScBTwvC0Kztbe2WBomf
	 6hGvrR/qnaa3PJxW2kmXBf2uvpqfpaBwR2fHAgxkVjowukzHpeUmEwzeHnz4+UDR6G+lq
	 ouKN71QD8BjquApduTzzW9MmJz6B/WqgVsM5shTxvxQLRYUpQ0EPfrKi6YYMhGeZfE3UQ
	 GZ64OjqpDwVsIXhWW6/VQcAFO3nOe1YsAq7KvqnJpU5syadeUjesq7/bRYNdo58d7QQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667912;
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
	bh=n+GSFy9ZIHMpq+AaBa4lBuCj9rwOhDtp/nQQeolAlgw=;
	b=BlloJgM22iemlG39Ecme93gO11D0uwUxUJxZiPo+Fy9QbIvAjzB66IMsGa0hpMMxQp16
	 jTQaZxYkID4ZhncUZ0+CZaqiRZ1Ohou1WySwM3oe+UcEG5a+SZVyw1wt3ypbvIGq9of6j
	 XgHc7/W+M1288gFf6uBI0PYtVoEhC5ZhGZ4nJFy8hcME1BNBiMhSqBN/SXYHiU14V65Qb
	 tzPga5QG1FbuV8W1wXTG2awI3Kr8XAC1WgErgQztOa0QEd91m5d3ngIoXiJslzygxbFdx
	 bnvSX4SyOIIStdetMJ7x4hCJAwcH81uOmdjq8KwqykT8+nzte4IUZzJ3u22RxVvu03Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QmjRmJb/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8464C606A691
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8464C606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QmjRmJb/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796667912; x=1828203912;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-id:content-transfer-encoding:
   mime-version;
  bh=n+GSFy9ZIHMpq+AaBa4lBuCj9rwOhDtp/nQQeolAlgw=;
  b=QmjRmJb/nclVBOdagNCfJkt+2DU7QI1OXJqkQCgoheihchtukb7z7dzY
   J37QHHLmvXDsYkWwfNj56+oq6RUE1ueTEXv0Ed6MTLqam1yXYUaiYy9t6
   EgJXKPcy13b59DqivtYfaPfYNCk8q3iDMrq8v53WY7lnS4aRd2uGDt6oB
   ErMq7GCWiZQvzwuSm5O58Nyb+GgKCmSTjMhpS5MRDCdmRdMudrHFL69pp
   dz7dQOtCMfonG9mPwVU0jHxX4q2YpcISaEIqcJI537hhXAepM9yydGGIM
   cZgleiAZltXrCY5mghTDdHfJ57Dir5+2WdAA2JBuRjJ22L+fC5G4HEojC
   g==;
X-CSE-ConnectionGUID: pPWNyw+FS9qQ4v3cN4QAIw==
X-CSE-MsgGUID: A57vnd+1RWW8REmwf4tgqg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="201776"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="201776"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:25:11 -0800
X-CSE-ConnectionGUID: GLXhbIKWTxWYCF0sYausIg==
X-CSE-MsgGUID: 3g8ju/T4QpOx7w2XhSs4jA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14780230"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 10:25:11 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:25:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:25:10 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.5) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:25:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RHtzMs6YcXGf/12rYuqg4dE3RszTJM8Wr6Pc1Sk6rpxRo1+PONy0DtQtnbghAgyjJUC77ahAifrPL54AzF9LA9YxLCGi6Hv0tfOWyLHFFaTgdSpH2TG8pYKcANEiMe76jL10dObOL8ux4XCF6Iay5nQDhrztZeijxt37OulKtL6IDq3hQkuQDTm8vGC3tDvgDSU7k49HBOp3OXw3LvgtbU8f+EBuKlZkByQyRiHoXPhk4EMom6mB2qxgbIOTo6Cd5ADic/RQ6VK/quuZQB/yp5fDdnBm7BuSVUmyUWCcdP5dDr2Jv/u/kTndyeXKI9LHpxkVc8QNQrtY2Qqr1L1Lgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n+GSFy9ZIHMpq+AaBa4lBuCj9rwOhDtp/nQQeolAlgw=;
 b=u0Dk+zt1swoOC7uIb70ghko86hnkDF4jaOHVPgWWluImttKSIaKk+Odd7+hX/zFj/2r5UPg56WJk0l5DiGbpck1dIfT4dDugRG/wJQOIOOUBYUz9EvaLbj2KJj9FraGXU9qEzmV3uQXmQDeIRGljhNwJh9nGKMZmEsKTMPzUxYqoYrfVmWWczaZAR8sxvXFwt8Jw8o63PrSPJQQgLfF7BeNVuHyFIuAVOUbQD7AjCSgvzYaoCF0Dk4AX/ywnrpJeVHBUgnoH7jAo2GwCIkOm4ORbgr5EbzdWSKqVeCYdalEpPBqyYFo0V5fPiyXxmdD0oOHFT6Ljp6hEwGkUIpQpuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 (2603:10b6:208:549::23) by DS4PPFC77662F02.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::4c) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 18:24:57 +0000
Received: from IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57]) by IA3PR11MB634048.namprd11.prod.outlook.com
 ([fe80::760f:f0a4:7417:6e57%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 18:24:57 +0000
From: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
To: "r772577952@gmail.com" <r772577952@gmail.com>, "bp@alien8.de"
	<bp@alien8.de>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"dave.hansen@linux.intel.com" <dave.hansen@linux.intel.com>, "x86@kernel.org"
	<x86@kernel.org>, "ebiggers@kernel.org" <ebiggers@kernel.org>,
	"hpa@zytor.com" <hpa@zytor.com>, "Bae, Chang Seok"
	<chang.seok.bae@intel.com>, "avagin@google.com" <avagin@google.com>,
	"tglx@kernel.org" <tglx@kernel.org>, "mingo@redhat.com" <mingo@redhat.com>
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is
 missing
Thread-Topic: [PATCH] x86/fpu: Disable shadow stack when xstate support is
 missing
Thread-Index: AQHdhT4BZeHU1rZwCEOXedieN5d+PLdPeQ2AgAC/94CAABYCgIAAovUAgAD0DQA=
Date: Mon, 7 Dec 2026 18:24:57 +0000
Message-ID: <81bf363489cf01d20f50ed023bb8b28bbfdd3805.camel@intel.com>
References: <20261206045505.4051381-1-r772577952@gmail.com>
	 <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
	 <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>
	 <20261206180811.GAaxWki8-41P9FTJ68@fat_crate.local>
	 <CANypQFY4bPTxMNTQZce-bTeqVmPyeCc59gumuKYMLdQBYp9ZZw@mail.gmail.com>
In-Reply-To: <CANypQFY4bPTxMNTQZce-bTeqVmPyeCc59gumuKYMLdQBYp9ZZw@mail.gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
user-agent: Evolution 3.44.4-0ubuntu2.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB634048:EE_|DS4PPFC77662F02:EE_
x-ms-office365-filtering-correlation-id: 35cf95b2-2a74-4d96-7407-08df548f65fc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|11063799006|4143699003|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: O1zO7A2dV32IyT8XhsMWkI8sKWvZ8Nd/gt/9s5nk1JXZTSzq77kxkm/ZJMvFQ9dgn8aJ9JjlYwFSCkt5QmYLYYhNGIVppSQFDlsUAUcKwACmwtB5A2b54cntR6qY6pZx8ETwzNww036Y0Dx4EpqqO3WH3VwoFStSIObhs+Fs8ZZDZ9Jo0fpti81CKsU1YXU0zT8/mQ8DMUMzYqEg/n9T5YEAI/WmnBfSkHWfINgGFRsJEGjNRvh1tl0gKA7oDaNa6olkd8ImWchNCWL92XTFW1zXLEuf0tlI0/8+tV7cBndUEJEHJDOMIQYu8CKqYFpRHEVepH/i2vEeIEcUeNCiISc5/4GmjVL1Zmwu/6TND5gtT7AxqkeBX+f4iXO1C4/kDAHuXEFXr7hB4DZPKt/icK9qZoewHzNcuvdAu/HSjmDKCiQGTDdFzqZzNg6d/NOYNbdLW9UvXmp6qOCzt7diRLoNTuN5oVs/zaZ4PGGk63yUADpqEgt1ggr4ytOkC7j9Vp54LicCqUkJMU5k7tkipFBiyPj2KRihe/Ep+/g/xGposgJ4+C7CnQ0de9hYcBUNrD081R562XLk9d5xCPoBg1UwUx+razQRPUg5SktbamWzZDyocnQiJVv2/AlyQtJhclYPXoQ8FmBOFNr4fgQndPKotO4Go0Nt6UcG1SZqCq+m352VVIwwj8oosWZpvNSKtrY0BlaHxnjRDuyDep1dF8+MSq7z7G/5as+sskMy+hw=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB634048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?a1hQbndmeXBVSGJ1WS8zZ1VtYlJQVk1nVlYyVElFZVFxSWNVc05rQkM0SWlC?=
 =?utf-8?B?K25WWERXUHY0c0w3SE1EVlhFMEdWQk9mT2NXT2gybjVNL1dqU1dteGlsTHlY?=
 =?utf-8?B?ZVBqV0JibGgrckpXVVFRRE1jTncwK05CY09MbWw4RjlOQlV5RjcxNjJKR1hT?=
 =?utf-8?B?TENHWFRRQmFuV1E0aDV2aDlpMkk2b0NValZZOGRqSnNyZjh2bGhOTHdOaCtu?=
 =?utf-8?B?TGdiV01FdFN3OXlscXMrUit3Tzk4VmhFNmZmTVpXaUVzVmVuRWJybVBrNUk1?=
 =?utf-8?B?OHNvU25GM1h1NmdFdjJmSzUrN0RZcWhpL0I1Y04wQitORHc5Q2toOEdTRWJC?=
 =?utf-8?B?dUxEZlpzcnZaNVFocXRKQWhtQ1NUTkVXcDVaR2JOMUkxVUZlbFVmUjJxN09D?=
 =?utf-8?B?dVp4WDYvbWlxekoyNXhIdFpCaGtlajRhTzZUdlowVlZ4R25mT3VrWitXc2Nx?=
 =?utf-8?B?dlEydlVZaDl4aHgwR3B3SCtTbHFoTUxrMTNFa015NDl6amoxYTNYN3MyL2pm?=
 =?utf-8?B?R0dUYWp2eXpNNDNCVmlSOURFTWZkOUlhQ1FoLzBaTVJVZ2cxczhtOXNBZFV6?=
 =?utf-8?B?czhlVlZtUysrM2FjQ3JkTjUzRmNySVlJSXVtT2dtbG81SGN3aVdBWG9RbVVV?=
 =?utf-8?B?SkVFZnJvdkRVV2I2eDhnMDZNUFlXaTd4azVQemdCT1VsUVYzajV5SXdDNUJ6?=
 =?utf-8?B?c0JkcVVLa2hBQTRuazlxWXNXdzVFNlRKcFA5YVVaOFVhNFBDNDV0eExPc21m?=
 =?utf-8?B?VXNTVVlYZklOOXZ0eWlMd2ZvWVdaeWppQUxhSFdMUEIvUElNeXhQM1RkMzdm?=
 =?utf-8?B?VmEwbld6c25yQ2lWMllFbVBzZm1STGxXMDV1YVQ5QnlSeGJ5amRrdnU1Rjhs?=
 =?utf-8?B?SXBmOG1SOTVDTnh3K3llQjdCalhIWmtwS0dTc3F1ZndCVDdTWENqODlzc3lQ?=
 =?utf-8?B?cDNkTWJ0QURidVRwYUZYTGdEYnMvaHZSQmpIdHNBalFyeUNYUmJTOVV3emRM?=
 =?utf-8?B?UmlHSThlcGVyR2xEbHdVekpPS284dW5aVHJJQWMxcEJ3VW1UcVBNbXBBOUlM?=
 =?utf-8?B?WXRjRVg1OU5yUVZQbkc0T0lhM1dyV2pUVkV6Uk1RNGV0UzJ4dkVIMmtqN1Y2?=
 =?utf-8?B?WHV6UExzSXRtdmg1ZTlEZHJYNFhzbHlXSE9YTHplQTVaOTRyZUt6WlJLa2N5?=
 =?utf-8?B?YWc5T2pJWkxiTmFOb1dFNWFXN3dMNk1Cd2hKVUljdGZSdnloR3U0L21DUlJa?=
 =?utf-8?B?OTZKMGhNV0VDa0o0L0MrSjkrU3lvY2dwRExuMW1Qc1JZbGZsNHh2bkN0d2t3?=
 =?utf-8?B?SXN3VVJrOGU0QTNjUEdIVjNhV2hyb0NPb0MrNEFNSXRHNlJBMWIwVFlrMDBI?=
 =?utf-8?B?ZzFJWXI1WWtXeWhhV0JyYld1cldSK2t4YUEvaTRyVzFsSVJSWW5rOTNZK0Zh?=
 =?utf-8?B?aWh1MzlBVUg4RW16UTd2SmtGWStmZjBYZXZlVy9yYm02SHJvcmh0QVJBa0x6?=
 =?utf-8?B?S2dBL2tIbFRwR0MzS20rWU9EYlZRenZaWmZvRDRrc1o2elp4am42b1lDTUxk?=
 =?utf-8?B?MnJPbC9VbDU4WVM4ZndlMHFxOGFGVis5bVZpWDNOelU5aTZWWnp6WHN2Tk5t?=
 =?utf-8?B?TEs3TkdhMnRyVWVNVUtUc0ZRYWVpS2twcWVsdHB6akVXcG9GZ01LUDlkSTdh?=
 =?utf-8?B?Z3ZxT1RNQ2tuU3R5c0FWVlJQRjNOazBrbEFmS3cxMksxemNoYkY1Qi9QYjcz?=
 =?utf-8?B?Z0dsVEs3cnoxZEFTVDFoNkhzd04vVmY1WU9NR25FV1BMTkRyc1hrb1E2SUx1?=
 =?utf-8?B?S3ZqUGdrZXJkNXJtL1dsa2lsTi9uNWp2RUtTSmtTQzcvTGhGSW1VenJWbk9w?=
 =?utf-8?B?OUo4QjNLYmlmWVJtNi81WXo4Qm4vdjZxWlpYamVFUjhKVUNUYnVJdE4ralZJ?=
 =?utf-8?B?WmFNSlRaY0RjQllPemdtT1MzY0V1Q3ZSU1Y2ZWVxKzNFLzJ1dnNIT3NQa2lX?=
 =?utf-8?B?QVlYeHRVZm5lRmw0QjFqYTJtRHYveEorUmo5ejVQUWg5K3VtbU56UGh2ZE1v?=
 =?utf-8?B?WFRJblJNdjEra1NlYUl1eUVlWndpSW01b2RERVNVOTdTUFVCbk9JS3VCRzRw?=
 =?utf-8?B?RDhiRUFHMEUvL2ZTWHlsSEp4UUthbnFXTEJYTVUxNGdGRE9IeHVYQmRFdnpQ?=
 =?utf-8?B?OGVQcndaQThrMzdQSnVjcXZHOFlpWUpTdTdOSm15RUYrUU9iLzNtc0hRS2x6?=
 =?utf-8?B?Mk5GYUZPTTk1VzVoL0hsay9JNFNlNVBROWYwa3hoNzd5ZU54MVVhOGtnQWR0?=
 =?utf-8?B?NkxjWDhMMTR6dTI4OG5iaXlRVkZVVktxcFFPdkRocWo4V21rd3E1aVZINkJ5?=
 =?utf-8?Q?LuIoXAEd0D3fLOok=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4E6F6B6A8385FF4693BCEFED9CFCD455@namprd11.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: lmsLYwWWozd83O+8AgBhf+3fs+rRNkGF1XgSLwOxawdNj2HtitOVSzx7ZkiL4J67dviM/LhnJ+6mIBxX43q6NTRkxLQfdXZBGlIp950hJlnu20L+Aso54uBHRLpbsks8bN9j5xpJrw+dkhgZ/TK1MQDXEjCHPchdwkGpFAdwoxGTp7mG4dUYBDlHhhbfaMdSF4agJTu3LwSV0Xd/6VZIVNunHiTWEQh4IrqU/v/takmwksA4UI1IdbD3R8GMl7brXavsKPu+0ok2AwvL/57q+boDObR2HTUtABA8g5lCBSeOkeX9cSWVlvjW2dwvcSgdW2OwdvMiKqPciFCfIPf4MA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB634048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 35cf95b2-2a74-4d96-7407-08df548f65fc
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 18:24:57.7613
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4FSL3ej8Lgg9KRXbYzXmToeMc2RZR2jDdM6CzI9THdxxijg1HVOsOWVOsXepdhuhtrQ7+vzlaA4oiIAlMAuQYTkvVohzibLVAOIfiRLLcuw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFC77662F02
X-OriginatorOrg: intel.com

T24gTW9uLCAyMDI2LTEyLTA3IGF0IDExOjUxICswODAwLCBKaWFtaW5nIFpoYW5nIHdyb3RlOg0K
PiBPbiBTdW4sIERlYyAwNiwgMjAyNiBhdCAxMDowODoxMUFNIC0wODAwLCBCb3Jpc2xhdiBQZXRr
b3Ygd3JvdGU6DQo+ID4gQ2FuIHlvdSB0cmlnZ2VyIHRoaXMgb24gYmFyZW1ldGFsPw0KPiANCj4g
SSB0aGluayBpdCBjYW5ub3QgYmUgdHJpZ2dlcmVkIG9uIHRoZSBiYXJlbWV0YWwgKGF0IGxlYXN0
IG1pbmUpLsKgIE9uDQo+IG15IGJhcmVtZXRhbCBDUFUsIENFVF9VL0NFVF9TIGFuZCBTSFNUSyBh
cmUgcHJvcGVybHkgZW51bWVyYXRlZC7CoCBUaGlzDQo+IHRyaWdnZXJzIHdpdGggUUVNVSA8IDEx
LjAgb24gYSBMaW51eCA+PSA2LjE4IEtWTSBob3N0ICh3aXRoICItY3B1DQo+IGhvc3QsbWlncmF0
YWJsZT1vZmYiKS7CoCBBcyBFcmljIHNhaWQsIGl0IHdvdWxkIGJlIGEgaHlwZXJ2aXNvciBpc3N1
ZS4NCj4gUGxlYXNlIGRyb3AgbXkgcGF0Y2ggaW4gZmF2b3Igb2YgRXJpYydzIHNlcmllcyBzaW5j
ZSBoaXMgcGF0Y2ggYWxyZWFkeQ0KPiBjb3ZlcnMgdGhpcy4NCg0KV2VsbCBDRVQgc3VwcG9ydCBs
YW5kZWQgaW4gUUVNVSAxMS4uLiBTbyB5b3UgYXJlIGJhc2ljYWxseSBzYXlpbmcgc29tZXRoaW5n
IHRoYXQNCmRvZXNuJ3QgaGF2ZSBzdXBwb3J0IGlzbid0IHdvcmtpbmc/IFRoZW4gdmVyeSBtdWNo
IG5vdCBhIGJ1ZyBoZXJlLiBJJ2Qgc2F5IGxldHMNCm5vdCBtYWtlIGtlcm5lbCBjaGFuZ2VzIG92
ZXIgdGhpcyBjYXNlLg0K
