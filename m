Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299121;
	b=nw0H+htJz9QhzuvcmNUwyRaVyH8HlCWJ3kAelY/LFG1ilRistYtmBea1J/A4JJxOOKUB
	 Mwy5Vb1y+2dLIFFDON2ZuC11pacNcRahXI+qCB85w3oPvT7hwzN00EPeh9A/fAWdOUwmX
	 Asu9Hyh2mr5Zl/Pj6baxE+YGQoJC/N13lrJoiLdmbe7FePBDwgqOFbX7/BiuhYc0fAfo3
	 ZNH5V/3oJT+kCwXNMREKUZVP2X6P4KuklosVX15xCFfoj6enW/8kvKfECDlr+jxYBS/o/
	 b8scuzLblZR+zcbNMnkpjmOynhPB+O1CSeH8MdVByMUm25IzSXzlW83em4EBJgIKq8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299121;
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
	bh=KPBwo4Wfb4AMf1idWxhjwIyI2D08blEGnXVtGRjOXek=;
	b=XvgFUa0m14C9GytF+Syh11P+G7EjuZpq/MJRdE15+i4tIOvwg67egjXYgj/9P8CiLgmN
	 fQdeNxrrdjAh5RkW0RZRxj2cnP7JdIJNO5gRflSA5cqMeWeC41MH2nI52qH6LTxQSi95W
	 /EyJS2RqLidUy0uBoRzq8qGLMwbrTikKualYshQBmDAlPOzPHtBhzMvDCpz7j6uAUkrhR
	 K9SiZU7ti0xXuWDMhQPihtwJ43R2KIl85hu4T7vy/JplIfFAW92RbUgToOcMhzsT6AyTM
	 3uKCXzFf+q1VCEri/ug26hJIzVQ4gfraNGy8WzvOAqMqjjvIWCFmjbZc/8E2nYO5m0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HDVaX5f0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D760606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D760606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HDVaX5f0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796299120; x=1827835120;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=KPBwo4Wfb4AMf1idWxhjwIyI2D08blEGnXVtGRjOXek=;
  b=HDVaX5f0eKe6T/sm3IQL2abk9YLo2/R+AA70iAzvqk0dK9pt0B9RlbMJ
   Le2Z3X/MS4xCrg0rz3gRxtDsqokDImtyuQv/NiCIJnfLtuqTSMcyrfn3A
   B3hSljHRIHqeGCKltdR0AojdsPaczzQNnD8jtUorU9bzc62a74Z5laDOH
   gag3GhxRJ8dASh6h2IPe+JyjXkFc84X4u/uxuMJLvuicavajwsLaopALj
   UAOHXq4bUeBHfsMI0RQ9uU0AFG2Vq9dshoth+vE9hYyOvmxfBp94zVlLf
   KnbtCUWDScVVZvNoMNonzXRmyPgTLAQJwEUI/iKNmqtuvZWynhgyqv6jX
   w==;
