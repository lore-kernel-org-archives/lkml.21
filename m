Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796778785;
	b=Dtz8tFNNXYdbTpPFg1GXE69pHeBoKyEYvm/T5EJFm/d1Ga5bPg1bFMzgT30sEsI10Tl2
	 2EPDa/IlDkYNzMc6TyLzHOhddsZQtgMaCG+J1H/2xny3jA533v1Fogd0YveVghpWHFeJw
	 GQnADj7XE3deJve4s04Tv1MNla2mrVZcPMzcB6YvK1fJ9feVFyg8VrXaMW8StIZZf3Kl1
	 z3a93gootQry91aR/ltu17rt7L9EV27lktIIErccU5HZ5b0u8yRBoXDRFjsr8mJLOkII2
	 wleU5DMf5NxNS7yiuVQuZfUpG7iYbL2mDS+/2S2B/ORlQNfWalrApZCvVtZe1Z6lTiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778785;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=AGOV/ARuJwGDzCD70RyA83XgzaUNHxfL2gIxx4buw6U=;
	b=FDSO1wtomiTh9NZi7O4UnCAzP6g+qLajRT45Vno6lKTXkO+8WYCHM3jWuHQ5EtfyRmkC
	 3OpZXdkYmqArLdLtI7Q+Hia8pEMMFoPnM4lWkqyXXsKC46OvtuLrDONIjvPOd8vkZqkBA
	 a9ttL+XaeFU0LCLx8Ow0PTy8LWG1bXoTNJ69mN1H9gfRAT6gsmuN1ZIIz5oJ7yc4lElw0
	 HSeLCYFVA5PTA3JgWXImIzPRuqsYTIwPKCsb1NdY/Ck2MYX6+45KeFwPa8LZvVfboAKe6
	 Oiradl3iJlxzd0uv8jrUwQPQNHzdqBMUq8h9IjtrBW4j+Cx3oKrJYmvgA5979IKC88A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XgIYVvk7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C720606A320;
	Wed,  9 Dec 2026 01:13:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C720606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XgIYVvk7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796778788; x=1828314788;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=AGOV/ARuJwGDzCD70RyA83XgzaUNHxfL2gIxx4buw6U=;
  b=XgIYVvk7EwInnq5+VAz+8ZrNQ7+oVQO3dOqQ3JzBYf/ArHn2FRGOh3xB
   PSG3RGj0h8scZ8iHVkei3DyDyleMuqIQQ5Y/+Y+KxetfZ6PEQRoqJPShb
   D8o9BOj1Le+Cr1E1inMylNC+cAcdBfFwkn1qjHfeg7EzqZoHCq9vZEw6F
   ww9ECn0Nv7uBSBURAGXz8tqSvY9GlYjbduczTvV9vpp/MUWjHYBNtT1SW
   8Q+akZ+ttCv6FXRMwDXXoonjc0pgecfFzSe8PnP0GY/f3M29BOxnAVrkK
   z1c6lvlYPLdPUly0cuNxI4dKkguWwWfGlFtKojrkv47Rk/qu638/zFt83
   Q==;
