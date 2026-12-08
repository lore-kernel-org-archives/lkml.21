Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796701236;
	b=P5Tpnr6NIEufvy6xhE96Srvph6ASf3KaOxh4sL2E95+GoRyx9BNdLmwl+Gv5I5f24plC
	 B/WpcvOTsjE/A8Tc/FrwYP31738b6waj1K6lAUwzKRrEUz4BXQz9Zglxkw6kGKKaDIGTl
	 PBvQP4sHSePBYoUvUQ604OXcgq4Xew2vUNQOcyb+DzTN1a4ZGQPPFnwv79bcmWYDn3NPP
	 dKVox20zd7su5tLlsy3unpeCbbmX4zev+SGSRtG9Y5vz5i/GuBq19vUiU+aVdkm0f2VRL
	 FWVkJjCMRxbdLRgifyqVZvVIeN0uj3Bjwsc+lnBTChwbTXCntBbSuZCPbO70IJk3qCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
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
	bh=Dd5sL9lhAqRa1Tmu6DS7JNq8SkylylPTrijpgEJazw0=;
	b=lYSdnBjhwsO5u2UOdrMg5ZHU5h/F5YtLoPefOLNkShBI1bsIf2Sy5rVD8a+FQJfSntx2
	 HzU6TzNwr+cY+u05XPhd8i/B8n4XPkSEh/8dNiOReAw3hofdaX8Ige6/+xobvD4p1x68e
	 a5yxi4MMc4jxNBSFyis/7imephoc4TpMKV6x9qEi/Hled1ALsQScSajjKFYMgBpsMcL9z
	 prVkiNKb120wRDQkSjif0mtShLQzbKpGoE2cGqX+e+Ei3Q7Q6eSYAQMFa8a8nrnUQYiw1
	 hzZ9f2vO+GpmcL34PJJrSBDvI88nHmiyH3AAT1lriWmgO1kr8Y3Pw+UhuHHYRvWI6Qw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ow/uQnZs";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E117606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E117606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ow/uQnZs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796701236; x=1828237236;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=Dd5sL9lhAqRa1Tmu6DS7JNq8SkylylPTrijpgEJazw0=;
  b=Ow/uQnZs6L/mgHHhzyrhvqf/lEdUiPYIJPKtOueMmJrX/fa1t+CESvLZ
   C3+E8B0PrwkDjUwQ1C0AHAcxv7Dm371xigJ78E/hSDd2kU3GqeKbDSPH8
   hPBqpElW8cp5VbTgUsse4LpZId+c00u+9tCGd6OEr9Wu1q1VjdUD4UTT2
   w9ztepYVyHfURxTGXN79uRLExnoIJ0bOgyzykPoQZ/V8jG446MfWjv8+i
   kr3zF86ILOepFI+C8/EB0hAfLQpMBIufnIG/OJr7OfnD4lUCz1FetGF+I
   OlEYMiMrRPOGaSJ2TBuW2/n2NRUbnclMyJEY0/mBiEqKujm8GhofHt4V1
   g==;
