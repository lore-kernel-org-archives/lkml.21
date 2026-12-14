Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275752;
	b=qv+eMzkWMFz3QCkf32CnONBSRmj+y4P08727JaYPA7ACiqcqmxO7wcvroEIpE6wBGDsS
	 bJbqCKJd4sMiV2KLbgKOcV//yI1gI4Dn7/Y3vp7ZI2xCItnVC+wEdNEASpX97emnpNsj5
	 BlyJX7Q1QjhAGe1zwZLwo5WvD3vWtqopDwQGD//9hsTO6AKa09/groFiqqgTVKE+WCLgc
	 /uj2t2ugq8jcDiwNTqHGxT5aFPwAl5eKrBpWhCJFTP0txOivHGWK9248bwrbPJVudN9VA
	 tjoh3C5elBaPARUoFHwe9oREKPvYz97W+1xxS/2wyxpwNTq6mEXVfCOT9n+v87bI6hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275752;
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
	bh=TRypQPmWESO41N1N9zFR5cE3nT7zoDghbGxrGqyL+x8=;
	b=SmN/D652UZVx/cWCynGdzzrCcAIVnZ8vmtMlOyIPd34O9GwB+LzNyvOKHkSr7EhTGYtl
	 PEsJk+6K5+qE5madPa9iCRA7SlD2WJsv19yPH1KMWWoe7NoD/dYjaMztjwl6KaGbhPXBV
	 pmfD+tZTnnrEHGF/4YrWSM5fNp+KUkssGzI55xy4ozlpDatDkbfrgH5JnwiNofSaEcBcP
	 d7FZ48juJ9mpKrj+eBiWbXCpgWF5XeB92cywlKLBjINoyRsQUr7a8mO8cp8Qi04Fzk074
	 lcbEQ3lwSodDhr5fZnrQeqxciyxFmS4NCMmJ+K3yuCqrKz55UwQrKD5oLx58AWQrARA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDHcjizh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F204606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:15:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F204606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DDHcjizh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797275752; x=1828811752;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kKRpR0ccHGjql8xa3EIqYpyJjJBSxJm3Kc4A+f0JOUI=;
  b=DDHcjizh7r6dFQnhrncKDL0tcXCKWZyhXOVhz4fiAioZuzektvUmacjh
   T+gmlrpd2oXbq1L3XoU+xdDfviw/RXnnsLsh0wsocaEAuNmNjPQykXiCQ
   sKnDxXeLxGypp38lf+q3mdaR1eztXWWnEKphQypH5n/Wpu+GCzRBoIt8d
   1alB6cjaa/fwKchK2sOkeEzbTzcCJ6aPci/OxouC6yd6jjewaLvHdHe3e
   Cw7gbUitdBHDsNwOGcO6A1s4IdZW6eiTmKJItXoHLhaV9T3orPPktTMMv
   8gbIwfBVAFl+9oph6JpZez9tv5c8rqF4UHF6f/dHeAMbnaULiO8McOHFJ
   w==;
X-CSE-ConnectionGUID: qlwDKhcQSsKJ0inSV6FqMg==
X-CSE-MsgGUID: Xszo6cW6TGWXGbQrv6h9Ug==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="605640"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="605640"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:15:52 -0800
X-CSE-ConnectionGUID: 24ZwO3EiSGGyktO2iz5I6Q==
X-CSE-MsgGUID: Vjg6zeNqR6ycmqb1KGSAsQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="16754820"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 11:15:51 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 11:15:50 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 11:15:50 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.32)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 11:15:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GWHRLPa4EAWwHIApXCcYC4wZxAAye/9jkKd1pAePDD/XAJxfgzlMWLgkNH5d/sjdI+Kivzmqrh2SY/T3OIu6yTcxu+IJuHXUKm7o1aouTERNZG6HQh26NWfEVgAEBOQeXFTTk55bR1RtlqFrlVnEi6z7e0aPgAL4j/3rytVLcrGDxp+xJSiisGXKfwAtNCiK7aJrw1mOkeQP9zGReQ0e0a6RKK+UB1UjMD/w/bTJ9IEP4HP8LQNywaUBUmiedt5pQCWGmuqhoiu1yFi2g04+daTgyzvYe+9g4JiuHSTgTV+QbjooqCK1NKUM6+tbhWVoYQd8TLkgXivT55D9NCvUEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TRypQPmWESO41N1N9zFR5cE3nT7zoDghbGxrGqyL+x8=;
 b=STvgbONsq0WRgpby7BoHyadRxAQUTyKTRoLNWHfDprXIhYshJnQePwL5c8KCmV/qlCgI6Y4grS9FJhTcUrtqKGtEhs3SLn7v0vE2ImyI2KSxbwX3H9kd549mK/8Pq17CZmtpzihFwzJIAaC2PFBBYtObcUBwj7hrXcCc4mO2mBEN1gxu/T9jntnHd6SK7bdk86Hum/oMUasPpv0a/neMefAhIrcL/SxcXLipoSDywvpKgNWIX8UqNbsd1J4Rxax/SUm6jqmg9YcNMVo68rX8jhKQAeEEu+28iy0e5z0JgTx9GKe7S2dhJsXNiTYMHNKG7MRE3iVQpHLHXosgU0fURg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by PH3PPFE26A71A1E.namprd11.prod.outlook.com (2603:10b6:518:1::d58) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 19:15:45 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 19:15:44 +0000