X-CSE-ConnectionGUID: AabfDSVSRLmKgd0tsJbgMQ==
X-CSE-MsgGUID: UIpzVCxjSVKeMzYAV9guAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5747392"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5747392"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:13:07 -0800
X-CSE-ConnectionGUID: dRGrki9cQd6Eg61AU1TIcg==
X-CSE-MsgGUID: pKSKk7kQRD2aXxlB7BToHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17098681"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 17:13:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:13:04 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 17:13:04 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.19) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 17:13:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hrmYyyuzl3CFZRLt7Gf5B+MPdW+6a4xa6GFjuCurapMZYorquyXPtZjZDaWAPdob2yMnPnXvoLCa7kr21wZjENo13GTs//kOcIH7iW98tH3nU14DLqp9/ox/ct8EI5yLE9cPFDS3/H3K7mDE56jKpWiMGTPGdjFapy2xe5ZwuzHKCjqMYiCVJsNYCMWx08HcZ0uxVFWOXpw9TxoPd1Sb8IYFuXACwjyD/GBR9im2fsfdmwJ0zusX+xSSF/oDSzJTueEW4keI5YSBAvrG/wbumvnGE+mLuti5RTDthUfpLnHum7PbEua6zE08F6x3778/0K9cpoaHLIhULf09J3IhiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AGOV/ARuJwGDzCD70RyA83XgzaUNHxfL2gIxx4buw6U=;
 b=DV47BJovIjpqwhWRHR6CeSAIP+HqqZcIS06TqmduMdvcZj7suk2JzDRatoVCxg6T7iz0zRTWHf+yJcAB9CurYRf9uwTykuzFFtY7e4JPvs+i71TVAJYvx5mPJ5G3u3gsfXnjIj4Yaxnefn1euBU1mBUhgRLvYOlCZPQez44nd6FqgbrxMiNmOdV08JYwuUzCWgiBMT67Xm44EPwKKLTMLV1APfA/NokTKtGXZJ6NnsnHmryR1sZ2JaQQUVJWkDMdVKqCXN+Ak8jfsJCqEnl+HAFXKVewSDLEUpST7qMwJjqeJG9RD63jWkydi22XGviLlDX1m5/ouzJ6kYyg9zQW9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH6PR11MB242266.namprd11.prod.outlook.com (2603:10b6:510:3dc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 01:13:01 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 01:13:01 +0000
Message-ID: <5a9036d4-cfba-4b48-963c-8e39ace84151@intel.com>
Date: Tue, 8 Dec 2026 17:12:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 7/8] fs/resctrl: Mark an RMID dirty without arming the
 limbo handler
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-8-ruanjinjie@huawei.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <20261208120853.4042454-8-ruanjinjie@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0199.namprd03.prod.outlook.com
 (2603:10b6:303:b8::24) To SJ2PR11MB8370.namprd11.prod.outlook.com
 (2603:10b6:a03:540::20)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH6PR11MB242266:EE_