X-CSE-ConnectionGUID: 2Bp5FaXORXGavW+itMOxXQ==
X-CSE-MsgGUID: iCba6fMZReusmn/xHi+EUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5388"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5388"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:58:40 -0800
X-CSE-ConnectionGUID: b2AHdzEzRWS2KruB7UPlyg==
X-CSE-MsgGUID: tP31VIh1SxSVn57UHwEGZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13833146"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:58:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:58:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 03:58:39 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:58:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=in9cCogl3B25DdLdtMt5BDlzsUs0esZaEHV+4Vf+QGSa0FWcSjcEJG7TcEP5ug8N4Q5YwaeH7JrSG0ft1YFtkwTVOVlZhnpaZnEg0UVcgPrk6UrvgjrEWstcUccCiNMTKnyGBMFM08GggMA3BEbuzJ9OEZ0wOI+C66d2R5X+NBWytwQ6b7KiJ5vSh2WXVuL+gvvm4Yu9I+JI0txT/FvkQ5rXysFEx0yK3m5fDPlLkqy8eVW5Wy2gO8zPhIu4x6KNb2WXD31zzZoA32XLyn2TAbmYZsvW5/8DCBUuRPE70EtBpPoXXkNsLnq1oLfp6M7D6m9OStzTY1OrULz2XmZFrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KPBwo4Wfb4AMf1idWxhjwIyI2D08blEGnXVtGRjOXek=;
 b=AqJvBvSnlAW44aYTKb9Dz5FLeeWopuMFj5h6nPM3ru9iQ0ATOlIj4VJVKXfQa4FqBKnDd7UOV6urQi/xTTdzdoUW/dSEMxOS7/ktmorxoSQ+cL/wwU4xaBGF6TN2RLTS1lmCWEgoMsaH/ZytK9KBbPYw8ZIZ1TfOxz0fibnCP/CtlRYRAYdXBPhwBIhOsfuaaEp18kzqWQ2GNRKMiFrXGjG8HeaiQXFEWOCmX1YaUm4DNgvCQQaqweNYxugKLQtHvHqxfjvtFGYnfNekemp6HHWMs3DLPHYJqZep+t9pM00IGH+wMk62IFxokTCOwl6/3zbq9cuzlsEJXxxvuG+7Fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by PH9PR11MB924967.namprd11.prod.outlook.com
 (2603:10b6:510:3e8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:58:37 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::cf20:603c:e97e:1e48]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::cf20:603c:e97e:1e48%7]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 11:58:37 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: Haoran Wang <haoranwangsec@gmail.com>
CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] mei: bus-fixup: fix data_size in NFC interface version
 request
Thread-Topic: [PATCH] mei: bus-fixup: fix data_size in NFC interface version
 request
