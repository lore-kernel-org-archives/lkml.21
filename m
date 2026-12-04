Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796420701;
	b=R9RC3zyyfWrZI1VwoXuh1zPxgsJzn4XjYO7D54wVzPB9WckXCswxwQmp9K+oIk6uL/dv
	 lKtmx4dQ77Dk3LzuQhz+VBr1XUM2dF6h/bPrQw3CN1jol3CkFY/7Wq011zPOYf3BtJuxf
	 6ZbQLsLC0GMwOXdCJe0xOaWnDDKspkZOJk0LS+H3m0Qy29Ysivi3j6A1AD75esx64JVyc
	 Ym/b00ksTM7seuSkasQe8Kedq4TqDS3398Tr2Tq/UxBz/ltH7FVY9lHQ0x6Qr8/stRUkx
	 IQlVtb4Anz4qxTzv4VUSsgb4iuLsaSHA1D03qOAlY0xOjfFwAwl155SoWa0cBdys9Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:
	 Content-Language:To:CC:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=mn98RzvMTAUIBYq9URjYH0l4yVYwbBEL90BDu65S6So=;
	b=B1FmeoMVSVzWXJ+/YkuSlrvA791b5xxKHJ2d/sKp6KBQx+t3nDERofkrUgfJ4AYyv1iT
	 6o5Mu3vByhx5+li+pcUpmnaN6crxBLSLCKeqv/nf2DbDUOAzl3pcSk2oBznp/SC4nS2Ek
	 1jS0e9hB2Xe9wo45f0fTg1dHvL+yZS7ZYXcHbyyF3wA2KU99kHh9+k0F5DZ/he9ZOLrGm
	 Vwor9948yMhIuWWammCVQCYijhyJ/agmsZwK2M8QlP/Plll4vALaZP3/5zNKGIAngLKXM
	 X5jB+UG14nqyiMo8gt/gtaWkdsuZZ7BMjKg+2o9l8q9QSFndRKm3kM3ItQzIgxxEgXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQ5qTJjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A933606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A933606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQ5qTJjH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796420701; x=1827956701;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=mn98RzvMTAUIBYq9URjYH0l4yVYwbBEL90BDu65S6So=;
  b=FQ5qTJjHRxTT9Py5TR/HZIoSSddfmBuenQccgAEYceSmKLKDmh4EbZlz
   abt16ZSdoxPCFmtlRnYDPNIDYM/pr6HXVilwlim0+MEY8QN4F0T5WvcIy
   HkZ667Jn9ZFhsQPjyB2GsS5Fnvbif5nlWKAPTHJirKaXvfKgPOH6tVFf1
   LgtTzc9uy+Pcga/Gzvf1HoU5FPEulyAtxQEaZBfzLNQ2j0aNUtNXkKiOo
   jrSIonXb/Yw0t1JcnFsmIBiPkUONX7mC75fiaIDkgI5JXkaggHCy8wcmr
   8uSFWEu2F52G0dYhdnDIu+oOVYHKC1cvGMtN1DipcZB852sZc22s9IOFc
   g==;
