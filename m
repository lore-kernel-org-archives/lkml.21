Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279270;
	b=RvCxZ8vxDrYC7RU/pZOLHQceUHDmuBec6lTZ1aoEoVZzpjcaSzCJpNdq+i75x3fZTw3s
	 VqQgjtCy/GjJsUA/wT9LuX4apI4IcMn+TG3T9QiKHqRwDrVEwENtgV09z1AihIMLHitcu
	 svIYeWtgyR+LeCCiPQiP1G+VmJY0UpBC7V72TAM75y7Mxwt76Ip9eLt3MC0ENh8TJy8fp
	 jlXQfanxKbjwyi+jewcbu8gvyKEylEuCy27dvK3TlgxRwAwPVdaR5hz9Ab13mPfxrcUBB
	 yWXUHYW7QLw1vd2/bbmp36xcvXnDQ33qFnqKJKOkTp14Vh/pK6h0/IhoXWNXDSqCrqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279270;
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
	bh=yo4wkHPi3nm81jDaeA1e5e5nvwHPwu/0cnhjYo0OdXg=;
	b=INOsB+uHhqjA6d7nrwyGMbbkvgOY/atN1dj4hHG7/Ek93TwhpxxT0o2Sni2o4MUoMW8D
	 mhB321+idzkXAnzgQmdVjNRQ+//HdjBKApIc23+mtczAL/QIZdQKxfDG0eDzkuoP/WjOF
	 AqTAZmoG8WJH6mDvq3dzonrDSASdUiS33HBvGrHHXInUSI+UyCWkqnShCncv94Tl/yEyh
	 GgvIH39tw0oYWkNH7zwl+B8E9Uu8lhVp7pUjrLWbyi/jtQLWMoyJ2E6lBMAPgHnQOIV00
	 JC2sCnHb873NgWIMSokgAYY3pOWRAo76FG087j8J4ZB8wA1JQW2Q6QkKAT34qEXVg9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="i/Y5GT1f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9F6606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i/Y5GT1f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796279268; x=1827815268;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=yo4wkHPi3nm81jDaeA1e5e5nvwHPwu/0cnhjYo0OdXg=;
  b=i/Y5GT1f+4IOF4c4d3fi52uwhr7zP6BcYmO+x5T3QRWHKKGZZlbR6AGf
   z3CRBZ3LIIcVda06VXnrAN5ctobFhhlyoQa7vjP0WBZmAdfbkYBT6oFP9
   oYzZeEx1iG5jpo+Vzzx+kOtkvjpPnZ4nGf7U+tteXdom38fxDb8DDbXPy
   La9nl/XUIO7iuwfmhJ3BumQ9waBGF4sADrYwo7HL4jXcQQh+Gt8q9+sxe
   iNxXnNTRzbfBt8YEOMB2w4JF7rHihtz+pQYEUQ2seE+pzP3btSnRFG/U5
   WW1lZHRU0zjSXq8KNg1ksFtrw1joPFhPwUNW8al/msvt1yQvMGFx6Q+9H
   g==;
