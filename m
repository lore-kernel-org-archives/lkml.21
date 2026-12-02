Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796187448;
	b=Eg7WjToGgJa7CSIzGyuw4XU0AVCNw1tfKXwHLUbwbSn2GWq3NoTqaGpfY1Nwo5J+ezrZ
	 cRm6qyyhbt76vbJvClSdn/Jl0FaUKSczj0gSW28itI5PyBb7PEMBjWt0Gk3sYhHRoJjaM
	 JeDWJ0HdGN4B9vZ5bmraOFIapOl/bV0PioQb5t955Ew+alTCy6yLrwlwkOqQM+YXO6EwE
	 On7oSdibGMifiGWlQH+APAV87xKQaTX6TDaTwuN3tTGHmKRN+zxi6RpwfwBLfot2aA7rr
	 LRjEb9jRZc3TJ1kM1djqBPcm9RD8nPK9yik+Dc6y5l0igo95xC8Cvllw3hyqto9eLYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187448;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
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
	bh=J2Cc/UzJQWDZbqizoultDXIJSSGj5ziKF9rsf6VOo8E=;
	b=Tnb0PbgAVW9Rb8D5qxmi9HtuZQFZax1U9vnhuf5IT+8osEdkNu3s/9Zy/gXgpEHt6Xhx
	 l4eQzRIPFR6btp9GmTgwsViV2Hpas4PWjtIcB1MSAEA61k0ITgkG3Kmn7/R/MuG9TgsLO
	 UfommPgmoi00qzhpRb+/FU9APmJzg1vJh/qP+vtIHHSmCY28TyJYd2xGfGIJhq7jKvMDj
	 XdYDeUwy4dmpPaOm3Uzv/LhcH7VYUgqeuVIWJVTDH3lH5slJuh1/JZbDPtV4/DbpsaKAR
	 MkPtJE9uA3zwBOp/FXOQoLnrImwtcQhH6Y2l730QyOhlNGTXIr4J0RtTbZFgnRaJcjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=au4tfuEK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03DB606A31A;
	Wed,  2 Dec 2026 04:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=au4tfuEK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796187448; x=1827723448;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=J2Cc/UzJQWDZbqizoultDXIJSSGj5ziKF9rsf6VOo8E=;
  b=au4tfuEKo8L8BsnmHV2u3AOW1pmtppRmEordq2xDWjjV2xr4aL3nyAOW
   9L6SUb+VZ7WoAoZkaQXM7eZV0W1Zwh8BP0JbkPHd9WbXPdUou0ayjLzmI
   mOybfEGOd4SFyLu+6OpOwCt5gHNSU+hSW4YT2p5zGRAgqbbPb6kRaVQ3w
   g212hFg79Va1LUo3clY8URVBWBju88AuFPnjcDuoVVAt6Gbckqipn/elX
   VWsE+H4BndYxbnRunrB9umPcxGxjNLUXRnnM6ChApvTAD7mI1fZP1BMvL
   OjhzNuow4tQqc+IW07ESFwH/BmfJlFU3zM0lXnZ5Bs/YnBqfa2DgnLpFg
   Q==;
