Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796128073;
	b=ruQOz+vAxESiGE0L0GcfgEtNS/c/B8HCdSWVfQ2S7FjGOC1wkCotf6fKbxF5KZ4Otnv6
	 i1ySe4I/lIAmUI9Oig/V54CvTHGsdbAQNpR7EVGhjia7bSAiNud0rL5qvMfsp904OrPiG
	 n4CS5qGYNVsDFNRJ6hE89EUDdlokPqEwYn7jk2hR6UJJ3xdzBAzrZhN7X3cGL6SdVZnQF
	 eQATlrbJNQvk/yw3Uxym/2nJTV6caOJJlU44GiLKsdDe7cuxW8CH2kNmS2nhQYd9ONJQx
	 TMWdTCMK+Yc6hm+7vVyxMiDebCrrkZYzDqOlvGuqpniZfc1ka9xLW/KMceo+p9qZwnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128073;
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
	bh=Igu0jQYJRewJ4+ziPDRfHOFP7yXwuYpvrorX7nuawZE=;
	b=QdIce8Lhp98+FUdPlHG8e77X3M/ekZZABGw4Kf4TLT8NjQhBn9dUSLAcJrWzKzU88GWU
	 EjaEm+c1M3GY39jf6IRWkY2GykyQg241wmSgW/+NpYrauu5EPEtOup+hJow0qYKyoexOK
	 NThA4oMl51xCgoK0WU12e80EDz4BZdYtuKzTYbueYR03qREUd1PUQs4GdbsgNVRFCejnD
	 JN0Gg23vhNFyXmM8CtoVE2vw0LsdS/dZwFdP2kUD7Ls/Vs62Jx8QdJabrnlE8pHu4rw4U
	 RX9VvmQyxpCg7UF6HZQz6MUIXolhL0cjt391ryuyXHg8b0eVNm5hAbdAhNXJeeszvIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JW2rYPt7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2A2606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JW2rYPt7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796128072; x=1827664072;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=Igu0jQYJRewJ4+ziPDRfHOFP7yXwuYpvrorX7nuawZE=;
  b=JW2rYPt7W0wF8vxpqgaRfNEXWZp6b5QC9f01sRpWUW/F9HxMGb7epvwJ
   Rn+dc564QIUJWHrXzOOKMB61z+1iaNrDsyMXWPTBnPExUdxFiR3cUoDan
   gat48BWPfi6EVMX97VHz9xicDRWudSCzB2Z5ZKnBvQWTI1mJmc57pMx8U
   H/zKUElKczJdv2rN4qjLzLomexS6ivcSaqukJb7HbVF1OTSuJAaMBndTo
   2DNddekv6QMelGRuJrdeQAmZe1Do1Klds04R8gB3wGjrt2bG/oBO3Ub+u
   a1FTZPhqDtmWjOEzXLpw+QbRxDg5i1ZakJJE3uMWPP9cQs5tXCixdFWnI
   Q==;
