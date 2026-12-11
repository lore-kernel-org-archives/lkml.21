Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797029421;
	b=n2c4X0H1Z6yxJ4exD2AOjqfvyJ+lUEw7UexDaGdfYXYqrb8bAMDaYBCr6exPD72pHN7J
	 u9aB11/Wpac1jYUqUtlnrNCj5HLYU6DjuLNJsDHoUPVyYGtsFx21H6m+MR6O18g5Vul1a
	 Kg1HVsJEDDb77X6HDM562BQ3O7+YtUYSqwXTp76mgcLPwpcsT7In6Opw+AuptPjuIMgAX
	 aUQNefY8iw6ffH+N1VvGT24YRkfP+glAPce8vhObueJEcoRFNuqqeBW4Git9QUacOZsxY
	 m34ifVpWs6g4BctzOwTppvRL3UVCI6dV7BYNU3Al0bAFckSZ2E+ztGYEse9+Ar/27ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029421;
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
	bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
	b=ApWd5kSq/8Acx6drOPCv/Q2H1MTF/dme5LzUvkH6UD6ZG2OuGpAWAsHOBx7BvrP2HISx
	 dUMe4nQRuTw2OJ3hL3Ir8fN0Vy0letil6mUb+N9AFFZu1k9LYOpDri7q+4pDY4bq8fGvi
	 7sMj0fu2JM1nZ/Ylz6f9qKoJbmxhEybxGHJa7aSSxAxeJs0j7vLfcB+S1NaE4Rc9I1XSn
	 JuAo0zC+lTgKnxTH7yezsn/gZsY/noyhHr7eFdbg8s222VD8rkSqUSx43iOBg5Dyazrz5
	 0TQxhaA2TnM2VVxU+1zNquTYVb4MOtucDsKNXpPFPOXJ/FFYz8N9MPOm/MGEZTSQ/7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7FHPyy8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2D4606AA06;
	Fri, 11 Dec 2026 22:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2D4606AA06
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M7FHPyy8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797029420; x=1828565420;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
  b=M7FHPyy8/yvHWLb5a4hoxRQYcFkS7801sktbxyqewn1JgU1Q7ZzK4Z/X
   Wa5PmvJfq6nuC2ludSbH6iY9OGJTEyZ8U7C4hl2c6LpnnORwNV5CP6CBz
   tQ/PKgfKS/pm/I187yQfMMv33kJXMF4t0mBD217uT+FLAoLU90b2luaQY
   adj5dknUTkL1PumPivUEex2rYTyAXT8KVFJUcQzJK0vYr3E+HdvJlMIYO
   t4tc3qwUqo3PqPgqOlv5iauA7aeATIlWcxAzzJnwI3Ayunicd/Iqn90oj
   oIUu0AH+Uu8da5IAdZ2UrXtyJSDZjulLE2mxIQe9VBJ90GBRqCILYccpD
   g==;
