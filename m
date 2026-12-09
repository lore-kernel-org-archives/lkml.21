Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835228;
	b=VIuu3LIRPawHfDnqa2189T8A/KMFbRy9CXB96gI45RbBWch/IvSIKbBgGEwjqleNe2S7
	 gaXx7JYegVar/ev9BgTGVfR02tUT5off5idIfjiNadrFOcL0V75qCj6rZe3Zxtfg9fbsA
	 RcrWn1klvXDMxkRc04jWzMK5ZXMfWMX7Eye+vnKCXjUip8vlO8shGPfx9sHsVcAX1R0eX
	 lL6yEyGR3JwcMZDl7GQFVsdG23kocRsdcWSmxgSN14dZzCwZadQQPumaCC+tD0V4lYC9Y
	 iN7FyLLu2HqRTAmZJTYbRB3MmGXKifsRUiylAN8HxnTKIJa/lrZq3FArcu5g9Ts0VPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835228;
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
	bh=v9tE7+RNj7OZ/T7nO5Q/p22uQ4QykCDN2KtTBzPiOvg=;
	b=ryoK9hlZbSblL/Bkih2fODc2dsTIUcPXlnOpDVn3oRaZQqVuWpw2sgwytlh72HkXdclv
	 3GB35zNJj4+33EuJz23A43dBsmuDgbBFLNq1HgkZHhrdidbbFzh1jI9lZn2X+dWP47iK5
	 MCz44358kWkBwYpVRvC9OYTGBZ1GZDftiLaTp+CHD1FGaz+e/v2fqgB440etz547Oii9d
	 n2o84EG+E/5qnuiD8RQydAgjUTU4rGELWT1gofz4Ip2GgXaWxUfLuQHyy00QVOtkCQfcC
	 NU061HfFZbufs/bRCV37wyQJfDpAYhnYkBMSWUua+SIgJigSuIVle4d0LF4NTD/mUTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NPWCz3WZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D85606A690
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D85606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NPWCz3WZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796835228; x=1828371228;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=v9tE7+RNj7OZ/T7nO5Q/p22uQ4QykCDN2KtTBzPiOvg=;
  b=NPWCz3WZ7BrPorrgLR7ITOIhZr/rd/EdLOMsSHppr2bcGaFT5JX1uHM/
   ClEebeTswHuLBqgId2x1bpq12HTztEegKC2EpQ5rudCobih2Pnr2UYHpu
   ek8Fy/q1FQL4QTbNeZfDMH0VCfeteHs9/La2zgSrXSoTxowkDUGNHNBDT
   iUVgGYqGEGD9vmG7ZOHkKeARJhxLUJdVUfl/Z1DbgAhZizSD7BAjiUdld
   v19mwcp8r8275hCdJJ5XTwmRthzli7OsJ+aPwz3uEXDraM+KNI5F7O4h3
   JA3NkEn5tJFGWajV0A0pRUIZPsTAzRloDxnjkBwP+eFPZtS6vEbY45Oge
   g==;
X-CSE-ConnectionGUID: v21GNUM0T4eCtRD4GsMhTQ==
X-CSE-MsgGUID: Z0DprnHQQLm+/DggglOscA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5705587"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5705587"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:53:47 -0800
X-CSE-ConnectionGUID: P5MpRKRaTPyXKMzHJpEZ2g==
X-CSE-MsgGUID: v7k3p+jSTBylAfnd79vRXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16949994"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:53:46 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:53:45 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 08:53:45 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.30) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 08:53:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WxFVZ3yIY+BbTAJWUmGzLSW980pe1pBahJA/PHS1Fr9ssDGz60mM/zCVynCbAmz9rujsNjLpKS/VvGHhp7EZW7edtfLDQNTPGJRPxFF1sstSLelAmT3ox0zlqom0clTyP+ACpt2df4gJzb3fJSRkZAhy/SCdAq+GCngzZvoOcvo0RKHSoJubExdgKtYfy1Le4zFT492l6DSmiTLwkMR1p8wUM3w8Trauo04SFZlWHlHhonX6kFabLwGqHdtcolT+tKXnjAsQGNoCCeAGZ1SfDzfR8clR0CSTyDw+rcb5pjlbEzSVDxQiA0jDhvZ3jci9wNCWXOq/k0QjLuGdkRHufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v9tE7+RNj7OZ/T7nO5Q/p22uQ4QykCDN2KtTBzPiOvg=;
 b=wih30XdCvv2B85RHElILhmrWMkQwmINL4A//pseG3Uhlv26OQZ1TpWixpsDJGC5iYcEKOK2Xh6gcw1vjuTmVPtF7Biw/S9zEe71rMaXOTRDl/w67wEx/WEGbdI+RsZapd+SSO17LgO1VQRhDwH/5yTp2w2tTZC+u0SeqgHlwcLcA3Alk2dyckyD3xR8GD04dZ0g7RyWj1ZLXVYvsXlTR84nKN7P60MqFUZSHf9h98g82hTOO644IgyBoJ1LGpAKGynCi/7u9ZY0Wqw7DpiozJLuhdTA+1OuIfTIO2PSA0ZIlZnJj4Nd59aOzEwaqGv5uUI3lOakQ4AJhC68oT3B7mg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by DS3PR11MB9819.namprd11.prod.outlook.com (2603:10b6:8:364::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 16:53:37 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:53:37 +0000
