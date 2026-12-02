Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235132;
	b=qILQE2hYLEKDocyUXCAV4FbzyWmaEePw9Be/Xqb0IJjx+HRhBBLyH2q57nSS4i7RqZOu
	 c/WBA0fWeo5hTHf6p+B7Yrtl1v0EmtLM1J65VkZ8QgHvB8rK7JBlGsJ5wl9CzNqYZmj8Z
	 Yl5OakcoW+VzsX993sftCuDxE1yyHpMbrrIB252FBPOpcIGjdZP6XBRPIwaCsgufZ7OwA
	 1ithBb8KRQNRiuIF5VPFH3fkHchwMa9AcxAVoS3fFXtLTKVA1MuVZLD85x36UA5WtNdiR
	 d5awy02w02uDuuf5H7MX2aFQkXNoMgaIl/1NrsR1nGDLjj+QFjdcQkr8Ooz82y/RDWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:From:Subject:To:
	 CC:References:Content-Language:In-Reply-To:Content-Type:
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
	bh=PZaP4mbkwOeDhbI371/DAcqH0rPchy+j+ZGk0LHK0LA=;
	b=Dd9174fwrOwbVeL2MtGLwakD2aOh6HKzwqTJMbZEzKq0vX2e6FIagQJWteEvW5ZMlZcZ
	 iqePqQgS/j6JVooS2eY914Asd5oILzjhyL1Fv+Zts9hNCzHXuvCI14m8+qBGfGZfg1pE/
	 it0bsW4QVNiGd2be9RnxS+KRHkxK0MFg7oDOK3lReeURZ/hg9RMrUPIBDFxlzJYZIt7XQ
	 w2jqPV/IDIPQlhBURdAU555zgDmH12iwgDLY3q9fj3TMF4ZZCLoRfKe04jcM5SwmU/ZmY
	 uhplFMi0tBBii8dKTZAMn06uo94N/JXXbu8DQR8xIfbWQyI8VdDfcJWNSwcT6cAQxMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="TM1/QxIj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360EF606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360EF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TM1/QxIj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796235133; x=1827771133;
  h=message-id:date:from:subject:to:cc:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=PZaP4mbkwOeDhbI371/DAcqH0rPchy+j+ZGk0LHK0LA=;
  b=TM1/QxIjY3LY1nEAmueIgwnmkRp0ZMhAaheVK3qkN+wZUH+akVyjqAnF
   JgqEyOf5QEOGL45CwfuwsDZEx8rQtzoI8FVYWUBniXQl68waOOgF9RT2x
   eMX6pHUx3LireuZOpYBGc1/82PBhj0UO+P7xwpA8yw4Y3e1+wvAQCHQGT
   pW1mA9bKD4J6vv66wbIOJ1eAK8QRCrWuxl0KG4ASez51PJT0QNtG+Raos
   Vn/bp3N01Kjpp2FGGXBl1L6axOd8MblTZS6Bj4NfB4V36IbsMepkBu1oW
   UaWUUbo4wYkjutA7sVSeLp5GnTX84FJD5BxW+wrDGWpNw3OHn20B7t6b2
   g==;
