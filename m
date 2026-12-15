Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354030;
	b=t4XE9tEqXfOtg/SOO2C0T0Dy03GfSWN9DX9JJSWs34mb7nx3oglmgqGCvGNc0OxCeUxR
	 N8NQeiWoilrUo+utMKeKbwSqH2h5SG4AWXmjgmrcY7fib21suK8UOES62K17dxOsDJ0mg
	 VNMLrmdZ9EEL8pXdyZ86QvGtX+2iITRyc7m4rUYOiTy3uTWCE3RhlGP1Kz7yOKbJ5Etkb
	 W7L2IJP/nHcaIPDmr8Rd5zwqBUkRtDplYU1gz7Bj0Ndv/N11c9iSG1F4oK5ZAijSJPTye
	 p9+dsetwUKrVjnLVpIDwTz6+8/A5nAcqkXLqTY9H5i1xemwgESOHWV5ExRoXP5cnKGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354030;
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
	bh=QiI2g8XQgKeu5AWm9qHB2lnW6/u1F5KN+1ZHOYobHGs=;
	b=iXnAvZmw5JUrEDsOXen1Y6OauvG1wjfewHSjonJHsXCaaQLcIbh70Y+Dz4lKn3Fs0Xx5
	 T4Xwv3IvUssXQg+sDPUMWfrs74R8mmu3FAC+J3l6663tMHAouR1Q7QrePdGQcThksowhe
	 LQ+3wMrxWNBntV00Ico19DqnSC30hxhHnFOf35hd29FABeiX7tEx925XcH8KYT7fwWiTu
	 KxO869DSa9V6f/L0ZJrOIjpj0iH4SShaJadrq4qJoDWtaRom61qmqoAxx8ajQ7bShsf5R
	 BkLaO2HK0DDUtq2E3qaryYN5a6e6vacstWMgCSya6IJeHsyiln5hcSJop0LCXVxXJfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=focrdYvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E412606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E412606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=focrdYvB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797354031; x=1828890031;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QiI2g8XQgKeu5AWm9qHB2lnW6/u1F5KN+1ZHOYobHGs=;
  b=focrdYvBjwNC9ifgx8LVRg07lgcZjPDA3T21jy/0XH2PfZQQz3htdSNR
   Mk5aaecXMnc2INM1o86cnBB16XdZLazDvQbsoAaUXZF3jRVgQtTU2IptV
   52i9qfxEoNeCw8v7I1V2rciTp32dXvhwNUWwcbetU9n634SgPDd5Y1UVx
   mIRjbzpGQOBPhwDHaHJHM6r0oxvwF+RR6lqMWtT9GIoAF6dm2se0IDj3F
   txl4EIEaI6/aAwYuVwumw7s6049BQNxf7sWRsCFpHA66+UJS1QRbf/jEK
   gjx9isKZUgDMOxfjnZxS9xLF7M38ThsNhsDg9+A8md2tHHFURB7oKu2bU
   w==;
