Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405473;
	b=bMMj1QcCgNiSBn3lF2+KV0g2qRpetAn+PtlkuNYonalnPLE1cPYuMhiijLs9n/YBfSE+
	 1T54X+CCGtpoi/rnZ1fxbqXyAtGyD7K9PyqLWjDURCsAqnLZih/OSDXAVCUIY0ZnUCetL
	 1JfjPcoQuYnVLThOsmwS1HZWIg9s62UgGJ8r6ljdl+SMXe6Ic93pwzD3qt/GnML4CHx8L
	 zISRsMdYJB20jBUc0UuO5ebaYofu16ECVhrofGdJhrVqsb4BHMOfTQ5Bi4yg01rxHYUXO
	 ++D/DkUnPQfHxf5X4tTH524QhQouHKTzUP2C6lt4V2QBUwNB0p4usKT44IVqCCXuPzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405473;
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
	bh=2trffhrpvDkYlry1Gt0iKYQAKlJenR6M5/rIt0/T++U=;
	b=b0mloCxUpvIxwNLdBSFEoteG+8+QqWPIXX2KWsn//iq9PcIa3/agWpenY/Kf20xxvqJd
	 CO1K1TCUWxRz2l8vqQwA/EUvJeorh81G5UJIPQ/WS/UEPn/oksqf2rBrxwWRzOkHB2HC5
	 g3kJqO2I4NAhrXWnE9fVtKxgrNZzVZCrpJyn/88hRVbXVy7+TjTwfPxtC4fs6Ow0uoVH8
	 o607X8KvVY09QRGgCi2oUZuYGCERZGxz1ARaMpkGmVku+xZ556/EMosQ82/HvbpbNUxRr
	 +64YIog6ykErBuSEKLKYeEIddYnwFCwz7Ztc06/KEczIpVoKu94HNadXYIJBAnsrpmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrIgsx9I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC50606A32C;
	Fri,  4 Dec 2026 17:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DC50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BrIgsx9I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796405472; x=1827941472;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=2trffhrpvDkYlry1Gt0iKYQAKlJenR6M5/rIt0/T++U=;
  b=BrIgsx9IhvqYdziQYMgA64MldAulyqRm9+2tjzpzPX9zNNelF9LcKQ0T
   dGmiT7NOyukfCDdNGn5lwAavWxT+mYpOLnyvoX+/4qRBfmj6ccrqB9Dlz
   JI5aTHjP3Zs/k2X0Zn4JD5UkON4QfZRbl0lusW/ECJUN9YFqez2MAQRtv
   Zw0yFfIQamH+H6ZYs/wvs1NTFGji7iJcsh8JbrGVooZ3Lf0JrjeKFiq7y
   vCPfXfYGsdQyiSmtcKjbUST45ztme2/qRC4rmuKd37381Hoo3S3amh7Pb
   aMimvpduXIGuHjlR3Lp9kMBQlTYmIOpfm6BRP3ahmctxVsphgMdIc6p9j
   A==;