X-CSE-ConnectionGUID: PbRiht0DTVWujrSBteF5Sw==
X-CSE-MsgGUID: Ed9RHwvDSIeTVhOfZRr82w==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5242330"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5242330"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:27:48 -0800
X-CSE-ConnectionGUID: 3ZjLArVTQtCUfLa8SYm3cQ==
X-CSE-MsgGUID: bxThjhqBRaWsGDY+8XzShg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13664079"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:27:48 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:27:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:27:47 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.3) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:27:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GAZxkylr3rL+idmI1+9UtJtmEoyAg5vzFhz16V14WVIywIGO5Zn+N4XJpeSsmrr3N7veoz0137NOLOf3cMCT5PUJ881uCB0pTYHKDexw9SeThlUo/DAILkUR3uUEvl+KQxGkyG5PwIAFFhxXJC6NBYxYUxOcx5Yq++l0JUBXjB2lbt5USJAxqnTZ8IP7QsUg2znXsIetr/MoG/+WQyHoBJKNWd9xxqfjDdqn2eE51H1aF56/c5fu3UNND0Pqizy10ZLrlqR2I24MKQtMXtNNhGa/34jqrblsxlewgCcKv+qmjOouwR9GnVLOTGOLdm6Pk3Y+Oi2VdTjl4E4IJQwUHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yo4wkHPi3nm81jDaeA1e5e5nvwHPwu/0cnhjYo0OdXg=;
 b=dxxqyuWHVUAAFx2iaQMV3+wzrcnF2zO2iPOxKsfeHwR0YVpAwO1YMg6tskXl3ZjWkijry6LeMDDeN1dgLc1TG5RgeRXSKkKy/rIAlybUanOUOKPRFY7B3wTAfsOpaw3Q13n0tljggltot21m8YNkobaQ496gtr/j93c/f6DdZLGdQs1T7zr4eP2TpBzfozEG6K3DaSSITBe6+/sxqsheVghNpzXXNIPSbzt/ZpJ3tJxcyEcnZ3y0fa8oima/Ny7ll/JVX4Cfn8mOtbAi1375UBz1FwO9G5BNBF5y1ZdoXDTdmHNvmrv/QLLJNB/JoNWmjicbgPbJJbn/d7w1gBNZ1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN0PR11MB5709.namprd11.prod.outlook.com (2603:10b6:408:148::6)
 by MW4PR11MB6666.namprd11.prod.outlook.com (2603:10b6:303:1eb::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:27:42 +0000
Received: from BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c]) by BN0PR11MB5709.namprd11.prod.outlook.com
 ([fe80::ad31:3f30:20b8:26c%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 06:27:41 +0000
Message-ID: <3e182a01-af1b-4e05-a76c-7c7c5a1a538f@intel.com>
Date: Thu, 3 Dec 2026 11:57:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/gpusvm: Retry invalid inline DMA mappings after HMM
 faults
To: Matthew Brost <matthew.brost@intel.com>
CC: <dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
	<linux-kernel@vger.kernel.org>, <thomas.hellstrom@linux.intel.com>,
	<maarten.lankhorst@linux.intel.com>, <mripard@kernel.org>,
	<tzimmermann@suse.de>, <airlied@gmail.com>, <simona@ffwll.ch>,
	<himal.prasad.ghimiray@intel.com>
References: <20261202080817.55658-1-arvind.yadav@intel.com>
 <axDlXn55hn5mgFnk@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: "Yadav, Arvind" <arvind.yadav@intel.com>
In-Reply-To: <axDlXn55hn5mgFnk@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0219.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f3::17) To BN0PR11MB5709.namprd11.prod.outlook.com
 (2603:10b6:408:148::6)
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
X-MS-TrafficTypeDiagnostic: BN0PR11MB5709:EE_|MW4PR11MB6666:EE_
X-MS-Office365-Filtering-Correlation-Id: 99a49a05-27bc-4771-f6c7-08df510688d1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009221227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: rkiat9CTjef/2cg0JJHNQKBzwvxnTAo+eqACSBI5/GBANL8fbysqo3jf5dfBR5V2CEktetetI4CDNCoOkhdaea/piC/O7xH0KmLl//EOoPZ/zNqN+9wpw9M/8gBDwWNxxxBVasLMIvBl5M4a+hzBKnz3Pc2ERuaQxsMRGDrHKr42KcxYZababszJddt9IWXVQ2Co9p/3GvzkFTXSciKpvz+V9t+ZpwlEr0zOWgZPiR0DktoKM7lo2w12/UfecY+5O+vmlatTdIeSCqf0Fn+uPrRBsSUYFoOF30tUpOgptbEqhmBm/g9ZiruXXC0mHyMEYrXXv/Yqbgh7nkaGKsoWpR9GxfnZ0ucS4qb4Zj5wGGdUI7RrM16/xFjP986IRJaAVchtPxUZYkE/DJ6WnRMSbcc+aT3Zz433oBEv6Er+NTT1VVroArB1rj3KRCgVfWSVuJZwWse/g5wIUYnhQI4ARgq7cjD3AentwqCm6CVtRovV9d/M5b06InDdJKyBVnM3jtH1SDl294F26qZN71VQ2ytMob2JkFtFuh8uLGJH/qG/93l9HpDlSj3eQmIblbMcUQ0m2j/W4KAtAqv+gnA41dS3MN6Y8dsbE8TFPhJ0SC2a7P23EmmGu6dERzfZbeYGUb+WhtoHlla1vxjkiSc5PZQ7nkguNjA0cTcXq2xgLqY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR11MB5709.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009221227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TU5uNjB0bTZ1SHdvZ1doWEM3T3REYWx6RmVlQ0ZJTmErSnNjdytYOTR6OHlt?=
 =?utf-8?B?eUVtOHYxYXdGZ3RWODRsVnpKS09zSk9DOUM0ODB5bldkeHFwWFNmOHBXQUR4?=
 =?utf-8?B?ZDNzbEh1WnduNkNjQTFoTWVNK05pMHpUVk03ZUdyc2oxUHNxRWVOanRrVUJw?=
 =?utf-8?B?a0Q2U2k3cXBrVFFRSndQbVZyM2grUGFkVVcwL1NBMzR3VzFmRGttbGhFaG5B?=
 =?utf-8?B?YkkxR2t1OGpxdEw5SHNyQ0pLS1hocU9qeXhodWRhTE0wVDJPbi84R0FEMnNY?=
 =?utf-8?B?R1RJcEtLa0pJMjB4NE9nMk9VU3RqeG5acEF6SjRsSUs5SVU3dVFwNnZiRXBK?=
 =?utf-8?B?aTlMd25PWFYxMTVUSVdSc1VNeDErRXVGR3djd3A1UHVSWmdSU3BNOVk0ZFJv?=
 =?utf-8?B?K1NFc3NkZzRLTUg4YkVGeTcxZExhZTBwTkVLcTBNYWo3NmpMcnJqeU45VzFk?=
 =?utf-8?B?M0dZQ1d0c0xEL3JWaGlKTTc1eWNEUHRUNFBLaGFOZmhIcDlORWFaOUUxL1NR?=
 =?utf-8?B?L3IxOWJCZE93SmFHTkpHaC9uS1dsTXIzc3NxYjY0cXowSndTYjRBS1R1dU41?=
 =?utf-8?B?SjNDaDY2a0VuaDE2aEcxdWQ5WjhjQ3RMLytoWE93WUh6Vkt2WVQ3aENmcHZn?=
 =?utf-8?B?a3RiM0tJelc1UkJGY2RwZFgvbUNHZkR6aDFkUXZDZTJFVGNMclNIU2xhRDBr?=
 =?utf-8?B?bUp1OHB6enZPK3J0eHRJZWM5WnAybHFWQTkrSDhiM09lcXVaUExXMmVFc2NG?=
 =?utf-8?B?blRaNGw0RFQwVEIzN3F5b3kvQjBNbzF3bDNhR3h4aWN2bkNUMHgyc1lCcUJP?=
 =?utf-8?B?YnpGdHdsZHJldkZaeTMxUk5qMXZiTWNXRUUwcExyWmwxRUQ4MCtjWEdFZDYy?=
 =?utf-8?B?TVNySTdKTWUwcGFJNCtoNVd3SWd2ME1XMFdMU2t5VUkyYjk2L0NsNVRybE9O?=
 =?utf-8?B?bzFNZ0sweDkwRjNQbEpqQUxJSFZQOFJqZ0FYYitaZGwrK2RXRkJCcjUrc1kv?=
 =?utf-8?B?amkvSDdzcEFGQi9xWEthRU9WcVZkMlJ3MnRnV3Vhc2xYdGhNZzFQQ1IvekpI?=
 =?utf-8?B?L2tnd0RBM3JoajZZRWI5Q3M5Z2l5MVp1OU4yLzh0UFJZaTcweW55cDRKaXFD?=
 =?utf-8?B?cDM0MFpkMXhCNFNMSzVUbm1VL1JQMjNsZG5TRUVoeVRtVkhzdUkyQ2djWk1p?=
 =?utf-8?B?aVVObzFCcnQ5bmZXZUsrRjhRSjFnVjhncUlkQkIzRm1VaGdxWVEreE5sU3F2?=
 =?utf-8?B?dC9vZlI1RnhIdWZrL2tOdjBnWjhvdHhQTFJZVkFqUDdodGlOellyUTVLNmxs?=
 =?utf-8?B?UWoyNjNpRVJDUFRoTFN5a1lSUm4ybHhqWEZ4K0xaTzl3Z2sxWkNxdTB4Zy84?=
 =?utf-8?B?WGdpTS9nZzV4Z25YM1pkN0JEQ2p1QXBIeElCNDNMd0c1R0NjakRndkdXMWFv?=
 =?utf-8?B?bTY1SUcvSGcwaDByb21tcTkyNGpKRzFnc0pFZ1RzcFlhL1pGMWJWa2JmYXYx?=
 =?utf-8?B?TXV6a1NqcUtQUUd1Yzd4ZVJjYVdiczZETTJxa0s3c1hsMmZkWGVtV0ZpclAv?=
 =?utf-8?B?QTZ3L0dVSEl2OWlJNE1peGtacmR5SFQycTJhMWpkSHRiZDM5MkJIZVU1VGE2?=
 =?utf-8?B?c3c0SnNlZFJUdnU0VXFxa3JoaGJQQXNTeG15SHBlQ2NmK3VRcDlmS2dXZ0Fn?=
 =?utf-8?B?MGI4Um9ld1RNT2sxakRRQS9KWkhyeGo2RlMrZk9McUlnOHIxNWdhbjVzcWRs?=
 =?utf-8?B?NDRCdVk4N0VDUkhLNzY0bFFRRVBXS2FBYXlNckVWWWpPbU9GbVh6MHlINVVB?=
 =?utf-8?B?TjdFMXZjUkhkTmFKVGRYbnJMendXNnhuYm1ka21LOTJWWlMxazZOZEFaeURL?=
 =?utf-8?B?N0d1WWk1Wk94THJrVDlRTTdpUm5vU1oyOFpuUiswUU0zTnliRnhPcDRFVm9Z?=
 =?utf-8?B?RjdwTFNjci9PdlhYeGpybDg2S1J1WVZPeTdvUlRJaWdORk4yc1Bwb0hZVS92?=
 =?utf-8?B?cS9ySGR0MDNkbzNSNENKYkRjUG02dGR2eVA0VHdqM3RlcDZGL3NQaTlXOW5V?=
 =?utf-8?B?WjZkVTB2OENvN1pHeGE5Wkhad1hHOERkYjE1K2VuTm1vb290UDNKWklvRHRS?=
 =?utf-8?B?d0ZncnRZYTVsNy85RU5OMk5wT1ViL0lMVm9iTHVoYWJnOFpYOXhPQituWDY4?=
 =?utf-8?B?UWtTNWlaOEpEZnpMVDFLMnNpenJYM05MOCtvSnpFN2c1TWJtamcvYWxYV3px?=
 =?utf-8?B?b2d2MEhzT1RWRlZiOEU0MnhRaDVLZTJHMUl2Mkh5QU1qTnI3UXZOcEhvZ2Ey?=
 =?utf-8?B?L0IrWTBtWjdwemRYZHNlQUMzZDQxSVVURXJudzZCSXNPSVlyb3M0Zz09?=
X-Exchange-RoutingPolicyChecked: XjEm/VWNORQMklB61KFxkJSO+8/m7xlZqp6MreVCg1jZnG3DQgBC/pW17FSlaxkOeza1CtdRo40gjJamF+7BdriJahu0uf+/XvlHF0tcxhepZyBZZGgDsNkORGPB/BkFg7seDBnlxOnjith0DArNOsVswfD6SWRFjZY7XG6rb5QxdfQNDIqYTCplpBtt0THE2z1UzmE5OnZKziLnAYXZf7mRgxg9wjVHP/y2MVEzN4mI9AuSlSnm/RA6XJ0I2tLierQDCIQY9yKXpSyDOomsMg+0iwtC/ibcMMLgbXf6B+gA9jubZIe3f9wz9uVzv0hJA4VUS9vltEdXdZ0ouyPkhw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 99a49a05-27bc-4771-f6c7-08df510688d1
X-MS-Exchange-CrossTenant-AuthSource: BN0PR11MB5709.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:27:41.8808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 36aWOJnoiFd/5KtTNIduzPeTqeGrZb8gghMRqhzThE0vgzAwC9kjms5+6iWsFEDCzIBoQRo+9WSZ7JFSVaHkCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6666
X-OriginatorOrg: intel.com


On 03-12-2026 09:13, Matthew Brost wrote:
> On Wed, Dec 02, 2026 at 01:38:17PM +0530, Arvind Yadav wrote:
>> When a devmem callback is present, drm_gpusvm_get_pages() continues
>> through HMM even if the existing DMA mapping is valid. Invalidation
>> during this window can unmap the DMA mapping while leaving its inline
>> storage intact.
>>
>> HMM refreshes notifier_seq internally, so the later sequence check
>> can pass. The inline entry causes DMA array allocation to be skipped,
>> but the mapper then treats the stored DMA address as an array pointer.
>> This results in:
>>
>>    BUG: KASAN: user-memory-access in drm_gpusvm_get_pages+0xe12/0x1380 [drm_gpusvm_helper]
>>    Write of size 16 at addr 000000027abfd000 by task kworker/u64:71/693678
>>    Workqueue: xe_prefetch_work_queue prefetch_work_func [xe]
>>
>> Before mapping, check for invalid inline storage under the notifier
>> lock. Clear it and retry so a DMA array is allocated before the mapper
>> writes to it. The retry uses the existing timeout.
>>
>> Fixes: 8d242e452ed7 ("drm/gpusvm: keep a single DMA mapping inline for THP")
>> Cc: Matthew Brost <matthew.brost@intel.com>
>> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Signed-off-by: Arvind Yadav <arvind.yadav@intel.com>
>> ---
>>   drivers/gpu/drm/drm_gpusvm.c | 11 +++++++++++
>>   1 file changed, 11 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
>> index de2fa2684e84..fd071eb85e24 100644
>> --- a/drivers/gpu/drm/drm_gpusvm.c
>> +++ b/drivers/gpu/drm/drm_gpusvm.c
>> @@ -1888,6 +1888,17 @@ int drm_gpusvm_get_pages(struct drm_gpusvm *gpusvm,
>>   			if (drm_gpusvm_pages_valid(gpusvm, &svm_pages[p]))
>>   				continue;
>>   
>> +			/*
>> +			 * HMM may refresh notifier_seq after invalidation, leaving stale
>> +			 * inline storage. Clear it and retry to allocate a DMA array.
>> +			 */
>> +			if (svm_pages[p].flags.inline_dma_mapping) {
>> +				__drm_gpusvm_free_pages(gpusvm, &svm_pages[p]);
>> +				drm_gpusvm_notifier_unlock(gpusvm);
>> +				kvfree(pfns);
>> +				goto retry;
>> +			}
>> +
> I don't particular like the retry here - we have a valid set of pages
> from HMM but are in a bad page state. Can't we just clear the inline
> mapping upon unmap - that actually seems like right fix...


Yes, you are right. I will the changes as per you suggestion.

Thanks,
Arvind

> e.g.,
>
> diff --git a/drivers/gpu/drm/drm_gpusvm.c b/drivers/gpu/drm/drm_gpusvm.c
> index 92f46aad71f3..2ca936930fc1 100644
> --- a/drivers/gpu/drm/drm_gpusvm.c
> +++ b/drivers/gpu/drm/drm_gpusvm.c
> @@ -1305,6 +1305,11 @@ static void __drm_gpusvm_unmap_pages(struct drm_gpusvm *gpusvm,
>                          i += 1 << addr->order;
>                  }
>
> +               if (flags.inline_dma_mapping) {
> +                       svm_pages->inline_addr = (struct drm_pagemap_addr){};
> +                       flags.inline_dma_mapping = false;
> +               }
> +
>                  /* WRITE_ONCE pairs with READ_ONCE for opportunistic checks */
>                  flags.has_devmem_pages = false;
>                  flags.has_dma_mapping = false;
>
> Matt
>
>>   			err = drm_gpusvm_dma_map_pages(gpusvm, &svm_pages[p], pfns,
>>   						       npages, ctx, dma_dir);
>>   			if (err) {
>> -- 
>> 2.43.0
>>
