Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264859;
	b=vqfXyx24BvRGsvRq0rj34JughmK/0IFshcQ4FTpzuxr1LZFk4yNTlevVClpRHeoO7owc
	 D2r7VJ4v7Rf7CYvkItvNhC2DYJk/uUa40dJjJhp1eZA7Aj/UMawGsGK0cFPwh9asTFwp2
	 i822ry8A4bd+r3mEf0Er84vyzkyzS7wOfDmmQtg8vQeQliyHjjFRCK7ASxLVjX1OLIILd
	 fqTtc2YXymYUijA6qmmxqZ3qVKTO/+ozmWjRAWaQ16+V9n2vVRGibDp+NZDwmK+3BxLaj
	 PWOWawXlz2HECxbca32HK3NND2i6t9bba2RDvmQkMwKf5XTd4hqG/bLuQxULHG6U9eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264859;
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
	bh=O0Xix6+tQgb6Ve/LolW0JFmPRPk0le2oHI1i6uEfNXY=;
	b=S6q3xeyPTgjQrtefD6T8S/ZhQnhlOnsA0WfETlbL7t7jbkY79XQy/tJl0Ce7uFhW3UlH
	 tfdk1BQiPm/Roh+UlWlwGeLrJQd2tXcp8ZkM5VIXJp5vbgw5VyldZQOvDl98JohRc7AKZ
	 AfbJ6ZmgHNAepb6gysCOSwtcfnGVf9mWMpaWMIASfhP21fgoklMz3QYOPSMuj+nNPryWH
	 zKV/t35XyiFsNXplJ7RGX5gajOxtQcoo9As2Dwtduu+9RuN5ACiCZvj9MY2wdgcQ8Qirj
	 Ke2aJGM/qeXylRWnxGxiyNXw63bvS1Flc0Ab2CBRmS505hQDkXxJa9XzT/zenJUdTsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JF9UJ8sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D10C606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D10C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JF9UJ8sj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796264858; x=1827800858;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=O0Xix6+tQgb6Ve/LolW0JFmPRPk0le2oHI1i6uEfNXY=;
  b=JF9UJ8sj2O4Sl2Thr3ZG+7+vdDZwURTq781N1kIQLKahhUkMh5cJE/5k
   6g1FFVR2NOH9BXmI8CCisGPkVeo3YQZjMAGi/04ZkVScZhle4JzrDcrrb
   ID2rLClgy8KJlUbAzV+aJ82VHzWsgOFG9QwlgZCVxCZxgrpHT2Xj6qWj8
   3fS8o4xNDgWcHWAMYrsd6lpprmBndnAZLSolu4XSy7/VxE/5RM+pALxWy
   rrKmeCgng8ij1lF/FJoVVMtwo3Z7RCPNhNqLP1aI5VmjqAUuWcuqCIil/
   RWEJnqXleeM2s8yBU+jMOLI57ErqdUrWj+o4jrWDpRJFv7mEF7wdX4It7
   A==;
