Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796701425;
	b=mj3a+dX4jya70DvMEfCBR7GNz5mWiaE6NF3kFJcALMQltSdXFb4kH7ImakdTyt6xkrd5
	 tWJQJ3s6pKgJKsN4SCCAUCbORWg2nvrrEGezg/E5Z0SJelnLOuByBo563TxwNyrRx+D7N
	 +fcrrWCjCjbAsUn1eQBhYgUkrkeUdXzavaUEizfc7CDCVxvsww4sYMWG0RE6ZcVcn5+j/
	 194UVVVtoQMO6a/BDNsYjzwN69TrYMLOkOXZGHzY63FKaK1qLxQsgHTFxmMWuWmFHay0B
	 ix0G/O76oWQtDot2ch4EMhvppHrNN1FPv98KW7llsZxLzTksXGtjXViJAGUKp5Aii1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701425;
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
	bh=GpyMo1iLX18PuJ6SSI+lg9mNIa8HuQI4iTJJv2rNksU=;
	b=nR9KB1eBu2nD79ytlgzTRZZcuRFKNN1BQNa8yHaO5wBfFZRrSEztgjLFRUUnQXjyg3nv
	 Jcw8Z5/wdFhZFa9Jeu0gFXJxAt2JxOjlPj0CH69IDwZMY8Lh/s4+hdt3zd/kLG4YfsvBh
	 EwHC9M0fcNE2AOcm7SgbhGUJKtNoplzUx4URfKFGHFgD6QTudm4Xh2bHx/JOEOYdg89JG
	 SbCmx5tXNBWdRe/hYtPsjRRci8D2kdBpO7jhnn0xL69gL5GMJGsczFBagKMgiR7aWuIby
	 gcfP3IpYHiYXf/XD5ZI+IUaKd+RNgqhPmROrg9Ds7MO1IO/FEHkEHszUqMBmxhjTmzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gmf4vYj+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5689A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5689A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gmf4vYj+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796701424; x=1828237424;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=GpyMo1iLX18PuJ6SSI+lg9mNIa8HuQI4iTJJv2rNksU=;
  b=Gmf4vYj+iWnBDb/IS7LONgH+GAUJD5FK8vqcDF3+oaG3Qo/9nzKa3e7f
   7c+AyBC+cBLMHv68f3W0t8EfZ8KBtzyMekV0eJ6CUYh8Y5g9Ci97tGUZ2
   UdlBjpKWwxKehsy7P6SCBiH7vWRojaeeg+k3dPfFmXXPSOsf0Aa2vXSMS
   OVaj1+vjMTUEzH44U5uidgycfCJpr0TWtTX5iCjA10wBZ8oLJ20xnWKlo
   0fsqPw7igcfu5FoH17N3VcZ+q+nCs9mT6stQlIjy6yqM8d4oTF8fPezf3
   kfVthLI8HvcMO65CQWEuoa+tYFx9cqlvnugLHXpxwzvSQ2Ygmtjbli8+f
   A==;
X-CSE-ConnectionGUID: 7OGuttsIT1+ESL96X/SliQ==
X-CSE-MsgGUID: ZS7NaniNRGS5i2zMk9S/bA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5489898"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5489898"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:43:43 -0800
X-CSE-ConnectionGUID: 6MAG5EyfRQGDo0Q9A3n/3w==
X-CSE-MsgGUID: iv3bV7ZuRomsHG1WG6jQ5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15120108"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 19:43:44 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:43:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 19:43:42 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 19:43:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MN5d8n63taUBbIDjAXI6Et9yk6/4SIr+wmpANO1O62QU49T+oal3WEzHUa9389UpCFIcNyLQM9CwLVHZGgSS6C4YWMcff8IlUVw9IKiztKKqgzXYNNHkAj8gsJ3BKn/WrRXgKs/3XUJGCCmRJFORGrEXeHC9l2JCdoV2D7pPN+VzETyKpjH3JxyR5s1lZ9j84XmZ1KTG9y4N0erkyqVweO1xgkYZEYlWyAD7RN8XK7ydnJczoi5rPjYSEoyKBSn6pLkrxHaFGmG6WG+dRAFFANDkFJJ6/doxSvXbOKukUmsR/uvzVg3B7ZGe3Y7WkvB1lf9CJQQBEfKDnpJfk6pt0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GpyMo1iLX18PuJ6SSI+lg9mNIa8HuQI4iTJJv2rNksU=;
 b=jfJIeK/Xz68+54jhB4xQN9c2v/p8LNYbSczndYk2SLAaJnvYiKtolsnEdwFISn+nYPvHtxvFPsqY5HF+mcRJc1GZoTGG21XYOP2L3dfJL53vJ6mzAEpk9oN1Dj6OO9NE1htD7erX+8ZJ4dm/ZOF9snaWlknXn6D5MyOrPU95e4y1Vn4wdeGedWi5hRgjPn78zT5gwx50nw9PznEyywwqWmP7ijzDDmLj8y2amCvIGicxqTK2m8T80sUoELYA8o/7Lrqy/T3hRwVr/DicUF8b5+UQKFGBtz5AXr4bwFwHuaqedxAYpXxfQCQ1uxEuUxIfmKlBRvge5h3wSfr0KjiNVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by SJ5PPF2F2B659FE.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::81c) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 03:43:35 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 03:43:34 +0000
