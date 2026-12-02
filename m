Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188054;
	b=0BPeGcU356yzOQPAvTCvloZZtAwv9lVhYQldmZ7VGs2XTWlvy6vO2AljM56V9u7xcPlA
	 iXR5/aT6mYQ4YG6Aq3i5f7zlLAAG55BeWZQBXis6ZZ/m+1O78zKUt0CRUxB26Orm72QNy
	 CHqJJoFonzIFpW9k6Jul8NvKiX3nBQCLfY5tlfcGuzdzpcnM+JCc3fN2phxpIWcYvb9Ce
	 tWV2bSbD7OKyM9n5ZdGgNFuEzsrVS95xtL+fsk61/ChgRbQ+nR91z8PnQTeaQeCWMncjN
	 1n/zGblH5yYUr7dVNbHoQNK05RLnT0+A5gj3E6yB17Xo9l9BdDkP9Wr1CVHd+HlGO9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188054;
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
	bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=;
	b=0VLWdxnHaHQicugn7EwcNibu6hB+lBTUySam2INKgdUTvXd7N1Yok36dBTSCtOgAfpXO
	 yUP2uqZtO4b4nQ9LYOA8RoodWoO/0H/hc/pAnGOQANpEbPo0fVMDhxIPhKX/ItVlex4hk
	 dC1XtKdx4vs/+buT7wLWV7ZdcHhHmgx78XG1RRBpj+J285gIzI0Bs9q3h4oHn/eDY6Dde
	 WC+XBd5ANubjUclAYrFUn0J/KZ1eKJ6ee58igPqnqE2BtJB6DVFToLo7OzGk+owUMdb9y
	 jG+xVKxn7xXwwoPuG5oAlKxtZDOgbMmrRr9SOsF1e20x1YiLi8k+SXInK3IY6hlS1sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfAnBUFb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD3D606A323;
	Wed,  2 Dec 2026 05:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD3D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JfAnBUFb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188053; x=1827724053;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=;
  b=JfAnBUFboiEKP6+nTM6R800vPRlkMICu7y6LsuqnsWDJqkDNf7HCQiMd
   fL3U1OIzSYDDa79ND+SBT/X3Fo+e3Cz31bIHWDLGozEBWmguPXSDyRbNE
   x1M7pUWvLXB01LC7Qcaq4HeZCx7wwp79hWeRyWqpoAF7uEKPP26qWG8t4
   LTWWpAH+gJ2fwf0VHTvzKEJrPApcg4vrwJYomKcA8vuZc5HvfojLxsBVn
   /MyKy3cUMNWkzmrYNU92DvJn1ti9GPu9vFRVx8w1Ckx4XvnQGxK4nL4MS
   KGE01ltMPt4bRpsAnvzgK5OX7v9kU+J4yLTEoBSCS+HKWWyTHLBAC4qef
   A==;
X-CSE-ConnectionGUID: hDs4r/OiT3SYzdsXrmI5rw==
X-CSE-MsgGUID: O10A88fPQkubcKCsg0R8oQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5004233"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5004233"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:20 -0800
X-CSE-ConnectionGUID: e6A2J3pGQ8m33P1+qvRGwg==
X-CSE-MsgGUID: n6Hwern+SW+mux2AOGd2pw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13919754"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:07:19 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:18 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 21:07:18 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.53) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 21:07:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xRFeb6UKLo2vsiMEJl1rw4pvGKYrqWxtcEj3W0CMWoClFA1uC3WnThXeGItNrzTW9YSGO0LiTNhtlKtLmnWo12nyMV8xmh72LviNeUJJ2J5wLMr08AzByZNaqSiaHSpVI8vuEz91HK0UDg6P63mdZ1jBJnes6KgkjUJ6KmcLevLZa8r9WJsKsEDHnjrtGQxklE5uI86g8xtoBDvKjU7BP2MJRBt0FjxPU+R4/uLZc141R2P9qek4btaOrKiSxUkH3wsdIPCB0m4Us1BVPT/aXkI6Hh7dbnVetXafGZDKEIFRJH17LTpqZ95uz/76XGoEtRD1VyasMAuTiFhk5SBqbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EoWzYNRfSPuUt4JJ/wXXkdtBIEo8/gTnu4Yldrg9syE=;
 b=SO+7JjDXilff7UzeqDgKrYmuU1dEQSVWunYnWH0dcUqj/Et12BP/mqY2pgYXJQgUZuIUtP5rFtNfQPehK2zoPRlgglACXDHpw0k3IntS1eKkUQK/rcPVZQPPijlcmSNHEM6w9ZbX8Nw/uGRV0gQ/m2sCr+m9m9zXGCcrhRi7RkI4l+Iyrzj+fCnp/ccN7n32DrO9OIob2PzUNjcWYm68tWcLvf/13vkUT143PwO7Tf6lyEc5EzhUdFcvsTMV32QYEGywPvGpV5KlBKNNDM2KU9hxnMQ8TQcifjVqMfTjqT8WS5LI11oR0NPBRfcZqreWMgFNquvec86X2Ef4VIzTnw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com (2603:10b6:a03:540::20)
 by LY0PR11MB041356.namprd11.prod.outlook.com (2603:10b6:404:215::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:07:13 +0000
Received: from SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc]) by SJ2PR11MB8370.namprd11.prod.outlook.com
 ([fe80::b6cf:ce77:3cdf:7cc%7]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 05:07:13 +0000
Message-ID: <319aacfa-8dd0-4c1b-8e1a-99b9af60564f@intel.com>
Date: Tue, 1 Dec 2026 21:07:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 16/19] fs/resctrl: Reject mode changes for groups
 backing kernel mode
