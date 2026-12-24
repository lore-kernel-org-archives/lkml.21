Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105579;
	b=jpFOzZP/DmDJJWFNiCcyTweJumxsCvWBcy1qoCfaV4JDKGcmq/+edFhUDf09rTCPh2TE
	 td+rgMq5Xw/5254TwTnjiIacbUCbOOE6J2O9ZgLav2XVQrL+mVWIGBiCcqnsUqzt1wFz5
	 iUUM7d+ib/pWyAosthgq0Zk8YGkE6dwFHDOgOWj/7jXNd271XOLw3Q78I7c65WZ89VWVS
	 9l3l+QLX8lMWrS5EXWoXpvqyZ6fYv0us/f738uASiiMy+tOcVc+0zUfvuZqSRMhHY+leV
	 ZCI/LWBcbjRc+RXWWMkkGgkUF89LBc5F3TLHsk9OcLe2dV0TrrbOZMj6sPUCSRQKJjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105579;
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
	bh=UhCgNzyzH1HxkjQZj3933eD52Z4KMkmUPwz9FW+U0Vg=;
	b=So8NS7EDVyBBwzKU+e1vomv6/V07zgmDqwTGanuZcgh/WfiXcXd6vQm9y/Uo+9t9WjpX
	 LWOJFgwo5P1cz2quoIay18rzaazfjxmEasQDa9JxaVdfCyl88TPDTuXZMWIDSXZ7bME4B
	 z5OXa88DQ9iLKhGnHabzpj9CYJWZsYIZw4GAxJj/HOpCfWUSfEOhCqp/g4EFGhJ41O0/w
	 ox8U3ziZuLZS859AcZu1GpYfIR/hCflZA7FoXUDIX4no1SnyBGG33BBQTLrZnB6K6mRTz
	 ARnHDo+qFl/+cQ1L7l7TchqP9jysSWoRGXDQfmJn/dSlGw8IY8DQPsqlhUYyDdegyrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ud882vU4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967D7606A31A;
	Thu, 24 Dec 2026 09:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ud882vU4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798105579; x=1829641579;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=UhCgNzyzH1HxkjQZj3933eD52Z4KMkmUPwz9FW+U0Vg=;
  b=Ud882vU4uOQokwr5PKZWFQj4+kL/yYFg9kB8NOH+Mh80aphy4lrQT6UX
   QiEgy9NkxtRtwJ5k8C8PvtTFESUw/bpP8rezrEchcLR3z2gj9+C7JmaA3
   qNHKUtEOjAivSvVRMb/qAC0D2MizxVVyc36Udk/rrO8fOftE2VHFvifn/
   ZMkc1Tj4Fwv16YYoSdicp01OGepVAATPh7/0JoZ0lGi4SDPBofkveQ3rJ
   nQOxfiLsWMqBda7gl533CR43spRHue6VtLT1VldDOV1mXRi/zi95Ecm4U
   peR/6HV9QrSu4+DHnPkwz7kOb+unTG2nqf/HxOFSugXopxMdQ42mG5Y9/
   Q==;
