Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796265191;
	b=Qgb6L5tciDK4Y1bAo0xn4NYW9GTy/g1TiIYpDDC42CKB1eNV7MlEAkudxtslzDbXLKbt
	 IPTwbHTUTR9fEciyiCBXXk9JjK/MMyZs80w7apwWqEvkb518HUxktz689veruOWhWb/f3
	 6/Wm8nQm4ttBz6RnbjxeLhSNZer8tMuHFo8N5BUQ9xhIL+W5odaew3ZLxyhAzZatMfKMl
	 F55q/KfziOb8p6c9zzKhiK4GbK04GiZ/ZzjBrkJfL0W4vmnAG8i08eHQlTIAB6D4sUO1l
	 gSSQvSb/1WVUyjaeYlrqKyd+CHlNSVdKJ2hkMsNO2Bbx+tVSIAy25njtqIGv7Ah7NLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265191;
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
	bh=WlHfljXB9cinZ8hsrJoWq9SUoe3LTNzuruRQRtfxIfI=;
	b=GDSb+UxMfS/t4iNPE5quHa4D65EUfieZB+ER6m/itRVjHX/1FTQZnRfVNi0iOxvrcflg
	 AVC1Zck6MQU1nvA48r1GiT4FUkF1iyAUsKr314p6Z6vlvz5UHBCcVt9aXkyXEve77Uo1z
	 8kC05CwbX1I5I5zhcbHuYStLo22cIioXQFd4PWXSPTdMpCcfJnEVTAYpFOuiH4rHCdVCl
	 5HRO3xuv46FzqJ4kOunIzvxK9inUxRxQeh6A4hSY1GZcV4Zqi8SECpK8P7OAVLTpf6gK6
	 5UNjWaStr76yQgbXVkyiy5Gd6LQFdkS1eVwV+MobqidRibZmalUPwaHrvEgBXxg6FTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="WgnrE/ts";
	arc=fail smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E38606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E38606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WgnrE/ts
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796265191; x=1827801191;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=WlHfljXB9cinZ8hsrJoWq9SUoe3LTNzuruRQRtfxIfI=;
  b=WgnrE/ts1uJcAhgRrMWeH0Dxss5NJ52ubCyGqyAAmkSUDQyI0PzuPlVe
   mrbuyTfp/XW1eXv4Fxwacy2vBx3MYIRr3crPjv9MwOvpDOGEeZv/sH+qI
   UI9PV1wyx2iONAvTw94UEsYg472KHkO8tcwBfNq7ju/cIM2SyMc3K588q
   3yr4Qwy81tGtxLbZ2CQ8NMpA2U411CmktfSushe6jeNjQGj1ptcLAfi+Y
   b+VNFlZclnI1UcUwV8qUHXXF11oJmFX94tLHtol5mD6RFWFYWzDnMnLAY
   0ZaD/gXF9JAbAuynwbT0IO6Bq8ooj3ALek65MG1SYMaBbHoBiE31bMing
   g==;