To: Babu Moger <babu.moger@amd.com>, <tony.luck@intel.com>,
	<ben.horgan@arm.com>, <Dave.Martin@arm.com>, <james.morse@arm.com>,
	<bp@alien8.de>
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
 <582409f73650a18edc594c2c40e14b404b0d25b8.1794437052.git.babu.moger@amd.com>
Content-Language: en-US
From: Reinette Chatre <reinette.chatre@intel.com>
In-Reply-To: <582409f73650a18edc594c2c40e14b404b0d25b8.1794437052.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To SJ2PR11MB8370.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB8370:EE_|LY0PR11MB041356:EE_
X-MS-Office365-Filtering-Correlation-Id: 14439298-d8ab-4117-2fa5-08df5032203c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: f5tIBfrb5i+u6Gx++x0vXg7bacwQRcbZDQrew3OTvJ4bFq1NtG/TGBwKj2uguCZuKj7F1MuumzJS6cWDqS+d2KUAtjm3pvZO9SsCDsY601ZT0+4Qk+O5hFZw3hBC17knwqMeiLcu4+5mfcc1V+XZufFOzwTgkq+wIe1Bh8Cfptp6xXCpBeXQme9lv3yJ6QFpFmG3ou9u5DKWPf+3rrEdDbRVTBwKZU559ep3ZHBHDnNhDyq7pjXnDwl/UlP71EnVpoMW3djPGyGw3j4MMkvKr5K0Kg0cMiTMliREusk93d8dC/OfYtyr/rlXcx/0FVnbOvW7yREd/fiE4sx9v9npPSgha6qggRhNwKdqwnAOn21lWYXow6auXjKdDmrZW1yOg4nMQzS21b+4pmcsKc3UclCCaqYCl6BKg19HLnSb9kaOdIIyYjOyrYzbEm7H1nWww/tmmNDudPOQt1KhQwGY4oVAp7MwMXqmslL4KJcdQEHRk8xBD5RPJjyoLjW+vjfZ9AuvcN23hlMednMT3BDuxQiDgs1EdhHJcHbAQZ0t/rJdqyQOtm1BxlK8RNHQIj8smGvLLVKHLBYqWU71KqKJ4tSy+Wt3P1l6HMgC79Mqn10CNJw3Pzix5awLkyWrRXYntuUJ+eLSFiGHd1o678qcyS8mgVrRLIziSwDJGwQUS9w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8370.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OUpIeE9LQVZKSlpseU05V3V4QnF0RkI4N3RIM2MyR2lHVXF2cTQ0T0ZLZXJt?=
 =?utf-8?B?ZFdVSzMwZXVwb2Y4TElaRXNETXNEemxmNE9POUpTb2JhYmUwaUx1NmlieEpp?=
 =?utf-8?B?ZisvaDB3RkhpL25CZ1I2eWgxcGFmck5Ya3ZFYmR5YS9USVY4NE1scHdpK1FC?=
 =?utf-8?B?UElQb2Q3L05JRjFLNzlkNlZzNklIbWYvcFFOTDJOcFZDNUVxVkNuOEdBTFVn?=
 =?utf-8?B?ejNkZzdHZkNwUDlFdk9aeTVtK0YxdXpUVVk0NGRxdGx1d0lLdC9Ka1BtRzI0?=
 =?utf-8?B?aVJyOEZmQ3RoZ3VNWTR2Ull6YnNrY0VlS1VsM2M5UWNyN2FYYnBJMGNhSGFL?=
 =?utf-8?B?Sm55cHROUGJtQjhmRlZoOTNWdkk3NlZ3UURhTm1VbUJxcDNrNHBsZ1g3amw4?=
 =?utf-8?B?SVl6Vm9sVU5pd2V5RzhtajF4NDNwU3JBaGJUMUJVSndkRC81bFljUEsvUXEr?=
 =?utf-8?B?amZJTkYxbnFnTDRDQUFwemlHOWp1L2J5ajFrWDNmNWhsMG5UQVVlTS9Pejkr?=
 =?utf-8?B?SjM2SWVucmlGTy9Cc0RLdVowblJlbFNXVVJkeTZvVHZVYUMvSE9UdEJWeVZ1?=
 =?utf-8?B?ckt5Mjc0VFdrRmprZy9IcjZpOTVQMDUrcE5KVzUxcllwWjh1c1NMdEpLM2RR?=
 =?utf-8?B?alFGU290aGs4ZWR6OWdDb20yejJwSkNhVEV1YUwwaEJXVjNVSHMwK2F3NnU4?=
 =?utf-8?B?RGZnTTJhV3VCL0lmK3FOVFFsTDV1SWF3cUx5VnhBdjh3YkpFd3owcTY0cjRn?=
 =?utf-8?B?VmVSY3ltMGtVd3g2QXIzdXpJclJvK29CUG4xdTdLYWNQVWtuT2NXY1VQaHpz?=
 =?utf-8?B?NHE1TDVuWlZwL0cxQzlNZXNWdVp5cCszTzIzS3hndnIxU1RMNTNEOFVobXhz?=
 =?utf-8?B?ck9DN3hHOUIrYWgzRk5rN1hkUlVpUDBjMzRLZFhMMzlpVFlObEFWYVpwMll2?=
 =?utf-8?B?T0htMkJJdWFtUUxxUjBNa2tHM0xUd21PRzJodVVONkdweW1keTBBN1JDbzM4?=
 =?utf-8?B?cFo2bFlCaEh1MExiMVh4OUptTDlhSkNWQVZqQmcxS0RYN2x0SU9oLzBmZDdO?=
 =?utf-8?B?Zm1EdjZFTk1jMk5wS0RBQ0xTODhoaHlSd25Pd1RpbGxoNUhIMGpRNEVENDJn?=
 =?utf-8?B?Vld5ZzFBRkN6MnFkRWdLUFpYMk1RcENVS1BhQUNNbkpIOUd3N2NpV2pTUGRC?=
 =?utf-8?B?clhkMmZyN2xvUk1iR3N3b1NmbUtyTGs5MEhQd1Q3SkZERHpjeUQ5b2tWOTFC?=
 =?utf-8?B?emUxY2k1Rm1VTk9wUkp3TXQ5bUd4TmF2SUI2R1grMnJkMFdyeXE0d2lTLzRT?=
 =?utf-8?B?T2haYW95VE1UOHJCSUJjRU4zTUFzcHFlUW45Y0FDd0ZsUzJ0b011eHhxck1J?=
 =?utf-8?B?REIyQ1dMZW9uVHBBUHJ1UzdYQStTaWJhOE5Wa3NXTTU0bFFWUjU5ZTUzMmt1?=
 =?utf-8?B?VHNGVHJnWjRrTytPOGdNaVl1dkdBSGFmZndxTm9BcjBOdTJPWVRSNzlzWXpN?=
 =?utf-8?B?TmROTjZQNUhwelNXZndRYnJyaVdmc0x0QVhROGpDUHd0U2NoSlBrRi9MQ3NO?=
 =?utf-8?B?VW9JMTFQTTVOT1ZkcitOVUl3QTdIT1haZTZ3dGZRcUxwSGNpQ0l0T2FjeUI5?=
 =?utf-8?B?RFRqMEJHNXpUZDBVdG9JWWpBaU5iWXBQSlBwWnZBRENhR3NDZU5xcVp4YjdF?=
 =?utf-8?B?TmlwTU1NZVRuRUVMZ1dkaXBYTkdFSDZPZitUYTJ0Q2c1aEVnMTBPaFdWek05?=
 =?utf-8?B?Mit1WDJwZktDOWVuU1ZrOHlJS0ZHL3BBQksvL05BdEs4MXZQb0N4UkVhb2Qr?=
 =?utf-8?B?SUFHR3E1SStmMXBxeWFBZ0RzaFNpaFZ5N0Y2c1d6SWpHNitoT2dDaW9mKzl4?=
 =?utf-8?B?b3dtemlDUU1lSGc3dUhkSTN4ZVo4OU9Wb1BoQ1RrK0I0VHZJS1hYZC9teHE1?=
 =?utf-8?B?Qlk5UWFpelJuVnN1V3k5a3lqcHZDSUVRdmJzZk1VWjBON1ROczJHZjRpTlM4?=
 =?utf-8?B?ajhQRkdPZW4wZURzNUgxRW8xU3J2eGZ6NUU1UWpkdlBCbkZDMVdDdSswM3ZT?=
 =?utf-8?B?TTZWc2pldjBaR1JXUEo4Zm1MWWhFVGh2MTBCU1E2NFQvVTQ3cTI5aUJlQmtM?=
 =?utf-8?B?dXhNTFdtamR2TkkyNFczaHBBZ1hLdFJXNmRiTENhL3AvQU9KQkp1SS9kN2tM?=
 =?utf-8?B?OHIrczJtM0p2L0d2SldkRTUxTlRLSG1TRzB2dWt2UjZtK1BPTktiV0ZRVldU?=
 =?utf-8?B?RkdjdGEvRW1KT2QwR0FmbVJIc3hQcWNYYkJoS2tlK2x0bGpFK2Uydm1zSHRN?=
 =?utf-8?B?R3M1bzhSWkdKMGViTURWNDFid0UrOHh4VWRNZXRCaWxOSFB4YmtjSFFwYm9L?=
 =?utf-8?Q?3flewrYSzIQ2SfYs=3D?=
