Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510534;
	b=11vz7nniDnpRGvMWHOyBsRFbBW5UJUgTUaUB3Dcb2hB4b5kSSQSDfckkUpKEeiwkAOfa
	 MwRqPYnG0zsmRzBStP9vRsVWBMPxFnnrEgUaRULWWN2gikiCZPEc5xoFqfIHoz8+s/6FQ
	 jmujaGbhYUqdo7h/zfzT9ZOsFzyFMhAywiXPol7zgn+3rTJqMLDA1W3rnTocv6Jfp7FCg
	 FOjEPhLhVVV9vH79htM0N41GULCSYaEy7Y9+b3S1DJnvi7szqYoJHuaQKj09NsrzmFHGv
	 UytlRPVBOZioGyRG8ThHiF5uyG1l5tAWMfV2vHNqiblC+3yIQwoCFxH7Mb7lJw8uHBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510534;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=4idZkq69Xxsj8tjMRFtx2PPNstNRXYdh/Bp8zw4zUaA=;
	b=P9Wfy9JTeiC7OoFs4AEr0SFwpN59bQdbq3MRelRcDP3CV9doYdgQ9A0mxSa68aMxnApC
	 qSqaOvP1JBMDNpNAgRKb12wnf5f7FjlkVK5auSEniic6RXmMRwgQ6hOnUqr33d9VsEVSM
	 1zWd0jsyKeoSP1CWf6B5grkbbr0JUu3OCzmMyteI9CKMGDulkzBGAVzN+wU5Qd16L+hIa
	 BFgufjPKnKjVcIiin60kWj8I+LKFJ1R7U5OaDXkaJF3fMwDXXvpfjc1uLmhSzP5f7rIpZ
	 79ovgFL/LCV7i77Rp6KQOXyy5Df/ay7rCJ2ycIMHbcd3Fq6X+LeLKIMrPE9RazWAl6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DHDWctb6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56207606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56207606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DHDWctb6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797510535; x=1829046535;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=4idZkq69Xxsj8tjMRFtx2PPNstNRXYdh/Bp8zw4zUaA=;
  b=DHDWctb6orKltUO9eZY/D/drfkw3JyDMmcnhWXRuhGvox6nwhrzJEA8D
   NCJ2GpgkNN9JYvLLrEj2BQWkYw4Jj9nBc7l1CWH+2DYZkSlo4lakT6ue7
   0ZpgelEcxo9GadYxGagfd7NBxjZxPK2Ee/xYQfAiP3caAzsuIauhGiNnd
   MiFhj7SZjuV1bnJhOgzHNT/1bM78+BoFq0Eil0u6+uF9By2u8u0LNqJWR
   npmNsYrYEvv/zxYjQEB3tL4AzCAozjgEOCY7G9ys6jCgTFR86Qdmo9p4w
   h4admbF/bZFaXw4nMMm5vlHSVmwEIZpwVpxZhm0Fzq+8VPfO5fDkXzF+w
   w==;
X-CSE-ConnectionGUID: PmIUuv9oTkWjcloEkr1QNg==
X-CSE-MsgGUID: 4n/HQ7zJTsyZvKT7o/NW4w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6502299"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6502299"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:28:54 -0800
X-CSE-ConnectionGUID: CIwUHJtiQhy3uP6clFj5xA==
X-CSE-MsgGUID: HJ9m+EI3SR6WLp7unYYkbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17515961"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:28:53 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:28:53 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:28:53 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.8) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:28:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LG/cZ8bkOhLQBiXVweVoLD2xGgzX/Mo+4Lp9xxRB+NY4pazhKryIVWZDvDQZAG74vSgOJxtqMO9sJryt4gfPTcoKQLBlKEaLE5HMI2SchW7nxYNuHitFsfugE1lUcfLp/YraKJpF37JNEfnjBgb9HL9WHzBUatVbalkjis15pLSaJN9gn+LzgWeT4O59B6gKe7TiNGxPsShxZ3EiyC14UC3WNFhYp/DCwdkIEMACbmgjM8tSk1QWl0askO2VioHcjMLfs0r7Vr42tStGWTIxbH3YQEe7Ax9+Tx/gyZKkv26burRTnWrJtsXKfP5HlLXxmFw4t9zCRjKoerqMmRkrGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4idZkq69Xxsj8tjMRFtx2PPNstNRXYdh/Bp8zw4zUaA=;
 b=YSdw4ODVhu4SyzjL4qvl5xK4skHClnEg7QF2s0MFB4IXHnCEHu07NdJDLlGAqh8M+iwLNrKaiVbI0uXcbCKqxnzHUkF0Q4Vt7N1eVKsH7tOkghcqVaLW0QHLuipOTPcg2sIKXQpFYYwku0mszl681opJuwDjIcH5awSWb9J/rRA2iAktTKpl/RtkDtzyVxgguNZedMWyItcQpG4jG5xIyjQcSu0fewNp6G0ldM+pX7+wYVeJYfqa2K5VZv4bRn8aM/FS22Xqnvvkhvj0YvImqvOr8RVhwwxZY6a1C6wTnXc+ljqA3XiBZ1JB60RfdYffTl6iDz0W4D58J6pp9qZUOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 DS7PR11MB6016.namprd11.prod.outlook.com (2603:10b6:8:75::20) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Thu, 17 Dec 2026 12:28:48 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 12:28:48 +0000
