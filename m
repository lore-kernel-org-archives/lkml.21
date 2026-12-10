Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796891375;
	b=1m3akyPYYTHXoBOxZGbYKZh9XjfkLtn83dLLxbSvvxpTMgc1/CLe4fkhWrilTx/0ONK7
	 ZltL0m74t2o8jzIQIMjpiJ3KaORuiYM8N8k8Vx34f13ard/RhsPNU3DOIEty6Od6QNFin
	 dInyFXXM5BdnxDtLk7Ml6+crEiOIvl4duuoqm7KmQfyuqNbJ1P2fMd6GjQfiOsiXeYgId
	 uGZNy3iH8B0M5IK/C4QglOD1ioBcN++yBBEGZbI2On+HNwciqYukZAe5xgaGLjd1R93rI
	 wE7VLcKBBgJcYQJGuup0bmoYwyjgPTCPf7qorGT8QVjKSXGYVb1wz+JHFwxjM0V7fEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891375;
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
	bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
	b=CkHMOdimp3h7vfiOPdCiin1Ym8IMbYCTW7YdMUY1lw2f3ntQuNui3fK8aWus2QU8zGSk
	 axF0NxqshVpE9qsEjpg2DR0Mlv3LEppcV2axJxyKWkMVF7BhC2ZDxCYc+mm+PMKndIwm/
	 FOUcwM9hMJBipjmXSFjACq5F+u4IL/3fejbd/BPqw5QVp/BGRloejPVCmbjjeiLvlb4Og
	 ljWBHfkDDd3jH7aQxvA8d2SGnS32gwYBhcmMYBufWM5CiHOMqhakRyfvlhLgsEjAJ5+wU
	 MBWYeokPFAcsZVVSZxU1eW2/vAhnG2Gm4Qv2MDRNFEPM8dsh8fHAhol1gn1+qBpu8+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGtfmUtZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0760606A31A;
	Thu, 10 Dec 2026 08:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0760606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NGtfmUtZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796891375; x=1828427375;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
  b=NGtfmUtZglUpzGqkGh3umgEyEAr6bx7OnvCJ/NyJNRVVHH6wglW1XY3r
   yanJl4GTthLfESHPYPTtnkRW2kP9PDi1pAyhc0XpqewsQ5SyR26hQZNPJ
   znIREZt+0xpSanWQqv/yD/6TZLQMSyOHl2U08P/ZY+EoqNWzvG/S0ppoK
   sDXl2OFVZKT7kUpomCXi913O3KBkRvjeq5vXGwlyCj6y1cyGNbGR40Unh
   Ay13x24E96dzxu5ZSmKylRm2kpOMxM9dDQdUhib1V/fLySuQhWb4tvgvo
   EZwoNvT6eVxD+psIW2apvEFS+0DpJH3YfjQPAaNvxtwLMUcluWKnpNBCP
   g==;
X-CSE-ConnectionGUID: u07m+gsqR16tATpTOCwUUg==
X-CSE-MsgGUID: a36LxOEFS7KaYwW7VrcwJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5808641"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5808641"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:29:34 -0800
X-CSE-ConnectionGUID: Dhv39IDLTxys8HQPRX8/RA==
X-CSE-MsgGUID: EOJK6FMwTDalGXBqRR9ueQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16069846"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 00:29:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:33 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:29:33 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.42) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:29:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qpW959wSfouE4BQy4XtvLoE4h+K4rcgb66oqyNOj/3iaT3GHO5vt01C0ccfmKtCzJrJQBg8/CItgRFnx++vp2wp/D6Bf8Ji2pgTVkNXcC4ppEhZXqFGhj+4zgDRkBkiwp80YMrKutffokDI05KsOYfPaobeJgzEr9rxo7OhH7w4qpObaooLEc3clJOpAV4Hw/io1q/sHJB/ERlm3+g9L7f6ziwgM1wCGT9hnWdMhX8YidbRCNHJ2fa52T1yeAensWjKMg0r30GIak12TdDjxLHN9Y28HZblsR+jHKeGiwKjvzBLB0Z3yxX1L4LiaABluEWpxs1Wz42b/SmTW6GuXVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2KeopO3yghzipUxG35tHMtgutBw3vKaKmEzqTccmM+4=;
 b=gCMWiQA8jUmu3EW1G6tBfoF1aduH0mXt7Azbi90yGX7fi0IHv9NIv53gTy8NdpYwUDWpioudNgBfw2+Nr4DlKq7GoKPm6n+5cKXtoeBWqD23GkXIXdAX3LkbUhnTYEvIPNga9Fp9vHmz8RlC0jZIV2VLVRh0VWQ8GDVUdw9nhsY9hcW9yaNmWah5HUbRaPX06+Du+uMWe0v3RVWBlKd9P0n70WQvi4Gail5dsV6Kss1ITIAcFQ+Rvo2vRIcPh/OuPMJVicIYMJC8vYCYEXPlWDkG1A6JPO9Iw1mRbVUCF1UoXp6aDS3FLYU7Wh7704RhjeYYQK6hdyOE1aDvVqm9aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com (2603:10b6:a03:3bb::6)
 by MW3PR11MB4556.namprd11.prod.outlook.com (2603:10b6:303:5b::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:29:20 +0000
Received: from SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3]) by SJ0PR11MB5630.namprd11.prod.outlook.com
 ([fe80::79de:af84:3b43:84e3%4]) with mapi id 15.21.0662.007; Thu, 10 Dec 2026
 08:29:20 +0000
