Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796194464;
	b=xaDU9DudEQitTSCl7/thIZ5za1ibD9eGcil2rSq5iZkDMo+R1CsucvVMtFjnTbadlFFx
	 vBsVmFmjunS5hqNNQeeusVu05Xs7PNwUc0HoWcn1J1pMt1SUcNBFB8cFu3gRpMKXrXxNt
	 umBR9eksSbnbi8rprsWSHVpaCMk3ynJ2cIjSll2DMHWCm49Iot7+O3jJFAcZe3e3hDHhj
	 t0pao88twwX7D0OX73zjwtFyBUEqWOeokkHJY77jvuDMZ7+uZa/ajqWcutwtqimtEDdnS
	 rKA6toxx6PRF73jQsyXQK0varQoxGK7ycd4zw3nKoqAfvO5JwDkWQ6il5mfjdXldnMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=aK5UGzuhSOrwmCs62iWOmrrR3XHb+krcO6Zfkzm+Ufk=;
	b=dIebM33VOJnY8KjtswiZjc9iVQA7mVtECKZUfyKoNpnQ+tOtvfh8MDTFOVzMBosTE1R7
	 IarSgRr31+dbq9RVdfU7hbDvCmAaZsUIZyhhw/m4mXgyn/P9OHcZsV/JdGoVF7NrQRrbu
	 s1JVGWxwi76G0cnxLhnUa1+V0nIVKYBARJplNwH598VHefuZPBbCSKs5LMRwfVDBx1BHy
	 opQl2BweqoIm4ACwPG8GYqzphQRLVVq6jmhlAI2c4O+HSW+rsBXzZ7AfD3kMhfMj2MTQY
	 Joo89tXj1ZA0UKgM1OZ5kJ9HzcqxiUyO3/5/0JO5Vbcwu8ngO1josuGz+Thp+816ZRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ah3S1oOe;
	arc=fail smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39B8606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ah3S1oOe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796194457; x=1827730457;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=aK5UGzuhSOrwmCs62iWOmrrR3XHb+krcO6Zfkzm+Ufk=;
  b=Ah3S1oOez9F4GT1i3+aMAKML33+sjK8TPrrMKc81TYJkRplGpBoI7+KX
   C/ekTxff3zuoD237BxYq+A/Q8DOVTrSe1bhk5ut6FgUoPZ77InxjyYvKl
   30Loju2BEQYH1rLDBAPtBuvgS/XpvU2KJix1C7ZYircXz+mbGMhtPGoN2
   tn96LHNIvtvsRjEE91dV0AE3stvvzjlAhG0J8kW37/kqXoLPTgNf35Pna
   t31ATEqBJCYbG0gcflSb9xo7pL0UaGYBsASnk9pjoH81NvfiqePTavWzx
   KySnTOwai+waj6JrLfUig8r+h8w4sHpBZ7NfpuA1XbhCyW53/YkMrwcrA
   A==;
X-CSE-ConnectionGUID: LJEf9GJuQ2+wGZPSfr9fnQ==
X-CSE-MsgGUID: jCmgajfvQd2i72hH+dZ0vg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4956444"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="4956444"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:54:16 -0800
X-CSE-ConnectionGUID: /qxaTTC6QNC/kSAe4p2IkA==
X-CSE-MsgGUID: YgqqCN3WQWS1W9SsaLkJNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13550353"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:54:16 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:54:15 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 22:54:15 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.21)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 22:54:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qigJkOUZ2KALeDf6cQQcQduHF8JrDHjOfoNF8CIUskmWNSggPTyElu2HIO2RM/VAFQsJf9bJVJjAM0KAqsvnd2n6FvtpmLAzQLY4Le5QmIC4kIPz3Hthb7fbgY7/t5J4wyBFSx6YnimKvth1H9U/jT9PCRNl97gSUqfqOV+iuOMSQRiHqjE8QTBT8pI/kzEG9e5aKi05XAz86KDH33FyqI+w4b22qqmoTlvfxGf7uvL6cK4lPXCg8bl72wGldZyy5OOmCD1dFrI/WE9iSrE+VVjcXAr4LZC/hqP9FAYH5j6R5YFwtqnm6h6BDlkY3pLNmG7Vl71rmlQUOLfNoDxJWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z3PHRrARpe9dbu+nmh6qh/6nnNMVi6pwTOoKqma0Gqs=;
 b=TJXazCyekiJ1EsrCTHYCjGXXApZYH2RzmAH26bZ69Wvs39lb9g8pMeu26KUjjv8enccbSJ/zlwsLnDTyUcfcNlVK5PBg77ILB5e0uI4Af46MPDJOc/ivef52/f3ouHrPenW1U9PPqPTorVqDQ0XWwpGmDz5BdT2pTCbPFTHPi4pFgbAGyS+h9FiJ01C2oNCGco6rtxUTZmHckIOFF9jYUvvqYgiG5NpAf2JK+xkq12j623pnm7ECZCfBg7tJpMItn/8Krl9vnYn/+m6UiV0qPMjZAG4Oc8n8SPsQT3oKxCqJJPmdJoqI05kUa8ne4mLtnJBM3Z7YCKCNs3CDFugzUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by SA1PR11MB9873.namprd11.prod.outlook.com (2603:10b6:806:4d9::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 06:54:12 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:54:10 +0000
Date: Tue, 1 Dec 2026 22:54:07 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
	Carlos Santa <carlos.santa@intel.com>, Ryan Neph <ryanneph@google.com>,
	Natalie Vock <nat@pixelcluster.dev>, Arun Pravin
	<arunpravin.paneerselvam@amd.com>, Matthew Auld <matthew.auld@intel.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
	<mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	<linux-kernel@vger.kernel.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
	<thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v4 19/33] drm/xe: Add defrag GT stats