Message-ID: <3d069fd0-d55d-45ef-b7a5-d57523b97960@intel.com>
Date: Wed, 9 Dec 2026 08:53:35 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 11/12] x86/resctrl: Add the ERDT CMT scale
To: Chen Yu <yu.c.chen@intel.com>
CC: Chen Yu <chen.yu@linux.dev>, <tony.luck@intel.com>, <tglx@kernel.org>,
	<bp@alien8.de>, <mingo@redhat.com>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <fenghuay@nvidia.com>, <babu.moger@amd.com>,
	<hongyu.ning@intel.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <051539a40e662d6cf0a9f0fd35204f23571137da.1793864720.git.yu.c.chen@intel.com>
 <b880dfaf-90d8-4a68-abef-5c96e8da9115@intel.com>
 <awwSwTJbyedefLow@three-body>
 <691041de-3936-46cd-ab1b-7754e8a80328@intel.com>
 <axjl1H4oHcaL3GkR@chenyu-dev>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <axjl1H4oHcaL3GkR@chenyu-dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR06CA0025.namprd06.prod.outlook.com
 (2603:10b6:303:2a::30) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|DS3PR11MB9819:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b4ed98a-f6ce-4ee1-efa5-08df5614f833
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|4143699003|11063799006|22082099003|261021121427099003|261102123227099003|10067099003|18002099003;
X-Microsoft-Antispam-Message-Info: u9JXIkw6UcO3Y8FXhO0xGXD/3khXg6w4Ijy8UnRtb6ehJio+OsTmyE94jq7BJUSyU4BoysR/F2+ge57sCWEvhj1mtBbecXeyiEL9mJWnWQtZ6Ef46dA9rf5T5S+rSKtlf1KChvA3gVhiJmZhxWhrQlhtqIYIpXMOY9brlriZ1mRF6XgtuGeizb2txW0L6F2BGle2l4xu725kJoc/ti3gY5nohSk92cUHbgukpO1Ihf/FEyFAZgGW2iauDgSpLcJFxZzg80oHrghPjAVpzanG5D6e5e5CFw7EJrjZNc2Oxdtl26rEMhFLq9s4dDD1wscp8u8Kc2OAV+Z82wisxpi5pg2SM9ugzGQfGhXrfflHHpYMrxzM6ANmk0Xdla/Y9/2v2XWEyxa46r6GoU3nnDsvZzfmo5P05LgvD0UuIBSD2B9QUevbrNEq+c9Mowg1bqsxpvUrFzn0weToXLt7bhZu+XMChvuTiLeJLBRMLzYfL0TMi1khEBJDpzbE9ni41nwqjJfrYZGMAQ7RbO9rr8h0Y6mwb0v0wMWofv7MggBI+uhor35JgUDOaGAkkftMEIZa4HOAQXbOL4BIVfCHah9o7XktMq02KE26hUx8M1/gjfAS2q62kBRgrKzqlEsqlN14mRHXWdus1do0xsxsL4ESsiobAz4+56eol2dhIMsnVbQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(4143699003)(11063799006)(22082099003)(261021121427099003)(261102123227099003)(10067099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TW5iS1pubWlvUG9zUnZtbXh1Q05LbHFkc0tCMStoMy9KNUpIT0RNMDNpaS95?=
 =?utf-8?B?Mng1NkJ0c0VFUnpUZDV4NEQ1WkdIYWo3R3Z0NFlqczZKV3lGeW5QMVpCTWlz?=
 =?utf-8?B?dFpwcS9SUDJLazJrOUd4aHpTai81LzNvd3ZrVlZ2MVBZcDhkaXNKM1plU2pB?=
 =?utf-8?B?NEVIZXpjaGhMbk9hUnA5RDRsR0hmR1JjYWVES3RxRDZTUDBBRGwwaTk2a2ZF?=
 =?utf-8?B?QVVSMno4WjUvQ3R3OFFjb3MrQ0VsdWdJMGUzelpVMkgxRHB4Q05rRk03VG9O?=
 =?utf-8?B?UUtMZzZmeXAwekZWVWpDeVVOc2Q0UjRSc2VUS2V1RVl3ZTl5TS9QSTdnZVNQ?=
 =?utf-8?B?bHhEcFA3YVQ5c2ZacGVCb0ZjQjlGWUdyR0VoNXI3MXNZN2ZsK3pCRnpNS1N3?=
 =?utf-8?B?VTVRNjBlUjVLd3FmMVRSek9TdzF1MG5vVWgrbWRhUzl1Z2RIRnBVZWtpR0x4?=
 =?utf-8?B?RHdsb2ZpdFZuZjY0cFRkRFYvQ3cvMXh1UE5pcG4yTUppMC9YWDZISEd3VTBN?=
 =?utf-8?B?VWx5ZXBMZVVFdVlTQ1hwejNvT0dHb082Q1cvYVpkYnZ6MkhLWVRpd3FYOTRR?=
 =?utf-8?B?U2h2VmlrNm5KUm5oQ1F5VmJTY2F3eVljRkVJWVV3YWdScG1PS0p5Ymt5T2Y2?=
 =?utf-8?B?RWtjOCtxeGJCSjdtc2dvMUxDZTkrbUg3b29JYzFwNkN6bXZXaHM4YnUzOUJn?=
 =?utf-8?B?VHBPL1ZFaXIvRDl5WVpyUExEM0tTbFlNOXZ1Wm9PUHFhaXBCbXJLdEVPb3FI?=
 =?utf-8?B?MEYwMm1pWnRHSCtwd1Q2bWNkcCszWEozZCtKMkxaeGxXUlpPRlorUlpUN0tj?=
 =?utf-8?B?TzVtb3M5aVM3MDQrZ0FRcDZVREFabzU0VmM0NFJjbzg4MjdPcjZlOGVaWFhG?=
 =?utf-8?B?YWFkVk9WYkdIbElkK3dzdE1LdXhVV3hLemJIUFRxMC9ZVXoxemhVMDFIcG00?=
 =?utf-8?B?Y0UxSzBYUjR2RXRaSjZRVkVnSGZieVdIY0hZcHVWQ1cySTFWeTY0aVJKZlFG?=
 =?utf-8?B?NVFTc240YVZ5eWw0aVJRWGNsZXhEdnZWQnl5SHFibzhlWEYwZ3hSeVFzSHkr?=
 =?utf-8?B?Snppc1pvd21QSXQ1VTFud3dQWTlhRCs4cDNoNW1oY3E0aHBaVGdBL05qdkl2?=
 =?utf-8?B?cDQ1QnlCZU90WFFLR1hESEZnNzlGUGg2UDNUbnhmVUlQNVpJM3J2Vk0vT1JR?=
 =?utf-8?B?M3B2cWRrZS9BRnJkRHlCb1NnY216dmxEWUdmTXZsZUtHbWpTblU0c1YyQWZK?=
 =?utf-8?B?MFg3Q21KUEgxTWNTVXA2cnQ2bDRoMVM2clNoZnlJUUhnYy9OdXZibDlqRHBW?=
 =?utf-8?B?WHp3Z2ErRzM3Y05CUWRmeFVaVHJhZE9IcXZRRVYwSEtLMDVwWVNjMmxpVlI5?=
 =?utf-8?B?cFZUbFJ0YnVYZ3NaZXFSNUhFKzNyeHV6b2MxRnNteHl3OENFby9sWm15VjJw?=
 =?utf-8?B?TXprSFlISW5HVTNWZnMwdDJDM2E0VTA5ZnRXeDBMSmsvTys4UWR6b1o0UFFi?=
 =?utf-8?B?RHdSN3JTNmtITStoWEpkLzV0bEJVd1o0anI4ZFQxRkZOY25peENFbUg0K3Bi?=
 =?utf-8?B?MTdLRmR3UjdWUjE1ZGN6NHZNTDk1dWF4WTdtTVpBTktrbmxvUVBkTmRhUVlM?=
 =?utf-8?B?Qkd6VnlhRkVpVC9IVm1aakRNWlJTbm9IZHQrWldaRzFkUzliMmJubWx1Vml5?=
 =?utf-8?B?N2EvbmxxeFl6bDA1MTYvR0NYUnZUc0ttZUI3VHBpZzVHYjRFTjBWaWlVejJV?=
 =?utf-8?B?NTVKUnpLME54dE01UFUxdm9yQ0ViQjV5TEkyL1lKM0Q5SDlOOGRXYlRDQ2s1?=
 =?utf-8?B?TXp6ZUVxRDRhQmRxUHBDbmx5Z1F6Zk5IOVFaN1Q4djNvd2U2WHh4MlNNUkZq?=
 =?utf-8?B?L1N3TlZCSE9lV1ZJVWVBMHVnOUFrRlFya0dPUnFhZDRXeC9VTW1ORTA0Nmcv?=
 =?utf-8?B?VmVNZ21iQmFSVStCUGNVbm5jb2pUNlVxMWpvWldYeUlEMWg4SDJabTkwNGd4?=
 =?utf-8?B?MFN4ejBiVGxJbXFkT1Q1OUZXMjR0S05xOTYwaXByd2FodVlTSFVnaUUvZC80?=
 =?utf-8?B?OXJRSWp0TGl3NWpRRmd1cmlDVGltdEU5a0NJYjB5SENrUFBWcW1KRUVWdXo0?=
 =?utf-8?B?WkRoandsQysraGV0cG9RaHJqTlluSW9makgzRnV0NDRPRlRtU1JjdmI1bjdq?=
 =?utf-8?B?T0ZKdy85cTRLaVZ2VjZTeC93S2FJaG5VdVA4ZG9yZEo2MEx3ZVh4SWZYZ2hB?=
 =?utf-8?B?RFRIYkVpa0owV05MY0dHNGNSeUprK3lhRllhUHFmVzRsK3VCS20reFN6NG9u?=
 =?utf-8?B?TWVpRlZiOVhZM2R1V0I1ZTRTUE1FTGI4OVljTmg4eHlvV3hZTEV5U3R6bEIr?=
 =?utf-8?Q?DkJf/F7fy2PB0GOQ=3D?=
X-Exchange-RoutingPolicyChecked: bsQi7vNTNvSXhwGVwIjJEgJ/rIxQ6EkiOYcAJYIaUlt+C4WdXYKX4zty0a5MwEL6xdFJSExFvOannTZp/qXetJmj+KRoHTURAwMotdGqy9ZSt0+NoR1qgN1BwkVCgYrycU34EaEJku9WOo9lCPgcM3YyanxB1pzFqpJ5GIKWsO0A8jXhxpSyS9R4SkQFM/oAO61Ke2hu2OmCkj5kLSQtywJ4l3aTl1uArK6CsCDb+A1SM2k9kguk2advMMsi/ic0Pnf3HW1ngWHU3/19pqiuNIN6k7N3FJe6ZHPgKV9wJN9nktfXxk4xfbO7Aosy23zM0Eg4hnAN3agfgWnvPVzeFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4ed98a-f6ce-4ee1-efa5-08df5614f833
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:53:37.5463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JWNHGcw5j3IQJ0it3xEE/esbIFxBTaWCcmUINaz+O3GDEht8AQmxvdN6//0GvUd+FPK+L8yNE2S5LNz32c78HUorfUrI9rF4QjrrdzDH/ac=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB9819
X-OriginatorOrg: intel.com

Hi Chenyu,

On 12/8/26 9:23 PM, Chen Yu wrote:
> I got feedback from the team:
> Q: Is the CMRC CMT Counter Upscaling Factor architecturally guaranteed to be
> identical in every  CPU L3 RMDD?
> A: Yes, it is guaranteed that upscaling factor will be identical in every CMRC.
> 
> So I'll add the consistent check for each up_scale in the CMRC, rather than
> taking the max one.
Thank you very much for checking on this. This simplifies the implementation. 

Reinette