X-CSE-ConnectionGUID: wQ/n0c5rTjKCDgpMxGTa6A==
X-CSE-MsgGUID: 7gT28uhXTzS5ED1eDzUr+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5489690"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5489690"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:40:35 -0800
X-CSE-ConnectionGUID: oloOzv3ZQdWTqA6LmxXv+g==
X-CSE-MsgGUID: o4pxajv4TlS6Bi0nAfAq/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15119654"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:40:35 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:40:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 19:40:34 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:40:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DwzW7yimUhLql+x8BDU8ICc3Jf85I0GN0He5SApqxKPITRTjSPcosyDpToeM0SwyW/COkvUQQoPgCPKxEB/25fSmh+cWb7EciQ9Bvk7FNtar3EC9L7R4l5UhRlpVsoUrBY+KN+kEJQdS8eVqzvCNvsr5nPgNfQP2ELcKl1ClHTCExqw6UsX/qZNHrOpi66ml+jXPMkFaTZMa0LTXOcrK4Q9oljSty9dMxTge8skQm9BiywtGiEn7Fj9RfPTdirth34emJyt5VjmuyWIl3OEn8E44c6MeQGEsR2j2I514dPHkqLbRhOkbgtJszpQBd85RFfRgYoJc00B5bGGtQ2QHRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dd5sL9lhAqRa1Tmu6DS7JNq8SkylylPTrijpgEJazw0=;
 b=rPrUM+7ObAVQ0BWEDtR49IzyvKtsnNn+MbNBkFZh/vOqzVd0U4y6ZyvNzTdKvrlv05mJZZjvWHuz3ahyaNDb2ecJ6CvYmJC9bju7tkHHpEFXa3DNw6tAg9oIiZBFVAp1zzGqAYosSdB6DuWQufhuJTJyTOSfAXSknCZBoG0/+vRk231F3BzTfxj1JgwcOC740W7Rx5xfxB6s7qHbL9xE5hz9JJorPr8aH+luR+dg5Idj4WuHyzNyMfgZ5kNvD6blsaywMyOyeYZihtF7jBoVRcnidsSvHSM0wcqo+0I6oV43xDUYiNMjAzXwTNdN70q63iLKh+e7FydnLBgWbCAZmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SJ5PPF2F2B659FE.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::81c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:40:32 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:40:32 +0000
Message-ID: <cb86747a-4a4d-44d8-821f-e365173c867d@intel.com>
Date: Mon, 7 Dec 2026 19:40:29 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Ben Horgan <ben.horgan@arm.com>, Tony Luck <tony.luck@intel.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>, Jinjie Ruan
	<ruanjinjie@huawei.com>
CC: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
	"Dave Hansen" <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b44bb19f-6202-43fd-8b22-8df33fba6a1d@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <b44bb19f-6202-43fd-8b22-8df33fba6a1d@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0389.namprd04.prod.outlook.com
 (2603:10b6:303:81::34) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|SJ5PPF2F2B659FE:EE_