X-CSE-ConnectionGUID: 9+tZfWHHS5aYf0KeVKUmzA==
X-CSE-MsgGUID: nJxdnoDdSoyjpumR5CAskA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5082689"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5082689"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:12 -0800
X-CSE-ConnectionGUID: y0Wy+6dSS0OAayOlAjkhGQ==
X-CSE-MsgGUID: SdJGBi7CSiSCrtNrFGRdPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13971268"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 10:12:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:07 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 10:12:07 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.21) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 10:12:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SUd15/e6xyEhUI0mCUnduOhNniqEv96zmr/6LgPlQcjx7YXX6+JNnf15d9vHcztLlwvip0gldqjUKFLy50oxshrVCbIt643KstFf3ogU0jlcrRld9X699ApjJAaZarVi0Oh7ebfmpdXXp9syt6+fHfrpbMxc17RG4VW1ZbUU2SMcUfe2oVjpN5k1JulYViPrkKLeC2b+uwB/sS7u0474usrXFtQPl9Btx0D2ri8TOBtb2YKgbuz6BgmaIE5odT/IgRRZESoa1CdfMSDONQ/A7jEhEIBF+zOBxBSopEgyzMx9BFbOkMrTKhRZXfznHGZBxfifu3Qy79v1t3+B3tYLag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PZaP4mbkwOeDhbI371/DAcqH0rPchy+j+ZGk0LHK0LA=;
 b=LQ4IwbJ7M/5RJlqQ/ksRpqXkXUISFAEeoWhvpCh8caWrw6MRqP0xdAsHRtRFymiLr2m60y68Pp+fW93zkg7C3TyIsQK8IbJ37/qD/pHc3Trmuy25CagWtGlVUwdj8Cgti6iH6tzhvXrrL/vVp1zEikFk1rXCgIJUyXeTImPVnKzmN+8V6HTIeEqgST3/qf9PJqjvQLiXs5gMyYBNWYWVwja+44jSRkPeL124MkW6XinN9AQqMjnS5zJm0N1n5LPePuoUpvqyNfda+bau/xJq7IEKeRBofrAyTFGwyT9iiMdzLZxyrI2LmkUIo5qGSqzOXm/WNTfFulQBCYc9ns7SRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11) by SJ0PR11MB4894.namprd11.prod.outlook.com
 (2603:10b6:a03:2d4::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:12:03 +0000
Received: from SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2]) by SA3PR11MB819107.namprd11.prod.outlook.com
 ([fe80::e8cf:3b9e:d98:ee2%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 18:12:03 +0000
Message-ID: <9342b670-2e44-4e85-bb52-7551417120a5@intel.com>
Date: Wed, 2 Dec 2026 10:12:01 -0800
User-Agent: Mozilla Thunderbird
From: "Chang S. Bae" <chang.seok.bae@intel.com>
Subject: Re: [PATCH v2] x86/fpu: Put non-enabled dynamic features into init
 state on sigreturn
To: Daniel Wade <danjwade95@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>
CC: "H . Peter Anvin" <hpa@zytor.com>, Andrei Vagin <avagin@google.com>,
	<linux-kernel@vger.kernel.org>
References: <20261127090039.1557-1-danjwade95@gmail.com>
Content-Language: en-US
In-Reply-To: <20261127090039.1557-1-danjwade95@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PH7PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:510:339::18) To SA3PR11MB819107.namprd11.prod.outlook.com
 (2603:10b6:806:518::11)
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
X-MS-TrafficTypeDiagnostic: SA3PR11MB819107:EE_|SJ0PR11MB4894:EE_
X-MS-Office365-Filtering-Correlation-Id: aa2ada40-bbdf-4d0b-c4e3-08df509fc44b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4133799003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: pu0+Vi6lJn5fjbIZyO9XdsM8rrn+rbc0C7gJcoZem1n7B3O+ngTEX94TJ9UE6J1kBBh2tw340VJu89dhdQoDiZbuC4YdYjZ9TO0Go10p/Rlo8eL985EQ6YrBJajBT+HmXghV0cHHNYg/JQ2YQxMrH0Cd1J+7FutY1MTdSnszxspNMkixswaZI/U2u0cm62REsMt7YjECDxlhSSmd5M2WRSxZukwKVlryucfTUKJ5j/5PfBM4YKlKvSCnLpjs+j2HH6KXjP39ot+3jvs2BdDdf0C7QApZhrXznr9iWMFNrAkil/lA6/1fEtRhs7YpyxNe8fy8St1iBNZkOupY7mSjFKpgY8RgznMNiU5oAAb5u66qf6mkSEaG50V2ie0E6PFwXUtRz/GRHP0Tjrjb6nEDbAonXAnvxSQ+Mt3Q0feH/j2Tvbu4fW0llus7oMkqNBDk0SNfyBa1Ih9Xd7RJ696Ihqw/PiRFZIrjlJDTnAH9wypsKUg2qvYgd2IYEWZfn7NwbfGzktn5XCOwlu+uaqOUNsswuNZdLmNBwjbhzLaT9uk/9TO8goC9yr6RBtjLeDYODA1gP1IbmyzSTTues+Uyk0UyTJDFdLp5AdotjfZZOpB6VczIpJq6G+2i+y97tzdh
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR11MB819107.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4133799003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?KzR1cFl5dmVDMkl6eHdLSXlCSWVEWGNPTVNlUitvS2VBc3RHZFpERTNHd2VX?=
 =?utf-8?B?bGJnb2ExaWx1S0wyci92ZkJhclVUMm80cEZRYzRxMzc1VC9POWFaZjF4aUdX?=
 =?utf-8?B?bndneEhQU3o2dTdIVHVQcDcrNnlKaExYdDlqbzltbmE2L3pPdEt6bUFxWnc2?=
 =?utf-8?B?Y2dPd1JXa3podVJoRVVuUkd6ZnhBTGVpbTVYUjYzT1BHUlhmcnViak1rc2pK?=
 =?utf-8?B?a3Vwa1R1Rk1yTUJhZjFOSExLSDdCbFVQOG1qUnBYM3hFd3B1SHF3OVNXZVZn?=
 =?utf-8?B?WG1rQmNtd216YnpibS9QZVN1ZUdvZEhpNGp6a1lrMUtHbVFtbVRadlMvVVFn?=
 =?utf-8?B?MjVNZE43Z2pobFNxclVhYTd2bVlsNFk4aDhZQ3ZYdC92aTZuWlF6TFJ6emNZ?=
 =?utf-8?B?d0ZvUmN4UWl1c29GMzFwbXIyR0l6bkhGYmZCK1dwWWY2MXlBWUZ2UDZTajFU?=
 =?utf-8?B?a0JuWGRzL2RWdEYvSjkyMzlFdVB6NXFMdkc2NitTeXRheElBTUhGVFdPS3Bi?=
 =?utf-8?B?eEpsc2w2RmZDZmNWTXU3RDBOUjVJZjV5cldsdlJUMVJrUHVPUWgxb1BUWXI0?=
 =?utf-8?B?bXl4UUNFN2l6OU5udCt0YXR5c3NNSVVXRGtRY1Vhb3dPNkdhQkZuSklIa21Q?=
 =?utf-8?B?UlByQXZkKzVyR3EvZHZDelFxcnZndTVVQTJheFRQZEJXV00zUC9xcFc1RWY2?=
 =?utf-8?B?Y1BMRnNXdXdUL0owR0RzS2x5czVMR09WWHpzd1E5YUJtK25sR1RsdEEzMzlq?=
 =?utf-8?B?eGdrbDNneEtTVWtCcE5jL2MvK2FaSnhsU2NKdVJVRzROemEvUGV4ZWxLYW03?=
 =?utf-8?B?VU5tU2tNQ3VFNmJpV2FmWHBENDBOeG9LRnBsaVZsa2wyaGhjVUt2UUVlMzlr?=
 =?utf-8?B?YU5heG9JdmR6ekFBWFJlT1V1YVdLSjdUM3JtcjBTZVN1MnRwL3YxY3dnbEhp?=
 =?utf-8?B?QjRRRHRiNVhZTG1NMUpQR0pjYSttdkJmL1ZIWWNqU0pNODN1TnFhNHJwVWRO?=
 =?utf-8?B?TC90NXlKMXRvUCt4aDF2OTU1aGQ1WExDWWtqMEsxYy9PYVFKSG93VHVJTmpT?=
 =?utf-8?B?NDIvcEtpZG1jS0lHTXZSNXl6M08rVTEwQlBPL1pkZCtIWllyWjBETWtENTFt?=
 =?utf-8?B?bXp3YXZLVjRoaWZCMnZSVnV2Vmtad25ZMWh3bURCeFY5Q3o1ZTV1WUdkVHpI?=
 =?utf-8?B?NXdLeG9Jc1J4TWxpT3FZQlVGOE9mMmR2WDFsQUJSb0dEdEcxaVF6S2t6L1JR?=
 =?utf-8?B?QzhTOU5qK3dLUmNIT3VwaW9NV3lHSlh4eFpiTk02ZzBteFZxemRjdk9LZFRm?=
 =?utf-8?B?VHFvSjBSelVOV1Z1aDNMRVlkZVB4RGxld1lHalNZL2NkSHlyazgxakp4c0lU?=
 =?utf-8?B?ek0wb2o3d0VyeUFEMGx2elMxSWJFM2syRGpaaVZUTGEyZk1iNU9KTEVHTnpj?=
 =?utf-8?B?bWo3YlpwOExZTVJLT0lvMG9vUGFSRzFRMEwra3JVYkxPOVV2aEgvZ0lLRHpx?=
 =?utf-8?B?WXdDb3BkZlVYZmhqbjBWekF2R2k0Y2hRc01KQnNGRC9nSEdJQkVSREhCRERv?=
 =?utf-8?B?WSsyM0NuZUlWakt1SklTME1kVzZRMnQydHQ2cGtjNzlBMDBQMHd4bXBGT3Z4?=
 =?utf-8?B?MVV5cFQyZ3BUZ0VjbEE0M29NbXpZRUtGN3NaUGV6WmUzMlE2dGNIc2VZUHpT?=
 =?utf-8?B?VHFibzlVVGlldTlTSnp5OHlVdGM0Vk1kM2wvZXJ0V3NnOGRWeDJnaDc4UDlx?=
 =?utf-8?B?bittaGtPN0RWMWxxVmpkcjl6Z0hHdG02cW9EU0tGeE5Zd3QweTdiMnYzZmpM?=
 =?utf-8?B?Tzh3bVdjYkNlMDc4dy9hSTFQK1AyWTAyem9lWG1HSzFtNmJvL0E2SDI3dVdq?=
 =?utf-8?B?dUJia1ZOam1sZUlIV29VUUNINGlhc2d1OXp6bjRkU21qcVBQNWJkUGlkTkpj?=
 =?utf-8?B?c3BOWmRSL2U1clp3b1o1YkJMSWF6ak03OEVUNE9MY3FqWFpiMmdrK01LS21J?=
 =?utf-8?B?aVVkSHpzelBkRUdOK1BQTlpCQ2w0aFJxT0hQaHZzM3FoUDI4RmpoZHczMUlG?=
 =?utf-8?B?OUZTUTZWNCs3akJQTWp4dC94RDVSTitSNC82VWxuVEVyWDloQURFdFRNZFcz?=
 =?utf-8?B?c29abTdxVStNR0dWREI3T25uSVdYM2ZQNmYvejlLRmJncmVIdmxVVkZsR0FP?=
 =?utf-8?B?RGlJdFZrbm1PdVZJY2xadStaT2s5RTVWU1hNTTFYM3NHLzVqbmVyay9jR3J4?=
 =?utf-8?B?R0l0WHY1VTU4Ny9yQVk3ZnBJZGRFa1pQRVZpTi9aRWNLVzUyYzVnR2VsL0lO?=
 =?utf-8?B?Y0c4ZUY2QkxDL05UWVdEYWN1b2I0SlJzaWpPQkFGVDVRbFVWaWMyZz09?=
X-Exchange-RoutingPolicyChecked: idVqc4rwkY12pOZtrTn43dyGs20tNGB4GNbB5qkVCboHlUy2Ue2eZ0aoPZ5G9bLon85WYyKh4EsMdPMO2lhYpEU1OcsDVym9gkYxH17L6spKN3Kt940LRq2ojm9euPoJ7APWj7kUIEQIM0OwA7Xs1OdT3cY05BLYfdrxSD7gRLEF0iUH7BfszckdKFwjLwp6tK5UrdBBwOzXsjq2MWYGpfjXAPBq3M84vxqU7O4WHBNei1v0Q2nI08uE8Y4mMCWBXQoY01dss29r3dXNu5mP3ESiNqBSyNEXNJWe9f0ubSqhLyXhKVitPk2VBlMk6OV9jXWXBKdnZGzloPsP3Q8mYQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: aa2ada40-bbdf-4d0b-c4e3-08df509fc44b
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB819107.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:12:03.4141
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HJnLiGD2u73t70SC/7wzjrrMNs/MbYgztDX/zqOJ17bKM3NR2ULtaFAXPxu7Wlm7lS3sPZzz8mckHkmkZCAFtqR3fRZbQ8JhT7WivgE0KcE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4894
X-OriginatorOrg: intel.com

On 11/27/2026 1:00 AM, Daniel Wade wrote:
> A dynamic feature not enabled by a task is expected to be in init state
> while that task owns the FPU registers. The direct sigreturn path limits
> both restore and init masks to fpstate::user_xfeatures. If the task loses
> registers inside rt_sigreturn(), another task's tiles can remain there:
> 
>    A: rt_sigreturn() with AMX permitted, XTILE_DATA not enabled, faults or
>       is preempted; TIF_NEED_FPU_LOAD is set.
>    B: runs on the same CPU and leaves nonzero XTILE_DATA in the registers.
>    A: resumes with XFD set. XRSTOR leaves XTILE_DATA untouched, then
>       fpregs_mark_activate() marks the registers as A's.
>    A: first AMX instruction traps. fpstate_realloc() clears XFD without
>       reloading, so TILESTORED reads B's tile data.

Nit: Vagin's note [*] looks a bit more illustrative to me.

[*]: 
https://lore.kernel.org/CANaxB-zWf3BkCM8hsd0pXTULHi2ZmpRnLgpp2BFzT=_XwMdRrw@mail.gmail.com

> A supplies TILECFG in its signal frame, avoiding LDTILECFG, which would
> zero the tile data before TILESTORED.
> 
> If the task no longer owns the FPU registers, reset any state its signal
> frame did not restore, including XTILE_DATA. Otherwise keep the old mask.

Reviewed-by: Chang S. Bae <chang.seok.bae@intel.com>

Thanks,
Chang
