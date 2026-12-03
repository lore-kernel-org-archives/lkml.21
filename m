Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327127;
	b=pbfeiW1KjrDOH6ghPMZ/cYjQ828e9eIqpzxiSmep9thRnW9wbb99oTJsElpGSedffHsM
	 ZRAaWhG4ASvy4L6vN6Yp/D/uSDHl5tgnQ8yZcMg7NjvnWW7T9MrdL05fJZVakgH17nm7H
	 lqqajikc8mF0K5KMukIZtY47HPSquuX7W/5g6L2jv9qpXOe6wf64qR43K4vzYvhPVMzDU
	 khMME15F1LbUZmohN1AlogrOlc4NOe60cnOt+toSInyDFrhD9S70caeKJ7tqCrJu4Ejrz
	 DDxzoIdP1DrBjAiY5orhMCGDBz+0unr8IU1LEoE3QgSC9IUReKtZzNMi4xL+17BRV9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327127;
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
	bh=mqtDB5BUiwz79uQ25DcQfAVklaxN7dlXh/XpElu2qIw=;
	b=c4SeQJa6J9S4mW1Kk77X/M5pKCaVNTBnl/fdWYiHOm5KnEwMr5+ApDqqWg3oEVd6ouoN
	 xdBULbk7cOI/3Cux8UTRnw9Ni9zwGSvwTc42tMuYSJBpNoO1/r745Mw+lz0bqliZmEy0c
	 9em4yw0Qie+AfBBg9LxtlS0QJ0biw4EDJj2APTbVss4kZMEWHVNVULms1g9FFP6CWXNPv
	 d8Xt5Mq2cpqqjGVF0+3oFn7gm4bekWdRdWjePM5p8CC5jV0P0hCJU9+avPJBg+s7SuB0U
	 1d1lIybtfxTo4JPgwG7XHBZIPB/wxVqcMzXqNL+jtGiz+vn/GUUz0Dv1TbS5wQ/yAtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zfONoZ4S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010022.outbound.protection.outlook.com [52.101.61.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C066D606A32C;
	Thu,  3 Dec 2026 19:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C066D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zfONoZ4S
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d2QB8v5uthNloeGWbvXbUz1zZ7xjsLQkRb2xPRXxp729YCGtY8RHkuF6WXjRsmvGQqqLneTChUUBthQOeZbfnIi44sCuxVjWtgD21kYOfJ6kOPVRx3xZ2VUgkjN2n3prLunbAkCutfszzyKXit9ziyzap7UXkLcNv0sb8aU7KmZa+OL/dbTApVwXu2AHjhG9N4xkzfNGJhn/SifG3YMMaPVFyA8p7V13Vetrzx91LXE1goKocgnHtGnjSChrzmczWu7Hggfyzgj/pvfIbUmL6SGpCBgPNGygkd6w8CtU6UqJ2BCTYADxrqncOxX+3b+FoBf9n+Hly48y8F+/c5SUBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mqtDB5BUiwz79uQ25DcQfAVklaxN7dlXh/XpElu2qIw=;
 b=yBe2Mh4zHHY5vQ+icfHab4Mp3C+u+O5S32Pbilc3YheRoYQUdeUCWUewp/cr2PqN7I7dZDdUglLX3WJqsHQzxl3CPo23LUueRXb7sgRcPtL8dQIoQwFC805zZuEy1HxRGadOgShpw6e5aIUcwdTk5SMzyURSFkb75OY+U9jT4z7rlJotMPSD7ZF9DvBxwWbU1xMSYBH2Jf2tnx0hdxz0cGcQ3qraaIQBXr1ik3j4P5nBoIp3E62TYRa6wmdY8tPcHhe21oG1U3X7KGMpM5+xdfIMu7sPaYdfRFpcVuzjJespIof6Ry9/OqSjqTBdmdOtZj1ODcsUOomr1lrEBEM4YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mqtDB5BUiwz79uQ25DcQfAVklaxN7dlXh/XpElu2qIw=;
 b=zfONoZ4Ss8ScL1swtVH2aSbkeHL8AcuOxJc6NYtprLPx+2aKeSPOcZos4PLvKnESp/XtpzroPMtG/7F33H7dXseo2867RvlounG4Tsj7H20U90iNTX1/Z1HTTS0sjfv1Ge9eLptZmMIsVXhbobzAZikHH3ISUPsYigPVNcBe/jI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL1PR12MB5320.namprd12.prod.outlook.com (2603:10b6:208:314::17)
 by CY8PR12MB8244.namprd12.prod.outlook.com (2603:10b6:930:72::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 19:45:23 +0000
Received: from BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1]) by BL1PR12MB5320.namprd12.prod.outlook.com
 ([fe80::1876:4a6d:2cf5:b8d1%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:45:23 +0000
Message-ID: <fcceef2f-a33c-4ecd-bcc8-9990cd801219@amd.com>
Date: Thu, 3 Dec 2026 13:45:19 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 04/19] fs/resctrl: Introduce kernel mode enum
To: Reinette Chatre <reinette.chatre@intel.com>, tony.luck@intel.com,
 ben.horgan@arm.com, Dave.Martin@arm.com, james.morse@arm.com, bp@alien8.de
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 x86@kernel.org, fustini@kernel.org, tglx@kernel.org, mingo@redhat.com,
 dave.hansen@linux.intel.com, hpa@zytor.com, fenghuay@nvidia.com,
 rppt@kernel.org, arnd@arndb.de, kmehltretter@gmail.com,
 dapeng1.mi@linux.intel.com, elver@google.com, enelsonmoore@gmail.com,
 jlayton@kernel.org, seanjc@google.com, ewanhai-oc@zhaoxin.com,
 binbin.wu@linux.intel.com, nikunj@amd.com, ashish.kalra@amd.com,
 peterz@infradead.org, superm1@kernel.org, thomas.lendacky@amd.com,
 prathyushi.nangia@amd.com, kim.phillips@amd.com,
 ricardo.neri-calderon@linux.intel.com, darwi@linutronix.de,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1794437052.git.babu.moger@amd.com>
 <a0251dbaf1c493f84ef1c1dfd7afe9d1cbafcf5a.1794437052.git.babu.moger@amd.com>
 <585ca5c1-9edf-4c5c-ac44-864d51ac2acb@intel.com>
Content-Language: en-US
From: Babu Moger <babu.moger@amd.com>
In-Reply-To: <585ca5c1-9edf-4c5c-ac44-864d51ac2acb@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH0PR07CA0007.namprd07.prod.outlook.com
 (2603:10b6:610:32::12) To BL1PR12MB5320.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5320:EE_|CY8PR12MB8244:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e06faa3-45aa-4b41-7d3b-08df5175f879
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|366016|1800799024|376014|23010399003|261022105027099003|11063799006|10067099003|56012099006|261021121427099003|261009223027099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	giPlgv0RPzyW/BhCx1tNFLRf5XrDmfkqKeGlCWUEidTPcgzP0LnHxmv4z71g0MvGJ+4eW2QBlE7P2OtAH26ixlY8smalv531xJZp0bCbGjfzYrVdLorj7U+sguadYw4fYAhZ4VPKxyJNC+0/sHn+L+qelyzE9Zb1jbGeOySIamsFxgNOMQ2sI+rm7ipLaADhmcm41hA54e30QyjtNlL26q8jFC68TGj6eWV2Pt8fcGWp65F8zRMHqy239CIeQnpbTKoOg3824IJeete+DZVI3a99R3r99TDzEx//ZfpHnQBaMlQkdzDzMD0iJKBJoDVFQwe8mlv3Upock75oYP+DU+QDvcmyoHftWFPRLo+3IJaacERfMlD6UgMZDsRpNGQzk9LeL/3j3HLUFpv7VmFT0ZYZq2/WcrOgYZdiyC9dY+y90TgsBy7jabq4hMEQL5MpCqpjCsbuEEwp1GrItoQIoG33ZAWrGrP4FmA0Dz2Hbvm7TazVa8QkUulwVu3OSCEV5OdVFA15Rm/7BYsFvQKh0zHp5NUQ3wluhKXaVDsJYsHvq5LQVNC8SVo2O9emudsilXjL/FcvYAbPyRPtpJUlygfO6/F3p1ZY8pZ715NMgILvI0i7Hn9jNeBOEu+YKSuJuteVC3O5lqqaK6YtGAIysvCd30g+dIA7Zgj2jDmblM0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5320.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(366016)(1800799024)(376014)(23010399003)(261022105027099003)(11063799006)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VUIxV2hic2FvK1REakFHelQ1R0ZZaXdjMzEyYllvY1NpTUhkbEdsQkhPTG9z?=
 =?utf-8?B?ZFBtUm41V3c2SzJ1bUlyMEtMcFR2Qlp5UmJONTR2S1IwcldBS29yZGNMMllW?=
 =?utf-8?B?cHBScjZPQi9TS2xkOTZCcGtJM1pOYkxhWFpYMDc2SElEOTRxdUhMdGVWZWxh?=
 =?utf-8?B?WVR0dDR2d0owUHdPTitJanowZE96UlNyeWFhZG9KaXREdTRpc1M1b3MweVJz?=
 =?utf-8?B?R0xsOTdlTWVqQ3ViTWNWN2owdThmZklrT3JuWTdSOERPeSt0dDVvdG9BaHkr?=
 =?utf-8?B?ODRoRGNlaHRrMTRvRFRPZmpLVnJpWGN2NzJrbEl5NUluOW5vU1ZYcDZEZjN4?=
 =?utf-8?B?dGx4UzQxWDVMUEwxY1JoZVB2Y2t0VUhZZm9WYWNvMDl2enM2V0VNSElOd1hM?=
 =?utf-8?B?LzdRUU1jVGExZjdJR3FLeTkzZm1hV0c4ZlVheSt5RmZ5azR2dm9hU2VPSHdl?=
 =?utf-8?B?UWhJTXhybkYxTFI1L0l0cXFhc1hiMENKc09nUDBDUVg2ZzkvK215dXBwSmVX?=
 =?utf-8?B?djhpckJhY2d1UkNDQXBTUlp0TlJPa0MwSjdtcTIvQTd6RitSSWlHOHo3MXVs?=
 =?utf-8?B?VWtWKzJiYWk3cjdkK09sNWRUNEFtcGNGUHZRZGlZMTJ3NzZIY3RQRXYwZ2dt?=
 =?utf-8?B?Z3B0VmZZOHUzcm5iRHhhaGFCNFIwZ2k0VTA0cTI0STV5aTJINk5zdnFpcjIy?=
 =?utf-8?B?L3hNWnZsWkNGVEQ3M1RDK2hyaHJWU2U3REw4T25YL1BEd2x1OXRVWnZ2cTR1?=
 =?utf-8?B?Vm9OR3E2L3VDRHFBVUxKRHdjVzI3Tk8vNTN4dC9iWk13REJIaGNGSW5lUVRO?=
 =?utf-8?B?NHZjdDZhWlhLV3JVN3lXeDN1THFVZzlGZG9Fc2Y3cFYwbFcvUTVmNEJIYkZv?=
 =?utf-8?B?dnRIaFV0YzBXbnlYcTh1dGd5S0xYYnF6VjVuTG1FL0RpWi9kVjN5eDQ4YVJ5?=
 =?utf-8?B?dm9CWWpMWTJYSzRTQmJnL3pEbzlYSGxnbjVsUzBQWFRkbWtaczFuazlxZUYw?=
 =?utf-8?B?SjhUSGFncmFWanl0dlk5L3dOV3ZpKzcxa1B1ZG12OTMrWVQ1MWY2QXlXbnk0?=
 =?utf-8?B?WkJ5alhDQ1VnZk1Ra3FsYm8yWTltYkdieG1iNUdpbzZJOUVTRHh5V2laZ2xP?=
 =?utf-8?B?TlBvelozZ3lWN0Z6NDZ1NzZsQ1V2RDZQUS9UazRwNUk4bEt6cGplNWlWYWdQ?=
 =?utf-8?B?WG9PQXovcy82dkZYTVllb1MrZ085elRtYURhY2xLazZCUlp4YlpxRU83aXpw?=
 =?utf-8?B?R0h6UllYNlg4QTNxTmNET29PTHFSdkNZK2h3NHdVNk1YL29CeHRiTXFhZzNh?=
 =?utf-8?B?WlAwdmJOY2k5bTFGZUlsSVdZU2hiMHF6eWhTZlZTOWVnRDNxMlZTNWh2Ym94?=
 =?utf-8?B?NG5BRDI3NTRpdkl1WWFEemREU3d2YWl3ZmZBWld6N0xnL3ZoRkFjVVRybERZ?=
 =?utf-8?B?ZlAveVhiQzVjSG15dytTUmJHR1ZBNlRORERhOU1YcjRTS052ek9GQkp6NnB2?=
 =?utf-8?B?bTg1am5vVDMwdks2STJjSHNtamJRdWo4TWhwUmdJZGZ4VkxYNHNVZ05XdTM0?=
 =?utf-8?B?c0J6cEpaM0NvZUVuQTJvdGRxQzk3djJHNm1MSVUzak0wNWJ0MWNvM0tCV2JF?=
 =?utf-8?B?WEY1N2hadzNLQnBFaUd2dk5XNWF5bll6bm1TTVBVZHJRTGJZZDd6UUlTdDBw?=
 =?utf-8?B?eXl6TGtvTW9aMjZpNkJpLzAwaGVjWjdBYmROTmZMTnFITmFTanI2c0pkS2R2?=
 =?utf-8?B?N1d4WG5YQU0zc3ZtaDVDeitGbCt4U1RZUzBvKzFTRi9TeE4xVmVmeTJ5cGZD?=
 =?utf-8?B?RCtvVWMyLy9JemYzdVFnSGFQWldaNEpQMzRYVFE5dmxFMG5wK085WEZobHY4?=
 =?utf-8?B?V0k4enNJeEUvVVV5K2hOc2tSRysvaWYzM0VNMFIwREthd29oRUNOV2tkb1Bz?=
 =?utf-8?B?bkVIbkUzaE5uOUxoODJndU5PVVlpN2ZaWWtiUHhEWUgra3VOcUc0TENUMHVB?=
 =?utf-8?B?R2Y1cVN0dnZLdkNtVDd1Y21sS0hEUkxycTVHQ2NJMEY0OGhFZGxUS2RLcndp?=
 =?utf-8?B?V3Q0SG1oNkR1bitoRmJTUW9vV1NkbUpGaWtkMExNVWVpZDdXQldoZlQxZjRv?=
 =?utf-8?B?eHVnaVc3dFgrMEhTZUdLQ0FoUHJuYm4raVJCNUVJY1R4MHVVK0NTelEyZWdj?=
 =?utf-8?B?Y2ZBbHVkRUx3amgrZ0hCb1YwWHkvVFlqTEVnaTZMaW50WGlKckdhVExGaksx?=
 =?utf-8?B?WVZiOExSbUx0L3R5YkxZTXRza3ZDRWxHLzVkQlJiSHM3elBSQi9pRVNvUUxV?=
 =?utf-8?Q?I2E5jDlwY37YFl5iQY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e06faa3-45aa-4b41-7d3b-08df5175f879
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5320.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 19:45:23.3742
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8wUxGu9sSln+Y9Xjd6Rivjk3MQdcfJacoslM/biBupu+APlkv5pvcmH5gw/KyxXc
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8244

Hi Reinette,

On 12/1/26 22:44, Reinette Chatre wrote:
> Hi Babu,
> 
> On 11/11/26 2:43 PM, Babu Moger wrote:
>> Kernel work need not use the CLOSID and RMID of the user task on whose
>> behalf it runs. On x86, Privilege Level Zero Association (PLZA) enables a
>> CPU to use a different CLOSID and/or RMID association while executing at
> 
> Please drop "association".

Yes.

> 
>> privilege level zero.
>>
>> Resctrl needs common definitions of how kernel work is managed so that
>> architectures can advertise the kernel modes they support and user space
>> can query them and select the one to use.
>>
>> Introduce enum resctrl_kernel_mode:
> 
> This is missing a motivation for why the modes below are introduced. How about
> something like:
> 
>    Introduce enum resctrl_kernel_mode with the behavior of every system today
>    and the behavior that PLZA supports:
> 
>    - RESCTRL_INHERIT_USER: Kernel work uses the CLOSID and RMID of the user
>      task. This is the only behavior available today and remains the default.
>      Naming it allows it to be reported and selected again after another mode
>      was in use.
> 
>    - RESCTRL_GLOBAL_ENABLE_PER_CPU: All the kernel work uses the CLOSID
>      and/or RMID of a single resource group, which may also have user tasks
>      assigned to it. The mode can be enabled or disabled per-CPU; on a CPU
>      where it is disabled, kernel work inherits the user task's CLOSID and
>      RMID. This is the behavior PLZA supports, but the mode is named for the
>      behavior so that any architecture that supports it can use it.

Looks good. Thanks.
> 
>>
>> - RESCTRL_INHERIT_USER: Kernel work uses the CLOSID and RMID of the user
>>    task.
>>
>> - RESCTRL_GLOBAL_ENABLE_PER_CPU: All the kernel work uses the CLOSID
>>    and/or RMID of a single resource group, which may also have user tasks
>>    assigned to it. The mode can be enabled or disabled per-CPU; on a CPU
>>    where it is disabled, kernel work inherits the user task's CLOSID and
>>    RMID.
>>
>> Signed-off-by: Babu Moger <babu.moger@amd.com>
>> ---
> 
> ...
> 
>> ---
>>   include/linux/resctrl.h | 25 +++++++++++++++++++++++++
>>   1 file changed, 25 insertions(+)
>>
>> diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
>> index b6b4519a5190..6f3e57ec4aa3 100644
>> --- a/include/linux/resctrl.h
>> +++ b/include/linux/resctrl.h
>> @@ -716,6 +716,31 @@ int resctrl_arch_io_alloc_enable(struct rdt_resource *r, bool enable);
>>    */
>>   bool resctrl_arch_get_io_alloc_enabled(struct rdt_resource *r);
>>   
>> +/**
>> + * enum resctrl_kernel_mode - Kernel modes
>> + *
>> + * @RESCTRL_INHERIT_USER:
>> + *     Kernel work inherits the CLOSID and RMID of the user task.
>> + *
>> + * @RESCTRL_GLOBAL_ENABLE_PER_CPU:
>> + *     All kernel work uses the CLOSID and/or RMID of a single resource
>> + *     group, which may also have user tasks assigned to it. The mode can
>> + *     be enabled/disabled per-CPU, all online CPUs are enabled by default.
>> + *     When the mode is disabled on a CPU then the kernel work on that CPU
>> + *     inherits the CLOSID and RMID from the user task, effectively the
>> + *     kernel mode becomes RESCTRL_INHERIT_USER on that CPU.
>> + *
>> + *     On x86, CLOSID and RMID are configured independently; either or both
>> + *     may differ from the user task.
> 
> I saw the comment from sashiko. Considering this is an x86 specific comment in
> resctrl fs header the above sentence could also just be dropped?

Sure. Dropped it.

Thanks
Babu