X-CSE-ConnectionGUID: V2Fj5Zy5S8qlfqE3ww3MIg==
X-CSE-MsgGUID: cit/44UZS5uhzF6uSZEbbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5394266"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5394266"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:31:11 -0800
X-CSE-ConnectionGUID: Ea4kDL4IT+yFXME/BBVtyQ==
X-CSE-MsgGUID: uaEuqXkQQwmoGdYrmN+mcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13952413"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 09:31:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:31:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 09:31:09 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.29) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 09:31:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXNmS3Q/MOJiDrZPCE9yGuu3mo3uVPoSAz52SJxQLZ9C0DrPQ5OHxKO2yyHTHlFe2k8LHufNlLlT2Jbd/YFew7kSPCBSntCj0g2Ag9WgFB2uFd74Psspq3JSM4D27QRKIh8RUDKtWeTmkeq/Yo/B/hUoGUqTZfWvJJabzllChgFj0/2C8D1ZKYe5NJ/LTz3hEtFUOrCAijN2qbWQguu5xEe8GmjuCc20ElJsvA6U8xItkr/a+8i4CIq/cHyeJFAgmrr/2mDNcECkA4nkuqyYoGMasmJWYlGWDAhTJYZ77Mgqz6TtGBWb3s88ZnKY7G8Ms/2r/YPAjfdfy/UB2hXknQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2trffhrpvDkYlry1Gt0iKYQAKlJenR6M5/rIt0/T++U=;
 b=cDWz6mAy5SDLRigPv/Tf6C/nhX6XqscEJB7IXWuEa8ntoEZhLqU5R0VUs3Eqndp6lVtu5vVmSjoRVt3H/0PWnkh3faXr1tMNsiWy9yl5b2bTBvzL1P4xxj4iUDzeBirXNupOVB2un8UJ/1MAhudkOF0jaU0x8wA7e/hv5TIm44Nhv/OjaL7/+no04sZ/RZmN2UP4mFpkFC3q8JYNeAljgfD56LM9Ex5LInnY+m45L+pj1uWcex3yfpBDlkE+orF+cCCGsHw+SbZLiSTfwB8dnujETWexEP1L1nQdDDKAOT6fobWeMvWHSL5SvwV/0ozYZZL1i4utGeox612DstI4CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by PH3PPF1BAF94C4A.namprd11.prod.outlook.com (2603:10b6:518:1::d0d) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 17:31:01 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 17:31:01 +0000
Message-ID: <5cbb180a-92a4-4c05-9622-cb70a8a7b645@intel.com>
Date: Fri, 4 Dec 2026 09:30:58 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 06/19] fs/resctrl: Introduce data structures for kernel
 mode configuration
To: "Moger, Babu" <bmoger@amd.com>, Babu Moger <babu.moger@amd.com>,
	<tony.luck@intel.com>, <ben.horgan@arm.com>, <Dave.Martin@arm.com>,
	<james.morse@arm.com>, <bp@alien8.de>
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
 <4c86fe8b1d5d5e405faa67d19b5f6a236843b093.1794437052.git.babu.moger@amd.com>
 <faebd292-992d-4405-b69d-3a122667cecf@intel.com>
 <d9c96e84-2780-411b-8c7a-b6025c06df98@amd.com>
 <450a267c-3cf8-4cca-8292-b73546d18e3a@intel.com>
 <b48e21a6-bcac-4c72-bdea-6e36082c1248@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <b48e21a6-bcac-4c72-bdea-6e36082c1248@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0235.namprd13.prod.outlook.com
 (2603:10b6:a03:2c1::30) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|PH3PPF1BAF94C4A:EE_