X-CSE-ConnectionGUID: y9/0E6ObRTC077JaqQM30Q==
X-CSE-MsgGUID: i+8iSS5eQrSGXqiq/PVy+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4947130"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4947130"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:57:27 -0800
X-CSE-ConnectionGUID: ydHMtyjCRaSHRQqa96oXBQ==
X-CSE-MsgGUID: e/PgGX/pRt+V15xMIqxbBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13918108"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:57:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:57:26 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:57:26 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:57:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ob+y+B4RyKXImSd3voO8ucOcSGo87sLksMEXyuosUg9/oW0bGb7Qigsm5ZNFc7XiIHZ5T4qBdg0jsoh5tZy+OIYmgLxGvOjGteyqz34GPqH7N5er2JGDLzoNjSd329AGfEt51wdvd+OlXjy+z/a4HdemvLUfj1BM0jftuUo2miE/8nnQxXvrGNCoHQLPjE73VbKRSB5yMBXJrLDyU0F89V1GsIdQzvLinMMJEQYjAljd1H8zNdXMx1LCFalRCiHMaxbUU4sbWWkOeIfFwzxMu67xXbbD3lkpr4MEBeoxA8EqhCTXp4C6l9DNz51CYFRzdatNcMuNjUTYMvtGvR9N8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J2Cc/UzJQWDZbqizoultDXIJSSGj5ziKF9rsf6VOo8E=;
 b=fG6gSeEF+tFvt7AcRN4SoUSTi4zncfk/WycvGOvByto+wtIbGTaFDlinWa+SyLtCgI+Hli09oxIhBvcKXvdHq8D3CUolKI9/ebK1z+xXCTP3YF6D7rkB9dG6VgW4PwH4vIAaGkTI8sHQpoBbIIV5zpa6RaNjd4aGeQYR7uqnbFSTc6w9xVbb1DqYhbWeYQLDkW7ooa4dcwh+cWMxW5SQjYdTooZHDe4D3a0LI7J8zU2VLQA2JxaOMJjmxk37Vh7LBKPGFVkPu/jhDUw8ddu3aNINsMQ3JWHzSfRMUFr7jexxMoetF3zP8KllQ1pl6l+R1+BmzG99cAzgZLkfNpihWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LV2PR11MB472797.namprd11.prod.outlook.com (2603:10b6:404:302::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 04:57:23 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:57:23 +0000
Message-ID: <d0ef8edb-7683-49e2-855a-30944f693f57@intel.com>
Date: Tue, 1 Dec 2026 20:57:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 11/19] fs/resctrl: Add support for hidden resource
 group files
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
CC: <corbet@lwn.net>, <skhan@linuxfoundation.org>, <rdunlap@infradead.org>,
	<x86@kernel.org>, <fustini@kernel.org>, <tglx@kernel.org>,
	<mingo@redhat.com>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <rppt@kernel.org>, <arnd@arndb.de>,
	<kmehltretter@gmail.com>, <dapeng1.mi@linux.intel.com>, <elver@google.com>,
	<enelsonmoore@gmail.com>, <jlayton@kernel.org>, <seanjc@google.com>,
	<ewanhai-oc@zhaoxin.com>, <binbin.wu@linux.intel.com>, <nikunj@amd.com>,
	<ashish.kalra@amd.com>, <peterz@infradead.org>, <superm1@kernel.org>,
	<thomas.lendacky@amd.com>, <prathyushi.nangia@amd.com>,
	<kim.phillips@amd.com>, <ricardo.neri-calderon@linux.intel.com>,
	<darwi@linutronix.de>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
References: <cover.1794437052.git.babu.moger@amd.com>
 <905c67e0ea380ac150fa096c57025e39c79ba185.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <905c67e0ea380ac150fa096c57025e39c79ba185.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4P222CA0019.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::24) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LV2PR11MB472797:EE_
