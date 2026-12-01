Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132222;
	b=JBGLt/C92Wj/n4eVu33NWwuYt7GoNW/9r5GhEIqlBgKq+Atv4lv7yCINPaCZsJO039e/
	 OHOqdhBbg97PfPzc4Ad4c1Foy9IktFh06YHTMVEUKOfrG5V/Nsu55WuRcBGBGrwnkLNJR
	 cwM22bGCXfhTI6f8kUOh2i8/T/GqgM4/Hbdv6xhHXj2qkdmw+f4Y/JgQgDSdloDD6eEzp
	 qierkl9SuUSaNbwLRoADhD69q0wUjLgYUXPtizYt4sZFdd9Ad2tFp7ZIq4HBLerYUw/7z
	 kGhFBOFkMJwWd/Wp7vmW6eoAe3rQ04ssHDbzjokWMCQBG7b1SXBQYjqgVVnAGLhApRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132222;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=evfhHwBlkJruRy6492VsCxI1Mmzb/pOyxembELEc3nw=;
	b=WbOm2FQFatJ8jyJ8R2QLQaL1oeDLR69Y7DX9S+7QpdruHXsTWObYNEiDWPKZ89sn3+dX
	 ERXH6sLOkc/A6ZdCAIiCXt6phlAgOLCjS6lVK92ymEp4EWDyr599U6YsiirOtcLyTBWv+
	 rwYmcTVhkF+JvbBQOJht0egf+VY5RVjaoQlmsm49XLCeOFXbcFsaYy9kFGJ9VyzTHrqxd
	 CUFhQcgJMhs03dTKT+DMYeAyDNaRoS4HKK7ve2hqYna/QwZvz+aK3dtIADpzhNOKOW7Lt
	 MEvExZC+YPdOym2q0N8++BUqf5AjyhM9D/dslwwqJ7mENhPMPlr0inMJPAUluRMtT4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TtY+uaQq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D62B606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D62B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TtY+uaQq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796132221; x=1827668221;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=evfhHwBlkJruRy6492VsCxI1Mmzb/pOyxembELEc3nw=;
  b=TtY+uaQqYU0JypkIe3lyN9tJQucy5JpHhK2j73hXII31040VlawNp9lB
   MiyXxmWX0Syp+dj7PVP9+GrfOGfAoXNY4CpZ0jG3DftlGs23SejFL080s
   JmRkSJpfPS9oSDP8SFeDsoevL9hEe9KsHw2aDYeVk+BMTsRfnhnPKoHtX
   MQ0g9cvipgFM/hvaa+UWUi+/n0jVJTYgl6IJuyYQk7YBOJ4LfingFQtw5
   ZS1ZChPKh9ftaqLY5SR/boaSuwBUIfqxZSbelwnKLiJdikWWcS3QG0r1r
   QgJlYs0dxD2zCkExXxU58YKP0C5Un10n8TPD/Um80u5+SpKi1QTn2Dn4O
   g==;
X-CSE-ConnectionGUID: koFkYY18Rby5Gb3teEqFzQ==
X-CSE-MsgGUID: 7Hyw4Jt9RROazp/Q2joVyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4890032"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4890032"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:37:00 -0800
X-CSE-ConnectionGUID: mJd9hRzFTb2AoUp1aQZBaQ==
X-CSE-MsgGUID: JxxxgqMiRU+zYq7r81ZarA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13538301"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:36:59 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:36:58 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:36:58 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.56) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:36:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NkbXz/9/N5D6M2YaeXXf3xZSl1z9aaIGHsQ46RDNjFRzrZjs5WzKlUN9HDMB5o3BH/9Qh9uO7Lykxl71uqWuv41B7u2CtrtBn7QbUv6IGyn1sMHu3S7ZsgsKcpgW2DKBWhlKvfiFxG/JRGz+YnOoJjVBZhW0zJIVB7Q2PodZA+8vGaLjpZkiIYXRk2TswLmhHXfCuhdeyS2C6utu3p8YDMtpgHuClGQnxalBSr5uTtsOkGnnqb7AXDi12o/BdmAuN+NPJYOGnbCQl4RdCoGJyASs8EPthFmTv4gJ0rygXKVyhC07tku3CdS4BpMcuPQXgtRZvSY6VTw2QhPUkcFPBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=evfhHwBlkJruRy6492VsCxI1Mmzb/pOyxembELEc3nw=;
 b=A/pj4i0XZ7VyKIMaLOhXbuLdm/Jb5hkuO38QTt1PJ5NUiAEc+UIJnsVxZZXr4wtZio9BQGM39b2azAItU716ihurjjxoImvEi2cCu8Bwp1iL8oPMOM++BHH4b9/RIm0ELWchCZ26B8fRouPXG1b113UKyHebJ0ER3VbrQ4e6iTSLTnUfBezeFVhixbQp6oQN1lWeEnWWhu9+iW/tQUwb+s5lsaI5LsW5asD0teQ4z7znVTLN6U+fNlmbBJy+6poAPPZEp95YLLAUpuqOKNKPphJ1kqUUwGYTFnB7yFJUM279OKSpYJTzr4S8XXKBM6zHe5IylnZy3BBoQ3PrByuY/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CY8PR11MB7009.namprd11.prod.outlook.com (2603:10b6:930:57::12) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 13:36:55 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:36:55 +0000
