Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756685;
	b=ynXHvdFvvfQw7jbytpN5VF8N5jfTe/WdNHBWe4u72eag0lSVbPud40bdZ5K1hEYAIa2r
	 41qYBdQHc+hfvXCdzZoaOlBTZdwub1GGtWZIyeOquO8aZphXp5ZSbTr3WPMWgTuIglM3y
	 FWB0va0EVxMDU7EjK5rIsHcafe9+dDvJgyvpsG0m4dvFXu4hryc3vSWvhWFiyA0nKjEJh
	 KrBhuqXyAqgnJXpdIwUXFEU7wy4WxnMmHLwgMZRGDsAc2utnVTzZAFjL+GTRJno7lVQSx
	 F+GIOZWGteYP6Bh9WY9sDrRFcIizWejivnr4CFC5hM+cKQa6d6T0UWV1gwgftDUqlRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756685;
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
	bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
	b=Gq9CQnqW8ydoQDt+DS8jnRZdQDV+RX5gaUnGKi2XfyJer2yKXPdLYW6wcS2yuoDxFlQC
	 YlhhN4rH6PjJT4Wgd3Hi1p2p6xgFdEI87gyk1NevaPUCvV8GBg2YsN6uW583GaFh9WuYu
	 82i+AkKG0hNOUJYKb3PA0TM5sAj4T4YFYS4LHtvLO89OIdI39uYvBQLhMvrq5HZHbgQq2
	 2fSeKYe0jb7Q0bA/0nLSoctnjvlnqLxyY8EXLfXvT9NXGheiipY9HMJIBmFN7ssEhvLQj
	 R9a4tBYx/hIr4S+UyJg1K+jFjXiW9MmFRHTCLDjodFFYkYNpdXfE5NHhkxY6qbL9fMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDr0MEq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B835606A336;
	Tue,  8 Dec 2026 19:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B835606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nDr0MEq8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796756685; x=1828292685;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
  b=nDr0MEq872BUfiSLqw36+BpR+5I6Lz2D379/x4tFlb8Z5DzPtfZ8M0nO
   QZSRsNK/xLB7dHrF+qavjn1RrMZOaxBa1tpw7vjXPDF1HQxtr9B9Lloe2
   Uvm0R54xF1ENn/lTmVLgvZjgXSQVD1aq/PBaWKJGvX0Kn4fFKQrXQC8Xy
   L5BHgB1W+PUb1LzKiAMZ+lMBpXu+J88zWwbAIgDkjiYvpEjD6OGDh7WAz
   N9Pl399OZwlRf3vEIjl3IExszaPcErT4Id82jcQNjqyh8e+MMAFv2pqlg
   NsCnKN3EcbrUrTICCBa/YLyHXcq9xeqBBStDf9UCwlGGqc4MEOW5+qB0N
   g==;
X-CSE-ConnectionGUID: Y+1765sEQoO1XSt4i1yqQA==
X-CSE-MsgGUID: n3mZ5nxuQpusdNC3HdwxCg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5718109"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5718109"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:04:45 -0800
X-CSE-ConnectionGUID: TR6ljQ9aTl2Ffj1TNHeb1Q==
X-CSE-MsgGUID: TeA+lL00S92OQb1IIj0B3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15659153"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 11:04:44 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:04:43 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 11:04:43 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.61) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 11:04:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YuXA4Xxpcune/t6felZ0MsRNML41helk9nVx7R5zh/UhJ30PUfFobnS8rkIWtje4MAsMVzRR90J8C/6zsyAouWlbjUopmebsAPf+8dHLp447tivDiSF9+Ew+X39W+QEK9Dcofr+3mSTq9YovJkZbwK4lvX4lkE06gelJPe59ou9LooY46WJDQMzIqyP3K1D9Pfmn0it6UILSjK4SRZFnVYEUCQ6euDZ5W+SXhx+iT4VgDLOwwFblq0JPogsEWlXWu3GeQBK0ngrVUAG0fLCq6aqTt8q1Ijg3QPiq2peFOOuQNInfEHhFcw452kZPK9/Mjb7Wyv7atEq1jzx27OG1cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L5wlmmAn/knoDJRJAmJZyZk6J9qf8OqJ+rvQofXELLY=;
 b=sIkgC4AOo+xWoqBngB+56JBjQjKNhxAmptNZiunjcjtsAAyJJbrTY/eRf2a/wKfmANKNefaOngLhT6WjGT4zyG2mY7tIlztvidvjtBGmFcwExv9Pj6YJhx0HrIueULN/SllC1MXB+OlrO0jA6NfW9043DSxr4BaHfGQy3x0S+NoN+Sm8R91qn776ml1eWgZA5Ph/ME7SPK+xcO0Jf66bJbbSeifMZDXQ5irlgsjaFeDBDqJnw/8+ej5CjYJ2q6EVo+W+AKORgceNHOfDlOEHAkD+iddVZBalTAw5tsoWJYOftHG0o5COxXjBmcckALonmajdAZpp1lu5IGiF/ul+ow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by SJ2PR11MB8469.namprd11.prod.outlook.com (2603:10b6:a03:57b::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 19:04:40 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 19:04:39 +0000
Message-ID: <fb49e96c-1d94-4bc4-a57d-5c1a7ca35cdc@intel.com>
Date: Tue, 8 Dec 2026 11:04:36 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2] ice: handle 200G PHY types in media type and
 PHY type dump
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <179670319189.1332326.8872307673988752534@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179670319189.1332326.8872307673988752534@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW3PR06CA0023.namprd06.prod.outlook.com
 (2603:10b6:303:2a::28) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR11MB7710:EE_|SJ2PR11MB8469:EE_