Message-ID: <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
Date: Mon, 7 Dec 2026 19:43:32 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Chen Yu <yu.c.chen@intel.com>
CC: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov
	<bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <aw66r2eyLGOTHXXF@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0381.namprd04.prod.outlook.com
 (2603:10b6:303:81::26) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 3891bbd9-099e-49cb-ac21-08df54dd6f8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|7416014|11063799006|4143699003|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: fF8GNAEC61HL03gx6zMqnVUtiJFbGDOePtTjYbsvS1l/+5lH/8Kq+yTAkzXbvVZrEKvbSTYftSuFv8gLTEMSdPNWvLsLjWy/eEOE1ptd0L9QBQgTMnzv23MAvvUpd7yr8HwiYYbgbia23XNm5cyXDmqm/IHoQ6riSYrRMQAVm0ZJ3kq9lsHq/tI3n3yBhRXL1TMY07QFefUX6HNeWs+zO4szpamrcPmaeOZcOPmY3ip7IFFSlNTHZFRtCogXrntFJPrYDyFJDBW8dcb47TU57XJ+1XuAYOLg0v3qVBmTpCQ99NhlZ5a7zEEvHYy5i3mmoKau2aneVdyUgCUlw26d/LdoZvber9TpKo+pxlyf4/TP+qdaydBLgWBX2cATh+Jxn1xlJ0dkaHN3CCXDXUQmGh9fOml75H/qQKhcDPb3t0/Aqs43H+UqwM/hF1WZ/S0BiOkkLTuxDHoH9QkFF3Yh1l4lDx1Uia0iJlRXntnxsABhiCIWuRbb3meeZY6Kj5PxvmlkimTEmaKhqWjakwygjYQJWDm6FeX0g92Cicycer9/Hop2flFQ7uimaZiMwdEK211Bm9gUy9HZ42VFEF+HUwbIqbH0aLb7jdo9CT9WFswMITLbkVwgwrlVYueIP8Gf
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(7416014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ym5UWHBFeDd2N2xBQjJCamhOcWx3a3lBYmRvQVdZMWoyaFNaK0NoRGpEZlhj?=
 =?utf-8?B?K0ZwMEJtVC9aT1E0cnhQWElIdC9pM2RLL0gwOWwxZVF5UlozM2xPMmJPQ2Yx?=
 =?utf-8?B?bXprSUN5TU1FRCs5T2FiUFlDVnZVQ1dNbFdMTlpZeXRPOExnTTZaL2RXZ0Fp?=
 =?utf-8?B?M0l3R2gvSmpxZG8xdjlZYlBOQlRwdW8weFl0R1BjSlhnd2V0dHlzUlJOSFFY?=
 =?utf-8?B?QXhzNHpjVnR0SHVaVVkrdXVCcC85TFAxdU43VjYzTzJXQisxMDJSTXVTWCtp?=
 =?utf-8?B?YUFuKzVxejRlb0s5L2V3TXE0bmg3azF0TGUwd3YyNmV1TmIvVmJlcnBITkw5?=
 =?utf-8?B?eURtTi8wN2MvNlZxVjhMendBNmtrODdZNUpmTGxSbUFMVlg5cDdwUzREZ3hJ?=
 =?utf-8?B?RTJDaWoxOTRldE9zUFNnTmZuRkdvT0pPRG1PNFdTYUxiaU1KQWNSdEtYbVhl?=
 =?utf-8?B?Vmg2ZnFsYXJ4cHdUUG1tTnB0YTJWclhUaTN6cnlyWnd0K01MME11Yi9zdW1t?=
 =?utf-8?B?MU5kU2NvaGdUREtFYy9Rb2lYYjRaSGYwdXdCdktyMHJ6ZTNjSEhLSlJIRkwx?=
 =?utf-8?B?SDVrbW5FU0Rjb3krU29SVHJBS0lLSUZMajMwYk4zcHNvVUhEUGtUNzNGaHNp?=
 =?utf-8?B?ZGd1WG9nc1FsRHF2ckliZFRVdENKenlnRFFMVzZhY2twMnh4cnRVaHBjZExl?=
 =?utf-8?B?ckROci9uNEI5MndXN1JiWTM4em1zTmhLN2M5c2I4QlVrNENIeDQyWE1VWkRQ?=
 =?utf-8?B?RHZFZ00vanZkWG91bnNEa2trSWJzTzRLeDVKNmhJd0dyQnNOS1Y5eCtzYUNi?=
 =?utf-8?B?RFc4amJ1L3pKM0hWbVd4b0NFU2J2U0lqUEdLcTZlS3dWWC9LVVhYbEJJWXdL?=
 =?utf-8?B?M3FVVkRBeklRZUFpSmxmSEZDcld1UVk5ZnllbDJvNGwrS0NSWDFETndCTGdv?=
 =?utf-8?B?b2NiWVdTTWphSGxCUXVIY2VLUG9TUXJZZ1c4UjV1aFBtcVY2bkpsYW55T0F4?=
 =?utf-8?B?MXJpd09YYnBBRXM4SmRQNG96Vk9KYk5lKzdYeC9nZnBTYzZnWGZMU3hhRi9m?=
 =?utf-8?B?SldwanU1ZkxlVE1RQlpTSVdDNlJDV3VtUEtXWDhpWUNjeW5xYmNETVNOcHhi?=
 =?utf-8?B?dDd1ajBMc2g1cFJGNFYxNzZkaFpmbXRsa2tPODlQMmpVMjljdWtPVjVLaEhO?=
 =?utf-8?B?cjdUNzU1MFNkeUQ4TTNDY2hDeW9zUytsQ3hlTEh2Y3o4ZVRSTUZZem9NOW1a?=
 =?utf-8?B?ZUxIWFRMOTB2b3JoZGFKM2l2TklNbGhyUnNMdGsyYklpQXFoamR4SUF5dTQr?=
 =?utf-8?B?cWp6cUtSMFpPRTRXQytNS2RYRnh5TU01REswV1Z0VjFmSTA3OVJTNkhUdjhZ?=
 =?utf-8?B?eHJaVVkyQkRCM3I0c1JUSi9BaEZwMkhDeklzUkVHMU1OdVRtOWh0N3MwamxS?=
 =?utf-8?B?bEJSSXYzWlRPcENVTlVRTCs4NlJMS1RieGlnYWloVTZxakRDRm5lQVFmQW5h?=
 =?utf-8?B?TVl3VFMrQ1d0bmFRWDhFWDhpV3lOenU2bDlvY2xuRUJrcVVSQ0NGQzYzbmsw?=
 =?utf-8?B?cEpCSlN5d05VNytiV3l5ZGZSa3ZzWDhVbjVGbDJaTGVYR2t6M3R4UGVTWHVC?=
 =?utf-8?B?elRMZkdIcFhhZlpiSFJmaGJnTzErYTk3N3dNYzluekg4NE5BK01JVEIxamNy?=
 =?utf-8?B?c3RzQWUyak9oZ3ZtVjFCY0RWY2hwQVZWOUp3Q04yVEVaUUZrNWF6eTFwRjVC?=
 =?utf-8?B?UlQyWWJkcFl0Q3ZKK0ZIWHBrbGN3NnQyWTkzOFNNUFNUaWpZYWkwNlV3Y2JM?=
 =?utf-8?B?bjBoNDZLQ3VtWENkbjlEdEdzYlFVZDFPZ1V0eWFxZVUyRGdib2dKY05TUmwx?=
 =?utf-8?B?bkNMTXZGaXhldjFMSXcraWRPQmYwZHVDZVoyMXc1YTR4T2IvUCt5YUVGb3RP?=
 =?utf-8?B?NjJlaFo2RXZSejVoOE5NcHI3a0YvSEIrYk5TZVY1bXdxUG8yM1Z3R25nNDlV?=
 =?utf-8?B?UjRsZ0paV2Zva2lkblIrbE8wd3dFcUlZOVoxeHJwYVlBUmV4UEVQa3ZmeE1M?=
 =?utf-8?B?a1JKNTBmYTcvZ3F3emR1cTlOU0FHWW15QmpobXJ3dC9MOUVvWXVXdjY0VlpK?=
 =?utf-8?B?TlgzTnNQN2ptSWUzWmZzbE5WV0dLK0VBSFRQbTZQV0hRYmJvTGJzS0hMcEYx?=
 =?utf-8?B?K1czZllnazc5QVB1ajVqOUY0NHBPclBtOVc1YkN1ZXlVelEzYlNFTFhOZUJn?=
 =?utf-8?B?NWpkeVpIcTBLWGlXWk1qSUJqZnB0S3BEa1c3L2xFMTJKZHQ3N0dub0hkSlFo?=
 =?utf-8?B?dmh0akxpOXRneXlHSmdncWVSaGM1SU56NnZlKzhaOXFOYUJObUhSMGNtWTd3?=
 =?utf-8?Q?wTv4NcALCgfcErOk=3D?=
X-Exchange-RoutingPolicyChecked: ct1K10Ba5FkEKCuI8snB+MHi9ksmzuzIlHpcgWCggkRTy8ak0NrRYXw5+rR8xbUEi74Cay1r4tUr93K8fzVKw1XsOgjNwIntfTtvI8ivR3rbBACpr63vu9c/MNSJy8ojEoIULmSDLBHaLh1ceWWFRfVqwCHZxGUeoHtHb3S1wesCDX/eUl8I7QKp6m4r7z/8TiktyXJhtLxmvFVwC1wrM0fZF47Zr2mA3HJLVcbVxF8o/yvKaXtOVIxmnmHQI0okxhQ3y6sW6tYZgWLCUspkQ/3XIMhnJHdq544jMwFz84Na+YXLIbA1HCzDfnt6q6L5dWRLPWlwAJcgZu9wFdoMxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3891bbd9-099e-49cb-ac21-08df54dd6f8e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 03:43:34.8039
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8pE2BNgv32wewq+ExyDRGfIEzkaJg2Jk+o3gZetL4ym7/EiX19DJLsxlMw3FnklBbipPAm3tagKPW36dAnnHvyh9osOCuHyAtrryeeuPhg8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF2F2B659FE
X-OriginatorOrg: intel.com

Hi Chenyu,

On 12/1/26 4:16 AM, Chen Yu wrote:
> Hi Reinette,
> 
> On Wed, Nov 25, 2026 at 03:15:04PM -0800, Reinette Chatre wrote:
>> Hi Chenyu,
>>
>>> OK, I'm also thinking of the min/max/opt clamp among different controls. As you mentioned in the cover
>>> letter, this logic can be embedded in fs/resctrl(by doing santity check in the staging buffer)
>>
>> In the cover letter I was actually trying to convey that doing this reliably and consistently in
>> resctrl filesystem is difficult and leaning towards this being done by architecture. resctrl
>> filesystem should be able to handle relationships among controls if they support the same
>> control values, but that is not guaranteed. 
>>
>> Consider, for example, the example of MPAM's min and max controls (I think region-aware may
>> have similar layout in legacy mode?):
>>
>> info/
>> └── MB/
>>     └── schemata/
>>         ├── MB/
>>         │   └── MB_MAX/
>>         └── MB_MIN/
>>
>> When in legacy mode user space can set new control values for the MB and MB_MIN controls - since
>> the MPAM driver manages the conversion from MB control value to MB_MAX control value it is not
>> obvious how resctrl filesystem can enforce the relationship.
>>
>> For now I've just left it as-is - the filesystem allows user space to write a control value to
>> the MIN control that is larger than the control value written to MAX.
>>
>> As noted this is still an open so we can discuss now as part of this RFC how best to handle this.
>>
> 
> Thanks very much for providing the direction.
> 
> [Open1]:
> 
> If I understand correctly, control_mode determines what the schemata file
> displays. I thought that in "legacy" mode, schemata would show only the legacy
> controls. In the MPAM case, shouldn't "MB" be the only control displayed in
> legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Did I miss
> a discussion about this? I expected to see only:

resctrl always intended to make new controls available for use via schemata file as
soon as they are supported. Even so, a new control may have an equivalent
control that is already supported by resctrl and in this scenario "control_mode" solves
the problem of which control is exposed via "schemata" file.

MB_L3_MIN does not have an equivalent control already supported by resctrl
and can thus always be presented via schemata file.

The history behind this can be found starting in message

	https://lore.kernel.org/lkml/aNFliMZTTUiXyZzd@e133380.arm.com/

where the term "shadow" is used. For example, quoting that message:

	"multiple different schemata entries that shadow each other (i.e., control
	the same hardware resource)."

The original proposal was to use a "#" schema prefix _just_ for the controls
that are used to back other controls. You can follow the discussion
starting with above message. 

> 
> # cat /sys/fs/resctrl/info/MB/control_mode
> [legacy] native
> # cat /sys/fs/resctrl/schemata
> MB:0=100;1=100

"legacy" and "native" are the names that came out of the discussions but
if you have better suggestions then they are very welcome.

> 
> rather than:
> 
> # cat /sys/fs/resctrl/info/MB/control_mode
> [legacy] native
> # cat /sys/fs/resctrl/schemata
> MB:0=100;1=100
> MB_L3_MIN:0=0;1=0
> 
> MB_L3_MIN is at the same level as the MB control because
> in the code it is added in the same level as MB control:
> 
> list_add_tail(&mb->r_ctrl.entry, &r->controls);
> list_add_tail(&mb_max->r_ctrl.entry, &mb->r_ctrl.emulated_by);
> list_add_tail(&mb_min->r_ctrl.entry, &r->controls);
> 
> As a result, in legacy mode the control iteration helper
> resctrl_enabled_ctrl_iter_next() iterates over both MB and MB_L3_MIN. That is
> why schemata displays both of them. I wonder for this case,