X-CSE-ConnectionGUID: zfFPEHEhR1qdr0IHlCmWuA==
X-CSE-MsgGUID: mSsJZCE8RkiiMb+0WSVtOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5225384"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5225384"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:33:10 -0800
X-CSE-ConnectionGUID: mC9fr8Z3TkOaS04jA1E3bw==
X-CSE-MsgGUID: vFdjHJlpQX+TCsLCOlZx2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13891552"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:33:10 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:33:09 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:33:09 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.29) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:33:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cfa+Y4SBF7aVywpCKgz/OtfLgNeDf/li8Ros8wxVTFixa3fyrzXelug2RNIZsuqJCXcL+ax+pt6qUyYHHjLal6g37doA/Scv8YAXcsYoGR4+qPCZ813l93yGBjNJClxOnQIwpMFVySTI9BXLe/98Coz5SCHUhbWv1NzMY+bBQ30kH40YJ8rQk+1lbmwpdmMZEIHpSENRQEIx/OwFxa7PPlxGaILGsH4iwfF5C15mdbK+Cfp1DOMQxLnTc2NHLkDLUrZRFpF0t6yb5LVzKk/Uw8PLe+mjM232NoAprmVC6R/bZvFIah++XPRhHFB0tkhQN6KYxYtj2QxNXGRPfBDFcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WlHfljXB9cinZ8hsrJoWq9SUoe3LTNzuruRQRtfxIfI=;
 b=jCxlrTbps6AY4RK2LsEgmFOri7ZgNFB88IutYWKmQZoS/iTuepsgkSFyAEaqkInDW6VFRDMhHjLdvzcjjGszncxHRj4DzOfxKOlaM7qNZJnmuGJ553nUotyRRKqYnFr7FgU5a60f+v9DmdgCr+bj5pYiRCEAGEFjT/0sHKKrhcR93MJAJF2I5iyS5fZG/nBQA9rkIS+3fVqjeaNnPgdLtkO4BFSLYhIO8SISi9wxpEIbPh/+i558hHI00z0Mx2vsFRIp8W0QV5AX08rE7ZsdKzpYQEi/3AoRkIr/o2B6S7RXj7NDhCEijR2c1CxQ6G5yDFEy170lJESthUFFiAGtjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB362586.namprd11.prod.outlook.com (2603:10b6:8:4c4::14)
 by SJ0PR11MB6768.namprd11.prod.outlook.com (2603:10b6:a03:47f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 02:33:06 +0000
Received: from DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a]) by DS6PR11MB362586.namprd11.prod.outlook.com
 ([fe80::71a6:38f9:43ed:8f8a%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:33:06 +0000
Date: Thu, 3 Dec 2026 10:32:59 +0800
From: kernel test robot <lkp@intel.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: <oe-kbuild-all@lists.linux.dev>, <linux-kernel@vger.kernel.org>, "Wolfram
 Sang" <wsa-dev@sang-engineering.com>, Srinivas Kandagatla <srini@kernel.org>
Subject: drivers/nvmem/m24lr.c:343:24: sparse: warning: cast to restricted
 __le16
Message-ID: <axDU22HfVzMg2UtB@rli9-mobl>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-ClientProxiedBy: PH8P220CA0041.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::20) To DS6PR11MB362586.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS6PR11MB362586:EE_|SJ0PR11MB6768:EE_
X-MS-Office365-Filtering-Correlation-Id: 2e4847c4-bda4-49a5-267e-08df50e5c307
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261009221227099003|261009223327099003|261009220027099003|261009221727099003|11063799006;
X-Microsoft-Antispam-Message-Info: swpgyJVQKzHqqiSOQYbWVLVuYcrhlotvXjKbSPWsRU7GVNooTOKrknEKTwDWNjjOWdgHB1StWkxLnhz8FuRbxHi8mbRGrlOAenC07c4xKXICHIcNX/tuYr9XxalYrXk/MYN2AjTyOYT6EWfoEIHoE/YP9TyduhCnTeyJBcWrtATEKBR/VAGJNeAtzMlm3OhSzFX3yWaEIcSyyddbY0T6wUb4RzWpu8BpHYSncCWR2ZsgS6cYxgZ+jC03WM+144noxH5TlL4c+qkbgNSnhUUJKcsdaNsa1h9qsprXHF72/v2R7esEanA+w7YZmI/jBN3NOImOhU+5wiTw5YfSmaROU3SbHkeCeZV3fpKKXFvGEqZI6mjeR4M7tinExFzVfThEbEBef7fznNsVV6fKthUNVsP8sg831Jo+7V2V+2hIhxq4XdQwRCla4u00h6572Lp77HHhQxeWmz6icmB6tjguHl9MYmtGbeb9zfK1oFsjUhXwirN1n2psqtQruP3qb96yXyykN7rn5Wn0nnYOBGFCD984cCmjeEBQBJvJYtqMuumW4J7DnY2mHMAVABZQsYd49BeMiPf39KTaShTWVQNdW21LJ+mDk2WOjBZOeQILQHjfOut7y+Z/DGfqGGbNIxFF
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS6PR11MB362586.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009221727099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?FP/NY8ykf2WxUrhWHxBt+cEekjuP5h+i70tAbSgWatDAhVtrNUmd8SyxK9AO?=
 =?us-ascii?Q?P696ZmN9dEp9qdTY1ox2ThVbFkpOs5Jx9q0eeHQZRsNXvNE3FRNxn5zlP5kt?=
 =?us-ascii?Q?LMp8AU9Zcw+JPZbc7m9ZLNjERL5tfJfZpmdPFUQiTd+6e8QZSTcqzKZlur3A?=
 =?us-ascii?Q?VOkyandcpYLpWE0EJYOQeKr1ycyU35wLor4PlrKEy/Qei4dad2YDhAQHVbuM?=
 =?us-ascii?Q?SzoBZD//avU3x+Gdq6umTqn7ty4iybAug6pMo6YXhrVWkc7HS2a9+kkFQ783?=
 =?us-ascii?Q?hyvdRSmwKrwsJm2/owcJpgp63RMEHR/DXVhstd6GZkjSyTtqhKk5QqRjjDOA?=
 =?us-ascii?Q?9RQAvyuOvHqTQukx/AIqy9gedWQt0aQyZIgawt+h5nmrGjFh5unTl5uFYxvy?=
 =?us-ascii?Q?Un2BZs0tv/T5AR5FF+rHjxWm7TCH679O8sT9lMaU4JC6JnsCLZ7zUWXKp3G8?=
 =?us-ascii?Q?v0KAG2srmPIg+N0NnFMj0u4ThKgu3Z1m88Sdy2duxtPibPw0edDQ6qqKUSok?=
 =?us-ascii?Q?dmbctFju2kZWNvE4xIRLzTjxmsgV4+CksJ+84K+Qf0aNcG7w6WN1oiw4U6A/?=
 =?us-ascii?Q?JL9Ojj8NZaoPxn0bKGhsR4rTbIQCKLdUfxUdy1ps0T5mDOXHIm38jq1dmUsU?=
 =?us-ascii?Q?DiJ1pPT4YtmHBYkOP8CjU9574QoA4NQLmupG94zwuwP3Q1VMUswyrhg9BkP1?=
 =?us-ascii?Q?65YCFIZz+bTUXtwaARM09ZqjH1hXuxIvc3XNlfyCXdiel4/aJ1/a6tt5I/V5?=
 =?us-ascii?Q?tKDEgkHqqdr2DLM85LHFKReGD2JBX0hEBk6j+EcTI2pJcN2HfSFqxzRL5nZs?=
 =?us-ascii?Q?IcPaEhFlES+TxbJdZk5kfSqRUZgPzlHftRW0dWNky+QelasEOIOJ4qAF2fNT?=
 =?us-ascii?Q?PAUHKhLvPyPWFyaRn6qzwJ3RE80I3yg47GLFDw2rOvWyIPmfMUGEvRs+XIKS?=
 =?us-ascii?Q?DC3CT10NfIPzgf2r90tmIQWTU8wu0VPIjdrCGHUMkH+v9jkuedekMFuGj/RB?=
 =?us-ascii?Q?mErePTdrJc+Fu5CEprWfVT8wNQTSuWOq+/yHRGOY2ciHYg/EIed0B27+DqqF?=
 =?us-ascii?Q?GMmiX+uQFQJIz4ASc2Ie5rXH7i6FJllpYcFfF2wS1B5LRqg4F2gWUFTtTAzL?=
 =?us-ascii?Q?/ZBGZdIn6Sbi/xIRAjm8pEtz5G7IRpCwfTKzpGc0xpr5FNnxWeBVTXLJVGoX?=
 =?us-ascii?Q?Crt1049osWrOQIePKX0p1vQ+DgX+a3c27eySgVNDJ6xdZm5LDAAxL6TWLWCy?=
 =?us-ascii?Q?2mwrDzhCVF6x4gwcX8JaPxaV5YvoDrghyS9MY5rBtMEbsdBPO9wU4TXZ9Uy9?=
 =?us-ascii?Q?Zp/PXIKVb2OpMUuUYRFI+A1Y1zPTNU0yu5Pg+8PhATm23uTKe4rFB8spIBxi?=
 =?us-ascii?Q?Ul/1wFwmCxaNEyD3urCeZ8FaAukFY5lDuziRfv+zISCKw4yOE7glIDOP5c7u?=
 =?us-ascii?Q?kqj77UfcqRcR7sTpiM/8227ixGQgCzEGOBTa+52+8MEzCZia1qkgX4dNL3+c?=
 =?us-ascii?Q?lNHlgW/BreXLHOuUd+5uHUxYpjclMRBx8uvQZhLlgFU+mXLwWRwmtXoz3j/C?=
 =?us-ascii?Q?4sI06fP/7hR5kSl4io/+w8NJAs+oB468d9sAe7ZvhB4enUNyghQETMpFEMQQ?=
 =?us-ascii?Q?hQOj7bFhORCC8aezxRceaBHDg/ybiqAxr7aIWXLUGrLBay2WeCEIitLKEcMx?=
 =?us-ascii?Q?Zqb5E/8IYAmAJxbTAcTKsA6h7oRLDPk/yr9H+kIrq4je3mLqgDQ1XZr9QeBd?=
 =?us-ascii?Q?arhOAlzR8A=3D=3D?=
X-Exchange-RoutingPolicyChecked: chHPrlyD2HVfYFxGZiEnhz/QkQx1YCxoIW8Q91DYj/2hGeDgoVrlnMLlf9LcIoQ1QqvjXRcXSAH5wmM2mGrAfxcJdo1ywrafilMx4GLLFF1aCDwpGGRzpmnSBK8Ty0neVjWPVMJz/6y6P9oTgkk/QKE5avpXYkwsHIL+diwLdSgNovC49+oANNpHngL+fD6ueXq+YFbIchZzX8F/vlB5OtML1p72rmbeFClDgeZpw/w3NXvOoBzK81AkZJ16E1rM6OP6vjmZxcVc6x8yvz5rb+8XxsmNsYb8NVLgOrgrJVZ//hpUzrsN7ssnXtZs0ffeJhp0+1BN0gPhRPWQNjzLiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2e4847c4-bda4-49a5-267e-08df50e5c307
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB362586.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:33:06.0970
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: f7eSNa8RMjGrmRXa5wor10h9JAHv/DYJKYSVfGIp/BN1OKRUzK6EKHxyEqWEoCO/qDq4JByqWeI/OpnZq9FdgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6768
X-OriginatorOrg: intel.com

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: cf09b7a05618bea99468b67fe80202efba1b48ad eeprom: move nvmem EEPROM drivers to drivers/nvmem/
config: x86_64-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202123040.QucVF99z-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202123040.QucVF99z-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: cf09b7a05618 ("eeprom: move nvmem EEPROM drivers to drivers/nvmem/")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202123040.QucVF99z-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/nvmem/m24lr.c:343:24: sparse: warning: cast to restricted __le16
>> drivers/nvmem/m24lr.c:343:24: sparse: warning: cast from restricted __le64
>> drivers/nvmem/m24lr.c:346:24: sparse: warning: cast to restricted __le32
   drivers/nvmem/m24lr.c:346:24: sparse: warning: cast from restricted __le64
>> drivers/nvmem/m24lr.c:117:9: sparse: warning: Initializer entry defined twice
   drivers/nvmem/m24lr.c:118:9: sparse:   also defined here

vim +343 drivers/nvmem/m24lr.c

cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  323  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  324  static ssize_t m24lr_read_reg_le(struct m24lr *m24lr, u64 *val,
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  325  				 unsigned int reg_addr,
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  326  				 unsigned int reg_size)
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  327  {
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  328  	ssize_t ret;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  329  	__le64 input = 0;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  330  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  331  	ret = m24lr_read(m24lr, (u8 *)&input, reg_size, reg_addr, false);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  332  	if (IS_ERR_VALUE(ret))
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  333  		return ret;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  334  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  335  	if (ret != reg_size)
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  336  		return -EINVAL;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  337  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  338  	switch (reg_size) {
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  339  	case 1:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  340  		*val = *(u8 *)&input;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  341  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  342  	case 2:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17 @343  		*val = le16_to_cpu((__le16)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  344  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  345  	case 4:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17 @346  		*val = le32_to_cpu((__le32)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  347  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  348  	case 8:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  349  		*val = le64_to_cpu((__le64)input);
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  350  		break;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  351  	default:
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  352  		return -EINVAL;
b009c1dbfc9854 drivers/misc/eeprom/m24lr.c Chen Ni              2025-08-21  353  	}
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  354  
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  355  	return 0;
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  356  }
cd5c5e0231c538 drivers/misc/eeprom/m24lr.c Abd-Alrhman Masalkhi 2025-07-17  357  

:::::: The code at line 343 was first introduced by commit
:::::: cd5c5e0231c538a5d2d4a73f3b3ffc77ff08449c eeprom: add driver for ST M24LR series RFID/NFC EEPROM chips

:::::: TO: Abd-Alrhman Masalkhi <abd.masalkhi@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