X-CSE-ConnectionGUID: KNLiptuURO+2m3Mesoug/A==
X-CSE-MsgGUID: sfne3J9qREaDcuPb+atb3w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7221054"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7221054"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:46:18 -0800
X-CSE-ConnectionGUID: QGwjfGDwShqfjy/oI3QOrw==
X-CSE-MsgGUID: 1di79q5oSa2ObEGKFdqWew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="19655595"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 01:46:18 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 01:46:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 01:46:17 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 01:46:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cy9GXXx5YsvWdmt6kiBmJOOOzw3j63bXbfeC1vFzStMp9CEKpq5P7Zk6nY5vzwQjcqyD8lN8v5aOX7ULLmayBXI9mVy7UtBFs878P1eg7RJJNi0hSdRYQFbuBAx252xSQ/y/UF+N7utRYLVHBu/cXPeWdOoDTfIV9wdtnat3Lc9mCYts6f6K3pG6piMGOLcGP+wbN86/4e+DOKJNqgly+AiJej5L07V3zB1ftlZFK/73IfB4hGIKyRmDoB+Qjruynv/HmszJ7YY1RNGlvVEyZHZSeexSOR9HfpB04CREncy9AUlPMrxi/lrZsTcvIoMnrivCIQlfBB3XwzAtzM6LBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhCgNzyzH1HxkjQZj3933eD52Z4KMkmUPwz9FW+U0Vg=;
 b=fDpz4GZBJlWm1Qc+PFv3efZ1xsxCHvMBoovpumr5TdXhbD3M3o3TscwcyUKlcLfPpBuKq5xPJCHkpuKHvasYiKLfo0p26zwZ+1II/zJMZYsw1FiFXxsU6EZrWQdx/zQ9PlWDnZBXF2gJdENbJq97PoeyzcybqyfYeseFk1bMjTXlbr+DhB59HikH2Geh6zKKVE9iMX+hnmXzt8MhZsIpYCs/phHT+yS+Vn/G9G1kvqL17EkEWhrWIAuBbYMI5epJWi7BOcqfDWgXDDhzFdPeGvBb+4wzalv4v6q8yj0eetDdA2DJD0bVdR29A8t8w5yLaTz6vIP3vrhBYpX/iaf7Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by DS7PR11MB6038.namprd11.prod.outlook.com (2603:10b6:8:75::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Thu, 24 Dec 2026 09:46:01 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:46:00 +0000
From: "Voon, Weifeng" <weifeng.voon@intel.com>
To: Rodolfo Giometti <giometti@enneenne.com>, KhaiWenTan
	<khai.wen.tan@linux.intel.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>
CC: Thomas Gleixner <tglx@kernel.org>, Andy Shevchenko
	<andriy.shevchenko@linux.intel.com>, "Zage, David" <david.zage@intel.com>,
	"Looi, Hong Aun" <hong.aun.looi@intel.com>, "Hall, Christopher S"
	<christopher.s.hall@intel.com>, "Tan, Khai Wen" <khai.wen.tan@intel.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Subject: RE: [PATCH 4/4] pps: clients: add Intel TIO PPS capture
Thread-Topic: [PATCH 4/4] pps: clients: add Intel TIO PPS capture
Thread-Index: AQHdgjzKhFGPCfjlLkGV1ijGDFvh+bdnVyeAgAMXuQCAAHxUgIABIELA
Date: Thu, 24 Dec 2026 09:46:00 +0000
Message-ID: <LVWPR11MB988367D2FFB7FB11C35235AF8826A@LVWPR11MB9883.namprd11.prod.outlook.com>
References: <20261202172254.1188109-1-khai.wen.tan@linux.intel.com>
 <20261202172254.1188109-5-khai.wen.tan@linux.intel.com>
 <364ad34a-0785-4b84-85c1-9cc3a881cdb6@enneenne.com>
 <a82077b0-1da1-45a8-8b97-5ee9feffb720@linux.intel.com>
 <bb9dbbf0-73c0-44b5-b42c-b520b7720f51@enneenne.com>
In-Reply-To: <bb9dbbf0-73c0-44b5-b42c-b520b7720f51@enneenne.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|DS7PR11MB6038:EE_
x-ms-office365-filtering-correlation-id: a1f4612d-687f-4060-aba8-08df61a2b7dd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|56012099006|5023799004|11063799006|4143699003|6133799003|3023799007|38070700021|18002099003|22082099003|261028144727099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: xe922cfZHnwkgz5nJ1mvS4IKfAVgCMK8bRLX4TSV4oBZ5iyGmeZYHfKRtNXFs9BUaMRkFPxsUWzW/Bny4iGtZUJbdWjO+MkCHHSnZNhHadcCDyzrXHYyvKjyz2QyPFryy6PKqV/Dl0NPUSCte27UslHiSKV5UEg4C8YX1+GmdlcGUj2ZzSSegfp22QjrGOlSUdPV4bKlUVESE585/nHpISeE/y+c7MINDH9RUHopXX+oMJyLi0oa7J49nP36slrm84mgyd6p/+zY6dd70HZK302w9QTndMSVyPOL9nE+JOpUh6AkikTwLPora0GY+jSbT9sZ9jOLclT588HruN+1vsdhKtwPkpAVyKbU3RLYaYomzd8OjQ1f9RtqAGpznZNrH/uuvp+EfAjRLWerhlKH+zf2zCClprmL3CUjzJAijRIgM39IcduUKZe5hdCElKTjvCE6sQVYQcAs8bCGf4nFwZbydvWZsGX9OEo7csLsGvNAGDSsidQL+ojwwudG/Q/38k/brwmH1yAwH2/9eV/B0p822G0E4WeJ4smcdfko7kEy35sW88Y7x6GSMneU6LqmNdua1A0T2k/sHvE4BNKqehEr/LBnhLBqEVyD5zEEQngT+bMxNhyyvq1ma++W2tvjx0EW3zSuAX8rCJ/r4wxQO7fYbm1L50yoe5lDZUmoRAbKmtkNxEN3ZdRC5JwyhQxO0MeEUUlqeMf4suOZDpglrHXL5E7bXzjk8WpDs/vn9MI=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVWPR11MB9883.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NXVrM2xzMmlnSWl4Q0QrdHJMMS9yYllPQXhPUGNEK05GVlZCMndJc3Q5b2Fl?=
 =?utf-8?B?ZzlqQW5iWk1HS0lIWnhUUVdpQXlFVThsUkRzL3JPeWFXZTB6MG5ZR3IrTStX?=
 =?utf-8?B?alhrTXVvT1VmSXBxWUtEVkh0ekJLNkpBWE1wRHNsVlkzV01hb2xxS21YNFpu?=
 =?utf-8?B?Q2pSQ2xxbTlxV2hQTWd5REhCRlRPWUYzZ1lNazlnR1ZjMWt6bjZCc0JmS3l6?=
 =?utf-8?B?a05NV21aODhKQXJnWklHVDhiamZkT0pSSUJ4eEZCZmJCcXBxTHlrdVlTRHI4?=
 =?utf-8?B?UFRieTRCMUo4SmhqVmcyT0k1ZzUwdHhnYTNTcHN6cVJER2JwU1ZCc0FaVVNQ?=
 =?utf-8?B?U0xPTjY1ODVwTzl3S1c2S0E0d2NOdSt3QjM4NDhVM3RYcXdSWGh0NlM1WUp0?=
 =?utf-8?B?WTlSdjdxVGhaL0RVYkMra1RuKzRjSUNreExab3hlQ0l2NC9qSTRSejZndGRJ?=
 =?utf-8?B?TmFiYWprOWYrT1JKU2F3MmZFbHlvYkZkam50NVNza1k0RjJ6NUNHUnAzRnJx?=
 =?utf-8?B?Z2FiR1kwVXc1aWdjaFFYS2NhZEpoenlsTHJNYmlxL3M2TzQ0VlQ4QW1RMU01?=
 =?utf-8?B?RjdDMjZvejJ1RGN0N0g0SzYwRXBqRkgrVXA0bHo1UTZPYzRNSFBjcStENzZS?=
 =?utf-8?B?WFpSMXY5ZEUybXdvQmFuMGN2dTV5b1BWYmVLT3ltQzFCcnpWSGN0MEZPcnk1?=
 =?utf-8?B?SXFCNEJWenBndDhpVFFPdXcyV3VrbUJGbE5iSnlwSWwzaFdxcVhBaW50UzIr?=
 =?utf-8?B?ZUVsSi9YeWFJeDk1OEpOOWdGMG1hOEhmSmZZYmdtU0lHdmpPZkNnQnFDTXRy?=
 =?utf-8?B?MWNFRU5Wdi9laWgwdlJnL3dIQ0NsYU1sUFhCQTJvWWdhdU5iS3QvUzVSWjFO?=
 =?utf-8?B?MFlHSllhYzN0eStuKzh5ZDdrWGlaVHpRUk13YWVVZW9Vd0lZV3JUWVBocGpo?=
 =?utf-8?B?MWM4RGhNSHVEMHRaakJvNmhNTFR1QVB4em5qbHNRUmpaMW41L0w4MkZHRHF0?=
 =?utf-8?B?azBBNkUrUjJKVUlsRlROZTRCNkJERmh4bXRaQWhCa05WK3A2cEJaR09TUjZ0?=
 =?utf-8?B?VnJoWjluaGd3ZTNFNHRpTXJOQVR2THV5MGR0RC8yR3RrNXp1NkxmNTdhOTF3?=
 =?utf-8?B?d1poM1dxU0ZuajFhek9FVUN6UGtZbVI3TVpjRmRtSlBhTFlobkw0SFNYcVZH?=
 =?utf-8?B?c2xwN1ZoZ1dqN2MvdkRZUDF4Yk9vVUlUUmt3cm80SUU0SGFxcUhLdGFBZzE3?=
 =?utf-8?B?cG1jSFFPNFVxdXF6VDFCTk5rbFF3UHlKSS8zbTFJOGtDWnRGMzBqK0NRcmNM?=
 =?utf-8?B?ZkE4Wkk5ZzRMOTlLUmpuemhrRXd2QUpCOHZSRzNiU2k1UENtaFZEV2VTYmMr?=
 =?utf-8?B?bG9WREZiVkFQRVlSZEtVOEJtdEhvT1owV0pHeFlDak92NTR5ajkzOUswai8y?=
 =?utf-8?B?SVNJTUxJT1ppdUN2aGN6WlZoeGk5SkFUUDhSa0xZdXJUZi8xOWF3YzJCZUJP?=
 =?utf-8?B?WVhaMFRWOENkN0NWVlFMdUVmK1RVaDVrSTFSVXFEa2Z4VGtOSlRVR1l6VU1F?=
 =?utf-8?B?ZGVEeUwvRmFRWGEvQVNyYVlIN21tbGhJMmFXa0VCR2JxODJuQUNtYmVPeDBY?=
 =?utf-8?B?SWhTcVJyZlNHNUZWVExDTGMvY3lpZUxUS2JmTXpFc2VLbDZtY3l4eEUxaGtZ?=
 =?utf-8?B?QmRJRDBRbE5UVWpjVW16NTlWaHF1VHRsN213MndsSUprVHd4QVlqd2VBenpa?=
 =?utf-8?B?LytzZ1c4QURnaUNQTVdpT0ZoeERTS3lUUmttNVluTUtxbnUvK3BSOG1vTXZP?=
 =?utf-8?B?cEExYzU4My9uOG40US9YdHJ5NEU2TjF6aVpVdEFwL2tMK21YTXYrYXIyZ0g2?=
 =?utf-8?B?ZU1Xa1BkTTRqMjBwdE5yS3hTR1Rxa1pNQ25CZytmTThTb0p6cnVaRkhmTDA3?=
 =?utf-8?B?bXhVbS94U0RWVFN2K1BvbVYyOFNuTjN4cWhacE1JSDZjSVZsanJEV0VLbWxU?=
 =?utf-8?B?ZUNnTWNub0RSalM0Y243ak50Qk9wUmwxdWh1bnRVSHJKdkNYdkVtR25ZTWEv?=
 =?utf-8?B?RnEvQ0dLaTFTL1BaYTgwVDFnLytadXBuNFh6dG5scGtPUE5PU2tKQnFOSUh6?=
 =?utf-8?B?RDlXMXBxOXkxMks4VlRLdUtKM0V2dVRlNVpOKzVzcUFlNENWeXNBbUpJaFhz?=
 =?utf-8?B?eWJpSmlXbUFISHBycFdjempnOU9DNzRuY25vYVZET0hIK3NXbE1VcGRLOWRk?=
 =?utf-8?B?cmoxTjlqUTBPTDVTa2hqZ3BIaWJLTjVHRC9uYjFmSS82Z0pCbXAvbFV5empZ?=
 =?utf-8?B?WU1UL1hvWHN5VTNObWM2RnBlZTJwMzA1TE5Vb1RoUlVlUmt0dlJ1QT09?=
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
X-Exchange-RoutingPolicyChecked: mCvNP15nYITCZD0FaeAFUMz0dJaJ+XbdtV1tNBuQsQ1tvjUnrH5oQzxBiYrWM860Sdta6VnsmANONizrRS9gS0Dv90mbmfXmdzK/vtM9PLE0zJ3cfoya9w73GYleRi1gWTnfnqwTMxDPZyltkLRCdC05mgxYevOBsYWKnCMSaePNQH5DumqPBCN2O7t+5HAobzTwE3p+edQG9JzI5efORzd1/Qsg0MndiUrv1VkphX/Unee1EVCxSs8Y8UoeINrVBXHQCGZWvBsb5IPRQRxLT8pdY+knlchcbVI18nC80Q+0PTONLFclI+nFkFhFUKp0LWfUHkpLyJP7biGjXyGoMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a1f4612d-687f-4060-aba8-08df61a2b7dd
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 09:46:00.7108
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: iuIi7cIKZECHr2xL8WfKGP+pM57oXcFc46D7XgNi1yvQ6ijJ8lpCxb2i0VvV+LyXXuSx9p4ja4/Dcyki7gZBiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6038
X-OriginatorOrg: intel.com

PiA+IFRoZSBUSU8gcGluIGlzIGV4cG9zZWQgYXMgYSBiaWRpcmVjdGlvbmFsIGludGVyZmFjZSwg
d2Ugd291bGQgbGlrZSB0byBwcmVzZXJ2ZQ0KPiB0aGUgZmxleGliaWxpdHkgdG8gY29uZmlndXJl
IGl0cyByb2xlIGF0IHJ1bnRpbWUuDQo+ID4NCj4gPiBXb3VsZCBpdCBiZSBhY2NlcHRhYmxlIHRv
IHJldGFpbiBjYXB0dXJlX2VuYWJsZSB0byBzdXBwb3J0IHN1Y2ggdXNlIGNhc2VzPw0KPiANCj4g
RG8geW91IGhhdmUgYSByZWFsIHVzZSBjYXNlIGZvciB0aGlzPyBUaGUgcm9sZSBkZXBlbmRzIG9u
IHdoYXQgaXMgd2lyZWQgdG8gdGhlDQo+IHBpbjogaWYgaXQgaXMgYSBHUFMsIHdvdWxkbid0IGVu
YWJsaW5nIHRoZSBnZW5lcmF0b3IgcHV0IHR3byBvdXRwdXRzIG9uZSBhZ2FpbnN0DQo+IHRoZSBv
dGhlcj8NCj4gDQo+IEknZCBwcmVmZXIgdGhlIHJvbGUgZnJvbSB0aGUgZmlybXdhcmUsIHdpdGgg
dGhlIGdlbmVyYXRvciBhcyBkZWZhdWx0IHNvIG5vdGhpbmcNCj4gY2hhbmdlcyBvbiBjdXJyZW50
IHN5c3RlbXMuIEFuZCBpZiBzb21lYm9keSBuZWVkcyB0byBzd2FwIGl0IGF0IHJ1bnRpbWUsDQo+
IHdvdWxkbid0IHVuYmluZGluZyBvbmUgZHJpdmVyIGFuZCBiaW5kaW5nIHRoZSBvdGhlciBiZSBl
bm91Z2gsIHdpdGhvdXQgYSBuZXcNCj4gYXR0cmlidXRlPw0KPiANClRoYW5rcyBmb3IgeW91ciBm
ZWVkYmFjay4gV2UgY3VycmVudGx5IGRvIG5vdCBoYXZlIGEgY29uY3JldGUgdXNlDQpjYXNlIGZv
ciBydW50aW1lIHN3aXRjaGluZyBiZXR3ZWVuIFBQUyBnZW5lcmF0aW9uIGFuZCBjYXB0dXJlLCBh
bmQNCnRoZXJlIGlzIG5vIGZpcm13YXJlIGludm9sdmVkIGFuZCBoZW5jZSB0aGVyZSBhcmUgbm8g
ZmlybXdhcmUgcHJvcGVydHkNCnNwZWNpZnlpbmcgdGhlIFRJTyBwaW4gZGlyZWN0aW9uLg0KT3Vy
IHNoYXJlZCBUSU8gZHJpdmVyIGNyZWF0ZXMgc2VwYXJhdGUgZ2VuZXJhdG9yIGFuZCBjbGllbnQg
YXV4aWxpYXJ5DQpkZXZpY2VzLiBXZSBjb3VsZCB1c2UgdGhlIGV4aXN0aW5nIGF1eGlsaWFyeSBk
cml2ZXIgYmluZC91bmJpbmQNCmludGVyZmFjZSB0byBzZWxlY3QgdGhlIHJvbGU6IHVuYmluZCB0
aGUgZ2VuZXJhdG9yIGFuZCBiaW5kIHRoZSBjbGllbnQNCmZvciBQUFMgY2FwdHVyZSwgb3Igdmlj
ZSB2ZXJzYS4gVGhlIGNsaWVudCB3b3VsZCBzdGFydCBjYXB0dXJlIGR1cmluZw0KcHJvYmUgYW5k
IHJlbGVhc2UgdGhlIHBpbiBkdXJpbmcgcmVtb3ZlLCBhbGxvd2luZyB1cyB0byBkcm9wDQpjYXB0
dXJlX2VuYWJsZS4NCldlIHdvdWxkIG5lZWQgdG8gZW5zdXJlIHRoYXQgZ2VuZXJhdGlvbiByZW1h
aW5zIHRoZSBkZWZhdWx0IGFuZCB0aGF0DQp0aGUgY2xpZW50IGRvZXMgbm90IGF1dG9tYXRpY2Fs
bHkgY2xhaW0gdGhlIHBpbiBhdCBib290LiBXb3VsZCB0aGlzDQphcHByb2FjaCBiZSBhY2NlcHRh
YmxlPw0KDQpXZWlmZW5nDQoNCj4gW3NuaXBdDQo+IA0KPiA+IEhvd2V2ZXIsIHRoZSBUSU8gaGFy
ZHdhcmUgc3VwcG9ydHMgcnVudGltZSBjb25maWd1cmF0aW9uIG9mIHRoZSBwaHlzaWNhbA0KPiBl
ZGdlIHVzZWQgZm9yIHRpbWVzdGFtcGluZy4gV2Ugd291bGQgdGhlcmVmb3JlIGxpa2UgdG8gcmV0
YWluIHRoZSBjYXB0dXJlX2VkZ2UNCj4gYXR0cmlidXRlIHNvbGVseSBmb3IgY29uZmlndXJpbmcg
dGhlIGhhcmR3YXJlIGVkZ2Utc2VsZWN0aW9uIHJlZ2lzdGVyLA0KPiBpbmRlcGVuZGVudGx5IG9m
IHRoZSBsb2dpY2FsIFBQUyBldmVudCB0eXBlLg0KPiA+DQo+ID4gQXMgUFBTX1NFVFBBUkFNUyBk
b2VzIG5vdCBjdXJyZW50bHkgcHJvcGFnYXRlIHRoZSByZXF1ZXN0ZWQgY2FwdHVyZSBtb2RlDQo+
IHRvIHRoZSB1bmRlcmx5aW5nIGhhcmR3YXJlLCBpdCBjYW5ub3QgZGlyZWN0bHkgY29uZmlndXJl
IHRoZSBwaHlzaWNhbCBlZGdlDQo+IHNlbGVjdGlvbi4NCj4gPg0KPiA+IFdoYXQgaXMgeW91ciB0
aG91Z2h0IG9uIHRoaXM/DQo+IA0KPiBZb3UgYXJlIHJpZ2h0IGFib3V0IFBQU19TRVRQQVJBTVMs
IGJ1dCB0aGUgZWRnZSBpcyBzdGlsbCBhIHByb3BlcnR5IG9mIHRoZQ0KPiBib2FyZDogY2FuJ3Qg
eW91IHJlYWQgYXNzZXJ0LWZhbGxpbmctZWRnZSBhdCBwcm9iZSB3aXRoDQo+IGRldmljZV9wcm9w
ZXJ0eV9yZWFkX2Jvb2woKSwgYXMgcHBzLWdwaW8gZG9lcz8NCj4gDQoNCldlIGFncmVlIHRoYXQg
d2Ugc2hvdWxkIGF2b2lkIGludHJvZHVjaW5nIGEgbmV3IGBjYXB0dXJlX2VkZ2VgIHN5c2ZzIGF0
dHJpYnV0ZS4NCldlIHdpbGwgZXhwbG9yZSB1c2luZyBgZGV2aWNlX3Byb3BlcnR5X3JlYWRfYm9v
bCgpYCB0byByZWFkIGBhc3NlcnQtZmFsbGluZy1lZGdlYA0KZHVyaW5nIHByb2JlLCBhcyB5b3Ug
c3VnZ2VzdGVkLg0KT3VyIGNvbmNlcm4gaXMgdGhhdCBUSU8gY3VycmVudGx5IGhhcyBubyBmaXJt
d2FyZS1wcm92aWRlZCBwb2xhcml0eSBjb25maWd1cmF0aW9uLA0Kc28gdGhlcmUgaXMgbm8gZXhp
c3RpbmcgZGV2aWNlIHByb3BlcnR5IGZvciB0aGUgZHJpdmVyIHRvIHJlYWQuIFdlIGFyZSBjb25z
aWRlcmluZw0KYSBzb2Z0d2FyZSBub2RlLCBidXQgd291bGQgc3RpbGwgbmVlZCBhIHNvdXJjZSBm
b3IgdGhlIGJvYXJkLXNwZWNpZmljIHZhbHVlLg0KDQpXZWlmZW5nDQo=
