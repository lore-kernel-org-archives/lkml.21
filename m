Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796919032;
	b=SfKfzuLI/jtK/hkNRq7gkmICGtLb9nbjku0raMIiwqj66o/AmEvxP8tjhF80MP8/VmTr
	 Wbv5IAEN1MsIBFrGa655zbVPa246ZDlUomcubflxoSacksBzH6LItKUc/qkNYu5gCx/es
	 QLTz3SXBIhOurPAZjIiwpHEfxRmzeeny1H/WnIBeW4ygGeu6zXHKAhVm3vj18rQr0Qbnp
	 ud/vdTu0dYagBK9NE3BJPwHuOJYVKLdS+H6h/AkxSJArfrJ0kuOBGEnLwZhixYuF5S3Yf
	 LtPjWYhNiGA7fcSV6y4lVvbGPj657PGBDGbWAuNNqgjSRpgDrVcuZy8saAGUwxm1AiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919032;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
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
	bh=bwlaVCn6nRje6HluUylislmwKiW5pis1Ml3X4VtMOdM=;
	b=datA6Q5/8uO/0MbJKi7T6gvOT6exBZpy6oRHCKJc1RqWWpCRZxDwvVMDTwxoAIdgln1T
	 qe0Zyylqtvh/66Gtn2Bsp5FJnmlg7GuT21KlhiwLUmhKd3sd2E0noXZVlKmDFLOkzldTQ
	 iUk/Tn7BoVUmAdHd65nNrGPbLQ6l+/C+VWdjrtoxTpnZComeG7almALGNaC0TvxqsZ7a1
	 +qsxt2TWUD2M0+PxR1NSZqRGz76SC73jWHV73RYheSoht+OUGbL7d4BNDM8WbeItuRAOb
	 8iKBgNqKARxnIkb1BWxN/uY4ofRuTAu8Ng5fc0xzbcttgJdeH2scilk5gbUhKMkfdbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yz1CmfeB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4CF606A31A;
	Thu, 10 Dec 2026 16:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Yz1CmfeB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796919031; x=1828455031;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=bwlaVCn6nRje6HluUylislmwKiW5pis1Ml3X4VtMOdM=;
  b=Yz1CmfeBueTL0NwOh5hqFWPmanWDkDnaCibDw956Lnnx4STgaepIB6OG
   emUg85DH+Bq5qxxZlghLAht/9kr8+dvFTg+QTdL6dvt5+1ovew6tTYJN9
   6n9ycPINEuy+xG6VUOyfyaOw2H/oCs3HkpMJv9ox7PZtKnJMx7qu5Hqyy
   Hzsg1W1k5EYqbe4fyGleAyy7ikezMbxdJr1ygsQrlTxh7PoaIGbJg5s85
   P2yGEFNUwylvNBKOqdLztRnZvJv8ZNOVXEOI9QqCTE57prKFKnMTvNfaV
   UujrDC+6HRUTVwtmpi0Q6egNzfPqovXteHhN4EX/WTNF4B7LZ+6lgvUJ1
   g==;
X-CSE-ConnectionGUID: hWI1AMBiTJO65qJfgG7F9w==
X-CSE-MsgGUID: qTujNfriTPq2m4nF8Qf2KA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5827621"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5827621"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:10:30 -0800
X-CSE-ConnectionGUID: j3zJBHGwRr6d/TBJMZ3p9Q==
X-CSE-MsgGUID: XXI8t5SURFSPxtF0DoyNow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15745705"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 08:10:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:10:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 08:10:30 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.6) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 08:10:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aLioiuYI+de2uoS6BdsyaH18CvdbldD0EpXj9M5nUnchWxX4JZ85vroslHKTC2Wli6rGT9T0yP8jfY3Qrw6fpu0ypH7SEEnJN1cHHlK4BBdJUXchF5EXFhr6h3II2DAhTgzR3digIjgpUf4KsTFpTWWcezgAM+R9phA8UHipRA4LfPazDE2OI86Z+JnTevtAtLMSoCywrXL/4kCVucX+NuMVE7xWtLV8VQENbBLNbMT3oUeovwzeVmKcSYxX7mrp1dsOGJW9l80dl4zz2UGjB6bW3btnCan2prpqcjOBVTfJeZK7FwSOUGyekTWuBFGe0pD5i8WDdbsnG2X3OXzQfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bwlaVCn6nRje6HluUylislmwKiW5pis1Ml3X4VtMOdM=;
 b=mLBbJ7KANibHBX6s2LeiZx1TEQJcq1YSyCbl/FgejeQ8A7A8qbth+nM6kcAss95juNYUcl1+lIC5n6KqCKZhTg1bVExrzOXerdjZnMkhHUl19Vm2B7oaPTZcAD23mfeHL23JIYRApv2t3TGcdbAKhkBOn9xly4IlXqSsNSevxe2NkF9/RY/6+iYhli27jIZfvCGWZZQPD48yC3yjtqcBB3Cz5F8kE0Nc78U0IO6z4oZ4CSoGZbCTOLazFk5cwawSh+Rr4Ubk1ENVHeFQJV2u5vPOaVxxg6IACPI+2/IxqNOWzCptx/3i6bZ+u7x7vbonaqIfEB/DMRyRxwF3GHs7nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by CH2PR11MB8867.namprd11.prod.outlook.com (2603:10b6:610:285::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:10:26 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:10:25 +0000
Message-ID: <560debdb-10e5-4d4a-b657-978d8708353a@intel.com>
Date: Thu, 10 Dec 2026 08:10:23 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 8/8] fs/resctrl: Recreate the dirty RMIDs when the CDP
 state changes
