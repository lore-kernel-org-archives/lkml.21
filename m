Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352610;
	b=FQuNf8AFK9KWA4ONqVRXRScUJqiprjSab+XFMoG+isSMJI1JEN9+x6UyrK2y4zIcdx1p
	 1+Qhu5TinaTkQJVKj4smn7SGJ1CXL4cXyazIJUJQGhlVxpieJubaA56Zf/X8tkE+kmIpy
	 Ouxr2BBDjn4BBgem2ApAyADj6164qYqiUfwuSWYeaZBPmSY6DrGbvNomgc0uogR4Qc6oK
	 qW7eKMePVvi5dc2jYdUNGIkF4ixTnBl2yVIWyZnsllqoB9w2iKgNhAVLkLnzNvdeeQOgR
	 8NyA3Y7+WO6aMYJbRokgWj0Fll6iPHRpJxlixDR7Yd5mSDhkOsUu2OzNR8t22zs1FCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352610;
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
	bh=kDcAQWvxYyDPrmUnh48VbUk9xPWeYxnomNRflxCT+lY=;
	b=mUU8VTEFV4UvUPhTYwDlnGal1aqxGCQvTksms1np2jLkK1eqcnLrPGK871U0Fyyixymk
	 mEpPNVDqrmwdynsrwMfOWDsjRd1mFlaUzKrTgfDn2sjnLKiQdzANjbjop0IKsAK0d2WAQ
	 ZHcLBn5b0bFDX5ETiqNLyLE0XqB7ffrcVBsDLPkR5Q2+xEGcbeCnpD7kMZSyhw7wfl66j
	 F8mjgmloRlBWUX1RCUz5pIMjG4RbK7FMBHijS8czgsVTt5O4DLDwOYA8d3GD8BTKjnjh0
	 1xkz0XDX3p9fH4dOt5VRzQ/NGp2C18f2txaIwtIIFL5yZ9hQ6rjGfT/oglMYN2PYPSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkW37IQK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C448A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C448A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkW37IQK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797352609; x=1828888609;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=kDcAQWvxYyDPrmUnh48VbUk9xPWeYxnomNRflxCT+lY=;
  b=JkW37IQK5Wa6wGiYr7d/uCbFUq9w/JjhqjynorTDuHnvKk6H+KYdgJs+
   efg0q60nVQvQuOmaqnnkUrrx7JzjqyDC8Z2gkRJyQOQaKcKI/shnZCuBD
   bwCqWbxX7M5yO6j3Kw1Q8jaumV5gpYpqxJBO+Amy/soB05NkugO2WXRvQ
   Gc7WI0v9ngJ4u3MMfCZHcc/NLGZX2zrwJs8dpP7ThIBS1Ku6F6rgAINW3
   AO4Sg02S0Q+57KHdn8zP+g7CWQVWO7k0ZcUgtpsSQ6tYJWWDCJNuZgYYk
   inG1Rr1paWgTQjCaK9EaVVotYOw5xrxbbmbIVPaWKjevpNLWsR40f5uom
   A==;