Message-ID: <aw_Aj2OGRD0VVpmm@nvishwa1-desk>
References: <20261201234915.3305331-1-matthew.brost@intel.com>
 <20261201234915.3305331-20-matthew.brost@intel.com>
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201234915.3305331-20-matthew.brost@intel.com>
X-ClientProxiedBy: SJ0PR13CA0017.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::22) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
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
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|SA1PR11MB9873:EE_
X-MS-Office365-Filtering-Correlation-Id: 86ed21b3-4fb4-493a-fbf2-08df50411141
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|11063799006|4143699003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: xyz02a3rWxGklEYRnnFl+32nIrEdb4Lpxp5poIqrngKLbNvt1P++PAL6Yujok++kDVE1fmQ2e++4YbtD4tNdNirW8aOmK0EqJnTt1oT47tSVJDqX8LmnIpn39MYzOeg6dzhlKv1UyUpNt01OLmlzYAulv7qLQqo/PQXGHHznIH+6kBvPWDGoTnUpezbXbjranc9NQ5s3Qn4p2wgj7PRjKXlVTL8ANUwl3qGj9txSgMiQ4IenxiO3B0Sikrdzj3hFiY3KqxYLbSjjtpa8hxiOv4eJ7lOEKWqq0Bq6YHbzo893SaeNATI5UTSwJPiuesSSrfqcTzWpzkNCEV0PnBJgprPZM7CVllKUhAbKq39vrGL0KS6lXto5Jm4ka1OvYq8M77IXXsl/c3A0nBSFfvZeAXo+qqWxmtb77fyIJlKIScuvgnR4sOxaFdskj7p14VQEQJzlqjpqzwM8/PFWhlbCqQcWSellKfTReQ9afIxW0ZqBmBBD0PhvUAWNwJy0N9cVZhjCuj6fEyGvmnYYYguujVS/U3sXkZXZjBAI6WiuOjjXembUx2ddPdLCwI5XpIBDJTO7HSUCDn97U56jgSQJ8G5+T2XreMmwAV+gVlzza1DUeVo93qaKD6ZFgOs3qR8mXQ0PIoieJFUZJ29+pcJlxqsCQ/7SEmQ4qMx2U0V/m8Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW3PR11MB4684.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?/RftiWA/9f2Cp1gtJT0gwXDDUk1ErYFlBSl71+g+/TMzdvdoOVhHJbsp03?=
 =?iso-8859-1?Q?0M5vl5A6eTlN1CkmA7yQGhDI2yGIT/kB+zLub9gIHGdAyRSHYj8qlnxvYn?=
 =?iso-8859-1?Q?VC+nuwnl6wWjaysParIgzVCOz8nc4xVCajAk522UphVme/VX36NtSx44sd?=
 =?iso-8859-1?Q?Xl/8PlJuAXwLT6a6gRNLs1QdohCBLTezax6LTs2Kqvx9YblQx9MBq7p60/?=
 =?iso-8859-1?Q?HlnnOt+S3b7NBpiDRUDnASaT9OUKKP8BeuVJ5ABiq34XN+YZwKkDjTqBms?=
 =?iso-8859-1?Q?/ivNc8hZ7fUK3jGbv5P+01VxmymdpkEoALIDSS63ZPObrxxDfwImS6AXQv?=
 =?iso-8859-1?Q?CLr53FLABmlRawMCikBmrm+/ZPigxaLWKgJDpESxhldL/V6glzzvNYEfj3?=
 =?iso-8859-1?Q?ZpTfhscs1VlrqJuxrzynEIN01KBN+aIVyy6Xf2NtphETWBUyUAmre6iQCI?=
 =?iso-8859-1?Q?9yF7hQIRgkjn0pf2PZU5vgE0FnJ1jeFdR9P4hCG6I7HGDiSes2RaPEzX7Z?=
 =?iso-8859-1?Q?R0wltOoSSIFqx5HWD9wTzrbL56rgfijaJcxlXS0Jo6f+cvO3kOyVzJToYX?=
 =?iso-8859-1?Q?u4yBFtZsflP78HRmk5O20sNPh2zHENpwVmcjreI/jD5KZrq/XcQga64pZd?=
 =?iso-8859-1?Q?9XMV9/IHjauBb6arSpHAJ4WBi2y9ryhdAYsKzIF5z2ujH9J28rAXA5VbSR?=
 =?iso-8859-1?Q?z6o9kVic3ci1UcrDHpqu084O8k/fzeSmMkQ6KzhTVbKL4C/89fBU1+IQw+?=
 =?iso-8859-1?Q?PIwdV1bwhdIrvEm7Q0ZbqjIhoM4aUKBovw62eCP9p49dfx8cTGQC4c4hTU?=
 =?iso-8859-1?Q?uXA6dt9whAjhskuP5zWQ1IBnvrtTQ/9KfgIDD1mlbEg9xRjde7P1qSnRY/?=
 =?iso-8859-1?Q?LTxf8s4UoT+Wikc8Z0yjxDtHpDRq412D+lcHWqppYE471AwMeOxISe3JtB?=
 =?iso-8859-1?Q?hJglqzhNi0SJd0+WKpqS6EnBKvVydvv9FFheGBexIZr7u24TiYUJJjceqx?=
 =?iso-8859-1?Q?EiY+4WdSZHylvpUoEHJ/2pjmw5JnbEcBIg8eZHiJf5aBHACC5CvDdCxvkZ?=
 =?iso-8859-1?Q?FM8sg+4znPoRVp8SX7gvOKFhBG2Xr6u5XldeXLqC21/zaVTC4OqSD3nJOK?=
 =?iso-8859-1?Q?/XbxKobixS/mtUobQO6dbHgJSzKzALE9CREDv7nlLQ7lojTl+TQu/XTPy/?=
 =?iso-8859-1?Q?+2/5WJ/ls5YdHvBMJKl2NmcHCqiRru6GlktRkLiAbuhLraBRbQs28yL77L?=
 =?iso-8859-1?Q?75qCpwjTyupPdWz9EiSE1+paN5DJddWDCFOwYW1FSs1UDLFY0YaeUHe2tr?=
 =?iso-8859-1?Q?Q8s7yck9A25Ac7i2YG5947z0L7PjunT1Zvjrp+MGheEQ+zyMJNEXxIb008?=
 =?iso-8859-1?Q?NTvTxZNM0bowF6/Zavdo5Ly0YANPRK9l/jF/xdxOBcFaTII/2GWaArO7kO?=
 =?iso-8859-1?Q?2Nzk8Onvoy5Cu12Uui3E03+5xlVigELw15Hv5k2p9HD/e4N4dgGHXqTMNE?=
 =?iso-8859-1?Q?85l9E8m/hPgGwkElmACOnFm4VBgcJHOUH/tr/9/0ZG8kUdI1Q9KYTeW5wc?=
 =?iso-8859-1?Q?lYPVKxXHHWWktNeSS+WKEtHQA4BbE0jb8MR2ZyVo9xD9BPkIStiKL1jzLb?=
 =?iso-8859-1?Q?rwuVzO9tojWl+l6H0amUlvQir74YoZ0i0p+MYnb2aQFSTnQ6FO8zqLs518?=
 =?iso-8859-1?Q?DVhlPuz/K/fdVdP403f7H/YIF975GLKNRjvticyc9Crj0/PPcwlHvpN8gh?=
 =?iso-8859-1?Q?glwhG2eHwMsRSlLJ1JJtJoUau6W9TTHakvb+/K53+mBqUFhEsjooWVeMH/?=
 =?iso-8859-1?Q?wpkjN1gZ8SvP5zcxEY6T5kW/2opm4eCOCH+eggPjGhcu5jCCrA3V?=