To: Jinjie Ruan <ruanjinjie@huawei.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<babu.moger@amd.com>, <fustini@kernel.org>, <corbet@lwn.net>,
	<skhan@linuxfoundation.org>, <rdunlap@infradead.org>, <bp@alien8.de>,
	<tan.shaopeng@fujitsu.com>, <gshan@redhat.com>, <jic23@kernel.org>,
	<fenghuay@nvidia.com>, <will@kernel.org>, <zengheng4@huawei.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
References: <20261208120853.4042454-1-ruanjinjie@huawei.com>
 <20261208120853.4042454-9-ruanjinjie@huawei.com>
 <2561b791-4f54-4b99-8bf4-c9252fe78b01@intel.com>
 <f1f777aa-7bc5-4824-8a78-495c469f0bdc@huawei.com>
From: Reinette Chatre <reinette.chatre@intel.com>
Content-Language: en-US
In-Reply-To: <f1f777aa-7bc5-4824-8a78-495c469f0bdc@huawei.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MW4PR04CA0050.namprd04.prod.outlook.com
 (2603:10b6:303:6a::25) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|CH2PR11MB8867:EE_
X-MS-Office365-Filtering-Correlation-Id: a0350721-fb64-446e-1d47-08df56d819d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|7416014|921020|261026140227099003|10067099003|261022105027099003|261021135927099003|261009223027099003|261028144727099003|261026121527099003|18002099003|22082099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: iE2A06UfmOf2yr9LQIZ9Dg48Kan7r6nxzN+hJI540k9B0KpguyB4KEfBUxIj8QWGGYMIOeXhHxxKnPGOKjP7THZTQ8sBUOGE43S6YF+7brE6gR/nn7ajKWH1FcY1yc8O9ZMlD/Sq8xvC+xJrk04str/1lMF4ph0moKgD0+6NMs92Y2f+AX1+YgfRmzOVY2c7DiDnu8Y+G1U3QYwiWafi2xSPcOtkyXS2298ZpyQihvm0TmydW8g2JSgkW8CXHs+VlyzfvPwmnX9zBUmHoE+Id2y9xoP9xYE+JtwttzodYSs5qELX6TsIP1sj1ukzZzFl8bAsIBZbbYMIFXZTFH9DH93ZstG+M8jWvQcBuohe26S1wT2aIrEfwv3AceYv88GTAAmi7H/bKlHDQhHczzGGOadp3ISiUIg3IHwUH4qe4bcEFTd/HEPO0PT0uSmIJzj1Fz08//i/wZ1thqTwp1U4kxXDt3aixGy/d4jqO6jksQWR/41ppFX7Q6i7v0Xy63NpHfF6JwLslI12JxKt7nJFNmimFPIVR8cgwrXxCbhRKGV64EO2HlXJLKd+P5AJnhvbGwkoglEQENC59k5mCeVkQbKQvStaSgopYwX4lxe196EuVqP/bxZ45tgaiYTZMQn1cnnFi5Ue//9Mf6HGZsbfSV/PIX8JDkN1JrYeRugxWJz9jN7SOzVtjEmL4+eK3FlCbqM/O3VLEWZZyE9XdgZMoQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(7416014)(921020)(261026140227099003)(10067099003)(261022105027099003)(261021135927099003)(261009223027099003)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RkY1bmFIYlkxZCtVVFhEaTAvRzFybjBHNlFGaDFad1E2NFU5ZDcxcWhObFdS?=
 =?utf-8?B?SXcwNEF4VVZ6LzI5Ym5aS1Zod2pNaitXVk4zY1pjWSs2RGtyWHpwOG1qQW9I?=
 =?utf-8?B?eUlqdDFzd0NhQm5tOEZPQnVpR2VZTVNUK21uVzRDZzVoZ2NwQWV0NXJyTEkz?=
 =?utf-8?B?Znd2RE0vcGZPVEpJeE9XMXVGV0ZHMEVTQ1dHVVE1MVZVQmNwMi9RQkdrS3h3?=
 =?utf-8?B?NHJkNXpVNXJSNCsxblRPOXRpV1pOVXZYR1N4UkNDOUp4WEdDckRqL2xyZXc1?=
 =?utf-8?B?Rm5pcFJsTjlISG9UdUI4WS9YcEtmTnArRGxMcEhjNWZXSFBFYkxWMjZTOWdL?=
 =?utf-8?B?QXY1YTNKRzB0M0RIRFhTY2xjaEEzYTRqSjFvdS8yMlptajB2azExcmpFcWpx?=
 =?utf-8?B?UndYVUpCYzdJVFBZUkMwWGtSRFA5MnRja0FieFFja0grYmpXb0RrV3BnSHEx?=
 =?utf-8?B?Vk14VjJUQitybXFhT3dOaDF0Qjd3TERUSmRNQWlZN2xnU0FhYUhpazlzMXJR?=
 =?utf-8?B?aEw4bTE1TFFsZVc1dWJjamszdXZTVk5xb1hueGlyazdxd3hvZ3RtK3poeUhp?=
 =?utf-8?B?RjZ5ZVlhZUxNTytMQWhpUVpQRWJJMEZrdythYUpvZVlpcUlLSy9hdHVsc0F3?=
 =?utf-8?B?amVVVTg5dUlkRUpLb3NKUDFGYmVVTWVyS2dHTk5MVXMxOEFLWDNXeE9EcDlZ?=
 =?utf-8?B?M3Z5dzcvVUdFeHA2dlpNbHd1NDlUejVUSW13OGw5a29QWTlZYVRYQmIvTGdR?=
 =?utf-8?B?dDZxTDMxbUtiSCthVVJpNkFHN2lMamdmUXRjalhCcVZiak5PV0Y2Rm0wam9Z?=
 =?utf-8?B?aUVHdGNBeXQrYldsNzkxSDBiU2RyWXRLZ3RtOHdSNmJvTHJKcVl0L0YrR0lx?=
 =?utf-8?B?eU04VXR4dFJ3dEF3SzF1RDJ6VnJrMVIvQ2hFL1R3TEt1eE5neFFScjZuMSs5?=
 =?utf-8?B?VnQwNnhONStuM2owdkptNWlJUUJGcXpXajYyVmNnV0Y0QmY2SXRzMUdKUU5S?=
 =?utf-8?B?VkNPT3hwbTc0em94Qm5sanNJNEFSWFF5SEN6azRuMG8zSDRlNjdCOUMvUWtk?=
 =?utf-8?B?RjRtd1o1d0VGUWZZalZIZVlkN05nY2t1a1hpMzhiMEp5L3NzMGN6Umt5K0d6?=
 =?utf-8?B?QXdTTDdPdm1BYzRrUzE0VWY2am9mSy83b2psS3BxOTh0dnRBS2xqSm9xR1Rr?=
 =?utf-8?B?VXZpQUltSndNdkJXVlFSQml2OXUwVkZJbTZIaitpVDY4alBOMUhVWGVja25E?=
 =?utf-8?B?eEZiR1dMWkRtaWt6eVJsQWJkQ3NKMzluUlAwMDlKdjJPZS9rcFQ0WGhSVTBN?=
 =?utf-8?B?UG5yOEU4VlVvV2t2a2JvTXZ0aG82NWVTd1FTNVI3VnF6QzQ2Um81RExZVUFI?=
 =?utf-8?B?Y1JTck42cW9mMUJMSHR3YVkxelBXWFlwYjlDTi9lUlZkaURVeXhGTFh2WERt?=
 =?utf-8?B?d3NVZzRJamZsc0N3QXUrSHllYU8yYi9aK0l6UHZhbXM1TWlOOVVlT0hCcEdj?=
 =?utf-8?B?MzJYZjQ3TXhhQXZ4aVRuVThsOXptRmp5aE9IS2x2eUxkSXVIOWI5S0REWW85?=
 =?utf-8?B?MUZPeFhNNHNITzZadTAxNjBnMHhuWGFKM2tsS0M4Q1NleWY5VnZvRFhJL0xm?=
 =?utf-8?B?MXJnWmI3TjU4UmM0ajdDYkxXc2xRUFNlTDg3R3hoS2FoSTFtMEtpSFBSWmJq?=
 =?utf-8?B?UFlKZFVFUGx3Tm80YVdsUmg2K3J1MUdKT2k0STlEdnhnOFZDdFVTVnEyRHpN?=
 =?utf-8?B?enJPVHlVdHNVaXk4MDdaM3YzcGtKSFV3UXhPQ1VBTW9DZ2RFOTBDNHhody9S?=
 =?utf-8?B?UmVCeDBTMC91emdERjc0dU0weGl5b1VSUnlldndlaUl6VGJSVE9uWWk3RGpY?=
 =?utf-8?B?aitrRXY5aHVyNkRTR3lqMkU2TWJnMksvcU9qeEw3ZzVlWmVnSlVvckFsNytY?=
 =?utf-8?B?UXNHdHNCTTJkU0JFb2YvQm44VXNEemtsODZqc3MxbmljUnk4bHM5LytLa2Fr?=
 =?utf-8?B?NjRQR3duNkFDeWVzUVJyT0xISlo3V2RZQTdZWWk0RHhEMFVwWkl3VHRHTWt1?=
 =?utf-8?B?NXdZdHRRcjBVQkxiVkVkT2hmZW9tZjRlTWdKSzhuUkhLTnFRQVFkQUQ2RDRE?=
 =?utf-8?B?aGZsbENOZ242dUZmVGZyQXVHNU1iYXpFMjUyaVNabkdjb2ZDbFl3emxMU25E?=
 =?utf-8?B?Mzl2c2tBVDBKQisrc3BDMzAyK1ZrNDZmbjRoQXlXMHpKQWo2RlV0RE5aeWZX?=
 =?utf-8?B?NnVJNCs1eTRGUm1BWTJ4M3I3NkNtekpRNkJ2bE93UFZFUmhsSjlUckY0Nysy?=
 =?utf-8?B?NGdoNHNGT2swZlZBTWlOc3F4QjVlenZqQ3RDZkViMFl4Mm0wdC9IcFZXbkhl?=
 =?utf-8?Q?JPXkxCHIlvEvzYWY=3D?=