X-CSE-ConnectionGUID: uCvY5LG9Tuqwb761eWyzqw==
X-CSE-MsgGUID: OnLXv3CjTlKznTdzUfg7UQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5489477"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5489477"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:45:00 -0800
X-CSE-ConnectionGUID: U6splsGeRauQzcf6sTt7iA==
X-CSE-MsgGUID: zwXhAJyDTNOIXfwFmxY08A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14378974"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 13:45:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:44:59 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:44:59 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.15)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:44:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sNcyVrwQByOjBHDw2LkoS0Dm8tVgT8kmIPAv4dZdnUf+LoDN5jz7Ml6JQv15powTuHx6F6J87Pj4Fu70j1bRxpppECdvBa4pHpbRskMNEpw+E/tgF5zf9midl4jsqB0mtHSJxF+RmunUvRES9SYkdcO1jQMP+1k4k8LWWgKjEuA0hDV8vF7vvIeEJ9hkWvbrH4DoIUSpEPDxQi3s5A+KY1tfaV3JnlDbddv0b+AXZYLIhiorrsklUUXCGlP/KQ2wnAx6dQXuarl6o/LvQn8E1+fbSQIIn62okTYHYWITZxpGI+wgv8IRuGIMZkH/mSRI/DyDRzlrjcDIW5MEH7wCWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mn98RzvMTAUIBYq9URjYH0l4yVYwbBEL90BDu65S6So=;
 b=gU8TKhZEVeeOzZPx4eyWMisbkFwVFr+m7BKolwxUnqb5NWdOc2odLH0AoapQHsIWeXwjjpiOshKJGsrePqOisLG4vO0HY1a3CZZD8F6LP1rVkdtdbz0w1TQQEvxnngYv9SGXzlHhLIRe4D918PKXXvf2oqvcSNwDhh69RH5r62EntzVLzvnYTbE4cFZ4zf5qvi9w6Gdge+QyNXqTW+FIGUpCNmtJAMYcpWPQsLSCQ17RdFEZ9IklojkjIWtx8uA+At11cwUOK5USGy8Hj/EqcHXOTJSZb4pl2hl9MvcZRCyzUs7QikAGh01iQTMfdGLWpomz791StEsTOocXjb0FuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY8PR11MB7846.namprd11.prod.outlook.com (2603:10b6:930:79::14)
 by SA1PR11MB9803.namprd11.prod.outlook.com (2603:10b6:806:4d8::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:44:52 +0000
Received: from CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395]) by CY8PR11MB7846.namprd11.prod.outlook.com
 ([fe80::cae0:d05c:b2fc:c395%7]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 21:44:51 +0000
Message-ID: <ad4ed44e-fb16-411a-96ce-806a4c2fcda0@intel.com>
Date: Fri, 4 Dec 2026 13:44:48 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Content-Language: en-US
To: Sean Christopherson <seanjc@google.com>
CC: Dave Hansen <dave.hansen@intel.com>, Yan Y Zhao <yan.y.zhao@intel.com>,
	Chao Gao <chao.gao@intel.com>, Yilun Xu <yilun.xu@intel.com>, "bp@alien8.de"
	<bp@alien8.de>, "kas@kernel.org" <kas@kernel.org>, "ackerleytng@google.com"
	<ackerleytng@google.com>, "hpa@zytor.com" <hpa@zytor.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"mingo@redhat.com" <mingo@redhat.com>, "x86@kernel.org" <x86@kernel.org>,
	"tglx@kernel.org" <tglx@kernel.org>, Vishal Annapurve
	<vannapurve@google.com>, "nik.borisov@suse.com" <nik.borisov@suse.com>, "Rick
 P Edgecombe" <rick.p.edgecombe@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <awfqJfLIZkxprFiY@yzhao56-desk>
 <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
 <axEeBMXp+0XsGCDr@yzhao56-desk>
 <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
 <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
 <axMRoAmxGHQXQjYI@seanjc-mac.roam.internal>
From: Sohil Mehta <sohil.mehta@intel.com>
In-Reply-To: <axMRoAmxGHQXQjYI@seanjc-mac.roam.internal>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0210.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::35) To CY8PR11MB7846.namprd11.prod.outlook.com
 (2603:10b6:930:79::14)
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
X-MS-TrafficTypeDiagnostic: CY8PR11MB7846:EE_|SA1PR11MB9803:EE_
X-MS-Office365-Filtering-Correlation-Id: b374a5f1-f427-499d-03f9-08df524fd38c
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|18002099003|22082099003|56012099006|10067099003|261026121527099003|261022075727099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: Bz9J/WGQerk2wstOIIErzt2OTxlvu+2dQRwLIfw/ApMdoX4/fcbH8iT4+CjYLLo9yOEizD6NIu4SdxBXlXRSzyC1xG6n7J3WLKzMOPn8Y6s307VrvexnH10X86IEzk0MirmB7awKhiLWL/QtVUekoK2m7sUuoYnQtiWeFcOuARL1IeX31VVdLrjgTrarOy3AM6EoOWjtXD2huF5ogKPNBjxtFM4BWPJGImPHJJbuNs93HeOzPCPUMux718CfK8hzLzwobdGCVtdu0ZuiMXUj/b5FFpvuo6Yz+vM08vwIl3qIAtP5UcGdUdcrGpZQuT6Cv1BaKcMzneO4E9Chq49EQg4lwbJTIZDj4JycFNXrYML45xdd4UV8wLwVmlxfeVnS69gLE/Tk89Kcs0Bys/y2I8UNYjH7zI9+QzHAbNudqvlXArhaYNu4yZg/j5QG4htenB9zJxi11BoW/juaynCNUgg0/uUdMygA81oY/3VJkYF8DIqsXHQmtHq4dhWZQvVeBshKnL+Md8uVvMHW02sGEIGkTurOfwnnPCXaqJ7SftMyO26pxYpNimYBUeUwA2lx1Sz6KHWJAJihymyKchWlBqwZkecGaApd/LumWBns3vYXz01dhXU3HlwP57eQxt8iVFMTV4eTlw3iLzUa+S+vFxBqE29i4Dk0lgOeA+cabgY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY8PR11MB7846.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UzM5dWN3RGhjMU10Q2ZMQ2h3Vit3c3FUTGhuWk5TdnJyVTVFTEtsY1NwRUR2?=
 =?utf-8?B?NkJOajVOZVZkcUx1WVR5anY5TERTY2hPRXFHNjlIOGxVSmV6NjJ6TFRZQTZD?=
 =?utf-8?B?SWdUNlFOVUNnMjVzZXI3dURkK2FtVk12czN4MEhyUGJEV2JWUG0xOUtxa3I4?=
 =?utf-8?B?MGQrS1pXbmNRbmp4cWxXNFJQM0VObjVnOUlDZS9rTVQ0MytmNzFuUWpnb3NI?=
 =?utf-8?B?TTNDOGtQUEZ3YzdSQ3JUOEtEaDg3ZzBPSncvcnBYZVhxV3A5Y1RiSFNoRjZP?=
 =?utf-8?B?c3diVS9mMHZOYWJCOXlPc085UFMvckJWclkrZlhCTVRtTUtXSmRrSVNpNGdj?=
 =?utf-8?B?cjVNZ0lFUUJrWDYxV1QxWThTRVk3MU1BcXl2MXBiUHZjLzcyMFJ4Ujg0VUpP?=
 =?utf-8?B?Rkc2bkNZR2FOclZtdXpQVHdsT1g1czFRb2MvNyt3bFVtajlwanVvbVlpNEV6?=
 =?utf-8?B?NjFYY0NDc1QzeWNqNi9rcDBtUnJQQms4YVNWWjNPbTd3bUFLZU1KWXZwSUtP?=
 =?utf-8?B?eW1IVXFTMHFPTVkzYWdOWjdOZGl5Uk4wOXIwRzNqWGpwQ2lvWmtrWFZuMUF0?=
 =?utf-8?B?TlRjV0JrTEJocXowMGdlbEk0WVNyVlAzYUtabHROZ01VUnRaSEczQ3ZYcGdQ?=
 =?utf-8?B?NnNST3JxV0owNndmckNaM1BxTjNWWXBJbEV3SWRGNlVIOCt5VFg5U0Q0Rm5J?=
 =?utf-8?B?d2tRVFM4R0pDbVhKVFcvM2sxKzVsTWYyUzZQMlNLTGdCeHA2RlBETHJQYVdJ?=
 =?utf-8?B?dW5SMnE3cCsybDB5UFhMUzhhMVpvbEp5SzVRWWQ1aml0L280VFNpck5vMUF3?=
 =?utf-8?B?eXhaRVpXcVlGb1hhdDZGVElkWGNMQy8zR0ttWFB4RDlERm9Id0ZuS0d4aG1W?=
 =?utf-8?B?aWhmekhldGhZVHVyN05xYzRhVkF1MUxvSDIyTWw1WjR3OEZUWlBUTTdZNDB0?=
 =?utf-8?B?NmloVlF3RVNXTEM1K2ZPWDkvS1lrc1pMbHZIZnNzdW81bnJUSHJqdjA2S3lm?=
 =?utf-8?B?SnNIQkNtR1J0dHJ0cDUzbk5xdnBtSS9jNVFXb2MwTEVHeGxpa0JYM3RVVjRt?=
 =?utf-8?B?d21DVmtFQjFjaEJzNnZIbXN6ejBVOU9LaUpCZzMvdVFEc3Z2Q0ZxR0Z4cFBC?=
 =?utf-8?B?UElIbjNFUW5XSzNjNmF3ekNRRjU2QzluVUowa0xWME9ZVnR0OHZjQ2dLNi9H?=
 =?utf-8?B?OTVHdVdhclhFc0F2UEFVTjdpWEJvU2hjNjBrMXNXSkFpNE9WRnY3b1puRDI0?=
 =?utf-8?B?eVlvS2d6OGlSU0JxUUlxUU9nbWNUTEM5WjdMZUpFSWdLaGRNbkNaRnZLSnI0?=
 =?utf-8?B?YmpORHNXZ2dRUUxNNUUrdk5uMkNUeXJLditOcEFiZ3I5a0l2TEpISGVyMjZE?=
 =?utf-8?B?c05qaWdtTStDMGx6Zk50L0V1NDU3T1dBWlBxWk5CSVZ2aXczTWFwR1p6Vytp?=
 =?utf-8?B?bVR5bGNMR2tLSUlnQzlpL3VLY29DSVFkMUdoRjB1eXdCaE9qbEM2VE9Tb1NC?=
 =?utf-8?B?OWMwREZtZ0JWVWVKOWk1ellGRjBnbzFyY2lFR2JGbS91aksvcktnbTUxVnJ1?=
 =?utf-8?B?bHZCb1NvcExZQ202c04vZGw3SktFbmtVekxMU0hHenVVTks5TjJIU1U0Mmpr?=
 =?utf-8?B?WDZVd3ovakVObHo2dU5mS3ZlbEJ6c3NMUDVHSnhkTG1tbzBjZW5UT1o5amV0?=
 =?utf-8?B?VlRKTTM1d2Ewb1dqR281aVhLVHVORWlSSk8vTnI5WlgyK3IrNVpDRjdHVzl0?=
 =?utf-8?B?ZW55K0N6bHB5VVV1bjFOSXJGclJRN3g1SHNhWEV5cUljN0JkSlNnM0U4cEQ2?=
 =?utf-8?B?V25tY1hDQ2NLMjZwVExZd245RU9zaEhIeGo0TVRKeWMrUkhGcnVQZVM4MHB1?=
 =?utf-8?B?cXhrUWZJNGR1REFmSWFxdW1yTzdTUUJKMzc1OGp3MVFBSXdRRGR1K0NtaHRh?=
 =?utf-8?B?T1lzQSs1cUozZEMwQk5jSnJzazJGbGcrOGJmTjMyV3U3Ykt1eEVhR0NBMHdj?=
 =?utf-8?B?SHd1MlRuWHJPcjF4WWZkVnVmWXVlcThRQlJXVGVKZHZqSlRoVzVqOTE1NDIy?=
 =?utf-8?B?Q05oT25pdjhjSEdJVktXK3RZWXZGNC9KR2RST3NoVk1WdU16MHUwUUVVeHVB?=
 =?utf-8?B?SEF3T0EzbzArMkxqRGVPQ2lyZnU1N3BZVVkxSTA5U1JoUVhnbmt3RU9wQW9q?=
 =?utf-8?B?QkNEWC95bkt6NkhKV1ozaDZMUzI4OUl6UENxNnVKM29TTDZQd1ZXREVHeVpF?=
 =?utf-8?B?OVV4ck9ZcWtsd3VjK3lBR0RVM3Z1KzRNZzRXNElxYmFKc0JjMVErN2Q3L09B?=
 =?utf-8?B?WkUrQ3NvTG41bnBuTFg1UWU2SFByWUtTME5UZS9JMzEzRUthRlVlQT09?=