Right. MB_L3_MIN appears in both "legacy" and "native" modes since
resctrl does not currently have an equivalent.

> can we add a dummy legacy MIN control, and link the MB_L3_MIN
> under the legacy MIN control, so we can only display the controls
> in the first level?

resctrl does not currently have a "min" control. Adding a dummy
control that needs to be emulated from the beginning seems unnecessary
complexity to me. Could you please elaborate why it is required?

> 
> [Open2]:
> 
> Besides, if I understand correctly, the comparison between multiple controls
> comes down to this check:
> verify that user_min <= hw_max && user_max >= hw_min.
> 
> Intel region-aware MBA requires this sanity check, but MPAM might not. As Ben
> mentioned: "The MPAM hardware configuration is still well-defined if
> MIN is greater than MAX". So we can implement this check in the arch driver.
> 
> Can we say that min/max comparisons only happen between native controls? Since
> the legacy control does not currently support min or max, would every new
> control be a native control?

Whether a comparison is between native controls is independent from whether
it is the architecture doing the comparison as you demonstrate below.

> 
> If that assumption holds, the validation could introduce
> resctrl_arch_valid_range_bw(r, ctrl, bw) and call it from bw_validate().
> If the values are invalid, then it will be discarded from the staged_buffer
> and not reach the hardware update. I'm thinking of something like below: 
> 
> bool resctrl_arch_valid_range_bw(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
> 				 u32 bw)
> {
> 	struct resctrl_hw_ctrl *hw_ctrl = resctrl_to_arch_ctrl(ctrl);
> 
> 	if (!hw_ctrl->valid_range)
> 		return true;
> 
> 	return hw_ctrl->valid_range(r, ctrl, bw);
> }
> 
> hw_ctrl->valid_range = erdt_valid_range;
> 
> erdt_valid_range()
> {
> 	/* Do the ERDT-specific min/max/opt sanity check. */
> }
As mentioned in the final remaining open listed in the cover letter I also
believe that this is a check that should be done by the architecture and
your implementation confirms this. The concern I highlighted there is that
resctrl filesystem thus cannot guarantee a consistent interface to the user
here. For example, MPAM may return "success" when MIN is larger than MAX while
x86 returns a failure.

Reinette
