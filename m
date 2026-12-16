Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424508;
	b=DGgR5XS/+80qLoPcCScqn9WL8Vqx/qN/wgja5CddFuxICu/mem0TUHZDaQWY/+i+iez8
	 gXRlKj/Byk57wDfipCr8t6AmZMV1Je+SeslmfA7W62z2raOcdK4dRtXo0k8rn2xte98s3
	 WDuFuksy2Q9GtSOLFMDPUpOiDPREvQLwTA3ZIOt1nWSlvivOJCl4lP8P98w++DqpL2O2R
	 xbOtolINBaRnpTm1aFD3NdOtujWmJ54rgs7tOU8EruzzCz1cr8OmPEUy1K2Li60dGUgIm
	 WHKhH7tCSeJeaAB7wuY4oUOYMRKpA+hATBoPsz1HYR147witOUoIrHXyjZbmp6nuE6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424508;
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
	bh=HE7zXQQNG4bqOCnZGJVV/AdZ4EfKKq153lnd4hW99w8=;
	b=NS1P46y7xz5PylVGz+CPICwJJFXEIfjx8qVsBhCbnrAB87X8zqalIiyT5h1w95F7zpOl
	 wdhiOJw85mH3t6xSgwQQmE452OI8W1diT35ziGX4ERMVJ9+xfh9wPb2QDY64IQ/D6XZnx
	 dtCUfAv9I389eEdVH6bnqiXOQEDGne3T3V4h5vUyWP3qooqdevhMHgHEGoN8Vaz+AKJjC
	 WiNvcxAUzpxmszbGY2xK2OKd0HO1wwTqbKHdUPIYlMGEJPlVfBE6D425Lf4ibqNdihc6i
	 g/0DKzemxxooYGuzcURRXFekiCD0XrsXPNC3y+jW5d1jryXYJ5gpnakDYwPfybb2C0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W1mFB3Mg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.67
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013067.outbound.protection.outlook.com [40.93.201.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E37606A31D;
	Wed, 16 Dec 2026 12:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E37606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W1mFB3Mg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g0mhPD42q4t45qMFw1IBtnr+/3z7PW1sWlmCybbjmzhvIrnS5tl1tTCVdjgYj+862RLsNNGJrvfWBBkgAHGI406Q0quF49fhQIG6NFf0eO9O1zoZhBvnHQsejiksmgcgc0gxX5lp965wz39VSYAUkuy3f6LHNGYaFFaN4E0Wi/xe+LAMaEh53RywdvttK3CG0zIUddUsl2e2N7G7MNnQI1ausP7B/jD7vkDnW9XTv7yHH4S45hfEZ0hy/216VSnXqoOuFzN33QWM5u4yptM5ClfvvtW2afBIaOrB4JF5eOuWhCwHJ0oTq0B9a22IoGo07IljK8phF0hBP5xfDRKgfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HE7zXQQNG4bqOCnZGJVV/AdZ4EfKKq153lnd4hW99w8=;
 b=v2/NVMGJ3qXVPJe6gj9PlnvpbXE84mkrl4t0WWfhiF5oji5jYdk/9oaO6PziEu2oIeVpQ9h0F5nTt6p50AdJslNpGB3V+h/6LPjcIm0nmNk0Dm3pSDD0VqgyaAXoqYiK9uRKLFoced4xvv9Jc/2AeEZ+PJak/rFHaWIF0aNQvj6LbXGpj1Dzlb4xuJypW8gQyTrGlTKAFyDFZvmrDNzXWMsRx4lzbUE2bzx8Kv/ZbbK9bqO5gYMCKymNSsoJxgntZPjL8DjfGm24XJrRuvktpvST9kb0kr1TmgkOPaWD56ecH88SET6LzV9CnTpKvjgIC+Ora1rZyEjLoixR9kvCNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HE7zXQQNG4bqOCnZGJVV/AdZ4EfKKq153lnd4hW99w8=;
 b=W1mFB3MgeIwAle3WEEeVTO+mlaWdCrXod6YX8xuy53TE2E1ytlCoGkyQsIpcUv8ozrc2bTSWcpS9ERRCKZBZnloSaog2WsyWCvIQ3ekRZDJTutGpxqT8j+p4oTDkiX4iJwur5C2Qj5lJKXeb9n+YR+XI5UfUBLwhi8IdzoR9pW8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 (2603:10b6:806:541::5) by DS3PR12MB524383.namprd12.prod.outlook.com
 (2603:10b6:8:608::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 12:35:03 +0000
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42]) by SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42%4]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:35:02 +0000
Message-ID: <b4ef7bd8-b200-4161-ba1a-6a046446aa03@amd.com>
Date: Wed, 16 Dec 2026 18:04:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 2/3] net: macb: Disable copying received pause
 frames to memory
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-3-tarun.maddipatlavenkatasaikrishna@amd.com>
 <acf266cbba057547484200e814f46145@tipi-net.de>
Content-Language: en-US
From: "Maddipatla Venkata Sai Krishna, Tarun"
 <tarun.maddipatlavenkatasaikrishna@amd.com>