X-Exchange-RoutingPolicyChecked: ACOWiOKwGm7Leti4XUgPFVQAZlBkR38MuBIR982bm5pv1MlMOITkUyBcIF3tCrSp+Si0PyN9/cQeoYEW5xUzqpb7PYQ+uIdpoZOQ9/CCC9sZWVcznVLJyg53h050dxXxszLy37bcG+kcQ5iGIFaeMVIxzjbPZli9Oje8Hjnebe115plRed7xXwRhjlP266pCfy73UWZi9G/w1F3Rd+YkT9EzU8apaB8EeECip8oAR2WdHMKbodX3vrtgCiufgr7pP328zsOZzVj15RoHdnUYxY9Q3iu4nZQAVc7tqOrVD3iBTQgPREEg9wBao3VwtiVVctqVYbASbTRr7c9ZOUnffA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14439298-d8ab-4117-2fa5-08df5032203c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8370.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:07:13.1153
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Nlm/c3cMk1sdnNrh1XwKZ5WNdF45MqmvkVnMJkeESCCrk+LzxZ8+PPXtdX9cMWUzP8YJQOiXsAB0Fy6a0xBu7hVHOvz3YZGaik5Id7p59uw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB041356
X-OriginatorOrg: intel.com

Hi Babu,

On 11/11/26 2:44 PM, Babu Moger wrote:
> ---
>  fs/resctrl/rdtgroup.c | 40 ++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index 872755532fb4..1ad169e714a4 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -1994,6 +1994,27 @@ static bool rdtgroup_mode_test_exclusive(struct rdtgroup *rdtgrp)
>  	return true;
>  }
>  
> +/* True when @rdtgrp or one of its monitor groups backs the kernel mode. */
> +static bool rdtgroup_has_kmode_global(struct rdtgroup *rdtgrp)
> +{
> +	struct rdtgroup *child;
> +
> +	if (!resctrl_kmode.rdtgrp)
> +		return false;

Another instance of resctrl_kmode_cfg::rdtgroup used as synonym of RESCTRL_GLOBAL_ENABLE_PER_CPU

> +
> +	if (resctrl_kmode.rdtgrp == rdtgrp)
> +		return true;
> +
> +	if (rdtgrp->type != RDTCTRL_GROUP)
> +		return false;
> +
> +	list_for_each_entry(child, &rdtgrp->mon.crdtgrp_list, mon.crdtgrp_list)
> +		if (child == resctrl_kmode.rdtgrp)
> +			return true;
> +
> +	return false;
> +}
> +
>  /*
>   * rdtgroup_mode_write - Modify the resource group's mode
>   */
> @@ -2034,6 +2055,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
>  		goto out;
>  	}
>  
> +	if (rdtgroup_has_kmode_global(rdtgrp)) {
> +		rdt_last_cmd_puts("Cannot change mode for kernel mode backing group\n");
> +		ret = -EINVAL;
> +		goto out;
> +	}
> +
>  	if (!strcmp(buf, "shareable")) {
>  		if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
>  			ret = rdtgroup_locksetup_exit(rdtgrp);
> @@ -4922,6 +4949,19 @@ static int rdtgroup_rename(struct kernfs_node *kn,
>  		goto out;
>  	}
>  
> +	/*
> +	 * Changing the parent of a group backing the active kernel mode changes
> +	 * the effective CLOSID and/or RMID configuration applied to kernel work.
> +	 * Reject such moves and require kernel mode to be reconfigured explicitly
> +	 * instead.
> +	 */
> +	if (rdtgrp == resctrl_kmode.rdtgrp &&

... and another.

> +	    rdtgrp->mon.parent != new_prdtgrp) {
> +		rdt_last_cmd_puts("Cannot move a group that backs kernel mode\n");
> +		ret = -EPERM;
> +		goto out;
> +	}
> +
>  	/*
>  	 * Allocate the cpumask for use in mongrp_reparent() to avoid the
>  	 * possibility of failing to allocate it after kernfs_rename() has

Reinette