Date: Thu, 17 Dec 2026 20:17:51 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Shrikanth Hegde <sshegde@linux.ibm.com>
CC: Jirka Hladky <jhladky@redhat.com>, Tim Chen <tim.c.chen@linux.intel.com>,
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>, K Prateek Nayak
	<kprateek.nayak@amd.com>, Juri Lelli <juri.lelli@redhat.com>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, <linux-kernel@vger.kernel.org>, "Hang
 Zhengyang" <hang.zhengyang1010@gmail.com>, Jemmy Wong
	<jemmywong512@gmail.com>, Phil Auld <pauld@redhat.com>
Subject: Re: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor
 until the second NUMA sweep
Message-ID: <ayPS74A51duCV52t@chenyu-dev>
References: <cover.1796981894.git.yu.c.chen@intel.com>
 <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
 <CAE4VaGBaBaZeTCfmMvW8Jm+8hAHnsiepJ33eOZ_Z+FQwNys7VQ@mail.gmail.com>
 <69e4ce56920ab98fbc3972c969bbc1f56eb9f0a8.camel@linux.intel.com>
 <7f22bdb2-1ea3-4dd4-aa48-648056bbd02e@linux.ibm.com>
 <CAE4VaGC8Ek3_k+pq1uUnjEOiDnv2SooeW3Cfb+CvNKO+2nezmA@mail.gmail.com>
 <ayKEhIygu79WYH5t@chenyu-dev>
 <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e1cd8c93-0831-45ab-ac3b-5ca517f1cb51@linux.ibm.com>