X-CSE-ConnectionGUID: HHdFlEs/R8ud/d73MCGXQw==
X-CSE-MsgGUID: c0CltXFHTnmiJBkfWS4kSw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6039596"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6039596"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:50:19 -0800
X-CSE-ConnectionGUID: UkrW2eJjTnaxBeuTBvBL9w==
X-CSE-MsgGUID: 3won3pTcSleLHS05IPAuuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15770463"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 14:50:19 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:50:18 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:50:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oZ+RhI6sOVu9VATtOlQaHW9thbg7WM09MYrbkNhB0vnyzwb34xr6G3PkgivdVWO/T8aco73JpHNUe6uuxXhiI2P+ix0Hl+RP2yrphGks7aa5yjnV+1ByI/ehjsi7RdFjcFK0GVx1m6goqnX6XrRxNM2CnaaH/KQsAZQv3J52eN0zg6COeKvCKC4KYC0Gr6Wrvx8h8tloJdVHgpCI1tdBrifZiOgUXcaShmvD+XzfFcVJ95nWK+vKWcFj8kLXrlxvhe0XmaeqUBvAY3WmNSoDZbjZntkAgo+IN4AvoTM7ie+yAOkozl44vYZY808eRt261XwbFxyuo6yWRP95eLIfPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3/X86Qg7cj44/a3Zq9G7dnVpUIVKWYi1swX82IMHHJk=;
 b=kPbr+2yHnksE1CeTmhi6PzG7Mq3MF/Q9MeaBcbhIR7dUzkzNZkvASmeDDx2Wxk/oPG+ps/nxCf/F307mJQGMXH+mfR3XMrglVdv/VZiCvGLRGaUD81VzQbueviOvvYGSMscbT1boU9Ynp9gYAg04EchIqPlfTl+MqNvWIdiGAIUnXvVtPJbaxXZiLAK6rsPPZpnv2om3whkRJ1jcL5BWZ0CytTEJaW4eOKVROz/vdDefQ0V4bu1EaDlWv0C5h4q5+aozxvuNhhhf6DfcYiQ4ihqmHUA0nXb526U7STeG8ZUDPGkuGYBeBdx9tcSCXdhoAaCkLkzq9Cl5jhFBTpcBkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 by PH7PR11MB6908.namprd11.prod.outlook.com (2603:10b6:510:204::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 22:50:02 +0000
Received: from PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b]) by PH0PR11MB7710.namprd11.prod.outlook.com
 ([fe80::dc6:ac78:d884:137b%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:50:02 +0000
Message-ID: <1c8a0ef1-0ded-4a7e-a8e4-ac755ccfcc92@intel.com>
Date: Fri, 11 Dec 2026 14:49:59 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed
 mapping
To: Alex Guo <alexguo1023@gmail.com>, Przemek Kitszel
	<przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: <intel-wired-lan@lists.osuosl.org>, <netdev@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
References: <179682498295.1750510.6111917676203606469@gmail.com>
Content-Language: en-US
From: Tony Nguyen <anthony.l.nguyen@intel.com>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MW4PR03CA0360.namprd03.prod.outlook.com
 (2603:10b6:303:dc::35) To PH0PR11MB7710.namprd11.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 63209227-6431-4383-7cec-08df57d91741
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261021121427099003|261009223027099003|261026140227099003|261022105027099003|261102123227099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: cgvGJwjj+eoyeqwZlUmGzZa6T5qKkuE3e3RwuJDajssvbo6tX6ddtjjpSRO29asH8wDAQZ2R8yLl8QbdFki0ZsnrE3huVMOMVRcnvFwDxxbjAQyxyhwBGQpJoaVy8VVE7oBtliQHzC3RzLy6KvotiEjGZMg9wotDTN08wx3u8dBiGYyuDWUizdM8gUVRX8RYRrbgRB9b8X7E+DgQkS0v6U8MznYgaycTuobiZkyFuxOIrjqn4yotgZ/VmYcBcKTZf4IsmNLgcw3gj6+J5JRGATA8YnQKacJLP/puuIzJI3enSt4kLKdftzLp7kwYgv6ciE+ZJS8XGi03Qk19KbFBxXdo2C6qoIk4IncuPmCH79TAmt4ciMXfODF62SQ0LdGPdquRqRhlWePvtmZYC84+MhYlXmHJJkGN82ZwtBhN1Hl8fPeenWMNhRu2T8htL2Hpqgc/0EdIETwdTDLFGFenFMyWkyCDx4KWr028gjaa3lBDpLu1yKjUMEJq9m/DZ10Zoq0ees6s+L4iRV3FNBANsjJxNFYzgywYhdiEaeBOaMJHnqYjAmzknSEwQUpbJ+ODWaRpPgvfwqPFzQ4Jv3Bg/EZCLKHJdwMiPvn4YkZn1z182gXlrLSGyTlEDA2M0lL/tb68TM8cZn1UVkC8y5rNn+VMkhveIF4HOsUjmS245bs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR11MB7710.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026140227099003)(261022105027099003)(261102123227099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVJZdEg1MUJqWmtsZlllY2ZKa0lXRGNnMlN1R0FVQm1Dc0RocnZmb2w3K21O?=
 =?utf-8?B?QjhkWXFwRmxOUloyd2tMdDl3SzJtQkZXdEFwMUI4VmdzeTFTWnltYk45NzBE?=
 =?utf-8?B?OXpBUFcvcWIwRDlKNHFYYmxQcVFRQkMvcFMyelI4aXhiNGU4Z0pGNXBoWCto?=
 =?utf-8?B?MTA0R1h5NzV0MGIwQ0tLYVoxWWZ3NWNPVksrRHF4dWtFU09nSXZLSkRaK0x1?=
 =?utf-8?B?NnV6T2FNTk15bmovM2hyR0VZVXd0dFJVMzhUcTlKbE9sT3cyblZUaG1hY3F1?=
 =?utf-8?B?SStNOUp6b3lvcHV3VnFRVGxVK05TWnRPQ0kzZG1EaUR2MDcrUUZwR0ZEckkz?=
 =?utf-8?B?NVJ0N2Ixc081MmFacWdLNkRRWUV1elJaRUMzK3IrZWR1bzVwYkpBWnc4eG5z?=
 =?utf-8?B?d0JoY0J3MDI3cmhaVmhEWm1HWHU1K2ZuTis4eGc1QmI4ZXptNnJBaEJHZUZC?=
 =?utf-8?B?d1h1c0Y0Zkp1R3lqQ1F6aUs4VkQ0Vmo4d3YvUU5JVnBEakU3TkdmYkdSUG1Z?=
 =?utf-8?B?V3FoUmJwK2hCSzU4WVBzcEFjUTJVbVJBZkJ0T3I1YWRPU3gvOG02ZEovUExM?=
 =?utf-8?B?d3JWM2xHOTNIYkhFOVhRREFmTFkyUHhBWFArdU1oVUZBWC9IQWhKL2RDUDFT?=
 =?utf-8?B?VFZ6VXF3aTJISTVyMndzM3IyazR4RzdzWkJhRU05a0VGZEluVFVJdEhObEhr?=
 =?utf-8?B?TTNWd09vQVdQVVVlU1ZYUkZCYlJkRE9lRDNDMGRCa3Q5VFV3MytiREpSVmRi?=
 =?utf-8?B?a2hxSGxsYnJjYTIzcld0OFhDZzY1eFpMREh6SG4wcGg5QzF3Q2hDb0hZdmZz?=
 =?utf-8?B?eGhyN0J1NXZLcmFkZzdFTEZ3UloxeDRUbkZBOGR3WCtYSmZGM1RyYVpoNFQ3?=
 =?utf-8?B?b2ZoK1hlckhWV3hRZUFNVmdCb2NvdHJNNmgrNDV6dmx1WlNCSHdNVEpCaXVI?=
 =?utf-8?B?REYwNXpMUGpRekUybEFiUGI1L0lEeGJNRU5CNURyWGRmejJIemRSMFRUSWxI?=
 =?utf-8?B?d09NSFBVU3lGOE5jYnQyQTBQU285aGN4bWVlUk9rTldueVhOUThDMWR6UjN5?=
 =?utf-8?B?K1hCNEdETVIyL1pQYXlFVFdQcVdOR1VrVFk0WGsvYk5NdFI0VEpVY0FVMU1z?=
 =?utf-8?B?SVhFOVAwUjYzWE42OFVsVUh3dm5xSjVjN3ZFRi9RWFROajdiUmJyUWxKVW5o?=
 =?utf-8?B?L3hJNWdjQzkvVGxkVFBDQ09MZ1hqY0VDRXhtZVVTcWgrRDRIcmRZYjMzemdU?=
 =?utf-8?B?OHUyelo3Vy9zZGtFS2I2Ky9uSVpwOGZXNFZSeENZbDVnemlmaVpZeVk2RDBI?=
 =?utf-8?B?Y0JCbkp3VENYOTJFQmY4bDZ1bDBLc3l5ZCtZazFkNWNWbUovVlFFMklORlBN?=
 =?utf-8?B?NUljYUExenRhMkl3MzBTem04V2dtaUxCZldFZmZoZGJJK0JaMWh3TThWcmtS?=
 =?utf-8?B?T21yVitrUDNKbVhSL2dNbnJjUldFYjh4SzZsbmwxQ3FDTHFLR0VOVldCdUlP?=
 =?utf-8?B?T2I2YnlERFdkdmVyOTduMWNmTVgxbURKcytHNTVxbXQ4akduUjNpOTQzazlN?=
 =?utf-8?B?Y1VuVGlVMm1DQ1ByUUdROVRqOU1mbW9QdGVNUm5EZGI3aU41c0wxQ0FSWUlC?=
 =?utf-8?B?eE9wR1JjZEc0bk91dWQ2bmt4Rm1FZFdKcy82R20xOVVOd1pTR2RoK1I3NThL?=
 =?utf-8?B?K014ODhHS09TT1RHQ0lJU3VzcFNrVHhmMitmcURkMnJHWnhtWnlNK0RTa3Vi?=
 =?utf-8?B?dkl6UlhsR3c5eklTeDJxMW1sM2JsYmVTM3RGTWpsR3dKUW8zQ041ZExpbGV0?=
 =?utf-8?B?bTVQaFduQUM5RjRzdGlBWEpXTFZUQWlLelhJRHZtaStTNm03Q25oS2FMYlY5?=
 =?utf-8?B?cUFYMVB1eGJvcGZBNTNyUm03VitORU5KTHBvLzI5d2FHTTRSSDdvTUUzUGdJ?=
 =?utf-8?B?TnhQNm9BR1JUVWtuR1hndzVWZ0tSd2I3Y1I4YUI0b0MyQVNacW95bGpnbUh5?=
 =?utf-8?B?Sk9TU2psa3B6L1BNRExBOFUzTm5JZXIyTzF4dituTllXZTBYTU1qQWZUSlJN?=
 =?utf-8?B?NE1HZzhFOFptd093Yk9JN25FdmZnVndaUDBlNTJTODRrSXUvcUpoOVROMkdF?=
 =?utf-8?B?RVhzLzFjdWhiWU8wNDNXVjJZOFMveFlNSGxZZFl3NEFuZ3FRM1BJVFhtMWxl?=
 =?utf-8?B?Z1dibVBYcXJxOWdwNE42MHB5S0U1ajJlNFJldUdQcjloS2xFb2Q1Q2pJZm51?=
 =?utf-8?B?c2ZsbWVyRW8wcHp5a0x0SnRtU2VlaEFLUlF1TXhUK3F3QlNDOCtCVjlVWmNy?=
 =?utf-8?B?OEttMnVJVGxlVzY3K0k0ajRHZXVCQ3h4VXNWQ1phZnNPcTdQNzlBZz09?=
X-Exchange-RoutingPolicyChecked: XJlEb84Y4DMSxbFDUAZG4ZQYJTtp53cEUf9Ji6c0hkHFYNiXUUvoKQxigJkeVDz2JPwkjdAyI/OcxMwCZFPSj/9ZGrGYjgxMRCiHTBIW8J3kUYoTVHvkEHCcwPXmqqYImBcKl/FDW8AxagxqVIInTUgI9aV6O43HROxC0cN9kCM0SBJjbG6VCoX3JkjEe1gkHiIWDkvOiKIZUvqQV4rnv9qKa8XNJkhrBkGbPACnhZ0bU3zrkSGw9ZBExh8rcV4enl2L0Ki9YkPcioxXJUVAnwAjr14IpO0RdNHm44DgrxzvsU9BcTA4nDdVseF5euxG7o0Qdbx3G+nKUjYMaSd0Xw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 63209227-6431-4383-7cec-08df57d91741
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB7710.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:50:02.1481
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qLaz/y2lwUacD45jNqdZ5UyT6c0aiGOBjwozGubpGh0pYGuHXJYnh6p+WBjjc/FYQyjAgQAajReL3/xnsIJ8XZEKzNDEEh/C7wrgMhPttQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6908
X-OriginatorOrg: intel.com



On 12/9/2026 6:03 AM, Alex Guo wrote:
> ice_ksettings_find_adv_link_speed() walks ice_adv_lnk_speed_maps[],
> which contains a 200000 entry since 200G support was added, and
> translates each advertised speed with ice_speed_to_aq_link(). That
> function has no case for SPEED_200000, so 200G is translated to
> ICE_AQ_LINK_SPEED_UNKNOWN instead of ICE_AQ_LINK_SPEED_200GB.
> 
> When a user advertises a 200000base* link mode with "ethtool -s",
> ice_set_link_ksettings() then finds no matching 200G PHY type and
> fails with "The selected speed is not supported by the current media",
> and the bogus UNKNOWN bit is stored in req_speeds.
> 
> Add the missing SPEED_200000 case. This completes the 200G mapping in
> the same way as commit 2a6d8f2de222 ("ice: fix 200G PHY types to link
> speed mapping") did for the PHY type to link speed direction.
> 
> Fixes: 24407a01e57c ("ice: Add 200G speed/phy type use")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

Reviewed-by: Tony Nguyen <anthony.l.nguyen@intel.com>

> ---
> 
> Evidence that the bug can trigger:
> - ethtool SLINKSETTINGS -> ice_set_link_ksettings()
>    (drivers/net/ethernet/intel/ice/ice_ethtool.c:2600)
>    -> ice_ksettings_find_adv_link_speed() (ice_ethtool.c:2487-2498)
>    -> ice_speed_to_aq_link() (ice_ethtool.c:2436-2479), no SPEED_200000 case.
> - ice_adv_lnk_speed_maps[] has ETHTOOL_FORCED_SPEED_MAP(ice_adv_lnk_speed,
>    200000) (ice_ethtool.c:421), so advertising any 200000base* mode hits the
>    default branch and ORs ICE_AQ_LINK_SPEED_UNKNOWN (BIT(15)) into
>    adv_link_speed; ice_set_phy_type_from_speed() then finds no 200G PHY type
>    and the request fails with -EOPNOTSUPP (ice_ethtool.c:2741-2745).
> - ICE_AQ_LINK_SPEED_200GB exists (ice_adminq_cmd.h:1269) and is handled by
>    the reverse translations (ice_ethtool.c, ice_main.c, ice_common.c).
> 
> Similar fixes:
> - 2a6d8f2de222 ("ice: fix 200G PHY types to link speed mapping"): same
>    omission from 24407a01e57c in the other translation direction.
> 
>   drivers/net/ethernet/intel/ice/ice_ethtool.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool.c b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> index dffa213734f1..869477d27b31 100644
> --- a/drivers/net/ethernet/intel/ice/ice_ethtool.c
> +++ b/drivers/net/ethernet/intel/ice/ice_ethtool.c
> @@ -2471,6 +2471,9 @@ static u16 ice_speed_to_aq_link(int speed)
>   	case SPEED_100000:
>   		aq_speed = ICE_AQ_LINK_SPEED_100GB;
>   		break;
> +	case SPEED_200000:
> +		aq_speed = ICE_AQ_LINK_SPEED_200GB;
> +		break;
>   	default:
>   		aq_speed = ICE_AQ_LINK_SPEED_UNKNOWN;
>   		break;

