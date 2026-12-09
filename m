Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796794480;
	b=5eUu6mbKgcgwO1m6rt7tvnwiqBupk4Yhv5uXqOfcCM30PDGqb3Lwq692RCO7qvX5TWZ2
	 vwrChQdGuW0daz2OCTrhsivk3GzdO7Djow8FC21+LgZEmte/SCzW/xrpuD0GVboMUzDUu
	 BBgRDHYwM+Nbv7hcO4VRRZqo9qOyKySuRawLgnfFUciavvB05gkM3AU22R5hB6onVpkyd
	 L4+DAGShC7N2TIrY3JMSAbTQPJ/48T87c5IaXPNVCDnobPn9yreKwwgDOTbYPmg9AAMwQ
	 0JESMf3TrUJfLOUbU5+c79/DqD/kC1K8Gd7e07hCUWUECNN9/cKKS4GhGJa450uGyfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794480;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=+USOt5rG0YwvurcTP6fxZfqHqVcjtgk1zlHsSGHdEPQ=;
	b=3ZagalameJsT75vptJ/pO9eMkJMGJCq+qvbWAknVxu6aOTMOheE4h0AJ5P6zPF8ebDji
	 0E4HnI2eZcdIrT7gzgfpOhRIEbeu9oE+cmyjtzuHESPvhxyM1OwBeUV42UrObq22pGp+W
	 Kf5rzCBq0rUnJwqLK9r6eFKHHkYMP6IohQJYbx0Uy/+ozQ7FN/OlUYxLUeQ+GdV6k265l
	 +KVkE6b2smAL4AGuBvQbhWtF2cdKG/bB7ZUNt04Ilo10Vo2Q2Tclzjh9K2uMcgYrMHaLK
	 1oh0s26Nuqgby5JyuIToBIDLORTdk0Zjw4JJ26ElBsUrBlDH62cC5UeR044VUSolX8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iv0sH3qh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B6D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11B6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iv0sH3qh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796794481; x=1828330481;
  h=date:from:to:cc:subject:message-id:references:
   in-reply-to:mime-version;
  bh=+USOt5rG0YwvurcTP6fxZfqHqVcjtgk1zlHsSGHdEPQ=;
  b=iv0sH3qhkfA+8SNBKAqrsJUrYepMrt5CX684U5nPp6XRVCUeD/zAj/tt
   M9PANoV10NOLgFkvwPGQMo3EaH7q80fd5yJ2u+N9EFio85UaqzHeMbdXK
   gguOvnCPq2VizAC4sfgr3ojKeDV9c+jmdLxV4HRP50KGf4HHtDMhm15/B
   oyBltfoeaWxJXcbcn/eBcnF8cYWizRa4D2BBnsCYo84qOs+NUXuf1Dr4Q
   /Md03PDVZI+EEvgQZE1bi7Y1yErBBGE2drAYM2Meu0/aUCcLiXlBjGLpX
   j7hemEJX7elD4SgqrTihuR1e0Sw4zuQ1YABSYO+JF/4UzlEqqR7BjIh4Y
   g==;