X-CSE-ConnectionGUID: VAWreW4aR7+D2pcXsl9Z1w==
X-CSE-MsgGUID: AiowG3Q1R9mjZE/eQ18n/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4966306"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4966306"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:27:51 -0800
X-CSE-ConnectionGUID: grtUukc0QSGX/AzA3/cMqA==
X-CSE-MsgGUID: VaequDTIQvOywxvebcA8qQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13544905"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 04:27:51 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:27:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 04:27:50 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 04:27:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hSLSobVuwhTVfDdOlQKeZlRwNaj0uPyYPvJbAYBkxkT4RqIkQi1a1DXv6n40jO/1WJbhtRTJTRF+rl4Yr9wqpwZPXqsbS3lTDKDhEYHr0pq+l90UULsQ5wSZh+EB1VlObfiDkm12FshejvdAUY0LpeENbBsv7Ki1EzSTpRTTSco3tV33l1C1UUdGmck0Wzi39tZgJjYuAyb1M0OSf8UNoycFbbUxyF46wNmsxzK1NgmMJQtuNGSEyfGMQMpU5+cARxmN98n71FJ/6+pgiErqVjXsfG8lD3ID9JCMOUJS1HSBXTgaCATtmRf9XCWkuQ8FhLBTmjDRLoKjiOSPxJ9J5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Igu0jQYJRewJ4+ziPDRfHOFP7yXwuYpvrorX7nuawZE=;
 b=GgayJhIJN42ReKTohW2Jl036T359DO2uwZFkP3d8EWXNemzqEAXR7wJyr6S9jwArKiKodnveQbJG8k0GfwuYNxKKSFvvIcRqOdho8KpRRzq/+EZLzDK+vE4uQKWlzrIFL4lVj/h4xLCveGzeCXgZcU93WxcIociy3fDM6JPBx0DFpzui2tIABsqwB2jHCU0E+VV32s2439zq6kl7CDo8++ZZMjaNIIvW25exr1iWmDQB2pz5UN7Fqizv1MioLZERQIebA13/ieEF4CGOTGcFYvOQjYi5iYIES8PKYoeA+paNbI7AzSMa8s47k2vBYDJJDmljox3YhJX/HbXKKbEjvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 SA3PR11MB984635.namprd11.prod.outlook.com (2603:10b6:806:5a5::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 12:27:48 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 12:27:48 +0000
Date: Tue, 1 Dec 2026 20:16:47 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: Tony Luck <tony.luck@intel.com>, Ben Horgan <ben.horgan@arm.com>, "James
 Morse" <james.morse@arm.com>, Dave Martin <Dave.Martin@arm.com>, Babu Moger
	<babu.moger@amd.com>, Drew Fustini <fustini@kernel.org>, Fenghua Yu
	<fenghuay@nvidia.com>, Jinjie Ruan <ruanjinjie@huawei.com>, Borislav Petkov
	<bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, Peter Newman <peternewman@google.com>,
	"chen.yu@linux.dev x86@kernel.org" <x86@kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
Message-ID: <aw66r2eyLGOTHXXF@chenyu-dev>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <awOwIrJLVLJJVWNq@chenyu-dev>
 <c8f156fd-bf29-463b-9b42-fa572ce87c5f@intel.com>
 <awZtxwVxIRx/oyOB@chenyu-dev>
 <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <89f56594-9088-4b3e-ac7f-0cf911e08731@intel.com>
X-ClientProxiedBy: SI3PR03CA0011.apcprd03.prod.outlook.com
 (2603:1096:4:297::6) To DM4PR11MB6020.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|SA3PR11MB984635:EE_
X-MS-Office365-Filtering-Correlation-Id: f096446a-219e-4ad5-0d66-08df4fa68263
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|10067099003|56012099006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: TVDlcjywwiUsB6pK7k1LWsPseZu4bTmTBQBP0uowBb0UtAfS83AwkTm2N76RSWelCJnXqjL/ROxEsnG7j4vjr9s+7IOlA2LtjqsJM+HR1MrTBXhw8B6hB/VET88wKkSo5NBaClfhI/mCyjErxrbruSN9qynLmC28VVoubfcZtOxmAHVmwVWoXqzhJkn7sXGAMzVBrF0JWIE9WI4Zccrwwl01qDRlKt8/pGzBba3X53ZmcWWeytG3hX2z3AeSj/3leAQt4oxA+LTby6AwTOIBfbczdiI0AayX5AvVaIhzeW3gKhPBQJySI0mX6DMuKeCyR/UeT9K7GkAyh6gBa/TARwb62dka0GjqoueztR2b5SzeSW9RTyHBSoz3yEexZwfXgnhqob35aeM7lcd+5YP206aLO2ecNyUyRARzJ17pJpurzmF9+QhUGQbRS6Nw28PWPdfP4duy/CqfgcqBXiTE05Pa8BrM08tkDfQkz9GPz+UR4v/FsOjPdgVWyCO654gB/nuhvsnzXJMFeI7O1xZt9f6weSL93qiLGDc5VgF/GY45R4u3oX3LpWCSg/uI48IKmgp6FvRa9Yi0RZ+eR5h/Zt3//dh/d6imT3O2Qrg15fpm/EmXTdFMJJXPxmsg5aWSK/sWV7bI7Va0bOqPr0tIXkS1NvhpnBHQFoSC3kPfGSE=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cTJPZ2RVMU8zbEQxc3dUUUk4d0UwQ3FrNGl6NTVobEUwN2hKMXlyYlhGb1Zn?=
 =?utf-8?B?MVBZRHU4TitrcmlNd3hKVUphZEZTUGE4TWUrZm1UU09Mc2U4ZHZ2aVdkbUc4?=
 =?utf-8?B?WFdRLzFUMEhtUzZuZjJnVit4cThIRURxeVZwQjBvd1BWUFloQzNqUWw3amhl?=
 =?utf-8?B?dThJbHZia2tSNytGenhQeDgzYVNORStiRS9oMUs0S0xleTJVNXVvcythTEhU?=
 =?utf-8?B?SG1LMmFKd0ptNlRDajBpcGxOR1ZGRENIWXAzK01wMm9lcE9XYjhUd0s5aDMx?=
 =?utf-8?B?MWZIU3RkWjVTR0xJblNKTnRyS1JFVGZYekhLaDhPem5QNnFwWjUwVm5xODFz?=
 =?utf-8?B?ckFOWXRzTnBRR3hJYjlMSmwzM0pmbGJMSkVqQW11aVJaUnhwVHVDanI5Y09q?=
 =?utf-8?B?R2t5Q29yR0VHUDNwd1FYZVhKaGFDc3B5cUlIaHN5bTh3dE9pZlZ5MHIvMGFR?=
 =?utf-8?B?d2hOMTI5OVN1K3lMak54TXRLbzZvUjlUcExiZFRCZmpGMTJqK0hWR2k4VTV6?=
 =?utf-8?B?TEYydmZpMG5YRVFWZktpR1RQNTc1VmwzRkVxdFJTeU1zdkt2SGN4Rjk1Sm12?=
 =?utf-8?B?V1ZsOFRSOUI2SGRheGI2aXBTNlhHMzNsNU9zNlArb3VwU3EwQ2ExcGhMdTQr?=
 =?utf-8?B?cnlMZm13SmRocWxRUmIzRzlTY0p6dEJlUXlIVG9VK0JadGxNVDIwR1lXNkRQ?=
 =?utf-8?B?anpUdXVXSGxRR0RUekpybnlMdGhnTFhyWWlsU2dLQVAzckdkbjI3bHRRZ0ls?=
 =?utf-8?B?eERuMFYxSWpBUFNRSTM4ZnJIUFQxL0M1UWl2MXFLUGFNRFJHL0VpR25MYlBt?=
 =?utf-8?B?SHR5a2dnV3l1VG5RSk03UFVJUXl2UHJzVE95RFhwRHRObWJIQUdyMU9nNXBt?=
 =?utf-8?B?cXFpUHhjaEs4YWxvby9oRTU0V2sveE9TdXl6MkIwL0hZQ3dQQmxySlFSekdi?=
 =?utf-8?B?d3A0WEZmazU1d3VtUU1Na2s4SmZyRmdKa0RBR2YrQ3pKNTBOTWE5TzVHZFc4?=
 =?utf-8?B?SWFiOW53QjQ5ZFdEcld6Q0tFM0tobmZPSm5QQXdvQUtMcFJjTUFtZ2V3aWZ1?=
 =?utf-8?B?czRpYWlMNGM5UkZ2Vmt5VVByaDNiNFpCRWFiVVEvc056WDVrVWFHSWhnYWtV?=
 =?utf-8?B?TGUzK2hOb3BxR0N1cTFxS0I2dE8wTmU5UWNLVm16cm5DQTBNK1puc01sT0RQ?=
 =?utf-8?B?R2VnZjhGRWxyQURUem9vQTdrK2ppYWxWWlp2U0trUVpTZll6WGs5azdXQzFl?=
 =?utf-8?B?eXphWHBFenVPb3R6Z3NHNVgzNEx3VW5sdXJSdHk3c292b1NiSExiU3Q2S2R5?=
 =?utf-8?B?MTl2dnJKWGN2TjNuY2phUVhtYjVOc3NDTzdMSnlzdCtaTHlmK25SbUtXUjlt?=
 =?utf-8?B?ZEFBSStKVXhwK2JobWYvOXY0ZU1DR3JTV2wxUTBtTlErVVg4R0ExaGRnU1pp?=
 =?utf-8?B?V2J6b1hiZjd1QlgzS1h6Q053OW9nQklDeVVLZWRDVVJ1YjRZcnoxVk5CL3Vm?=
 =?utf-8?B?ZUpsZUxmV2Yzb0VrNkoxZEwxUEJaMlZrQTNZS2ZRK2pQWE9EQkVPc1NWRXFC?=
 =?utf-8?B?UEJ1VGplWFlNWFhwZFBuRGdsanpBc0FxZksxaFNFVVN3bzVSMzE5Sk5GZXh6?=
 =?utf-8?B?Zk1PMWZDc3Z5NVFYMVpqUmNocUI4M0xraHA4bE5jZUh0bjczc0lXTWlMcUQr?=
 =?utf-8?B?Z2pLbWo3NGo3T2xRWDJHcWdRV0Jyb1ZOdGQ3SnVwVmQ2NUlwdU5aNTcwaUpE?=
 =?utf-8?B?K1drYTc0TkhWbG9NUnJjbzFtK3MySXdUMUkxS1FUZ05OaHJzUkZacjdmanpS?=
 =?utf-8?B?aHpIZXpZcUdZMk1jQk5VbEtZNytjcVF6VDVqRjc5Sk1KSGxqcHYyZ1YvbTFI?=
 =?utf-8?B?UWRmUEJ0aUlFTUZNWXZmWTZJNURwRkw0eGJjTFdOUm9tS2hFSGRHTHRJbWtM?=
 =?utf-8?B?Q1hQRzVMaktnY3U3eVhUam9Hb3VKUHNZOTVYMHlBcjQxb3cvWHRBS0x2UTFz?=
 =?utf-8?B?WUdQRDZmR1lxZEdwclJVRGlzR1dVcEZBQzh1OWFoUHhMZGx5eXNLNzNtVTls?=
 =?utf-8?B?b3ZMZGVxR2x1S0lsaks3MndGVGxJKzNTcHhqYzhoYit3c1hRdkRUNUc4QUN4?=
 =?utf-8?B?NSswSWVONXZXNUNxbXkzU2Z5RmtXdTBsMzBtaVZnOWVYMmZvRThYN244aHJ6?=
 =?utf-8?B?U0tnTVpZV3pGV0pzd2llcDlUVGJUSkYvRlg5eHJKNyt2am1tbm96SjI5Ylkz?=
 =?utf-8?B?UW5FTTh6R0l6U1MyR0VlUmJnK2FLc2hEaVByZFNuY3R2aTV2ZUZQS2RHR2gz?=
 =?utf-8?B?MCt6S2VvdUlReXZCQTdvSDBHdTRrYjZYNG8zU3N3a040SitKSEswUT09?=
X-Exchange-RoutingPolicyChecked: B+N1ED+ZBSvlBwtGG/u5a4DvyC7gFx7rowxg7Nz9WRLJn996l3/bmfH7DuBx0QabN6l3kGSrzepF64qLzPY3UTP7eEoE+2/QYCD4sLSGDXXafKVY+X3toN1F+1pxyLWReiJuCBCRS9fmRO2ZIT1rcMplH3Vw3nrl7sQvLrkUmKjG1P74p9W+1elDtyBgNgV+GVQF2TdiWWvlgM00d28WOw6ix7TeEYgzoQdo8qaozezzwTiG54x09YthObCxoY3tSFr188nUt9Un4Xj1nH+5shaIYsxRckz266pQXAR7w4hRg3lfOhJ9k/pMdyW1aXKb2D3L2CWUIAfkvBSq4tNPKQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f096446a-219e-4ad5-0d66-08df4fa68263
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 12:27:48.3201
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4DSNXkHaFPt2bZdh/obUcCrrEAlUOO+JdndhABPqLaW/dpRbLr4Uart2C5HWc5FGH3eGrM3vYM1MpDv9mIu6GQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB984635
X-OriginatorOrg: intel.com

Hi Reinette,

On Wed, Nov 25, 2026 at 03:15:04PM -0800, Reinette Chatre wrote:
> Hi Chenyu,
> 
> > OK, I'm also thinking of the min/max/opt clamp among different controls. As you mentioned in the cover
> > letter, this logic can be embedded in fs/resctrl(by doing santity check in the staging buffer)
> 
> In the cover letter I was actually trying to convey that doing this reliably and consistently in
> resctrl filesystem is difficult and leaning towards this being done by architecture. resctrl
> filesystem should be able to handle relationships among controls if they support the same
> control values, but that is not guaranteed. 
> 
> Consider, for example, the example of MPAM's min and max controls (I think region-aware may
> have similar layout in legacy mode?):
> 
> info/
> └── MB/
>     └── schemata/
>         ├── MB/
>         │   └── MB_MAX/
>         └── MB_MIN/
> 
> When in legacy mode user space can set new control values for the MB and MB_MIN controls - since
> the MPAM driver manages the conversion from MB control value to MB_MAX control value it is not
> obvious how resctrl filesystem can enforce the relationship.
> 
> For now I've just left it as-is - the filesystem allows user space to write a control value to
> the MIN control that is larger than the control value written to MAX.
> 
> As noted this is still an open so we can discuss now as part of this RFC how best to handle this.
>