X-CSE-ConnectionGUID: 8Zo6921eQ1SGHfoAQjwMAg==
X-CSE-MsgGUID: xdBH75/vQu+3+VhhrwfvwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5126805"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5126805"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:27:38 -0800
X-CSE-ConnectionGUID: 15lVREsQSumhvlrIdYPKqw==
X-CSE-MsgGUID: R2ETnzVTRvaJk/jShHDIqQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="15424855"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:27:38 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:27:37 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:27:37 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:27:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h0sbIx3lagNMLvfoOCKXTZ7WmwsIa327xwQ3yDsSRMO8N0TxLxFe3ygIlGmvJ6zpdLNjRN0ycZ4ajw5aMSBlVa2Vu4tUdc0uWCqA9IyL7sWs2Jlnlo72MvgcvSZoheWVt4bYfKyoDwszeaiCn4NDcIgfPBEAWWzfWTyvA+P+UgDCGIC8q/Ltqkown9pkIr9AweZAm/BUG3Ik2+a3C2E7w64kOzSz7iQS3l2nVBgWUebFlyc1OSnVFb9RsWnRuW7U5k25oWtRHPFFzgOIZ+7Bn61sdllURGcwblPljxbEsZxiIOEd5INuwH/ZIWM2KYszbEpBCTGznHRi+PgW0f5TsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O0Xix6+tQgb6Ve/LolW0JFmPRPk0le2oHI1i6uEfNXY=;
 b=e1OUsbErgiDe91KB8JXBVV282T2kP7zIubNVTcz/5NBuRr6nhM6wJ/VrUeQqRzDzYI0M45Tv2khU8w2z8jEEvGHJ0KAZp97/OJCAkMI/YmpQUn61dh0GLn08LQgzRdjXjKj2RN8NXj/zJ/BekqMX7X61laN4Sd/rgIx6xfUAcT1p3XlkcW38+T2om0RAHqCwjtiMPcdnauSKF7NQK+uRDklCvdkv0lmyJT7xw/waVHnvdnAxmTkYDxv7xDmZ8huvwLO1ggTHmrNFaEIVjt5LjMTJnYEBju8uxLFWwJ5vnSR7uQEs2RllpViWx0QVhTid2sgWrfssJDIZdYnZ6S1noQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by CO1PR11MB4867.namprd11.prod.outlook.com (2603:10b6:303:9a::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 02:27:34 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:27:34 +0000
Date: Thu, 3 Dec 2026 10:27:24 +0800
From: kernel test robot <lkp@intel.com>
To: Waqar Gulzar <iamwaqargulzar@gmail.com>
CC: <oe-kbuild-all@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "Jiri
 Kosina" <jikos@kernel.org>
Subject: drivers/hid/i2c-hid/i2c-hid-acpi.c:84:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <axDTjMrp2weC6sXx@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: SI2P153CA0025.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::12) To DS6PR11MB362586.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: b52db34b-d321-45a6-4af2-08df50e4fd62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ZsQ1F/k8pDxv9TjG0pOBpplCKM2ynMcOrmZINHBoWoE2rTuSjpMrH23Aa9aAIu9ouU1TL0gTXdH860GVwwCZr8gc5NaOxqRHumuOnvSVe4hAGjvzr9MU/yBhUtzr+Osf0GVmRl7+17DVRmUR4T1+AGScH+AvZ3svmcDhYWsnuBUJ2jRbNbYoaQicbZov1hY+9KjpxNc06wf6ndNxR2y547aTUBrE8VKCgc6+WiCRBzos4d73dL3ZSvNQ2JZd0BfohMMjx1c/j+ApTU5WQwPpOy4uubB0csoScH1XeSs9/HN2u+vYmxRGwzJ7jP/HeZCmmUbDMAzAZMJoBtgXzZJw7a+NtpsqdwYsabrWZju1ferRxL0okietiwJG4T88OMHvaiHPDJt8HLiv/KzVGQESEBqnQhdN4zOrfqhnSGIXWPqfKftpsa1TjzcDsuqJiCGl0TpewzyO33sFufVBi8dotr9wIiDGENlCenWOj0Dl8uXs2ePUspcPeixPdLIb0pye7ElSufWh5YQJtcT+JAopWHOUQeyqnPePW5D9NpW0uh6xpnYLorHDqS4slDGsYM2EtMaroEvedhsFkAbuhfhAQkR7wO0PKyM2ksm616tPhlKC2FR9giGSvbCmxY6ZpdmS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?b2my1XvGyXspU126LI+5WHr01/0sLq2bOL158Hmb1Lxaxq7wG2z7YtRASyE1?=
 =?us-ascii?Q?JpzxfvOEdFh49MU7H1JesCmLn7KoOt+tf9S5s+WEzkW7nrM2R9S5AATasakf?=
 =?us-ascii?Q?BL96umaZFWQZ5yGK1Z7zXV9aUBRf3EwRVHQhaIaOruMhf+YTIPnBJ4l0v0mO?=
 =?us-ascii?Q?gF8l2GtRroquF3IbrAoCq1y/wtb8NBZ7R/jhdQ1R7ZyRJsAQ4Vl+B5y+bc4n?=
 =?us-ascii?Q?JO7/TpQIOnbBQODhNh5Jehcla1kvbW3bzM6ZSRsh3fbsmggSTEEv1PbpMgQK?=
 =?us-ascii?Q?RKtupZOwYRa4qe0nTMsS2tTXAiipldgBeolBgToWqaqa/9Iw1hGpATgH4j82?=
 =?us-ascii?Q?Tnb0yi86bmCVBwJ0qg3OfSTwhIDFxxPPPMZt+PWANM5hqa6SzlZSlVjNrlv+?=
 =?us-ascii?Q?986jGTxsqz3AyfMXBCsyng9SqZ+PncVwvXnjfkg+DqXrnmKqzRP9YeqatnDY?=
 =?us-ascii?Q?V4Q26JFT21fsezUKdcVlZ2GeguT9ezu84vxzI2/APQp1nyo7H7mpqB6W7VR6?=
 =?us-ascii?Q?XWk3i2CbVkwnBXBCxjJT/8u/R6EU75faLNZSeV8Jy/wvDfqZY52daZwSynmU?=
 =?us-ascii?Q?oNVEC9R+b+GObms5eeHcF0Y6dMCK7paFvAJV25E5gRilUzM2MKNqWEVMT0E8?=
 =?us-ascii?Q?M2WACZAIDLh/m5s29pt65jR07rCFhlGvUuxeW/mBAV7CmMq0NxY3Yix0xCQg?=
 =?us-ascii?Q?+XXN0ZwtVL6kykiMsCOLuIg4IFulZBdPt+3+JUgSH42tovDseU3pumsxbazg?=
 =?us-ascii?Q?3yrvKqcT3NxDUv0fpAutFpHMlaCz5OFge+deo88bfh4O1hsuoOZLXXIgpByL?=
 =?us-ascii?Q?hL/HOkZAmcYGk4ri+wID7iAaoGwx9ow5Tk+QxQ2aaRsrrXyLDKezlHnPZmAf?=
 =?us-ascii?Q?TU/oUV4ar9byKrY4TUKHamJIDRksjv/PcmiW6axUdCkAZCkoOYuVJsSp8YxY?=
 =?us-ascii?Q?uXWVx/csZ8u1gOi3kc+jqpjlrXXWUjovxkz0H1H8Rvj9cSi0RCPAJUdsXT5Y?=
 =?us-ascii?Q?iR0vYj9165S+96+vS5y7xoSlB6v/LMzQ8sGhzLgQwooZvPeOm2jBnBjDuQMf?=
 =?us-ascii?Q?olOCqj5secrm4v9JkpFHV1JdWGAAHlkGb1VesT6b7Iv+vUSc258frX4EkE6a?=
 =?us-ascii?Q?YYDXgVrZf8Ury3MRb7N2iDxPc1OeCxYCFEs5BxvXqqE8MQtZ3NMSgmhGz79r?=
 =?us-ascii?Q?ar6H+RlulByCQJY+xlCPUWXWuW6idAa5hEmpWCUwOUd3mJlMnD32KQA1Bu8q?=
 =?us-ascii?Q?LiWJLyhe1oZ1damMZXzmAVmVeq9UP0A2Of9LgkmUqKPLC8GSRjyPvNvadJyu?=
 =?us-ascii?Q?s2Tb0dviFr9hoHTpckpAgUSMBpZoDmfsHq5AqVw/rxqj7/rMXi5t/L/6F7xT?=
 =?us-ascii?Q?l1gbHSsYRfSEWmCZcn1whsbPPPaYUsP4/RB6B4j6RCIlEzl+CZHdEtBMGr5r?=
 =?us-ascii?Q?J6zvyfC/SgFWTBeINv/E01kf+x805lTVJL+gSWS+X+MXT5PF3X8mBMJdVwat?=
 =?us-ascii?Q?mvyv912k6OxQPMbJE+HG/VLHQZecHqEvbGguvNksEWbXz0UKGjr88J3WgCZo?=
 =?us-ascii?Q?vHC6OR9NNNlJ0qvfk9C12XkQiXUHWcX3XDrTDRPhKvpLChJiMz5WZ8JDeevq?=
 =?us-ascii?Q?k9Cdobs89ubAWx4s+vtSrIiiTwG03FXPI48eiFWX5/gwyVUEarMIedVBmRvM?=
 =?us-ascii?Q?LN6dBoe8eDQoOuk65yHQJxypoukqz2grF2IvEPv1v2UrmkhpD9KWYrYH1IWu?=
 =?us-ascii?Q?RsxZIBXkOQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: VdAMu5rjtokUcxXvo1lyZfqWrUDyhznTeeLOBtO6vtrc1s4EmrEBmQx7XPEOngj1Wo0+LafmvYy+7QviySM08lR37sgPlEdcej4PYkk7lh+glSYHhFH6zZYddLHt7CfjiBxxwM3EL0Nx417TPFJ/Dyxfzs7YVgytp3PiNsEvXBAt3M39jJzocg1EgOBPm8TtND2szNiQbHwCUlDOFryyG+hXGiEs8EonwvN09IpZVg0YNDAFeijoeJaURqSLTRPtRHF6oUhFb0VCBievBsLSEZmLsGMXQxFeja+GHxauj4CC47u+wA+Sune2ENWLKTvpY90mk90IeIkNz8888jfHsw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b52db34b-d321-45a6-4af2-08df50e4fd62
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:27:34.4571
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NnQPgt9eJw3vhAisyJONXyNME0PrUDLZ4tJOmeJFHXd4jwBrhyXVtOnPMVdSV5LyVHAjQ5+U+mtWMLSqDktnkA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4867
X-OriginatorOrg: intel.com

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
commit: ebe5e010199517103271033b435fb5b0f8213c68 HID: i2c-hid-acpi: restore touchscreen IRQ routing on HP OmniBook Flip laptops
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261203/20261203004254.ly9C9bTA-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203004254.ly9C9bTA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ebe5e0101995 ("HID: i2c-hid-acpi: restore touchscreen IRQ routing on HP OmniBook Flip laptops")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203004254.ly9C9bTA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hid/i2c-hid/i2c-hid-acpi.c:84:9: sparse: warning: Initializer entry defined twice
   drivers/hid/i2c-hid/i2c-hid-acpi.c:90:9: sparse:   also defined here

