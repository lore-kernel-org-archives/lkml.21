Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186594;
	b=3HEVIfx5H6WNiQ9yU7NQg+PRDD/+DwHud1Ch6/YQhcqM8/iwozsJ9yP4XeCsI681lws/
	 5WOhyckVxq1XF/si2f16pKGfuUIjVESpQoE3n+wafPIFfUxXI7ZnGfdf9VeQfzDhjTl4Q
	 zfF5cTKkQE50yFqjrL3EmYnM2T7HCXYcf7a9cHAjr9AxiUPGID1PtwZAcmLL7B1rZImUp
	 LWahZ4V38xrydHHhi7+4tbpdGAqu+cS31UnRF/iywV1m0/WhBNRhDvpBF1uOa4KyFF5Z+
	 xlwIjY3Tbx74xEz9emEpSWrnS0UqdgG5YyJLLyOyvNDItzb+WOU9N1pOGXpIFBZbLjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186594;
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
	bh=A2AvIgZ2Cus7knXjzTDTSxGoygrDgXjwWoCbjEOzWJ0=;
	b=yCGJ340LsaQYWtFsvpGr1rMG/VLw0yuOFKQOkw5+uQd4/LtDdMHOK40PYRpvXUJhBSsE
	 hbM27b0bOpBjC05shDnMI/AdJ56SQOM5fT+UJ9QO9TdsdJziiRuEzNHaIcf/PMTRrA4vP
	 mMJdbqn9JyEMuYGGCpOJUulFJtdzN4EWj6hjbvIrX8BC3POJt/vGrZaC6J6/7wEVoD4tP
	 ejgbM7GX2dVgNH6GGfjVrKb5LtE0yXwopPcuukCy6tyaNX/TADyloS4GN/mSYR1aToGee
	 qr5RobLMJdYmrHxvMqRvzwCJr6ceiNxO7/iD2zdnoLno17Cep9V1JySQyIrMSe7jzDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0CmpIt0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A9A2606A325;
	Wed,  2 Dec 2026 04:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A9A2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d0CmpIt0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796186591; x=1827722591;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=A2AvIgZ2Cus7knXjzTDTSxGoygrDgXjwWoCbjEOzWJ0=;
  b=d0CmpIt0m4B50O+6PIFY/z5+Hj5kVqMyulXGQHP8iKXhgBR4+PNXTK7D
   veIQiJPw9BZ6HPYmRvcpJuuIPrEl2bSMhBGMBVKcmkL6khrzq1WmSgFKo
   eQ9O8vaJProopsoHjIprXcUKjIgFRmdYR+vkSPNqZuBMjLor91re7oV3V
   FgBNI0610FTffAI/1z/qXr9lwy69ylJ1ie1HK+faAH0ljLIzarS4h/WnQ
   YAV/PVGVdjpJz8JtwbMUUYpLzJJ1OFswHqCR1c3hx2/8x3oTL0Z+kxmss
   aWRQxvDhfdKwlIjolh13mogI323asPE0FRIa4mt9SOi21fFh4hLFOcjq8
   Q==;