Date: Tue, 1 Dec 2026 21:25:55 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Andrea Righi <arighi@nvidia.com>
CC: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, "K
 Prateek Nayak" <kprateek.nayak@amd.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Christian Loehle <christian.loehle@arm.com>,
	James Buck <jbuck2005.linux@outlook.com>, Usama Arif <usama.arif@linux.dev>,
	Tim Chen <tim.c.chen@intel.com>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
Message-ID: <aw7K49BeW0GxHo5t@chenyu-dev>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
 <aw0_xCiGwDwtuIyw@gpd4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw0_xCiGwDwtuIyw@gpd4>
X-ClientProxiedBy: SI1PR02CA0037.apcprd02.prod.outlook.com
 (2603:1096:4:1f6::13) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CY8PR11MB7009:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ef85798-9b3a-4d6f-d884-08df4fb02a19
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: XzirE7ZXAVmW7G0HGApVqxuQZOOukCV2DCsNzSNaNx2+8HAmdjDkDKFBQwguxx7402wvpMBd7fHSkmcfMRPVzHIK03ER7JeU0ndQIpU9Qli4jIZagHBBzGlGFP/fBg7R2tLP2Ygomsg+/6LqfgDw5jU+BGNCPDINyeGKM/mjwCf1RtT6/+VkwBxyFM1kH+gPJ3ikrb3Z7XJDyv7ZU2iZeu7L9FlB694xjzxFnQZSaYekoaBdIqsP8FFpeuHMTI2KLNvHkSS7mCgBNolXG7EywiP5zL69jT34ta5nqgH3ezi4cX1EKBVc0f4yJvAggED2FUQnjcv+9fHB/Fhp1/VbQLM3Gpybj2/20E9y18l83fHnjTj1uLApUwKQxgwbvvnRTMmhAUYvHAokpvKXCKjMU3owX5BnSt0VAP19PU/O0At5qgZIASdOM4nCz50DvbBG8UhUKDXe3QHm44L2c3eoOkWmTUFVNnlzlHpQCViA9G2y1Icddz/BEKWBa6vM4u4guFegfjyRb+Du6b+lGObrh+XNptTf3Xd5zbVDPpSZrir3e6MdtmYxgjvk1aAaTheJTZeNuWcLjY91umUtSurbwo0DYVohGElWeGtiNNzDh4QGSxIyUCaSEQO/LSyGn2/a
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?U8olFg+k/qj10gfEVXyeh5fJoWmsX6dqtFC+80DPqD5fuPotvP5TVd32h3LQ?=
 =?us-ascii?Q?+LRxYgRdRc2rJ7TxK68PUkQ1VC9VOLlfM9zqklRx2Za2bYkC68uVX21gJorD?=
 =?us-ascii?Q?NEijymRQD9fbLX+dXAZj7ZAKiAzgLLcc7G3divT8xw7dJsmkcli/6ZuGjXS5?=
 =?us-ascii?Q?c5uPQJ9+h98o7Xi/ZOda12O8dAI397ayeSNdKqbi6/rf6vsj0Tenir3Nsle6?=
 =?us-ascii?Q?thzKfxiIwuu2zRbD/i0c6AmT0Bmk4l0X/TlrcnHGeSUoKwTd40aTmCQbV97M?=
 =?us-ascii?Q?+ivWo2/4JL8q4szEQaIEzSvsKX2geVJK1uK8e2fJXGy6YaEv/tWY9u0moJ3R?=
 =?us-ascii?Q?YLQxQp9hSjAmUCmvOsWcXrXNklt8Kalt9FNz9GLezAmXdd99VNkLw5ouNemZ?=
 =?us-ascii?Q?c+O3U+VQIyCvkrereWauL9qk+Yi2U5JeQN8YDeo7C4hpwruNanLWQv8aceTa?=
 =?us-ascii?Q?iSbfclGezQc2Mj8B2sRHyzGl/oUpu9elFaeuy3kPL+8xeF/7YViK+V7jERGC?=
 =?us-ascii?Q?HwZfHuQvgMCEW1gBNMEWeHuWhNFWHKhrUFcrTYdGfHgNLYVdZNmrtugJDw12?=
 =?us-ascii?Q?4pP1ti/41uHM5Y1UTB5TEatG+ETBJghlPskTrgAUW4ga6Hkip/KPSgW+SZcs?=
 =?us-ascii?Q?I++0hbilzGltgObkQTauFsy/xd5PAwPqRQo1TGoyZO+euOPATgigzPXDoGrV?=
 =?us-ascii?Q?I9LWDEDJ4hB3LeY8yVjt/hMKT/5AqMM5GUlFJSuXlgZKTrrMLxUNfFNRFtl6?=
 =?us-ascii?Q?K7W9KVgkVMwfhZUBHCKC2uvfAsytJBOvqJ3eXVuYkBCVtTPJdrFJCeF4FlHy?=
 =?us-ascii?Q?Pu0TRqIpr2RlOrlYjA6vUncAO5oP10MKvwd4ey9xz6OAmjYGYz2O6JlZkZyv?=
 =?us-ascii?Q?kICbYQB2ViKrRPIZhgL5Pa6QtdPIpfUfnj7xCssDAfNUk+EBNbjHEjosBlD9?=
 =?us-ascii?Q?BOXx/7laZQRd/qp+eX7bQDN5W7XOgcy8YyXeV+EPiWO78otavdwGeRl6W7xL?=
 =?us-ascii?Q?U/bNp5t04ctKI+2Z+xOH+k3k9kl0X75zHclt2C5CeZ8jSwZyY2hwq5I+y4DW?=
 =?us-ascii?Q?WdnZbzZyrkQA8L1hhpcL3kTFqvTHdic09ZTs8JXiP4y+7Beo3qbkvkHAgkUX?=
 =?us-ascii?Q?YzFp9saV+EVhualWprcRpEsFoYeHC7em9SfR8QzNyQC1v/NxUK8ssZBVieeJ?=
 =?us-ascii?Q?8y/OdZca908RclyAnWRpmYCIjmcMNFtAycKyqgpo/lhfg+DEmzMCxhQYC25r?=
 =?us-ascii?Q?5q29uVR5xoQG+C0t+pstmpb9vkkJXgsD3UFYj0EBuAMkUNQoPEyuCNIGsayx?=
 =?us-ascii?Q?k9i8h0U2xqjIh5oKnUPB1WG2VYAig+W9/TjS8lYo8QVgTMOm6YAmtnv32diQ?=
 =?us-ascii?Q?scLol71kJiNXsD2MYmQCVNgRwwyw70UhdnrB8kmPj6HdMdYIz0X542zto2yw?=
 =?us-ascii?Q?yjGRUHZIu6S3WIK/VMJ2i4N2T4xGDl9hRBI1sLIlKzCQ2zifo6OwXdpFA/Nf?=
 =?us-ascii?Q?vSFbG68NCBtZA/dZRuhjvE/iE6LS4gKUpRac6W0r/xZS1n7p01qa7BY0B4Jy?=
 =?us-ascii?Q?DkBY9OXH8Vz9FkenEUwsl22c/SoExkXSePBgsmK5Ij+ZNfPUWzI4bt92CYcf?=
 =?us-ascii?Q?8DEb66FTl9MLlg3gZNZt+1xT1Jayg2xC7hXyq4n2ZJrbVoXIblLiqgdCiBAc?=
 =?us-ascii?Q?rUe94l+0ukoZp4b2vtvLvkEgVr69YWMH/apyh65BqsUNxRgNp7XP2COq8HvF?=
 =?us-ascii?Q?sa1F+z1pzQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: ABHMqwu7sK7jnTVHeK7qBu1wly+X2yrzeiSptHmX9f7ASL/FA79FjwvyGr+1/Kwu4WraPiroTUQbcJS0xJ9r9FyoYbHQKVjltsysmiUVJma1+rdt2gXYLIqb4jR04MBbcAK274BgWP8uU8v997KrcIkiASsfHFiyaoXdAE9P8Ybg8yv7lVFsIp0laxbOMBZMWFMEhm5eF04BQdDJYmkhDPbQ7EutU8Cojn0MjqnCA3vcr8COEcciBfj1a4R+oz8rmQmx88Q4Ku26Y1v8N/cjtnAzhfGLBa5iEwQaUDh3+nAuXn0IlqZApvo5UoNKUmTctkJ+EbDR1yd0h06WcEaMNA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ef85798-9b3a-4d6f-d884-08df4fb02a19
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:36:55.1067
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NrqtxzgAjF+Vba9ZPs6e1xFQczeRwnRFpagDQOdb/OwW2ow23g0aO8TgfEZixgupsk8ez5YAhXW4WfwShg6zcQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7009
X-OriginatorOrg: intel.com

