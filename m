Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796265061;
	b=FrOlJT+Qtavk3hw0Ke93c5Ez98OCI7WFz/+cOQWLIV0Xv+n7KEXDxo8OZtbatEmfEWEa
	 9+25mW6KbN4iWAn3KgHt7X90AsMpMdsvXVztR7CC5dJG3KsedqzXvtY00hTXnd1PuNgT4
	 aYK5DOfhj8+dxDcgu8F5Oa/2PX8iQ/JyxJkKYRuK7roD3gu3hfKn4IMAaUJmxq5dJIFbq
	 HpuBam2rw3TD3n0Ibs6NfhD7KJUncQ4MvH5BAgFJO8NffBvPKPw5Qb1MJmsOZDZ/zhcbY
	 RUuKIqwtqDWhOMu+zaXRPyCCZLJ/SGSPKTpW4DshG0URcr3unPpCoLFt6PBHhfymYKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265061;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Content-Type:Content-Disposition:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=PetFlkihOUxyUhHqC/Jj3blauULRhB5cWf9m9pt4klA=;
	b=F6t/o96+5kvK3LPMr/6n3QGnBXDIdhU7+JOTzcC4xM8/y8IQ2jTUPV//FDuYlTxyNXVt
	 /5mLmTkbFBjR1cTOhlVGHdfEqwMpTerd2MXpqCD+dJSANuY5w6sdENzvLMdQ/L4quQiXr
	 zvK2v6jK7KTr1qUpxUdMNjbHUgz3IUmlOijHRKf3A3rzcXPa8iyPBtFxqeEi5AUyR5lv4
	 Si6Ls0pTd7oGT7ArHw4StOVfqAswiDhJ/Alt3a4ZK6S6/+9/DA4ZLH4I7DmUajBY8y70M
	 LAMg5gQKoaZSdrqCslKqLukR2VsVBKjU89CXHerUwG9BwrzGyyyl5VrOWcZ2BIuZ9dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJkZrxuI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9B7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9B7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJkZrxuI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265060; x=1827801060;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=PetFlkihOUxyUhHqC/Jj3blauULRhB5cWf9m9pt4klA=;
  b=LJkZrxuIXgIU+akmqsHuApOjweOgpOn2da6g2pPmV2ZKqFiXVQBIeTEX
   SvXk8Wp0F0sxmipqpmP0QKVU6hMIMAPh3SwIn4bTXVuXTgknDx1F7wml0
   y4Ej20Ty2LldwwAdKTBok25q7yI/5IYXJu+HtonnjDMTipqJpF5wEkcGD
   LnekKHim8nJGM/8ftOcu6cyB7o6+YlOkJ1ZKvQx7QGrgKxb7q0OYPh9n6
   PpeCa6R2iK32Q82HDNGrsufkxVkSbHWW8FWQNP6qVl2MHsqKLsJ5DJnN+
   SnM+7lUvSEbu99W9tCJSc1/6z/f1tsLMzlBpV86Kwhns85WLsP+x5Askh
   Q==;
X-CSE-ConnectionGUID: v8OAy/uWQLqJ6AsWwpNCyg==
X-CSE-MsgGUID: Do+3ns6uRt2psbI7iwLq/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5126985"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5126985"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:31:00 -0800
X-CSE-ConnectionGUID: n0Bjkf2RQWChgTJiQ+QLpw==
X-CSE-MsgGUID: tuzV52xJR2Ghl54RaCQXxw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13781223"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:30:58 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:30:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:30:57 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.57) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:30:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dE7lcbds9b8eBjuWJIrjGn5d7h45Jk0Z4b9ItC1vGuo1yRHyDXS51++MvKRDCyfTk2BTBf3/ThmlzDn/t66+dwG2IFTfE+86jiwJtXaASnHcMpI7u8YXR76iYbZhxE52qZD9pTWGEGFhl3gJGj6+hGknK7xGGbH1rB+fUQUfHTrL6O3Z5P/ZXH8ybkwJ2LVnetn8O7EBz8zex46dA14Nta+02nPOg8EcAO+ycoLqIzkhImlc4slFTsfmiCFvbJhTfxAghekm+tKrkjKEcjPpUvqxfiGre13kWtB5uG8iDf64nb1yhvsBT6dBwH56ZamveV04KYYs2TT7tBhv2vcI9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PetFlkihOUxyUhHqC/Jj3blauULRhB5cWf9m9pt4klA=;
 b=LlfmKoMPnXFSmLW2Un+EaN4BdSNP7o7QXwwqqF93n1xzXEhyuEBZErXUyLRlBYkM3nhfoy1xYPtsQRa9H5tDMFbKErE1xLSBZspbQ5Sm54vM75V2JEBbYKYgGEpJUWLY09g8wLawVvZ3pWDPhDLOlYk9Qy2Bl9egx3flqgyNUHAtZ0kWNNA9p8DTfuD941v37KXRHCF6xPNwrKwtsRDvngTKw6Gfl04JMWdTEgbaFk5xE4EzmA1DpHY3V4QCqTXP6M+haP6yiXdaBe+VqKuRHRvpxzUNT7PZJ3J2H2HCpGDd2zlryV3FBQd7obV4pAEPu2moLj7qZKEV4Kd1E77p3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 02:30:48 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:30:47 +0000