X-MS-Office365-Filtering-Correlation-Id: 6eccd5bf-16c9-4497-6db2-08df54dd0296
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|1800799024|376014|23010399003|10067099003|56012099006|261102123227099003|261009223027099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: a2wZnK/FDtufD6mjoFiLZiImF+/zQkErulmfd4lG2tD+/RUW678lfbBI9h3EV5m6DVFDlYALqnQnJZ7naOZC3iYgRF110k5g6g3FUcv/BjcV4oRRQw/wAM4eQQzYr4TqI3qdpda4UZdnbfw+6Pd/ZkyAtFJGkLKM5/y7UFSPPmwcWzFFsOy56AGmIKXAb01PBvjVtYkKLHpYfsbIYkxOt+xmWB7u7pHCcLK6k0tuTimGpb3IPokifrvquQYF6TGS2rrf/fZKcwbpplBYeujWeZZo96G77JC/6vXRkVkaeqIxi0U2rx3nmO0+LMIY+Tz/krbKL3f1zQdm3GyRxDTBXQ+0lbq8qxxOAoFDdm3W1RcNHqfyS6G4/As/jjrDfuQ0IwWCidjHLujjhVjN715rKKiCLg620QHGayIrfreIS3+XXfiv3HQFBtLVcttBhhjZAPBumitUpn98ceeoIAAOEtXoVD34AouldX5Pjm3piG3oKcIcCZE3H5DEGqD7DNPUgIz2JCaDpbHTSG+Rtm+/sTsDUEa4FtR1QR0fqHc7y+blbv6HvPov2Uq3SeetMSiguvLRa3cWyAb8VI7WRQbvYXUCtLKshPNaLzBLD3ucjjmbgrBpXJRoyBwxDD0RtoImLkfryYRGCtWw2HCWdOgWr/2/N5jDGtzDYeyjpNixy64=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S3JGZW5mR3Uwc2hNYkk4ZGFsMHhGZnZmc1hOZFFYNWFQdGR1UmVRTWlrQmsy?=
 =?utf-8?B?alByTndrcGR0bUdzaWQ3STF2TGN2eWRQSjlZNnJYZURxV0pBSFBTRVlmTDlG?=
 =?utf-8?B?Z2tibndZSHBnRTBZNWtMUUlOOEpQcjNrNlc3T09GR2VPYXBQekFQSVVHL29S?=
 =?utf-8?B?TnM0QzRhUStobGxGSzhGMlZ3RlRDaU9MUkpSQUd5ZjlvbFBqQzA2cnBHdk9O?=
 =?utf-8?B?V2RoYVdidkRvb0YvU0tFc2x5cTRYZ0VFc2Jha2NCWW5iVUV6S3FZSU1hb3Ja?=
 =?utf-8?B?V2ZGWFEwZjJ4MGFQYThpZ0R3MVJXcFFBOVg0YlBXVGNDY0ZkdCsybERhM0sz?=
 =?utf-8?B?NVpka1dhcmZoc3U1YldyREVZazIwMEsvZGwrYm1WNkxyRitQRkhiNzRjeDh2?=
 =?utf-8?B?UkJTYzNWWHV1cXU0NWxjL2NIOFZGV3ZXakZqV1V3SXRUcnFrTThQcDRjczUy?=
 =?utf-8?B?bFpZcTVZYkxoZ0F0WU1Xa0ZUQVdPWEMyT01wUTRleFk4SUxKOTEzQy9zY09K?=
 =?utf-8?B?MWlIcmR2MUFyajIvdWUyYnRjeVJ6WVFsVkErODJQdWRKVXlNdElXUDl1RUc3?=
 =?utf-8?B?VVNWeE9abUU5K3l2ZnQvako1Tm5xM0xNSzdTQy9FUG1iajM2OGpqSFk1Rmxo?=
 =?utf-8?B?Z0xaUzBrclJtNWZuSk1KUUdDeENHSjZhNXdvOHZLY1gvcmZqRXIzREpSL1pu?=
 =?utf-8?B?WTZNSUplU1J1WWhJdHNpZWVXSTBUMnZwSEVUZWJOaURiM2g4RzRWZ3hudzVN?=
 =?utf-8?B?cWphTkNhQlAvbDFwVE5udnZucnFyU2Q3VUhxL2xlZUwzUHV5RG5TdzRtSmE5?=
 =?utf-8?B?SEtXNng5Zk1VTkgxV2xKclhkMUZDTVp2K3ozVmIyYXIvRisxbldoVFZ4RVRl?=
 =?utf-8?B?ZVZWbkR4R2t5Slp2YzdvS2NGWEMxR1RqZ0ZDSms4a3k0eFdQOHB5WXFvUk80?=
 =?utf-8?B?VEZ6ZnZxbHZwWitXR3BFeXhYalF6Y0pHZ0RMejN0L3MrU1BTYTVuZms4TnFV?=
 =?utf-8?B?YThkR3NVekdKNW1qeDh5VFJuMHhRNEZqSTNKaE0rbE1KTCtnRHc2b3ROZmlm?=
 =?utf-8?B?WW91eFM0bFdIcjQzL3c4R0JSaGp5RkpaZXJZaHo3QlpVTlBRMnExZDI1MGFI?=
 =?utf-8?B?UzZCZUhlU2dQeFhlWFVWbE1hRitLZmpudWxobXZjSjlLQnlpaVNhdkJPR3ZE?=
 =?utf-8?B?YjV3N1ZhZEd0WUpHTWtBWlU2emh3UytTQkdaRWRwaHFwdEE4czkzQVlrd2ha?=
 =?utf-8?B?dFJyM0N1MnVURjFhVVErRGpVYW8yRnhKM29pQWlJQTB0YVl6ZU1nM1prYWNV?=
 =?utf-8?B?ZUhsNUw0cXZNeTA5RDk4UkE0TlozYkJtUFA5eXNya0ZCMVFLakQyQmx6Q1o1?=
 =?utf-8?B?QjJDRFplaTNDZmpjdXpKMVdmR2NSRXdLWFJxZHErSmdOUnNqTVp4SmtYQnZE?=
 =?utf-8?B?cVc5M0lXeTFNRzYyb210WElJbm1aZ0RTK0ZWWkFpMlBBLzExMVQ0a2pLUFZB?=
 =?utf-8?B?TW1DSWdibkxQRXFLWnQ0NG00WUNhRkhpeWI4eG56SFBIR2Z1R1l2VnZKUEFD?=
 =?utf-8?B?ZEF0OGc1SUFNNmdKNFR6UnpGRWUwUndiYjhVN0xBdmVJU2FGdmhGTXNzcVlW?=
 =?utf-8?B?YmtWcDBCaE5JVmc2c3BNaHJmMlBFYXlub3pQelFFbzRUSmVzUnBudFRwT3hJ?=
 =?utf-8?B?YVIxNlgxbmtyV0VtTWNSUDVNNjlWYS9wZHpGZkUraU5oV2RuOGY3OHVVMVh5?=
 =?utf-8?B?dDBCZ0JxbEJTODN5MENzSjZnS3MyeG00NkN5UDBiMEFaa2s5Mjh4YjBjdGky?=
 =?utf-8?B?VVI4OUNkcTR0OWpHUm91dDhaWmUrdXFzUjJyMUxnVnhxc2dCU1FZU015L0Fz?=
 =?utf-8?B?QkMzOUNlNHd1cWlsTlNMdEoxdWdoU3ZDU2hSZUFGUGhUZ1lqOHFWVE51ZXdl?=
 =?utf-8?B?Q2FzN3lQTll3eTd5VFZ6QklIUSszSXcrSWhqRTBVYXFlalpaVTEySzdZc0dY?=
 =?utf-8?B?K2JKVHdray93dTZ2MWVDRFA2WkxhSjZNbkV1cjFiRVNyM0pkTFI3MjhtVGVR?=
 =?utf-8?B?dUVkTTRxN2RVampyWEZxTzRRbzN6T0ZrelMxSmdmd3RLMHBON2xONXVHczNx?=
 =?utf-8?B?WVNCSHljRE9pdkpTMlFibHJ4SVVwUm83NnFzZkEwZnMvZVVkWjUwUDg5YkVl?=
 =?utf-8?B?am1nQkRNUkNnOTBIendPZnVaYU12Y2NSamY4bWwvQ3hUNDZ5VjVWbnVINXpT?=
 =?utf-8?B?RGxGLzZxVzNSa3pMTTNFYnA2V1Z1cndRR1hJR3dlejUxbG45cG5KS2d2dnVz?=
 =?utf-8?B?N3BJWkxya1BWVHpUYzBkcWM5VnRnMHVOUUVOeGJDaGd3dHM4ZUMrZzNIQU1u?=
 =?utf-8?Q?IxFHSwdcLH5P9Tjk=3D?=