Hi Andrea,

On Mon, Nov 30, 2026 at 10:20:04AM +0100, Andrea Righi wrote:
> Hello,
> 
> On Mon, Nov 30, 2026 at 04:16:07PM +0800, Chen Yu wrote:
> > It was reported that scanning more CPUs on a system with a small LLC
> > benefits the workload more than limiting the scan depth, because
> > scanning more CPUs does not cost much and work conservation is
> > preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> > to select_idle_capacity()"), James reported that one CPU-bound
> > multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> > impacted a little bit.
> > 
> > Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> > behave like a 32-CPU system. This way, the scan number can be scaled up
> > for such small systems.
> > 
> > The effect is as below:
> > nr_idle_scan before -> after the patch
> > (LLC = 8, 12 and 16 CPUs for example)
> > Cell format: util_sum : nr_scan before -> after
> > Util% = util_sum / (llc_weight * 1024)
> > 
> >   Util% | LLC=8            | LLC=12           | LLC=16
> >   ------+------------------+------------------+------------------
> >    10%  |   819 :  7 ->  8 |  1228 : 11 -> 12 |  1638 : 15 -> 16
> >    20%  |  1638 :  7 ->  8 |  2457 : 11 -> 12 |  3276 : 15 -> 16
> >    30%  |  2457 :  7 ->  8 |  3686 : 10 -> 12 |  4915 : 14 -> 16
> >    40%  |  3276 :  6 ->  8 |  4915 :  9 -> 12 |  6553 : 12 -> 16
> >    50%  |  4096 :  5 ->  8 |  6144 :  7 -> 12 |  8192 : 10 -> 16
> >    55%  |  4505 :  4 ->  8 |  6758 :  7 -> 12 |  9011 :  9 -> 16
> >    60%  |  4915 :  4 ->  8 |  7372 :  6 -> 12 |  9830 :  8 -> 16
> >    65%  |  5324 :  3 ->  8 |  7987 :  5 -> 12 | 10649 :  6 -> 13
> >    70%  |  5734 :  2 ->  8 |  8601 :  3 -> 10 | 11468 :  5 -> 10
> >    75%  |  6144 :  1 ->  7 |  9216 :  2 ->  7 | 12288 :  3 ->  7
> >    80%  |  6553 :  1 ->  4 |  9830 :  1 ->  4 | 13107 :  2 ->  4
> >    82%  |  6717 :  0 ->  2 | 10076 :  0 ->  2 | 13434 :  1 ->  2
> >    84%  |  6881 :  0 ->  1 | 10321 :  0 ->  1 | 13762 :  0 ->  1
> >    85%  |  6963 :  0 ->  0 | 10444 :  0 ->  0 | 13926 :  0 ->  0
> >    86%  |  7045 :  0 ->  0 | 10567 :  0 ->  0 | 14090 :  0 ->  0
> > 
> > With this change, the regression was gone on Orange Pi 6 and Radxa O6.
> > However, this change can not deal with the performance regression on
> > Usama's 72-CPU NVIDIA Grace arm64 server. More investigation needs to
> > be carried out for the large asymmetric CPU system [1], considering the
> > number of idle CPUs besides the utilization in SIS_UTIL, e.g.
> > 
> > Since Intel servers usually have >= 32 CPUs per LLC, this change does
> > not impact Intel servers much. AMD servers have 16 CPUs per CCX, testing
> > on AMD Milan showed no significant difference on redis/mysql, and a slight
> > improvement on hackbench/schbench:
> > 
> >   =========================================
> >   hackbench threads+pipe
> >     num_runs:      5
> >     host:          AMD-Milan
> >     kernel:        7.4.0-rc4-sis-patched+
> >   =========================================
> >   G   FD  | baseline s/se% | patched s/se%  | SPEEDUP | RESULT
> >   ------------------------------------------------------------------
> >   1   1   |   6.352/ 7.57% |   5.680/ 5.74% |   1.12x | noise
> >   1   2   |   6.225/ 8.75% |   5.624/ 7.27% |   1.11x | noise
> >   1   4   |   8.834/10.23% |   8.799/10.24% |   1.00x | noise
> >   1   8   |   4.833/ 1.70% |   5.060/ 1.72% |   0.96x | noise
> >   1   16  |   5.471/ 1.61% |   5.551/ 0.60% |   0.99x | noise
> >   1   20  |   5.220/ 1.17% |   5.298/ 0.82% |   0.99x | noise
> >   2   1   |   5.558/ 6.23% |   6.114/ 8.63% |   0.91x | noise
> >   2   2   |   8.056/10.44% |   8.029/12.53% |   1.00x | noise
> >   2   4   |   5.292/ 1.26% |   5.152/ 1.89% |   1.03x | noise
> >   2   8   |   5.493/ 2.15% |   5.403/ 3.38% |   1.02x | noise
> >   2   16  |   5.557/ 1.68% |   5.407/ 0.88% |   1.03x | noise
> >   2   20  |   5.224/ 0.68% |   5.341/ 1.19% |   0.98x | noise
> >   4   1   |   6.047/ 2.89% |   5.797/ 4.41% |   1.04x | noise
> >   4   2   |   5.597/ 2.19% |   5.791/ 1.77% |   0.97x | noise
> >   4   4   |   5.397/ 1.62% |   5.501/ 1.18% |   0.98x | noise
> >   4   8   |   5.468/ 2.67% |   5.155/ 0.95% |   1.06x | IMPROVED
> >   4   16  |   5.989/ 3.31% |   5.507/ 1.36% |   1.09x | IMPROVED
> >   4   20  |   5.267/ 0.79% |   5.101/ 0.60% |   1.03x | IMPROVED
> >   8   1   |   5.322/ 3.12% |   5.273/ 1.96% |   1.01x | noise
> >   8   2   |   5.531/ 2.38% |   5.367/ 1.64% |   1.03x | noise
> >   8   4   |   5.672/ 0.70% |   5.814/ 2.60% |   0.98x | noise
> >   8   8   |   5.037/ 0.93% |   5.100/ 0.97% |   0.99x | noise
> >   8   16  |   5.455/ 0.45% |   5.290/ 0.39% |   1.03x | IMPROVED
> >   8   20  |   5.388/ 0.36% |   5.285/ 0.18% |   1.02x | IMPROVED
> >   16  1   |   5.519/ 2.49% |   5.296/ 2.10% |   1.04x | noise
> >   16  2   |   5.398/ 0.77% |   5.503/ 3.05% |   0.98x | noise
> >   16  4   |   5.274/ 1.72% |   5.363/ 1.72% |   0.98x | noise
> >   16  8   |   5.416/ 0.37% |   5.185/ 0.20% |   1.04x | IMPROVED
> >   16  16  |   5.596/ 0.41% |   5.337/ 0.24% |   1.05x | IMPROVED
> >   16  20  |   5.292/ 0.88% |   5.076/ 0.55% |   1.04x | IMPROVED
> > 
> >   redis (redis-benchmark -t set)
> >   =========================================
> >   THR | baseline rps/se% | patched rps/se% | SPEEDUP | p99 ms b/p  | RESULT
> >   -----------------------------------------------------------------------
> >   4   |  1492165/ 0.76% |  1480823/ 0.00% |  0.992x | 0.541 0.546 | noise
> >   8   |  1665556/ 0.01% |  1665501/ 0.00% |  1.000x | 0.490 0.489 | noise
> >   16  |   984279/ 0.60% |   974545/ 0.00% |  0.990x | 1.124 1.109 | noise
> >   32  |   887091/ 0.01% |   883212/ 0.44% |  0.996x | 1.713 1.721 | noise
> > 
> >   mysql
> >   =========================================
> >   THR  | baseline tps/se% | patched tps/se% | SPEEDUP | p95 ms b/p | RESULT
> >   -----------------------------------------------------------------------
> >   8    |   151897/ 0.76% |   152428/ 0.54% |  1.003x | 0.07 0.08 | noise
> >   16   |   294014/ 0.59% |   296699/ 0.28% |  1.009x | 0.07 0.07 | noise
> >   32   |   386817/ 2.18% |   377835/ 0.31% |  0.977x | 0.09 0.09 | noise
> >   64   |   560950/16.97% |   481494/ 5.68% |  0.858x | 0.19 0.23 | noise
> >   128  |   752079/ 4.92% |   729685/ 3.89% |  0.970x | 0.36 0.38 | noise
> >   256  |   772771/ 0.62% |   771630/ 0.21% |  0.999x | 0.79 0.78 | noise
> > 
> >   schbench
> >   =========================================
> >   T   WRK  METRIC   | baseline/se%   | patched/se%    | SPEEDUP | RESULT
> >   -----------------------------------------------------------------------
> >   2   8    rps      |  1683.8/ 0.04% |  1681.3/ 0.10% |  0.999x | noise
> >   2   8    wake_p99 |    10.2/ 1.96% |     9.8/ 3.82% |  1.041x | noise
> >   2   8    req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   4   16   rps      |  3369.0/ 0.03% |  3353.9/ 0.44% |  0.996x | noise
> >   4   16   wake_p99 |    10.0/ 0.00% |    10.0/ 0.00% |  1.000x | noise
> >   4   16   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   8   32   rps      |  6724.6/ 0.04% |  6722.0/ 0.16% |  1.000x | noise
> >   8   32   wake_p99 |     9.8/ 2.04% |    10.0/ 0.00% |  0.980x | noise
> >   8   32   req_p99  |  4904.0/ 0.00% |  4904.0/ 0.00% |  1.000x | noise
> >   16  64   rps      | 10933.0/ 4.10% | 11179.8/ 1.80% |  1.023x | noise
> >   16  64   wake_p99 |    12.0/ 0.00% |    12.0/ 0.00% |  1.000x | noise
> >   16  64   req_p99  | 10051.2/ 0.13% | 10051.2/ 0.08% |  1.000x | noise
> >   24  96   rps      | 12970.1/ 0.22% | 12971.0/ 0.48% |  1.000x | noise
> >   24  96   wake_p99 |    13.4/ 3.81% |    12.4/ 1.98% |  1.081x | noise
> >   24  96   req_p99  | 10179.2/ 0.21% | 10185.6/ 0.21% |  0.999x | noise
> >   32  128  rps      | 12613.1/ 0.09% | 12667.2/ 0.11% |  1.004x | IMPROVED
> >   32  128  wake_p99 |    37.2/ 3.55% |    34.2/ 1.43% |  1.088x | IMPROVED
> >   32  128  req_p99  | 10467.2/ 0.59% | 10358.4/ 0.06% |  1.011x | noise
> > 
> > Link: https://lore.kernel.org/all/20261113153157.2495664-1-usama.arif@linux.dev/ #1
> > 
> > Fixes: 61ea17a63719 ("sched/fair: Add SIS_UTIL support to select_idle_capacity()")
> > Reported-by: James Buck <jbuck2005.linux@outlook.com>
> > Closes: https://lore.kernel.org/lkml/CY5P221MB09262B7D6A68954CC1B3199FBD442@CY5P221MB0926.NAMP221.PROD.OUTLOOK.COM/
> > Signed-off-by: Chen Yu <yu.c.chen@intel.com>
> > Tested-by: James Buck <jbuck2005.linux@outlook.com>
> > Tested-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Tested-by: Christian Loehle <christian.loehle@arm.com>
> > Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
> > Reviewed-by: Christian Loehle <christian.loehle@arm.com>
> 
> Looks good to me. I also tested it on NVIDIA Vera, no regressions (as
> expected).
> 
> Tested-by: Andrea Righi <arighi@nvidia.com>
> Reviewed-by: Andrea Righi <arighi@nvidia.com>
>

Thanks for the test and review!

Chenyu 