Date: Thu, 3 Dec 2026 10:30:39 +0800
From: kernel test robot <lkp@intel.com>
To: Paolo Bonzini <pbonzini@redhat.com>
CC: <oe-kbuild-all@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: arch/x86/kvm/mmu/mmu.c:5596:82: sparse: warning: cast truncates bits
 from constant value (ffff5555 becomes 5555)
Message-ID: <axDUTy6SM12//ke3@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SI2PR01CA0044.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::8) To DS6PR11MB362586.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|CO1PR11MB4867:EE_
X-MS-Office365-Filtering-Correlation-Id: ba923577-7e1e-469f-c23a-08df50e570a1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021135927099003|261021121427099003|261022075727099003|261102123227099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 3RiZkQ4whwhCIaTd4YLaaikN3YNfW3J0g8KKesoctYkeMkRHfxMxv8EvtETvUGb2HFlzPu/cjhxREr3NGpAmFPqygB0z1OwrasVRPBUdLCVgb1qLqIC0MoKC1jfmawA5DXT8bMW+SW21fVg4uKWAJYpPARXoyzDbVXNB0Jh/ROA+nU4VTuQEX9CojMi63QlX9BV+EtJfkcYrvcCTzCNig3QS4eP2RyaEhyl/m06WyfKJ/tsO0BdTMmjG3sYWQd8yX6HYIw+t1XIrpvycM8i6PgCXAtFl00I6p2WEEmG8balgn/CIR4jXJXHCsxlTU8G6QNH2/liY2Mhp/b7+dmzOFjfVsZc8gDwRLD7VrFfqp/gSdOs/JHBeUU3j2mroMM9/WsUC7wzogMu0nLkuyCvjfKJUCQUHq7lfVQS9LnAv9lrv8PvGAUWYmo0mUdKkkMUXPUaD4wTh7zhgrooa5YejrAuobEmgOt3iGBVXyEGwctVZTP/Z/15YxM7muca6xDGOR1BM+urZ9uBuQb+ObGgEB6im4ADW/3MoIJDUvkYu59U1o7jiOKS2Z2HrHaLl8oWAUax7fD6S6nb6g1e2obBYaCmd2Ict7P1sNhsXF44AmFikKDdzDrUCLJyeLvK3WVO0
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?VcgTx+6yAgiTiiuuKPdHycCw/h2xuHsMF6E7bgE9kbwFBYX+fmy6J8EwoDR/?=
 =?us-ascii?Q?75SZljyt5JQZX6LiY1XYKnwRvJAHUEl7OQYkhO0UjMa9F7tfR0WOj8wX++Ui?=
 =?us-ascii?Q?19XdXXjpxeG/jWse76YhbIMpuYIoueI8U1XptA/jS+KoKAe5P8vLGDU8YQsT?=
 =?us-ascii?Q?yPDYQpWpeWcosHEvZvObLdluR3IdivpwG5u3d0wxrFLTZMBOD6AuHfvt1Hvh?=
 =?us-ascii?Q?OPM8k1YWxPoLcICbMoAEfoc54ljZQVRFeckN66gRXtsNcFNybc/6wujFXq5L?=
 =?us-ascii?Q?UAs3wHgYkPKaed2b9aCljQOfN+bIcGUeynkr2AB7EZVBJu7CaaV6LLwo8n0n?=
 =?us-ascii?Q?1ujuyTEaw32JxaR+9j5T+Ef7BF5gVD7QnEAYMhcx3CXiR5/bZNQmKQRY23KK?=
 =?us-ascii?Q?QUxZy+abKUy9XVVb2Fl2l1Rb1mJwGTEcCfOFjxFpRzUiNCLC+S5McLOsmtup?=
 =?us-ascii?Q?AP4UBQgQCb9BK5mRFzLkK8TAI8SoLO5FqmHtizSHiC4EAQb3zVexr4iUhvff?=
 =?us-ascii?Q?6lJPaQClq+3YIRZ0ali8U+1Tf8g6l2LQ+QPTywqwl/hQCjhYFPB6RJjjjamJ?=
 =?us-ascii?Q?n/OppiZFFy4HARtTHfC5Ws+f3FhlLCKM7ricQOnEc3W1C2EZRD+yp5a3ZQl1?=
 =?us-ascii?Q?OpFfVvtbWAJhM8alx1Y7+eAxPKxD5OZLH6/1ah33eDMWmukO7VDTkcbFSUvd?=
 =?us-ascii?Q?9hXb1d5e0RkkfmTVhFQKntJkoA7wbHO2WhBUZfUr17yrZHMHpV0ap+WP0OuI?=
 =?us-ascii?Q?oN/oiO3veLrfUwMtxsn3wIXXh4nBFobJuJHQSr77ar69C9RPDpSr/LNQdWx8?=
 =?us-ascii?Q?yc1jUakkAYXNLVs/i7YTKRATqPARqVnwsGTCmbZ+ywHpllpOvX+OafMDMt5h?=
 =?us-ascii?Q?krs7fmLjJUjyCepETSPF47PlpUUhE20gqg8hJ5NZ/blDBRO0JbEZivs3MZWQ?=
 =?us-ascii?Q?KTuHrpAofOkfQKK2GV5Ew7y1rIPf9BXLX7dmPmEO82GPDrKLpRUn28+fTpD9?=
 =?us-ascii?Q?Ayr32kJgky97rmb94CPiKX1/cj43IpOPJo3IaGa4FbUvoSLuEMGVn7/r/2b0?=
 =?us-ascii?Q?5o0WOkgDOVRmI+1Nivk2GN/SOCSjXE7TmasPxOvFQFfbKokP4RnMOUHKChIe?=
 =?us-ascii?Q?ko5o4Zsj4UkPiIKS3gYik9/LcT18MsbgUjdLRoz4NnUb/OLOQretLJWIefDR?=
 =?us-ascii?Q?oERLdiJjrW7v96irTFSmmmqhbKqUP6N/xjCrV85n1SXoxX+fy9hkE1J/oAXn?=
 =?us-ascii?Q?TTlkanqjKklY/eAEPXqSPrlHMwhjl+LsSIrgOHfJsPHwQWXKcF3gESrPXhSL?=
 =?us-ascii?Q?5rv7s6caT++B0oKVVT/po6ELLCACO8A/ybkiMSDTLqzRPID9zIrhBu3lc2BR?=
 =?us-ascii?Q?/8uHGJUFhpt3iHYlucQ+TIoRBU9TtDtbTOhM+uzZ4U0bT2PL6TVu0bvKmHN0?=
 =?us-ascii?Q?PaGx8sF0dxQ5Ft0CX41BhdTN8UTe8+3VUOl2LLjboJrfGCpCf2bUg5ysfN55?=
 =?us-ascii?Q?vV587kbrYhieTl5MvkwmPuTd6CWmRP2ckWhjrC6gP82nSxO+yHj9nT0USsu8?=
 =?us-ascii?Q?qe/fM4Jjn6O169m43cf8bFzsacp8nb953Wdt62nd32ckJPoa9VFj2c5VpCmm?=
 =?us-ascii?Q?WxPuHkH9DjBULRWa+jHEOzNcV0dLeELXyZJuVXzuy1ERu4qKWV1iZHftwh1n?=
 =?us-ascii?Q?HXGmXVhO5z6SWf2yyZFgl11upUc3s+8LRgI7uMY7L7wvppuSuUih3bt3LrOk?=
 =?us-ascii?Q?W/xHnf8C7A=3D=3D?=
