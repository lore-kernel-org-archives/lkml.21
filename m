Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636301;
	b=X3IPGs/bzB6TG4iYs7XIInGrNzwAfhDXeb6gw5oW+ER7c8mGPnfUQuUCYCqnBeo3Y4Rp
	 3WhSCqDiiY7gGC9ulwDKRCe/ZPe6EvXtW3DjhG+M4ZJBBNq0HvN2OZJuZ8nqxS9RW7bO4
	 AA6Z24CKfBe7HF6L5fT0alBiBjlQ7pbYDPyD3gvA8mSPG3COYkibaKqQm7JFmejZ64xcX
	 Lt1muwpRgjD1XbPOsi2f2NqNZT23qPBQ3Vrm6SBfHrK53A61fWD2XZuUXJV278emmFBnO
	 Pe+UksGG5jw/8fYE9vMkaPhf/QIQSt6TFEIYSADCZbkqKEoHv4IGu3JRdD1WoFMy+4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636301;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=iGxWrEHl11/Adzn66pGEvF3vR8J467NTZIzWGKR3K+4=;
	b=vLMm42umYLVQjqh6o9rSV8u/ZSqJJUPh4l10bjle0PVkUDpnu7FfxQKfsHiQtJsUjrca
	 jDghRBrbvYrPDxkKrNTJg1km6R/lEZq8+FuNK+f5qvDwlF6aY8soFzDRAvlO0oiZLyit3
	 Um/sHRP0Qco6/aA+btcWw7qWZMhg41ef53lxbF1x8w2QQWpyKoNRolCIw89ZNKDUVE50A
	 7giZaDofHofU9tjZuM/xEJUYmqvTxTx4Lef9/LOrAG+J6XqnEfEi0SIcwGshcxRi7WN7e
	 ESWenxKFh0mkYsrCFmxHA8NftFrO7S6LNQ5fJjshYh1cyrQIas2aMf7WsuYiSdJAjtw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaW5IByI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89622606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89622606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaW5IByI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796636301; x=1828172301;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   in-reply-to:mime-version;
  bh=ttZoJImINGsh0CkobTJjqWc3TE3N6i6sA+iwwr13GEU=;
  b=XaW5IByI1TKid7wmIMid4B927sNGWnvrMUXd46CcKp39hCXAD6C/BY4T
   K3XG8nUWKsSU5/46MEHduFV0DhutZCiSvtoYE0yon08jQBnvb44ULSje3
   i1uMM4C6R0f/S+Cspgc4EGUDiyI8Vvu0Y/BdmpyhyVnYmthfNdjt3Itl/
   wk0hijfJef87x7G+MhkYTYrTwm+tckh6MI89WQ3PjRhNDOyhzuFush7eb
   4Voh8VQxMcX+hva1CP+xyEZz9scRNHzSKgst9tJ90PJjoVtL+dkF1Ywed
   fOEjdfBc/cyQFdxFjQJ4ZSlOO6ghTd3Vpow9Ho1f3YWeY8uuuw+jrEMOL
   g==;