X-MS-Office365-Filtering-Correlation-Id: 03b1c414-f1da-4eb0-e27f-08df555e1be4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: etdHrs4qw1x/CCwAAyKCrR+T+SKa16cycnm6uekxTG1xbqDGNAPvDrFQogGYiI8zkIvvj3NQkdIK0qwnKem+CbGKzPa2uHnXsMCIWnKcSdAq30me5tGulVe3u9IA4NRZa+euQGcZN4vGZTlGS9vlrAP4y7kIgFTpmJGRcEZiqdovVviTNqM/VpXi5bIgAN7GaYC+Ns+yNLDjHUt20YUyqtZ4T4QLc12sWh7z8cOgeSaNC+VzZuhnBb1oBAPnD3c+1YS9aA0DIEFJOfGRtqwGivZYyW1e5Azr0HzC50vnXLng+l2WCBWKIQzvCCxBqExo0UbTMASQxgg3mzjIFUWWyUsmrIzGjN6rQwtWYsV9MQU9kWSN476qoHlZHClI4auXhZRIqVcmuu3FAN6vs6kLap6uPzgWjmZ6Zy8KuuoFiV6eg2rFLJhBYWOYIC4CduflUYfy43D7yRjtglYtItRY/jbtdcj/KCEEmPlQ+nCZCZQmCAUsjjEZwhPbzZu1AklKhpc9Zcgxis1nk9Oie/Jg1J42Ob5xJojkPmkco+uIF1nuUD/uLmq3MxUcLiC1ydTf/8hAlzj0zo/daaxVS3LKoRstfJSuSUrGCLHBFCzGSoCA18JejmZ4VrBxSQY98T/k
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dll3UmRlS2o2akFUb3Vadm12aUpRNzlPdW9ETTJMcktmb3ozK1JPZTlvdlRj?=
 =?utf-8?B?WTZ0QnpxVnJsSGFEakhyN2t4NUVRaWJ0ZVd3VmVpbEFpN0VrcVJvVGtjS2ZS?=
 =?utf-8?B?Y0hmc3RRejl1WDk5bkVzb3JEWUtyUDZMVWNvd04xK2ZEbzM4dWFWM1BkMHk5?=
 =?utf-8?B?UzJmWGRJQ25LTEFZRzYyWGdhTHhaaHBVY0pjbG9qbUlXczZHZHQ4YTZmZFFP?=
 =?utf-8?B?dEpTR2dnMzlpY0FOK094emtEOU9wd1MvVmNmcERsbi9PRHA3YitzN2o5aERW?=
 =?utf-8?B?MXB4ZTBlZDl3bFV0OGpxTDBsZmJmanJrOTJxRnQ1K2d5TkI4Z1BUK3VnUTlv?=
 =?utf-8?B?QnBhc2NLTENVck1xLzl6ci9tVnZVbld0eFcrSzZiODhXaUhJSXN3c1p3TU55?=
 =?utf-8?B?RnE1aktNNi9GTndZUCtKWGhLSXc0RHIvbExVVEdwRnR1Z2JrMjQ4RTdrL0cr?=
 =?utf-8?B?ZFY5d3BMd2pjK1krZDFIMDJlbFR6NysvWitlL0VoS2tzSUIwakpCcXpuYURS?=
 =?utf-8?B?L0cwNUdwMm1xL1hFNmhFdmkyVURIYWxlMFBPMnJBekZTUW85YkdOV1d2MW9w?=
 =?utf-8?B?WFo0MDNwMHpJcmNDTGFNeEptbU9zU2p3R2JGWFYxUkpGdUpKM1VXbFJ1VjdI?=
 =?utf-8?B?THBYTGdLOUpVYWRUeUNTVTNiOHppWGpLSmVTckV2QzgxTEl0RWhya0lTaGU2?=
 =?utf-8?B?ajZXdjJxZHhFQXl2b3lKZGJ2djhVaGZDb2JHc0JCRUVQdWptK0tndDR3WENR?=
 =?utf-8?B?M3ZxVDUxLzFEeGQveUlMaENnNVZhV3F5UDVlNkJ4VWk2UTZWN2tZR3VGdWxM?=
 =?utf-8?B?M3QrRElraVlIUUVOVU9lbWMrUzVrK1A1UCthV0JpREVyQStqVFRXcGF0eVNu?=
 =?utf-8?B?SFNGT3V5cXp3LzlUUldZbzVxdnVUTnlZVFkwOGRidmpGQWs5NTVhc2h6NW9F?=
 =?utf-8?B?NmkySTVuSmZNNE54QVFuMWNSKzFPVUY5aGZhSW8wNnR2Smh6SmtPMXNIeDlY?=
 =?utf-8?B?YmY1MVd0S3VwZG5la0JkL09mY3hNSHVUak1pdi9FVEdzNVBURVNMb293U0xG?=
 =?utf-8?B?Tkx0c0dBb1dHald3RGhoQTlhaDh0QktERStyZGszS2FIYWRvSXpjNWdXTlVT?=
 =?utf-8?B?VUZXT0Fqc0l4NFVaZGR6RFBtRS9DZnhBVUQ5VmVObWVYMU50Rm91Y1IyOThB?=
 =?utf-8?B?TEpyTWY2Z05qWVd5ZjE1MWhJUWdwUUxmYjZlblVzZ3p5bDBmV2xibEJCOHBU?=
 =?utf-8?B?TlZyZ2dGNmZQaERQVm80Q2w2ZTAyOEZpMXZyT00yaXBmR2tTMHNYZ2hFSUdI?=
 =?utf-8?B?NTVxVzliQkdwWU1UOUF4T0V1NGp1UTJnUDdPdG5EbzhYY2NvaHo5ZG8yak0x?=
 =?utf-8?B?NGlYdXJYV2xBN2M5OU1DUm9BczhvTUkvVHFDOWZGTEU1REpDSTB4VjhRazRr?=
 =?utf-8?B?NnpDRENoZUZSMldFVE1XK0NnOVNUS0xNcUx1aVB2L2t1ZU1YQ0xGS3hIc0Nx?=
 =?utf-8?B?Tm9tMUhTNmJpeVh5cWswQnNxcmtoamRXcWViTnBkV0MvaWdkUXMxV3N4bW8z?=
 =?utf-8?B?SllYOU9WQWxhblJ6ZlBWTGZaOGtsZFUydUUyRFEzL291ZUZMU0l1UExxbFRL?=
 =?utf-8?B?TFlPanJIdERtMU4veTljc05oQldIZFBvZWo4M0xtZEhsM2NPSzZPUUJDY01B?=
 =?utf-8?B?NzdPUjhtTG1ZZzg5NDBjYzJ0OVF4V3hQZ3Y5RWNTL01FbTEwOE5FanZYQ1ZS?=
 =?utf-8?B?aDg3WU0reGNsSlkwbS8zY2xXRmg1ZWNqeXhFNGZlRUJTM2hISWo2Tk83K3M1?=
 =?utf-8?B?bmRMcVVXcEVocmUwb2VhYWdkclZuTm9UOFV5UFZxZ01yTERWL21jdURoSGJK?=
 =?utf-8?B?QWF3OEVndHd2M3hJMlhiaktmcDRQcVVQaTVDVnN4NFlQK3kxYnBWd2tQaUQ1?=
 =?utf-8?B?YVBtNFhZSDZ5Zkd3dDdiWG5CSXFiYVVGbnBGWUhWeHFZUXFlclhXVDFUUlJX?=
 =?utf-8?B?M2dEcGgwdXRNUHIreGp3eU1LSlMwMEZZKy9jQ0h5Nld6YjBIck5FbTgreFF5?=
 =?utf-8?B?RlZQTVBOWUVCWHk2dXAxLzlxbDUvdzFkZVNhODhaMFBSWW05RndKbGg3QXln?=
 =?utf-8?B?L0ExRStENEpIVUJud091OFVnVzRwVGMzbFJSS2xWZ1BEOFpHclBDeVFlSjBV?=
 =?utf-8?B?VmQ2K2EycUxYYTBXbFk5S2lMSG52bzhWVGoyQ08wUGhxVEM3TDJzampmQU1p?=
 =?utf-8?B?WFFaWHgzS1FkMVFvZGU1amlURE5Pd2tndUF1UW95Slp5WXVuUC9xUjlTT09m?=
 =?utf-8?B?b1I3WExjaGwybmFhQnM3cUJYaDdvaHRjazFXK2pTRmZyYmYxelZXaWlkQmVG?=
 =?utf-8?Q?m57nkpU8N4ExqeJs=3D?=