Thread-Index: AQHdgxuAYSjGQKr1JUGDjpQTbfYpd7dLNBfQ
Date: Thu, 3 Dec 2026 11:58:37 +0000
Message-ID: <SJ5PPF16CC3A048F5184F9F42CE7E4056A9ED4B2@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <179629814789.16896.11637331982626645638@gmail.com>
In-Reply-To: <179629814789.16896.11637331982626645638@gmail.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|PH9PR11MB924967:EE_
x-ms-office365-filtering-correlation-id: 79ac3ca1-7464-4b2e-bec5-08df5134c39b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info: ubwE2ovKD1khzNBLh7C5ai6ok8Uhod6TzqSxEbLEHyLC7OQayGFm0rC1gT8QKeoE3U49ACkv3P8G05caIPXoA6c+1nNOgsaLC7BE6UjO7ScWWZojb91KeIo4ETe7F7WDNs5XgbY7hIFa2Lb5jFWbgrd96CnxSkmIhSzQ2fEyGTB7Md7CWlUYy3LCzDqYv7EpB75C9pBu2cbPbIMK8Ox941SYvvQP1rug6Gw1ZDkQzJtLgHXwp/XABisVdn9gfzYmNXoMt2kef22MJFjE7iSAkqKSpNIFWbscZNn2gAe22H50BqNLQ4kB0/8PkeV6Kqu9Qou4eR7Y5OVm+mUH5d5u3MT9y7y8b+kI2HKQytfYvCaP2SETQpyE0X8k5NvGX2KCADltmlJGBzEd0HdWLULhA6fGkz0lL2LKG+w0mWxRWXsLWly22gbSn3DH98SGftufZD1FyE12qxQBT0q01cXq10ikuqjuIoxjlpd0JWHEm5xpei6EYA4+ECZj29OuVprHKndvDJEY4JG7qEFxzeehbTe6xzReH2xbkp7q/JKJe7g927Lm+hwEH1yhzIVfq0+ysJKkRp3va5kLRKXMshBMdaSPFyXuZIPNu/WomCqq1typu93I1g0NlEiOltP8wwfXRt+SlNBoHu8yrwqj7/j4+FOWHqyXdef+s1B4dxU5ihSPqTVP58F8fgrVytvmZT1uSh7n3ufhwj7ffQqIPwb38/YWBuFHF9Qj+xpj8MFU7dM=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ5PPF16CC3A048.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VTlSUVlrVDhFTWVqM1EvZ2pqL2dKT0k5WG9BajRSS0F4Ym9xUVpNaDZxKzR6?=
 =?utf-8?B?TzhCWk5TU1NsTXFoSThHZVhKK2wzU1RodTRzUmRRb2F1RnBCRU5BSU9wVUlF?=
 =?utf-8?B?bG9iTjdXOGozckV0UzVTd1cybUdEUEFuOWVEYUpaWlpzeG1IekhvKzdXUjha?=
 =?utf-8?B?UXZwU2dDeFpPTGxNRS9ubjlQNTh0ZG1iamJDb2U1dTdqNm9ZNGVMQUhJbUNq?=
 =?utf-8?B?Rm5oeERhaHhpM0VjR3dsN0xYOU9OKy8yc3pKNXVRWFArNTZVNUUrUmRzYTBT?=
 =?utf-8?B?VWY0MWZkQXFNamsyKzZlY21rRkRlakpseFFnRnR6a3hsajdVbUlKSDl0WTlS?=
 =?utf-8?B?VVVyRTI5RG9OMlB5S1JtdnRadllZL1dqWk1EOHNmUExpa1paTm4xWDlQbXEv?=
 =?utf-8?B?RGRFWFpQaUxwQVg1QmZyM280ZS9DWW9hTlFBMWJoZ0orV1pJNVBhVnpKSnZk?=
 =?utf-8?B?dittaVFsS0RGaWljSjVQZk1aN3Y2Q1g5ZG10YXNicXlHSXV0dVRTWkp3dnA2?=
 =?utf-8?B?L2RORDMvRUlhM3RjU3Z1eTB2eGxhaklnV0xQcXhZR3Vxd3B2L1hWT29jMVRW?=
 =?utf-8?B?ZDdRUkJuSzZhdndSVXNHQjNmTTZxYXM2K1NyQ3VOV3RCQm5vSWp6enVsV1lt?=
 =?utf-8?B?WTBsQ3RyVzMxVyswMnowOEx6RjJ1UjMwRlgyNWh2TnNZQmxFcTZMQU0rU0hJ?=
 =?utf-8?B?c21Rb0NodVpwOHZtMGNQMFY2WjVDVDM4ZXl6dUJsdnlCUzB0RktyTkUxM0p1?=
 =?utf-8?B?VTBoZE1TNnNqSXhoNWpNdmlvRzQxQ1NBMVJiSXBrSzh3QzM0bGdud1hMcDU2?=
 =?utf-8?B?Um9vNUVxMDVhSFpHaE5UL2FGdEkvSnA1SVFOeUptQTRvSW92L2kxSUYxWUY1?=
 =?utf-8?B?Zzd6UWd0N2hUVVMybTRPSVhXRXRPaWRYLzI3T1RORE82NkQwdWhmZkpXbEVm?=
 =?utf-8?B?Q1Zrb1ltbDQ3bHNhTnpDbmhTOWVLV3dvWDVncFR6Vk8zMndnc3BCMUtWMjJG?=
 =?utf-8?B?aUREUTV3c25TR1JmbjRqemhpckxOTHdKMk5lRUt4bFI0ZnlzQXFBQTVWSWEr?=
 =?utf-8?B?TG5XRXBOenRXZEdyeXoyMGRzTXp2MEdsUUtjc3drcmpydEgwTWk4VzZxZ2NJ?=
 =?utf-8?B?YUloTnZzYlBrbEdPNGU3WWJua2VRVXJaK1M5RGZkZHcvV1JjYmxja1lzS2p1?=
 =?utf-8?B?SzEvdlRBbSs0TUlIbEVJUER2WXhBSHpDVHF2TW5lZ3VNTEdtRFRsOE8yOHVl?=
 =?utf-8?B?VFhNN2E2OWpWNjNhRmFjR0xzN1dodUs3MEl5Smg3Q3B4QTZpSzFySEdLT2Vz?=
 =?utf-8?B?bHR3YmxpTEJKOFRBb1FNSllVeEJtaHUyYW9aWGtMU0Rtc2hqUEVib2dJUk9Q?=
 =?utf-8?B?QU42WUttNFNadG44Y3NDR0lsU1hQN2QvK0xHbWthRXdrTW91cUxETW1QcnJn?=
 =?utf-8?B?WnhRQzVlTTVHZ0kzUDJlb0s0bXJUZ0NPaWJHd2oxNEwzOVlMbmZ2ZTd2YUln?=
 =?utf-8?B?ZFVvbHFUYlBiR2kxNm5oaWthSDUxMXU1SXIvQWVkclQrNkJqaDUya0dSNklU?=
 =?utf-8?B?RXRPSldEVVJUbGhHTFlVayt5MHpWMTVTcWd3c1lnVG5aRnNLSmJkaDdNQmUz?=
 =?utf-8?B?Z3JpcmFlYzl3aTZBNGpQYlNWcXhSMHJtR0s2cUJqYnE0ZDJPa2lUc0U2dkM3?=
 =?utf-8?B?RUhRc0ZaU2YvOGtVMThpaCtmQ00zYzVqbU00cVVsaEFLZm5sTnQveFN4NjZH?=
 =?utf-8?B?M1VsdWphSFdCZExhZFk2bEpDTXlXcFprUW4vbWdONzVuWmpuOEpXQkMvYXFV?=
 =?utf-8?B?TkxLNVIxZ3ZPaGhMOUNhakRxUTBrOU1LbzdsNUNHQ0pqUlRlUEUxcmEra2Uw?=
 =?utf-8?B?L3ZuVVFxL1JERW9GeldDTllDME1xelNRRVBWZEpndUFlRzBjeXJpTXNKWDVw?=
 =?utf-8?B?eERxK1F5SWpYWVJuQnU1RzhhUlNab21GSXZNMWEyL0E4bS92Qk9ZMGk1L3ZL?=
 =?utf-8?B?R1BkSk1HNy9ES29aRWd0OFBPeEJmbXpyYVV5dDdKQzFyN1dKd3N6MzdmRzdp?=
 =?utf-8?B?TmQ0WlpTdmNia1E3K3JKT0tzdnRCTHVwWFU4MGFkYmUxZDd4b1RnMjNRVmZh?=
 =?utf-8?B?aTJZNUtxVUc4OVpuUXdUd1ZSRlV5WWJOcXpqS1JJeEc5RFIzL2xLVU5HbVh4?=
 =?utf-8?B?TDNWY04yNGUzOVk5UFpZdS9WWlcrUjd1ZStKZm9DUDJsZ1p3cDRmaUtJbWJH?=
 =?utf-8?B?VmZSZG8wRTdQeS9wRkpaRjBPYzlNTjM1VDdWN3pnQllPbFczNGwvdGl3bzBY?=
 =?utf-8?B?N2NJanVUU0d4dm42S2xvZFFESzlzcGh4YUJ5SGphQ3lFZ3NXZk8vQT09?=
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
X-Exchange-RoutingPolicyChecked: iRA21n7DSl9EG4iOELYbWb/rB5TcNO0o3qj+e/voO/1HKT9vEYGoGckhFDPPciKBPOad0aSzccuFB3YplBJGTIfBkFx46oxH1ZYnAUBzMAgsdp11kQNkb78LLvgPFW36TVCCwiUW/Wn7E4r6SG1OQn8cFWWntgm7EIW0p4qsqG+OdsfX37kafilT+hA601S+oPNxiz5QivvfSOig5O832tmfImYT0g6BN+ZU0J+8yf+l22mgJXtxo3e+M5J5qbCjHXTS49hiI4nFNSL60us0OhlQz0POi7zGzA+guAq4II1JV+SL1SpoBqu1mJQrngyJ0GRsP9qfQrngFRAbh0jBzw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79ac3ca1-7464-4b2e-bec5-08df5134c39b
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:58:37.1192
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1R7gsuGlupVa9obpkcbxo/1nYuCYVA6rcTOOYMgOJqUiEhoPu/LGQ4m46W3U4VnnpqbDrEqc8cX//vlG/nYXC+C64lVm6nb8BDQAUiBDdZs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB924967
X-OriginatorOrg: intel.com