X-CSE-ConnectionGUID: +y+DlbUCRXKWERP8Y5ndkA==
X-CSE-MsgGUID: Ty9v8+YAQluD30AOdBvyPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5642925"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5642925"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:34:40 -0800
X-CSE-ConnectionGUID: Lr1LQsDBSjmDfY1OZNSYDQ==
X-CSE-MsgGUID: 3U/77zVnRCm7bsVHN7yULw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15069558"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 21:34:39 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:34:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 21:34:38 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.43) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 21:34:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DgJwALjQ/FIrb4j89XtvxdIIdDGnSR2Geh9QKZbJVlsYj5yeaAXkb5QRS4P6wrG2FFksKMH++M7Q63l1eVKh8Wiy7G7Ow0rtOvlQXWPQZwyWB4LeL4pUvRuPaLioM9HT252pZDtmffZa0RJ/Wzq8fsPZdSfeq8l3aAm9/iCn3EKqHNPqhQZnmMt0j4f06zxrdwvQwgqu+K1IoGcWIv6xKB6gjwIOFOsqEbua4Q3pepHhKKsSrUpkngCgNe4g352LSbMDGPIJaxi5MEnmku4eS2xG+vrJcockw1PscP25P3ax1VnYNtR+V0WF40Ia8OPRXVTkFpAyOS/KKWRof8vWxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+USOt5rG0YwvurcTP6fxZfqHqVcjtgk1zlHsSGHdEPQ=;
 b=QeQ04Wem56FGVsrDgutX3GfkluXZSDvUDmTO08+UMySm3geILVd9VlMkUgu6Z4UxDTB0sDJ34XlnoC5L4IXcgaF940UUm3qZQp2ZOKyLOEgQSiF0OBtI/VmdZeMTxkUyQ85KGHI49iWoT8++B896AWHFI+uKlqP0JJuZoz53Bd69+HLsf2NppB+4NOO7zecEzdpjheCUgU3nO4BDDL2CMKjBnyLPvscUeojtyoBBz7uudxnvTNHsTKIpzjSpRW3UlQn2ujVh+LR93K+s1LQkdc1Ryoc7HGWgBuOgnO3sMWLpdLKIcDKteho66eMu0RtYRPCBy4qKbPdHTTdH6ExHlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6020.namprd11.prod.outlook.com (2603:10b6:8:61::19) by
 CH0PR11MB8192.namprd11.prod.outlook.com (2603:10b6:610:191::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 05:34:31 +0000
Received: from DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765]) by DM4PR11MB6020.namprd11.prod.outlook.com
 ([fe80::3058:1480:e4ac:5765%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 05:34:30 +0000
Date: Wed, 9 Dec 2026 13:23:32 +0800
From: Chen Yu <yu.c.chen@intel.com>
To: Reinette Chatre <reinette.chatre@intel.com>
CC: Chen Yu <chen.yu@linux.dev>, <tony.luck@intel.com>, <tglx@kernel.org>,
	<bp@alien8.de>, <mingo@redhat.com>, <dave.hansen@linux.intel.com>,
	<hpa@zytor.com>, <fenghuay@nvidia.com>, <babu.moger@amd.com>,
	<hongyu.ning@intel.com>, <x86@kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v10 11/12] x86/resctrl: Add the ERDT CMT scale
Message-ID: <axjl1H4oHcaL3GkR@chenyu-dev>
References: <cover.1793864720.git.yu.c.chen@intel.com>
 <051539a40e662d6cf0a9f0fd35204f23571137da.1793864720.git.yu.c.chen@intel.com>
 <b880dfaf-90d8-4a68-abef-5c96e8da9115@intel.com>
 <awwSwTJbyedefLow@three-body>
 <691041de-3936-46cd-ab1b-7754e8a80328@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <691041de-3936-46cd-ab1b-7754e8a80328@intel.com>
X-ClientProxiedBy: SI2PR06CA0012.apcprd06.prod.outlook.com
 (2603:1096:4:186::13) To DM4PR11MB6020.namprd11.prod.outlook.com
 (2603:10b6:8:61::19)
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
X-MS-TrafficTypeDiagnostic: DM4PR11MB6020:EE_|CH0PR11MB8192:EE_
X-MS-Office365-Filtering-Correlation-Id: b4e21442-f482-472e-6caf-08df55b61956
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|23010399003|366016|7416014|1800799024|4143699003|11063799006|6133799003|261021121427099003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: l2PXCMrZ9MlIZoS7hPVk0PHocuSp8xYCGVnzKw+iPgqLoEumR5b0OH/gWWsppR5UZte339wu97pLJDsOJM3i17MJ7zhYUI+LYMSg1Kjh2bRg3aDHRlQixPFTdunrq5K+VFFf8cEicqJwqs6RdNhlg4Gz8r9pEvubInCpHTdxDAAnRVQwKyV/TJtXQD5jXpucGRhrWdLR0KoHN4Jg8eBPCJGzuxSzI+kM//cC4Ngwo/X29mwKsdH0GIGBFoabRbGoHZ9uTZeQWgaI40g7d3meNIybyyCT/CZgoUtTu+egR5DQLYBC3GzAwj8g5v6NlEdsEVZ7evlQz+IAqyzpu8XaHcEYilmIxzOGVHWTFvFXoIc+rfXA4VFlDTg15m6NVVzyE+dEQZNnYwouXi40mSvCzP5vr9VtkfaUNmWUaVDDuYGGP5hK5FYyXlbN77szvwzV/61ZuCzrV9u1sTFSmuxjV9XXePZsBPNYjrk5iKhaxXZg2f+H3BsUbsp2hR2LpenX5cqwjld+PLWkNs5cbCsBK5QCLsJB2YKuPE7XkWVZ/ojY91Gi3dgeZzsB7XWhft0ypa033+6Ndc0z354CZpWlfje8VNsztDG+FjJScqgQKxVfvni2p1NAdpzeQfuws9/DBfBbG2lLd4LjwbgbIcHUqd8PaiocYbZBvc+uvUhLCOM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR11MB6020.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(7416014)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?N+YzIktgWKql6tPjWcpCwtFU44I3jKxCXqBonnGsCHcfffQzadAYj3t/GVG/?=
 =?us-ascii?Q?ZHsTmh/DJTA3pf4K/8v3OEhwxcLCl7uVi0qBdgaKKqVUURJw5XuOEqGk3I1E?=
 =?us-ascii?Q?WhBmJnenNfoDnM4D+t8zjskQJ2UatXmjN/Qq7L/F3EByxGr9FBNAzpMRBRYA?=
 =?us-ascii?Q?aX359+3ulejwtBg/A+1g7qWml7JfgySZW7lEwuqB2ZWRZ7rcUTJl8BEiM0hx?=
 =?us-ascii?Q?zUTyGDk9RznjkHRwkrSdG8RdveDZm+f3Lejf1eZuouJuXqoJfjMEibfGg8P7?=
 =?us-ascii?Q?gHyvFblJHfiHSoH41ynkc/ZR19tMctCzsJHLrbPLSL9MnW5vSkQzhGgDpjl8?=
 =?us-ascii?Q?tgItqs1i1J9i172Dv2UYSZL/RmLcNVlW5zgbFpEehXdr/ewwzBgg+8DMfi75?=
 =?us-ascii?Q?lZqlwemv6Q60N4dq3587RIty94xRx8T18hnLonS28I1bwJEsadNnNRZfAn2t?=
 =?us-ascii?Q?5+vlYT7sPT95H6pLjhGDcHAIlerGjD4uiDMw6UtQLmo+Vy05wyT3cdKQmbOk?=
 =?us-ascii?Q?39U9P8A1IFUeFrCIQXMAnLIOITJ0QF+jAUTPCZe2mbVy9kMtkYW2TssOqXzF?=
 =?us-ascii?Q?sinKb2X6EImjRblUb6eOcTe7rcupuF5mg+UqD7u1tluTS54//ppeUpOu3c0n?=
 =?us-ascii?Q?8wAi3NK3tUE8D8vwX1u47FX+VqFC8zIrQTyupJhW4eXLHlMJ6Qay3sBb0rs2?=
 =?us-ascii?Q?U8YbJphpLBxr+Z0PZmensZYH0U/kWlnbe1mYcx6M2Gm1mGljSUU7m6IpPkrt?=
 =?us-ascii?Q?aOwyRaIUIU1NYZqgaMdoYlDiBbMYAqf5g48ZaO6YQ4mxyRvtHPf6aJJ4oFJ/?=
 =?us-ascii?Q?zXD10fy7gXml2RBJRgI//51hb7s6oLOC4uPDh3B97LSJAtwJF+IfWV5oZWFR?=
 =?us-ascii?Q?YoCrYvABFba5jw7S/RvLUpI5exjGSB3Tdi+LHDJjCcabUlX+xGkT9rz+C3bw?=
 =?us-ascii?Q?MiSNRAAPCyDFceGfQHMXO+086FmI9H0LUgLZo9wRAlBr2PGognR65xD4O9+R?=
 =?us-ascii?Q?ggKHMRh16o+e8SJwlxFcYXqCn55YQDtq+ViHH+1/XVfVGpVHog12jOBc/MDa?=
 =?us-ascii?Q?jyuigvNDanYMe4OByQsR6lF2nqWQkcUtSQ8WPMLvLrcftyuzwfTP05c/66kp?=
 =?us-ascii?Q?//xqmhAdNrKPtKfKhhscM1WVFoA+imPZV7CE5BNEyAs7pVfaIgFF6ZOk1YNU?=
 =?us-ascii?Q?JNWDhO/RSfGQwRC1wG3CdJ2PZUoAlJTICSpUVrcKoSzDrhsWxt0O1fscCjj4?=
 =?us-ascii?Q?U9aWIo4g+7d6iwDeCT4S4nfgyEj+sGOVQM48wejRHkZbBHcCBBpKk31Hytaj?=
 =?us-ascii?Q?08hB4Bet539QGv+DgfBB5NBoY+rBwS6CQ7EL9weK/u53Byq8owNVio3RQlOF?=
 =?us-ascii?Q?ACI8/Ohur70gubU1t8EwOCIL/AWNuCmFCkPNc6LmYCiym1TPMAfJL5anS2Zn?=
 =?us-ascii?Q?ZSnmyGDJNjZxCMOLsBkdKUOqGeL+6NyqGzcW0yrYaCJcNAxU6/KvRrdIMPo8?=
 =?us-ascii?Q?aQEnbyBSFMhx6fi+AtHScvsQsPVHzI4i9aF1MTq3K/tm21GwVA/n1MqV/Z7w?=
 =?us-ascii?Q?qs1IARiNqJR68T5Lq4XVOn8pNJ8xu4x8NKCZ1Ekpa8LGts9f/C6+m6yscooj?=
 =?us-ascii?Q?PKeq1ZaAKWPLm2v3FzdIgLGEr4oU1EkxNhq8FzK24WR7NkWgOtAtuCtfHUkw?=
 =?us-ascii?Q?UCxbbY8yU9W9DDk9UUCOMuuBm9EgVFjc3LsRHfu3X3JDDKIzN1rQ5fhuTWBF?=
 =?us-ascii?Q?tgXedtw7Vw=3D=3D?=
X-Exchange-RoutingPolicyChecked: fHEX0pDtf7xg78nvb7A+XY5iASM/oD1ILYhX5Sf/YlL3XMzzcVYjXxshK/9M+3/n1f4WwbpqlFdU+7yyoKjyfeaL/hf49WALczAPc9gBouonbMSQBKfVCSjblgDIMguOyg2SZrjFkgA3K1RCoaY8Le2bj6v4315+sWV+2L1A5enDGon8al84StcqoUODQIyXzIi4GWOiRSicJ8GT0Yb7cVfJ/Ll/E94bk1piDazgDaumHEm24j0E1sOez5Uoe/2BIzUZFTzWahVAQGBTb8WhJNm/KRJZZwGs4iKuxOQ7oMffNK2bb9G63cI+VnxJJyE8nvbUARYlts7eplq2oobFjA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4e21442-f482-472e-6caf-08df55b61956
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6020.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:34:30.9127
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: daY2zyPv10dwNdKZ4pZ5kT4Ihr0jUvwqv6z+X8je75Ri0sqGVUepLAEUobKzyN2H5N0luHXhXjTqIkexE/2mrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB8192
X-OriginatorOrg: intel.com

Hi Reinette,

On Wed, Dec 02, 2026 at 11:13:25AM -0800, Reinette Chatre wrote:
> Hi Chenyu,
> 
> On 11/29/26 3:56 AM, Chen Yu wrote:
> > On Wed, Nov 25, 2026 at 11:12:42AM -0800, Reinette Chatre wrote:
> >> On 11/5/26 2:09 AM, Chen Yu wrote:
> >>> The limbo handler polls the LLC occupancy of limbo RMIDs and makes an RMID
> >>> available for reuse once its occupancy drops below
> >>> resctrl_rmid_realloc_threshold. User space sets this threshold in bytes by
> >>> writing to the "max_threshold_occupancy" file. The occupancy counter only has
> >>> the granularity of its scale, the number of bytes one counter unit represents,
> >>> so resctrl_arch_round_mon_val() rounds the written byte value down to a multiple
> >>> of that scale before it is stored in resctrl_rmid_realloc_threshold.
> >>>
> >>> resctrl_arch_round_mon_val() uses the CPUID-provided scale. LLC occupancy read
> >>> via ERDT is instead scaled by the CMRC up_scale of each ERDT domain.
> >>> resctrl_rmid_realloc_threshold is a single global value, so one scale has to be
> >>> derived from the per-domain values.
> >>>
> >>> Add erdt_cmt_scale to hold the largest CMRC up_scale among all ERDT domains. Use
> >>> the largest because rounding is a floor: a larger scale yields a slightly lower
> >>> threshold, i.e. an RMID has to drop to a slightly lower occupancy before it is
> >>
> >> Regarding "a larger scale yields a slightly lower threshold". I do not think this
> >> is universally true.
> >>
> >> resctrl_arch_round_mon_val() computes threshold using
> >> 	threshold = (val / scale) * scale
> >>
> >> With an input of val=100 and a sample of scale values the threshold could vary:
> >> scale = 30 -> threshold = 90
> >> scale = 40 -> threshold = 80
> >> scale = 60 ->  threshold = 60
> >> scale = 100 ->  threshold = 100
> >>
> >> Above shows that it is not guaranteed that a larger scale automatically yields a
> >> lower threshold so perhaps there are some built-in assumptions in this implementation?
> >>
> > 
> > You are right, previously I thought the larger the scale(denominator) is, the smaller
> > the final value would be - and that is not be the case according to your example.
> >  
> >> If all domains actually have the same up_scale, then that could just be enforced
> >> directly instead of routed through a max that is not actually a maximum?
> >>
> >> If, instead, the maximum scale is a multiple of all the possible scale values,
> >> which is the only scenario under which the changelog statement is accurate, 
> >> then that should be stated clearly?
> >>
> >> If, instead, as the changelog implies, scale values can be arbitrary,
> >> then using the max does not seem justified. 
> >>
> > 
> > There is no description in the spec saying whether each CMRC could have a
> > different up_scale value. Let me check with the silicon team whether each
> > domain should have the same up_scale in the CMRC table. If yes, let me change
> > the max() into a sanity check. If there is no answer on whether each domain
> > must have the same up_scale, can we use the first up_scale detected, just as
> > the current code does in the legacy MSR-based path, using the boot CPU's
> > boot_cpu_data.x86_cache_occ_scale and print a warning?
> 
> Let's start with what you learn from the team on what software can expect the
> relationship between the different up_scale values to be.
>

I got feedback from the team:
Q: Is the CMRC CMT Counter Upscaling Factor architecturally guaranteed to be
identical in every  CPU L3 RMDD?
A: Yes, it is guaranteed that upscaling factor will be identical in every CMRC.

So I'll add the consistent check for each up_scale in the CMRC, rather than
taking the max one.

thanks,
Chenyu