vim +84 drivers/hid/i2c-hid/i2c-hid-acpi.c

7d62beb102d6fa Mario Limonciello (AMD  2025-09-09  58) 
ebe5e010199517 Waqar Gulzar            2026-10-08  59  /*
ebe5e010199517 Waqar Gulzar            2026-10-08  60   * HP OmniBook X Flip 14 (board 8D9F), OmniBook 7 Flip 16 (8DA0) and
ebe5e010199517 Waqar Gulzar            2026-10-08  61   * OmniBook X Flip 16 (8DA1): the touchscreen power resource
ebe5e010199517 Waqar Gulzar            2026-10-08  62   * \_SB.PC00.I2C4.PTPL._ON writes the wrong value to the GPIROUTIOXAPIC bit
ebe5e010199517 Waqar Gulzar            2026-10-08  63   * of the touchscreen interrupt pad, disconnecting it from the IO-APIC. The
ebe5e010199517 Waqar Gulzar            2026-10-08  64   * level-triggered interrupt then never deasserts, the controller is read
ebe5e010199517 Waqar Gulzar            2026-10-08  65   * continuously (~630 reads/s while idle) and it cannot deliver pen reports
ebe5e010199517 Waqar Gulzar            2026-10-08  66   * at its native rate. Windows does not run _ON while the resource already
ebe5e010199517 Waqar Gulzar            2026-10-08  67   * reports on, so it is not affected. Linux runs _ON at probe and on every
ebe5e010199517 Waqar Gulzar            2026-10-08  68   * resume, so re-enable the routing with the firmware's own helper before
ebe5e010199517 Waqar Gulzar            2026-10-08  69   * the HID reset.
ebe5e010199517 Waqar Gulzar            2026-10-08  70   */
ebe5e010199517 Waqar Gulzar            2026-10-08  71  static const struct dmi_system_id i2c_hid_acpi_irq_route_dmi[] = {
ebe5e010199517 Waqar Gulzar            2026-10-08  72  	{
ebe5e010199517 Waqar Gulzar            2026-10-08  73  		.matches = {
ebe5e010199517 Waqar Gulzar            2026-10-08  74  			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
ebe5e010199517 Waqar Gulzar            2026-10-08  75  			DMI_EXACT_MATCH(DMI_BOARD_NAME, "8D9F"),
ebe5e010199517 Waqar Gulzar            2026-10-08  76  		},
ebe5e010199517 Waqar Gulzar            2026-10-08  77  	},
ebe5e010199517 Waqar Gulzar            2026-10-08  78  	{
ebe5e010199517 Waqar Gulzar            2026-10-08  79  		.matches = {
ebe5e010199517 Waqar Gulzar            2026-10-08  80  			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
ebe5e010199517 Waqar Gulzar            2026-10-08  81  			DMI_EXACT_MATCH(DMI_BOARD_NAME, "8DA0"),
ebe5e010199517 Waqar Gulzar            2026-10-08  82  		},
ebe5e010199517 Waqar Gulzar            2026-10-08  83  	},
ebe5e010199517 Waqar Gulzar            2026-10-08 @84  	{
ebe5e010199517 Waqar Gulzar            2026-10-08  85  		.matches = {
ebe5e010199517 Waqar Gulzar            2026-10-08  86  			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
ebe5e010199517 Waqar Gulzar            2026-10-08  87  			DMI_EXACT_MATCH(DMI_BOARD_NAME, "8DA1"),
ebe5e010199517 Waqar Gulzar            2026-10-08  88  		},
ebe5e010199517 Waqar Gulzar            2026-10-08  89  	},
ebe5e010199517 Waqar Gulzar            2026-10-08  90  	{ }
ebe5e010199517 Waqar Gulzar            2026-10-08  91  };
ebe5e010199517 Waqar Gulzar            2026-10-08  92  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