X-CSE-ConnectionGUID: adVsh9ofT/C1a3buCTQ4Fg==
X-CSE-MsgGUID: fO1Y1Gj2ScGtUo7Vp/68gg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5089210"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5089210"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:43:10 -0800
X-CSE-ConnectionGUID: q3R0RRvvRAKQBqKQMZRkCA==
X-CSE-MsgGUID: mCHcv7CsTSqTOBKymI/GpQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13644449"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 20:43:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:43:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 20:43:10 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 20:43:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xd0gaMlEy0Kixag9ISt0iZ97d0tOIc1bjxgWGVFSAa1OBdDAL2aJaxv4ac1XFYHqaAHB5X99cwU5VHoF0lk6q6tIdOFJI7GonM+kyDshHgIhnsCzyDbmKCMcrhY2ImErBfpN+wo2gVIVrrPAyzW4+DXnTVpne7Fmd+79xyeiVh7SYbR/awGikofrw6nSW91lU343uuYJXg0HX2zAA6splcWbvgN1PJZPzpNLC+gwXGj4s9U5YIjwOk3rrh8czGUqGqPAW4K9IVBd73HrZMmJZ75dunGTWDPm+3BwS6VONI9dwr02Py9UbpOlpQrmYVBBph6bb01okSqXMGldbT7Syw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A2AvIgZ2Cus7knXjzTDTSxGoygrDgXjwWoCbjEOzWJ0=;
 b=CeAUZOJE8qPZWByPPz2f7xXHOuiUJoBol0HiYqM1QS5BzUWGQYKDh5zLhcRprTHJuBy3JlJ396mJ2miL1sjCFuiIykrxAjZclIq7E2ozcunvQ6KxuwA0LgEb++6tL1VL0XVNNUzbiB4UHj3lrkTBAKk54Qx4ktKrf8S9/zZFdxkoAwYL3ifAVF7+qNqLvJYZo2FfG0TtZ514hK+uwuytoQePzyenpSDDNHaIjNYdzPvgcECLEehCnVYaBO+5cnXgJeHV2I6DxptVsxVKYTDok1kkJ4OziSwVtDVYUh9pmruEWGMUMEdhPBys20BNatLyCmozr13kjWhuK1tsdT9DZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH9PR11MB821391.namprd11.prod.outlook.com (2603:10b6:510:3e6::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 04:43:08 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 04:43:07 +0000
Message-ID: <b42fe81e-54e4-4deb-88de-efcfe2d7fbaf@intel.com>
Date: Tue, 1 Dec 2026 20:43:04 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 03/19] x86/resctrl: Add PLZA MSR definition and field
 layout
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
 <bae2ddce091c40f38cb61900828b655014dd88d0.1794437052.git.babu.moger@amd.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <bae2ddce091c40f38cb61900828b655014dd88d0.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0217.namprd04.prod.outlook.com
 (2603:10b6:303:87::12) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH9PR11MB821391:EE_
