Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029444;
	b=LJf71SginrmC0rRyZrmYZojt0O1aEPch9RI7P0i0a7n1sxzvYJUdxba8QRwAiYXIrpnA
	 ZAhIOjcxTeIfzMyej2xwU+kqfiA9EdP3uhr9mvVzap3dvZuD3Yx9oKIhjontAxdtNKTLO
	 ZRfJ2AynCoXLy0FXSWcn9rAOJasFjJ/dfRKNj5O50DOxSaSgiEpcNwL+aAC7zLe1TN0QU
	 fDA5tOv/vybzJfSMoODNC1BfXmAJaZswvSsHf+2C/g1hgcN6DsUBY5OzyM6ttELNJRUIw
	 oZ0J9FOnTY9NIKNg37BtUY2x+uJGLWUEKoVdZZdu25ljZKo7+4m99oBcOGvBMUWTnwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029444;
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
	bh=JRChXX/7LZB0qpucxsazJheTzjeZpMPwuiJ1+n8XiF0=;
	b=l8nwZpndip1NplvF+bySN9hS61XkIm/aQ4rYMEsPQ33tOiX9kc1N9KO6vzEQJLVlISd7
	 umyYCddf8tiOEfIbyrYQVRoJwBc08ub4PE3aujkdGZcWAOurbM4KytvAUdGhtnN9mxlzL
	 GoaQDFY80dfu+5YHA9iRxVnSqHn5QAhH8oPAump+0bK+CbUzyqIYqiVleUqYONl1mdQ7q
	 7eiUQZ79qEQnLGaKSvyTA410dedELQ9KZ/2D7hRBAcspIl1e1zgw6CTvMzpUapqjb5P8f
	 GRihcNAiEBzGdTcn1W5IL6x2ccVUAoy9X8JCaW/SwRy9SqaSSFl8f9TKAf/PhZQ2yBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mU4ej+O5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F8B606A31D;
	Fri, 11 Dec 2026 22:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F8B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mU4ej+O5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797029444; x=1828565444;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JRChXX/7LZB0qpucxsazJheTzjeZpMPwuiJ1+n8XiF0=;
  b=mU4ej+O56fgijaPVv3rGzGoevtRc1jSENMdwF2pUncD1P92+gzyLSin1
   p5vsoe4Z7D7IRd2FYSRGhLGVs6oNYRIFLtuazlDPfTFJfZ1jw/RLhbhn/
   pe/VIMiSIivP/0eWP+6md6FYLTx4dOzGruLNTDhZV+l5NlkFxC/tJHz5U
   TzuePgWHXCPzZZYxUdQsZNEw6JJznPA03Fs4n2LWwSKlSYEyQCs7rDv4x
   SB8TOgzf1Wwum22IWds2eT1BBxQXM8uJZwTzzZrNWHnoB/1m2jb0rKRPs
   GrZwqX9FnK8gVSgpEjE8EPOBYmqgE6ezMefO0Rhr9naZs6GnNfaPnBQ3J
   w==;