Thanks very much for providing the direction.

[Open1]:

If I understand correctly, control_mode determines what the schemata file
displays. I thought that in "legacy" mode, schemata would show only the legacy
controls. In the MPAM case, shouldn't "MB" be the only control displayed in
legacy mode? Why is "MB_L3_MIN" at the same level as the MB control? Did I miss
a discussion about this? I expected to see only:

# cat /sys/fs/resctrl/info/MB/control_mode
[legacy] native
# cat /sys/fs/resctrl/schemata
MB:0=100;1=100

rather than:

# cat /sys/fs/resctrl/info/MB/control_mode
[legacy] native
# cat /sys/fs/resctrl/schemata
MB:0=100;1=100
MB_L3_MIN:0=0;1=0

MB_L3_MIN is at the same level as the MB control because
in the code it is added in the same level as MB control:

list_add_tail(&mb->r_ctrl.entry, &r->controls);
list_add_tail(&mb_max->r_ctrl.entry, &mb->r_ctrl.emulated_by);
list_add_tail(&mb_min->r_ctrl.entry, &r->controls);

As a result, in legacy mode the control iteration helper
resctrl_enabled_ctrl_iter_next() iterates over both MB and MB_L3_MIN. That is
why schemata displays both of them. I wonder for this case,
can we add a dummy legacy MIN control, and link the MB_L3_MIN
under the legacy MIN control, so we can only display the controls
in the first level?