Message-ID: <1d570574-0cb6-4812-b6d4-aaafec489ad3@intel.com>
Date: Thu, 10 Dec 2026 10:29:13 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff
 exit
To: "Craig I. Hagan" <hagan@amazon.com>, <anthony.l.nguyen@intel.com>,
	<przemyslaw.kitszel@intel.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<tactii@gmail.com>, <aleksandr.loktionov@intel.com>,
	<moriyax.kadosh@intel.com>, <vitaly.lifshits@intel.com>
References: <20261119221548.10466-1-hagan@amazon.com>
Content-Language: en-US
From: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
In-Reply-To: <20261119221548.10466-1-hagan@amazon.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To SJ0PR11MB5630.namprd11.prod.outlook.com
 (2603:10b6:a03:3bb::6)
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
X-MS-TrafficTypeDiagnostic: SJ0PR11MB5630:EE_|MW3PR11MB4556:EE_
X-MS-Office365-Filtering-Correlation-Id: 48a831b5-1e72-4be0-e753-08df5697afdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: R2MI1EGbc9cyKfDYe2DHWm9cNOMhWp8YF4g4tmY54BymiGUEZeLtHQ3I9oUypU2x0dWFTHeHxxwCXzEiqP+4JhKMbh2Wm9/kabAkWr/eHHsrtNENVY01xmL25YkZN9kGKCsuLEsndLDPBTxfsboi8i3y8UHa70TKJUDr46GRdNhbYyXVCYIboJS2XQag+gVT0bCe4sPTC1YdOQqNq743XPuv6a7HszzyGTbIqjzo4LJm7OjvpLkkcjl2tvqxJ6pFPXtkVlagCuCg2NBgBMUkQh5j6OgpPXSVFtgc1PQGT93cCLRTbe0lAK4CDVT9yhUXXZUPut02/YDyzGPsbQJ03qpXJLKnamZ93+bhJqmMhWCm1mAeyvRdFxU9YXr7K48JVKAurMYHHt2bpUVR+CRH8mSbshli4/+7TRhxJ19hkZyS2K4Vn4VZSkG5ecLIDT/CcvK+gh5G3Uv5Hodsvtr1D6CoJzmh/lZRyleZSjjT2CgkWhZmKoJgjkwsGbeT3LA+WWrEaNTqm0kKfWNjPnEdRb5kcAO+6iEUMMbHAfLwAH306eg5CF4HhWfAoEdINjl8FNKb9vBOsWJUQTgAIi/ho9dIwE9gESCis2q5iBE/N4Np43FjBwt8uwjmSFRefR21MzIOUrsS2ViTqlc9f4oGunviXbxtY3wQ4KceCCCY8hc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR11MB5630.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFpnci8wSlgrMXFqU1liY2x4Z3p5cE9EVkp2TXprcnQ3NmZITXVPM1FnUnFC?=
 =?utf-8?B?TlY0WTRSNmFyR3hjbWZGQkhoczdseCszTXBOenJ1cC9hRXo0dzk1WGthYmQz?=
 =?utf-8?B?ZUhIdDBlb1JNUG1ZRSsxVG5XRy94dGdxUFdUL1l5MGZqMk9jZUNqQmJ6VHJn?=
 =?utf-8?B?OUt0TEtJWjdOYVRFZXJHQXAxS29zOUh4ejd2V3lDQTJFKzRuWDhvTks0T0or?=
 =?utf-8?B?WGVqZnZoUXNxekdoYTVGTkVKRnl1eXhOblJMU0o0cXQxWXZHanFDcG5OYkpj?=
 =?utf-8?B?VWNrK1ZJck9ra1E2T0UxZmpNY1c2UStITm9Ra3hvZmJySXB5bHZhTFJmS0J2?=
 =?utf-8?B?ZE5vRnVYME1OMkoycnJOZE5jWllqdU50alVmeHp6NkZvaXB5T0VXdVpIWE1Q?=
 =?utf-8?B?czJZWGNhRHJmL2Q3UUpleWZOMmdnSVRUZG5lNkN3cWlkb2xjL2ZqN0s4R2or?=
 =?utf-8?B?WEUvTi9vL3RyNzVpNmZjUUpCMlNBWStXeEFpdUREeUFWOHQyMmlHOUYyc1Ri?=
 =?utf-8?B?SGFXNXhKeUVjSmc2bVEvSWxwUzFiYU53eW1iZDVwamJDVU00OGhkc1dyUWRK?=
 =?utf-8?B?NUhqZXNTcTgwYjJ1SGNrWiszSzVlVjdRdFh0bEZqcUdvT0F0QVQ0dWQwRFVR?=
 =?utf-8?B?NFFqMkw4Y25QdkhEVTRDamJOVkVFODlnSzFEeHZoQ0s2UEo3cWI5dXAyeGU4?=
 =?utf-8?B?OGtLVXBtV2ZqTk5XcWRqWldNcXFJZUZLTDFqcVN5d0lFb0IwbVRZYjR0R05K?=
 =?utf-8?B?N2ZUUDJWSkFyUlZKbndlWWJnTVk3aC9OSVNSb0VlM2xmQWhJSzZxcmpLS25W?=
 =?utf-8?B?V2doLzR0QjRuZHljV1RVOTYxb0plUEFpQUJ6NitTTU9md0I2QitNNEYwZ2R3?=
 =?utf-8?B?aWRTN25ZT1B4eUdtKzdma2YxNU9UUWM5OHBlRjJLOTJwc1NUNVNua0lQTlNm?=
 =?utf-8?B?ektFSlFOcmxDblpFQW9ZUzZiVnhBSnR0ZkZEMlY4Ti9YNkhNL3NRT0grSjJP?=
 =?utf-8?B?ZFNGcmFPLzBtSW5GRlVsM0xQdVZhMW5nbkhZSS9JbTFwTU4zVm52cGJCbVEz?=
 =?utf-8?B?SkVNTTZWYit3KzZ0ZWNNQUFtWU1XcURVNzVBVEM2RkMvUnE1WDVySklHRWc1?=
 =?utf-8?B?ZmpwcElvN0hOakI3cFl5SnRORHpqMnphREFHcTJPUkIwcjBNa3R0L3J1UHZM?=
 =?utf-8?B?K282enRGTHBoa3NZdU40ZVo0a0lwQ0RkNkhHRmFKY2dJK1Z1NHRtVC9yZU0v?=
 =?utf-8?B?MVVZMTBHdW8vSGpZRHg3RHZseVhWaE5PTXZzUEx3NS9jaTRNRFl6QUpmVlB2?=
 =?utf-8?B?T2NBTHFtQm54Y2NGclJyNzR6dS9xWkhEU3RFamdwbGd4MUJnQzMvTk4wUmlT?=
 =?utf-8?B?MGE5RUdkbTZDMjU0ajVZVUlnR0V3Rkl2UERvZjFmWG9GTWxselBxQW9qbWs5?=
 =?utf-8?B?NDRKeTlVckhOaWpwQS9tcUNBNGNsTjlEblZPam9ZclJ4emNYY2padHV2THFR?=
 =?utf-8?B?dGFhVVFJcjJYMlBtUDduOTF0WmtYbFFCbTVLMHB3cFF6MHFKODc0TEhpaTJz?=
 =?utf-8?B?eFBtTXRWc1dsc2NsVDAvdVdEbFhEYzBJSUVaWTlHeE5Vb0NIdWtyakllTWVU?=
 =?utf-8?B?R1c2eTdqTnJreHNwV01nVzdnb0NidEdueXFxcEFvNG5SdkNpZHl4SVZ4SDlj?=
 =?utf-8?B?UG93VlkzWkVzQ2Q5ak9oU3pWZVNzeFdNTGc1Q2kxbWZvV013c3NoMU1rUXVw?=
 =?utf-8?B?dC94ZEk3bk1uemJETzlENXRMOUtjL2JwUFJpZVBhT3IyT2pPdlNvSHppalNI?=
 =?utf-8?B?QnpzWnJvOUJ6cFJLbkdvdTUyRjZuNjg0a0xWV24vdUUrVS81ZmplMHBzNEtY?=
 =?utf-8?B?Um5sdCtRTXZDRWwyV0x5d1MrR21wZUljRFdvM2RFR1R4WUJnTXNadU5Ta2lw?=
 =?utf-8?B?dTNmdk9LOUVNd3J2QkdvS0orOGhHWXo2MCtuU1FRMjNLQjhjSVZpWDF6SDRM?=
 =?utf-8?B?d0FQbDY4L2VwN25CUHN0RjU2bDJoemlid0UvRFZ1WGtCanI5QjM2OEVVNHFm?=
 =?utf-8?B?MjE5SU05a01XclgzdmRPVU1BN2UxcXMzYjlUTlZ0YzJqcU1VdGUzd3VidjN2?=
 =?utf-8?B?aWpZU21HcTc0UUVQZE5NYnZIZjZMcEJIelF1U1VTR3ZGR2pQdTIxcnBjMklw?=
 =?utf-8?B?QnJpQkt3all5M01sVldTSFFoUnBkaDBSSzZzVlltdjhpNWIyNWhqbjgxbkhs?=
 =?utf-8?B?RG9ERk9kVVQ2KytIUmlnT1c4b3Fyc3pHTVlGYVRWTFFxMEN6algzNVcvUW1B?=
 =?utf-8?B?MWRuUmUzc1I1NTVMSFJrQTRlbDZPMDB0NGR4SXN1V2dWdkxKaTMvQT09?=