X-CSE-ConnectionGUID: mPw1oRfVTMe5rQpDJqCGJQ==
X-CSE-MsgGUID: 7OKJ3XJUQwuYfXrh1+q5qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6309728"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6309728"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 09:00:29 -0800
X-CSE-ConnectionGUID: 7DyNlPssRkm1f4qOmRacbg==
X-CSE-MsgGUID: vAS8B/QOSKmiRGimtFbk3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="8603420"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 09:00:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 09:00:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 09:00:28 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.11) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 09:00:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wI/VNSBZYGjsG+kt/5E97MUjb3q1DDnC1UQf/BRe99YAonkbWLxDiB3A6iXg8CS4m7ygRIHlXjYEBj3RlkNEmq8biHrfVRZeg6G31RY3NN2CpEVm8Ka7qMLboERhMHFdjouDggsGb2zoYJlGffWvkZR4/MOw6ezyRdxdZPtZazvp/JTm/ZGxKFH/N4zetvd8LDAM9Y4c/77ZsjBc2cV4p9YLobJBj+6uTqlPZSZsBqPDZ9b5FoiH7hnIkFavdnDkRR+9GZ/4ZS/GA+5SaV7Xu8wZjq8vqLPViiWlifTbL+8pzGHqbQImKcsZhUlees5TRLCx1jv3yseA+O1e3Kvdpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QiI2g8XQgKeu5AWm9qHB2lnW6/u1F5KN+1ZHOYobHGs=;
 b=DiujojcXBsk4FUJf2e7nVEeK4dE/tSxCdfwZIAzk7P0czhp396aef5oUENjA9ssnN5NaS+aZ+kk0uF847UPzUvb59mDnZJ5jWtjXLKAao8Ht9b7iTomidciTf865v2TT2jI0tHGUaiJj0JlRrcJyg3W+xQ/bWFjMxFtbFmlfFiTj78KY5m1TNYixrR1u28M4wjWaM2fPjsbhq9i2o3uW8LNIWW4lcuNjOYrhhfv4nflMlA6QSrX3TAfQ+7oAGSP1Qmz53QdU2XM8Mev5lvE/V4Vjn5xGI9P5UbPSwYcbjVJWxFcbewFe8kCbSbbZVWgRmf4FExGiD/I7lM8PN66ODg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by DS0PR11MB7970.namprd11.prod.outlook.com (2603:10b6:8:121::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 17:00:24 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 17:00:24 +0000
Message-ID: <d9a8c28f-5f79-441f-b271-f2c0153f998f@intel.com>
Date: Tue, 15 Dec 2026 09:00:20 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [External] Re: [RFC v3] arm,x86,fs/resctrl: Generic schema
 description Proof of Concept
To: yunhui cui <cuiyunhui@bytedance.com>
CC: Chen Yu <yu.c.chen@intel.com>, Tony Luck <tony.luck@intel.com>, Ben Horgan
	<ben.horgan@arm.com>, James Morse <james.morse@arm.com>, Dave Martin
	<Dave.Martin@arm.com>, Babu Moger <babu.moger@amd.com>, Drew Fustini
	<fustini@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>, Jinjie Ruan
	<ruanjinjie@huawei.com>, Borislav Petkov <bp@alien8.de>, Thomas Gleixner
	<tglx@linutronix.de>, Dave Hansen <dave.hansen@linux.intel.com>, Peter Newman
	<peternewman@google.com>, "chen.yu@linux.dev x86@kernel.org"
	<x86@kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
 <aw66r2eyLGOTHXXF@chenyu-dev>
 <b093f7b6-384a-4d16-9b98-caeb4161d825@intel.com>
 <CAEEQ3wmAWvd4Tk8SneS8UGoCpSdWrnyD0Nud5gfnyCGC4P03eA@mail.gmail.com>
 <7b299558-29e9-4f44-9870-28677efa54a3@intel.com>
 <CAEEQ3wnDP6HR-WW=pm30w7YYcEiBjHvNgNdHhH_t5ZQdA59A_A@mail.gmail.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <CAEEQ3wnDP6HR-WW=pm30w7YYcEiBjHvNgNdHhH_t5ZQdA59A_A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0267.namprd03.prod.outlook.com
 (2603:10b6:303:b4::32) To IA0PR11MB8379.namprd11.prod.outlook.com
 (2603:10b6:208:488::20)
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|DS0PR11MB7970:EE_
X-MS-Office365-Filtering-Correlation-Id: e0adf1fe-0f7c-4b57-4dfe-08df5acce941
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|56012099006|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261021121427099003|261021135927099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1dqnfbOu/5nkKkdKMjNKsSBezSyShaJD3XGSIj6D89wpedwyFD6DrQourJwQi14IA366UcdeGNEibgYqjz113Fr4zMpJ2HeNARtuvWw7bs9md9LtKovmf4SQzac1hdJfFi7UZ+I+ZkteexPCiw23InTzVaJlTmkDR+g/hp9vtstUYqaC+o1jPaA9+gWt7vUeF5zbWihdFE/00kWarRJKey4Xd1GmXe/k5uw1gvi/8D3NNgbA6mmI+PdMAmCIpvwiDhtpRvASpCvmlebxQcLwaST3FPhJ8m0w1SiZtAk27rjEHBoTC6h2ccLLwgZH/VxntTkLyh2V/EqBDhUeIM/vLfvt0mOH8zRslQCdRYgQrBnFDym5dcUIuLtTO5DjBKzbs/dJ8biC4aUwiryxS+fBUq5r5Iavwui+SyOLnLN8QA/FsmV0cjSXHpp62Mckubadvfo5LrZ+VdhDWSF6xzESteBrISymT2juEEQ6cKJ4DaXOhnM4S0/rvXkW/OfSXa7tJpn/NkSISUmPT6ENJDZPm+OFIU4SSJZ0nTv+PE5kGPNBOYv+JbUZul1XSfaasbkxrWVoClrxOW4fDQyLPjHWLKFVzxG6g+6PUvBKvKi77r/mqtyNwaZVB0NEorB2CFvK3WK2wsLvcjHDFWhcqP6/TKvabKylmzSuN34DDZKljlE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021121427099003)(261021135927099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkplSXdYU01mcGptVThlTnA5VE1wZ0JOR0ZxVERuazBHenRuOFFsSmZRNVpS?=
 =?utf-8?B?TFNBejI2OFp6OEVvbjdaQmIwNjhYTkJybVFKQVE1Sno4M0hWSjFBVDFLS283?=
 =?utf-8?B?UENnZWJaVnhvTzhYWVFuVzExZW1xUUd4TENaQkpOeDlsTVdSZ0ozV29Ec052?=
 =?utf-8?B?ZGo0K2tXNUxsdkhoQWlQZy8wV2VoN1lublpaVG8rbXNQV0ovc1JrSmYvMzBz?=
 =?utf-8?B?dmhpYWZGUmI2U3Z2VTkvcGlpblFhY2FTRktVVStZdmh3QVFOaEJoMmFCV2Jz?=
 =?utf-8?B?VXN2aXFQb3pGU3RuRExMR0MyalM0NVhXMlV1MUFBZDhWbWdhTlJoRXVUQkpV?=
 =?utf-8?B?bTgxeUdlcGJZZjVtS0tDSkZoU0pUd1BkTzZVRkZBclQ4Zlg3Y1p5S29kQTcy?=
 =?utf-8?B?TmR6eVhvNmliTG1rRThocFdnS1k2Q1VzclBrV0tKa0FHdmZEVTBPYkplNzdD?=
 =?utf-8?B?SXBBYzYyQmJqS0E3SEdzN0RvSWVISmtBRHhaZTNKUG1mZVlqU0lTSmJuUStN?=
 =?utf-8?B?N0JiWlhpQ0JXVWtjS1ZKR3dhWkNOdjZYNU5Xb29EWDh1Qm1mYWo4Rkx6anBs?=
 =?utf-8?B?ZENjTG00VEZMVEtlRUQzVXR0UjZ2RnNHRDhoTUlmWUoxaG9iNVBTdlNJd0sx?=
 =?utf-8?B?Rm1KT1MrRGN5eTd1amRQRDlybDNYWVc5THE3d1JzUHY0Z0txTUhqWjhob2VV?=
 =?utf-8?B?S3VqQ2wxbGJMVG1BalovQ0dpSzBYU3FwcC81d3lDS05aWG9oWFRvOTEwMmRJ?=
 =?utf-8?B?ZDF2VXBtS0FrOFN0Ukx1QmgyenhFWEdRc0JFcjhNRFRHL0Mwc0dRVi9OYi9X?=
 =?utf-8?B?eHlMNndPMDJkam9McFNQWjhDNE5KQUo2cmJtUVk4YXRLMWhmb0h2TkJCaDgv?=
 =?utf-8?B?b1RML3BPbWxISUFPM3Z6Sm83ZTZEOGg3UVE2Q3ZWMytrWm9LT1NDU0dwTVBw?=
 =?utf-8?B?RW1pMENiTWVvRHY1VGJYeGxBR1hQSlFwOHJWYS94bXRZWjlZcTVVVXhzTEh5?=
 =?utf-8?B?RWpYS2E3MU4xbm9lT05PbGlaYnowZysyR2tob1VBWXBKYnJlcXd0L0tpSjJo?=
 =?utf-8?B?OTFiK29nWEI1dDBESnJ4NWFCeDNFZDNzakpwZCtURHdpdDNxcENWYXVkcU1P?=
 =?utf-8?B?UVVMbXBtZ0Z0Q29JV2JLcFFBbUVvOVdJSHhKeGJ1OW1DdmVKOE5wTmwxa2xv?=
 =?utf-8?B?d3M1dkpxU1EzSWxwSVVrd0RuajV1VUF2M0ZCemlrY2JtT2RWRGtpWmFmTHNn?=
 =?utf-8?B?VWxNUDhlSCtJYUhqTVBtUDBlRWszM3c2d2U3UFU0WW9PRGVMWDBRL05jdHNZ?=
 =?utf-8?B?eWl0YXJKMVdoaDQyZmkrKzVrZEtNYmdZNGdRZ3I2czJiRk5RMkVvYXBQcm1l?=
 =?utf-8?B?WWdraWUreG00cHZ3K20zaEZXRWhoSzR4YmpaOTEyRVBZNFU1c0NPM1dWYUg5?=
 =?utf-8?B?YnVvQU0rcCtITUg3UVBLLzVaM1RVRWg1ajRHRk82QWRUYmJMaUZ2d0ZQc01a?=
 =?utf-8?B?d0tIWnlMVFo4Z1JTbHFhK0tGVGVJczJQNUlFY1VETllybDZhdWdieDMzR05H?=
 =?utf-8?B?STF3MTdkMTkwODdUaDc4bVF6VWI3QjlPTWJoZXkxSmQyb0UyQ2dybjZGaDN6?=
 =?utf-8?B?U1JMUmx3dExIZDM3NzRiTldyOGhGOHhGT1YzeEhwNmlQTDYwb1ZjaU1HL3F0?=
 =?utf-8?B?SDE4VW0veTZHM2tZU0gvTnQ3RTZlZzUwdjBBb0NwUjVIK3hpdUg5WEs1SGcz?=
 =?utf-8?B?bUl1VHV1RXBSRkRweDM5VHBaTVcvSUxJRk53MEsvRDJxSEVWTmRHd1A5ZVlM?=
 =?utf-8?B?OUpQbnVjY1hldWlnNU90eDJLZVVNK2lDVnZTekRVSUc5Wk9xYU9IVmhqeHVE?=
 =?utf-8?B?RVRQWmNQZkljVFdkZktKYlNKay9DVGpIdFB2OUZXU1RSM0g5VlhEWWZNZkdp?=
 =?utf-8?B?L3N0blpxVDVVMHNOZFhIdnU4SEhaN2QxaEdhczh0Y3dnSE1GbFZVYlVKN3ZK?=
 =?utf-8?B?SEdJL3Y4MFFOZFJhVHlEOHdrRyt6aVRiOTNIYkhVc3ZKOExCZUtGZDc5M1dM?=
 =?utf-8?B?MUttQTE4VWVSVWtUbVh1QlRYWmJXKzlyZWVBWVBEaXI5YnhnMDFRYWFrY0VG?=
 =?utf-8?B?Vk9tNUZubVVIREk5dWIxM2hSNEswdTJQcW9OcmNsKzFrSko4ZnVhTEZrSWJB?=
 =?utf-8?B?Mi9nbkdaT3JmcjZJMk9iSnphSnp5YXZWcEs5akcrWlZtNDZhQm5YaXcwV0tT?=
 =?utf-8?B?MG5ydnJKUWx4ZmxUSTUvYjB6M3BIVHU1V2hEYkNZUldINlMxRmFFejVEWk9o?=
 =?utf-8?B?WXRTUmZXWmtNakEvNW1Cc1huSmFuQm5yMGtLRHBMM2t4ZVFKZjVwRTBJTHUw?=
 =?utf-8?Q?rI6+vRxob05nGPts=3D?=
X-Exchange-RoutingPolicyChecked: oq6O1/I+rWZYxK8IbKJYjYDaV36X0b2dbnO7/JzQHajV4jS5lZCuRSpk/SwtANw+tNhNzPx69J58vmJea5rySDuARYRGAVGf06PaUKsmKlPIKgaEyya2M+BA7s9nH9L/7Dxxt98HikZOEQWyY7QXTGGnM3hJPB1l2F8vtGddtBbRx/GGhQ5LD6rnlN6+YogYrKi+fgtNf7hd3h7nR3cbIay2BGkYl2lZvhBLiSCyF85YZ5xWe7l8rRAGSPZuIqJNqUj3Y5y5CVNoM81PhSU/cPtxpPV3njQqNuoqcsrhDl+zWywdwuMm1iKsaldGuPr3HaNwYX5WhLgubTjnt8rfWA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e0adf1fe-0f7c-4b57-4dfe-08df5acce941
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:00:24.4961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7k3gWUXYe1gbbqZRdrkbpLpAJswe9TE+7MtAA8eE7dEPprStcLSbiCfDU5sTHS2a1hVmdtPC+zS/NkUafboCLF4S0qSGO4zEdbs581OjIhI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7970
X-OriginatorOrg: intel.com

Hi Yunhui,

On 12/15/26 4:10 AM, yunhui cui wrote:
>> On 12/13/26 11:49 PM, yunhui cui wrote:
>> ...
>>>
>>> control_mode can currently be switched at any time, including after the
>>> resource is already in use: the default group holds tasks and CPUs, its
>>> schemata may already be configured, and non-default groups may exist.
>>> Since control values may be reset on a mode switch, switching on a live
>>> system can change the effective controls, not just the interface the user
>>> sees.
>>>
>>> Is a switch on an already-configured resource intended to be allowed, and
>>> if so, what should happen to its existing control values?
>> User space can switch the control mode at any time after resctrl mount. For
>> controls that have 1:1 relationship between legacy and backing control the
>> control mode switch is expected to not impact existing resource allocations.
>> When a single legacy control needs to be backed by multiple controls then
>> the architecture may be forced to adjust or reset existing resource allocations.
>>
>> For example, if MB is backed by MB_L3_MAX as it could on MPAM then switching
>> control mode back and forth should not result in control value change and thus no
>> hardware reconfiguration.
>> Alternatively, if MB is backed by multiple controls (as with Intel's region-aware MBA)
>> then there may not be a clear way to translate control values back and forth and
>> the control values may need to be reset.  Please do keep in mind such reset is only
>> expected when user space switches control mode, modifies the control values of some of
>> a legacy control's backing controls, and then switches control mode back to "legacy".
>> A user familiar with all available controls is not expected to do so as part of
>> regular use.
> 
> Control mode switching is not part of regular use. Could we use a mount
> option instead of a per-resource writable control_mode file, following the
> mba_MBps precedent?

I agree that control mode switching is not part of regular use. To be specific,
I interpret "not part of regular use" that a typical user sets this once and then
interacts with resctrl filesystem from that point forward without changing the
mode.

I do not agree that such usage implies that the option should be a mount option.

> A runtime switch adds the mode-change path and reverse translation/reset
> semantics, and as you noted, control values may need to be reset. That seems
> like a lot of machinery for an operation users are not expected to perform.

As I mentioned in previous response in the typical case when the controls are 1:1
there is no reverse translation needed. When controls are not 1:1 then reverse
translation is optional. As you indicate control mode switching is expected
to be a single operation before configuration start. Reset of controls when users
do otherwise thus seem acceptable. Certainly reset of controls is less destructive
than the loss of all resource groups along with it that a remount would cause
if a user needs to do something similar when this switch needs to be done with
a mount option.

> With a mount option we could default to legacy, select native at mount time,
> fall back to legacy (or fail) when unsupported, and report the effective
> mode through show_options; the tradeoff is unmount/remount to change mode.

You touch upon the concern I have with supporting this using a mount option:

	... (or fail) when unsupported ...

As you highlight, an unsupported mount option fails the mount. Supporting
this with a mount option makes this convenient for developers, but it makes
for an inconvenient user interface. Without mounting resctrl the user does not know
what the filesystem supports, the options are thus to either mount resctrl, figure
out what is supported, and then remount with chosen options, or keep remounting
resctrl with options user prefers until the mount succeeds. Neither option
is a good user interface.

When considering a programmatic interface (not from command line) I think support
for various mount options could be added if user space programmatically splits the mount
into distinct steps to first discover if the filesystem's parser accepts the mount
parameter before attempting to mount the filesystem. This adds complication to
programmatic interfaces while not supporting command line users.

Apart from the complications in communicating the supported options to user space
I also find the interface to lack the extensibility that interactions with resctrl
files can provide.

Reinette
