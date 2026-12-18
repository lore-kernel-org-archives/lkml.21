Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797566671;
	b=XNg95hAmjKgCqwm2U4l+tfBG1Q9sA5+fIfw+6BHtmKOVKqwFZ+0kVp4pbfq+l5BISCIQ
	 Yre9BMMTY6EGHCfpVUHtbFo6njSv0/9RtZnWKNyctUHxwqsgPu8dxoV6EbmtdNvHpKlvX
	 MizqmU0hcVOhtTsc23yMXH0cwatkCqjJHWyWxRdCSLW8w3xC9Nm0PeyZMzfPt8cHgqI4D
	 oi9r55rm6zwt2busXuaVu3ovQoxm6btgh4m13ok6/RJ9yNhEeeVKGJIV8K4VqTk0UQLtz
	 BX1Y/dc/MvS0AN8bsWq3yRZv8X1z0JkLQcRtQGa0LCL2Nmksh9nX6GV65RinllugQAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566671;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CfTkwNCKt7RtoXyjIXyrdg3ZluvZa3ZezKkYXQ5Q2dg=;
	b=dMNV1dInYh3nNI18WyVqqPpyd2Vq6xfrrmN3ltHGuNrZWAo06b0Uv//xasvgTMzNCNKm
	 e4R0b7QyDqvOR0Fl9S54EXXHMgGmoqyiJtTNoH0BMDrim93NbC9tbqMAKicZ+iyLiYcyr
	 F3kADQun69UAgq90Ax0RndZA5i+ZS3blparucnxixD607+3S/GHAuxpo/R4aO2Q9kqOEb
	 4RIhN9w9Na3r0BBxBxNKcLAH+LG0/0zMFhKp8q2qosh0PCGgjNG8aFU018hsvEhKV/Yi6
	 AWnRcmLiHTR6WA61mi8GrMIP+3vxyfTKDWxMjF23KEg6WKLCKWjiNw80DiFbtydegGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u3Zq00Dz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.57
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011057.outbound.protection.outlook.com [52.101.52.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20948606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20948606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=u3Zq00Dz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bjVla5FNrOY3IP4c3D7yS0WzY8A+xKjbRbAoCijh8jkr4xuK/hsJHeXML+3XTvyldXVmi+pC9YeOqGb0YDQmU6LbRYsUEWGjIbmmb+Q8g+94arBoikDzdGocILcuq5bO4zDC3hgQdeM2dxlZKNZYf1Gkd8ELJIyXQEf4ipCs+dE/YqPtmgk6LyTnHqHCyA7TNkpTzF1oYbim+GTN57TEc+I6NOpdh6Y79dacbJG8MqEBGmU38qO8DddshdMAydcgCFDaLN3zARSS9Ld/JwN+UdldEuJT4Pu7fX6Zj+D7na6OFY5KCSSv86Z+YM3OkaBuJZphfsVE0GOlfotex8i4ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CfTkwNCKt7RtoXyjIXyrdg3ZluvZa3ZezKkYXQ5Q2dg=;
 b=hOzYaMCfPvk9qNBO4nRYEVJEVhUVc76Hs8CZgDIJcO/LhE3ODj7WUZ2zbcd4ms0OpLuIOdsUgUAWFoCu71f4xN/NVH6wuJ7OhoDBleYAlIviIOReh5YAZDQDGgLH0I+VFG61NQO09eaFBOmpFBBcdIoSxKONATLv3ZkYdwknOx8KiZ4TGG3LFLGCiG5udUBlVuWnNHQjj+0sOddRBeoLW/+D5PtJ9qtT8ki6buxzihGiRG6YHOC5Uajz77fjBNRB9FXGerNHKCSW36EIsYLXAS87IuHWVfQnMUZvXiXktWSCMKkm4GbY0b6PI+LBM0tN+abl7SL5jmIuwUXemVxZgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CfTkwNCKt7RtoXyjIXyrdg3ZluvZa3ZezKkYXQ5Q2dg=;
 b=u3Zq00Dz2TkuZZolE78brjk7de/5W4LM7fVnZVUMQksqtbED4Yn1uNqPkXGOjhHpKGgnEJRNM/K0faumg4zTF58WG1Cv6zKBmMr6FLvFiij9rUnLTt7rC8Ab1JEGMrPcLbTCu9Hp/oF1tf+6k1suva3f3+0Za+CP5CRODsPTnSo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by FT1PR12MB689230.namprd12.prod.outlook.com (2603:10b6:170:c::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 04:04:25 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 04:04:25 +0000
Message-ID: <b588ddb9-6ca0-4d64-b7c1-a47aa1a72d0a@amd.com>
Date: Fri, 18 Dec 2026 09:34:19 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/2] i3c: master: amd: Add IBI and hot-join support
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <ayPOMDc0P65UKvj0@ninjato>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <ayPOMDc0P65UKvj0@ninjato>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0068.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b3::16) To SJ0PR12MB6942.namprd12.prod.outlook.com
 (2603:10b6:a03:449::13)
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|FT1PR12MB689230:EE_
X-MS-Office365-Filtering-Correlation-Id: eacdbedd-bb9a-4b61-24fa-08df5cbc0111
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	RPkfPg0IyOUaE625THJzdb+kKUHebJsTIoShpIZOa2/Y1PckgN1Tck1WFk1mvSr0/aurPyeXrpdVGyuEyLNxCXx1CE0MV+WAIz46woEjbajfDZKPv7NZM7GgLQE7doc3oDtQcS2CpUwxlgk9p9jPyB1oQ8ZZ10gB+fvNClllb284PFeN8/8M6HAqwUF7SBkeiD2qu8MhIiM6cJb10iLh6ZnSLfUwTWsHr2yvtj9ZYya5VIjMgeHmr6/n1c4QBYa5kvIUCX/bZfgHdvPa4EL1Gbgq2s64ZbUE68DbuazrcVPtulwgUySmrRgpK8Fx1BNjkL/QxqJbXpcm1tfPWnMd/qIZDRjmnEqHQU3SpUGgq0mkaFB/lVIVSAEt479IutBYEdb/ZShZ2DBGGmeqdEPaGPX33As1sq8/yNUZX+UblbIF/6diJrKlOOBrN0f756NrYi7qUmdOATEwNX0JqhfaIJm9S5KB/++pdk1nybSXhLLDIsPWyyIW1m9rhdLMPFDmij7ubnv7pJs0C2Mo+64hHKsQPutVuusXHGl/5TGNh6gKrYBnaSEtvcVWWresThNx4Su3AUBzCmtd7MIQpOfr+fGSs8cdA80sUQceumgKyz5XWd1BazecnWhlBbxWcwfo5Osk91546k/0Xfd2k6AGrGjEtjjPgTpsK5JtQClBOX4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N0p5OW9ObVRJK2JVenNaTzI1TTUxZDFyL2ptcE4wNVErMWFvUzZwZ3hvMytj?=
 =?utf-8?B?MDFaL01uVWZYWTFCVHBhNTlUOFNGNjF0ZzBSamp5ajBBRTYrUHBSV3NMUm1a?=
 =?utf-8?B?OGozVUoxYjZWcit0NlFMNnNIdnFkZVRPQXF0ZDc3NnVXRlBUVFJNTUExekU0?=
 =?utf-8?B?U0RBcEtCRGRBZkVpbmI1cmRmQXNoT2JoYncrOXRVVEI4dFF2Zy9OWWRMOFFW?=
 =?utf-8?B?cUZ6TXJVMSsxeUNoVzB2TnRjNE1TVEhwME9wUU5ZSGs5S0pYQnowR0FONkdY?=
 =?utf-8?B?UWtVZEhaQy9qalYzZW1aNnNSWHdmMzMzamozSGk0OSsxKzZLZG9YMnVXVkg3?=
 =?utf-8?B?U3V5djJzOGFOMUJBVkQrWTJ1M05kVFp0L2dSY1JuQXUvZU52anlvTXdWdjVS?=
 =?utf-8?B?aVdnK2x4RWpvc2laRXBvY3RmbE1JcmlsL3ppbEE2eDZHU2tpUzRMelBldWZx?=
 =?utf-8?B?WkNyVkg5N3E2RVpoQVNXSFZOMHVDZ0ZDQXRkVytpL1JrUVU0ektscFhDRXNl?=
 =?utf-8?B?b3c3VTlaWStHWDFnaUQ5T1M2UUlLOG1wT1laNjhNbGthbHR2NzVRRENmalhH?=
 =?utf-8?B?dnBvUDlBbXVmdUxGZmVNd0NzdStaWUNUMkE0L2RxYm9FRzBIT01oSjVLN2M3?=
 =?utf-8?B?bERMRXZqdkpCNDB1cDRPbmdqV0UvRkE4NHhTUXRDczRSc0ZVYlJ4UVZ0L3Nk?=
 =?utf-8?B?NkhnYTM3cThLTzUrVkkxNTB2dFZEbkpQU3hsV1hzR3pnRkVmMUdGTVZkT0x6?=
 =?utf-8?B?WGVCTFJZeTlxTTMzdXl3YnF5bkluaVhQQi9kS2JiWG4xK3Uyb1daYjR3QVJ0?=
 =?utf-8?B?NkVBellMdkphMXlhNzRkaEtrUUJCMmxQWVFtdkxGNk5abGZiL1NpVWM5Wndm?=
 =?utf-8?B?M0xvUitlSy9QOG5SSWtFN3RBTXFiZlBaY29Fb2JMTlZseWF4UC81OE43VEZP?=
 =?utf-8?B?VnN0Q1l5UDRSYkhoR3FabmlyUmtRNXJ4dlBWWWVocld2Qkh3Q2xDYU9HUDdB?=
 =?utf-8?B?Wmt2a2JyTDUxZzV1MzBDanYzc1RyR2VtQkI5amNWVEszWkh0MDU4YmRUMm9x?=
 =?utf-8?B?Z0dVS29aL1oyV2N2Y2pRRy9ocEZ4aTkzWXZIM2VoWDN2NklubmxRVG1NVUkz?=
 =?utf-8?B?RUU0SDZPcDhmd1RHZlVrWDFraklTNHlpTTZmdVEwSFVsNlM4eCtvdUxwRE4w?=
 =?utf-8?B?S1kxOHBBa2tieURRbU1PcSt3b3JzbHVNaFZGMXJsMmVzbHVXdVRNekR1TUZD?=
 =?utf-8?B?RVhBOFNoOHF4a3YvZHUrUkgwWFNyUzFlaFl6dnA1WDFnbHVIUUtKa3huZHRW?=
 =?utf-8?B?MG02aTNjL1kxaXhER2RDSWRSWGJzTDUxS1dnUDZ2WWtic1RyZlJJZi94TnBl?=
 =?utf-8?B?SUtPenAxSTh0Mmo3VUdRU3lxL2Y0VUI5VVBaaXBtclY5UW1JNW5ONktPblYy?=
 =?utf-8?B?eS81bkkvWUhGT0p3YzJmZnMwaUZuZVJpQU9UaWtBOFp6aVZuNGVjSC9icVhG?=
 =?utf-8?B?eGlsT3hCRHhRUGhFTytuQ0dzK2w3QmJWc3duVkpPRHJHUEViSUlGV1VPLzZw?=
 =?utf-8?B?WTZ1YnByZldiRDQvSzhXbGlrMlFQQnJOV0wxaUxQK052OXJlUGhtZVB4OGVu?=
 =?utf-8?B?SHNUZUJqdnZSOFZoVlc4WktDMnhSZ1RhN29Nc3RIMVRISHVBTzBpOE9vOGxL?=
 =?utf-8?B?Mm9kMCtWTXBWc2s1WUkxWGJ3NVFpVWhVYVNYRkhxL3Z2VlRpcEtvQTIyc2NV?=
 =?utf-8?B?YUh5U0dJNU9wYWtQdFlrZzZiNDYyekNvR2poNTVBL0N1WUVOeG9LTHlYVFlD?=
 =?utf-8?B?SGRsU2szdC93N1pEQ0RPUFJDMEZLSG96V21SUlF3WDBLOUhkWWJMK0k5ZTRX?=
 =?utf-8?B?Ym9CM2FTb2E2bHB1TFZEYzRnK0ljZTkvNTd1UGV5OU93UUh2VjRLK2luRFpy?=
 =?utf-8?B?RlVKYWFUZzhNTUdRcFoxcm04WXJYejBUeHk1NFpQcTRIYU1IQllvZ0xwMkxZ?=
 =?utf-8?B?UUEvR0p1THJ2Vk9mVi9TejJmOEJ3Tkx6YmFVcXk3NzhnNU9NOGVLSUY3VXUr?=
 =?utf-8?B?alN4YlcyL3JGa2xxVDBWbnVTSXFVU3hCTXZxQnBnN0VzUUF6MGtpK1Q1Q004?=
 =?utf-8?B?c2tqZE5UTVI3bmMvZVBoZFVoeWxoaUViZTFLQkNsSm8vUWFTdnFBaFBSNUU4?=
 =?utf-8?B?eFdNVHdJcGtzdW4xeHQ2M0Rla29rSUdDVHRWNkxWeHNUdjhEMitHdXVPSkZY?=
 =?utf-8?B?bEtsaGZvT0FENTNMWFYvNWxLcW4yL1c2K0hyWjU3Q0drdGNpQTRIbTVGNFhW?=
 =?utf-8?B?ZkphOW15ejBsY2FXaFgyam9qbWVyS216U25TNTF1VDBtcFA3N1JIUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eacdbedd-bb9a-4b61-24fa-08df5cbc0111
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 04:04:25.5636
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OJVSkyWVfTXIGytuBgZWFMnwO1cUT8CktQVZLcV1GLiTn9wxTaYY3T4PZ185salrrR1iWMnjRWV5TEOpR/qtGA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB689230



On 12/17/2026 5:27 PM, Wolfram Sang wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
>> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
>> Hot-Join acknowledgment is disabled by default and can be enabled through
>> the I3C core's sysfs interface.
> 
> Out of curiosity: can you share with what target you tested HotJoin?
> I could only find one and would happily extend the list.

Tested with Prodigy as a slave device

Thanks,
Shubham