X-Exchange-RoutingPolicyChecked: AwOPntjbtR00VWoFs1KshLA/cW0PbeyazOHtZC3gjX/pZdvmml9iVf33AQsOw/vd/Si0+0yXeM47zgyMUwc+FAig8AWGgAKuu0Pe4Jfgd1cJfXuJLV8pziMkV2OpVb3flDXTrxSumOa5roAw0jIXgHs1BqvIgArEmxes9XV1z2gqIkOEKNuVsMSunjhcdmV/3Qb4NUUDUg6dQ8xGty23YJjH4x2d+DrR9HFNvIm+amLbBnTS/KFEFjZe1CFUlCfT/VxBBiaov+oe93kocjNlzrA1mdpFqjKarpCMJjYKyMsBkBlkJf/EZVmSRjKTrdoQyoljTde+Tmj4eHUpjzth9A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a0350721-fb64-446e-1d47-08df56d819d1
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:10:25.9092
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: msObYO3gSRiFcsGEms2Od7uDiVFXSKYLJvzT3eV/PR3BUMbuLhnemax+atEYurLlwIgk75g12hWPF3QPcvXdX+99QY646L7k88unNg8xA0Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR11MB8867
X-OriginatorOrg: intel.com

Hi Jinjie,

On 12/9/26 7:47 PM, Jinjie Ruan wrote:
> 在 2026/12/9 9:19, Reinette Chatre 写道:

>>
>> - setup_rmid_lru_list() rebuilds when the flag is set (on the first
>>   mount as well as on later ones). It records the CDP state the
>>   architecture reports in limbo_cdp_enabled, and clears the flag.
> 
> After setup_rmid_lru_list(), mount can also fail, so we could rebuild in
> cqm_resume_limbo_handler() before cqm_setup_limbo_handler()? And the
> setup_rmid_lru_list() order patch is not needed.

Now that resctrl needs to support systems where the RMID depends on CLOSID
the correct thing to do is to work on RMIDs with CLOSIDs set up. 

While technically possible to rebuild the list from either location the
names of the function should reflect what the function does. Containing
manipulation of RMID management within aptly named setup_rmid_lru_list()
is much easier to follow that splitting this management between it and
a function with an unrelated name. Hiding some RMID management in a function
that claims to do single job of resuming the handler ("cqm_resume_limbo_handler()")
sounds confusing to follow.

On logistics: You asked me a question but left me _no_ time to respond since the
next version of the series arrived with same timestamp as the question :(
Sending new versions before completing discussion results in unnecessary churn.
I do not plan to look at v9. Let's finish this discussion before you send the
next version. 

Reinette