[Open2]:

Besides, if I understand correctly, the comparison between multiple controls
comes down to this check:
verify that user_min <= hw_max && user_max >= hw_min.

Intel region-aware MBA requires this sanity check, but MPAM might not. As Ben
mentioned: "The MPAM hardware configuration is still well-defined if
MIN is greater than MAX". So we can implement this check in the arch driver.

Can we say that min/max comparisons only happen between native controls? Since
the legacy control does not currently support min or max, would every new
control be a native control?

If that assumption holds, the validation could introduce
resctrl_arch_valid_range_bw(r, ctrl, bw) and call it from bw_validate().
If the values are invalid, then it will be discarded from the staged_buffer
and not reach the hardware update. I'm thinking of something like below: 

bool resctrl_arch_valid_range_bw(struct rdt_resource *r, struct resctrl_ctrl *ctrl,
				 u32 bw)
{
	struct resctrl_hw_ctrl *hw_ctrl = resctrl_to_arch_ctrl(ctrl);

	if (!hw_ctrl->valid_range)
		return true;

	return hw_ctrl->valid_range(r, ctrl, bw);
}

hw_ctrl->valid_range = erdt_valid_range;

erdt_valid_range()
{
	/* Do the ERDT-specific min/max/opt sanity check. */
}

thanks,
Chenyu