In-Reply-To: <acf266cbba057547484200e814f46145@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0084.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26b::17) To SACPR12MB069464.namprd12.prod.outlook.com
 (2603:10b6:806:541::5)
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
X-MS-TrafficTypeDiagnostic: SACPR12MB069464:EE_|DS3PR12MB524383:EE_
X-MS-Office365-Filtering-Correlation-Id: fbe19466-ff69-4f6a-7529-08df5b710159
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|10067099003|261022105027099003|261021135927099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|11063799006|5023799004|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	X/+/sgrIb3UanHgnvwComrDjSgA61RO4miGKnylZFKxCci8/M/CJda+FlH/ArsbVzO3LcyjWFbdN7EUezzeXmnUBPAVagGmjgNwMoWrgDws1qrQkWIFYi4Nf4kVCF4HtCRRTOD6/qWUd+vsVs2hzqWTuLh75BwJ+UitJB13wMQBLPP90YPo4jID5d4qRKjodcfz02un8s2TpqNAZDyM3HUh6L4M/3W1Nx4y/G0jyi9+vxW084hq8nHMCXgIYFcJ1pQunx8nis3YM7gk86GSjFH3aOI3lbtcvw91/95Z4SrmpCm9vMOfSb4ijJk8H3vuF082MoD1lRdhsM6fVaqxEgktVri2LeuQ/R3j2b/OXhYmAzECEfgeAbyPLzyOFzl8bZGb0geqjHiQ9SjeWM0f5PAbZOHHJrYteBBKysbBRVJyB5ambl7X8jGaPchLE564bjZcW+FNGAxNmGqeuyHKq7WHBAjDOmCGrxzfbnDzg/yw333b267ZFI7UJM2PcozXOj7eEFjhT4BREetTa010B4cxvNrm80NZI8iX+x9wEYrYk8KhgqcTwgzk1omuV2Q+3FRiVDCmMbPF2kn5xpYydomOO+5ZAwV1BQsNbUC0N8fiMPZLLxlQGMCeRN6W5Zi5XXsAfpogZwhyMGkhOJsaakLqnGlPwbS1e/I9qMc2OE/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SACPR12MB069464.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021135927099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(11063799006)(5023799004)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SXFGOTI0UDlxZjl0ZmU3QUh6eUcwWnBkeWJpSm5MSHNjZzM5ZFd4Sk1nckFL?=
 =?utf-8?B?WkpVSTdsOEJyS1h1MEZ4NnBON2g0bFBoY1M2cmgrQmxLNG5zV3UyR0FDd01Y?=
 =?utf-8?B?RFNCcFJSb0hhcDZSVEM3YjhnK3RaMi9abzlpcW9ucmJBV3lReFl0aEVWTVpj?=
 =?utf-8?B?SlRMN1FObENheCtTT0FYcnE2Z1h5ZmNoblM3MjhITDRSZ1ZmSU1LZW9naHA1?=
 =?utf-8?B?Y2M4M1BJUWNBUFZOelQ2UVc4S1VLZGRWbXNZeDdQTTYxcjVrbHFtMkhGRTZW?=
 =?utf-8?B?ZlZxMmlDWklObytRdEQveUx3Rk5Ec2ZjMEpXN29wRHY3dm5ZQlNvdjdIYUVq?=
 =?utf-8?B?Sy8zVkZST3RMcGhmZWVlWE9DUXpzQjV2WTRtdzAvRTh6M0w1aUVEcVlnMFdG?=
 =?utf-8?B?OXlheXF2cGF6QnpZV0pOalMxa0UyRDZocmNGeWNXbkh6cExzWlNIS2JDOGc4?=
 =?utf-8?B?c1hPdzJYbnRlR3R4U0dsNXpZY05LSTcxcWZBL1Rab1JjTmVYdWg3cjkybTBL?=
 =?utf-8?B?aklJNTVsbVhaMU0wMWdvV3I1U29IT3RhdXpHOGlGN0RiRUM3cjQrc2Izendn?=
 =?utf-8?B?SjhOWWRDaG9aNXVXU2lhR0o4L0szWkVwUVQ5MFlTd0dTcE5FQndhU2RkR1Qv?=
 =?utf-8?B?TWVZQmU2dTBuTnUwcEpkVG1pUHEvYkd5OWZkVjJkRXRDTGxTNVBxSjl2WWVP?=
 =?utf-8?B?ellKZHhQaEdES003YzYzODR2c1loajdpSXBXTk5JeEM1SWJrM1NCc2dJMG4x?=
 =?utf-8?B?aDl5d05Ta1ROUU12Ny9MdUNKYzllQzNNaU0yK29pc094dTZjL04zY2RaMlFM?=
 =?utf-8?B?c1NsYlhSV3ZnZnRLeEp1TEE3RVpyeXBwVmp4UkQwYWVhNjBiUWt3Z2k2b3dK?=
 =?utf-8?B?SEtod3NxMjJ5WVhnS0Q4a3B2dTdRbEtuTlp4Wm9qeXpVRk5ab0tPTGFtVUt1?=
 =?utf-8?B?NWFqWUhrM1BsalFPdzNNNG9xMTZTYktqV0lLNzBEZmFBNlVQUlg0eU5QRlM0?=
 =?utf-8?B?VTdXKytuVlc4Z1E1YmZMaHkrZXB4MHgvNjkxenhlSENJeTNNWDFsTzUyc3A2?=
 =?utf-8?B?cE1kZzRGU2svVHhJTFU5YXNudkhXMW5UQjVBVXVoaEIxQVR1eVF3TmkrcVNp?=
 =?utf-8?B?cWZnYktadmhodFZUa0dFa1V0cDhLV01nbHRFUkUxNkVwSm1NZndpbUcvL08x?=
 =?utf-8?B?THBvNTRLendBYnkzZTk5RS8ySVZuUlZKQzdXZVpGcVFrWmxFNVdPTkpsVFFY?=
 =?utf-8?B?WDloL1lZU3RDaTVET2dmSTNoNklIUUc5QXNYREZkVzJjUXIybjlTdGEwVTVn?=
 =?utf-8?B?WGJyRjhMQzlNdDBoN3drVDdBUGRqVWUwaGtYVjZMSDMrRDhmbnpRelplNFMy?=
 =?utf-8?B?ci9vUHVrZklQRWUvU0F3S0lTTEFyT2lKei9lWUc4eFVTWHpGSWRxa2RCWmcw?=
 =?utf-8?B?OFhzcTBZZ3ZNOXFvTlZxTERabVducEJKMTZrSHZESFcvZDhRNkM1OTh0cEtz?=
 =?utf-8?B?VnVHWEFXbnB0NEo1czlXOFQ0bDBiaUZKRGE5ZUkzRVBia1NOS0Q2K3VuRmZm?=
 =?utf-8?B?NkR2UjhpWEVSUDVqUUdteVQ3S3ozN2JUZmxhaTBGZnExaGVaa3JpVWROQ2dD?=
 =?utf-8?B?R3pZSXoxbXJpZlZQcHlYS1JmaTVNYmdseWlySXI5amtDdDRnYzhlUTFkckJS?=
 =?utf-8?B?MUM4ZDZzNzJWdTczKzhZMWRZWVluakJVTWZZY29QVWZSM2J5VjcwQmdjMlpm?=
 =?utf-8?B?SCtjOW9RcTBvdFhCWnhGb2pNWWJaZUJVYXNwb1hFL01MRUpRMXFvZmVhZHlH?=
 =?utf-8?B?MjN3dTVVR1B2WWFCbnFoU2RoNEUyYWhSNVlxeUNObjRxYk5UQm5LL1JMQSt3?=
 =?utf-8?B?eTJFZTNWMGRSdkZxc1VoQUx6TVd1T0hpQU5CRmhiUlZyTG1ETGVHN0kvTVpt?=
 =?utf-8?B?OS9ud3R0VjJRZyt3K0lrV0F3ZVNOVG9KNEpCcHZrREZHSXpWdVpsOHAzb2Vw?=
 =?utf-8?B?T1gvaVJFbnZQa0FrY0RwQjlPM1h1TVY4bVpxSzQ5TExNdmkzV0NVdkVZaWJa?=
 =?utf-8?B?dWVkQThLZE55a3ExSGtSbGU5a243NXpwQ0JDSFZHSDBZUUdwYklDQ3FjREdu?=
 =?utf-8?B?YUVpQkxsR3UzSGwvR05Ib3ZCck9KZ0xIYVZIbVVQU2JRc0V2bk9JRmJidXlV?=
 =?utf-8?B?dFM0cWxtZkErQnRJT3BBUTFhV0J5RGhNSVRWWVZ5cU1tYmZQTDVjUU1oUTYy?=
 =?utf-8?B?NVRBZ0d4Ui9IYitkNU9sbzRSZkFWV3B5eVp0WVNHclkwaVprd05xVzlEQmE1?=
 =?utf-8?B?WGRSK3hSeUl4TDZhTkMyQ0k4UmdERXlWQnZDdzVMTE5YeGFoNUQ5Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fbe19466-ff69-4f6a-7529-08df5b710159
X-MS-Exchange-CrossTenant-AuthSource: SACPR12MB069464.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:35:02.5068
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e8m+8ylvBNfToGhavQWYre0iNPxtetDHScKLoUyYxX24Y21aGLQqaGG400i52PhnodCgGueA6zi8k9MWb0RCQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR12MB524383

Hi Nicolai,

On 12/15/2026 8:57 PM, Nicolai Buchwitz wrote:
> On 15.12.2026 11:31, Tarun Maddipatla wrote:
> 
>> [...]
> 
>> @@ -990,6 +990,8 @@ static void macb_mac_link_up(struct phylink_config 
>> *config,
>>
>>              if (speed == SPEED_1000)
>>                  ctrl |= GEM_BIT(GBE);
>> +
>> +            ctrl |= GEM_BIT(DCPF);
> 
> With rx pause off, pause frames are now dropped without any action. Set 
> DCPF only with PAE?
> 
Okay I will make this modification.

>> [...]
> 
> Regards
> Nicolai
Regards,
Tarun
