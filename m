Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937198;
	b=5crtbL/R3u+8X2Bv5lUvXHS2skw3oOsJNeH1KSyXJ2O2i1gs3d2c7nCLLfkESQ/pOHJW
	 H/QTpeAL4dM0ckKRXGgNnsLmpxqqVQrCkUzIE2xUc6kJnVRcw4h8avLquNk0rM6jSW9MJ
	 3mqdDgrFAvFjmZBZqWqdPPtNQiMIaxfd6M1s2h1CTQafB29XAcfdu92wl8DO0Rc9/qxR/
	 zaNrOOGBLQZSF7chFaA17gfn5RVMtLT6kkeBfZHY5eaAqXVjpQyTO/JDclJ8A/jgLOagK
	 ZlSgTrnHa1OqHPVpKYF1w8G570h6ZwKCWQ8qzzUDA9RQ6Ed6lqRKIaF2M+lnkNVqqRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937198;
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
	bh=29tP/EI/gWGZkhHqdgqaRIoouHBVidDqlYHMFYbCfLU=;
	b=bvebvHsj4AGbp6xrmSuFPe4Mvgjj+2ufbb1Ufwm4+7V62gYFJljjjO3WW1g/Qx45WhsG
	 /tkotsfN/+H7tu6AeyshBAiXs9FwJaADaeRmDECXVlEONqfrXie4zx0X1MRvD/MRxvHdX
	 rqSlD8mpIyDQp0j4fwKRJG9gPIA4dqo1Rn65oQ1rN/zRDPWAA5AmzVO73GMj1WnpQJ3zt
	 YOyXBbDkjsE/797RuRlxwl29BGvjXP4iFmON47XazWMgSf4e41AgzP+q5Ili2FZHuLikh
	 UyXS1+BIqFV7QlkWdzq4it58Y07Q6yBbAPgyDbXaBKtz5k/2NUAwhcQQ3bDNjbdeQBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3x5Vtkf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF38606A31A;
	Thu, 10 Dec 2026 21:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a3x5Vtkf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796937198; x=1828473198;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=29tP/EI/gWGZkhHqdgqaRIoouHBVidDqlYHMFYbCfLU=;
  b=a3x5VtkfMXrl+k3fsjrsge+QJrOY18iET+80dz+/LM+QWfccvMtzx4py
   BgT8DBGy6Zt1+BvIipNUi5hpg9vxPpLZolQ0GHq14Vj2EyRoOa2tzrYas
   jxBDDDQqItpJwGNCHm01iU4vWJ7jfg4A8qzzWNgwOTIUuFKYjpEb25WAd
   6xVyhQvF00ztitbMRjwyPtS+ON/7ABj3rW2XfytOxTWSiCqjf5fhcddrB
   nMDdJwT+3/XdJfbAd4BGl6PK5/zJ13O/ZJpn5KHalJyBeILHjewF8e6Ll
   1Q+jISuUL6B6SRij5Wcu6UZR2SEyXiDBXUYcIwLhlWBi9DJRGKcALWxsT
   A==;