X-CSE-ConnectionGUID: WEzwP4eHRDix7ZK5ThrE5g==
X-CSE-MsgGUID: wW19Q4L7TKOL25BkcUwrow==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="292618"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="292618"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:38:20 -0800
X-CSE-ConnectionGUID: Xp6EdMpjSV2CfsnSQYlfHQ==
X-CSE-MsgGUID: xfOpc+6KRISnLQ9U8tfGAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14557573"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 01:38:20 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:38:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 01:38:19 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.30) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 01:38:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u3n4viFCiakDR4/jRU5bW4YOwhPQKzAEp4DrfJn3d7Z1EToMSzuNNKC5JPMk9JVbxWqNxPjPp80UbOR6U5aeBOKVOXhvg8Bfa/8LNUMYaOTw3st5MU3Y9/fdGOq0WtqXLm3C95u0kDYmEd5GgHchL5NXbC7nbOwSEqHWDfANQ9UT9n9WIhk8cX1B7jPiJQ/fb+YxbRcNZEwyeu44Hhod27dLxXhw0AEBT6OOPA6rSFMeGU3M4D1KxcjYgFgLDeOLKuYDUJ7d0tZ0fSz/ceK8H0q9p06RxNBfDI7idExZFeXbCZeMawnm5pmbBirlGrXQFzydXRFOuOk4zmRAxecmtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iGxWrEHl11/Adzn66pGEvF3vR8J467NTZIzWGKR3K+4=;
 b=tyi4zut537qZjnIEMpOqqMxQSGxopbvpOZl0xVG4wkuI0vF/kPEJv5wB5CYhYmOMNqPJr6Cpe3OgTcBEqbEvGMuG+PA8l3+nFDoJBB3WCz9HoS1lMdxKA9asuISYazjMQ88EbTiqG9EkV1NPHIf1GIG78VK4XK53DcPqlpCmvIqJelsXSoVMHeEtSrd8lq7cCRp/xjTCjNwDt0bBZ76P2ZGyFd+aGPUyFM8MyxiweYNlMckPeSYuaciXdG4K7ITU1xLS2mkH+LNbW/XQQFPJHJGUEXpJNaplze7eMixbEl9QZv5/n3MBfN57L2p8jwrx5CfYo33VHwml+vueWmltpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20) by PH0PR11MB7424.namprd11.prod.outlook.com
 (2603:10b6:510:287::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:38:15 +0000
Received: from CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc]) by CH4PR11MB828026.namprd11.prod.outlook.com
 ([fe80::da9a:6f95:4772:38dc%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:38:15 +0000
Date: Mon, 7 Dec 2026 16:56:21 +0800
From: Yan Zhao <yan.y.zhao@intel.com>
To: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>
CC: "Hansen, Dave" <dave.hansen@intel.com>, "Gao, Chao" <chao.gao@intel.com>,
	"Xu, Yilun" <yilun.xu@intel.com>, "seanjc@google.com" <seanjc@google.com>,
	"bp@alien8.de" <bp@alien8.de>, "kas@kernel.org" <kas@kernel.org>,
	"ackerleytng@google.com" <ackerleytng@google.com>, "hpa@zytor.com"
	<hpa@zytor.com>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "mingo@redhat.com" <mingo@redhat.com>,
	"x86@kernel.org" <x86@kernel.org>, "tglx@kernel.org" <tglx@kernel.org>,
	"Annapurve, Vishal" <vannapurve@google.com>, "nik.borisov@suse.com"
	<nik.borisov@suse.com>
Subject: Re: [PATCH] x86/virt/tdx: Add command line param for DPAMT
Message-ID: <axZ0tfDRAEFOlhyD@yzhao56-desk>
Reply-To: Yan Zhao <yan.y.zhao@intel.com>
References: <20261126005417.976523-1-rick.p.edgecombe@intel.com>
 <awfqJfLIZkxprFiY@yzhao56-desk>
 <c5976899-c284-42ca-9a85-435395a978ae@intel.com>
 <axEeBMXp+0XsGCDr@yzhao56-desk>
 <e0a41ec8-d4cd-44e0-ba71-5e290da984f0@intel.com>
 <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b843d86d6014fe6f0d36c1965f1fc29a5ad16814.camel@intel.com>
X-ClientProxiedBy: SG2PR02CA0153.apcprd02.prod.outlook.com
 (2603:1096:4:c9::17) To CH4PR11MB828026.namprd11.prod.outlook.com
 (2603:10b6:610:50f::20)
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
X-MS-TrafficTypeDiagnostic: CH4PR11MB828026:EE_|PH0PR11MB7424:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ea0795a-864d-42f7-8507-08df5445d149
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261102130727099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: FdYm9IfENMaV6/pBesC1X+6ofX3gNY56/jgNPPV6zoRy891/XJQ5qMiw+89Cv4xl2/MTeDn02F+TRuEvgRtqH41zi7xYX95xOKj991pA45XEALN/arlWAfT51dhaD2iwbZhosVbUW6sGiY16mA9tYCpeG3IZerQENZKKXd4Mr57QJ09DCU/rL7Ksj3OcgW9odsNqv8zjJO3EEU7NxG0Ot2XFqppQ4P9mCimK8sNOSwbGSCg5vNAjnqmWw+Jx6bn0XVcylsH0Ca45n8IitwfGgy/ml57Qn+b+U5y1NRsahr6rtU/PARr4ehcg9NOEEyAK3bsERk4wSxJPNOU7SbEvAilniR4YmWIhVRSVz1XOhK4WKZe5oy03J6BMTPJLFlR+t2bB/x8dPvHFqsTi01KWSSxpjgRyuBk5jXsS539lsEE39ykyVsDOPRr1XBkKtTIfNZMIk07NbkQbfgIUl6DSIuyTvIbT1fUFdduU27mwzzQ9EaLs0YgcpZymuX/HP2xSfjQ36aYOIPjmhd31tSj7RV4QKv+OHSUDeY51KlrPEwt8B1oO03l4s7GJmzc2OCVm3v+SgiP5p2uQH0WR8brwFG07XjB0l1H/arwbOc5ZFK3G2XB6z8DiiTx75rzsQ7JO
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH4PR11MB828026.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261102130727099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?GdYvVd15VVQgwi8hxdW7mo1uHhKl5DRXJ88vq33CeSISZwBkgUpv4OdfG0QX?=
 =?us-ascii?Q?V4+0jSr5iPephfUfq8CXsvJbvwpmAMmJ56WIgXyBlADvG/8F82iLmdZoHbal?=
 =?us-ascii?Q?1MLANZ0LI0FMVBn1+nsc5Hy0OTdRa3La1k14YHjxtWePcvgJ4qHG0jqXmyKb?=
 =?us-ascii?Q?F9lH//ni6QLewlmXBxfGuDWP7cVw0Y8crJIW61x99PaMWPpHtsmke5oBomKo?=
 =?us-ascii?Q?CuAsYkjYk6KxU8jQExyRuhdhzGGy1CwqsqFhcQjQ5mlffpwiSH5uNIcmgJqZ?=
 =?us-ascii?Q?2BcagUXE6JhzaGlhoVJ+IcXzT/X7Z9IrvteSvCwzjC/TbXSalWD9ce03Zyzm?=
 =?us-ascii?Q?0kpPd7j315gD7KF3DlR9AXkLQPzwOWluQsa2xX4pvqZ4kKTy8UQu3YmLJTEH?=
 =?us-ascii?Q?oQRcilxh4E2KJdOjsKZHG0Y6uyN43rEbZlai7zdjDBe7yPjcHugS+7M5wV19?=
 =?us-ascii?Q?X2PcxomXo4S3PKCvDRHqAI/R7J5Ehk4oGI73TmSsQ2egU6L4+omG+vHRX6wc?=
 =?us-ascii?Q?MX5srQERLP4Fe/RsXR3AXGR9lWO4M/qFwYp4isizRC7JKmYx8Kr+/ZmFCT3f?=
 =?us-ascii?Q?61UYQM+mY8OwjgXo/I4Lvd9RCtsirOqLm34S3FZxWSSnOd2X6zLHM5SE225P?=
 =?us-ascii?Q?cs1YBb9iHEVpA+2t5GXyaQaPzQu0yFANsKtbKVi85upZ+tkAD/Zg7fbHLvsm?=
 =?us-ascii?Q?63T4T9ycCsvsS5BihgfCd3FjY3tOjkUbIxi4WNyut/iUb9gCq3rAbZK0ZyI4?=
 =?us-ascii?Q?hUSlGOrL4+nukH1MPqxIzzgFMMLY13ZjhlXX9d+3in+4sojohC4Y1VLnH2G4?=
 =?us-ascii?Q?397+v088l11X45GzbG7+LBm/1DorWkd7dFyUJ1dfklkX0VQ85G4Xz8lTOeCE?=
 =?us-ascii?Q?FM5pJjA1KsWDQHHDkz2zzxmj64IwtNY9LpHUlNHcRcOGkV/DblNac6CEfikt?=
 =?us-ascii?Q?SJETl5+lbeNcOUbA2Gicwz8Tu4DULBLAmHJnxoWcqMbfwM3wsMENX5nJgUhj?=
 =?us-ascii?Q?2AHZeJSMHyAFRBd8pv8/YPxvRgLddMmwT/RakWagqrVIxL6X8KvJjvEzW+TE?=
 =?us-ascii?Q?J4TTGegs3UAaXvWL8h1DF+nkPNCZnxBVwFwFuVpGWPmQf7B/NXSwxttuKQ19?=
 =?us-ascii?Q?ddPqAeNhNurFlXcjG5DZa6+xQu7nNOrLgX7HSVnC6ie8Gu9/HquqnwN6Uii2?=
 =?us-ascii?Q?9BK14oSCuENYCoaZok8zTbH8F9MmslWg1bVXYKbDTzSa6GGVCJkY4vb3j1hI?=
 =?us-ascii?Q?WKOE0KEmF0HAE0VXqrQcVGwoEpQtlydkB/tFTRwoQiD/+1Nr7JQ8vaTHsZTC?=
 =?us-ascii?Q?ta0bslnraGSDUwsRdX67csP/rJ2tOy2wd+3Iy66c9suHrhrk8HXp6pVURdWi?=
 =?us-ascii?Q?kYvLJ2UhWlM8yq+1lheOKHO+u4n5sZfQyzxgB7gbWEb0modylVstHQx0tHJ6?=
 =?us-ascii?Q?E46oQq5XDUU0ggdWdDoellxrNLEogKy8LCmpA3QmLOa+XkfH283Jc9q1BTLj?=
 =?us-ascii?Q?n8K7ns8/JLelUVtdjJ3D1Pac2PF3qniI+o01HoOknyFOTH0BNy/aWt+blquj?=
 =?us-ascii?Q?4CCy4jXeGtbF/nUxhgqpKZJvivmp13hWiaol2DG4a6LavJF0+BKeH2f4mXnH?=
 =?us-ascii?Q?cce237we5QC8qqNPaV6vMhCuvTvXMdVnh2OgC9xNeB6QlPdax4krbUoiWxji?=
 =?us-ascii?Q?vWqU2VKug9Nw4v/JMOiCnO8XqnCQ9MrM4efXcSNoyZmjnGUtll/dWvgRQ6iY?=
 =?us-ascii?Q?7h2vaa0ADw=3D=3D?=
X-Exchange-RoutingPolicyChecked: avwrx/kmXa4mzp4Dzt4rbTBJG11Q0aqjjsvyQhGL35mkVOb6neKZbKntWX0yHiN3SmaYiuRoU+AkngrcWSLpfBocq5ok4wffeb+yoecVL6+9eKUAjedu+Lm21D+TrBJR7sEgRp2AHWQP+nfMah5czK8MVTPMf9d80egQ5+5XIHin5OrzpfgLf6zCn39Kf1QAck0fP1qw9E5FSE+rqSZLfiD7XhNSSc2ZRmCJQVRnCmwWJBDGX+sV8nVCPMDWujJccLeSsY8wGlCT3/nhnxJ3FDW3dNBHGnt4Hu9mjX6f4/2p4FZiitPyuwrAM4mQeSGpla3DE05r9wjotwaDLfjTLw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ea0795a-864d-42f7-8507-08df5445d149
X-MS-Exchange-CrossTenant-AuthSource: CH4PR11MB828026.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:38:15.1971
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +AZcoZnIqbGE+mcMDHB4IS7qKWwLTo9s33XRPnnmZfqONWZbnIxSnvVz7fKv6tDg6sgfTWR3r5gI9dtDYd5J4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7424
X-OriginatorOrg: intel.com

On Sat, Dec 05, 2026 at 02:44:55AM +0800, Edgecombe, Rick P wrote:
> On Fri, 2026-12-04 at 08:47 -0800, Dave Hansen wrote:
> > On 12/2/26 23:45, Yan Zhao wrote:
> > > Besides, Sean previously pointed out it would be better not to append DPAMT
> > > support at the end. https://lore.kernel.org/all/aXqSg2nUSYJMbcXT@google.com.
> > 
> > I think this is one where Sean and I disagree. He obviously owns the KVM
> > code here.
> 
> I think Yan is a little overselling what Sean said there. 
Hmm, perhaps, especially since Sean confirmed that his concern was only about
reviewability :)

> He did want us to make sure the code didn't need to be immediately churned when
> huge pages followed DPAMT. This lead to a preparatory MMU refactor series which
> is now merged. But then we split up DPAMT and huge pages again and upstreamed
> them separately. So to suggest he has made some mandate against splitting up
> seems like a misrepresentation.
The following comments from Sean led me to conclude that splitting DPAMT
handling across patches should be avoided:
    "with significant changes between the "add wrapper" and when the API is
    actually usable.  Even worse, it's wired up in KVM before it's finalized,
    and so those changes mean touching KVM code."

    "It took me literally more than a day to wrap my head around what actually
    needs to happen for DEMOTE, what patch was doing what, at what point in the
    series DEMOTE actually became usable, etc."

    "In the end, this fits nicely into *one* patch, with significantly fewer
    lines changed overall."

If we split patches according to DPAMT, the patch to introduce the DEMOTE API
would be roughly the same as the one in v3 (except we refined warnings), which
received the above complaints from Sean. Would that be acceptable?

> Besides, that reads like a complaint about reviewability in general. The ideal
> splitting for making something reviewable takes thought. It is not something
> that comes from hard rules.
Hmm, could we make a decision on whether DPAMT is supported for the initial huge
page series?
My feeling is that it would affect the reviewability. See more below.
 
> One thing I'd like to hear is the diffstat Yan shared, split between KVM and
> arch/x86. And maybe some more context on the KVM side changes. If the addition
> is small on the KVM side then the concern might be even less relevant.

Currently, we have 3 options for the initial patchset:
1. DPAMT-off only
2. DPAMT-on only
3. DPAMT-off (1st half) + DPAMT-on (2nd half)

The diffstats for the 3 options are:
   #option    |   arch/x86    |       KVM       |     gmem
--------------|---------------|-----------------|--------------
1. off-only   | 43 (+)        | 365 (+), 32 (-) | 112 (+), 17(-)
2. on-only    | 78 (+), 4 (-) | 434 (+), 42 (-) | 112 (+), 17(-)
3. off+on     | 80 (+), 4 (-) | 429 (+), 42 (-) | 112 (+), 17(-)

Legend: (+) stands insertion, (-) stands for deletion.

Option 1 "DPAMT-off only" has the least code and saves 1 patch under arch/x86
compared to option 2. For the tip side, option 1 is a clear winner.
However, it may introduce slight awkwardness in KVM:
- It still requires DPAMT-related code to prevent the mapping/unmapping code
  from invoking tdx_pamt_get/put() (instead of relying on tdx_pamt_get/put() to
  bail out internally since DPAMT is disabled).
- There would be no .topup_external_cache() for splitting, while the one for
  mapping/unmapping has already been upstreamed, causing asymmetry.


For option 3 "DPAMT-off (1st half) + DPAMT-on (2nd half)",
- The implementation in the 1st portion is the same as in option 1, so there is
  one patch in KVM to prevent tdx_pamt_get/put() from being invoked for huge
  pages.
- The 2nd portion requires the following changes to enable DPAMT:
  1. x86/virt/tdx: Reinsert unused pages back to the PAMT cache
  2. KVM: TDX: Have topup caller specify whether min_nr_spts includes root SPT
  3. KVM: x86/mmu: Allocate DPAMT pages for vCPU-induced page split
  4. KVM: x86/mmu, TDX: Introduce per-VM DPAMT cache
  5. x86/virt/tdx, KVM: TDX: Have DEMOTE SEAMCALL support DPAMT
  6. KVM: TDX: Turn on DPAMT for huge page

  Among these, patch 5 requires modifying both KVM and arch/x86 in a single
  patch to ensure compilation passes, which I thought was the source of Sean's
  previous complaint.
  If we go with option 2 directly, patches 4-6 would be merged with the
  corresponding patches in the 1st portion.
  I am also not sure whether the prevention of tdx_pamt_get/put() in the 1st
  portion and the addition of DPAMT support in the 2nd portion would negatively
  impact reviewability. At least, we need to be very careful when writing the
  patch commit logs to avoid bringing confusion to reviewers.