X-MS-Office365-Filtering-Correlation-Id: f695e967-6380-4c4a-b0cb-08df522c5d61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|4143699003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: EmKxUO15F8hBKCCufDnqB54fWqeQ8g4dU0Vk1Va+wUF58+/aEmqL2gVbLoMKaXs95IWXFQvj200aU4C1HPrZ3IfeR7A8fxxkqnQhdieBy4Xj4jPCl9iy0+YVm3QnYNLWRpbdbRyGlnJHPDGWvC9xKIvGPtHVIrkjNoYGN+0AmQIZoukOeZH5xFmG2tWG8vSEwZd2HEJfPnyEASL1k2wqvG6dhHHAZk6bzz0jDPqpQtYx5GOd4f0rEbmaheF+kHi5tTw6a/X1WWyd7/QRwdFhCa68fQCUlreN2Th8IdfbttpcEoTCnrDSqY8oxT9IRIdONYbiV2hk+85q5x4ABpArTm3c3eao0KJ9N/06qdYJn2uac2vq+HIAPM15XHuBGTLo2tUwjO/93ZcSuRDKuNHjExoqfvs5NeTziJVNSaq/2KThZ1s8BMZhT8H2F+Z3/YoMvrjkb3VY70AyTca+gaF+q7opNalv3dq3TSuB/TT/J1FSi3bZfbJ+S9mAJms186CXlnMJOmDZYL2HNZ3tkTN2YH5u+f8aDQRwJDNtOzMdl2Tc3V32mgms8duVx6Nes3e5/YaOEsubJvIgq8E54/SMLVpe6U76nEa0lEiU7vn7Moe05MktdJ6HVnoFGbI/WHfJvQihhDxP+nYRidQ/IiMIavRlJVe1y8q47Pv1g8tm/hs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3NzazZ6dS90Z2JFTUNXN2YvdVY2UkVsSjgvWis4eDhlUVVydEg1djEvUGsw?=
 =?utf-8?B?NGNFNVE3c0djNkxCcW9LbDBmeEozTlNybzllb0RDWkVvQW5NaXFJMStJQ09k?=
 =?utf-8?B?YkJGNk4xQmN0RGtiOS9QUGJ0UVJRc3daVFRuK1l6eXlVWSsrMTN6TnBRTllm?=
 =?utf-8?B?cVJmYXV3am0vK3JIUDBRMjg1dG5od0JHcjBUWU9jeDdpWW5HWWw1UEJzbHRB?=
 =?utf-8?B?anArT3B1NWZJcEZJOU5mVlVscUlJWUxtMDV3ZDB6dW1rWWNTV1EyNGE1VEJD?=
 =?utf-8?B?MGdZeTNRU0tPeFhTdXNRcE1Lc3plcFNFcW1Mem1sdkdIYlRPUEVLYW5OZEFO?=
 =?utf-8?B?Rnd1d3c3dTQ1YWtveGRSL2UrQ3FycmsreHZoOUVsYVdHeUFEMGY5ZXVldTBu?=
 =?utf-8?B?dmlPbEFuTncrSERPdjh6THVFN1RlbWFXM0FkazNYKzZKaFdTK3RDSmEwSUhL?=
 =?utf-8?B?ZXRVQ0pIQXVDakZwYTJtOHN4YWlDeVU4U3BmZ3l4cjRodGVwT3VYZ2daNGFW?=
 =?utf-8?B?NlJJTFM0QlNIVG1GcHhVbTNEOURwaHhZZkFWZXBSMUZENHh1aDFYb1pmOTU1?=
 =?utf-8?B?dk80cTVDNlRWYTZiQ0pMdDIwbE1HRHFJU2hKbUJlRTVBNDhZcXhmYUhqT3hZ?=
 =?utf-8?B?VStzajkrL2d0SlUzckhodzNNeW1rTDJWaENsVzRpdDh6NUNaenRtbGMrNmNI?=
 =?utf-8?B?Y0lWMVV4bTV2M2xGT1lJOGlDQVVZWTM4ZWxJbFpDczFoVHJzMVJ4T3NiM1FM?=
 =?utf-8?B?SVIvby9kWDhJaG1NZTFwTmNpRElJY21vV2lTTVpsY0MyaGtSeWppbEZHNnV2?=
 =?utf-8?B?ODZLSkw5NS9oTEY4Q29QZWkyQTY2RzJrc1pObGV5WDNBOWxTdXVQL05icExz?=
 =?utf-8?B?Y0txN3JWQXZRRkx5WDNncDF4OGlQa1RkcGpPNGRJajU1YXB4SzFVMU9iRmVN?=
 =?utf-8?B?V3Q1bkhuN2JZd2YrR0tuNTVMZjRhSHZGNFIrR3J1N1JCQzFTNVJqM3BIcnlk?=
 =?utf-8?B?VkxrRnlMeU1xd1RVV3VRdFR0cG5WVXNHK2pXU1hzN0xSWGxxaUNFU1ptUzRD?=
 =?utf-8?B?MHRrWWF2TmZvbG5xODlBRE5aRllDSVR2YTBMWjVkMkVCcEpQa3JvWHpHSmFo?=
 =?utf-8?B?em94K0ZQNG85b2FGRi9IUVVNTjlQQUdKeVlUR09uMlhDRytlRG44R1dFVC84?=
 =?utf-8?B?T1N4Ynl0R21wcWFYdmZpQ3pLRzBlYkZMSHZlYWh5dFlZZWY1aGViblczcktI?=
 =?utf-8?B?QmZFVklsbE9IT29FdUYrNUUyTHdBdmJQQVFsTlNLWUlWZnhJZ2VYcEtPc3o2?=
 =?utf-8?B?VUVCMWp6L1pCS3ZXdUxNdk1FeUhoV0tON05YL2R5NkJGbHVvek5SdS9WNDZ6?=
 =?utf-8?B?QXZOc1JlL3pLL1B6M0pNbTB6NEhoWkJVd2tyTXQ4UEl3a2lHTWZKaEdNalZS?=
 =?utf-8?B?T0ZoQUZ0OWFPcFFVajdJaUo0U3JDU2pPK1d4U1REMG41Sjg5WFFDT3VwdEd5?=
 =?utf-8?B?czd4TlhmTEVSbVpPRk5xMER1V0NSdlU2eElvbTlrNnYxUE1MUHR3bkUyMERE?=
 =?utf-8?B?SVF3N25TbDEvblhNM0FDbkExRHUyWmFEb0J0MFpPcnljV2xuTnhZWnhCdHdC?=
 =?utf-8?B?bVVscFRDVkJ0ZUo5R21GbkpwSTVVR2EwWkIwWURRbDdtV1hFV09DTGYvWTdy?=
 =?utf-8?B?Ui92amVBaVN5SUFZZEdESDNYTE92OE80Q0c3UE81RGxHNnpUazlyQS9ReVZt?=
 =?utf-8?B?UmVpallWbkRabkM1dldaMHVvNlFoQlRCRXpEdTdRSXR5anh2RHZHM0lZLzRD?=
 =?utf-8?B?blVLSFZXWlJyKzVGTC83cHE5TDZadW1TU1pYN2pXQ21CeTY3c0ZqY0Z2RW5Q?=
 =?utf-8?B?NUJ3cWllZGZtVFhYTGZ5b3ZNbkpUTDB3Yk9kS3J0NThVQWo0U0oxK1FkQmxZ?=
 =?utf-8?B?bUVxTWF5YkNGOUhoWjR1dkpsaG9QVlRkYVY4VVNUTEFNY3dnVFNXTlR3a1Rj?=
 =?utf-8?B?YitNWk1WMGxRa3JhNVVxT0paZUdIVzZqYnJhL2UzNU1sZTBVRURuSWordHVj?=
 =?utf-8?B?dGVheHllY0ZCQ3VSSE1UYkc0eWJ5YTNwSFRBKzZuNlhKUnNIaTY3NWN6NlRS?=
 =?utf-8?B?aXNmMkZYeitUYWtiWFJqUy9RZWhwQnJqbTA3eHlZMm9hZ1RxMXQwTit4UnVY?=
 =?utf-8?B?RlZ0RktQOG0vdVJhYTBvbXJtNnRMNnRXSDBlR0lqVm5BdHRnckM3QzBRN0Nz?=
 =?utf-8?B?TnhJZGVoZGVRVEIzajFoSUhsMmVncldtaEMxK0EzeFFHMGZDdGEyNFZyYmpJ?=
 =?utf-8?B?WDlUVlZld3lFVlp5YXVETVE3akZLOEpQV2hSRFRNK2w1YktyWkNMbkZEb2Jj?=
 =?utf-8?Q?AQIe6rvUL73MIjYw=3D?=