X-CSE-ConnectionGUID: H1TuATxyRyakUAuWsVRXpA==
X-CSE-MsgGUID: BlzJ1ITASM+Sy0sSIZiV9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5977638"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5977638"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:50:44 -0800
X-CSE-ConnectionGUID: tcj565/QTDG7dZcGnHKe/g==
X-CSE-MsgGUID: Pg4SCDN5SZuG5IKxmlE8Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15901290"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:50:43 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:42 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:50:42 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.33) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uSDmb1rb5fr1vSSS9NnBJqtc5K3WA4XIJI+l8dz6ImOI6CzYe9B3Ck7GaBYtnE3+VjSsOuV41wAE6aoxP6bV+2K16yLF4RTXCCtQij/d5KX6+TG2qpTxu8o6Y18Dtsejw6N8O30oWyBNGsGoVrC3AsSz7GNPH02Ri0fR4pQ1MRtc9OlPB7UCvD1w+21Pk0Den6VaEGcvahxdgNxnr9CYo7gxT74Xc896UkAWll1qY40CTp0G/DrC5EbL74JWMpDObMBS1DTmfMUeTkYVKrTy2OoBPpUUyBO7C+bKeRg0bfpIgVTqruv9ldCUreA9uV92UxrhlaCrt8/e5ZH/MPO9/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JRChXX/7LZB0qpucxsazJheTzjeZpMPwuiJ1+n8XiF0=;
 b=w8OJHOjMVX4ddhPMGE5K1T6H+8qcT0X8eDgL9OXl9Whx8gS+nz/4yXuIe9NEH7exfJVYzND9von5CI/83NdwnOaU24pexMO8cR18X3ianagN7pF5M6eQiNUjoeBN+eOaiqb0NlPwReL5J/wYy1T5sCMIYl1rpx74I2L1SArK0VLhUIJnYKEJBVO+h5kl+sun/etpB/a1fJU8f6fwSvzk/bkbCswA4GUXBA0YeLvW9qRI1L2gaxuQWqZV4H4chLw3/3TpbTlsUdoZlX3iEdLGF8MTrDPFYtCVzRlgZr6T8C3j4l7vEY6OdtiUESEa8wBwrJzzT+p0jpgyZ3gvMYbbsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB6908.namprd11.prod.outlook.com (2603:10b6:510:204::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 22:50:39 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:50:38 +0000
Message-ID: <acdbdcb2-6598-4c8e-9e6a-0270bca05c63@intel.com>
Date: Fri, 11 Dec 2026 14:50:36 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Mateusz Palczewski <mateusz.palczewski@intel.com>,
	<intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <179682517631.1752025.8370989447810280025@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179682517631.1752025.8370989447810280025@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0334.namprd03.prod.outlook.com
 (2603:10b6:303:dc::9) To PH0PR11MB7710.namprd11.prod.outlook.com
 (2603:10b6:510:298::9)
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|PH7PR11MB6908:EE_
X-MS-Office365-Filtering-Correlation-Id: 783e8bbd-f8d4-466c-12e5-08df57d92cfe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261009223027099003|261021123027099003|261026140227099003|261022105027099003|261102123227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: Tdkk5rH49wbqlxNBYHBWgTbDmbSLrMT6t086Rcu+Kceb7pVS3Z6QHabK5hoNKFxesatjeeP2uwEuiqVqGB2jSmkdQiANvFh/5qiZHLW0IcwTEW+4BM5PODf2SIsRtWKLcdk8Giu3m9E9UFcCUz/+ids8o91sa2c6Py0t3Oljo9Mss0yT/vMsxbhpleKyfrBu5fvCl2DgGUV9L/2uIeNWoQBwi7syvlxXDDrPT2g3oKKUccY+23SBAoSB+YRXfVC4bSLuaYm3jORa9z3PtfAURib9vOAMhAZmrXAISXyScpfgc6ASvdJaNdkvNk6Fa5NuW5FP5sNRZpyAqsFuQGMYQ3JV9dRXK7AOD/AYV4Cm3aSvzeVKdD64oH38AfyoFKWo4Mx0BUQQZzWtaSQ1isBk+LqLlsGFwsYKs/5XcIYSfTelx466+nK5BaVV7V9itDKvC1rfsEULldTPH78x2zH93z89HQ2/LNZ0IMdQGP2lDwIgxu2guKZx5T2xNhWWrhaL7E5FZJWg+dTExsQAJjXBgAMTpdFYhLH9YNd1jfAsxbgJLKlZ0SvMHdkjng8q1u/AE5jUVunr66or8PbIBZgp80R4lGfdxtudbHcoQkVF73XVuOF7BVMZGYkQyl9S/Gwo7/B97fnuTwtmOZ/h01fABVUbZLTaQ9zkBrfvKa7DG60=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(261021123027099003)(261026140227099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Q3dDQkVoZ0NJcHBIWG9uWHZIeWFCQmE5UUtVNjRnOU5sQ1NpT0R4a05jRFll?=
 =?utf-8?B?TTNnK1BpRVVuRllxZ0Q5VFcxRzlyaVg1WUIvb1hJOWFQUWdUeHQ5Rk9ySmVz?=
 =?utf-8?B?UWUrQ01QeEtUZ1lUeS9Ya3dtMWJHVDZONUNkZW9PamV3dUlwVysrSzNKaHh0?=
 =?utf-8?B?UDVHdUpVR014OEtUblY2bnF0dmhvK2ozNENRZStaelU2OGEwVGZzZG5RVVNx?=
 =?utf-8?B?Z2dOMExHRnlVbWJLaUVGUGRWbjlZMUZhT20zMDdrY2ZGQXlvQS9OWWk2YjhX?=
 =?utf-8?B?M3poaGk2MjkxVUl2TldYcmNCSVN4eUFCODYvVUhzeEpMK21ydWJDUGdNVUNF?=
 =?utf-8?B?UEZqc0xsaHU4UnhLdzB3bjgyR25SREhkRFRWb1JSV2tIcVVsYk1hRUc3QTBU?=
 =?utf-8?B?Y0FqTWxsR0VvQ0ZpMVh5aUtpYkVzYWNQSzVIbHE2SGJjbzFMZUcwUml2Yncw?=
 =?utf-8?B?UmFBeFMyVzlVRzAvNkN5TGNyL3JIMVhqMzVncU5rckYxYzZwL2ZoR3FKTTZI?=
 =?utf-8?B?cGR0MmV5dWpFVUVmb256Zmc0M1lzMkJXR2NwT1ZIWHNldm0rRUplaCtjTmdZ?=
 =?utf-8?B?MGRnK0lJNTVuSzl5MWZISWYvNHhLWTIxZHF0eE9qUEh4cmgxa3NqdEMxT1hr?=
 =?utf-8?B?ZFBTTkF2VkFjMGRUa1hvVGMvTnU4aFFNUzdkT0JWUk8yN2p5Z1dIaVpOYmcv?=
 =?utf-8?B?TUpuSE1PeGl4NC9JQ2hyWkFsNUdaT2tOaXJ0Z1J0NTBoanNDY2t1NlZpMG5O?=
 =?utf-8?B?TDlJR0V0WHZwUUJoaXowZytpd1ljMTNUNU9leGZnM1NnUVJYUGhMYThVcHph?=
 =?utf-8?B?Ty9VbkcwaGE0aS9ITHQ3ZndOOTN3VjZNTjBNWUVlY0JrUDEwQWVmdGVsZWs3?=
 =?utf-8?B?ODlUd0dxYytQdEV4ZWtYclYxQkZYcmV2NTVzYmtmWHFIazJVeWxiK21jSWNI?=
 =?utf-8?B?dEswRXFZanVDVFBieEQ0enZ2ZDV6Qk9pZEQrelFwYU5mY2ZJWHhqaXVDeUtK?=
 =?utf-8?B?UllraUVpMnhzMFhYQ0VUWXUwUlNIK3ZmUUFZN2JhWnR6Nk5KWDRmVU1YNEl1?=
 =?utf-8?B?bm9GSnJkZHhmUGJEaW1iWGlSbklBd0ZCSDhXWEx5Mkt5VHNLYXEvWmo0dWFn?=
 =?utf-8?B?MlFIUWRQYzJoR1F4QzNaMkJMTXM1QmZpWEpjeFZudTBPSUN6OXkwMW55M2tQ?=
 =?utf-8?B?akR0L3kvaGlvY3FYTUs5WEtWRkNmRFVNandFVGhBSnRYTlBKaEVjU0p0WlZt?=
 =?utf-8?B?dmM1WDBJdGRkbXh1bzlVMGQzb28yMlFkN2FTZGkzZG56RCtEL056enFIeDZY?=
 =?utf-8?B?WC84UVNWalRmd0I3ODM1RFlPS0R4UEtMK0lwT3NCV3JmMWVUdVE0bWhkY2NJ?=
 =?utf-8?B?NDJQeWhXa0MrOEFodWFCOEtOd2hzRnZyVTFickpBaUF2TldaSlhLSks3S2Rj?=
 =?utf-8?B?TkxGbUROaGk3WlJNbi9uRXlVdGNzUGdnNm5PNVl2WlBUZWZuWERnYzFFTWFL?=
 =?utf-8?B?amQvQ1FtK2lKV2p2bWJ0V3Y4QlVDMk1LaVFCdjNKRzgzRS9EUjM3MzNOTEpR?=
 =?utf-8?B?T0J2bVh6WnowRUxFcjJYME1uemg0UENKOXVmUzJSakQ1d2E2b0pMZ2Y4b0ND?=
 =?utf-8?B?RVpiME50MTZXR01VZEpJeXp3RWxnTUhwWVFFZGEvckY2andZVHdLREEvdlRN?=
 =?utf-8?B?OVhGellvOFlTc0YzcmpjU2l2RTU3UVNwdWFDTHhYUEcxOGU4aE11bkRTMEl6?=
 =?utf-8?B?VW5jSXlhNkYwWHJRdnB4ZEVsRHZDZWIvSDdOMXl1MlVvaFczdzZFOFJmTERt?=
 =?utf-8?B?RFIzZnpuQTFDVUJwaldLeFJScmQ2bEhnYTVUTlJ2bUxZR21wa1p3dHhaQXdr?=
 =?utf-8?B?cFRBR2xmQjQ5N05OL2hPVzh1dE4yajJPcTFWRitGYVppdG9zcWpMcDlLQnFK?=
 =?utf-8?B?U2Ixc3ZOd2pHd0JWNzZ6K2NKQXpPclQ2ZjZnWXNLMU9seU10S0ludTQ4anNr?=
 =?utf-8?B?akdETktFZ1dIQXBzZmF3bXhQZm11aEY1cjY2aUpMa09uWmJEaWI2bFpQVXlw?=
 =?utf-8?B?SGQzRGRNQ05CeGJUVGpKV1NLU0dMUVdpRnJScEpndkZXMFBRUThpeUFsVXdH?=
 =?utf-8?B?UkFEemlJYTdKQXlxdVRCclpQUWZhRCtQYnBuT09KZkJiMCtOT2V3Y3E3VFdO?=
 =?utf-8?B?QzM5NEtET0orTWZWRFh5QlR4czVJTG9TbGt6WnNzS3NkRUoxWnlXV1hKdm5U?=
 =?utf-8?B?T3EvbFpNZXpTelpEM1N4VXNKSG51SlhaQmluREQwWE1menNZRmpjZFdOZGhE?=
 =?utf-8?B?ZFlxQklYMDJieTdiRzJWaGRIM01Wa1l5ZmVLdmtRR1NZSUltU0I2UT09?=
X-Exchange-RoutingPolicyChecked: JRsVAeyHsZIDPxa02uGI5ii+L9eCWS/TA6VEvmxh/pYl2otb4uuErkVkKNOAKQK+l4pD+8oa7wup104ovSQGhtKQTZ8YBodD7AZS6IpDdvKXEgtSMYZPlub7+fKFRL3fGhXrL539O2p1iC2IV70v5CgYEYFSI4pbImEQfHGA8zjkSHRiIUVOqGTl+UOSajiELw+/1kPsTx1STMcX49F+NWzfyCIvVeVR4erZr5MjLdLDLCrSSJiM65M1P7erY0TGzaUvun1nZrSOQFbQPAE8lxrT6Jw/9XkMUjmzlYZKDtQAhM/cdXDO2CAvg4bph1iXrU/9GAPP5WQxVs7fauolLw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 783e8bbd-f8d4-466c-12e5-08df57d92cfe
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:50:38.7062
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BwPPGVorWXBClCjWhd8pgVNYzNsAcMAvh5dOh7IgoWSjPogf770aTGuSJJWiZg1v85kWEyAMWMQyHH/Kej3LrHHY868kxTjWfnqth2u7+i8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6908
X-OriginatorOrg: intel.com



On 12/9/2026 6:06 AM, Alex Guo wrote:
> In i40e_speed_to_link_speed(), the SPEED_5000 row of i40e_speed_lut checks
> for ETHTOOL_LINK_MODE_2500baseT_Full_BIT, a copy-paste slip from the
> SPEED_2500 row. When a user forces 5000 Mb/s with autonegotiation off, a
> port that supports 5000baseT_Full but not 2500baseT_Full gets
> I40E_LINK_SPEED_UNKNOWN, i40e_set_link_ksettings() logs 'Given speed is
> not supported' and returns -EOPNOTSUPP. Conversely, a port that only
> supports 2500baseT would wrongly pass the 5G check.
> 
> Check for 5000baseT_Full in the 5G row.
> 
> Fixes: 7f72d923149c ("i40e: Add support for ethtool -s <interface> speed <speed in Mb>")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> 
> Evidence that the bug can trigger:
> i40e_set_link_ksettings() -> i40e_speed_to_link_speed(5000, ks): the SPEED_5000 row
> tests 2500baseT_Full in ks->link_modes.supported (i40e_ethtool.c:1188). Real NBASE-T
> parts support both, so the wrong result is only seen on ports that advertise 5000baseT
> without 2500baseT or vice versa.
> 
> Similar fixes:
> - No close historical fix found; i40e_ethtool.c itself uses 5000baseT_Full for the
> 5G bits elsewhere (lines 863, 876, 1386).
> 
>   drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> index 6a992df06fa1..5a4d3dea3f2c 100644
> --- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> +++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
> @@ -1185,7 +1185,7 @@ i40e_speed_to_link_speed(__u32 speed, const struct ethtool_link_ksettings *ks)
>   		{SPEED_20000, I40E_LINK_SPEED_20GB,
>   		 {I40E_LBIT(20000baseKR2)} },
>   		{SPEED_2500, I40E_LINK_SPEED_2_5GB, {I40E_LBIT(2500baseT)} },
> -		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(2500baseT)} }
> +		{SPEED_5000, I40E_LINK_SPEED_5GB, {I40E_LBIT(5000baseT)} }
>   #undef I40E_LBIT
>   };
>   

