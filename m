Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751971;
	b=lfAK0qdngFib8YcHk9nTlAlTxYlJpfuA2z0DTknjgTZ1BuddCQE4Ppyk86d24b0DNXck
	 MNRaMcVkf0q8Hqaa32B9mGEVd2lEQKAKlGGn8iIUgVAH3OXMHLbkZTQSj4UGxUzOhZNl0
	 6U6/6W5r7cSSUtp9j7ILet2mpyfBjAqrwGBMnRRKs9kgRom+0uzPbub9D7tHEC1zFCODJ
	 Q+r2FBpI6Rvr082qasEB827BmP27asXva9/hBy1sSMPQ0gqEppaUDk0nN3IgF21lK8xQA
	 7Vt6YGHuJB5hSSyOLC1HtUWxGB4Bh3MrwEJzLHkgtLep/fpQ3cSdVJydpEtERFwxblQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751971;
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
	bh=ge8j2VM+BIjTjkgu+Z3f23YtduD/NY4SdF7s81ff7/4=;
	b=pJEhNzNxOfYcVNFZjdObgoCHCDjBEUX8LZMOfVvNUdICYaLnif4tI01M9PEIWigdTZFY
	 cl7fYOFgNOxLLF3gviyWAdN3CGzjSYWhZzngvoPS9U/C5Zgw+F/e+V0s1Ea20rRvKYKAH
	 rM9s+9VLACGhTqNEvri3j49HX/CSQ1rmczThR4fIjNv94DoeI6P/hp2widgUNnlLp4y7Y
	 q1UgQKcvUSDS+19N2eDf2e4uTiJ7fui/RouQXaC5qrdmjnC6jgPrH6SUaoW/Q2jC8nPgV
	 7ZHgvcaDf3hA+22FtsAXhCuyl1pXle0XX44nNdePCDDHz5/2b7Wn6skcd7rmBHXurVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="NY/+X512";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1183E606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1183E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NY/+X512
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796751970; x=1828287970;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ge8j2VM+BIjTjkgu+Z3f23YtduD/NY4SdF7s81ff7/4=;
  b=NY/+X512kVEjDDAtP8LqPbzjJi6llIATNsunmLTeebAp8kPdxi2MJ1AR
   gmKQfL1QMkwpeaIWDNJFzF6HUJscwHavH4U8wqZs8yLZjPc2SX5tJ7HXR
   RrpkzVDqSAo8aZryjT+hQASV6datLjyslXGqMnfkvjGgO6oNxqwzURAWS
   8B7WX1qMCTMxhN0LvORabfsg42kclxgDcojKCtfMJnkXaMPjltr9FkAKw
   DuOcEHqL8w8uaPSCy+gH5aKjS8rNaDxuJsy0/RfTzrc9Us9YPqxhjTWbG
   2MUsGaCuszJwH24++6EkI53fO1LWnZQ1tXKOdJpt4SksXgHohToAR9EoM
   Q==;
