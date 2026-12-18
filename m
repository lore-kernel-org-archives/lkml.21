Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633063;
	b=MNP45kqhY/dbVPt+OeWn6ZMcwr6yCpyAxKqfyY2ho0nugFNYPLIlW2nGERHyUWwgVlFO
	 DS6kKG7lwNPtLnSKIrJwYIFyJZOKQ+RPfLSYyRqFaudM2Af87yAOnJFPKZIkSMg1HbvaG
	 LPq+UC9BaT3NG1rtxNmz6RbKQqyKNqeqgO71QVJRStHrjgHFee48XDrb0bLfwWG8egLdj
	 oUWIw/FX2LyRF3jUYAVN6MYGfxiVui83dk1RsJgnxrT7aCjn+24kcvWWDUo5/zmewwC1o
	 lxdV3ZcQqjc7Lr02CwXN9zz3byVlIoHSps0kTLsYrIu548W83fN8tPo0ouoMw6iHMlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633063;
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
	bh=E217XyyriQarIIYLVAf8DHx87XUXK6KrZbzBnUVVwlQ=;
	b=JlMNTPBGXhsKI6AvqC5rFLAC12bzmYoIwvv5N8OyoThS3EaeW+ErbZkl64jEO47aBG2l
	 0L3GtVHAmrLHfhjNth9G2D0ESexqb1aHf7InW7HuljA+3EIRTECAVsexxS22vk/B36P6E
	 7eL5r2gDjmCyAQxIr8YGunMQxiEmD7f35nySAkDsvhI0wxFyIPMfMm9WrKpAJiY1Rw3y1
	 iv8IO1rv+FfLCe7oRSwbTeMI5uwJlPvG9bIy/NE6dTbhVNJNcIO1Ce2IkUhM5fUQdbjOZ
	 dG21TuWrIOsus5AIT1QT/NwzJsaXY6qH0AKgJL6GCx3t70QdswkhnYSSRmwi5d/f8sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cdHYDAX9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.28
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012028.outbound.protection.outlook.com [40.107.209.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6498F606A32D;
	Fri, 18 Dec 2026 22:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6498F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cdHYDAX9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z4Efp9jkmvavMBhEk0QXQmHKHSHxOoYZy4T6qApWuOh6M1KW0ZOXruJGyGCrUnbYJva6OF3piPx3Rm6xuqWayF1EwB2yWjqH+745K966s+1RSRwVnY9B/pl72TQ6MC5fv4UqVUxLBdBkNX+9KdZ6V13sand3anHJAOCK3Bf1fonxEYerJzKtF+PpR33zmqSExVHeLF61KNObwuQ5iCVTcVFJIW/qE1vmZ/WfMzrO/e9y44nwLuZUdbj/JzwGLgMVYO6WzuA019OXenaR8YSGm75xfHiGOuuzOX7v3QQ4xEOxh9GI3rF7wgfYklejk2VrXXzvzxPOszxCp2PCnLNH4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E217XyyriQarIIYLVAf8DHx87XUXK6KrZbzBnUVVwlQ=;
 b=CVIoKBhJOFlIaC9IjS3ePQWfkqKpiGepOIx3klLX0otEGAzJK/n5/NHbIq+lI15b+imrUAwcgsSKLNsTFWYnysM800WkmnTd38p7jOZVDShIvHpbr7I6xJGzmpBtXTD8VG9oyGtFtyxNU2MuEcFi0cd3QMW0s4SBk59Y36dUGBCvdTlEiCTcIu4SwGNJf9Qfp1mUUiXwXShFmBKzs9gbGoLLHX0/ojuqACaXPEfbg9YmnqHx9x/7Q0ja27Tbuf7453kwYmhEQI+DdwQ43ScJz35k0kUewekMz75GjnohJ867+Y0gtw1ZapeGTukZtoLbDqBilVF9vsx2a7ZEMIVZ2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E217XyyriQarIIYLVAf8DHx87XUXK6KrZbzBnUVVwlQ=;
 b=cdHYDAX9Ttscb2lHPOKvjEAuGaKMV4Kcd0w9ga3kFfgVLQjdR26sZsuua7nGrYnVWKxXbbMWu7zxhXGonQTcLlYqZIYZqzdj1ePLiolfMy4tzsa2AzQehnrmDIgHsIJQZx7+ifuvln6P7Jekhq2sLJuw25M3aaRGbQe4m295lvM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by IA0PPF89A593F05.namprd12.prod.outlook.com (2603:10b6:20f:fc04::bd8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 22:30:54 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 22:30:54 +0000
Message-ID: <7b909f80-a35f-4fdf-af9d-f59e4475fc86@amd.com>
Date: Fri, 18 Dec 2026 16:30:45 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 19/20] fs/resctrl: Allow userspace to write
 kmode_cpus/kmode_cpus_list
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
 <64a70852cbbf43541109410c71103e0128acb070.1797449633.git.babu.moger@amd.com>
Content-Language: en-US
From: "Moger, Babu" <bmoger@amd.com>
In-Reply-To: <64a70852cbbf43541109410c71103e0128acb070.1797449633.git.babu.moger@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DS1PR04CA0013.namprd04.prod.outlook.com
 (2603:10b6:8:44f::18) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|IA0PPF89A593F05:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a9e2e9d-6d15-45d6-e9cc-08df5d569110
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|7416014|366016|18002099003|22082099003|261102123227099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026140227099003|261009223027099003|6133799003|11063799006|5023799004|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	6KAoxbehgvv7IbDFHgyXNM94XA+15CMqKvqACXoCVs6U1EmEh0qnfTXyM/bhMNXrwAsPpdnt1atlz6GZL6DlWPRswRAU/fQsgaGGWYtYpBBeQBDsgC3cZ2FBmZ7b27g+33ksfobEfydX5KVTFhBcKq8aE/Tivk/23WOY2pb4Pg+ewHmwKk42ImLz69tHZUVH75ke3KK+TaV+sZjIUVR5RbfAp0DKDadnB5KZFEIcAF8WlQlcg2k50Vdz15kpL70C7JhESvHh8IR9P82Z2NF1rxAmCIAkUqy4lJOTybyEDHLBL0A8VQw7gMLtDivvTkK8OAFeJh1J+nLekvp5OEwkcxGlL80iwhB05tPnRuHM6oxCtFWQ0JMD2hQuAh2lEpIxwxW8rD+E0tJNB33J5sDOANEu6lN70ekqb5KG9/N5f/yLGuJaBEfooSbGM8dEwkSPqQLOQdezIP2w5ncGytYPHGJSrTQnetSYfgYTwNG9jlNEhnCRYLq7UENi/S4KzwxD/dKB1LB8+NOcaQ7NdHJwX+L8HUvMQUGcj3LzzKOuN1nbL0LonAa3+QLKG3xf97/mW7moWNhERsmCLLK+u4k1Tufm3FYh1rEu9wp3xeQNG3Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(7416014)(366016)(18002099003)(22082099003)(261102123227099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009223027099003)(6133799003)(11063799006)(5023799004)(4143699003)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVpxZC9UR2Z4OGRjWENEMVNFZ1k0dCtURTYzanZpbDVmSjRyUmpzOHVFd1Vp?=
 =?utf-8?B?WXRvOHh5UjJVSEVobzJjU0dzUThIRms5MEtyT0hjZ3hFbHQ4RVBpVWFTeWIw?=
 =?utf-8?B?Ulp1UDJTK084d2dXTi9ad0ovSHBuM29nbkhrOUhaSGlXVStkM0JKRmthNHpa?=
 =?utf-8?B?L1VVaDJTUXlJUHdxMENJVkpRakpycHJEaUVjQVNmeWpQbUszdzJLQzgvQ0p0?=
 =?utf-8?B?UUtOOXYwcmFyYWlIWXV4WGlPdVVOYlZaZ1pBRUtzanJVWCtEOXovenJTazNE?=
 =?utf-8?B?ZEVmZCtMQjhqSy9WWForYTMvK1F1NTJIbU1pOUVVZ1hUbjlrT2FIbHJiTXF6?=
 =?utf-8?B?dHgveFBXTE9DV3J6Z0c4WDB3cVRTeEhON3JtMzA2aTdoR2RocEdreUJPVUVw?=
 =?utf-8?B?eTAybTBNVGRyalJVbDRqbG9FL3ZBMmNqczdiWERGbHV6QWVEeVMzYXdGaUlE?=
 =?utf-8?B?MzdxZU9TQXRuVEdJeUk4NXhBVG9aMzFRUkp3eFZFempKc1VwVDl3ZDJUZjNW?=
 =?utf-8?B?QVp6WVE4UVBSbTlObUEwc05yRXMraWVjSEUxUGVVSkFxWHVKTGM0R3BJMVQ5?=
 =?utf-8?B?bHlNd2lQN0VwcXNZSGVhN3RxWkRKb1Jwdjc5MHE1ZzRYRm0xMVV2MXJOb0FB?=
 =?utf-8?B?QzM3djZuNWZZS2s5VTVBV0pYMlFyeEhBRnBMMDdXbko0YWJIRVFtVjdGZ2RQ?=
 =?utf-8?B?UitVUHFVWFQ2SkI1MDlnVEtYUzViT3R2ZGJvQXdJV3ErRlh0L1ZmRVBLSWNC?=
 =?utf-8?B?Zm1WUy9haXpkZnM1NzVub3J0UytKL1pIT1gxc0orbUFVZWhBc2lINElIdzUy?=
 =?utf-8?B?S3dBL09GcjkySnVlc0crMFJGNEs5SDB0YW45VUJabFRSblEyaUZ0c1MyaTgy?=
 =?utf-8?B?Uys0TmMreTBFVzV6RjlIWG85L1dpUmlyMnpqMnBzVlU0SEFyQ1RseVdUSHhW?=
 =?utf-8?B?T2RqSU5jKytQUzB1YUg0WmdxUTFjODN6YzdvT0pIT0tiRWhpanltZzRIV1lt?=
 =?utf-8?B?YUJFZ0Y1dkVaV09zMzdiaXlyRk13aU5EWU5XbjY3ZDhtOUtPT2pnaFZhZEdN?=
 =?utf-8?B?ck1ZUFF4Mng2YWd5N2ttWTdSQml0T1RHVnUvUTJCUEFUQVBOaUVrb2dMVVBj?=
 =?utf-8?B?dnYxYytOVXhXSkZ1OWtGNXZpZ1lKY2pSVkNsa0xjWFpOMDlxaWJRR21lR29G?=
 =?utf-8?B?Zmc0RURXTEFvWW1oWUs5eE5HZWc2QU5HcmMyL21QMld4eDJmdkZPUVB0UmZR?=
 =?utf-8?B?Mm5MYzFERnl5VmpZbmFiSGhVZ2R1RDY1dy93bTduWGJCMGtzeFNOdmNUeTQ2?=
 =?utf-8?B?U0tlTHRvSHM5WUltVmZrdnk0K0RlMm5RM28rZGx5VGtFMk9CWC9UZEVVNHk3?=
 =?utf-8?B?RlUyaTNXTnpsSG5ycHhYaUhmL1Z5Ty9MVGowZ0xPNDkraVdtV1lGMHk1V2x4?=
 =?utf-8?B?cVVSZmdJcThTdTMrdTJtemYrdE1tT1FydjB1cFF3NWk4Vlp6WjN5ZU9zcXdj?=
 =?utf-8?B?R3RIeGVLeWdvODJscUV1azRtMFZ1MkFSSDErNWdYZW5DRTg3eW1LU0pWNFk2?=
 =?utf-8?B?VDFEbVJNZmx0N1hmMENKWU13NEhiTFI1Z3lwelk3R1dkaWl4NXRuTFBqTXdl?=
 =?utf-8?B?RTI4aFMxcTVVSnh1YVJEblRmaU1adjNhVENFbGY4VDMxdWpFcm96b2lxWVNC?=
 =?utf-8?B?OVlhcUtvanBLNkJ5RWV6RUp2RUpxNTBlUEQ2RDVqM0ljU3FOZHdYQmYzSjVB?=
 =?utf-8?B?dVBjWmxhZEJsTURpa1g2Rmh3TnZKVmg5L3l4VzVIVm1wRllhRjRnU09ha3U1?=
 =?utf-8?B?NHVXdHoxVmZlNGNXem5KOThMMEZtWlJCNko2YndkMXBWVDlxUlZHZEQ4eHp2?=
 =?utf-8?B?cmFzazRzV256YmtDVkt2VFB2aEFGeHd0ZThvSllzaHc2Vi9jRG1ZRVNOdHFC?=
 =?utf-8?B?RWNNRzlMYUJCeFZPaGkxTGNYaDZYcFpqd1hMSUcwc1V0bmNRTlRyaFU1a3k4?=
 =?utf-8?B?UW9pZ0hHdnFYcU5qWWRBQ21VLzIwSnBId2VCKzhNQVNqWGRlQmhrWVpkL3h0?=
 =?utf-8?B?TExwYVdmY0dYcEFyV2NYd21XVzFVZnNONENLQzc1Q0xUQXNrMnZ5ZkgyTzZP?=
 =?utf-8?B?ZmVsUkhxNlkxTENsQ0VrZVhEZTV1RGVLMVUrMXBjLytYZkEvNkhQWWgySEVC?=
 =?utf-8?B?eEV0cXRxaFowZWpZV1RZVW5BUmFQa0I1c3l4c01IVk9vYkhPMGdzT3BUQlNU?=
 =?utf-8?B?Y3pOTHN6QlZGVXAvNHQxQklBbEdzN2N2OWgrSHQvZGs4Vk9oVC8rb1JTdm5F?=
 =?utf-8?Q?nnvYdBrsKR1O+FseDX?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a9e2e9d-6d15-45d6-e9cc-08df5d569110
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:30:54.0412
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yW2nRTiUidLaNt2VEXZpRIe0ZBw19NU/pSi3LfkILhoXzpi7G0J1SB/P8/UTKiLk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PPF89A593F05



On 12/16/2026 1:33 PM, Babu Moger wrote:
> The global_enable_per_cpu kernel mode runs kernel work with the CLOSID
> and/or RMID of its backing resource group. The mode is enabled on a per-CPU
> basis, and kmode_cpus and kmode_cpus_list show the CPUs on which the mode
> is enabled.
> 
> Add write support so user space can change the CPUs on which the
> global_enable_per_cpu kernel mode is enabled.
> 
> Document the interface in Documentation/filesystems/resctrl.rst.
> 
> Signed-off-by: Babu Moger <babu.moger@amd.com>
> ---
> v8: Use "global_enable_per_cpu" instead of "global per-CPU" in the
>      documentation and the last_cmd_status message.
>      Use rdtgroup_backs_kmode_global() to check the backing group.
>      Fix the kernel-doc to not imply rdtgroup::cpu_mask.
>      Use "kernel mode" consistently.
>      Use resctrl_kmode.cpu_mask, which replaced rdtgroup::kmode_cpu_mask.
>      Reword the changelog.
> 
> v7: Changelog update.
>      Last_cmd_status message update to keep the messages consistant.
>      Minor changes to handle resctrl_kmode data structure changes.
> 
> v6: Use flattened resctrl_kmode and global_enable_per_cpu.
>      Fix the sashiko reported issue.
>      https://sashiko.dev/#/patchset/cover.1787772750.git.babu.moger%40amd.com?part=15
>      Update the changelog.
> 
> v5: Adapt to the resctrl_kcfg caps and active split. Use
>      resctrl_kcfg.active.ctrl_mode and mon_mode in kmode_cpus_write().
>      Use full ctrl=/mon= syntax in the kmode_cpus example.
> 
> v4: Empty masks are now allowed and updated masks are in rdtgroup->kmode_cpu_mask.
>      Updated the changelog.
> 
> v3: New patch to add "kmode_cpus" and "kmode_cpus_list" to support
>      kernel_modes.
> ---
>   Documentation/filesystems/resctrl.rst |  30 +++++++
>   fs/resctrl/rdtgroup.c                 | 108 +++++++++++++++++++++++++-
>   2 files changed, 136 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
> index e6231aded406..e2d60e387ae1 100644
> --- a/Documentation/filesystems/resctrl.rst
> +++ b/Documentation/filesystems/resctrl.rst
> @@ -725,6 +725,36 @@ All groups contain the following files:
>   "cpus_list":
>   	Just like "cpus", only using ranges of CPUs instead of bitmasks.
>   
> +"kmode_cpus":
> +	Accessible only within the resource group backing the active
> +	global_enable_per_cpu kernel mode (see "info/kernel_mode").
> +
> +	Bitmask of the logical CPUs on which the global_enable_per_cpu kernel
> +	mode is enabled. When kernel mode is activated through
> +	info/kernel_mode, every currently online CPU is included. CPUs that
> +	come online later are automatically added to the group.
> +
> +	Writing a mask replaces the CPU mask. The mode is enabled on CPUs
> +	added to the mask and disabled on CPUs removed from it. An empty mask
> +	disables the mode on all currently online CPUs. CPUs that come online
> +	later are still automatically added to the group. The mask must
> +	contain only online CPUs; masks naming offline CPUs are rejected.
> +	Errors are reported in "info/last_cmd_status".
> +	Example::
> +
> +	  # mkdir ctrl1
> +	  # echo "global_enable_per_cpu:ctrl=assign;mon=assign;group=ctrl1//" \
> +	        > info/kernel_mode
> +	  # echo 0-3 > ctrl1/kmode_cpus_list
> +	  # cat ctrl1/kmode_cpus
> +	  f
> +	  # cat ctrl1/kmode_cpus_list
> +	  0-3
> +
> +"kmode_cpus_list":
> +	Just like "kmode_cpus", only using ranges of CPUs instead of bitmasks.
> +	Writable with the same semantics and restrictions as "kmode_cpus".
> +
>   
>   When control is enabled all CTRL_MON groups will also contain:
>   
> diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
> index b1918bf6beec..d28b0bf6845a 100644
> --- a/fs/resctrl/rdtgroup.c
> +++ b/fs/resctrl/rdtgroup.c
> @@ -457,6 +457,108 @@ static void resctrl_configure_kmode_global(const struct cpumask *mask,
>   					    enable);
>   }
>   
> +/**
> + * kmode_cpus_write() - Set the CPUs on which the kernel mode is enabled
> + * @rdtgrp:	Resctrl group backing the active kernel mode.
> + * @newmask:	New CPUs on which the kernel mode is enabled.
> + * @tmpmask:	Caller-allocated scratch cpumask used to compute the
> + *		incremental enable/disable deltas.
> + *
> + * Enable the kernel mode on CPUs added to the mask and disable it on
> + * CPUs removed from the mask.
> + */
> +static void kmode_cpus_write(struct rdtgroup *rdtgrp,
> +			     cpumask_var_t newmask, cpumask_var_t tmpmask)
> +{
> +	/* CPUs dropped from the mask: old & ~newmask. */
> +	cpumask_andnot(tmpmask, &resctrl_kmode.cpu_mask, newmask);
> +	if (!cpumask_empty(tmpmask))
> +		resctrl_configure_kmode_global(tmpmask, rdtgrp, false);
> +
> +	/* CPUs newly added: newmask & ~old. */
> +	cpumask_andnot(tmpmask, newmask, &resctrl_kmode.cpu_mask);
> +	if (!cpumask_empty(tmpmask))
> +		resctrl_configure_kmode_global(tmpmask, rdtgrp, true);
> +
> +	cpumask_copy(&resctrl_kmode.cpu_mask, newmask);
> +}
> +
> +/**
> + * rdtgroup_kmode_cpus_write() - Write kmode_cpus or kmode_cpus_list
> + * @of: kernfs open file
> + * @buf: CPU bitmask or list from userspace
> + * @nbytes: length of @buf
> + * @off: unused
> + *
> + * Set the CPUs on which the kernel mode backed by this group is enabled.
> + *
> + * Return: @nbytes on success, negative errno on error.
> + */
> +static ssize_t rdtgroup_kmode_cpus_write(struct kernfs_open_file *of,
> +					 char *buf, size_t nbytes, loff_t off)
> +{
> +	cpumask_var_t tmpmask = CPUMASK_VAR_NULL, newmask = CPUMASK_VAR_NULL;
> +	struct rdtgroup *rdtgrp;
> +	int ret;
> +
> +	rdtgrp = rdtgroup_kn_lock_live(of->kn);
> +	if (!rdtgrp) {
> +		ret = -ENOENT;
> +		goto out_unlock;
> +	}
> +
> +	if (!buf) {
> +		rdt_last_cmd_printf("%s: Invalid input\n",
> +				    is_cpu_list(of) ? "kmode_cpus_list" :
> +						      "kmode_cpus");
> +		ret = -EINVAL;
> +		goto out_unlock;
> +	}
> +
> +	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL) ||
> +	    !zalloc_cpumask_var(&newmask, GFP_KERNEL)) {
> +		rdt_last_cmd_printf("%s: Kernel allocation failure\n",
> +				    is_cpu_list(of) ? "kmode_cpus_list" :
> +						      "kmode_cpus");
> +		ret = -ENOMEM;
> +		goto out_free;
> +	}
> +
> +	if (!rdtgroup_backs_kmode_global(rdtgrp)) {
> +		rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu kernel mode\n");
> +		ret = -EINVAL;
> +		goto out_free;
> +	}
> +
> +	if (is_cpu_list(of))
> +		ret = cpulist_parse(buf, newmask);
> +	else
> +		ret = cpumask_parse(buf, newmask);
> +
> +	if (ret) {
> +		rdt_last_cmd_puts("Bad CPU list/mask\n");
> +		goto out_free;
> +	}
> +
> +	/* The kernel mode is only enabled on online CPUs. */
> +	cpumask_andnot(tmpmask, newmask, cpu_online_mask);
> +	if (!cpumask_empty(tmpmask)) {
> +		rdt_last_cmd_puts("Can only assign online CPUs\n");
> +		ret = -EINVAL;
> +		goto out_free;
> +	}
> +
> +	kmode_cpus_write(rdtgrp, newmask, tmpmask);
> +
> +out_free:
> +	free_cpumask_var(tmpmask);
> +	free_cpumask_var(newmask);
> +out_unlock:
> +	rdtgroup_kn_unlock(of->kn);
> +
> +	return ret ?: nbytes;
> +}
> +
>   /*
>    * resctrl_reset_kmode_global() - Reset the kernel mode configuration of CPUs
>    * @mask:	CPUs to reset.
> @@ -2738,17 +2840,19 @@ static struct rftype res_common_files[] = {
>   	},
>   	{
>   		.name		= "kmode_cpus",
> -		.mode		= 0444,
> +		.mode		= 0644,
>   		.hidden		= true,
>   		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.write		= rdtgroup_kmode_cpus_write,
>   		.seq_show	= rdtgroup_kmode_cpus_show,
>   		.fflags		= RFTYPE_BASE,
>   	},
>   	{
>   		.name		= "kmode_cpus_list",
> -		.mode		= 0444,
> +		.mode		= 0644,
>   		.hidden		= true,
>   		.kf_ops		= &rdtgroup_kf_single_ops,
> +		.write		= rdtgroup_kmode_cpus_write,
>   		.seq_show	= rdtgroup_kmode_cpus_show,
>   		.flags		= RFTYPE_FLAGS_CPUS_LIST,
>   		.fflags		= RFTYPE_BASE,

Sashiko reported:
https://sashiko.dev/#/patchset/cover.1797449633.git.babu.moger%40amd.com?part=19

commit 3c2e16148e2e7572834b8ede7b5c1bef31814742
Author: Babu Moger <babu.moger@amd.com>

fs/resctrl: Allow userspace to write kmode_cpus/kmode_cpus_list

This commit adds write support for the kmode_cpus and kmode_cpus_list
files in resctrl so userspace can change which online CPUs have the
global_enable_per_cpu kernel mode enabled, and documents the interface.

 > diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
 > index b1918bf6beecc..d28b0bf6845a4 100644
 > --- a/fs/resctrl/rdtgroup.c
 > +++ b/fs/resctrl/rdtgroup.c
 > @@ -457,6 +457,108 @@ static void 
resctrl_configure_kmode_global(const struct cpumask *mask,

[ ... ]

 > +	if (!zalloc_cpumask_var(&tmpmask, GFP_KERNEL) ||
 > +	    !zalloc_cpumask_var(&newmask, GFP_KERNEL)) {
 > +		rdt_last_cmd_printf("%s: Kernel allocation failure\n",
 > +				    is_cpu_list(of) ? "kmode_cpus_list" :
 > +						      "kmode_cpus");
 > +		ret = -ENOMEM;
 > +		goto out_free;
 > +	}
 > +
 > +	if (!rdtgroup_backs_kmode_global(rdtgrp)) {
 > +		rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu 
kernel mode\n");
 > +		ret = -EINVAL;
 > +		goto out_free;
 > +	}

Should this return -ENOENT instead of -EINVAL when the group no longer
backs global_enable_per_cpu?

rdtgroup_kmode_cpus_show() returns -ENOENT for the same check and
last_cmd_status message, matching open() on a hidden file and writes to 
a deleted group.  Returning -EINVAL conflates a deactivated backing 
group with malformed CPU mask input.

Checking rdtgroup_backs_kmode_global() before allocating tmpmask and
newmask would also avoid unnecessary allocations on that path.

=====================================================================

Will move the following check before the cpumask allocations.
Also return -ENOENT.

rdtgroup_kmode_cpus_write() (
...

if (!rdtgroup_backs_kmode_global(rdtgrp)) {
	rdt_last_cmd_puts("Group is not backing the global_enable_per_cpu 
kernel mode\n");
		ret = -ENOENT;
		goto out_unlock;
  	}

}

==================================================================

[ ... ]

 > +	kmode_cpus_write(rdtgrp, newmask, tmpmask);

Can this path program hardware with a freed RMID and leave
resctrl_kmode.rdtgrp dangling if rdtgrp is in a pseudo-locked mode?

resctrl_kmode_global_validate() only checks rdtgrp->mode !=
RDT_MODE_SHAREABLE when !ctrl_inherit, so a CTRL_MON group in
RDT_MODE_PSEUDO_LOCKSETUP or RDT_MODE_PSEUDO_LOCKED can back
global_enable_per_cpu with ctrl=inherit;mon=assign.

rdtgroup_locksetup_enter() frees that group's RMID via free_rmid(), so
kmode_cpus_write() -> resctrl_configure_kmode_global() configures 
hardware with a freed rdtgrp->mon.rmid.

When the group is later removed, rdtgroup_rmdir() calls
rdtgroup_ctrl_remove() instead of rdtgroup_rmdir_ctrl(), bypassing
rdtgroup_kmode_global_deactivate().  This frees rdtgrp while
resctrl_kmode.rdtgrp still points to it, causing a use-after-free.

Rejecting RDT_MODE_PSEUDO_LOCKSETUP and RDT_MODE_PSEUDO_LOCKED in
resctrl_kmode_global_validate() regardless of ctrl_inherit would prevent
both issues.
======================================================================

Again, rejecting the RDT_MODE_PSEUDO_LOCKSETUP and
RDT_MODE_PSEUDO_LOCKED group unconditionally (before the ctrl_inherit
check), should resolve this issue (Patch 16 in 
resctrl_kmode_global_validate()).

Thanks
Babu