X-MS-Office365-Filtering-Correlation-Id: 46ce6112-6bb4-424a-28b0-08df502ec2b1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|3023799007|56012099006|10067099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: ZaAi/naD4J+9uG1AsZsX1hssJbgar8WYfA2fgulefxfCX7iXDPwkXJZZik6NOJqymiMq6AS4qzYQGHoCFB6b/MmnYXHahR6JMDSGQUNG+JHdkurMBWDbqOsKuCJ82RdXeH7tVvyQOwPOFiYd0hXHCzmtkFWWLkO1ciP8Gvz1j2eb9bDE3Z9cJBob8ogvkC64bIhe4IFCFaBEDl3evjtNqMG/ofdpuqWtD9igh0UGzmJ5a8pJR0Ot/FfnAjmt8zTCmb23yad3FWe5CcY6ibkRVYUVNKx+EbfJK0dTPnNJqPFeEq0ltEe2lrz/tCN9fI3QvdidKUE54XYCuH+2tPBNM1Bm/IF6d03UamMw+fuKrkvVlCc0UI4sKSu4YBXCi1UldtP1AyXsCVpNAt5jFs5tyUGZybpHwAHBt89wiFnfOjEfTsuAyQ0LXnAM6Fh3owxJAHZZ6MBaluPDUG1iFOnQjvQY1TAjmWDUHuJDncXKBB0+9e/pSzc+b0ITA9ixx1NBw2OnYXi9/B74+/cCursxKFmt3zdPPWOeBdgUEU3/W6XCSTmGowOL9+WmXRXEuPH9vP9MfnPVlKxO3r9Pj5wgE2Dlz22rzM3qHndOprnXDkZ89HnITGT7pW8zJtfD6gvRPqAmXt/BRqjHDacvSNpFEmz11H939dEi1lyrOQlmFWw=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(3023799007)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZSthWmpqN3RUMmRmNXhNd2ZEZ0ZsVm1PYUF3c2ZqdWhiMlRDcmJudG42bjZE?=
 =?utf-8?B?dFU3cHV6RnlmSzZqM0g0emptelJYNkNlMGFoK3R3bG52dzFKamhFbTNNcVV5?=
 =?utf-8?B?aG9RQ2QyTloyWUxoZjlsRmQ4RXordlF1UzNLZmJCVHU2UlJIYUxaazl0M0xI?=
 =?utf-8?B?RS9pK3FhUXdrc0RxSHFuYm1LcTB0c3dNOEUvWkY1SFZreG1kK1lLZEV1VzRz?=
 =?utf-8?B?dkdpWWhkUkk0U0JBWnNpdDJMZVJVQ3NZRXhlcVpCbWhBVnJUVkxST2F1K3U1?=
 =?utf-8?B?RHdyb0F1dGtVdFh6T1oyeFEvdS84V2p3OWNMV2xubG8yTmFleHIxZnBvUk1C?=
 =?utf-8?B?ZUlCWjF4YWl5OXVjdVg1U3BCWEtWVThYRlhacFJJSWZJZWtlYjhLcXR4NlY2?=
 =?utf-8?B?OWlsOTJzOEk2MnpxcGNIaERWWmdZNnA1R1VrOC9yRWROSHNCcUNuTGU0aGtI?=
 =?utf-8?B?WWw3eitjcVphcytlYnd4c3RqYUhkYmcrQjZaOWtHaE5CdDczd0JYWUJWNG9E?=
 =?utf-8?B?TjdXQnRNanNocFc2a09IOElNRjdzUm9oYWhKQzF4cWRKNlJTRWdMTDJaR1o5?=
 =?utf-8?B?QzJ6b0J6QmFsNzU1dkpCRjQraFJqeXNnYzdkMEdYcVJCcUdocWthSDRQZktN?=
 =?utf-8?B?RW9hYkVvenBDWGYvWHFUMHdUVFJtUVNJUGs0bE95U3JtRXlRR2R2YXZPeDVp?=
 =?utf-8?B?VG9JUjdvbDZGeUd1ZXpQQ0lNNExJZGpUODNxcHZLeW1nZFMzaFY4c0FPZDdK?=
 =?utf-8?B?SFlDYks0aUFpWUhsSHhZc3RpeDhGU2U5TkhNWDBvbytwMlpSZzFNdExHQjN6?=
 =?utf-8?B?dGtKY1lsbVJpSEhwYTVJSWU4RUJKWFFKT2NjQjNRRGZMb3RDbVpUc1NGVzBa?=
 =?utf-8?B?dWJLUFI3QzJBNGtCVk5Qa1g5UDFBVWVYRkJ3bW1PQ2kxUlMwUnR0ck5sT0Zo?=
 =?utf-8?B?UTJjN3hxWE4wQlN6SGIvNjM3OVF0SHpLVWxQemUrb3hxL3lIaGtNZ0UxQWpF?=
 =?utf-8?B?enVFcVVWR0dVVGlzNGNqL2FHMC83cUhENi9JdXd3RHJLNy9tanhBM2thd3Uy?=
 =?utf-8?B?cGVOV0lIOCtoREllbW9VYW1GUGQzYWlYT0EzYUdTcWpPZ2NtSGcxZkM3R1A1?=
 =?utf-8?B?M0pkcWkvdklqZlFDVDBjNG1JSzBzaWdlSGdVUENIMWVPVGdSUDNsVU8zS2FO?=
 =?utf-8?B?bk9rQVUvTGxDTFBqMk00Vys3Z3UzaHEvRm81dE85VG9CblVab0xub28vTTQ4?=
 =?utf-8?B?bFlQc3BkbDhkMVozQkRtdEpLMUdFeDlLSFFTVFB4QjBxbW1SaUJQUk16dmFT?=
 =?utf-8?B?MWpkUnIzZWV3Y1hyZ1A3M3lSMFVMWDNnV0ovbFozVE1iQlcyY1dQZWJaUUMz?=
 =?utf-8?B?eGFYZGR6Q25HREp1bnNPTy9UN1p3djJlYUQzSGlyd3hNcXAzek1FaWo2ZG9L?=
 =?utf-8?B?WHdjZlZacjB6NU5rVExQOGJzY0JaZlIzS0FkZVZPUUZrbUJrQ0NybDJwTkVF?=
 =?utf-8?B?dksvM2lESWlmcWNUNUNtQmFsOCtDOThVdytQeUNnWDkvNjhkWldpdWdWcWw5?=
 =?utf-8?B?WGhES0VreFdEbk1RakQ5NEpLZ0VhblNFRjZLdGcwZlRHalhTb1RJdFZDYU9W?=
 =?utf-8?B?REpKeEZWTFJFbmtzWjV4cjVYejc4ZFZEeWh1NXRzNzVDUmxFVDczYzVjMGlC?=
 =?utf-8?B?azAycTlaM21QRU42Rk9WQWc2eUYxNXhkY1huQWZadTlLSHY5cVhLKytvR3V0?=
 =?utf-8?B?NW05L0FETzVoUGFyWWJ1bWRPeFlWZG1UbUJPenZOZkFpU0I4WXB3bjVhc1Bh?=
 =?utf-8?B?UUhIaEVLTUlRYzNPVllmbFBZZHN0U2dZRUtMblIvbHdoc3J4dEV1bEF2U2dO?=
 =?utf-8?B?eGpSeHlMWEE3RHdCNXp3M2diNkhyZlZHalR1TFFuUXRGVXBhelhueDlIUUxE?=
 =?utf-8?B?ak5mUDEvTTRvMktTMnp0YnJMMzZ1a1VSbDJmSEYvSGtVaGNNck82dlY2V0RS?=
 =?utf-8?B?YVg5S1dRd3JmejczUVJIY293WnJDQkNWblhoNXdVaWJKUmVMcUFNTjV3ZzBj?=
 =?utf-8?B?ckh5SUpUKzU5VVA5ai9YenhDNW1FYVJaYnhRamFSR2hOdUx2M1FyaSs1L2wy?=
 =?utf-8?B?bit2VlpTYWt6bktsWlN1SXNoc2M5VnFENjBEaysrdEFwMGZaU0pydzZvbFR4?=
 =?utf-8?B?ZURVL1hxeDdyQzg2OUtiNXIrK3R2MkpidndiQTZRMW1BeXY1b2J5UnRrZVUz?=
 =?utf-8?B?RzRxOXdHQ3lFUGRWUnJWSUNES0RHOGthbVBFVXdzUEZuMnR5eDh0dlZLbklY?=
 =?utf-8?B?V0lSR3B3MUdKQzlMMVhKTTJhTnpleHNkUmtLSHNyM2FUYnlGcSt2cG9qZGF3?=
 =?utf-8?Q?KaeJFLvJBN5VyWoo=3D?=
