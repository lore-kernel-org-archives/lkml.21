Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797369251;
	b=gVYs2172r75O9lLrpu7srDObCxPd52IrH2AF9d88rUjljN45ebQJEfUQay4P3iGS1Kl2
	 TOHL3njXHJOLumpPMpahl0XuVpO5/Xeny9KYWM0hYDiqvIeW+LiL6RgU3qhV3vLMOlbhc
	 EKGdEwh2V6O3bOaVBB2vQCrZ0rvI1l5BZptkN6uOuBDBRy95xFO2orP635JafOTZ5tTUd
	 zHihcECuN2leWr28AbPGUu0ZGrdNaYraFDXZ8/+Zeatj3xN1VQD1xQcWH8M0FWsNfNCYD
	 3p48CnLd1b7xhQa+ZUkPdcsF0oPAL45b//lkTlj4Bwb7S2ghVrrVESmE8Zf/k6iAC2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797369251;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
	b=OmtGTSkIj/0KXvbazHfVkA/TwfMeWIW14RVKRHwDoxcWe1Bh5BglSN82loFNRhvHXcB8
	 pWyUPVBs6FQG46zZEZo82+BR3bBVoH2aH2jVu/02rxEp5EMZoSGGUCIJVto+Y8tcINXbz
	 hWuZ9ZbIej9rqu3D5/Xvsb1eX2esqgundBDtImVf5DqZIHXthEsBcqx68ZT58pheT36cL
	 ZcTW9gyfOO+5eShb34HXq7z0yWMN6OBmjS7HVrNAq7Hh8y5d1rMV709SCvOfTgPU6+laG
	 hOkZE/BCCkXBTzicAyisLt6PS/jT3+W8e2njuQkv13JQ/Ydt0Mmb+SLqYG9oFZkH6oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U5eiI7Eq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.20
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012020.outbound.protection.outlook.com [52.101.48.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BBA606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:14:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BBA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=U5eiI7Eq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nmX+nGMFGYPB5omPDoOgVS4+PmyJ8747J+HguNDpTkaZGcPpWv34/OJ3rZeOyczFwyGFgxlBk13HFJRJZhqq+NCHNVdbHCtMQ+OR6VXi4oC+E2ow3EjfRedtNbLPY8+06u213Wn55a7BF6VGTU3ePsj+Amp4YRp41BKBuz48Gt0h5iR0opDw6WqCH6pA64gaTKiLZEqvPaO1T+pTb8PF3Spe6N0wugflnlv2hYEXXkApPZkEAVTEPP/Ebll9/FZEv5QU+v47ImewkJlu9+dLxGyGPTtPUGSu2vl5SXtsAikjjf6AtXIZ8IMLdStMAQE/FPEkGTcIC401RljCSS/51A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
 b=Mbt2zHXAoLBJY8i73ImI51xQiNE5+y7EZ0sIzQwAnBDN0ZEJSFx0EjbajJpTbcK6usZDXw3j2/WJEi6hAHPGDiKW8p2A7UM0kufqW8apdz+Z+qT2iuYhfNbLw5SQ6gn9aiak81nddqDZfJtgCRm3L+SqzLZBW5/kL4qBzdmdZR9VkB4nDTi9nlz1Y+QmjRxURhtkVbcQfuJE9WVzvqMqlcwrserHP7rDE1YQENMaLg4cFVgqV0mc+Juy3xyWrJcGhci+lhMeE6Jk3mQkVgor3p6dn37TF52CptO9wr5NVgLhZFw7cZ8P5q02IWxZBFERvREZlQN6IGxVED2Lf5ljcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=js4gw7vcEOotPVkoUYzT6PE/fIoQrcbIyFnpZDmDYzs=;
 b=U5eiI7EqllmsPjo09LS1qqrq4Y8wRhG0OtnJh8oq13JbHxHUvSb8rKqbhe2YZpPayt779I15HwpQXU8C6R1335aIAFMFLTBa6qZWb7riuxsTFeFxafXRQ+JpgXKnLmhaCJ+LiS43OKTD43nkISsYndu5maf7FugZFE84sVfSq5fMvKNnZHbNEZJ3ee+O7N9Olfo3LqVF7vyXI0m4Wir5T54BOBExEFl6iu6A4QykuW4H33AMOle1OK+oLf/sJyDkhQu4IsVspAiWlxS+k0TeqZhTvMfex6cqnaB98u0NQblo2vwP2jgBNUfo27QGQdgqECLXy1Poj5dkS2lTsmbKBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by MN0PR12MB6078.namprd12.prod.outlook.com (2603:10b6:208:3ca::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 21:13:57 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%4]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 21:13:57 +0000
From: Zi Yan <ziy@nvidia.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Date: Tue, 15 Dec 2026 16:13:55 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <081E2BD1-81A2-4A66-86D9-6B6A4BAD683D@nvidia.com>
In-Reply-To: <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
 <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0P221CA0003.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:208:52a::6) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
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
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|MN0PR12MB6078:EE_
X-MS-Office365-Filtering-Correlation-Id: 72eed92d-40c3-4922-7110-08df5af054e3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261009223027099003|261022075727099003|261022113327099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Wt3bcXgtdWrgirxitGfPbgcJTQYwmEgJpzNDCg0JwhH4uVVvu7cY12IGX8XOefWRkj/ZA3Or5AdhV692aHXvabd+q9CP6yQFj4xF25zSYhYTgMvqDkV1jydQ0lUQ3+nY6xPkMtkKoVsYW+Xnfp8fd+j+Wp7eviIlZNtYmoEyK6/X0I8HSMsbP3ZNlddLmMBDBRSq57kwsrO5e57IGAm+2FI7qTGcjsvEEOIUHpSuW4oLUiYvU0xDlQz3i+sWuKwe+4gCT+fcYKjizPkFnGmOtkrpdNFMziFB1FOiWsbE5GutNZd+vq+Oa+y+4QcNiknfloAzDAkXRZe8wQstj3EtJwSZ5ZaZ9cXfMnvHe5g9W8tTA0zTVDgzRuPozhs2i1AvF+ux7yplN+2Ih78s/h4K1cghXuQhPYJ40SeOA3bvZmA3DlF+qF4EXE8FghlWZd5BPSBDTSJptFaDuU6ERy8R1+JUBXQ+kjB+WLdlhty+6ULfzxJ7RbfzcDX5R2NMu4hpJjpCY7bCAb7mhkIKRXpTD1my5eLff1/n1Z3CwANMbYAeBlHc86u8cijUNfpu9IdwbWOreDN64ljakpRdPwd4UQnqv/YIdjFVLG0qIk7cdawExeDAGKHSAwQWLJFfZ4KKv+OhYW8Q3VP1ZTqkyAGf1DLwk4sDRRj7Z7fyVQbcyIA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261009223027099003)(261022075727099003)(261022113327099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TlUrbFpDQzNyTEw1bXVNWWhFNEJ2ZGtkblU1NkNxbUprbW9tbGg4TEJtVEVj?=
 =?utf-8?B?UkdNaGY5NzYzeld0bEhVY0VOUVlyKy82M3RNUElUNHBQK2NPemZGZnozSHpo?=
 =?utf-8?B?L05QcG5tdk1mc0Q2QkhVR3c0Tk5JS3FLalI0UXV6bHhlTGROMXppQ0ZpRjd4?=
 =?utf-8?B?aGFNM3pEWXcySzRaSzRaVjhKaDZvM3ZOeWFEQ0ZQRjFtUDlodTdEdGV4WEp4?=
 =?utf-8?B?eHlhR3RsbTJvL3FWRGxNVmM3aVo1N3ZKTmt6MUZBaGZsZW92RFgxaTlBQXli?=
 =?utf-8?B?V0l4d3RuYktTZklWNTJScjRmZGJOMTlaNFE3ZHB4TWpwTHBDSFd2R0tYaVNr?=
 =?utf-8?B?Z2FkNkgwbmJ6cms1L3I5S1dRam5ySEZYdW1OVnQrS0x4blNoSkoybUtVdWYw?=
 =?utf-8?B?WU40cGp6QzZOV21VdHNRYjJta3pMYXM4K25JRVNPRmFkS3g5Q0lyVHljZFFs?=
 =?utf-8?B?bTluU2NrclJRQWhjUkdRYzRZRzBFUlpkZml1cWpjN1Z0SlM4a0Yzdzd2YnBJ?=
 =?utf-8?B?OERxcWtyM1g3alUvRVhZV1d2cUc3ZWYxNFNMYlBXVlcxSmJ5OXExcUxySjAr?=
 =?utf-8?B?WXRFU3diOW1kOTJlU1NZcHNNNTV1L2dnNTd6MjFOUjhPV1NHeStLbUdlNzd2?=
 =?utf-8?B?aEVzMnZWTGdiL3pjMGxjNTNPbzdLZGp0S1JFc3JUTWIzM3JpUDROTUszZXFU?=
 =?utf-8?B?OVdQMWoxWFRXemorNWROOERldGZQcFNYbzgwbHhIRlBhVTVOOEUrck5xMEtT?=
 =?utf-8?B?ZWpXd0xCNFpSaHhtVGFTVU9DU1FGMGZpS2ljdHdIR1RUandKWkpUOWNOTmtX?=
 =?utf-8?B?ZUdFNnhsdk5Ld1hCMHFQTVFIV0dtNWNld215VHhFWld0Y3Y2VWxNakhMS0gv?=
 =?utf-8?B?cHFqZTZ0UTRFUEVJN24zMzRoZXcwVUVTeXUrN3NvRFIySjBjV3luZTdaNVhy?=
 =?utf-8?B?UGN6V3VIQVBLUFhCN3o4NE9hOHkyNndjLzcxQmI5K1ZkTFJpVUxQMGRqZDlq?=
 =?utf-8?B?NzVtb3hZd2tOY09sWDgyVEtBZjJtWDRGbFhmUGdXaXc3K3RGWmZpQWl2VTNm?=
 =?utf-8?B?Q3VZa1BTUmljRHB0RWJFU3N3UDJTMlhQVUNjcUVFWGVSZEtaNUNaZ1E5NWhZ?=
 =?utf-8?B?RWVhK2IrenBqWTVlR0hpeDZnaXhyNU9vVm9KY3gvZWZ0d1h2eHE5TGJzaWpD?=
 =?utf-8?B?YmJFdkhWQ0FBMjU5bGlmU240UEpsS3FLaXcybUNkK2ZrdnNjQU1zRzJ5V09a?=
 =?utf-8?B?ODZMaGdLTkNNOFlFU1hMYndERFRxT3BBMG9sUXdZUHgwYWVGVTczaG9lSWVq?=
 =?utf-8?B?UHdyU1NwalNyTnYxU2xKTmNiOEpsc1Q5Y2UvZlZvQmlxenExUW9oUlA1M3Rr?=
 =?utf-8?B?M2pQUUlZRWdxYWNwRzFvNU1rUkpLbDJVTWVvbWszWVFwNmxVdVk5bjhtN3R4?=
 =?utf-8?B?aXRKcDFuVXNjUjIwOW94WW95WUw3UThkb1BRWWJWdGRFYTB4WXVsT2xMSHJm?=
 =?utf-8?B?Ky93TGl3T3l2cWNzWW1wOVBEcTB4Wm1zblZoODdHUkpZY1lFeXloMFhQVjAv?=
 =?utf-8?B?dXlwa1JZN3lzVVVHNWFYMFJ2bk9kVDViUlVZTnNTV2pVam1Ka0xYYWhteVRm?=
 =?utf-8?B?aEIwbFdWMHc2UmY1K3FGMzBDM3ZqV3BkblNHVFlKN0dBRzN2aCs4NDJrMWVp?=
 =?utf-8?B?WGdYWjIyR1lQbDdVVjdKRG9pQ1dHRTRxckFGWFdkQmp3QlI3NkppKzFGYld3?=
 =?utf-8?B?a3ZrRXlLQVd6dkxXUkJHMUl4VUUxM2RsQTBwaDhBRC85eFlMb1Vmd2RlQURz?=
 =?utf-8?B?bGJUOTRmVGZ2NmNudjNhY3dCVUZnTTB1emowaXhpemVRdGR5NElmUiswN0pV?=
 =?utf-8?B?UEkxbW10czVpTXZVcGFlaHVNN2Y2dDRCVmlBcU0rUzd3djlvSHpiUFA5aWZh?=
 =?utf-8?B?VlQ5WVh4US9OUEtjczNhdUhFSHV3NVA4S2VyQTFJcTdsZEl5Y3hCUmNWOC9x?=
 =?utf-8?B?R0Y4WVN6VFphTUFGbDV3OVhJak9ERTdsZ1FsYW80Rm1sZXRYN2xIekV5Q2lk?=
 =?utf-8?B?ODlRYVE3ZXo3bVA2c2tSNHdSYXRaUGZnZEx3Z0Noa2ZIT0Q1c0dkamgxV0tZ?=
 =?utf-8?B?K2lWL1UzOHdBRU0vcXVWcDYvSzQzOWRIMTN2a1ZjU0lzS1dOU1hualBFeEhZ?=
 =?utf-8?B?bHRER0FJUUJSUUduRitIajAyZ1U2WHg5SkUwK081aldQeTlSWTF0Q0c2UTFh?=
 =?utf-8?B?aG9OTzhzYzF3dFNvMzBvQUVLcmVQZnh3UjE5SFRHN1N1MW5HblpmTmxwS0Qy?=
 =?utf-8?Q?n5wY2p4lVbE2qySbed?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 72eed92d-40c3-4922-7110-08df5af054e3
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 21:13:57.5772
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kazMaxZe60TaW0TIrh9hA1L+of6qe8CQX65Fers1OTD9imQSn5CeV/MpwC8rPWJu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6078

On 15 Dec 2026, at 16:12, David Hildenbrand (Arm) wrote:

> On 12/15/26 22:06, Zi Yan wrote:
>> On 15 Dec 2026, at 15:34, David Hildenbrand (Arm) wrote:
>>
>>> On 12/15/26 21:16, Linus Torvalds wrote:
>>>>
>>>> Well, if the oops is reproducible, and there's a simple patch with a
>>>> fix, the answer seems obvious: apply the fix.
>>>
>>> Not that one, too shaky.
>>>
>>> We have two other alternatives in the meantime.
>>>
>>> I tend to prefer my simpler fix (don't split something that is getting freed
>>> already, doesn't make any sense to split in that case):
>>>
>>> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
>>>
>>> Seems to restore the 7.3 behavior,
>>
>>
>> Right. The only caveat is that migration code can still leave a weird
>> folio with refcount == 1 not on LRU without PG_active/PG_unevictable
>> for speculative getters.
>
> That's a different, older issue, no? And the impact is very limited.
>
> I'd much rather fix the oops as simple as possible in 7.4 and then do what you
> have below separately on top to handle the older issue.
>
> Or am I missing something?

You are right. Let’s use your simple fix. Thanks.


Best Regards,
Yan, Zi