X-CSE-ConnectionGUID: D6ewNWhZROGVItn1sG4afQ==
X-CSE-MsgGUID: HBjr+6jmSoSU7XI63uvFnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645786"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5645786"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:46:10 -0800
X-CSE-ConnectionGUID: gq+1IuTkSnm7Al09v5wsgg==
X-CSE-MsgGUID: U79o3GQBRX2knOgcj2TYkQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15246825"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 09:46:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:46:08 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 09:46:08 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.40) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 09:46:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xvy+TAf/eyZKWUIKvJTRedHsaRk+RqSA0D0CpMyY1NerzGoPrjOgr/6S2AMkWu/MfpZjtBxNhcWAx0BW92wont6o2fyQHV2gu+ly6/uaFLmM2bAUVnlaXkrgEJUB0EBJXcE8YZQq06Al0fyK0Zxvc7MH8CixRV1VkU8ps4U5xa73oVJ6ET56dirFi4f9LVsrCY5RcPGdyWqPbepPyltRKhlz8tfef4dcRDPeF+31yFXgRMzJkgn6N/aozcxRnMuaffIF8VIFoqMWhCX4VSNh+3dw3MPvBgGZeGNxnovbAT+AFD4sd6WWmc2VAzwt8BXfHxpkSITcEvZO+50ZdMy2oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ge8j2VM+BIjTjkgu+Z3f23YtduD/NY4SdF7s81ff7/4=;
 b=D6VvPYMr6ggNYWZe7L6lvARfoSw8A6s2AELWKym+OJUbTiaZ6OUZGGQ7ptCTuTKMuIV8WvD8nS3wPGjjwjgZ1ImGOK/toSsG2f6gd62tPK4hbtrLK9xVeSpJKR22XbD/MqiV1lLcgbpGvThuG/TmW6jz8GYvsJfCSjzOlpbVQS/pFz6w+Xf95cm0uC10NM7JZX/8p5hvAa59EhAwhq8k+u7MxJgZs+RCw2teEAlvDroyke2jT+ccW7sl5KVNLYYnL2FUKDnCkIQXPa7ybNPZEcijLKlW61/al+ubFxrBQtBmTsQuGfoKyqSW/Uf93G6Hbw6BtI2NNGD8ZJbAQN9GOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS4PR11MB456666.namprd11.prod.outlook.com (2603:10b6:8:508::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:46:01 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:46:01 +0000
Message-ID: <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
Date: Tue, 8 Dec 2026 09:45:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ben Horgan <ben.horgan@arm.com>, Ping Li <leeonion.muyu@gmail.com>,
	<james.morse@arm.com>
CC: <sashal@kernel.org>, <andre.przywara@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<fenghuay@nvidia.com>
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0386.namprd04.prod.outlook.com
 (2603:10b6:303:81::31) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS4PR11MB456666:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ae1bb86-8a71-4bd2-f398-08df55531f6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: N9LawcQ64PlJJ04jXSw1i5KiGDEuZP3ppACCCtGgEgsMFQKVQc2Me7KsO6EuLslLcTmtXhXWYaV4kPDId/nsP1c1DLgMlcStTkx5MF8IJ0G+z7g9ELtN0bJBAWFm1ax1drqTENgms2ou0LaEQYZq9yn9+fWhlCpUpHFVexIvq9PHf92q8GHmmM5TbAYtjJV+9u6ZUSJ2vHhohieOGC2gOiwhnZvQFBHYogbS7cqyWStR5PaFs6DH1djGSwlR+eUVdooO09QKliyjFf/zOmYkBzewML8HlcDELdmOVPoilggYhQShnW2VeJcFCDPfjlJdjQCcThPmgYvFT+EgDzTbX0kV+JwDI8nK6Ds12w91oWdQfWYLCTNNnsXAEYrYmtuVcT9yQP0SpYtfoi+zE29f4d5GfP1aweoEPQSYGTLMavp8Acn6QT2Ua0m4BuTTjq4mOdUum5U9z+3k4lD6T+lw2s9cKaPLvKF1n692kMQ6HKcoluAUQIu1X8h1WhJJwQc4U4GDjQKv/AmDnlMujS6bDeXr44yBintsvp9sYOLtYidV4T772RSnV+DiCtNLcUYEx+dLj48Dx62sRpTT/FEURASLKcHInlfXg7FzKpTxEQHLhtRAfMcUcDuQTW+WIRrN
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aXlHenJxWmZvUDlHRHo5OUxxTFdPckNvaUt2T0o3TEZHcDRCNWRvSU44aUJ4?=
 =?utf-8?B?Zk8xTHVNOVpObG5vUDZENmpneGhyckYvVnNRVEVtYUNEdWFGTURUR3hpa20v?=
 =?utf-8?B?bHV0T0V4VDZESC9EYlpNWGZ2YzlsNnBMQTNTMEVzQzBuRTdLVERoUXN2OVhL?=
 =?utf-8?B?aVFmTjFqYnFGZ3MrdHVmMjBzMmsvVlNLMFM0MUJGdVZYKytXTzRSZHBLRHhr?=
 =?utf-8?B?bDJVZjhCZU9tN01paWpVRmM3cng2MmoyTFlQS3ROMXdPNFcxdGJKYmo5dC94?=
 =?utf-8?B?RFdOQ0RwblNlR1RNdjFiK1FkL0RDYm15eURlMnlxTjdacHZONFF3L0I4ai9M?=
 =?utf-8?B?MmlubTdLaUlwTUZoQlJKYm5XUXJMQmFyVmpqR09DbWpITmRtWmNzK1lUZnF1?=
 =?utf-8?B?MHVQQkJRRXVIQnhjd1V5K3Ezd1EwNmdDRDBkTi81VUVma2hqV2RNZTVuM0sr?=
 =?utf-8?B?Uk9uTGxIL3R5Z2s2Y2tJODB6QllUbWpXTkZkcXhacHJHRmh6UEQ2MzErR2pS?=
 =?utf-8?B?SDRjUm9zb3V3dUhUbm9WNkZvZm5XSFhOb2wwSkhRRVlKZFVyZ0FFM25VUHJL?=
 =?utf-8?B?cjRsR2FpRWgzRmZlZFoxRkJDZzM2cnhSeG5HSTVma2VWZXdCSjVaYmRxbWN1?=
 =?utf-8?B?K2ZvL1lhZkRwQ2dKN3FTZFkvY3VoOHdKVnA1NHBaSGRiMExYMGJjSVFPRWF5?=
 =?utf-8?B?R1VPL250Q2NmMzFlb2xza01IRkpoNlE3ZEkxVzNJVHdGcWVleU9iWmxrbTE5?=
 =?utf-8?B?RmVyZTR0VjRnalZ3cVpmaGxwS3U4MHlmYURjVWsvbE4vRWd3ekw3bWFrV1VG?=
 =?utf-8?B?WHFwRmVOVWljczh1YUdUK04rL1dZZWVNcmlGT0J2cFkyaUcvY0p5U2hLQ1g3?=
 =?utf-8?B?b0duZ2FxUkJWQm1qdVcxNjRlcXlzcHVhS2tzN01TQXVYNFBXQTluNTQzb0I5?=
 =?utf-8?B?eGVWNWlrTzdJQjI3RnVGZ1E2T0pZcmU3eWlOSzE3T0kzd2sza3Y4bmR2dVVr?=
 =?utf-8?B?YVNXZHFYR3lFRmlqU280WVBkL24wWHIxTWl3YWY0cXZLeWpsWlh5SW0wMStN?=
 =?utf-8?B?aWFIb2djeTBXS1JKU0h2cTU4YzBLSG4vckoyWTB4d2ZDZm5zWFpYOXJ2cmly?=
 =?utf-8?B?QjRQd1VBa0tNamJKMmtKWTNPTGxhanN0N3FVS21OQ3FlR0tBS2JmdzBqQVpK?=
 =?utf-8?B?eGNpay9ZeFNIMlFYL09IdHhqSUphT1FoZVRvZFpVdEM0MzA5SW4wNXcxaTFo?=
 =?utf-8?B?UHM1WEhlaGlyZ3hOVzJGaHRUbWtoTjBocGV6WVExZ3FBN3IxenVhejFiMHNO?=
 =?utf-8?B?eTJBOGxrNmFNTnY3ZDlZdk02a1cvNTFPUjhlZmc3aE9pbVZhZzQ3cmdQVHND?=
 =?utf-8?B?MkhQVzc4a09ZR2tHenpOTzRSdXoxY3UxVWhwekR1dkEvVk5Lb1UvaUlPV1B5?=
 =?utf-8?B?djF0b0NqRy80OFk1M3ZnQlhtdTlaZzN6VVJFZ0U0ZFBwTS9kN1RGcVYreWxv?=
 =?utf-8?B?NHg5bFBZYzdBRytFS2RFWno1SGZiYTBQQWFBd2JRVVc5UUppVkFDTlI0YXVV?=
 =?utf-8?B?TWcyZkRQdVIwVDFmRjNrQWkvdGpyZGY2dHpVMkZ3cTkyNHl0eSs3QmJBMTdu?=
 =?utf-8?B?ZldIcHQ1bkRMQVBtOFRPSVpLSU8wTG9xU3E5U3RIQUYyUWZkTFBjSmViaE94?=
 =?utf-8?B?NGpxelBKV1NJQ2VETDJRRlBaK0VrcTZ0TXdTYTE1MUl4M24yMi9sakgwMEVu?=
 =?utf-8?B?OUxZaDRqSHgzQnJRN3BPeUhQT2xTREp5RTQxMGFCdHZsVlMxV3ZhanpmczlJ?=
 =?utf-8?B?dDIzTmJjZDlhNFhLeFhYYjlFbUg5cDRHN2VabFFhRTI0RlMweDRuTGc2K1dw?=
 =?utf-8?B?SzA5TysxTmQ1WnJ6b2tCTndUVjdYb1RXQTdjRHhnSFJMcXNyNHk2akhxbjRP?=
 =?utf-8?B?ekl3UCs3Ui90TFMzNzUzY0N4eFNhRmpodWd3VDFBTzB0S0RNMnhXTytUQVVV?=
 =?utf-8?B?VGFHMGZQOCtWRXhEUlN4MklaWE5wYWViTVN0ZjBvZU5HSFI1NWY1U1ZTZGtw?=
 =?utf-8?B?cW5oL21xeElFNDRXWExHbW9EbW9iNDNhaG1DdFd1NVlYU2gvT2tHWVNlalFq?=
 =?utf-8?B?R3d4SXAwOXdsWWYzVUVva2NsSXV1a3pxTHVwT1F4Z2d6VzZScUlySVB4dk9u?=
 =?utf-8?B?TGtCTUZSa0RpTy9XbkJVMmIxREt1YStWd0JzY3JybVhuTTZvbmdGTW5nRXFG?=
 =?utf-8?B?cTVQZjRScEhNb0JyRU5qMmo4L2hoQjBwSGxhZUp4UDZzd1hCTzNtazhnblhs?=
 =?utf-8?B?TTh4YmE4aEJyK0xHOGFobkpaSnJtZUVERnBicWJlSStSRkZOZWNvRXpHZEpH?=
 =?utf-8?Q?OAeMe1B2zvpIhBlQ=3D?=
X-Exchange-RoutingPolicyChecked: EvFmWGKFHD/tlkqs3xPhIqd9wiY2EFDHzcdfg6YqRxVSVwUaZk3ndYqqcK6CL6O3JjzPZiYlagUJlEaZ5pJXEkTM3ERRgnuT9Kj3Tbd1PIet4vyFFbmPargho6s8kEULlRm1Tu2VTUEe/0cV8MHgKdADmslw/x6Ml1kSYMIFdSm4t28QxLpxNza2FgwDTEPKUrgpTUJzQVSPiLuO31oWXzu5lm6Zl6dgexe2cHFgpAnGdoBUI649RsmMksu6gOcok11/E6NKbxEOLi7x1viIKow1ZXWJVLDfS1jWzgfcO5fLItHoyr31hlrsvvr/S5ldvb22GzlfnMdaoNcxxmMaxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ae1bb86-8a71-4bd2-f398-08df55531f6e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:46:00.9974
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aIlZUTx1JszEzI8hHuR8r56sXzwecsHGMu0j0VFzU6QxuwF+upyDYrw9bvs8M7FdFpXoI4qgjENMbr6tABjmMPC61Zb6KnkqavZP9kblRrI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB456666
X-OriginatorOrg: intel.com

Hi Ben,

On 12/8/26 8:52 AM, Ben Horgan wrote:
> Hi Ping,
> 
> On 22/10/2026 07:23, Ping Li wrote:
>> The mon_sel_lock guard class reports -EBUSY when the lock cannot be
>> taken, but every other failure path of mpam_mon_sel_lock() returns
>> -EIO.
>>
>> Encode the error with ERR_PTR(-EIO) in the guard class, so that
>> ACQUIRE_ERR() reports -EIO as well.
>>
>> Suggested-by: Ben Horgan <ben.horgan@arm.com>
>> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> 
> I've passed this patch on to the arm64 maintainers and asked them to pick it up. [1] I've reworded
> the commit message to include a possible user visible effect where resctrl treats unknown errors as
> success on monitor read.

EBUSY sounds like a temporary failure. rdtgroup_mondata_show() translates EIO as
"Error" that indicates a permanent failure while it translates EINVAL to "Unavailable"
that indicates something that can recover. If EBUSY indeed implies a recoverable, as in
"try again", scenario, then EINVAL may be a better match? Alternatively, rdtgroup_mondata_show()
could handle EBUSY just like it handles EINVAL today, by translating it to "Unavailable".

> 
> [1] https://lore.kernel.org/linux-arm-kernel/20261208163130.1840164-1-ben.horgan@arm.com/

Reinette