X-Exchange-RoutingPolicyChecked: B/amTK7FZRebv1SUkBlDD4Z6PeVGzUEBK8t75cSD24YRhsyvVaTiKd7tcsaoLT3LoJGJ+LK/c/ZpTsJWtUO/PIm96eQXivZSTnoVmT19Lr6VIPdZYQth09OnvMsCn3tZEOzpTN8KK2uq8v42jAXXFNPgDnG6x/KdpRLjowrS4D0+wXo+r4kwVfXzoKu139n84LgMKvs0vhbP0jWjO+lYwytNVtPnk0wVBAgL2MDjwsWYNeOkrnHtuVhKn9eKtJI1A6s/5kJBPXzoblJIQ1Mgom5SmcDOagBDv4CqdAfmhYYeiOIl6spSce+eIr1zg7s6ZIifrMci00Yo8WJ/ykm+nw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 86ed21b3-4fb4-493a-fbf2-08df50411141
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:54:10.3698
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NUeTp5XYkEyngFI6gpgtt4easlbp0dC5YyG4hGAHrCu6qenW7dJhg9tZaGiA42r8PVp8wYXBMeq6A+EztNIkiu5nKgqt3K6ogiDMPLpl6OZAYYqxWb0sE7yYdRokYRSK
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9873
X-OriginatorOrg: intel.com