X-Exchange-RoutingPolicyChecked: oaV3lKppy7jtG0bs2QLfYbrI9M3o4tw+NXg89jLoqIKBEwR04R/dAZ9iMcV1/aiHqtsA1MypJmSvg7Ko8nXuRE9erONXsFDqSI6Lvqdr82nxWZp9dRsMIlt5uu4gxZefo/fFOyVSOQtipA8CYSDhq+jyLWpEsadegz/6Je2+9rCRRsdAJS5fDjkK2hJXMBpRzT0sCr6g7Xnl4j6A9T968BWI52KHi/rjzACM4yhn7tIXRIVRcX/MbvnHvzdyI9+9LR4hdOZ/8YfcUkNyN8avmumpOVVUx7xP7Dr22+XUPhgindqbfdhHWDpBOvcGuIwG2E+NeSN1BiRl4zq3+Tuvsg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03b1c414-f1da-4eb0-e27f-08df555e1be4
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 19:04:39.5661
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fvc89Gzu6Ng+9vXmoG696trJ//dhC/ZZDsS1rUZ1+vHkz9L1B9V5imN+ahL2o40LySPbDM1DnHyRhtn+I6noiYewvksw7nEb+RSC1jji2kY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8469
X-OriginatorOrg: intel.com



On 12/7/2026 8:13 PM, Alex Guo wrote:
> ice_get_media_type() translates the PHY type reported by firmware into
> pi->phy.media_type. Commit 24407a01e57c ("ice: Add 200G speed/phy type
> use") added the 200G phy_type_high bits (ICE_PHY_TYPE_HIGH_200G_*), but
> did not add them to the phy_type_high switch here, so every 200G PHY
> type falls through to ICE_MEDIA_UNKNOWN.
> 
> On an E830 port with a 200G link, phy_type_low is 0 and phy_type_high
> holds one of the 200G bits, so the media type becomes unknown. As a
> result ice_get_link_ksettings() reports PORT_OTHER without a media link
> mode, and ice_set_link_ksettings() returns -EOPNOTSUPP while the link is
> up, so the speed and advertised modes cannot be changed.
> 
> Map the 200G PHY types the same way as their 100G counterparts: CR4 as
> DA, KR4 as backplane, SR4/FR4/LR4/DR4 and AUI4 AOC/ACC as fiber, and
> AUI4 as DA or backplane depending on whether a cage is present. This is
> the same omission that commit 2a6d8f2de222 ("ice: fix 200G PHY types to
> link speed mapping") fixed for the link speed translation.
> 
> The same commit also did not extend ice_link_mode_str_high[], which
> still ends at bit 4. ice_dump_phy_type() walks all 64 bits of
> phy_type_high and indexes that array with every set bit, so with
> ICE_DBG_PHY enabled a 200G PHY type reads past the end of the array.
> Add the names of the 200G PHY types (bits 5 to 12).
> 
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>
> ---
> 
>      Changes in v2:
>      - Also add the 200G PHY types to ice_link_mode_str_high[] (Tony Nguyen).
>      - Drop Alice Michael from Cc; the address bounces.
>      - v1: https://lore.kernel.org/r/179665804477.1184304.5098156870738807181@gmail.com

Thanks for the changes.

Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

>      How it was found: by an LLM-based static analysis tool that starts from
>      existing bug fixes and looks for other code with a similar bug pattern,
>      then confirmed by reading the code. It has not been reproduced at
>      runtime. Compile-tested only (x86_64 allmodconfig); not tested on E830
>      hardware.
> 
>   drivers/net/ethernet/intel/ice/ice_common.c | 17 +++++++++++++++++
>   1 file changed, 17 insertions(+)