X-Exchange-RoutingPolicyChecked: c58AV/EgeV9AGasnbw+MOFPR4EQmJ7CQFvP79ELGWOeljnDqisq4nxc7BND81WjrWWozdhT78vF0G+qIJ7jur0VbBqbcDlnLVbTBLxmVe2HKNVsNNMW2sA4YEU2hq6y5Bbe5GaOSTQm7KQPRN8F4nJIQpXPklUxxxVqPMlNUlrA23JC7DteuEMIAs3wZTiYpTsOkSq60L96BY0Ii6R299/6sb9hoyI/spDH/Iiv9URVR/0uBtrmuc13OVqV0MDcOj0S5/lf9DhE/e8rFHNZ6ksmwd+ZTss/nmjwp6FWCNXYxUW+8ZtNF2N/4MM96KyeG01HlJFexiVUerJF0xCQJYw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f695e967-6380-4c4a-b0cb-08df522c5d61
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:31:01.0765
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aJHKQing4dN8HYV7tW+zmdlZmI3ESy8h+uXC9BF60XBfGWpoWZQWALNWRRKMmWizWfgdWyH+Wi0vWF+ei0+HITTmAqfElNfsh0XmwfDemzQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF1BAF94C4A
X-OriginatorOrg: intel.com

Hi Babu,