X-MS-Office365-Filtering-Correlation-Id: cdbc12f2-3618-4f65-0156-08df5030c0d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|10067099003|56012099006|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261102123227099003|22082099003|18002099003|11063799006|5023799004|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: iCOJlRAyRNQiI5rD7q3gDBrrIUVJ04HskM7csb6b9L3GplZJ76D/wnsN65vdYg7cQc4fKAkgABajgPN/UXAtHbVoMkxmQmW5UjGJg/6CyObDBvraDXMIJvNYvn8Z/yzAKvcrJC5ERNAnrCfAitpsq1mQhjuRTEO346blZR5iaiUv8dubY+QKCluyKCFJZSGHfXkHq8i6ssAUU0Om7UIwxSc7HdYfyjTXiHKbQKsMRY6m/2P01XXth5WQbO65tN+WDmQ2cAxby/l7SKFp7j+OyTDvx2oefB7K5UC5o5TXilf779g5KvQz5eCLBhFhve0YaIGvLcSpUNlnaIFIkDsJUSzm5aFMML7Hw7JDyptNerGrwQ/HMpUkEu404Gt1lhD/izi+8GFAp8ugGKaqZZW+ADGFmBHZO0eMCFja2HDTH6eVt9VxPibyAzty/Ets9Ih4fVAOyQr8/gcToz5WoSAHbeU93g6c+7kvFjR193xk7zGdYVRZI1BWbpFaIWthkb+slkqaBu1PEjfVvJHvbprNS91xUMs4ojU1b8nRJ3xz9/bFZyvap0HexJynK459Ux2xWb2xkGiEncI9377rX3rYNQlTS4g2lgWcsL/4qUlnpGz/GXwiM8TOPQis8mk7PLcOxodekEFEyDiF+BsVKW5aoov2gqF3g2HWaUF6w1zoNtg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(10067099003)(56012099006)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(5023799004)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Vm5iOUw3V1BKaWFycUxBMjhkbzBMY0l1N3IwMXgzV281bTFVOEZITnhTaGtj?=
 =?utf-8?B?UUM4cUdKTFBQdFZDVFBzVkxjdlpjVTBFSFlyYTFFWUZWZTdPODlXWENGR2t1?=
 =?utf-8?B?bC80SnRuYkxabjJDUjNUNXBYSjFaUDFvZ3pNT2UwVklLcmY1d0kwaGJSM1ZJ?=
 =?utf-8?B?Z1JITDFXNERzVHZ2bDU0V3JoRCt1WC9Sb3NxN1NXa2J5WTlRRUJzaUpiL2xj?=
 =?utf-8?B?U29NN203M2tYdDlzK1hkL2kxZXhIMFlnSFF5Y0p6V0xRSUloanJORmNiTmc4?=
 =?utf-8?B?QWtwbHVLZC8yTEtqYTZsOU81aHpCeGJ5SGdBc3c1Tml0RFcxZ244U0Nxajdx?=
 =?utf-8?B?M2I5MHJsc2JvUmtXVmJ1S09tWDJNNis0U1pWdktqQm1Fa0M5WitBeXpmK0pw?=
 =?utf-8?B?UlBMZUNsWkgzK1FXYUs2ZHBjekZUUEwvUy9SWEw2N0xHNHQ4OEQ0RVJGVFRh?=
 =?utf-8?B?SGRRVGllVVU1YjgzeU1kMUQrZ3pWTEFwM1dUYytJRkVJZi9VMXVVOXUzVC95?=
 =?utf-8?B?NUQ1L2NhdUhSQ29IVktRV013U0JmUzYrZDV5T1BHL2Q3Z3AyWUoxYVovWVN3?=
 =?utf-8?B?Nk1pT2E2MVN0ZWN6OGhKNkNablZ6VlQycHNnSFgyMDl0b3N3dHBXRTFhVndP?=
 =?utf-8?B?Nkx5bVY5Zzc0L3QrMUFxckp1S0J2WjZWeEZ6VHhWMk8rbjdZNFZLWTkyaFRY?=
 =?utf-8?B?NHg0ZEZkdHpqeHBEM2hFSGVldmhnejVKSHZ0MmdGbHZDM0NHREpsVzNmNzI1?=
 =?utf-8?B?a2xSTnNtMUpHa2hLU1hCV1ErMUx4SHYrdWxvR2h6YzA5ZDN3ZGVod1MwaVM4?=
 =?utf-8?B?YW9HdUpMcWJKdVdTN1hZQmJRdkZQRDZNelUyV2F4M3dWaTYyNkluZ2VCc3Nq?=
 =?utf-8?B?WnJZbVZqUDhiTFp4YnhrT2t6RmIxN0VMSDkvSU9RbnUzbWJHNnRkMkYrRDNB?=
 =?utf-8?B?SFRNeFdmWnpaMjhCZ3RVemtGNFdmUVdvMlRUUjZtR3hBOFpJWlRWMU9jbzFS?=
 =?utf-8?B?Uk9WWVZBdDYyTHM5ZnN0Q1J6cmRHTWQzNS9HSnQ1bVE1Y1g1T2tVOW5lTjZB?=
 =?utf-8?B?RlFXVThVVGpQU0d4NW05Q1M1VmFlUU5MOWpGK1VldTBQVUFPdDRTZnU3M01r?=
 =?utf-8?B?RnpwSXoxaWtlZFFOaUZDbzg3QXFFaWw3c0VtbVNiMzRvM3E3RFQ1RGFacTBM?=
 =?utf-8?B?eXhSTURyUG1CaWVjZFdoUnE4bHhmL3E2OFFDVGd5aEJBNG5iOXhVT25DWGFW?=
 =?utf-8?B?bVlDS2tTN1JXREhMQk1FdFdxV0dOenlCN1ZqUFlqUlFVWHRMcThrR2p6VVRu?=
 =?utf-8?B?aTlaSEVxSExFZDRWSUF2ejBUZ3dUOHQ0eGVvQlpZN1JBS2cvQVZPQ0x4MEk5?=
 =?utf-8?B?MzR5WjQzN3h6MkU0WGpDSWVnVC8reUxyNGRjSC81cGtjeEVTZUNQajA1eUFz?=
 =?utf-8?B?cTVjN0djL0RwUDlRV1pOaUhMcWhDL01LU3I1YVBYSDlSRExhWU1OU0xLZ01L?=
 =?utf-8?B?bU1QbjA5RGxtOFFrYXhLTEM4QzNpQzFxRnJhYUtjUlBKYU1xZzFJMFJKUFJr?=
 =?utf-8?B?eHlCdDdXcTZGZzZPL3Fxd3FvTWMySGczNHU0Zk05ZUhiRDZSMU0rTXk5NUlG?=
 =?utf-8?B?eUlVb3NqRU41N2k5dGtScTk1Uzg1QVJzanpNMTVtVWpqZFQ2RDlJSUhSMHJB?=
 =?utf-8?B?alBWYzBCOHJKdGdpTkplUUtxTXhEK1ZhU2w5cXdVMGdmc2NmYi9ZNVhXYWJw?=
 =?utf-8?B?MWEySGN6WW5NOWlvckNFZU8xWURIMEdnSlJCYktzMVpXTmRUUTRiYjZXU3Ft?=
 =?utf-8?B?WERnbTlqYUxhRDdJZVhNN2tIYmVIME02SjMwa2ZDN2ZRMDVmallmNERMV1VQ?=
 =?utf-8?B?bllzQndYeFB1c3ZhWldUNkVHMTJzQnFBMFJ4R0hkSGNBOEtHbUNaYUpNdkdj?=
 =?utf-8?B?MmdwczJWeVI5NkFxNWlYenJZUkJxbU10TnRHTDZxbTFsMG11T1pMK2VUOUdo?=
 =?utf-8?B?Slp5SjBxWGVyRWgrN2l1czlHS2tYT0U3WU1jRkE1bmdiNGxIVTF4bHpZY1Vk?=
 =?utf-8?B?QlRUeFk4MHgwU1pKVHFCVzBYZDY4WThDQUF2T3JXSmdvSGVDbTlkQzVrc3kw?=
 =?utf-8?B?MmV6STZqTjR3SlJ2OU1JckYvR0R2ZTR5NVFUU1dpQ05weVB1R05WL1JlTTdp?=
 =?utf-8?B?WFg2SThQZFlJeis4dkxaMmUyU0ttejhCK01ITWUzM1ZkT2VUMnhaVDBRblRD?=
 =?utf-8?B?T2dnR0VmY1cyNDlDV1RIY2UvT2dNSEhHR2w5UUhwN2dsNVpNV0huQ3lMajJX?=
 =?utf-8?B?NTdXTTJnVm1rb3puOCszV0lWdzV1OFhGZ2N1Qk0vR1I4a3FHUHRvajdsN3Zp?=
 =?utf-8?Q?6JrsKSvAit1NYrlM=3D?=