X-Exchange-RoutingPolicyChecked: h1MDBOwB1HX1J2o8ijZfynIdepP/BXEsF0DQuK238Kg2qgrOvnFj6EHcIKSfXh/gYAeWsYKPah7sSS7UcR/GQJUp5WdQJDX2mTxxzZZwEqTloL1goL4lsXVWm8rH7pqbQ1aQRkBWt95Pd9Eu3pCPmEKNnQhKzsqgPtm6pZhWXD9rE3QECB43hQQgZEpJAtaU3B5az+Mqj3gYyzyx8WpaPYI+RdWw8gtyRVLHAeQ9HsMcJZ//wDnA4M+u73JNFue51Y97DWTuTv3NeIRtSzS+oMsx+BdDDfa+5PyUORRSndqQb5G3wHOoJzw4yiQ6K1GRvJ+j2x66+3CiJ+zT5BbGoA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6eccd5bf-16c9-4497-6db2-08df54dd0296
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:40:32.0014
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E7ohQPir21ns0buUykujNgU99hv+I8CtwO/XV5wGW+ew/TOfeIF1DB7zDmazD4WiMQJ2U5tkrqNZnWriK5f5VvZWQibzBuzxhit/tpffZMw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF2F2B659FE
X-OriginatorOrg: intel.com