X-CSE-ConnectionGUID: DfQdb0klTYKwehCHqNBQUQ==
X-CSE-MsgGUID: BQ4OKs7xTw2kOVltVtVzxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5969966"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5969966"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 13:13:17 -0800
X-CSE-ConnectionGUID: iFa+fW25QyCNvfCEHBcDzg==
X-CSE-MsgGUID: IHo270xAQRe8A9LMA6xsqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17337366"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 13:13:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 13:13:16 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 13:13:16 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.15) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 13:13:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SXEcRc+pUMUtsSq7Vg+3HLjw+zFRn7bqnKkAMy393jn8VqI/Ur3mt8R14J20fdhwamyH4jbHXtl7bADDothRNMjTUEuhJ1K+bASB3ozVUIoLmEBz5Bv2tbuywGpdtgAXigpBYYbj60ZhpEp8OnRsI5xsc0ye5jZ23wnQHFOAA2luHrKPZkn1PjeZ+hVJq0oTWhDClCn9AeGWRqWvLoAy825RhgrJE/jP/qlnfJ9VfF0lvKSlm3JJF2m9tYVBmgfNJIHHf4FpmiiVVeCVbNekDc8hjhO1eBqI3i+p5//Klvv9Dvopr5ad/APymeCxjzdSoRmBnJpumn4Hlxw7MfUuAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=29tP/EI/gWGZkhHqdgqaRIoouHBVidDqlYHMFYbCfLU=;
 b=V/kCzBB6Fpw1obbAfaQjy3yDO5C50S5Utz8lgJ/Cd9wi1LYuYPIm2V5t8/v88yop9agvrkDSrAG/3nXpmp9l8poJevVaAgf4sxoOctkpCSqzhl7/0GW1pIa4KzGzgozzmvuQMJd6Pnr26OokXBK2w6hHgUVvZCtZMkGsQkp5Bvl341Cm7mT0lsu1ykIyOpn0AvekP9e/WaJTxb0XV5Hbi3BgOoxHA1TxOuC+kP9Z9dcjCxwVpTmOrlyUG84nnYVQHsnw7Khtuh30LGxI459wx40UrkbL97jdhxg00O5hmgwXJXFYIynzBo0AtIi7M31zATSQ3yYVTqxw4mrkhfvfKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com (2603:10b6:a03:56e::20)
 by PH0PR11MB5925.namprd11.prod.outlook.com (2603:10b6:510:143::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 21:13:12 +0000
Received: from SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c]) by SJ2PR11MB8451.namprd11.prod.outlook.com
 ([fe80::7d5f:b2ba:92d4:5f3c%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 21:13:12 +0000
Message-ID: <e96e1df5-8ecc-4901-a801-d753aea488d2@intel.com>
Date: Thu, 10 Dec 2026 13:13:10 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: amd-xgbe: wire up MII ioctl support via phylib
To: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>,
	<netdev@vger.kernel.org>
CC: Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, "Eric
 Dumazet" <edumazet@kernel.org>, "David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>, <linux-kernel@vger.kernel.org>,
	<prashanthkumar.k.r@amd.com>, Ajit Kumar <Ajit.Kumar@amd.com>
References: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
From: Jacob Keller <jacob.e.keller@intel.com>
Content-Language: en-US
In-Reply-To: <20261209054927.969649-1-SarathBabuNaidu.Gaddam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0359.namprd03.prod.outlook.com
 (2603:10b6:303:dc::34) To SJ2PR11MB8451.namprd11.prod.outlook.com
 (2603:10b6:a03:56e::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8451:EE_|PH0PR11MB5925:EE_
X-MS-Office365-Filtering-Correlation-Id: 13990a9c-470b-4eec-2d74-08df570265ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|7416014|366016|1800799024|376014|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|56012099006|261102123227099003|11063799006|10067099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: p+Q/6eboBtPc14heu4TBhMjHe6vsYbJV9ddAZVJi4q2b7is9pruwyibCAGxRsrovlRIPojlIFwWUBD1iPkl4Skyx/qhzPpLYGljG51aoAnqoqytwNuop6RiuB0mgIAes2/xBU09M/vH3HdiZsPTjoANb1Uy3ls9F28CSroCx9P8d6bswnFB7D7nXXyqlDAKt+Wy4+j4IQrzlqxIpyw6NsPvL2AJj2O0FGoJvdfNUyydrqf/fWDewGCGkEneszlb136aSSd+d0Fx3hhNIB4kSUOkV0LteahX3Wg4j1RrPFiVTet5YxZbB4+subr/3dEUuQTjbhxRt1n/9GtiOo5FHUrsRccdPIJiCanS0n5YughVX0a6hofIAUPyAzq16AT/vkr9boa/gIjdfAf3ns8y6kCeKBHhMFSOdtPpzv+fGyhVHG2EJQ2qTQ6enbTHyTbTW+aSxv8WJsM31hNAEmPb6WofI6/8n1G4ibFJmTGoDGOOnZ+nnBGNFC4+OSLcvCKdU5+TpiS9JnA0V6MA3uZ/+w03V5Tu6+S6GGFwQdj86tkJHedhyakRLG8aRgB+LRU4HDzbUZjnjBdjV1k/OCiMzhBx7ZNS/huL2MOb8K+xL9AAnMlpw07fQnlLFQhKqQXR6HMrNL3MdBL+pWPOQv7c1StTQ4lNUaWbFluIHUMEwUV4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8451.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(1800799024)(376014)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(56012099006)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VityTE5xY2FDQUJzRmFXcXdVL01PMjdLUkpjNUhndnpvRlBPUVdiTHVudzc3?=
 =?utf-8?B?dFRzR1A0ZGQxV1dKYXU2M3VKZCtYWkdrOTVxOHlVMFM4b3ZBaUNTc3R0UUti?=
 =?utf-8?B?WXVER3NTeGwwcWJjTDY5VU15MkI5ekF1Y05ZM29jMzBTa0pQVXV5UkpMVnVQ?=
 =?utf-8?B?UjRlY1pxSWpBd0F5UjhVcmlHYmVoQm1yb0lSakoyQ2k3ZlpoRVI5NGNZQUMw?=
 =?utf-8?B?SGY3SmpUVy81ZVEwYTdzbWFqV1JwSDZNYUczdFROc3RQMEJsaFNDSmx5UUpL?=
 =?utf-8?B?cXBXazB2anNoM3VrUkkyY0gvZTZpU3JXZUxqTTNFd1lCZTVpNlNydVdzcHRa?=
 =?utf-8?B?KzdrdVM0KzRCNEFha0FwbGVId3AyK0dvU1JLSDhWZTVEbUcveEluNUphNHB4?=
 =?utf-8?B?eWFZdXpZZ2lwS3JMenY0L1AvTUozZEhHb2lieHJGOXpKRVNxREtlMGgxQVVR?=
 =?utf-8?B?T2xZMkNZeDJBek55Nld6UlJ2aFNsVW1QNDhGS0hFUTVzK1Y0T05tZjdiSUh6?=
 =?utf-8?B?bmJhQ3JzNkpqWmozR05mTEVURis0NUxsZ24zcXd0VENkVkhGY0x5bUpuNmwv?=
 =?utf-8?B?cFc1N29YVnAzV2dPUGNXV1hxQldXYkliVmRZUXNtR2hISWNOd3MrcVFWNE15?=
 =?utf-8?B?V3JlUlViRE0ybGV3amdvWXFKQkNweThBT2hNMTJHQy8rdVZaMTRaMzFTL0lt?=
 =?utf-8?B?WnNmS2l6Z1VhVUZ4a1d5SGJNaGxnaW1leU9KREZZT3RJSGRQeXdteFBGYnBR?=
 =?utf-8?B?MVRheVJsVWozaC9WYTZjQnpXOVliTUNxUXZtYU5WMUNkRFQrWGRQa3ZkQmhF?=
 =?utf-8?B?WXlrQVhpNGtEV0RyaWRycVIwdlpVdURPS2NCM1I1bjdyUHRTV0V3K0haUW1B?=
 =?utf-8?B?VXhZVzlMbW00WGVIeVIycENhcGRKNW5Db0xLekFFTkVYNGdCcEM4am11K0tx?=
 =?utf-8?B?cmFiYUVGaEtNT0I4QUMyNFRreHJ5dU5nQi8wV1hNRkJiSU9XZmR3M095bkI4?=
 =?utf-8?B?OEtWSEJUR1U4RVE3L2xXcW5uUjFjYUFHcndjcHFScnJhRDlldURmSWovWkhs?=
 =?utf-8?B?YU1EbForaGJqaWl3ek1tVWxmUU5LTmJwTU13RlQ2NUtrSzYwbkh1eWhtQVV5?=
 =?utf-8?B?S3d5R0gvS0J2WS9xcWxYdCtTU1VQb2o5QzNHWGJDMWZCcFdzSmlmL1RDR1R4?=
 =?utf-8?B?SFZPV3V5dVUrOVFCbmY5T0ZqeExSVzYrTDlGR1E1R3djcHRjSkVHemJTS01m?=
 =?utf-8?B?N2RFbkdGVjB6VU4zVnVqRFp3dUFQVzJua2JWZGN6K1NnVUd1OWQ2M0NZL0NH?=
 =?utf-8?B?ajM3czNvK1BQYUJSZ25SMTJ3bnR5ZnZOQk8vTGdTaDdKZjhkbmVmcHYxSGo3?=
 =?utf-8?B?ZWpOdHJZaDF3TGVnTjlFU25LZDd6MzVLRFUvYTYxVzFtOU41WE1yUm9YMmkr?=
 =?utf-8?B?VEZHTWpQb0hYWGxqK2JBeDdmWmpZT3k5MmwzVVU5ZzdybS9wWDNOWk12SHJp?=
 =?utf-8?B?ek5ZQ0xDR3FEVzRJSUxsaHF0ZjhLRFo4UlBZVkFQZzhveStCZVQyNW5kclM3?=
 =?utf-8?B?OVNTZGhsaWZjMUZhMU5PQ1lXcTI2SHZ6ZktvZHFqNURMNXlXYVZ4cVQwbGha?=
 =?utf-8?B?d3hLZ3MyQTJibGVnQTBRYllKZjJpQTBEcXdCUzZDUlpwb3NqNXJQcHJLZUxG?=
 =?utf-8?B?WmJ6dEdYUzNlVjkrR2V2VWhGWk9ITDZmY1BGUG1aVnlrNXdBaE55T2xaT1dh?=
 =?utf-8?B?UkJsU2EvYXRodXNOT1M4RzVOTjN1RVcyR004QUVhNGwxcDAvTThZeEFrekZt?=
 =?utf-8?B?Rm9PT1NMVGNhTCs1ZnBtT3llT0dGL2hoTUJuN2ZQKzZtSWJ5U3EzUEdDRFBX?=
 =?utf-8?B?VnJwZm1CRGdFV1hXbHhtOEQwSUFoVXJPeUJ3Nm5ob3dXQ3lHM2Z5WGY5L29G?=
 =?utf-8?B?R0RrYzgwSDRjcW0yeVpsRXh6aFdteUNtblRFRmJTK2RscVRzSDhyOUxmZE5o?=
 =?utf-8?B?Qmd5T0JIck9qbkRnYUYyMjhOY1FPdUQ3WGtUdDl3SnVyRU9nVzBOb1JVWEFx?=
 =?utf-8?B?d2dVVmovb1V6M3ExVy96QTJjYjBpUUhOVzJhbzhQL1NmM1ZlRnBFdU1JelJ3?=
 =?utf-8?B?SnFNMDdGSi9LTlhSTVExRW50cnorZFluNDZuTU55aUJGYnAydTlRYW1uUTlW?=
 =?utf-8?B?VTNvNHJXd2QveS9YMXJaWGdMam15V2thaW1FdEtlVWRZcDFMVmhBZ2JTdFJQ?=
 =?utf-8?B?N2lTdEdqUjJwcVFpdTdTY0I5L0xVQzFjVnhBMENJVG9tVGdxOEpCaGJETkJR?=
 =?utf-8?B?QjVadjBpM0dOUmtocUkvTTNPeGVBY2VydmlQcXNGZmtKNFRndXM5T0Z0RnVH?=
 =?utf-8?Q?dmTFlWalHxcBA1LM=3D?=
X-Exchange-RoutingPolicyChecked: lRXTO7AUJK1+ChlaE4nwA0QHEuBYtqr4rqGujNfByybqtCNgbDeaocV9J1JTT4WyIkhLO2yXTcqQx5WL4+ITbVMBjes+N2a5RhmCQ0FVF8ya7Riybkm6DFWXqz4GFkIII/sAKuAvWYttwFQJsCqk5n3XO+PrqTwM1R/QwDPEAKOgjBRW7f4LP/CguMiCZWoc1dXN11bT6sGIWKpVkgbS5bpUSupnL/J1dp8kxKronSUrrnxlcpK+XeKorRwsdsw0laedJOwJUsC9LO4p31MtO9KVjbbUWLWP9oHeJiHQvZhRWMjKZMKxmXPmWaak8qFkYrc+gxsI9K5L4XMyA4/uxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 13990a9c-470b-4eec-2d74-08df570265ab
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8451.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:13:12.0786
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: r+XiQXr5iQWAQsQN25vOOia5xzAWZrRpSl5it47sk8ixoU4RBpzpg2VzR3yB7uQrw7GpmAPB8LNaIQOCmUAYFUcubsZqE1W1W80QA/Up/Fk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5925
X-OriginatorOrg: intel.com

On 12/8/2026 9:49 PM, Sarath Babu Naidu Gaddam wrote:
> From: Ajit Kumar <Ajit.Kumar@amd.com>
> 
> amd-xgbe does not implement ndo_eth_ioctl, so userspace tools that use
> the standard MII ioctls (SIOCGMIIPHY/SIOCGMIIREG/SIOCSMIIREG), such as
> mii-tool and phytool, fail with -EOPNOTSUPP:
> 
>   # mii-tool -v enp226s0f3
>   SIOCGMIIPHY on 'enp226s0f3' failed: Operation not supported
> 
> When an external PHY is used (xgbe-phy-v2.c), it is attached through
> phy_attach_direct(), which already sets netdev->phydev. Point
> ndo_eth_ioctl at phy_do_ioctl_running() so the MII ioctls are passed to
> that PHY through phy_mii_ioctl(). No new driver state is needed.
> 
> Interfaces without a phylib-managed PHY, such as those using the
> internal PCS/PMA, have no phy_device attached, so the ioctls now fail
> with -ENODEV instead of -EOPNOTSUPP.
> 

Could the change in error impact any tool or user? I'd guess no, though
an individual user might interpret "no such device" slightly differently
than "operation is not supported".

Still, good to support the ioctls properly, and I don't think it makes
sense to wrap phy_do_ioctl_running just because it doesn't report
-EOPNOTSUPP.

Reviewed-by: Jacob Keller <jacob.e.keller@intel.com>

> Tested with mii-tool on an interface with an external PHY:
> 
>   # mii-tool -v enp226s0f3
>   enp226s0f3: negotiated 100baseTx-FD, link ok
>     product info: vendor 00:0a:c2 or 00:50:43, model 29 rev 1
>     basic mode:   autonegotiation enabled
>     basic status: autonegotiation complete, link ok
> 
> Signed-off-by: Ajit Kumar <Ajit.Kumar@amd.com>
> Signed-off-by: Sarath Babu Naidu Gaddam <SarathBabuNaidu.Gaddam@amd.com>
> ---
>  drivers/net/ethernet/amd/xgbe/xgbe-drv.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> index 2d6d00e3689b..281ab5be2c76 100644
> --- a/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> +++ b/drivers/net/ethernet/amd/xgbe/xgbe-drv.c
> @@ -2053,6 +2053,7 @@ static const struct net_device_ops xgbe_netdev_ops = {
>  	.ndo_fix_features	= xgbe_fix_features,
>  	.ndo_set_features	= xgbe_set_features,
>  	.ndo_features_check	= xgbe_features_check,
> +	.ndo_eth_ioctl		= phy_do_ioctl_running,
>  	.ndo_hwtstamp_get	= xgbe_get_hwtstamp_settings,
>  	.ndo_hwtstamp_set	= xgbe_set_hwtstamp_settings,
>  };

