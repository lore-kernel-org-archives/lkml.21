Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797008756;
	b=4N0r4Ge8aqnkxp0x3DdaD7LiI26zk8gJqNODkFzppExvwHTjImoNXBllKToioSqAXSgP
	 kFRH3A5gNjaSI83xThDQwOr0Gf89KwFQBJslkgLSGsgYWZ+es2yXz9s88rqZyv0qGY1Cv
	 RHk22m1lROjaQiRQZFPM75GdXV7N36Y37LpGfotEtiA5wx/KXc0D0wr4Is1fYol+rAfeF
	 O2+voCR1umd5st6za9TkRq8NsdGIo3wQoD1jdxEtEPcUgubMaMYQvTJh658xdZw4oFtAU
	 /iuUETZXiHSwVE4SC6knOCW7PNo7Absvoj7Vx8FF3O9WGF6PNZ4SSfsByaCLF3Hr8qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008756;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=2pdNbXAteNHVRxojdwhaeIdYTEw7SphlYUbDek1Qqjk=;
	b=2jXR/UvuXBpsBOdi+zsQ3PWY6L8cF2NqgFt1YQd1rCETCMMIifLql1iQ6Rp1IvEExtVx
	 oTIeSniFIjfeXWifAdJ0bnbOnyMVCSGO0KXzKkJXLSH63xNBbI/27xXaPaD32wVjRMNk8
	 PzQ+TNzvRJZ78cuMHk8Wt08crhIgiq0rIqkkeyz5sP/Cu1R6vLVlSzRmaKqOGUvBuSThp
	 wuckPzugDPoxPXyWdamida7sw7MW7Khe23gt0ryqIwxWPIOw3Ifg0rkkk+IbGZo3OMcMn
	 3iuq0Mk4q8TazsB3eXJMlE3qsoKmg172ynRQiHQpTWNIszetrT61ex6q0f4HzVHNqhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4SUDyUGp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.11
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013011.outbound.protection.outlook.com [40.107.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B553606A698
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B553606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4SUDyUGp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQViuvWtUrzXcm/1VTVRRuYGzxel6VyWsg5o/GDoGbUxXHUsfzq45Nl689duJrYD84vYlVfsZ7TH0PmLJgFr3NKEcrwODFEBN7oHiXISn7yIMdfHzFfQTyVqcf6VlQ+0wHSpdf6+TiYs/mTDWsm9NremNTX+l0ofLkuE35iqcewD87Tczcr7GyqFGTlURKbSrmzg1KrndX4ypqn43y7gS89Yuo8QDvhuAS3lgjcsasAv11jww2Y1KG8QNfOPb2Jq4Oms59SNn/rcUjfA6ay3v+svu3beGWNCXD8JDmxua/7Q5IwJEfVWRo33mNkBNWd0khYO2euNn7XjvVeWoOf4oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2pdNbXAteNHVRxojdwhaeIdYTEw7SphlYUbDek1Qqjk=;
 b=xpZpxLgvEyAlJaV5S5Byjyi1h2sGwn09PAsD85UGqQH5atHoLyeRymIEzmenN91Mv46QD+t0EJ46/KhS1w7U/ewD6Bq/2+LivGMnggiwr1mmdcpskIw5mF68LyelwZ44bRwRKio73/cUxkvuhcAskyD+ysPh3A6rHsJ0MCc6GjXdzISMOZmOjxqS4M9n+YtIis3tACA1XpbT4rCVqsVk2xifPLkZ+wsknKb8lIgMo33lU+Wq27sympX1O/zx/A+jXM4qyNQSwFpwULAamD7yVnDrUtgg1LpzjJDFHmKcN3UrRK9Lv4XomZJGnoa/KdkzWlHzvtW4gvhtzZp/F32AfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2pdNbXAteNHVRxojdwhaeIdYTEw7SphlYUbDek1Qqjk=;
 b=4SUDyUGpQAEbxQH2KpQGRDZvGAZBtnvaox2o0iLqbCvh1lbKtGv4oC7c/qS4xKeSRRTjqAHvr8h005ewgx2HOPLO1KxdjGYO/UJPu7dngXta38cLJ9EUAyo/KMneWWtY9TmEAeaSS1/SP80aihVdBKiL1Fgy3zCMbWIngoSc/Sk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CYYPR12MB8921.namprd12.prod.outlook.com (2603:10b6:930:c7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 17:05:50 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 17:05:49 +0000
Message-ID: <eea33848-87a2-4e0a-9698-53f91a24d86e@amd.com>
Date: Fri, 11 Dec 2026 11:05:47 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3] arm,x86,fs/resctrl: Generic schema description Proof of
 Concept
To: Reinette Chatre <reinette.chatre@intel.com>, "Moger, Babu"
 <bmoger@amd.com>, Tony Luck <tony.luck@intel.com>,
 Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
 Dave Martin <Dave.Martin@arm.com>, Drew Fustini <fustini@kernel.org>,
 Fenghua Yu <fenghuay@nvidia.com>, Chen Yu <yu.c.chen@intel.com>,
 Jinjie Ruan <ruanjinjie@huawei.com>
Cc: Borislav Petkov <bp@alien8.de>, Thomas Gleixner <tglx@linutronix.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Peter Newman <peternewman@google.com>, "x86@kernel.org" <x86@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <b06e1fc2-87f1-4004-8102-c8cc8928345c@intel.com>
 <b63d0868-68ad-4635-acdf-7a80adfc1346@amd.com>
 <e7888a66-6f8a-4688-8060-dcfdb4e892a3@amd.com>
 <4fae6b67-1bab-4c22-af5b-e251e2d40fda@intel.com>
 <849ea1c6-3371-4dce-b8ed-b4383ee7d1a0@amd.com>
 <c7fab4fa-dc17-4cc6-a3b2-eec259e1327f@intel.com>
 <4b7db855-8292-4d51-b160-3812289d44c1@amd.com>
 <6c8b76b1-ee7b-4c38-afd7-f012629267ee@intel.com>
 <1eb6499d-1b9e-4817-b53a-fd45b9d61d71@amd.com>
 <9d2164aa-b7dc-4d78-8057-f86dfd07617b@amd.com>
 <e087eff2-f74a-41df-8b28-4b5781992555@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <e087eff2-f74a-41df-8b28-4b5781992555@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0PR13CA0020.namprd13.prod.outlook.com
 (2603:10b6:610:b1::25) To BL1PR12MB5320.namprd12.prod.outlook.com
 (2603:10b6:208:314::17)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CYYPR12MB8921:EE_
X-MS-Office365-Filtering-Correlation-Id: 009bb0e2-b9fa-41b7-7c10-08df57a90155
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|1800799024|23010399003|11063799006|4143699003|6133799003|261021121427099003|261021123027099003|261009223027099003|3023799007|921020|18002099003|22082099003|261026121527099003|56012099006|261028144727099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GcsaLvYIeupe7vlrRxjhpzVlJsdk6wONB/usjK+vN0nFpelOxW9uHrHP54HQEaRAPDPJ0LhGn50AU/EgOZX60w8bmy3hxKu7Fip3aRJfC0MAhgJj+AWaM/oRsK8Btxquy3FB3rkTKHAS2rw0KYPUuLZV4YT9SbGO3f4CNNtU3dKoQUug4Y8DtevNAg6AsCI5Z7hiJQm1PTEtKRiegLfYz72ki+X9FX5GjzjRTxfwacgtWaJviaDxLM8Z7iZrI3KaGbzRKPQ1KvPYkPhQWdo8LZoRkqd/f2fHGTCxtJB1UZs7T2fxU7i6k64LVAkstyzXyZoQIJRSiE73Z+sGXMlIL7U2hnW1Wxc5k8LKpzORPYFw+qQ6xqy1Izk37KJaCu0ddTZNWdHr4e7xEALI7PLq3aR4heZT6iIe+41nYDhv3z6b7GaLTRnDTTR652PolTDXnsYQTA/wNV2aFmuFgTTZIq+OJZ7GByWGeKeXkEywm0mdJhyWkQr/23YZ/6CvcR45st/zEonYVFqFzIrC5GMWM9hKGzlxOsyc6SPmTGeDmHijA2UrI+dFNpnSaMGdUdITiqjAvRr/b0zvbtZWim71Binr5qB6bYLBBb7hCMVrjeQ9pjEpwYPz2g2Vjky39UCwIVkR4i3Nvs4vN2d6BPjo9ZzVLIIMxvxpHEzk93SDfiY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261021121427099003)(261021123027099003)(261009223027099003)(3023799007)(921020)(18002099003)(22082099003)(261026121527099003)(56012099006)(261028144727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dU9JZ3BZVklGYmtaZUFKdG95ZmdacXM5UWpjL0NjbE5UbHlTajhROHdWTi9Q?=
 =?utf-8?B?Vno4djhISEhabTJTWFAzVzZ0KzJIdTg5NXFDc2FJenEvUmM5dHNzYmZnSk56?=
 =?utf-8?B?SFMxZlljMG9lQXF6NDVGY0tWVXRIQUcrS0pTeGprRjIwZWltdlQvWk81SmdJ?=
 =?utf-8?B?dER0SnVPWDJwU2Z6a2toaGxMckV6OVp0dGdPZFJ2UEdkT1JHbnVOVDAzZXJl?=
 =?utf-8?B?U0tjZWhFRDk1Um9iQWZmeXF1QkwrZVZKUkJET01JT0NqR3BRVXROTnpldFVE?=
 =?utf-8?B?KzJZaStHd2tWZ1RUZ296TUpLUjI3T1IvM0t3a2hRQVN1MjZJY3dyNE4rN1l1?=
 =?utf-8?B?ZVFNWk1QeGZobTVnZ3Vhb2RrMEx6SnlMUklLb0ZkVSs2aDQyRW5ZR3hJZzh1?=
 =?utf-8?B?WDJScmJ6L0QvdWtMa21qRjFoVE9OMzk3cjI0SHVoaFcxdm82Y2tSU1daeFV5?=
 =?utf-8?B?bzc1eUt3eFN5OGFERnJzSGxRTmhmMi9mNlZPQWF1ZFZzaElPVmJQSlRTS1JH?=
 =?utf-8?B?M3QxaUN4UUZlYTVaa3pESXczdWh4S3ZKSUQxU0I5NWNFV0grcXExOGlvZy9v?=
 =?utf-8?B?U2VRRlpPbFNCejAwZlBZeFMyQ2xMbWNYdHU2QitTTVlSR1lZVVlsMXhmZXN4?=
 =?utf-8?B?T3lpNWJRaXVnZkdVWUlDNDREamR5WDdKSkR4R3d0ODhrc3pQU2srL1AvSUFU?=
 =?utf-8?B?ZVNVTEJ2eEJVdk82ZXBHZ3BXeWFxUDZLaHJFelZnMlA4Z1B6MlVuaEdqVVBS?=
 =?utf-8?B?SzBpdFNhNlI5WE94K3M3M29JMzNzYmlWS25qT3F3anNwaXdnNmhWK0NnUisx?=
 =?utf-8?B?N2RUZUo4d2pMS3phaWs4YmF2TlFWSGIyUzh6a1pzRDRGb2hpd3JMSjlHZjF2?=
 =?utf-8?B?K1BiUUN3dllKc1o3bEhvSHQxNFNoWUFqU3hScnFZdDF2SHNOS1FnT0VDcEw3?=
 =?utf-8?B?QnhycVI4Z29VRGVNWmJiQS9Zd2NFbURmSWpvWjRuWStDaThzZ1l2ZnVrRzBq?=
 =?utf-8?B?MkJEbTBnRnpKdFIxd3F6VjJMTVF5UVVWZkJiZ2xFVzNyOHNzR3VFSEs1MHhk?=
 =?utf-8?B?Rm4zVlVBRG9RRldxelRnUlRQdms4bEZkVERRc3IyYXJRWDZpNVA2U2RzUWF6?=
 =?utf-8?B?eVBUMUFJcDRDdzE0N3BMT2Q1a1hDSFkwQ0p6YUJyckhmVHZKMjhiV2EvWGp3?=
 =?utf-8?B?TVBpWitQTlF6SlhKd0FtNkZteW9zdmR1cEhXdllqSS9yRTM3aHNvVXlnSlky?=
 =?utf-8?B?bmI0V0ZMTGpkd2NwN2xlT08yNzVPRWdHOGI4blozaHhtUzdvMUE5RnFRaU1o?=
 =?utf-8?B?enY4VEY3UGdMalBXRFROd0Z0QldzOWRwaWpkU2pHV3hlcFBVaUFxT3V2aTlq?=
 =?utf-8?B?NU5DNHpYMFFGSXFQOVA0MWlyZ0l3ZDNUUlJLWVZOK2xjekF5Ymxia3dGSFJk?=
 =?utf-8?B?SG9McmdMR3ErQzFENzYwZ2gyWGxVZnpiaXdqTmsxVW5TWXlldi9MMit1TitF?=
 =?utf-8?B?dEVtdXg1V29POWxnS1JUUlhDMXR3UWdRRlBxMkttbGpHeXQ3dDBPTktyNTFu?=
 =?utf-8?B?NlJTb2RPUk9UNldUaEd1dGdmUzhKcjR6SzhPQXJ3L1hod1VuWGJmbTNrSU9u?=
 =?utf-8?B?NmRJQk81WHNybkdib1dEeGEydkFQVDlWb3JsTElPeXJoUytrRUZBUW9kemxG?=
 =?utf-8?B?aHRWTStJSUIrY1dkdFRwaUx1WlFCL0ZkNHQ5NW1FeUI0MjdCdTNtRTRuUU1Z?=
 =?utf-8?B?TDVJQmZtMTNqZ0ZndncrdmpSaFMzZEE4RFVMMzlRWStyOFhHQnBVUkY1RXFs?=
 =?utf-8?B?QXNDUmVhdE9BVUwzd2Z2WVZYcyttckFUYko0L1I0RzUwSzdvRDM0dzZZUGRa?=
 =?utf-8?B?TEtTYnBacCtNd0w5UmcxUGYwOE1BZTZwc25CdTBhdlNwSHQ5SlE5YTRnWGdO?=
 =?utf-8?B?TXlzSkkrMGpaRGlyMFR2alZ5cThHMTg3RXcrNDBocmtOZElBSitDSUNyaEVJ?=
 =?utf-8?B?OEpENnhYektySmxra0RGWWVHaTVnenpCYjcxeCtZQStIdGIrQlhDV1JTbDZq?=
 =?utf-8?B?bTNpaFVYNHdxSzB2U0IrZXlLSmwyNFVFNlJvaUI2SEZacHlJY3UyT0xJSXFz?=
 =?utf-8?B?SnZQVnZlZXpoT05iNkZPUnJET29xM0V5TDZrekJnMjF1c3BGeGhOOGZyK2lU?=
 =?utf-8?B?aEJUY0lJaVI5MzFJczRZcEZ5N2pud1FydnVJZ2lHQXpLVm9oVDFhcmkxeGVI?=
 =?utf-8?B?bXR5dFB5ZzgvUy9DWFNxR0xWQ1R0SW4zVnhYNm5oRHlPY3pPNzhVNExjKzR5?=
 =?utf-8?Q?QUQKeU6Qnawkl6vL2n?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 009bb0e2-b9fa-41b7-7c10-08df57a90155
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 17:05:49.6656
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sf20JId+VTvaRt36ty8XpKngXF82GzNDMvAp+nLq9raVPlVJiWzO/ra4Z5ashRUA
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8921

Hi Reinette,

On 12/10/26 17:08, Reinette Chatre wrote:
> Hi Babu,
> 
> On 12/10/26 2:23 PM, Moger, Babu wrote:
>> On 12/10/2026 12:19 PM, Moger, Babu wrote:
>>> On 12/10/2026 11:15 AM, Reinette Chatre wrote:
>>>> On 12/10/26 8:29 AM, Moger, Babu wrote:
>>>>> On 12/9/2026 5:08 PM, Reinette Chatre wrote:
>>>>>> On 12/9/26 10:06 AM, Babu Moger wrote:
>>>>>>> On 12/7/26 21:47, Reinette Chatre wrote:
>>>>>>>> On 12/2/26 9:14 AM, Babu Moger wrote:
>>>>>>>>> On 12/2/26 09:31, Babu Moger wrote:
>>>>>>>>>> On 11/19/26 23:04, Reinette Chatre wrote:
>>>>
>>>>>>>>> One question about the naming:
>>>>>>>>>
>>>>>>>>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>>>>>>>>> <resource>_<resource_scope><control_scope>_<control name>,
>>>>>>>>> <control_scope> is dropped when resource_scope == control_scope.
>>>>>>>>>
>>>>>>>>> For GLBE, the naming would be something like:
>>>>>>>>>
>>>>>>>>> MB_L3NODE_GLOBAL if the control scope is NODE
>>>>>>>>> MB_L3SYSTEM_GLOBAL if the control scope is SYSTEM
>>>>>>>>>
>>>>>>>>> Is that the expected naming convention?
>>>>>>>>>
>>>>>>>>
>>>>>>>> What does the "GLOBAL" signify? It looks like a scope? Since the control name already
>>>>>>>> contains "L3" and NODE/SYSTEM scope that makes it clear what the resource and control scope is
>>>>>>>> ... what does the third "global" scope signify?
>>>>>>>
>>>>>>> "GLOBAL" is the control name here, just like "MIN" or "MAX".
>>>>>>>
>>>>>>> I chose  "GLOBAL" because the feature is called Global Bandwidth Enforcement (GLBE).
>>>>>>
>>>>>> This sounds like the AMD marketing name as opposed to reflecting a property of the
>>>>>> resource self? What if another architecture comes along with the same feature and calls it
>>>>>> "Universal Bandwidth Enforcement"? resctrl fs is not a place for architecture specific
>>>>>> terms but instead aims to provide terms that reflects what the control _actually_ does.
>>>>>> What does "global" signify? Could you also please consider my question above?
>>>>>> Since the control name already contains _two_ scopes (L3 + NODE/ SYSTEM), "global" reads
>>>>>> as a third scope that I find unnecessary and confusing.
>>>>>
>>>>> AMD's MB control has traditionally operated at L3 scope. However,
>>>>> customers sometimes run workloads at NODE scope and other times at
>>>>> system scope. Managing bandwidth controls at the L3 scope for these
>>>>> workloads can be cumbersome. Therefore, users requested controls at a
>>>>> higher scope to better align with their workloads. That is why it is
>>>>> call it "Global" here (meaning either NODE or system wide scope).
>>>>
>>>> Right. To use this new feature user space needs to know what a domain ID represents.
>>>> The GLBE control can be either NODE or SYSTEM scoped and the existing planned naming
>>>> (MB_L3NODE or MB_L3SYSTEM) already reflects that accurately. Adding another term
>>>> ("GLOBAL") that can mean "either node or system scope" when there is already a term
>>>> that indicates the scope specifically is unnecessary, no?
>>>
>>> Yeah, that is correct. We don't need another name.
>>>
>>> I misunderstood it looking at RESCTRL_CTRL_NAME_REGION0_MAX and RESCTRL_CTRL_NAME_REGION0_MIN registration code.
>>>
>>> Just add the control to the default resource with the new scope.
>>>
>>> +       hw_ctrl->r_ctrl.scope = RESCTRL_L3_NODE;
>>> +       hw_ctrl->r_ctrl.type = RESCTRL_CTRL_SCALAR;
>>> +       hw_ctrl->r_ctrl.name = RESCTRL_CTRL_NAME_DEF;
>>> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.domains);
>>> +       INIT_LIST_HEAD(&hw_ctrl->r_ctrl.emulated_by);
>>>
>>> This is fine with me.
>>>
>>> info/MB
>>> info/MB/bandwidth_gran: 1
>>> info/MB/control_mode: [legacy]
>>> info/MB/delay_linear: 0
>>> info/MB/min_bandwidth: 0
>>> info/MB/num_closids: 16
>>> info/MB/schemata
>>> info/MB/schemata/MB
>>> info/MB/schemata/MB/max: 0=8192;1=8192;2=8192;3=8192
>>> info/MB/schemata/MB/min: 0
>>> info/MB/schemata/MB/resolution: 8
>>> info/MB/schemata/MB/scale: 1
>>> info/MB/schemata/MB/scope: L3
>>> info/MB/schemata/MB/tolerance: 0
>>> info/MB/schemata/MB/type: scalar
>>> info/MB/schemata/MB/unit: GBps
>>> info/MB/schemata/MB_L3NODE
>>> info/MB/schemata/MB_L3NODE/max: 0=4096;1=4096
>>> info/MB/schemata/MB_L3NODE/min: 0
>>> info/MB/schemata/MB_L3NODE/resolution: 8
>>> info/MB/schemata/MB_L3NODE/scale: 1
>>> info/MB/schemata/MB_L3NODE/scope: NODE
>>> info/MB/schemata/MB_L3NODE/tolerance: 0
>>> info/MB/schemata/MB_L3NODE/type: scalar
>>> info/MB/schemata/MB_L3NODE/unit: GBps
>>>
>>>
>>>>
>>>>>
>>>>> We are fine with using either MB_L3NODE or MB_L3SYSTEM, depending on how MB is configured on the system.
>>>>
>>>> Right. Depending on how system is configured the arch driver needs to enable
>>>> the right control. Do not use a generic "global" name that leaves figuring out
>>>> the underlying system configuration as an exercise to the user.
>>>>
>>>>>
>>>>> Now, I am wondering what changes I need to make to my code in [1] to have the control appear as MB_L3NODE.
>>>>>
>>>>> [1] https://lore.kernel.org/lkml/849ea1c6-3371-4dce-b8ed- b4383ee7d1a0@amd.com/
>>>>
>>>> ok.
>>>>
>>>>>> I understand "GLBE" to control _exactly_ the same resource as the existing MB control
>>>>>> with the only change being that the user sets control values on a collection of
>>>>>> L3 QoS domains.
>>>>>>
>>>>>>>> I expected the controls to just be named "MB_L3NODE" and "MB_L3SYSTEM" as
>>>>>>>> highlighted on slide 5 of
>>>>>>>> https://lpc.events/event/20/contributions/2368/ attachments/2066/4625/resctrl_2026_combined.pdf
>>>>>>>>
>>>>>>>> I understood from your message
>>>>>>>>
>>>>>>>>        https://lore.kernel.org/lkml/9f5c1a72-90cf-44e4- a269-7bdbd0c923b8@amd.com/
>>>>>>>>
>>>>>>>> that you agreed to this?
>>>>>>>
>>>>>>>
>>>>>>> Yes, that's right. I may have missed something while porting GLBE on top of your series.
>>>>>>
>>>>>> There indeed seems to be a misunderstanding. From your answer I understood that
>>>>>> you agreed to MB_L3NODE and MB_L3SYSTEM. Do controls with such names encounter issues?
>>>>>
>>>>> There is no issue with the naming itself. The only requirement is that the control name and the schemata name must match.
>>>>
>>>> The schemata name is the control name.
>>>>
>>>>>
>>>>> $cat schemata
>>>>>               SMBA:0=8192;1=8192;2=8192;3=8192
>>>>>                 MB:0=8192;1=8192;2=8192;3=8192
>>>>> MB_L3NODE_GLOBAL:0=4096;1=4096
>>>>>                 L3:0=ffff;1=ffff;2=ffff;3=ffff
>>>> The email started with accepting MB_L3NODE but ends back at MB_L3NODE_GLOBAL?
>>>
>>> What I meant is that as long as the schemata name matches the control name, we are fine. We can simply add the control to the default resource with the new scope.
>>>
>>> With above changes.
>>>
>>> $cat schemata
>>>        SMBA:0=8192;1=8192;2=8192;3=8192
>>>          MB:0=8192;1=8192;2=8192;3=8192
>>> MB_L3NODE:0=4096;1=4096
>>>          L3:0=ffff;1=ffff;2=ffff;3=ffff
>>>
>>>
>>
>> Coming back to your documentation:
>> ====================================================================
>> User interacts with the supported controls via the schemata file. The schema name of a control is constructed as:
>> <resource>_<resource_scope><control_scope>_<control name>,
>> <control_scope> is dropped when resource_scope == control_scope.
>>
>> The resource name is <resource>_<resource_scope> but this is not consistent
>> for legacy resources:
>>
>> * For backward compatibility all legacy resources have a default control
>>    that has no control name, and when the control scope of the default
>>    control is the same as the resource then the control schema is just the resource name.
>> * MB resource has resource name "MB" with implicit L3 scope, any new
>>    control of the MB resource contains the control scope as part of the control schema. For example, a new "MAX" control with L3 scope will have schema MB_L3_MAX, or a new default control at NODE scope will have schema MB_L3NODE. Similar for SMBA.
>> =====================================================================
>>
>> You have provided the option to specify a "control name" for each control using the following naming convention:
>>
>> <resource>_<resource_scope><control_scope>_<control_name>
>>
>> On that basis, we could name the GLBE control as "MB_L3NODE_GBL" or "MB_L3NODE_GLOBAL", or use another generic name.
>>
>> Do you see any issues with this approach? Isn't this similar to MB_L3_MAX and MB_L3_MIN controls?
> 
> Yes, I do see issues with this approach. See my previous three messages in this thread.
> Instead of repeating myself a fourth time without receiving a valid justification in return: nack.
> 
>> The reason I ask is that we might introduce other controls in the
>> future with different semantics but the same resource and control
>> scope, such as MB_L3NODE_<NAME>.
> 
> When those arrive they can receive a name that matches what they control. I do not see

Alright. That is fine.

Thanks
Babu