X-Exchange-RoutingPolicyChecked: YbhreY9r7y9DGpDeKSQYIHmevkDzeaN3LumaQ2aMepdCL8v3wTg9bVDD0Qgsqoton6lZNSqFD2UpCU00mAZtYYi5aXExh6oVH1D83tLIU0i6/OnumJ+qheR/eiZ3uI/l3THUvZGGAA4OBwIr7DzHfdiIzct48id3H0ya4eklqIZ67F1q8c0OLba0cHWMEB3TN38pgziHje7TQhozs2UUhU/viOl4rzlP+Xf+SeQE8mI+yeQAe/ZV2HNJSO6MbOeJJC8KNn11B/Y2JfAkdIzN5Yd32conMND9pBJY7lptni6G/vTSbud7YPCPtF1tYTTJibHHafpto3WqqQxvBBGVCw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ba923577-7e1e-469f-c23a-08df50e570a1
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:30:47.8312
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FnVLopiXigxYu0F9kGfCe6ccZKNiYFW6zjiH11nGu7lmYfulqgmcbaKk258pOuR+GgKQCT+6tW6NzaYzBVO5Nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: a8827c19614629ee51f2355ceeea36b96d77eb60 KVM: x86/mmu: introduce ACC_READ_MASK
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202153332.LLx12H5C-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202153332.LLx12H5C-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a8827c196146 ("KVM: x86/mmu: introduce ACC_READ_MASK")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202153332.LLx12H5C-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/x86/kvm/mmu/mmu.c: note: in included file:
   arch/x86/kvm/mmu/paging_tmpl.h:106:24: sparse: warning: cast truncates bits from constant value (ffffffffff000 becomes fffff000)
   arch/x86/kvm/mmu/paging_tmpl.h:440:24: sparse: warning: cast truncates bits from constant value (ffffffffff000 becomes fffff000)