X-Exchange-RoutingPolicyChecked: V6CNC8Jqz7xFtyFUB5uYcQh4A5P50FG2YfcpZQLblIgqQ6tJAcYjHVQrRMsL+fU8qsQm5Y9Svv3TG6tzaU+b254EqI3auB3uqJ6hIRuKaUyGKAiv4Saej70K8QL+pYOuf3TrNytnc3bxFUTFu7hObGjyLKR07hiAJWPekbHhQJE2dIZuUrT78LaRXd544KN/awpdcH+ifCAqh4gWTAUe1Q2fZtyV7J9SpmIEfdR883p75B4Tm90JsFAomSFPCMnbQ+aaTMx/HabEK2BzTqhUMIJjhl1h1qshmTgttQNVhfSjOTjrrFW0FUWjD70iWiqXCqHZplAqmeALVMuSnmrJ4A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 48a831b5-1e72-4be0-e753-08df5697afdd
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5630.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:29:20.3471
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qNebc3Bv1c++5Ox1Ip/oR7QKpL4AZwzLpXGcndtIMsIqi1Dlz97Zr/Usz67vOx6wwhCgJi5AHGvwfSkWaOr6ug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4556
X-OriginatorOrg: intel.com

On 20/11/2026 0:15, Craig I. Hagan wrote:
> diff --git a/drivers/net/ethernet/intel/e1000e/hw.h b/drivers/net/ethernet/intel/e1000e/hw.h
> index c7ac599e5..efb945590 100644
> --- a/drivers/net/ethernet/intel/e1000e/hw.h
> +++ b/drivers/net/ethernet/intel/e1000e/hw.h
> @@ -604,6 +604,7 @@ struct e1000_mac_info {
>   	bool autoneg;
>   	bool autoneg_failed;
>   	bool get_link_status;
> +	bool dmoff_at_lsc;
>   	bool in_ifs_mode;
>   	bool serdes_has_link;
>   	bool tx_pkt_filtering;
> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
> index c3e944ee4..47a6964fa 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -1785,6 +1785,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
>   	/* read ICR disables interrupts using IAM */
>   	if (icr & E1000_ICR_LSC) {
>   		hw->mac.get_link_status = true;
> +		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
>   		/* ICH8 workaround-- Call gig speed drop workaround on cable
>   		 * disconnect (LSC) before accessing any PHY registers
>   		 */
> @@ -1864,6 +1865,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
>   
>   	if (icr & E1000_ICR_LSC) {
>   		hw->mac.get_link_status = true;
> +		hw->mac.dmoff_at_lsc = er32(STATUS) & E1000_STATUS_PCIM_STATE;
>   		/* ICH8 workaround-- Call gig speed drop workaround on cable
>   		 * disconnect (LSC) before accessing any PHY registers
>   		 */
> @@ -5302,6 +5304,9 @@ static void e1000_watchdog_task(struct work_struct *work)
>   			/* Checking if MAC is in DMoff state*/
>   			if (er32(FWSM) & E1000_ICH_FWSM_FW_VALID) {
>   				pcim_state = er32(STATUS);
> +				/* DMoff may have ended since the LSC */
> +				if (mac->dmoff_at_lsc)
> +					pcim_state |= E1000_STATUS_PCIM_STATE;
>   				while (pcim_state & E1000_STATUS_PCIM_STATE) {
>   					if (tries++ == dmoff_exit_timeout) {
>   						e_dbg("Error in exiting dmoff\n");
> Hi Craig, thank you for this patch.

One thought - if dmoff_at_lsc was set, the watchdog acts on it, but does 
not clear it. It relies on it being rechecked at the next LSC. This is 
OK, as long as that part of the watchdog can be reached only after LSC.

Currently, this looks to be the case, but would it be more prudent to 
clear dmoff_at_lsc inside the watchdog after acting on it? Or is there 
some corner case I am missing here?

--Dima