X-ClientProxiedBy: SG2PR01CA0183.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::16) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|DS7PR11MB6016:EE_
X-MS-Office365-Filtering-Correlation-Id: eee7bf1d-96e2-42e3-5a8b-08df5c394d01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|22082099003|18002099003|261022075727099003|10067099003|261022105027099003|261021135927099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: CHyYFq5BzNirEpYa/j/z+UGbP8VaYQBIYra1uILzaoXgY6I+QITb9pMr36rrovTnAZ+WGEZKhJphP/y3hd5USuc51ygqrKzpFG+Jxv3BVy2eh0DxY09YWzM5sY/kPXbGNDlcZ891or+t0PgA2CFOhEjm7xkBUbSGgk6mMdKVjWMZD7jEz3/r5FGxsxOMgdJ5VSy6GRLkE0Z/bZzVzggVdNnCg5uPmJIAK2nXw54izPEmEIYNt1XOIkfGR/eMX7A3Q9JOxNaYe8CfbYYzdIadZwQDENCY+xYg92pUKkDHKWbO6ig9U7Nn4D5Vf4rtjK5Mv5EtOwZWUr6usDZDzTUWhagz5mOfBBtjcQIzk3uRsqTSMdvdXxOI1c90fySXvN2lLV2mCxrISyNzXUgERhdJNOY7yQStgxUcX9mGJASr9x4YCl6faLeDUiWKQORPr/SyT84EABklxVnstMkdY4n2/KvYc44zjdjXk1TnNtCxvx/gEcFkRpN/igVFDKiztuat7xpgIUm2hNxL2Np8R8RqpEhc/jE0ghmZExHwvNN9ZFy8TfztfoTyyr5hNVeYF3XyjNi774YWoEJVG2oiBVxZyCFWJ4SOihCiKmlAwnDmcGIBMc3cVDDm1ztPldZyLjbU
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(22082099003)(18002099003)(261022075727099003)(10067099003)(261022105027099003)(261021135927099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVJUK0srT0swSVVZd3ROYUc4eDkxVk1oNGZwdnYwR1BXcERWdmJwRVJ0YTJk?=
 =?utf-8?B?RVVjdWl3NGpubjNjNEFYRk5hL2hiTlVZbXFCelN4K0duVDV1S21zM2M5cnR4?=
 =?utf-8?B?RHlpMXVyeSsyQnBuQ1V0SzNNKzRMK3haa1NlSjVzUHZ1VFQ1U3kydzVWSGlB?=
 =?utf-8?B?ZytVK0phTlJKTnJjZEtsMSt0VEpTTzRBTm14WlhPdGtzYzM1WnNFdDA1aCtl?=
 =?utf-8?B?V21scWwyL2I0N05GSHhxZG16VzVjaFNzSWFiNTVKVksxUEVxRldFdjlYSFU4?=
 =?utf-8?B?b29uQXg5QkNxVm9IS2J6bDNFaGJ4VHQwZnFIb0F2V01RN0dwRHN2T29TSEJw?=
 =?utf-8?B?bGFRRzRqNFVSeEhzM25CMkQ1bExBMXdZWnY2K1pBT3JFRzVTTGxEZ0VOSG5l?=
 =?utf-8?B?dFBmQUNmVGY0Tkkrb2hPNEFDOHM5a2t1eStPV2lFZDFFSDdOWkFTbWJHS28w?=
 =?utf-8?B?TGdjV1dpWk90WUQ3ajBzMENXLzZrVWcxN2o3Kzl2b3pSeG5xOGxRMHMzL1NM?=
 =?utf-8?B?SVQydHZCLzNMbWFSUnpKRVVES0M1NzRrVmxWaG9hY2pmZHRaRlpMV3IwUWtT?=
 =?utf-8?B?TW8zdXY2QTJSTmsweE1kbmx6V3ByQkM1UzZHUFdzc0o3Y0ZvRnlTMG51a2tm?=
 =?utf-8?B?NEEwYVhHYzNnVUVnYWpXL1g5MlJuclVlT0VEaWo4L3ZVd2oyOFA0ZWNULzJZ?=
 =?utf-8?B?dC9NNklUeFhzN0ZucCtEczhSZkpvb1VBbzE2ZDRQN1NndGJ6b1BhaUpUSTQz?=
 =?utf-8?B?YTE3dkx3azQ4MTU4RlcwZmJ1a2FiRERtVGFLcE8wVUNyaVhjSGpjM3hHNnBJ?=
 =?utf-8?B?QllQaUppNGM1QW5xTGdIYUxQNldqYjVSc1pDc1lPNDBWamR6SWNrTkRoQzc4?=
 =?utf-8?B?QlBDclYza2EwcjhENFRrUmRGVlo0QjhpdHF1OU9PYnFkbWVxKzQvRm9FZmpo?=
 =?utf-8?B?UjBVeWdSRkM2cCtKTDVhRWt4QlFDMjZDc1Y1Q0ZSS0t1UER3UW9wblNhVGVX?=
 =?utf-8?B?VytOenVydW9vZVdPWUFva1EycDVNOEZzTUl4UDROSWF6MjRKRDNJZUJUbkRr?=
 =?utf-8?B?ZTFFTTJxTG90aEl1bzZvWGFRZEg5bEl3VjFMWUVHYStiZjN0aUhMcEdrNUdl?=
 =?utf-8?B?WVZSYklaMTkrbGd1MitTL3JjR1ZYaW1qTGIwejFtRjFYY1RHNU5iVHdPd0wy?=
 =?utf-8?B?RUtxcytQTVc0UnpLQXduVXd6TlZZdHNkSUo4dWtwMDRlUHlTOXk0YTExb0Jh?=
 =?utf-8?B?SVVvRXFPTzhIdjM0QmdYaUpySzRHdTlYSkpqSG1LMDM1MmxxeHhsTXdJRFpD?=
 =?utf-8?B?c2JabVlhbUNoZWpZbjcxMVRXclZHVlExb0tGSFlFTDdYK1gwOU9DT0JzT3ph?=
 =?utf-8?B?RmRJTk0xN3N1UmV4Y0tlWVB3TFp0b0w0NXFsSGNteHFid0w3OUFvNFZJaHdD?=
 =?utf-8?B?QnlmVjhGRzFQSGQ2VFpwQ1kyV3NzTWlNODRJUzVaTGdrS0JFdDkwWENVNXNJ?=
 =?utf-8?B?QlJiR3c1N0UrT3Y3ZWlpU3BKUHpFODd3b29lUjIxbkkvdUUrNzAvRTRKUzY3?=
 =?utf-8?B?aFNyZEhRWWtYOGxTdGl1Tk52bFIxRW04Q285SlB1S2IyVTUzcUgybWk4ZUFT?=
 =?utf-8?B?RGFwWW9CblRMMDA3NlhBZFJpcG9lNThKTktVMklRUWJxT3hNRUxIOEpJak4y?=
 =?utf-8?B?UWo1TUd5RWZjcTgwQkNEc0R2WDdFOHRUUVY3ZWdFZVhkSWpiNmdqWllaNFJK?=
 =?utf-8?B?OHBndGMzcU4xR05NT0hYNmk0bXJZbWhyWVhCWXllWE5LcWIvemtMWFFlUVo5?=
 =?utf-8?B?M2NOTjYwYVltOVlBd1dmWVNrUlRpQlkzVXpwbHpCRk9yQ2t6dHo2bmpZVXFY?=
 =?utf-8?B?L244SGdGY2JFWEpQRlFraE5BcG9neXpFVUdVd1owOE9rcUdyVFhQRyt0NFVx?=
 =?utf-8?B?dHRjYkZOQUhjTnJOeXNCdEk2NkJIc1hsMUtvUU5MQzZObzNkTFkvcmRlOGk2?=
 =?utf-8?B?Q0ZESGpOY0wxZDAzOHFoR2JRWTBvZVlRNzlLM3l2SUZBMTZRM2s0c3VmbHk5?=
 =?utf-8?B?TEQveXkxS1AyUjBFdHBFTTVzR0NtenVyZXNUM2gzQ1l0eFpnc3JWNkJ3aWlP?=
 =?utf-8?B?UVhUdzgySkdPeDhDdWNNbjY5ekFiMlBZM1VDaFg2NFNEci9lK0VtWjFLd2Ju?=
 =?utf-8?B?b2h0aHhrTndpaVM5SnJJdDhkcS9Lanl5M3Y5WmFrbDhaUTg4UUovRnVaRTk3?=
 =?utf-8?B?eXo5ZHlYTE44TXVja0V6Vk12T0VXL2Q1dlFVb0tDLzBBbmV1TnZ3akcwNEpZ?=
 =?utf-8?B?OGsrSzJocmpRQjZZS2twVXplQUNuS3hsSTJFV3BZNWhLbzdyRGpKdz09?=
X-Exchange-RoutingPolicyChecked: YQvOT/ckAIOWFqbY41epcwoWNh/+OLRmnXtVF7w0Jxm8T8/tshg5UDvsvmTfkH1+S6RBX1Fc+YDdN8NJcpueftB4XQVOU1MCZHZM5iH2XJVhaY7uyS5Kt92yyg1APT/16KQAbqis8rB6URPNUSb0YuIvqrmUCAnHCNTwJSXPd8KBky8sXQ4SESCmlOpvfICxu7LJVAfZDBnCw9MV3AgMFuidRo/piNgZ6KlwmMFYA55D/Ug+MaxZJwZG6YM1d86vmCBlkK4DrdJR+ZSM4BtVU8b25mk6qcOApiW+Na/tW4i9wSHMKQvFatxh9noFGHXi6Tk2wrZAysOXOB8m4V2D9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: eee7bf1d-96e2-42e3-5a8b-08df5c394d01
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:28:48.7301
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fm3sXJdhsMADsH2OeDNwkL0U0BwkHaMiybehyj2+NAgcHMI9cf7bwmCTyVmeZSVY7CV8iEbq964O/+NZ73BkoQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6016
X-OriginatorOrg: intel.com

Hello Shrikanth，

On Wed, Dec 16, 2026 at 07:22:33PM +0530, Shrikanth Hegde wrote:
> Hi Chen Yu, Jirka,
> 
> Thanks for running the experiments and providing the data.
> 
> On 12/16/26 6:01 PM, Chen Yu wrote:
> > > Thanks for looking into this.
> > > 
> > > On Sat, Dec 12, 2026 at 4:37 PM Shrikanth Hegde wrote:
> > > With a stress-ng sem process keeping both its threads busy,
> > > nr_running_avg settles at 1 (the integer average with divisor 2 never
> > > reaches 2), so:
> > > 
> > >    !(1 * cpu_smt_num_threads * 5 < scale * sd_llc_size)
> > >     = !(1 * 4 * 5 < 1 * 8 * 4)
> > >     = !(20 < 32) = false, valid
> > > 
> > > so invalid_llc_nr() lets these processes through, and the capacity
> > > check lets them through too: with llc_bytes == 0 a zero-footprint
> > > process compares 0 < 0. Both gates pass, and the processes stay
> > > aggregated.
> > > 
> > Ah, nice catch, how about:
> > 
> > diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> > index c6f594f2d764..2c54ebfff40c 100644
> > --- a/kernel/sched/fair.c
> > +++ b/kernel/sched/fair.c
> > @@ -1442,6 +1442,9 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
> >   		 * excluded.
> >   		 */
> >   		llc = sd->llc_bytes;
> > +		if (!llc)
> > +			return true;
> > +
> >   		footprint = READ_ONCE(grp->footprint);
> 
> That's only temporary and masking the issue instead no?
> 
> Moment any arch, (powerpc) fills the info, then you will run into same issue.
>

Right, populating the cache info is the first choice.
While the !llc check could be used as a gatekeeper for new arch if it does
not populate the info - if the LLC is unavailable, there is no need to compare
it with the NUMA-balanced provided footprint, or RSS, just skip cache-aware
scheduling to avoid the risk of over-aggregation.

> >   		/*
> > -- 2.25.1
> > > > with scale == 1, one shouldn't see all threads on 1 SMT4 core,
> > > > while other cores are completely idle. That is expected behaviour
> > > > irrespective of SMT value.
> 
> > > To be precise, the packing is node-level, not within one core: the 32
> > > busy threads of 16 instances end up on node 0's 20 SMT4 cores (9.3 of
> > > its 10 LLCs, 18.3 cores in run averages), with node 8 essentially
> > > empty (32.0 / 0.0 placement samples). Without CAS the same run
> > > spreads to 21.2 / 10.8. The cost is staying confined to half the
> > > machine with SMT4 sharing.
> 
> That means Cache aware scheduler is working as expected rather and
> i expect this behaviour consistent across any arch spanning multiple NUMA
> nodes then. But let me see if i see any quirks.
>

Yes, cross-node task aggregation is allowed. In llc_balance(), we skip domains
with the SD_SHARE_LLC flag, for domains above that, including NUMA domains, it
is legitimate to mark them as aggregation candidates. Although there is an
issue during cross-node task aggregation -> it always choose the first
LLC within a node as the source group[1], but it should not have any impact
in Jirka's scenario.

[1] https://lore.kernel.org/lkml/497d83de86d54fc3a390862f23cd6a57@hygon.cn/

> > It looks like there is a small window between task_cache_work() resetting
> > grp->cpu and account_mm_sched() resetting p->preferred_llc, and the benchmark
> > is sensitive to the stale p->preferred_llc. We rely on account_mm_sched() to
> > reset p->preferred_llc because it involves per-rq statistic calculation.
> > 
> > I'm curious why the RSS floor check helps recover x86 but not Power9.
> > I'll try to see if I can reproduce the issue
> > stress-ng --sem 16 --verbose --oomable --metrics-brief --no-rand-seed -t 23
> > 
> 
> I am wondering that too. Maybe different number of --sem based on the core
> count and numa count might help.
>

I did a similar test on Intel Xeon with current series applied on top of sched/core,
but can not reproduce the large regression. Might need Jirka's environment for
investigating why it failed.

  stress-ng sem: CAS off (baseline) vs CAS on
  Host:    (160 CPUs, 1 NUMA node, no SMT, 4 LLCs x 40 CPUs)
  Kernel:  7.4.0-rc6-cas-footprint+
  Command: stress-ng --sem N --verbose --oomable --metrics-brief --no-rand-seed -t 23
  Setup:   governor=performance, turbo off, C-states deeper than C1 off,
           numa_balancing=1, aggr_tolerance=1 (default), not pinned
  Runs:    5 rounds per N, CAS off/on back to back, order alternated
  Metric:  bogo ops/s (real time), higher is better; mean / stderr%

    N  threads |   CAS off ops/s  stderr |   CAS on ops/s  stderr |    DIFF | same LLC off/on | result
    8     16   |     6,754,102   13.54%  |    19,047,806    0.46%  | +182.0% |   17.8% / 100% | improved
   16     32   |    13,482,675   14.62%  |    38,054,633    0.43%  | +182.3% |   24.1% / 100% | improved
   40     80   |    49,670,885    9.61%  |    95,648,447    0.12%  |  +92.6% |   46.7% / 100% | improved
   80    160   |   200,002,188    0.67%  |   194,374,228    0.24%  |   -2.8% |   98.5% / 99.9% | small regress 

thanks,
Chenyu 
