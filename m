Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796933402;
	b=a1FeeIvlOSSraCwMtTnpakqXfgJIejN2qaGrTWSoWeUnCgtSUo63if4gqiTX6nDZUhgm
	 FBzLWU+7+wn2/XcAES5RQpRJGcGXIHn3cJZ1oCiyJfeBD6hfF7H7ikDiUeCMSMsD0gF7r
	 Z7nYmCL3bgSZioH17QHeHxKBiWwStjDbMtZBl05nJ/GgHTdclt7FSOi3ATTUF8p5g9AwH
	 QshpvD4qf8IVl60LGznp3p6HNdqXtXN4roRAx/wLIn+KGP/qRMVnKH7p2Igo1gq9G5ISg
	 /Ij5eQYcmP38jqN42/F5ZupiuxmQiJnHvlP2QKzjadvCczX0MyHid2xCKYaQe51f9zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933402;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=I3V4uEHOie3xDN3xBFKzJBSzdHiLZ70S8N5vuBJgEk0=;
	b=0+64KAHKbwsPSZke/V1HNT14XhyoythZksMMwadmgVB3JY3/4B0dzKbLHrqQpV/Y1TBb
	 2Wm/8RX37f+cppmzE+gcLG96nGB45dqTnXuecqOvU2hF1IRfQW7e5hZG3ufuuaTze+gqc
	 r2AUyyAukw/7Fmqt3p+1KlPxDgGvgIcwTRoiZY1yqTYfAx4/OfoVDzsHu84kyg6j9b1Bd
	 ueTbdmb0DmhEra8N/OFzEkHqIda7nqO2Z59JfbHda9gzZSbWe/uijdsnyZq0j1x8Kgcqy
	 dte3RP7/foB/Gw+sNywNZloAdWscYFW2/0Ks4RDUj5Ds6qEgufJVl2WnT3ouN9F6DBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SOtX0iKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.33
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012033.outbound.protection.outlook.com [40.93.195.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF0B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SOtX0iKC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l4vmG+SP0MyxOyIEf9ftzZdsHZKRXwu0QA37LiQsQL1A84Xo2cpUvXcCiqJ9gddZtJi57/5QXpl2accz13TvBmdAGFh/hXbjk2G0gtMuz/hePVab1R2XcgHeXoKRRuRRPAYEaWEygQPF28G64PYhZ+irao+i+l8S/gWVIp75MO6ITiaJWIp3N4ZT6uPhAxBKIK/qQ6uagYFgDSjrnkGm9U79MNv09S7/V0oGTSAyQ7jWy2djdxUQz8XDupPr3H0tGz1+duVbGluBeab8pV7Q2ZMDHQqNOoAqvZJeI0bXCjOeA31e/+bHaTgFw4XwPvNjR1K4d7hHe3cVJA9TI/W7Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I3V4uEHOie3xDN3xBFKzJBSzdHiLZ70S8N5vuBJgEk0=;
 b=OIxgQ5a4E2ghLt01n1z86/Rwti92iKAgCmfXE7Tk/mRbCG3ZYn267sgeIDD/R9xgMjiGNsbcnHaltmze3EG4JWYxFimbpWkJSXS4StGFDb9dc5zH/waIzMoKKWnNtRjMOyOos2kZUKFrT9fRI9o6roB3m1j54/lOprZqtmixUNPs549654FxgE96rGexKYy68uf7j9skVnTh4k1VL0YVuLBcKvJvTodmpsbSfJbwHLYCs+AFWvIKQsRheE6SlVtJa23+/ekrliqh77xVWZTpsFOw9VpJ0+CpIODb6Bkoi2i79gKoySaVjtL1UNIEKFPM3a9ZArpp7frhSWpy+KUqLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I3V4uEHOie3xDN3xBFKzJBSzdHiLZ70S8N5vuBJgEk0=;
 b=SOtX0iKCNvOJKIZ58z29L6luRanrnTkJJiS7E+ezRhHlX7CfHOrV9pTYDD7C7NFEwGeKY8bxGbO8eAfYz3hfUkfxK5TviKmCntIZpvi7Z6eJzaUrYU9Mn6i+iEx4g8w6jZ1aGJPvJIgSxQif233h0fiWz5V+0f1moEK1YrzorGE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 LV8PR12MB9229.namprd12.prod.outlook.com (2603:10b6:408:191::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:09:52 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:09:50 +0000
Message-ID: <b51007a4-2003-4fc3-99b2-f17f4a051433@amd.com>
Date: Thu, 10 Dec 2026 14:09:47 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/7] drm: add a generic dev_type sysfs attribute
Content-Language: en-US
To: Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Min Ma <mamin506@gmail.com>,
 Lizhi Hou <lizhi.hou@amd.com>, Oded Gabbay <ogabbay@kernel.org>,
 amd-gfx@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org
References: <20261210-amd-staging-drm-next-v3-0-455f9141ea0b@amd.com>
 <DNHBBXKBY6C3.3OQOKT6ETFN9O@kernel.org>
 <b5bf2eee-c4d4-4694-ae8b-3585e582eb1f@amd.com>
 <DNHBO7NG0AQW.YCMDRWO8BZXZ@kernel.org>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <DNHBO7NG0AQW.YCMDRWO8BZXZ@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS1PR03CA0002.namprd03.prod.outlook.com
 (2603:10b6:8:450::9) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|LV8PR12MB9229:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ccd6566-1c09-4f4f-59fc-08df56f98b81
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|1800799024|376014|22082099003|18002099003|261026121527099003|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261026140227099003|261102123227099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	zwJmxN9cmGwJKBW70EwlmIgK1DgAb6ivq9wUsGNwHUZUIIZXg8KLgQAb7eHsVfv5GLm9ImQ3r0J+WEqdBodVf05zJSDGmWgxaT/U60qDoQH982CA7973MiPNvrn/GuGxBMsc5fWLOQlZTPGKVIQE0A9RNaT5JLSMlBxlk/mUT7h/og7ZZYlopHhannUcqWqOl4nMiYlr4KP6iIaTQoTaUJpCYe4gP/9U6AY5D6PJFoj3usn5rG6L5mE06tfFQ9bjsPudQBDPtTC19tGmeV29HKVEXYd5hXSNnVQNo2Su9/r7Ik+sbobXAJoxDyUJKlincaX5bHm11aLEC0FF4Hpvh8IELUUbD5c5R3GAqnRTF2XFZcRYif/Ek+6ZYAc9F67mjLSJpZuIk7wnWTrBcyuKKi/qn2My4gz+26PMb7KQxH6Xxsv906cwdxE3me8XhmYF2k8v6GZvjooyYzUMZfecb62vg0zzIblRmlJQ9P6sywQw+YRfUxUXAO0EkXaxMt7Ae+ghVrUkiIth6cyyx+Ksb2jXC/D7QNNNaFOWyQ84uygimt/BxXVywLDRdpRuXBD0AaO90LS43g+872fX21XOuGH9Lme4VoUKiFkhgK/CrOjamfwbnACJNOh7eJQFdAuiAUIncjBtIz3DUeeJ4Rb4+fHk3/SApZlNncIPmH0vmaI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(22082099003)(18002099003)(261026121527099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bkRQcHpJSkR5OUFLaFJaVFVVMWtMeUVkaEU1OVVxa0hHODJxNitjTDl1RWJy?=
 =?utf-8?B?T3o2eEJJNHVaclV0T3lTR1BpTi8rV0VwVlgzVjBwQldEOGdoOUxwMTVtN0d5?=
 =?utf-8?B?VE1lc2xDOExlT2dZQUoxQVI4ZlRxUEZleUQ2ZmhSRUpSUFVZdW93QkRHSklD?=
 =?utf-8?B?M1V0ZThmeXI2d3VXcmppSXA0a3Y3bWdyVGtKUXdQRzZ0NnBlSDZsZXJYOE00?=
 =?utf-8?B?QzBDQmJDMDBBSXV0MTE2YlRML2NSU0hCaG5TVk1WQWFjWnkxMFNGc1N6NFRx?=
 =?utf-8?B?NXBzNUY1WnZxQ0xZaGkwOUZGMEJVSDMzcS9JYVNSYnRTYXhycUo0T3JONVY2?=
 =?utf-8?B?blNLdzBzN09xaGdCM0JRSG5yd0laYkVRd2xtaVRTYlF0NitnWnpUbDN3MVY4?=
 =?utf-8?B?NHFzOUUwbTJQZHRjRXRwRTVUN05ZTnp0YWlKMkZVekpWTmNCZjB6YWpRS1RE?=
 =?utf-8?B?Wk16TUNTMFNpUlpwNzlxbWoySEtwelJZdmNtWkV5QjZXOWk2WkpPc2ZsaU45?=
 =?utf-8?B?TEpvbjUzOXJhZjdUdkJVY1VqR2pCcTlSWDJuQzN6MjhaODZhNWZsYWpUSGpo?=
 =?utf-8?B?ejhMOHI3cUd0dEpCTUorZlhNcGtQWE8waCtkSDZvbkcwYnorOUdPWk5IUy9y?=
 =?utf-8?B?bEVhTWV6QmszYWNFS2lNTWpma0dMbFBvMVZkNUpOSG5nT1pZYXlHQysweTlX?=
 =?utf-8?B?WWlFY2lOK1diTDJPWnVSNjUxb09Xa0Jtc2ljdFp3SVF3bFNSSmRFTGRweU4v?=
 =?utf-8?B?SHFqQ0NBVTZqUTZZNVpnR2p6VC9BTkJpdEREQ0dINCtRdEZEUDBhK2U1NTI4?=
 =?utf-8?B?WGhMQzVVTXJVdlROd09XWDNoaUpnWlY4ZWxYaE5PenFFUHBjdjVwMUw1UkR6?=
 =?utf-8?B?UlUyY2l1SFVTMmU5aUhYdWNsS0s0Y1cwYy9md1pUZEZBNGNQVE9STG5zZXNH?=
 =?utf-8?B?ajBKVk9XLy84cWhJMjNvbzRmYzJ5SDZIWVM0LzhtbnFVRXdaVUlZMTN0a0Zv?=
 =?utf-8?B?Wk5nL3VLTzhad1J4R0d5SWdROTNzb0Iwek5QUjI1eFRXU0RPTmVRQktXZFZa?=
 =?utf-8?B?Y0w3bS9hQTYrRm5uOG1wS3QyU3IrYW9yR3BlcEMwRjMzQ0lQUVhRSjRDRjN6?=
 =?utf-8?B?czY0WG5nQ29lQ1NyZ1pJTllBL0Y3ajk5K3F2UXdIQW5JMUN6cWZTdlB4cUNF?=
 =?utf-8?B?QmFNTnVheTd6NCt6UUlMYlpIaWd4RFFCdmlRZEwydWZUYTJFNlRjZXBDalFW?=
 =?utf-8?B?YVE5QmhGN3cyZGVQMndwS0dZaGl3dTRxdXI0WngzczRnQ2oyMHBvbFYvSHRa?=
 =?utf-8?B?Q2czNTBEdXVHSXh2VjJQRHVMQ3VGQ0oxTWlCWmNCQUE3NzY1c3FjUkRhMUlG?=
 =?utf-8?B?RmsxQ3RRQ1Q1UGwwckI0Ujg1cnh3d1BhVDNTeHIwbEFadjE2Zzh6VW9SdHN5?=
 =?utf-8?B?SklHZ1hZU1hTdm5FWGhQaE50WVBuM0xWbUh4di9yOE41V2YzVTdrb3ZXZk12?=
 =?utf-8?B?cjdUOGFHZklTbmwzYXM0Zk9JK0IxYmlTRkRFeUpFTFlKRlFKZGZLSU9tcXgw?=
 =?utf-8?B?eWJhUGxkbXU0ZUd2MzlZWVZhTGNwa0tPQ3BDTnJhOENNdjFhVEtMSGc4OEli?=
 =?utf-8?B?MnhLZXViRDZ6Y0hvelFmaUZCeUUyaU9Ec0NkMjZzM3J3cW00RFM4T3J2WDlK?=
 =?utf-8?B?cUJwUTdITEZNK2lCdEhLdXBxTE4yNWtvZll3aWpTakkxQUR0dHh6TnNwVkk1?=
 =?utf-8?B?YXFjRTRGMFBpS3hDWUEzWkFtOFlIbmcwTnpMY1hCYVBMVEx3bUJDVCtZRFh3?=
 =?utf-8?B?YmxPR0YveXhvNDFQU1VwSWhvcy8zUlJHdmY1WWdFRmJOZEd5V3N1SkVKUGdM?=
 =?utf-8?B?ODMyeUhsWFhrcDhHcVFCT2V1d1RnR3NvOGQxeVZnUUVqZHdKOXQwZFluOWtr?=
 =?utf-8?B?OXIwUXVlMmp6QlFUcko1T05MSTBuNlQ0RHNlekRpeU05NVNEaTZjU2w2K1RJ?=
 =?utf-8?B?eGNaOFVVd0wxMTgvYnhjbVVmZ1BEZkc5UTVONXhNUi81eUVDVWVwb1RYeEJt?=
 =?utf-8?B?dmtvaStRbjRkb3N1QThJeGVUWmM5WnRzSVF6TnJySThrWjdnMzJEYXZTUTZL?=
 =?utf-8?B?NlpYL1JHVjZBNTVXR3dURlJQNHNKbC90UGUwWHRyTElsdGh0Y2djTXIvQ0k3?=
 =?utf-8?B?RjVFRE5LV1BhWnc4c0ZYQ1JvWHBPNTdyakN1dHdNaVVBeXgwQitXa0VtSU9W?=
 =?utf-8?B?WnBodVI5SzdCUUJGMzMwajZSeU9YK25PRkwybCtkRGxVWDNnNXFXNTViMHlV?=
 =?utf-8?Q?nErbgTvGFUgApYEjJ6?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ccd6566-1c09-4f4f-59fc-08df56f98b81
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:09:50.1012
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XPjKGXrdVNWcPXl78GwNGheIzER6yH0amL3SDR/0FOhf+XRdiD95NDNz0JXyp/43Ny3BQYuvJWXQQh9h9NQmsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9229



On 12/10/26 14:07, Danilo Krummrich wrote:
> On Thu Dec 10, 2026 at 9:00 PM CET, Mario Limonciello wrote:
>>
>>
>> On 12/10/26 13:51, Danilo Krummrich wrote:
>>> On Thu Dec 10, 2026 at 8:35 PM CET, Mario Limonciello wrote:
>>>> Userspace has no generic way to tell whether a DRM device is a
>>>> discrete or an integrated one.  This series adds a dev_type file on
>>>> the card, render and accel nodes that reads "integrated" or "discrete",
>>>> and has amdgpu, i915, xe, radeon, nouveau and amdxdna report it.
>>>
>>> The series leaves the Rust DRM core code and drivers behind, do you mind adding
>>> it? It should be an argument of drm::Registration::new().
>>>
>>> Thanks,
>>> Danilo
>>
>> I don't mind putting in the DRM core rust changes, but I'm going to need
>> some help.
> 
> Of course, thanks!
> 
>> I checked with an LLM and it thinks
>> * all 'nova' supported GPUs are discrete
>> * all 'tyr' GPUs integrated
>>
>> Is that true?  If so I'll add those in the next spin.  If it's not true,
>> how do you tell?
> 
> Yes, for now this is both correct; we can also just land this series as-is and
> do it subsequently, i.e. no need to defer this series.
> 
> Thanks,
> Danilo

Well it's no big deal to send out a v4 with 3 more patches.

As long as those are accurate right now, I'll wait a little for more 
feedback on other patches and send something out tomorrow or Monday.