On Tue, Dec 01, 2026 at 03:49:01PM -0800, Matthew Brost wrote:
>Add observability for the page defragmentation worker.
>
>Introduce four primary-GT statistics counters: defrag_added_count
>(BOs queued onto the defrag list after being backed at a sub-optimal
>page order), defrag_success_count (BOs fully re-backed at the beneficial
>order), defrag_partial_success_count (BOs only partially re-backed at the
>beneficial order) defrag_failed_count (attempts that failed and left the
>BO on its original backing) and defrag_mb_moved. The
>ineligible/already-removed fast path is intentionally not counted as
>either success or failure.
>
>Cc: Carlos Santa <carlos.santa@intel.com>
>Cc: Ryan Neph <ryanneph@google.com>
>Cc: Natalie Vock <nat@pixelcluster.dev>
>Cc: Arun Pravin <arunpravin.paneerselvam@amd.com>
>Cc: Matthew Auld <matthew.auld@intel.com>
>Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
>Cc: Maxime Ripard <mripard@kernel.org>
>Cc: Thomas Zimmermann <tzimmermann@suse.de>
>Cc: David Airlie <airlied@gmail.com>
>Cc: Simona Vetter <simona@ffwll.ch>
>Cc: dri-devel@lists.freedesktop.org
>Cc: linux-kernel@vger.kernel.org
>Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
>Assisted-by: LLM
>Signed-off-by: Matthew Brost <matthew.brost@intel.com>
>---
> drivers/gpu/drm/xe/xe_bo.c             | 18 +++++++++++++++++-
> drivers/gpu/drm/xe/xe_gt_stats.c       |  5 +++++
> drivers/gpu/drm/xe/xe_gt_stats_types.h | 17 +++++++++++++++++
> 3 files changed, 39 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
>index 37d13c7a715c..417a94432458 100644
>--- a/drivers/gpu/drm/xe/xe_bo.c
>+++ b/drivers/gpu/drm/xe/xe_bo.c
>@@ -28,6 +28,7 @@
> #include "xe_dma_buf.h"
> #include "xe_drm_client.h"
> #include "xe_ggtt.h"
>+#include "xe_gt_stats.h"
> #include "xe_map.h"
> #include "xe_migrate.h"
> #include "xe_mmio_gem.h"
>@@ -1365,6 +1366,8 @@ static void xe_bo_defrag_add(struct xe_bo *bo)
> 			if (kick)
> 				xe->mem.defrag.interval_ms = XE_BO_DEFRAG_INTERVAL_MS;
> 			list_add_tail(&bo->defrag_link, &xe->mem.defrag.list);
>+			xe_gt_stats_incr(xe_root_mmio_gt(xe),
>+					 XE_GT_STATS_ID_DEFRAG_ADDED_COUNT, 1);
> 		}
> 	}
>
>@@ -1482,8 +1485,21 @@ static int xe_bo_defrag_one(struct xe_device *xe, struct xe_bo *bo,
> 	xe_dbg(xe, "Defrag attempt on BO size=%zu: ret=%pe consumed=%llu\n",
> 	       xe_bo_size(bo), ERR_PTR(ret), *consumed);
>
>-	if (!ret && ttm_tt_is_beneficial_order_failed(bo->ttm.ttm))
>+	if (!ret && ttm_tt_is_beneficial_order_failed(bo->ttm.ttm)) {
> 		*needs_more = true;
>+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
>+				 XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
>+				 1);
>+	} else {
>+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
>+				 ret ? XE_GT_STATS_ID_DEFRAG_FAILED_COUNT :
>+				       XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT, 1);
>+	}
>+
>+	if (!ret)
>+		xe_gt_stats_incr(xe_root_mmio_gt(xe),
>+				 XE_GT_STATS_ID_DEFRAG_MB_MOVED,
>+				 *consumed >> 20);
>
> unlock:
> 	xe_bo_unlock(bo);
>diff --git a/drivers/gpu/drm/xe/xe_gt_stats.c b/drivers/gpu/drm/xe/xe_gt_stats.c
>index 2a40924660ee..5ab0a9fa09dc 100644
>--- a/drivers/gpu/drm/xe/xe_gt_stats.c
>+++ b/drivers/gpu/drm/xe/xe_gt_stats.c
>@@ -161,6 +161,11 @@ static const char *const stat_description[__XE_GT_STATS_NUM_IDS] = {
> 	DEF_STAT_STR(PRL_2M_ENTRY_COUNT, "prl_2m_entry_count"),
> 	DEF_STAT_STR(PRL_ISSUED_COUNT, "prl_issued_count"),
> 	DEF_STAT_STR(PRL_ABORTED_COUNT, "prl_aborted_count"),
>+	DEF_STAT_STR(DEFRAG_ADDED_COUNT, "defrag_added_count"),
>+	DEF_STAT_STR(DEFRAG_SUCCESS_COUNT, "defrag_success_count"),
>+	DEF_STAT_STR(DEFRAG_PARTIAL_SUCCESS_COUNT, "defrag_partial_success_count"),
>+	DEF_STAT_STR(DEFRAG_FAILED_COUNT, "defrag_failed_count"),
>+	DEF_STAT_STR(DEFRAG_MB_MOVED, "defrag_mb_moved"),
> };
>
> /**
>diff --git a/drivers/gpu/drm/xe/xe_gt_stats_types.h b/drivers/gpu/drm/xe/xe_gt_stats_types.h
>index 24abeb9f2137..40f83a77ce31 100644
>--- a/drivers/gpu/drm/xe/xe_gt_stats_types.h
>+++ b/drivers/gpu/drm/xe/xe_gt_stats_types.h
>@@ -137,6 +137,18 @@
>  * @XE_GT_STATS_ID_PRL_ABORTED_COUNT: Times the page reclaim process was
>  *   aborted.
>  *
>+ * @XE_GT_STATS_ID_DEFRAG_ADDED_COUNT: Times a buffer object was added to the
>+ *   page defragmentation list after being backed at a sub-optimal page order.
>+ * @XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT: Times the defrag worker successfully
>+ *   re-backed a buffer object at the beneficial page order.
>+ * @XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT: Times the defrag worker
>+ *   partially re-backed a buffer object at the beneficial page order.
>+ * @XE_GT_STATS_ID_DEFRAG_FAILED_COUNT: Times the defrag worker failed to
>+ *   re-back a buffer object at the beneficial page order.
>+ * @XE_GT_STATS_ID_DEFRAG_MB_MOVED: Data (MiB) actually (re)allocated while
>+ *   re-backing buffer objects at the beneficial page order. Chunks borrowed
>+ *   from the old backing for free are not counted.
>+ *
>  * @__XE_GT_STATS_NUM_IDS: Number of valid IDs; not a real counter.
>  *
>  * See Documentation/gpu/xe/xe_gt_stats.rst.
>@@ -203,6 +215,11 @@ enum xe_gt_stats_id {
> 	XE_GT_STATS_ID_PRL_2M_ENTRY_COUNT,
> 	XE_GT_STATS_ID_PRL_ISSUED_COUNT,
> 	XE_GT_STATS_ID_PRL_ABORTED_COUNT,
>+	XE_GT_STATS_ID_DEFRAG_ADDED_COUNT,
>+	XE_GT_STATS_ID_DEFRAG_SUCCESS_COUNT,
>+	XE_GT_STATS_ID_DEFRAG_PARTIAL_SUCCESS_COUNT,
>+	XE_GT_STATS_ID_DEFRAG_FAILED_COUNT,
>+	XE_GT_STATS_ID_DEFRAG_MB_MOVED,

NIT..I thought you were planning to update documentation that all stats
will be applied to root GT. And also add new 'removed_without_defrag'
and 'total suboptimal bytes' stats.

In anycase,
Reviewed-by: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>

> 	/* must be the last entry */
> 	__XE_GT_STATS_NUM_IDS,
> };
>-- 
>2.34.1
>