Message-ID: <7b299558-29e9-4f44-9870-28677efa54a3@intel.com>
Date: Mon, 14 Dec 2026 11:15:41 -0800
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
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <CAEEQ3wmAWvd4Tk8SneS8UGoCpSdWrnyD0Nud5gfnyCGC4P03eA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0089.namprd04.prod.outlook.com
 (2603:10b6:303:6b::34) To IA0PR11MB8379.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|PH3PPFE26A71A1E:EE_
X-MS-Office365-Filtering-Correlation-Id: 43eaeede-6c3c-47dc-0e7d-08df5a16a6dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|6133799003|3023799007|22082099003|18002099003|261021121427099003|261022105027099003|261102123227099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: romgVukJLTkRmOR3HOYLQqFoPCM5cKac7yDVo1jL4cZjHDG5nnyNopR8mRaJ0l9ZVUGsOwP+bgEOpPiRI016jb/zlbSGswzb/OYTMSir/Vip4RrbT80uTphx/5RNcXuX4vgD2T+h2o2pic3HLlJl0xnL+Z57inU/1ccQKQCqJmUkcgkLLH7UPg2BplW6Wg87VU5WhYkKWkZMzGUpl0SfBrK6HbCA7d/cpaj+WN2eu44JT46Ml+qCdBzjk+UIq1lFUPL+cXl8rWPjGnda6oaHLxvTu4FDDNqbrh7hALY9nRk20p+1ARwQb0kcWCTiLraYfBkG1OQH5LkZ/U2K7HMLpMtYaYZboFVAH4k8MJqFlrseJxpLHV/kp0GZVeoYMRChKZaErhXBj6ljigKXGRhEsV+oxj4g7uAnp4i1aGBRwWhZ6oxZAZ8I1IpB6kBl0JUN6TlpnTRbHeqo2VGE2xnv8f6jxb1r4JGwXMN5h8ZI+zV0zERmmgFaUyNRHGAtXYfggkxAeJWc2XikZHTh7soI38lLqrr+3GKj6uOI0l/baPmmQnY0jumdtqBw60lGkhxxvRkbOQYzA62cXVXUsiAJhnqoQCaCta9qMq91xWRn+8s1NO740dxSuECqvtgh3RzaKQxTsMr+hmym5oHnyRuIRXxyW/A2Kdm+VHJSSHxEhXI=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(22082099003)(18002099003)(261021121427099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UmlKSW9GTkdnNzdZNjZGelJaZlRKbE5VY1VUOW9SeUNyNWhBUVFOdGtWK21H?=
 =?utf-8?B?UVRUYnhHSlhDYzgzYlU0OGVxUFNsQ1MrSW5iQS9tRWg5VVRXNGJFYXZiclJI?=
 =?utf-8?B?U2NCUmJ1dlBIOExuSVpsWDhrckRtTXU5WndZWW41M3FKNm5NNVppc0taZlcv?=
 =?utf-8?B?OGdyaFV0dUsxOXppQWJ5R21hNGRyN0lJMnNxdDNIWit3SE5aUkR0UndaQWw3?=
 =?utf-8?B?ZnBXclF6a0NtVjFONEtrRGoraXRDdGFBOUdlUHE4dm5oWXlxRVBmUnl5R2RJ?=
 =?utf-8?B?RDFjMjM2cFh2d0VpejFpQzdFbHltdXZxUDFUVlBnWWJrdzc3WFR3ZXlWa1VN?=
 =?utf-8?B?bzRDYlBPdVlGWE0ycVFVNXgyeFlwMjVNNnQwaXMrUUF2MjdKRzFZbDZnZHps?=
 =?utf-8?B?VDdnYjhDWlRsRUQ5RzFoRUNJak1GcmRiQldKNVdYUHNFc2IvSWtwWWFTbGV1?=
 =?utf-8?B?OWg1Tkduc0I1T0ZkVVk5djhxM3FjVWoyQ2RCRUc4T3Rhdk9tcGFIYTFJS0Q5?=
 =?utf-8?B?eitRMzhrTXVsa0NkQTBBNzVtN1lrT3lkbTVlaGJnQmpqOXNtb1ltRG0wNkZT?=
 =?utf-8?B?MEJWL0U1UDMzaGpmTGx5UE1FL3VGTkdob29kVzlQVU1jOUlxejdzMFNmc04z?=
 =?utf-8?B?MFVhTEpETFUzSU8wOXFvaG16UTJqVVJJeVNjem5VVEZRM25qYzVkUUpUTWJn?=
 =?utf-8?B?RC85dDFKQzVEZzZ1T1gzWmRrTHI0ODJXV3RQLzhQd0FvUHcvNTJGbjdJblFa?=
 =?utf-8?B?cG0wOXFBZERDY0QwY0FpYW15VkxxbmI3SUpiR0ZHaHA0cHFzMTRvcm10MDBQ?=
 =?utf-8?B?d0NVVSsrT1NGRE5UdHNHZFhmODZRdytaT2JWOXlQdWM5dE0zM2xyQjA5bnhS?=
 =?utf-8?B?TzNnMUVhdVJFcTRmcXNPWVVUNndqUldzaHJoQmZyL2N2aWFjS2E3VFpxQWxa?=
 =?utf-8?B?WVhCTFJiSWp4RVVZbnJNaXJiT0tnWHdGYUZWa1k3aFlhaDUyckhpVkpGMUt4?=
 =?utf-8?B?SEt5ZW52RnhtM0lpR3N5ZU00TU5hc0V1dGdIdWtaYVgyZTlGZitIYXRTRy8x?=
 =?utf-8?B?NldqZWp3cEcwNW9XelMwVHZuOFh5cUZUcUF3UWpTWjZXV1NUVGtxY2MrR0tz?=
 =?utf-8?B?NXF2eTNhV1JVWm1lbGZMeHhFeHVPYnJSenZHcWNGc3pjZUJ5M3RTUlZyNm5l?=
 =?utf-8?B?c2wrTmNkUDl4SHc5UHk5YTl1SlExV2dGSERWL1pSSVBVSGt1VVBwZExtK1hQ?=
 =?utf-8?B?NGtaNjhRTXJLV1hoQUEvM3NGcFlnYmJFai9hS05ERDNYSVhMank5ZERTYWRl?=
 =?utf-8?B?ME14Tjd0czJIaWlsOTB1VU1pdER0dk1IT3pqYnpuK0U1M1N1c3JWU2FTQ3A3?=
 =?utf-8?B?R1JiVXN5cVBoWWkyQzZ2SzIrdUlJU2dLNUJSbVdSVkZDT1BHK1ROSStBMWJ3?=
 =?utf-8?B?TEgxTmlDaUh3KzUxcDVXYXBMdnVzdTlPTXBsbW8yOUdmNW8ydEJpUElsRFBp?=
 =?utf-8?B?T1VKYTI0UG1HMUxBSERCa2lUR1ZvblV4SHE3SGJoV3U3OTFJcXRIZi9JMGwz?=
 =?utf-8?B?QnNJWUE5ZUt5aDNETE9ZbWFja3dKY2pUbW5zRmhVTVFvaE9paXk3eGt0UUpK?=
 =?utf-8?B?ZDYyRmxtWkh5OG02TXhTTFVwc000UFRBc29qU3prQisxYTRpMlczYmdqbnBS?=
 =?utf-8?B?TEtLTkhQeWxMekhvTVlTbDBMSHNiTTNFcGhKWk1VWE1LVTlDMC9DaHhEdVA4?=
 =?utf-8?B?YkFCTDFCMi83eGFYUllYSWcvL1NiY2xGbzNrTDFuK2lwT3ZQVkNxUXFoRW9D?=
 =?utf-8?B?ZUExTkZLbE8zWUwwdUhIbFNYUGdCYk5nQTV5ekZ3cWVJaGc4YXZFblNNdm8v?=
 =?utf-8?B?QXQ3QjZiL09tQlk1eUFsMTVLUXFIRmkxVXRiKzhDQVl0d2hnNzNoNzJabzk4?=
 =?utf-8?B?UDBlQ0MzRGdueEVUSmh5MllYN2VOMGUvNkZBTVEwT3FnMWs2OUNSVW1iTmkz?=
 =?utf-8?B?SGRYWURObWlaRkRLTENxTHdWa2FCMFFDK21FWUhnVytnSDQ5aENyQ3pxb3dO?=
 =?utf-8?B?VmVkaTZvSzE0S3U0a0tWb2RELy9jT3JWcXJnZW5MUVdISWtGUjNYUkl3RE5s?=
 =?utf-8?B?QVg3U0dkcGg1ZzZnMFA4VGFjaVdXUlFjVFk3NXI5bU5tVXViaXpjbVhObTdm?=
 =?utf-8?B?UVgwSW9NNGE5cGJSVEFTMkx4a1ZFUE9WU0dkRjhBWnYyTWQ3SnpMenlZRlU0?=
 =?utf-8?B?dGtINi84aFd3RFgzUXk2T1JFa09aZ3RnTXhvRnNJV1RKN2dMSVlWYWFFbUx1?=
 =?utf-8?B?dDJ1cUlQci92clZvM29XVWlNdWFFMER3L0kyOEE4UVBlK2E2aXovcXV0RVU1?=
 =?utf-8?Q?JPhmymx4kCuP/zlo=3D?=
X-Exchange-RoutingPolicyChecked: ci/Wql4kT22AfjfyFDeyUZg2jD3iHUQGyQXEkI8Ml4jEW0srZyh+XOjgxuw2Lov/95MEPGqHysUFlWGAqrVpRMwaX96FMEA0od83/cVrHTjdJX6uuV07QfW92+bSFVcPAhDwgXSQ8KSM+UmFvdba+HHX0pGpnltJvpyLIL017kxCfumUDskBmgN4I6KExU0rxJQSnqDPcJdy/VrhpJqx1ZOge7f57NF5UXtKUCtzlxyf6P7Pd9famUiE6Mnx0zCmlZxRcqGV8N+/4v0HbAVexExka7kMoRUwnUvDusYJS3V6QhL/VYuMh9YdmiNhHJuMhmvGrDT4tjwJyDD3YihJeg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 43eaeede-6c3c-47dc-0e7d-08df5a16a6dc
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:15:44.7525
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uMQjHhQ94sC8X3hcO+kbLUELXmzbNtOi3NuSjKtYmIbGyYCkQubqYN8d00a0W4i/bYC0zkFtAUiQQQ5PjHee6tBhjuNtdYRWx4ucOURCnnI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPFE26A71A1E
X-OriginatorOrg: intel.com

Hi Yunhui,

On 12/13/26 11:49 PM, yunhui cui wrote:
...
> 
> control_mode can currently be switched at any time, including after the
> resource is already in use: the default group holds tasks and CPUs, its
> schemata may already be configured, and non-default groups may exist.
> Since control values may be reset on a mode switch, switching on a live
> system can change the effective controls, not just the interface the user
> sees.
> 
> Is a switch on an already-configured resource intended to be allowed, and
> if so, what should happen to its existing control values?
User space can switch the control mode at any time after resctrl mount. For
controls that have 1:1 relationship between legacy and backing control the
control mode switch is expected to not impact existing resource allocations.
When a single legacy control needs to be backed by multiple controls then
the architecture may be forced to adjust or reset existing resource allocations.

For example, if MB is backed by MB_L3_MAX as it could on MPAM then switching
control mode back and forth should not result in control value change and thus no
hardware reconfiguration.
Alternatively, if MB is backed by multiple controls (as with Intel's region-aware MBA)
then there may not be a clear way to translate control values back and forth and
the control values may need to be reset.  Please do keep in mind such reset is only
expected when user space switches control mode, modifies the control values of some of
a legacy control's backing controls, and then switches control mode back to "legacy".
A user familiar with all available controls is not expected to do so as part of
regular use.

Reinette
 