On 12/4/26 9:24 AM, Moger, Babu wrote:
> On 12/4/2026 10:33 AM, Reinette Chatre wrote:
>> On 12/4/26 8:21 AM, Moger, Babu wrote:
>>> On 12/1/2026 10:51 PM, Reinette Chatre wrote:
>>>> On 11/11/26 2:43 PM, Babu Moger wrote:
...
>>>>> + */
>>>>> +struct resctrl_kmode_cfg {
>>>>> +    DECLARE_BITMAP(supported, RESCTRL_NUM_KERNEL_MODES);
>>>>> +    enum resctrl_kernel_mode    active;
>>>>> +    enum kmode_state        ctrl;
>>>>> +    enum kmode_state        mon;
>>>>> +    struct rdtgroup            *rdtgrp;
>>>>
>>>> Looking ahead there is one more RESCTRL_GLOBAL_ENABLE_PER_CPU data structure:
>>>> the cpumask that tracks which online CPUs has RESCTRL_GLOBAL_ENABLE_PER_CPU
>>>> enabled. Later patch adds that to every resource group (rdtgroup::kmode_cpu_mask).
>>>>
>>>> A system may have many resource groups (num CLOSIDs x num RMIDs) and with
>>>> a large NR_CPUS a struct cpumask can get large.
>>>>
>>>> It seems wasteful to have a per-resource group struct cpumask when only
>>>> one resource group ever needs it.
>>>>
>>>> Could the RESCTRL_GLOBAL_ENABLE_PER_CPU mode properties all be together here
>>>> and also include the cpumask on which the mode is enabled?
>>>>
>>>>      * @cpu_mask:    CPUs on which %RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>>>      *        Contains only online CPUs. Empty while
>>>>      *        %RESCTRL_GLOBAL_ENABLE_PER_CPU is not active.
>>>>
>>>
>>> Yes, this can be done. However, it changes a few other aspects of the implementation as well.
>>>
>>> With this approach, we would no longer need:
>>>
>>> Patch 11: Add support for hidden resource group files
>>> Patch 17: Control visibility of global per-CPU kernel mode group files
>>
>> Why? Moving the CPU mask to struct resctrl_kmode_cfg only changes how resctrl stores
>> the data, not how it is exposed to user space. The data continues to be unique
>> to the resource group associated with RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode. Only
>> the resource group assigned to the active RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode
>> should have kmode_cpus and kmode_cpus_list visible and when the user accesses
>> those files resctrl will show/write resctrl_kmode_cfg::cpu_mask.
>>
>>>
>>> The remaining challenge is finding a clean way to display the CPU mask when RESCTRL_GLOBAL_ENABLE_PER_CPU is enabled.
>>>
>>> What are your thoughts on handling that?
>> I do not expect any changes to how this data is exposed to user space.
>>
>> The problem is not clear to me. Could you please elaborate?
>>
>>
> 
> My bad.
> 
> My mistake.
> 
> We are still planning to add the files "kmode_cpus" and "kmode_cpus_list" to each group when the group is created.
> The visibility handling remains unchanged and will continue to work as implemented in this series.
> 
> The data representing these files has been moved from struct rdtgroup to struct resctrl_kmode_cfg.
> 
> Sorry for the confusion.
No problem. The suggestions are intended to simplify this implementation while
making it more robust. No major changes are intended as this work nears completion.

Reinette

