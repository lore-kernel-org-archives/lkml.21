Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620652;
	b=Zf04Rl+6m0jtDVnZWMmcaXwRS98hbwRyb1QzilxEQpsZ3fPApvqsaVxUNcJskdY1FEyE
	 kumrSfgWpn+Gs7Pe/RSIRHPHraoO31R93lxhygbPWtbcDQB3BIUTlPK2djL83/XYL9keX
	 f0g8l6Waa3RbCt9tPUuCZTvyD2hRaySLPsj87YFjdDw9XGHoJl1hQEpirwDLIFksuCef5
	 lYOFfSdrHRpiElG9PC3NIACzQm08jSJkMx4BSGyKwzNL944b47fRpz6GHsl7nesirkO7Q
	 fAI6cyGvXQOtyMyfolwsDJPHE7jC5pOaRyvzsP0VgHK8KNCA7Ps+p/ZB+PrzNUGView==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620652;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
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
	bh=eZl12e3y92O3Wddk48k9PVYvANmPsWumH0tzG03fkJc=;
	b=j+qJMY1lhDhaQxGQ3AZMyDWPJEZjnFegFd+BZMnI23zVscJ9JHaoC4eOxtzzR0U8tD16
	 GXpqC/Fqdl3UtOoy57GSXPw2hjHMRIafviYeleC4biqE5i92jp3BcTyDpV2sKmAR84eMS
	 /Bd7GFjMjLmHGv+XlzXuhIgn1bx3l5v8GJHScl/vpGX4JFwsSwdaukZloHA/u30oV8V5u
	 /MKQCxe9/8D+JbqXw4Fr4i5eGHx97bJacnhr0b1CrmiXIzpYBD/QpxiBgeZLxM1sDLDqX
	 ECbljjNq7KCEK3YEJX5rjnYVYkKWmFAVVi5zFofS/Azbqs1LItnIxfR8cwLzmMj7MEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aMZ7JNa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.58
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010058.outbound.protection.outlook.com [52.101.56.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F1F606A32D;
	Fri, 18 Dec 2026 19:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4F1F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=aMZ7JNa1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G6RMkzsq6XIE7q2S35oRNFYEtsjxcQ7t4HqijajBZy0+MEKrjnkF+QmcL1OjuTZnhvMGuMLI/VIZeIa7fKtL3ICC3tomDnKJCMUflPexv4Q3wFyBMgwWW8IvTzJ4A5e9BcatwZvKRlRryGmu+9CzsdBCXXcPeLiy2L74p1ETlzS5406pXxcQC9Dm3tAyOP8Ev/mNHlhwBzf+5VmtC9qOb0cgqhbaCqGMor5+g00RhgGg2BlRrQnAjGoePWSXEvjqHvL/lG45kYkhGBerwb8iNmW4RsAHMhAiHe7qWPXx1EcstyTQogOF5DcAWqekY1VGRbQBLg2h5dHQH2V3tF+3dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eZl12e3y92O3Wddk48k9PVYvANmPsWumH0tzG03fkJc=;
 b=UgyIBqToHHlHRsSUXQ+If1ftZSXo41x9QHgAdu9vuxYGCuNDr7hpsmSi3iE3rRm1VhM2e4waYJ1W/AMtnYquEYwPxkel+mMWgiZ6A69+MKFaqchapVyDrfibyUD8EsiXwr2wbo9azAzJ0G2Rj/0NghU+W+ZzzvfiPX8w0R8mBaDIH07qgWAyIhWtizEs2il8wr3Xvv9VLxW9PTFteWSR4NHA4LSOuP5VHpZwuXDFiK49qc3R2QEgj7rb7EnSW2GDfvJYzrC/evvosS2euSMqLQB6k4ajLf1+K1mcm3XfjkHtUPTDYJdUF9V3EgK6tuN8WUUfpGZ8McSH15plG5sZag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eZl12e3y92O3Wddk48k9PVYvANmPsWumH0tzG03fkJc=;
 b=aMZ7JNa1Z4xRHcGcD9g3XuaHC1Mw+R6XG785lOMH4RMn15CF2SWu8o2BFiOOleafQeRZpPJcQ14tx6ShQFS/jVuIjmqCXR2zFd7tigJEMldE+4IXROFIOfBQe4AEF+nHN1i7xfts+7cYaTt2bDVxQVvHocrJ8ZzZKc7uipO7HUY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by SA1PR12MB8699.namprd12.prod.outlook.com (2603:10b6:806:389::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 19:04:05 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 19:04:05 +0000
Message-ID: <f40b642b-f7f3-448d-835c-46df0c338fd7@amd.com>
Date: Fri, 18 Dec 2026 13:04:01 -0600
User-Agent: Mozilla Thunderbird
From: "Moger, Babu" <bmoger@amd.com>
Subject: Re: [PATCH v8 10/20] fs/resctrl: Add interface to display kernel mode
 status
To: Babu Moger <babu.moger@amd.com>, tony.luck@intel.com,
 reinette.chatre@intel.com, ben.horgan@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, Dave.Martin@arm.com, james.morse@arm.com,
 fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 kmehltretter@gmail.com, arnd@arndb.de, rppt@kernel.org,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 luiz.capitulino@linux.dev, seanjc@google.com, binbin.wu@linux.intel.com,
 ewanhai-oc@zhaoxin.com, nikunj@amd.com,
 ricardo.neri-calderon@linux.intel.com, ashish.kalra@amd.com,
 peterz@infradead.org, thomas.lendacky@amd.com, superm1@kernel.org,
 kim.phillips@amd.com, prsampat@amd.com, prathyushi.nangia@amd.com,
 darwi@linutronix.de, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 eranian@google.com, peternewman@google.com
References: <cover.1797449633.git.babu.moger@amd.com>
 <571744fab21c80e3660557bcca116bfb130f142b.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
In-Reply-To: <571744fab21c80e3660557bcca116bfb130f142b.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA1PR05CA0015.namprd05.prod.outlook.com
 (2603:10b6:806:2d2::24) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|SA1PR12MB8699:EE_
X-MS-Office365-Filtering-Correlation-Id: f4ca2b9d-7da6-4446-a698-08df5d39afde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|56012099006|8126099003|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|260925022911599003|260925021911599003|260925021311599003|261026121527099003|261022113327099003|261026140227099003|261009223027099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	oMh9YzbP6ieDuG26pq8TwjkNXCzhs/2Us4VcgtNnWZKrXPk0csjCH4bm5BVYFACubQ1IkOZyQTrkAFhLsaFggY9W6v9DdrJWtX/h/lqP7CNKhITWwYmiaNrWjgjS10vDv1Ruz4WquNEA74Y0XYzZPfl/6Qog/S8Dx4tljQVLAoI4ZJ3MeDcIlRhyjpL/lV7V9UFPlXO9eHFx9wQ5t1pQt3Y1eVv6wlImEXVkOwLGFzO0OHywLZnyPMqer/rAQMxoPZGjTbAjpftpRo+j3ifxvK2vQcJ9BBLghBE7Pw0oUlXf2+/kJcu6YnHP6QJcNXs9fSxmFCBs14z+xbWn/+Q0x5EcMcwEKR5XYOl/hMOYjorQ2nDt8zln1AE4SczymSG8BXsJvMf7CVpSHeAZSsJUELU5hEdqm9KLdTwqEfk6wKCrOgLiLZdDn1k7LDqkgpONfYfkEijV8pmKAnPABqLKBXFB4evNViku9audXRCkKMuWFfGaZ4+deehFvC5KgS4RcioFST1ZzHTvJDmVQP3m9MnFd9pt3fQTkO/jpW8ZuegzJplO1xbdqxNqBuPcD/MS/ZbWM2JEG4K3OLGGZLuw5S+cSY3exNrVjHs3HMCS3nk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(56012099006)(8126099003)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(260925022911599003)(260925021911599003)(260925021311599003)(261026121527099003)(261022113327099003)(261026140227099003)(261009223027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WWYwZXR0N0MrNVZIYWNtSlB0TkxMOUF1NGIyNjQyeHp2L3RKYnl5bkRMcnlS?=
 =?utf-8?B?aUdWV0IrOEVjY2lnaUUvdkpaZzZXbHdZRzF6M2RyN2ZKenJUMXUrdEtDWFA2?=
 =?utf-8?B?VTBKMDRoUGFicER5SXdzdlVudTByVFh3T2VkWlhrNVA1Rm5mRlJrR01kR0FB?=
 =?utf-8?B?WkZ3QlBoOHFJSlpZcWdrQUkybDFYMGExRGdyQWZwNmFkOEJlWXc5cVdGUnJO?=
 =?utf-8?B?T0FPOHZVZGU5K21pclU4eUhDelJSSTdNaWhZeTNZQ2JLRDJCWlBtamZQdXJa?=
 =?utf-8?B?YWdPaHZ2MGZ2WXdSUkpXMHFOY0lrZmZLdTVuL2N5ZkUyYWZFMkNaN3p1Uno0?=
 =?utf-8?B?dHljc2ZHcERxaFNMSDJPWVNuT1BYWi9XVnlnZ0lqVFFOSElMUS9WZHFEaFE5?=
 =?utf-8?B?ODZmcmlWdXVmV25RRDhEbkcxUmNIV2dTMXVBdml5UGZjTEF1elJIVFl5amh3?=
 =?utf-8?B?S0ZLOExuVzZJcUJpYWd2dzFxUVJLbW03VnhBQjR0NjRwTTNDZTQ2QUdZd3hD?=
 =?utf-8?B?RWkxS0ZmOUlvMjNXK0tPZzZRRDVqclVzeFFsdTJpR1RGWWtXdjg4VEhwWnQ2?=
 =?utf-8?B?WjEvdFJjV2hzb09LeTFnaVpNSkZvYTVXbzVmdzFVRnUvNUlsK3gvQVFSQzlF?=
 =?utf-8?B?R3FjeUpVMkpRRnFIdTlBNmorVk41UVNtdDZHMTgxMEJqNGVqaXNrNTlNd1Nw?=
 =?utf-8?B?STJJajlaeGhoWHFVMDErSzFXUnNtVjFmQWd4MkhmOVJDVHR6MHhqMFNQRjgy?=
 =?utf-8?B?VzhqeWFRNGRDdDgyNTV6bXRpOGdLME5KeCsybUJlRFdvTHAxRlZ5cFl1ekF5?=
 =?utf-8?B?N0lLNkp5NkkwZlRaNmdEOGg2YU1rY1poNitkRnp4ZDlLek4ycUFRc0ZWMWxD?=
 =?utf-8?B?dUdmNksrLzFCRVpKVHFYTFpNeFlGbzFzRmRsQ0k5T0NBeE94b2gzMko1MWdl?=
 =?utf-8?B?UnNOaUNrOFEybmdveVhmbkxXNU9Nd3JsWk9KSU9zK3dsTE5hTisrOUJKTnFE?=
 =?utf-8?B?Qlp6WjMrN29CT1hqWThmVEZiaDdPU3lnRU9Cc2YrSS9nV0ZNRjZQSkg4cGpV?=
 =?utf-8?B?dkdmNXJqdVpxRDJ3bUFCSk8wcDVuWFBSWExpNVV4WmxOZWNJSFg4S1plVno0?=
 =?utf-8?B?RzZoclU4d1pwUTByT3lNRzZyQW5ySWRrakFKUHgzaitUMHhHMnlJRk1IT0cx?=
 =?utf-8?B?Ulo4V295T0syWWRiN21TTjhSMzNsVFNCWHRWQ0pNMTRsQkg0UkpsVk1SczhC?=
 =?utf-8?B?blhjUWxpbEJDWkl3Nm8xZ3gzOXk1K25BMVgxb1ZyYkNSUVVCL0VodmlIQm1r?=
 =?utf-8?B?NDRtREw4VmtrYWtNSm9VVWVtWG4raGNwYm55aVo3NGgxdUE3SFJRUjYxQlZy?=
 =?utf-8?B?VitEeUk4bXZOMkFHdmhCMzk2dTIwakdXckxPdzJKbng0dy95ZFhjcENwSWRy?=
 =?utf-8?B?OXoyaHB5TURZMVJDakkzeG8veUNYRXQzbHloOHFLMVJLWUE4RTJDdEIyM2hm?=
 =?utf-8?B?T1dySTJkNFRMYnNGWU9BOWRxK2Z6UHFtQ0c0NTJzbnBtb3VLSzVENnNFZkRt?=
 =?utf-8?B?Z0k1M01MVjNmVVhkNi9BUklwZmpDamhNeUx6aWdnWWhtenZkdHJmNlJLNlJp?=
 =?utf-8?B?VytOKzBaQnFxbGtMYWxZUE5CMC9xQ1JJK2tjNFZraFY3allNRDd3eklqaW51?=
 =?utf-8?B?SXpXVjNTQS9MQnFwaG9Zd25ZNjhVWnprS1Y5Q1B4ZkxkS1l5eEg3Mm0zeStN?=
 =?utf-8?B?ODNJOXBwcUNZUmV3VnJXTDE4TjdkVXlITng0NjBib29sdTE1bjdwcTRYRExv?=
 =?utf-8?B?OFhqRGlaa2Q0N1VaT0RRMk1WNUhBMWJCdmlDL1hacjl4bE5zdm1uZVFVUTRv?=
 =?utf-8?B?Q2FSSjhGSWJlemVxUWV5ay9qUlpwU2VvUTZoQW0xa1BXVGJrckVyVVZ1bEQw?=
 =?utf-8?B?V0JjRHdKZmZLMTRHcFVaZ2pJNUp0N1Vjd1BZNU5Ld0R0eTdIRTVsRGNwRUhS?=
 =?utf-8?B?cGlrcm92VFRwUEZ5Y1lNVHlEajB0WFJBWlFWSGlpNEFyei9lQ0VrMWtpTG0r?=
 =?utf-8?B?MHU4bFlsNGxYM245ZXFkbnl4UXFCU04zYWdxdEJCcWRVYkptTGNrQjM1RzNZ?=
 =?utf-8?B?NDVQd294QndseDg1SVZXK3oxTmpvTk5HZyt0WU9IQ2dkTGhvbzYxTHJ4U3Y1?=
 =?utf-8?B?NXVMVlhVUXB2eGNBYVY2M3ptalE0Vm81Um1Ib2dZSlFFRE5pQmRsN0xSTnl1?=
 =?utf-8?B?KzZ3U0QxUkI0QThYWnBBTmJOWHJKZUkrcktwK2h6Y0Y1VzJZb0ZYbWc2dDY3?=
 =?utf-8?Q?cBynr2mlj/UdMi5Q7Q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f4ca2b9d-7da6-4446-a698-08df5d39afde
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 19:04:05.6624
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 60QZk//Kf0/dNaF6N7BQN1jJjk4amexO5XDyBj8TOvj2y6Vfz/lD5FM8DbRyobRE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8699



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The RESCTRL_GLOBAL_ENABLE_PER_CPU kernel mode runs all kernel work on the
> CPUs where it is enabled with the CLOSID and/or RMID of a single resource
> group. User space needs to know which kernel modes the system supports and
> which one is active.
> 
> Add info/kernel_mode to expose the supported and active kernel modes
> through the resctrl filesystem. List supported modes one per line, with the
> active mode enclosed in square brackets.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Rewrite the changelog (drop 'association' and 'transitioning', use imperative).
>      Simplify the kernel_mode show handler now that rdtgrp is never NULL.
>      Documentation: refer to resource groups, use 'allocations', reword the example
> 
> v7: Updated the changelog.
>      kernel_mode prints the monitoring group only when mon == assign.
> 
> v6: Rewrote the changelog to make it as feature and not as a bug fix.
>      Update the code to use the new name "global_enable_per_cpu".
>      Display ctrl or mon only when allocation or monitoring is supportd.
> 
> v5: Use resctrl_kcfg.caps and resctrl_kcfg.active after the struct split
>      from patch 0006. Rename resctrl_kmode_bind_str() to
>      resctrl_kmode_state_str() and ctrl_bind/mon_bind to ctrl_state/mon_state.
>      Used info_kn_lock()/info_kn_unlock().
>      Add documentation update in resctrl.rst.
> 
> v4: Fixed the display of inherit_ctrl_and_mon policy. It is not
>      associated with any group.
>      Added "uninitialized" for the non-active group.
>      Rewrote the changelog.
> 
> v3: New patch to handle the changed interface file info/kernel_mode.
>      Changed the group name to "none" if kmode binding is not done.
>      Reinette suggested "uninitialized". "none" seemed more relevent.
> ---
>   Documentation/filesystems/resctrl.rst | 54 ++++++++++++++++
>   fs/resctrl/rdtgroup.c                 | 89 +++++++++++++++++++++++++++
>   2 files changed, 143 insertions(+)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index f3613c197b6f..4f2529e89a01 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -549,6 +549,60 @@ The top level of the "info" directory contains the following file(s):
>   		# cat info/last_cmd_status
>   		mask f7 has non-consecutive 1-bits
>   
> +"kernel_mode":
> +	Lists the kernel modes supported by the system, one per line, with
> +	the active mode enclosed in square brackets.
> +
> +	A task is associated with a resource group, which determines the
> +	resource allocation and monitoring applied to that task. Kernel
> +	modes determine which resource group's allocation and monitoring
> +	apply to kernel work.
> +
> +	Possible kernel modes are:
> +
> +	"inherit_user":
> +		Default mode at boot. Kernel work uses the allocation
> +		and monitoring of the user task on whose behalf it runs.
> +
> +	"global_enable_per_cpu":
> +		Kernel work uses the allocation and/or monitoring of a backing
> +		CTRL_MON or MON group. The mode can be enabled or disabled
> +		per-CPU. The mode and its parameters are shown as::
> +
> +		  global_enable_per_cpu:ctrl=<assign|inherit>;mon=<assign|inherit>;group=<CTRL_MON>/<MON>/
> +
> +		"ctrl":
> +			"assign" if kernel work uses the resource group's
> +			allocations, or "inherit" if it uses the user task's
> +			allocations. Present only on systems that support allocation.
> +
> +		"mon":
> +			"assign" if kernel work uses the resource group's monitoring,
> +			or "inherit" if it uses the user task's monitoring. Present
> +			only on systems that support monitoring.
> +
> +		"group":
> +			Path of the backing resource group, relative to the resctrl
> +			mount point.
> +
> +			A MON group is shown as "<CTRL_MON>/<MON>/".
> +
> +			A CTRL_MON group is shown as "<CTRL_MON>//" when "mon=assign".
> +
> +			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
> +			is shown as "<CTRL_MON>/".


Sashiko reported:

https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=10

commit 87ff500444b1d6fceb25af74bc95f10c61efe576
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Add interface to display kernel mode status

This commit adds the read-only info/kernel_mode file to the resctrl
filesystem and documents its output format for displaying supported and
active kernel modes.

> diff --git a/Documentation/filesystems/resctrl.rst 
b/Documentation/filesystems/resctrl.rst
> index f3613c197b6fc..4f2529e89a011 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -549,6 +549,60 @@ The top level of the "info" directory contains 
the following file(s):

[ ... ]

> +		"group":
> +			Path of the backing resource group, relative to the resctrl
> +			mount point.
> +
> +			A MON group is shown as "<CTRL_MON>/<MON>/".
> +
> +			A CTRL_MON group is shown as "<CTRL_MON>//" when "mon=assign".
> +
> +			When "mon=inherit", or monitoring is unsupported, a CTRL_MON group
> +			is shown as "<CTRL_MON>/".

Is "Path of the backing resource group, relative to the resctrl mount 
point" accurate for the group= format?

In resctrl, MON groups live under mon_groups/ 
(<CTRL_MON>/mon_groups/<MON>), whereas resctrl_kmode_group_path() and 
resctrl_kernel_mode_show() omit mon_groups/ and emit <CTRL_MON>/<MON>/. 
For the default root group, rdt_kn_name() is empty, producing leading 
slashes (//, /, or /<MON>/).

Userspace tools treating group= as a mount-relative path would fail to
resolve MON groups or treat leading slashes as absolute paths. 
Describing group= as a slash-delimited <CTRL_MON>/<MON>/ identifier 
where an empty <CTRL_MON> represents the default group would match the 
actual output.
=====================================================================

Should we just say "Path of the backing resource group." ?

thanks
Babu