X-CSE-ConnectionGUID: aVd1JBE/Q/i+YdTZl8+A/g==
X-CSE-MsgGUID: knjxO30bRuiTY0En+H97Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6453926"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6453926"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:36:49 -0800
X-CSE-ConnectionGUID: GWsMKtEjQa+ZUxYXiC5aUA==
X-CSE-MsgGUID: 3fR4O2c3Rd+sy5bwR5FjBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16832377"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 08:36:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 08:36:43 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 08:36:43 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.45)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 08:36:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sEyfu7JPtbmtkB6nqv7zrC1lQih4RD6Q2djXkc4SNkVED86G5lgE/GvTdOu1hpB1vM6QrYjPKha6mO36c1qqmcSd580GbBNm8OvHBR6vtnPSdInwb0zipTAU6hjXr98u5I71EnveOW5HXP6hZgJ6hQs12OZurJAB4uGv9oPHKWrCWrYJ9lvZ7pEuea/wsz/I4OtRnVevuS3CE+B7+2BR01yUieOlkiLcliQrPrlo8d6FSplWi2/8brrveilLkx+PkhcqwwzTs7A+2JsHWfobFDfe2EOy3dm+o6ZAAjYOr1hkZ+fxsTXTJxML0AeEb7iWcY4RDTa+1Q50jpQyVJk1RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kDcAQWvxYyDPrmUnh48VbUk9xPWeYxnomNRflxCT+lY=;
 b=xeFAf7KzMMLFYFxEkduwqhICqPrVxpCZWWvln/WZGrffwBgdtVFn0TFbsueX4GFxnidLcho9aH64SvyEcPLX/4LRJU1VygS26fLNwI0SPeixqxD8L8TCLskQARCGcVNRD9ThZss8X7ULwKjakKCEvu0NhBOu8JPmTOdj97t0fxypY6fyeGpimeE6F8il8/VOe+HEjDdDi+8DG22XzzMp7TA3gr5V8X3tVwxDe3GPvipLZG4p9uk4XAIPZTASNOUprADg4InvfHfX3hsx1qr/hLUL38XsWSSIEC6BPzGe04755yvw46tm71V3Fz0P1qh5UAd4Yp1tPz1B0eERH09K5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB8379.namprd11.prod.outlook.com (2603:10b6:208:488::20)
 by DS0PR11MB7381.namprd11.prod.outlook.com (2603:10b6:8:134::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 16:36:30 +0000
Received: from IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6]) by IA0PR11MB8379.namprd11.prod.outlook.com
 ([fe80::549f:e4b3:e10d:aaa6%5]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 16:36:29 +0000
Message-ID: <689c1186-22c9-42a4-8369-8742ec2c1f51@intel.com>
Date: Tue, 15 Dec 2026 08:36:26 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ben Horgan <ben.horgan@arm.com>, Ping Li <leeonion.muyu@gmail.com>,
	<james.morse@arm.com>, Babu Moger <babu.moger@amd.com>
CC: <sashal@kernel.org>, <andre.przywara@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<fenghuay@nvidia.com>
References: <20261022062335.758832-1-leeonion.muyu@gmail.com>
 <2f70c83c-b009-4c55-a021-c0a31ef02057@arm.com>
 <d9f19728-ead1-4fb0-bfab-4c775c2c5409@intel.com>
 <1e8be796-6648-4e57-aab3-79f8bb680ad3@arm.com>
 <f9cb20db-41a2-400d-bd41-15a05eadc1e2@intel.com>
 <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
 <206ab69f-a1a9-4be8-8d52-b4c5ef1613ff@intel.com>
 <334735e8-6023-4115-8f31-f9965485c378@arm.com>
 <7ea32acd-7610-4f55-8be8-eface9fa7028@intel.com>
 <61aa06fc-3118-419d-9f8e-4acec0e31e9a@arm.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <61aa06fc-3118-419d-9f8e-4acec0e31e9a@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR04CA0278.namprd04.prod.outlook.com
 (2603:10b6:303:89::13) To IA0PR11MB8379.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA0PR11MB8379:EE_|DS0PR11MB7381:EE_
X-MS-Office365-Filtering-Correlation-Id: fac48fba-92d7-46b4-3dde-08df5ac991c9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261021121427099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: vInmGr0YPt/igyPKkbItBrqFruLrPYtyWLkQumFlA35jV8cReIZ1/3/444+qFpbXGIN4EoWI8UPDpgI896dpsGP1TkDu8LkECpfA1ImasK+1vqrjfBUUJmbdZXkYOPGNn8Q8a/9i/U/F9liJQXrAmuKHMADIZ2eVWLpjF1/nFRISGZPEMk1koQvv0JYNyney0CYFmlS9QKZZv0zLJrNmdOiL31e6FtBukJ/Q0nayDsT5EXdXpI57plBali8FkTyDCQJeI0wqdiMVoEh9QMTJOe+NpchpXPtsURjKTukc+o2u/WO+nrqT8qCAyxIC8kR6I4XDa7Kwk1CrdCh4rgp9yAQ9mpFF+VWQ37XMydFHCNheMnEU11v52kzHNp6p0KpTMJnVl9gOUmRhM08af6wBJ6DcJP/gSB0hiiYKxxQuyRZ5ex5PcRog7uYFJN4fZNP+QpI69JXwwZGirJXTjJyuEsn6lmCiLr+Mj3tBRtOZDYyNpQlGJrSx1p/O4wd6cISPZU3hsnymWV5kP1dsgQpXRpInNElvSyJugO0oC31MwWbZV1DUmnj9jEUNHvOV4YRf2QlVrGb8C/C6U94DQ/zG23LXW0oAjG7ALCxyuMbA0QyG8ywGiynta7XYCiPFUFqz
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR11MB8379.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZktBNUR0ZUE3UDFpaUdqeGNxZkFuMzFocFFWS0VuVG9ZWlpESmg3bnk5aEpo?=
 =?utf-8?B?SmVxaHRMd3g1N2tEUjBoRlZNN3IrUkpGMk8yZFZ1ZkJETXorakNPalA3VlAz?=
 =?utf-8?B?c0JkMlluUzdMak5HU3FXYzMwWW82eUpreG4vNVE2QWZsVDU4RSsrRVc2bVdq?=
 =?utf-8?B?aVUraTN5bldJMFRCd0VZb0RzbkIxME85YWR2VzJVLy8zMjdiZzZqNXNER1hx?=
 =?utf-8?B?T0RqODhVbW03NjFXWld4YWt6cThGdDFWOC9pWFowVlJKNCtjSlpEeWttbnhC?=
 =?utf-8?B?TC90b29pN0ZXV0Q3akhEOUJ6dnBRYTM1NUpveGQxU3Bxa2lZcFZoSW9EZXVQ?=
 =?utf-8?B?K2FQeVhtU3JWOE5lQVdFQVVQSkQ1V0dRdFQzT0l5MGtmYzNsRzduRmtVZWRa?=
 =?utf-8?B?TGZGZCt2Z2VWRDBOUEtISXAzNW9ZVWZWUG5UMTBoOFFOeFo3cllzZURuMEF1?=
 =?utf-8?B?WllJeWFHNGpHMDkvbUl1NDE0V2FEcXc2MkJST29ub2N1eERCUkJ6azVBbE8z?=
 =?utf-8?B?NmhsSC9sY2EvNENaKzBzWEFQall5aUhFMnZRQlZFcTMwZ0JYTDNNNFpkQXk4?=
 =?utf-8?B?S3cxMzZFVFFuQ1lqanp2NExFN0FCM3E1b1lrQXJMbmlFdUE4Sk9Ob1ZnTm9V?=
 =?utf-8?B?Tm8zSU1zUlZjVklXenpQRE5rbnVMbTFTUS9pR0N4clpmd01UOXdRWnp1YTlJ?=
 =?utf-8?B?ZG9kbjRRYkl0ektGcjlVZ0JjY1RNamp6RnNjR04xMzBraU1YUkhEYmFJQmtx?=
 =?utf-8?B?ZWxXdm5PSVd0UDZpenhINlozMitSamVvK1NZN0dtaWVoaTcrQ2pGTTdxU2pX?=
 =?utf-8?B?RWt4V2RJNHJLNzlhM1QwUzNKenpvVVJyT1BJemZZR2NYV0I1SGFLRW5FK2o2?=
 =?utf-8?B?Ni82WWtKbXE5akxPYmcvampGeElRSFMyc1lmbDhJRGpNSU9uUkNzWSs0eml6?=
 =?utf-8?B?V2tGdjlxbzdOZjRGei9PNmowSG5KeHBjdWkrbXZ6Um81Z1kyN0ZZejQveVlY?=
 =?utf-8?B?SG5QdW45TmozNkVad2NOcEtTQ0YvMm8rRHAxT0JQcGxqZjZBNlBQaGVNRjVI?=
 =?utf-8?B?L283cTdlc3o0emE0bVBkUUllNy82ZFNpcitpS1gwU1lNVmNJc1llQ0VaWUw1?=
 =?utf-8?B?SC9yTTV0V1lEUjZ3M0ZTaVdFYjQxbm4wSm9xRk1aeDJBV1VQQjkyNFBZSjFR?=
 =?utf-8?B?R1JSSWc1QlIvSFdCNHhXZG9tNnhiMjk3czFjdTdxcG5odzdNVFFoTnAyZUY4?=
 =?utf-8?B?WkhFU2NpRGZmS3FMYXc4UGd0bVpjU3BLQjdCUmVCWURuNGEwWlVvcUhjM2Fz?=
 =?utf-8?B?M25nTjliQzgwYmw2YWFjSEFEUmdLUENhamV0bjB0VElvVEFNZGNkRVBBR2Yy?=
 =?utf-8?B?YXJqMGpxa2p6djlwZEZiTU91ZUJQanBHUStXVS9uRS9UTU9KZGVUTWYrNzBh?=
 =?utf-8?B?ZWU5ak1PU0dxRTdZTnVBRitTWEQxUnhibXg3ZS8xNTFNK293NVlOOHNmRkZs?=
 =?utf-8?B?RXU0TTczanAvQVVwNmtrSEV4YWVacm1MY21CUEhKSjRlVFBGUklZM3J0UW9N?=
 =?utf-8?B?VHcrU0thaW1OeWhMdHR4RlByMithMTY4c1hid09nY2R4MmpoQjd3RklUcERK?=
 =?utf-8?B?cEQ4Nmc1ci9oSkRzMC9HZWorQnRZdWxaaExTbGhYbk1hOHBKSG5XaWwrT0J5?=
 =?utf-8?B?OTNZU1lVQVhvUzVDYUJqWFd4NG05UVRhQkxYTGQxem1PbVdwMWQ3Nll3cUQr?=
 =?utf-8?B?THRRUjN2cG5lMXVURG5GSXkrY0JWdms1ZHVYUEltdjhLdlE3aDAyVWtVVTJu?=
 =?utf-8?B?c2dKQWlYc2FMcWFMTi9WQk53d1FZM1g1VmFEMlUrRlBJVFd2L0gwUEdtNTJr?=
 =?utf-8?B?UDZUbEdxVGlhL1dWeVhtM0FDZDVLVUkxSEcxZTFmTXY1cmpJVjRQYWE3Yndw?=
 =?utf-8?B?L1hncmJZS29ybDJtR3NzN1NNWUVEcWtseUNwV1hSV3RoaG8ralJvL1h3amQ3?=
 =?utf-8?B?RWxTbGp1UGJUNkIvN1BVK1g1KzFRYk9hc0VkeG1tYTBHbkFNT2FDakloVjhX?=
 =?utf-8?B?NGFDTjRURkN2RlhRckk4UVV4bU10MHdUSEdxSlpEMEEzZGkzN0NtWVpidHh4?=
 =?utf-8?B?U3diWVVoK20wSDZLcWZVWmJGTDNzaTlGU0hUdkRyUzhBWm5McFRwaGdscjhJ?=
 =?utf-8?B?QnEvb3hrbTBNdXQxSGEvRnN4WGtHdmNvOXRNdi90SXNJbG56N1VrRUpreTFE?=
 =?utf-8?B?MTlicTZRbmhYcmZWMW9sUSt4TTV0azdwN3dkd045cDNpTEkzbVRhTmVMUzZr?=
 =?utf-8?B?aVdjeldtNGVJTWV5Mmdid0pPT2VkU25vVDM0UXlvSlhYclNILzl2VE4yL3RG?=
 =?utf-8?Q?zQJKNGiXcK04bbyg=3D?=
X-Exchange-RoutingPolicyChecked: bVDTx14fwnWNQ9mWvhWn8NP3eCSo9pjJXCSn9EIbywp8AAqUxXVfRR8JrWd+CzXxMOoxDCBWtpGR3ctb9xxyE2FPQHZYwrD7vC077Tmb7To8z+sa+LnFs6S1s13PcnVyS+qczTSYflnABICLcwKOFMmcPlL/ER+nj4PMkNBPVpMzF7UnQ2x7n2wiRNqjrMOhzuXUJwvWGUMGhATrvDtSvL6ccM177O1/Ca6XPdO7tqFE2bchUC4UrivAFzrYqrE4WIG94zwzGUJIKcyiXVEA0wDKAXxPTbOVwUBI+Iar3ULEFRJ0WtO6gzY/X/SwDBTTvE26iP9CtLlIA5fwvExG5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: fac48fba-92d7-46b4-3dde-08df5ac991c9
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB8379.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:36:29.3931
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uCOZ/43nZrHuhim8xsZiFMSxeI8ofb+B3Rv+FcKbYiwXp0K40yA6pKd7jIeF+Xgj5mugxK28+z0H7l4VNaNytnOIbuI1L/LreHcG2HMdo2k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7381
X-OriginatorOrg: intel.com

+Babu

Hi Ben,

On 12/14/26 12:25 PM, Ben Horgan wrote:
> On 14/12/2026 17:38, Reinette Chatre wrote:
>> On 12/14/26 6:36 AM, Ben Horgan wrote:

...

>>> Essentially, my query is why does mon_event_count() discard errors when any read succeeds and should this be changed?
>>
>> mon_event_count() used to return error when any read fails but that was changed in
>>
>> 	064855a69003 ("x86/resctrl: Fix default monitoring groups reporting")
>>
>> Now that I understand AMD's counters a bit better I think there are a
>> couple of things going on that the changelog of that fix does not capture.
>>
>> As written the changelog presents the issue as resctrl behavior without mentioning
>> how AMD's counter management is involved. I cannot recall if the issue with AMD
>> counter management, and the subsequent fix with ABMC, was public at that time.
>> This is important since the issue described in the changelog is not actually possible
>> with resctrl behavior since resctrl always reads the counters when a new monitor group
>> is created so if a counter always returns "Unavailable" on first read then that should
>> be invisible to user space.
>>
>> The actual issue is now clear to me after the discussions ([1]) around
>> 	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")
>>
>> The actual problem is that AMD's counters can often return "Unavailable", unrelated to the
>> first monitor group creation. 
>>
>> I speculate that for AMD returning success when any counter read returns "Unavailable"
>> is "ok" since it reflects that the RMID has not been counted. This is not completely accurate
>> though since it may have been counted for some time, but those counts are lost anyway
>> by the time the event returns "Unavailable".
>>
>> Whether we can change this back to resctrl returning an error when any read fails is
>> not clear to me. The original bug report behind 064855a69003 shows how the issue is
>> encountered with the default behavior of the pqos utility:
>>
>> 	https://bugzilla.kernel.org/show_bug.cgi?id=213311
>>
>> This same default pqos behavior is what is behind 7782a6a8dfc0. pqos has issues with supporting
>> events returning text values. I assume this is because pqos initially targeted Intel hardware
>> where this is not possible. pqos team is aware of at least the issues described in
>> 7782a6a8dfc0.
>>
>> How resctrl should return errors to appease pqos is contentious ([1]). Please see the
>> changelog of 
>> 	7782a6a8dfc0 ("x86,fs/resctrl: Keep mbm_assign_mode in default mode at boot")
>> for some details about what needs to be considered. You can also consider the pqos
>> bug 
>>
>> 	https://github.com/intel/intel-cmt-cat/issues/311
>>
>> created in support of 7782a6a8dfc0.
> 
> Thanks for the explanation and references. So, essentially AMD are trading counter accuracy and reliability for looking
> like they've got more counters. I guess that's their pejorative. Would it be worth restricting the "fix" of ignoring
> errors to just those cases where we are playing fast and lose with counters? This would allow other errors such as time
> out errors to be propagated to the user. (Reporting retry-able time out errors to the user may be useful for a slow
> MPAM-Fb implementation - I hope not though. At the moment we don't even need to retry within the driver so we are quite
> a way away from that.) Could the "your counter has been repurposed" errors be reported by the architecture with a
> special error code, e.g. -ENODATA and then only that error needs to ignored. It seems the AMD arch code should be able
> to keep track to know when a counter has been reconfigured.
> 

Such error handling sounds reasonable to me. For direct reading via resctrl filesystem it may help
to let user space know which monitor groups failed. Some care may be needed here since the code is
shared with, for example, domain online, that should not impact what the user sees when reading
last_cmd_status. 

I am not sure how the errors can be distinguished on AMD. Looks like ABMC counters can also return
"Unavailable". Even so, it seems the scenario AMD has been working around could perhaps be identified
by counter reads on non-ABMC systems returning "Unavailable" - anything else could perhaps be
considered a failure needing to be passed to user space? I defer to Babu here.

Reinette

>>
>> [1] https://lore.kernel.org/all/8cb66e18e32e4087a9712c1e68ee6da614efe244.1784322818.git.babu.moger@amd.com/
> 