X-MS-Office365-Filtering-Correlation-Id: 5cb7b362-a0d2-43f3-07fd-08df55919174
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|22082099003|18002099003|921020|261028144727099003|10067099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261021123027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: XBz66T1l9XoGTbF3de7YbzKiGgAeAL/+Pu1HQCKzQGUrvsUaxGqjyQvPOpra7xsq6uWgkZSFAx7z07xTNShb/icQFVjGIU/AnC7iTC3UnNOBVG+tn/zfTJY4C+AEDuLKJ/IA4AsQ8mWOO4ijhjkfJtlFlqkhDRrEaHHRp4prwqFX1yueJRJbFy0oY1qxN96dHpLhVyzAdVoqOad3pY8jhhoaG5c29ffRdg/xBDz6NgONln7ySHL1+ncoMO/0Swr/xF0SHw5zArOY+7LpTmD+iWeLV/LUHP9/oSd7mWK1S/n5wwZXbpFAmRU7eDHOzQTLccxN27+daBeLEJ82AU4DSN0P9LcZDMr3GDFTwa/Aebh1wmS74LvFxE1+arxIVDYRDNozOCUS3feGe4eyBzaEzGhXwmccKDmSmtCDhs6zLhSjo110aouZrnkPIixIUTgyr255p7xw+WhuYk2N6U4TTWZEuNsW8picv8CeBTXGB6fpFaoNGvDVbmWvUPx7kd5glZL7fidSnYNQ4Tze5jfW+UMdUbG0LNQBh4Ui2w2kgF3A2wBhfqpY4WEzHJd8kqSLeTmaQNnhXCfYASYNy4wUM+S1YVG1ONC8JPvsO3Czb9QTmivI6ZZcslte1yhnkAiagxT59tc48uJurymtpTHvl2blfLmDebWUyZrXPM0Ho30BvB+ayQ1/YChyCYyjW09dP+vZQzXYg/na/QIfm15Xow==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261021123027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3ZXd3FBaDZsZ005SGtoYXErV0ZDeUNuWDl6bXlxbUFwQUgrY1pjZVVEVnZv?=
 =?utf-8?B?OUpqL2NveEFUS29YSDFlL2d2L0dxVU9SalZBVWJlWi84SkNoNlYxYkdYYkVU?=
 =?utf-8?B?SlFzZ3QrbGt1aG5uWCtoNHlKTFFEQXJIazBTaS9wMk10ZXpjWlF3MUNNVi9D?=
 =?utf-8?B?bVRKa0hnZTFUdUk5dTluWWdBU1ZRTzBFNFlQMDZQRFBkdkprenBaV0ZPVXpi?=
 =?utf-8?B?czVoU3FKVUkvS1JCSTJpcnF1UkJtdFJwUU9OZE40S2VFd2xPOWtzaGNYRnNs?=
 =?utf-8?B?R3BWM1o0UVdhbHN2SHhST0RmL0UyL2VSaldGZ1Vja2VxY1lxRDIzQlRBcHBR?=
 =?utf-8?B?L3I4YVFkdHJHV2hTbjdacmtVQ25hREMxNlZlYnlzZnlXMXlCVkhIb2lkOG9I?=
 =?utf-8?B?MEV5ZnhDRkE0OUQ2eG1JWHB4cXNLS3FsNklrV205cDZoQjNtaHJ6cEpGOUZM?=
 =?utf-8?B?TE9rMEljVkVNTUtSZ1hzWFA4VUdQcDJHTElSSmJFVWNTUnlWcXhUaHcyWGRp?=
 =?utf-8?B?eHVNSWpFWTdDRVNmbjdJdHI4ZUJCNE9hZDNpUFNSVzgrYitOOSs0ZkNkc2ZM?=
 =?utf-8?B?QnBBRVFTdnVFZFpQVjluYTJ3OVZNVkQ1blpySjF3eTNWdTBrZXcxaFRPN1F6?=
 =?utf-8?B?MmYwN3J1NERvaDIvdXFMY040Q09JazNTbXgwWHdoczVYbytxWEdXTlNGTlFS?=
 =?utf-8?B?a3JVNlc2M04vME1BYUhISEcrMjZkdFpIaTBQTVRRMzZxUXg0ODl4YUtRbTB3?=
 =?utf-8?B?bXRlZnlnKzNSL1AxMDlEbFgxMDBIcHV1eDNNZlo5RmdsV2ZPVHdzSCtmSFNr?=
 =?utf-8?B?dGVyTUhqWEdiY1YxZ0l0Uldnd2MvcHRiV2RuK2dHdkh1QUllc3RQVFQ1ZWRC?=
 =?utf-8?B?bG54V2tBSTE5SEt0WUFpOVpTajBnU254ZGltc3RJOW1BWW0ybitTL2hxcGZ3?=
 =?utf-8?B?Qm5KL2dJVUVSM2V2RW5IbXJhRDRKNHFNaHJiOTRCK1NpWWxucDJPS2U1MkQ5?=
 =?utf-8?B?dUxwU205ZEZtRWYyUGVGRlVBQWRwNUxvaHdQYWhFWjVWSWhTV1NmckZYWlMz?=
 =?utf-8?B?aUxtK0xkRlBSZVJwTnlYMTRzZXY4cGw2TlhlbWdnWmQvdlZLOWhmK2cvSlFR?=
 =?utf-8?B?S2ZhMk9HTGxEaFJKSi9VUUJFWkF3L3RCanQxbTdBVmZkVitLK2xkYU1yUVkr?=
 =?utf-8?B?MHYyMGVOYjVEZ2JsUkF3VDJWbjhDdTlVNmRGa0EwNmhzVmVuWnZDcFVRS2kv?=
 =?utf-8?B?d0tTYmFNTHF4Nk5hUGtORjJKbXFHbEZ5SmdNS1pyT0N0eXZyZk9MTmxWUjVn?=
 =?utf-8?B?TWhNSU9zRTZQMWV1b2NrYlIvcjdlVWljY2UwL0VIRnQxOXFPR1R0emFXZENQ?=
 =?utf-8?B?OHVRSXp2SW9nQXlVRDcwczI0SWVnRDhpK2E4UXZ2TDd6b1RVTzR6dVVxblpG?=
 =?utf-8?B?WFNpejJmRjg3dW1uaGpBNWhSOHpRWVVnc0QrWlNZYllKZGhtL0NneDlMOFI4?=
 =?utf-8?B?bm94bHh0dFRmRndlZE5nbXJSN2g0TkZjMkhPeDBaVlZsSUdsUmFoa01za0lt?=
 =?utf-8?B?M2RtWjdzVWRMV2gwMTFOODFUcVRtbGovbm9XRDhBUTlEdTd0TDVsYkp6QWdU?=
 =?utf-8?B?b0o0bWhOWk5BYldCWElZMWVrdy80ZW1ScjdQZzhnTEwzY1hpUzQvMVFBdGw5?=
 =?utf-8?B?Y3hjSTlsSzdWQTVlazR4VkhjMC9PQXlDckxtc2NHZjg3Z1pHeTc2M2hYWTJE?=
 =?utf-8?B?U04xb1oxcmovT2x4dUhzUENkT1k3MS9FMnVLc0FPUDdSREtOKzkwQy9QdXZ6?=
 =?utf-8?B?VXZtaW1kQW1sbDU0L1lZMlQxWlBkSGJ4c0JRVUxRVjl3SGlsdS9kajNwZkdh?=
 =?utf-8?B?U3p3M0d5UTRnbmNIb1dVblhEU0pDd3BNbkxpSFBqeEV3b3ZWNFBXSFVBTE8r?=
 =?utf-8?B?VVplanN1RzRBTkJuRjlWNDlUVGIvVlFRVnlFVEtUU2VzL2RmZkxnaVNOejlH?=
 =?utf-8?B?TW1PVHBkeVFpbEQ5MFFsZkh6dmV6Q2dER2ZnUVpBeUlqODM0UnFNVW5QUUdJ?=
 =?utf-8?B?d0xjajV0disyaXlUN0lhb0tQME43aVB6UDEraHV5V1RzNTkyYVRHVExJUXJr?=
 =?utf-8?B?Wmtqdjd1K2xDekVGVXN5QnNVYU9CZkF2WS9VOFNwSzZWV2NxUDQ1N0VZUHlz?=
 =?utf-8?B?amtNQzQvWUlVcjVFN0ZnakJ5NTVCZXpjQ3pzNlh1NzlveEg5KzhxenJzUFBz?=
 =?utf-8?B?UkVUOXdqN3VWUWV1dDlTSFllRDZrdjB2amwvUEVWUXB2L2NRdm80Y2F4L0hJ?=
 =?utf-8?B?Z3JMbVoyalEzQ1BXK3pFaXVObVA4QnJIUVZYcFZhUG96STR1VHdBdGpWYklH?=
 =?utf-8?Q?2HZjPyu//DBbj6dA=3D?=