Hi Ben,

On 11/30/26 4:37 AM, Ben Horgan wrote:
> On 20/11/2026 05:04, Reinette Chatre wrote:

...

> Questions for Ben: [Copied from patch]
> - The scalar size calculation divides by resolution before multiplying by
>   scale and the control value, so precision is lost when resolution does
>   not divide the cache size evenly. Is that intended?
> 
> No, just a mistake.
> 
> - What does "scale" represent for a cache control?
> 
> Hmmm, my patch only really works if it's 1 which obviously isn't the most helpful thing.
> 
> The scalar cache controls that I have been considering are CMAX and CMIN. These are programmed with
> a proportion of the cache.
> 
> 'scale' needs to keep a consistent meaning. And the 'size' of the control should be the same as for
> any other scalar, that is '(ctrl_val * scale)' units.
> 
> If we have non-proportional unit, e.g. bytes, the architecture should fill in the scale based on the
> cache size and not leave this up to resctrl. In that way the same helper could be used for the size
> of all scalars if we can make sure the units are correct. Although, we are now back to the same loss
> of precision problem.
> 
> If we have the special proportional unit, RESCTRL_CTRL_UNIT_ALL, then scale can always be 1 and then
> resctrl can calculate the size based on the resolution and cache size. The loss of precision can be
> avoided here and looks to be the best option, at least, for the MPAM controls. Here we could use:
> 
> size = (ctrl * cache_size) / resolution
> 
> Does that make sense?

I can address this in two parts:

- Grow controls_init() (called via resctrl_init() that is called by arch driver 
  after all controls are initialized) to include a sanity check on cache
  scalar controls to enforce supported properties of cache scalar control.

  Without knowing details about an absolute cache scalar control it is difficult
  to add support for it, so resctrl can just start by constraining support for
  cache scalar controls to proportional controls.

  For example:

  if ((r->rid == RDT_RESOURCE_L2 || r->rid == RDT_RESOURCE_L3) &&
      ctrl->type == RESCTRL_CTRL_SCALAR &&
      (ctrl->scalar.unit != RESCTRL_CTRL_UNIT_ALL ||
       ctrl->scalar.scale != 1 || !ctrl->scalar.resolution)) {
	WARN_ONCE(1, "Scalar cache control must be proportional with scale 1\n");
	return -EINVAL;
  }

- Fix size computation:
	resctrl_cache_ctrl_to_size()
	{

		...
		} else if (ctrl->type == RESCTRL_CTRL_SCALAR) {
			/* Proportional control: ctrl_val parts of the cache out of resolution. */
			size = mult_frac(ci->size, ctrl_val, ctrl->scalar.resolution);
		}
		...
	}

Would this work for MPAM?

> 
> 
>> - MPAM only compile tested.
>> - The same x86 "SAMPLE" code as RFC v2 to demonstrate emulated controls.
>> - Add relationships between controls. For example, cannot set "MIN" control
>>   value to be larger than "MAX. Unclear how to do this in resctrl fs when
>>   considering that the relationship may span between emulated and backing
>>   controls. This is potentially something that needs to be managed by architecture
>>   and thus potentially without a consistent failure to user space.
> 
> The MPAM hardware configuration is still well-defined if MIN is greater than MAX. However, if MIN is
> greater than MAX then only the MIN is relevant and so we don't gain any extra configurations. Hence,
> from an MPAM point of view, the controls relationships aren't necessary but if they are there they
> don't cause a problem.
> 
Thank you very much for this insight.

Reinette