X-Exchange-RoutingPolicyChecked: VzSd4R4rHmMmnjBHtECNmGMy10jDppgVfv1ATbtqtNWA3C+2VN2Jm2KoR9e7m+RXBURuKntYGHelH7o4hv/UMUZsNHdzl19tfdh4LvN9AMOujB4bjcNqEpcYixvFXQ3QS7N+UGETEn5G1h5hh9lffrP2HzrpKOWBC3StsHk3QQG9LRQZ6YbM6dqqi0fbwaASU7EQxazOhA7C6fQmsjiKJOmhdV7KbNvDVWb5GGWwhPMPGh1C6T9+Fe3qx4q1JTxYQdkcKICv6kS20n3CznKTrBfliv+1g6LDT+pKVEL63xtsE7Br6xHgtzTdUQ+ILC8LGjCZxYSDaZjUojInboT2vQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 46ce6112-6bb4-424a-28b0-08df502ec2b1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 04:43:07.7561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VcNVNdE2zAVGW/nLTb5c4kftbeb4zvZ3gbl5TAPQRay3eGMggQWRvIMhff4K1HZIyqkWfDGXWgoA7kF1FnPEqgZnMh20Of6VRFMY8EC1qFQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH9PR11MB821391
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:43 PM, Babu Moger wrote:
> Privilege Level Zero Association (PLZA) enables a CPU to use a different
> CLOSID and/or RMID association when executing in kernel mode than those

Please drop "association".

> used in user mode.
> 
> PLZA is programmed per-CPU through MSR_IA32_PQR_PLZA_ASSOC, which contains

I assume next version will rename this (and all its references) to
MSR_AMD64_PQR_PLZA_ASSOC?