X-Exchange-RoutingPolicyChecked: PnRAhBx2XEK5SGJMN6DuY7F6svJYo1DcEEgke6S4iBvTnY6BdfYT52e29wduCloJ1xeU8KRzbEw5Q2qi0Ra8Y3PlMTuTZqB+FWU/IR1Po7ZlRUqFNIHOJhWad+GUWZ3h5K2l2/cn+dtxREU7jzNbB9hqkXYZF/v4J/+9NkHKUKUvyVt3uSKJ0KOwHhqzFWS5Nan55rcWF3D2YRQcGduKJteN0C+4RXJ5mVXqYZ+M95GhuFHEQdsXNMpQWYm6deTN802mmcrBte7TzBigFUF4TCZwoW0tatD7e0rpwetdoWUnI4833SeMEU/3uEeL8BQSLBVlg9jeUKGPFjgZHHZXgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cdbc12f2-3618-4f65-0156-08df5030c0d4
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:57:23.5940
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qrX3GKI9xslUy2ESSuZGhLQGKDamPAvJ+KBHOOEpArqsBwL1Emoa8vM5uHvbTuzyKpYcoAzhw23OoxI1EyFdUN/A+qeEIwO2Tyo75UIArn4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB472797
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> A resctrl file is visible to user space as soon as its resource group
> directory is activated. A file can only be hidden after it has been
> created, as is done for the info directory's BMEC event configuration
> files.
> 
> In the global_enable_per_cpu kernel mode, kernel work running on CPUs where
> the mode is active uses the CLOSID and/or RMID as part of a single backing

drop "as part"?

> resource group. The files needed to display and modify the CPUs on which
> this kernel mode is active are only meaningful in that group. Visible in
> every resource group, the files would return errors when accessed in any
> group other than the one backing the active kernel mode. Creating the files
> when the kernel mode is activated, and removing them when it is
> deactivated, would add failure paths to kernel mode activation that showing
> and hiding existing files does not have.
> 
> Allow a resource group file to be marked as hidden so that it is hidden
> when created, before its directory is activated, and is never visible to
> user space until resctrl restores its visibility. This provides the
> foundation in preparation for kernel mode support that shows the kmode_cpus
> and kmode_cpus_list files only in the resource group backing the active
> kernel mode.
> 
> Suggested-by: Reinette Chatre <reinette.chatre@intel.com>
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
Reinette