>> arch/x86/kvm/mmu/mmu.c:5596:82: sparse: warning: cast truncates bits from constant value (ffff5555 becomes 5555)
>> arch/x86/kvm/mmu/mmu.c:5598:59: sparse: warning: cast truncates bits from constant value (ffff3333 becomes 3333)
>> arch/x86/kvm/mmu/mmu.c:5607:63: sparse: warning: cast truncates bits from constant value (ffff00ff becomes ff)
>> arch/x86/kvm/mmu/mmu.c:5614:62: sparse: warning: cast truncates bits from constant value (ffff0f0f becomes f0f)
   arch/x86/kvm/mmu/mmu.c:5617:72: sparse: warning: cast truncates bits from constant value (ffff00ff becomes ff)

vim +5596 arch/x86/kvm/mmu/mmu.c

c258b62b264fdc4 arch/x86/kvm/mmu.c     Xiao Guangrong      2015-08-05  5531  
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5532  /*
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5533   * Build a mask with all combinations of PTE access rights that
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5534   * include the given access bit.  The mask can be queried with
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5535   * "mask & (1 << access)", where access is a combination of
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5536   * ACC_* bits.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5537   *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5538   * By mixing and matching multiple masks returned by ACC_BITS_MASK,
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5539   * update_permission_bitmask() builds what is effectively a
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5540   * two-dimensional array of bools.  The second dimension is
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5541   * provided by individual bits of permissions[pfec >> 1], and
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5542   * logical &, | and ~ operations operate on all the 16 possible
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5543   * combinations of ACC_* bits.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5544   */
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5545  #define ACC_BITS_MASK(access) \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5546  	((1 & (access) ? 1 << 1 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5547  	 (2 & (access) ? 1 << 2 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5548  	 (3 & (access) ? 1 << 3 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5549  	 (4 & (access) ? 1 << 4 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5550  	 (5 & (access) ? 1 << 5 : 0) | \
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5551  	 (6 & (access) ? 1 << 6 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5552  	 (7 & (access) ? 1 << 7 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5553  	 (8 & (access) ? 1 << 8 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5554  	 (9 & (access) ? 1 << 9 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5555  	 (10 & (access) ? 1 << 10 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5556  	 (11 & (access) ? 1 << 11 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5557  	 (12 & (access) ? 1 << 12 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5558  	 (13 & (access) ? 1 << 13 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5559  	 (14 & (access) ? 1 << 14 : 0) | \
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5560  	 (15 & (access) ? 1 << 15 : 0))
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5561  
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5562  static void update_permission_bitmask(struct kvm_mmu *mmu, bool ept)
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5563  {
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5564  	unsigned index;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5565  
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5566  	const u16 x = ACC_BITS_MASK(ACC_EXEC_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5567  	const u16 w = ACC_BITS_MASK(ACC_WRITE_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5568  	const u16 r = ACC_BITS_MASK(ACC_READ_MASK);
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5569  
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5570  	bool cr4_smep = is_cr4_smep(mmu);
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5571  	bool cr4_smap = is_cr4_smap(mmu);
c596f1470ab7adb arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5572  	bool cr0_wp = is_cr0_wp(mmu);
90599c280123618 arch/x86/kvm/mmu/mmu.c Sean Christopherson 2021-06-22  5573  	bool efer_nx = is_efer_nx(mmu);
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5574  
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5575  	/*
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5576  	 * In hardware, page fault error codes are generated (as the name
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5577  	 * suggests) on any kind of page fault.  permission_fault() and
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5578  	 * paging_tmpl.h already use the same bits after a successful page
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5579  	 * table walk, to indicate the kind of access being performed.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5580  	 *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5581  	 * However, PFERR_PRESENT_MASK and PFERR_RSVD_MASK are never set here,
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5582  	 * exactly because the page walk is successful.  PFERR_PRESENT_MASK is
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5583  	 * removed by the shift, while PFERR_RSVD_MASK is repurposed in
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5584  	 * permission_fault() to indicate accesses that are *not* subject to
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5585  	 * SMAP restrictions.
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5586  	 */
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5587  	for (index = 0; index < ARRAY_SIZE(mmu->permissions); ++index) {
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5588  		unsigned pfec = index << 1;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5589  
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5590  		/*
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5591  		 * Each "*f" variable has a 1 bit for each ACC_* combo
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5592  		 * that causes a fault with the given PFEC.
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5593  		 */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5594  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5595  		/* Faults from reads to non-readable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5596  		u16 rf = (pfec & (PFERR_WRITE_MASK|PFERR_FETCH_MASK)) ? 0 : (u16)~r;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5597  		/* Faults from writes to non-writable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5598  		u16 wf = (pfec & PFERR_WRITE_MASK) ? (u16)~w : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5599  		/* Faults from user mode accesses to supervisor pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5600  		u16 uf = 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5601  		/* Faults from fetches of non-executable pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5602  		u16 ff = 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5603  		/* Faults from kernel mode accesses of user pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5604  		u16 smapf = 0;
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5605  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5606  		if (ept) {
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5607  			ff = (pfec & PFERR_FETCH_MASK) ? (u16)~x : 0;
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5608  		} else {
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5609  			const u16 u = ACC_BITS_MASK(ACC_USER_MASK);
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5610  
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5611  			/* Faults from kernel mode accesses to user pages */
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5612  			u16 kf = (pfec & PFERR_USER_MASK) ? 0 : u;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5613  
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08 @5614  			uf = (pfec & PFERR_USER_MASK) ? (u16)~u : 0;
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5615  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5616  			if (efer_nx)
a8827c19614629e arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5617  				ff |= (pfec & PFERR_FETCH_MASK) ? (u16)~x : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5618  
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5619  			/* Allow supervisor writes if !cr0.wp */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5620  			if (!cr0_wp)
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5621  				wf = (pfec & PFERR_USER_MASK) ? wf : 0;
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5622  
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5623  			/* Disallow supervisor fetches of user code if cr4.smep */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5624  			if (cr4_smep)
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5625  				ff |= (pfec & PFERR_FETCH_MASK) ? kf : 0;
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5626  
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5627  			/*
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5628  			 * SMAP:kernel-mode data accesses from user-mode
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5629  			 * mappings should fault. A fault is considered
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5630  			 * as a SMAP violation if all of the following
39337ad1a783b8f arch/x86/kvm/mmu.c     Peng Hao            2018-10-04  5631  			 * conditions are true:
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5632  			 *   - X86_CR4_SMAP is set in CR4
9332ef9dbd172d4 arch/x86/kvm/mmu.c     Masahiro Yamada     2017-02-27  5633  			 *   - A user page is accessed
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5634  			 *   - The access is not a fetch
4f4aa80e3b882cb arch/x86/kvm/mmu/mmu.c Lai Jiangshan       2022-03-11  5635  			 *   - The access is supervisor mode
4f4aa80e3b882cb arch/x86/kvm/mmu/mmu.c Lai Jiangshan       2022-03-11  5636  			 *   - If implicit supervisor access or X86_EFLAGS_AC is clear
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5637  			 *
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5638  			 * Here, we cover the first four conditions.  The fifth
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5639  			 * is computed dynamically in permission_fault() and
296b29597db1cf9 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-04-08  5640  			 * communicated by setting PFERR_RSVD_MASK.
97ec8c067d322d3 arch/x86/kvm/mmu.c     Feng Wu             2014-04-01  5641  			 */
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5642  			if (cr4_smap)
09f037aa48f34c8 arch/x86/kvm/mmu.c     Paolo Bonzini       2017-08-24  5643  				smapf = (pfec & (PFERR_RSVD_MASK|PFERR_FETCH_MASK)) ? 0 : kf;
d95c55687e11feb arch/x86/kvm/mmu.c     Bandan Das          2016-07-12  5644  		}
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5645  
949aa12e030eac4 arch/x86/kvm/mmu/mmu.c Paolo Bonzini       2026-05-01  5646  		mmu->permissions[index] = ff | uf | wf | rf | smapf;
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5647  	}
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5648  }
97d64b788114be1 arch/x86/kvm/mmu.c     Avi Kivity          2012-09-12  5649  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