> the kernel mode CLOSID and RMID, an enable bit for each, and a bit that
> enables PLZA on the CPU. All fields except the PLZA enable bit must be
> programmed identically on every CPU in a domain.
> 
> Make the register and its field layout available in preparation for resctrl
> support of PLZA.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
...

> diff --git a/arch/x86/include/asm/msr-index.h b/arch/x86/include/asm/msr-index.h
> index c0914829a925..13f81a0587b4 100644
> --- a/arch/x86/include/asm/msr-index.h
> +++ b/arch/x86/include/asm/msr-index.h
> @@ -1306,6 +1306,7 @@
>  /* - AMD: */
>  #define MSR_IA32_MBA_BW_BASE		0xc0000200
>  #define MSR_IA32_SMBA_BW_BASE		0xc0000280
> +#define MSR_IA32_PQR_PLZA_ASSOC		0xc00003fc
>  #define MSR_IA32_L3_QOS_ABMC_CFG	0xc00003fd
>  #define MSR_IA32_L3_QOS_EXT_CFG		0xc00003ff
>  #define MSR_IA32_EVT_CFG_BASE		0xc0000400
> diff --git a/arch/x86/kernel/cpu/resctrl/internal.h b/arch/x86/kernel/cpu/resctrl/internal.h
> index 03cb22f4e607..d75013ede600 100644
> --- a/arch/x86/kernel/cpu/resctrl/internal.h
> +++ b/arch/x86/kernel/cpu/resctrl/internal.h
> @@ -226,6 +226,55 @@ union l3_qos_abmc_cfg {
>  	unsigned long full;
>  };
>  
> +/*
> + * Privilege Level Zero Association (PLZA) is configured via
> + * MSR_IA32_PQR_PLZA_ASSOC.
> + *
> + * @rmid		: RMID programmed for PLZA.
> + * @reserved1		: Reserved.
> + * @rmid_en		: Enable RMID for PLZA.
> + * @closid		: CLOSID programmed for PLZA.
> + * @reserved2		: Reserved.
> + * @closid_en		: Enable CLOSID for PLZA.
> + * @reserved3		: Reserved.
> + * @plza_en		: Enable PLZA. When enabled, PLZA applies to the
> + *			  given CPU.
> + *
> + * The MSR_IA32_PQR_PLZA_ASSOC must be programmed on every CPU in a QoS

"The" can be dropped.

> + * domain. Each domain supports a single PLZA CLOSID and/or RMID, and all
> + * the fields except @plza_en must be programmed identically in a domain
> + * to ensure consistent behavior.
> + *
> + * CLOSID and RMID selections are controlled independently. When PLZA is
> + * enabled (@plza_en = 1), CPL0 uses CLOSID and RMID values from
> + * MSR_IA32_PQR_PLZA_ASSOC depending on the corresponding enable bits. When
> + * PLZA is disabled (@plza_en = 0), the CLOSID and RMID are always taken
> + * from MSR_IA32_PQR_ASSOC regardless of privilege level.
> + *
> + * - @rmid_en = 1: use the RMID from MSR_IA32_PQR_PLZA_ASSOC if @plza_en = 1.
> + * - @rmid_en = 0: use the RMID from MSR_IA32_PQR_ASSOC.
> + * - @closid_en = 1: use the CLOSID from MSR_IA32_PQR_PLZA_ASSOC if @plza_en = 1.
> + * - @closid_en = 0: use the CLOSID from MSR_IA32_PQR_ASSOC.
> + *
> + * This allows PLZA to override only RMID, only CLOSID, or both. If both
> + * @rmid_en and @closid_en are clear, the effective behavior is the same as
> + * when PLZA is disabled, with RMID and CLOSID used from MSR_IA32_PQR_ASSOC
> + * irrespective of privilege level.
> + */
> +union msr_pqr_plza_assoc {
> +	struct {
> +		u64	rmid		:12,
> +			reserved1	:19,
> +			rmid_en		: 1,
> +			closid		: 4,
> +			reserved2	:11,
> +			closid_en	: 1,
> +			reserved3	:15,
> +			plza_en		: 1;
> +	} split;
> +	u64	full;
> +};
> +
>  void rdt_ctrl_update(void *arg);
>  
>  int rdt_get_l3_mon_config(struct rdt_resource *r);

Reinette