X-Exchange-RoutingPolicyChecked: C5B8Xg78yJmpx2VCFtfoHOpYoSB8r/vZU3AyV+AjfruuGXBIuEO7A351fbrozoU3WGxaiCNerCJJ0CD/fP5zlUQHRrbPLwley24jCGE5GapuaWCn8wnttyN3Tarv9IX+RIf19qfi7hLTyLLqGVtvnnBW69zgTHWATqX1ikqRffCOfsebPRzZr6KikfzAk+O1dmWnprc8kuiaNudOX+eCSTROsrZKk6cJbrfmQ2UoqpD3TewP2rW7IHY2VtNnXeVfpB+z4iamMk2uGMd1J/TMmTskhj0EZE/uDnggmE+mVJRxnGI44z46Gn/JN5zZZzPcl/F2IXZQ8ygXQYuhvGNdtg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b374a5f1-f427-499d-03f9-08df524fd38c
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7846.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:44:51.7127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JoWxoMHewE9oJQEShRBb9cGO3OAT9Y6AXq4BZuVIBm2Wg1FlQyUA/Ri6gyjJF9r3SCfNhcleWGXb0IMaHTNsOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9803
X-OriginatorOrg: intel.com

On 12/4/2026 11:16 AM, Sean Christopherson wrote:

> +1.  E.g. splitting the FRED series into a pile of 2-3 patch series is becoming
> a nightmare for me, because now there's stuff flying by all over the place and
> I've got to try and reconstitute priorities and ordering.
> 

Apologies for the trouble. The intention truly was to make things easier
to review by splitting out stuff that FRED needs but isn't specific to
FRED KVM.

I've primarily been acting of feedback received during the reviews.
Unfortunately, the number of patches needed to cleanly support FRED
continues to increase.

We felt that handling and reviewing such a large series with different
pieces mixed in is slowing it down. But, I understand that a bunch of
small unrelated items flying around can also cause confusion and make it
harder to see the entire picture.

For now, the x86 bits have been dispositioned. For the FRED KVM patches,
I'll slow down a bit, keep them to a reasonable size and post them
together as you prefer.

Please let me know if there is a specific structure you would like to
see. There is no rush.


> For me, the issue right now isn't that these series are too large, it's that I'm
> massively overloaded with vulnerabilities and can't spend meaningful time on *any*
> series, no matter the size.