PiBTdWJqZWN0OiBbUEFUQ0hdIG1laTogYnVzLWZpeHVwOiBmaXggZGF0YV9zaXplIGluIE5GQyBp
bnRlcmZhY2UgdmVyc2lvbiByZXF1ZXN0DQo+IA0KPiBtZWlfbmZjX2lmX3ZlcnNpb24oKSBzZXRz
IC5kYXRhX3NpemUgPSAxIGJ1dCBzZW5kcyB0aGUgY29tbWFuZCB3aXRoDQo+IHNpemVvZihjbWQp
LCB3aGljaCBleGNsdWRlcyB0aGUgZmxleGlibGUgYXJyYXkgbWVtYmVyIGRhdGFbXSwgc28gdGhl
DQo+IGZpcm13YXJlIGlzIHRvbGQgdG8gY29uc3VtZSBhIHBheWxvYWQgYnl0ZSB0aGF0IHRoZSBr
ZXJuZWwgbmV2ZXIgc2VuZHMuDQo+IElGX1ZFUlNJT04gY2FycmllcyBubyBwYXlsb2FkLCBzbyBz
ZXQgZGF0YV9zaXplIHRvIDAgdG8gbWF0Y2ggdGhlDQo+IGFjdHVhbCBtZXNzYWdlIGxlbmd0aCwg
YXMgdGhlIHJlcGx5IHNpZGUgYWxyZWFkeSB0cmVhdHMgZGF0YVtdIGFzIHRoZQ0KPiBwYXlsb2Fk
Lg0KPiANCj4gVGhpcyB3YXMgZm91bmQgYnkgc3RhdGljIGFuYWx5c2lzIGFuZCB0aGUgdHJpZ2dl
ciBpcyB0aGVvcmV0aWNhbCwNCj4gc2luY2UgdGhlIGtlcm5lbCBuZXZlciBzZW5kcyB0aGUgZGVj
bGFyZWQgcGF5bG9hZCBieXRlLg0KPiANCg0KVGhlIGFuY2llbnQgZmlybXdhcmUgdGhhdCB1c2Vz
IHRoaXMgY29kZSBzZWVtIHRvIGV4cGVjdCAxIHRoZXJlLg0KTGV0J3MgZG8gbm90IHRvdWNoIHRo
aXMuDQpOQUNLDQoNCi0gLSANClRoYW5rcywNClNhc2hhDQoNCg0KPiBGaXhlczogYjM5OTEwYzJl
MGFjICgibWVpOiBidXM6IHNpbXBsaWZ5IGhvdyB3ZSBidWlsZCBuZmMgYnVzIG5hbWUiKQ0KPiBT
aWduZWQtb2ZmLWJ5OiBIYW9yYW4gV2FuZyA8aGFvcmFud2FuZ3NlY0BnbWFpbC5jb20+DQo+IC0t
LQ0KPiAgZHJpdmVycy9taXNjL21laS9idXMtZml4dXAuYyB8IDIgKy0NCj4gIDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvbWlzYy9tZWkvYnVzLWZpeHVwLmMgYi9kcml2ZXJzL21pc2MvbWVpL2J1cy1maXh1cC5j
DQo+IGluZGV4IGJlYTdhNDdkMjE2ZS4uNTlkYWVkZGVhYjU1IDEwMDY0NA0KPiAtLS0gYS9kcml2
ZXJzL21pc2MvbWVpL2J1cy1maXh1cC5jDQo+ICsrKyBiL2RyaXZlcnMvbWlzYy9tZWkvYnVzLWZp
eHVwLmMNCj4gQEAgLTM3MSw3ICszNzEsNyBAQCBzdGF0aWMgaW50IG1laV9uZmNfaWZfdmVyc2lv
bihzdHJ1Y3QgbWVpX2NsICpjbCwNCj4gIAlzdHJ1Y3QgbWVpX2RldmljZSAqYnVzOw0KPiAgCXN0
cnVjdCBtZWlfbmZjX2NtZCBjbWQgPSB7DQo+ICAJCS5jb21tYW5kID0gTUVJX05GQ19DTURfTUFJ
TlRFTkFOQ0UsDQo+IC0JCS5kYXRhX3NpemUgPSAxLA0KPiArCQkuZGF0YV9zaXplID0gMCwNCj4g
IAkJLnN1Yl9jb21tYW5kID0gTUVJX05GQ19TVUJDTURfSUZfVkVSU0lPTiwNCj4gIAl9Ow0KPiAg
CXN0cnVjdCBtZWlfbmZjX3JlcGx5ICpyZXBseSA9IE5VTEw7DQo=