X-Exchange-RoutingPolicyChecked: C4SHI6wuJSHPy+2iCOU9oG7r8FUvrtVmGSe5Ogz4qyufHawS79zYxGTY4JCZCEKSSul35oMIA1HWRQnQ1BUppJoonpGRGpHxRSQNVN5YxDTXYo24gOBO/CmHjeBSsUEEEg9wnpGjARwCnXagCun8ITOBEx4tdRPjaTawo5ipkIHeQW51n/2TY3yADe7ZZ1cWDtp2IOFsfYnyD2zaJPvrzH5FCu+pcBfwKZp4T+4ytsTYz7Grtl1v4SPrj99zvbkD61oL+0XL073Z2IJ71ikOCBNMVi0ZXvGKDkZW+X33OnlCopsUPiTTObS1TyqcG0hVs7pWlBMXnyTbs6hc81hXQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5cb7b362-a0d2-43f3-07fd-08df55919174
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 01:13:01.0191
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i6KWgK5PoPGc8grdY1ili89EmgSVg9Sp6givRLjenowWwKfGGzqmIdQ+nO1QG+03XaAjVI8n3pPkuf17HRubiOHMnHEJhM+9OqniqET3VAA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH6PR11MB242266
X-OriginatorOrg: intel.com

Hi Jinjie,

The subject does not look accurate since this still arms the limbo handler, no?

On 12/8/26 4:08 AM, Jinjie Ruan wrote:
> add_rmid_to_limbo() marks the RMID dirty in every domain and arms the
> limbo worker on each domain that had no busy RMID. A later change needs

Please avoid "A later change" in changelogs since it requires the ordering
of the patch series for interpretation and once these patches are merged
they may change order if backported.

> to mark every RMID dirty without arming the worker, since it restarts
> the handler itself.
> 
> Split limbo_add_entry() out of add_rmid_to_limbo(), symmetric with
> limbo_release_entry(), and leave arming the worker to add_rmid_to_limbo().

limbo_add_entry() pairs with limbo_release_entry() in the counters it
updates, but it is not symmetric with it: limbo_release_entry() moves
one entry to the free list, while limbo_add_entry() marks busy bits in
every domain and takes the entry off no list.

Example changelog, please improve:
    fs/resctrl: Separate marking an RMID busy from arming the limbo handler

    add_rmid_to_limbo() puts a freed RMID in limbo by marking it busy in
    every monitor domain. It also starts the limbo handler a second later
    on each domain that had no RMID in limbo yet to give the occupancy of
    a freshly freed RMID time to drop.

    Putting many RMIDs in limbo at once, such as every RMID when a mount
    changes the CDP state, needs them marked busy without starting the
    limbo handler for each one. When they are all in place the handler can
    be started once, without that delay. add_rmid_to_limbo() always does both.

    Split marking an RMID busy out of add_rmid_to_limbo() into
    limbo_add_entry(), in preparation for that. Leave starting the
    handler in add_rmid_to_limbo() so that freeing an RMID behaves as
    before.

The patch looks good to me.

Reinette
