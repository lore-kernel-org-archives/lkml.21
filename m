Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997835;
	b=f3YsEphbDTeQb62ryfi3PikVs48OK+NJI3ouNHLktE0WxjS35VaOceOKFO0gOcrvOENQ
	 ZRMduioTMeKQrOjmWH2v60yw4AvfLVDSD78kFKxqwq78+cZdAWnBOnycE30ptLry0C3u9
	 QRYPmNQ3EQ0Zpz5mvdaJUy+yg3yyL0zKCCe1/avb0EyW5KsYNuIm2IezliUGutMRGcwwd
	 iJUfbt+avJL7QrzSHW9IrTW8fMnT9nisMTX89Y5cCJ1efDkq6D3KuYpYVSFCVNO0bFp1+
	 +MHdClB0nU5a8dV30XWAquwOqudItO0c0G2rIGSIeF/FP1KnKkXTxLv3teZ9lqo5XFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997835;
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
	bh=5oNZC0o6NuxUm8L7z/hZK1UYt8W6wwdHt/Z5WZFifKA=;
	b=YkKljyJmUwJgNGdJ8JvsLCrrZkT9jS8oCsJ0kvOr8pkCUJInMrvCK5S3glmbm2cYwwbq
	 kD/NdGHUsuDE2avHmP/a/EVjytVjRKaAsYPnIyTq0WOZ3glaS8oTMrCK4dCyCPyDpouyz
	 YTc0IXVNEGO8t93ygGHBfcDiPVcUoQqR9/XrQxEEF1kQSGCemzi+j+Wl6Ui9MTMq5XAyw
	 BoNq4aBBF8EHhAMRFVu6saYUhXq9Ubg2bfLShNXIZi3QWwznG4fqUjE33bs85U1bXPGGM
	 kK5drs/1fW/bdTBGVF7iDngpXzVCjPVz+SDKYXemPA6tOaxz75RwuVxfiseqqccVzKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uiiEI9cr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.64
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010064.outbound.protection.outlook.com [52.101.46.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 922F8606A31A;
	Fri, 11 Dec 2026 14:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 922F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=uiiEI9cr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jOWP7uhBbJrA4zTFVrdgYdRB51vbxxGTeN+q2ETnlmDLiyWCCZRWqKUmrBq84Yr9pI2qFJOmU4u/s1DfqbKWrEVD0WydI14HCKPPPoGr83qPjADvQXYzljeMcofMW9UsciFg8S67NqE35htnMiKe7orP7tatqSGmGU1Upx04kBA3VcTN6e18K68sR5xAivOvvGoFWEeH+QP+5Lv6Jl8PHXSFJnQbvPYq8SzCcK2Rg/fuVdKAa+AfcTdcKkEI6G+R0PUIg9iLgiPhoXctMry1fSff/LYVk9fUDlTisMBfGileVM0Oq+j12PEVG8hHGt/VTAy8ztv2dISbVkXUMMpMaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5oNZC0o6NuxUm8L7z/hZK1UYt8W6wwdHt/Z5WZFifKA=;
 b=p+eYul4fmsfuO1BhUQYXNF8He348EPtzK3oCIMSpwKtNzc889zIPrV38MBumA5N/7hU+wpyHLlurVZ0nurhMJJxZbGmaHvJ2zV9ez1J3sH0SbMmPgM7JZdUOEMCYd/zpY5kYOeQUnO25G6eughs5HDoUktXKoLN2pQHBcgO+dlgqdM7lCqUGDtahXvNq0eZefJ7FBAUhBKNsjh9x9pp+5IGtPsMVMc5zg1CV81ZcDJnHiYchSadzKuvfl4nPCmFo23eNVk07NKn10fBULU5LsGUzGH7CoJx0qKqx/bnS4ZbeNDjRMzUqwHNMiZ3lehJK8M+fJvdOhHlJ2dPUe5zhCA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5oNZC0o6NuxUm8L7z/hZK1UYt8W6wwdHt/Z5WZFifKA=;
 b=uiiEI9cryMcVV024lEGjHX0MJASEAxF4phjw2QSnT7L+bUOaUqA11qLOGMEJGji83VfWDwnyV/989fMnExJYHFg2usJRzX0tHVT5BvFXqVuaMuusqINBAsx3OCRiHvDoR7J5iAc/c3egertNHrfgHN2fWREcZJB4+rHVMC1ZIT4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SJ0PR12MB6710.namprd12.prod.outlook.com (2603:10b6:a03:44c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 14:03:39 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:03:39 +0000
Message-ID: <4777a9f0-352b-426b-af3e-9daff660bb4f@amd.com>
Date: Fri, 11 Dec 2026 19:33:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/7] EDAC/versalnet: Make get_ddr_config() return
 errors
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
 <20261211120936.1762656-3-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261211120936.1762656-3-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN3PR01CA0090.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::9) To CY1PR12MB9697.namprd12.prod.outlook.com
 (2603:10b6:930:107::6)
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SJ0PR12MB6710:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ab15f1a-dacd-4d3b-d761-08df578f8dfd
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|18002099003|22082099003|6133799003|10067099003|261026130827099003|261009223027099003|261021130227099003|261021133027099003|261022105027099003|261021135927099003|261021121427099003|261022075727099003|261022113327099003|261022115727099003|261021123027099003|261026135527099003|261026121527099003|261026140227099003|11063799006|4143699003|56012099006|261028144727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	mHPI243y1def9nZaEsD0r5Su/GqB+98NxOYrHfAEXQl1GirqMkavKBBZkGQx6EnfFR/3bFgFjJGns30qBht8DUoSYNjXJQbrWYPp7iIAXzF2cQAlCU0cQSwpF6PKR+E+wYlXoZ/yUcmopXWu6E1aLF1+a7RukOvq6EAohSb61qeWMIrWvS4UN2UEbXA2sjnoHkNPzMbd698BwR+gLA8hwz+FyeQczBAB7PgWusLRR/zx7ioAL1EEez6XNUNacffWH/3bDphPafmynxjBaDRjRYRE/8v3c9YO2LPay2wmhB3wZPIL4fzThslpz9/Mfwe1ID5B+N/FevF7rydqeK0qwnHsVdqi+icTVNsFJ9SY4zsPTzrXCQHvymS+rvK9T6sxpSEBTBZTjFi6nBdSNiKgF1CK1Yhke7X0mUlKPz1kh2lEHZ2q7z/btn8B7XGvKrnLBT2NLajy73UpnF/KyvW/7LT17N1TvHdN3oxwhNImsWIGYfM0hXsi1zrUHItQoDF2yf/4S9F9mHgq+D/3TGS7hVAkv5F/DiNiMOCdzWTXuu6EQVBgjC8STd3ECVaMS1ezKGpnPHpy5JO3ZM4c3lej2qZiP16Fh/v1AOW852RXlBnhZdDpiiszR8Yvn4I6Q/84lBY442XrrFc4Le64iyV2fTotct8oKm21MgJVUJVmhis=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(18002099003)(22082099003)(6133799003)(10067099003)(261026130827099003)(261009223027099003)(261021130227099003)(261021133027099003)(261022105027099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022113327099003)(261022115727099003)(261021123027099003)(261026135527099003)(261026121527099003)(261026140227099003)(11063799006)(4143699003)(56012099006)(261028144727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L3FZaUdSK1RHMGlXLzNQdDUrYWhyd205STBmS0RNd3dUSnRMRTlhYzNjSUdU?=
 =?utf-8?B?SlAwbkxXU1p0b3pjUlRMekRoUkE4eTNVWkNETkp6bi9GdXdxNVpDYnI3dXo0?=
 =?utf-8?B?TlhTQ0hVTU0vSkpleVRVTllibnhXdmtNUlA1UU9ySlphOWtYaHEySk50Qmw0?=
 =?utf-8?B?alFGSzBLYzdOaDFaZ3A5c000ai9vSmNYNytYN1F1RDlWYXFSY1R6MlpFb1gx?=
 =?utf-8?B?MlZmZnBEN2pYb0JHeFNMalZvV0R2SW96UWZkTjd6TlpNWmxWZUdocU1YQnBW?=
 =?utf-8?B?K3dmaEpzNWREb2cvWnlNSkdkR1NMdHNObFlqSVp2aWRpQXMwZitvdThhOHh5?=
 =?utf-8?B?dGhQMGhBWDNXbTMrMlQvYkNoZGh5dWJGVWZJQnlJSGZjZEFnRE4zTmMwdEp2?=
 =?utf-8?B?OGw4MkwreldyWE5HcTJiZ1VrMXpPZVR1ZlhoOU1sVUNERkZXOTRreXBSbGZJ?=
 =?utf-8?B?UnRRYVFmakFpcEhvd3J5RHdLMnNQWE9ldWtkVS9XVmRJY2ZETFhsc1VRVFRa?=
 =?utf-8?B?bnZCZW1YTjJ2amIyL1dBOU1iNThtY25vVVpqY25ocWtnMEpiWHhDbXRKS0M3?=
 =?utf-8?B?YzRsYUprbmNJN2FGUGxDaTVkeVVJeHh3U2pJSFNxUWM5aGlaQ3Z1ZGV0Zm5x?=
 =?utf-8?B?d3dZL3pjL3RRY2l2emFJWGJpWlRBU2dldmt5MFd2cnU2SWdoUTV3VGFLV1ky?=
 =?utf-8?B?Z2YvN29NaEY1bWl3VjlkNzZtaDdLVHZsdU5qZkQ5cEtQQm5TdjZ3aXJKMHM0?=
 =?utf-8?B?TmZLTVEzNTZnMElWT2svaUU3VjlRYU5oNlJxNXoyeHoranFrcTE1c3VPR1Z0?=
 =?utf-8?B?eVpGR3N6cXo1bjBxL2RocWZDcmZ5U2laOFN5OXdxVCtUYllLaGYyR0IvYlhN?=
 =?utf-8?B?VjhuRHJIVlBZQUxMbW12djZtcHlBL2Zka2o2c3F6ZWcwTUYva1VuYjRmRFFO?=
 =?utf-8?B?OFBPNWdkS0wzMSs2eG1QTm9IMTl3WE5uYUU1UnZWZHloSW02cnJYb3hYaDYr?=
 =?utf-8?B?TCtwZWZSck95S1V4SFNmU09USUltTVFsSjNrVmhBdnFjZGJhUzN0YUpDQzJP?=
 =?utf-8?B?RmJ6ZTk3Tmp3ejhFc1pUbGkwTUFaUFZCZkptQW9lUmF2RUZrREZHTFhmOUVp?=
 =?utf-8?B?SEVVYnRFS1FuTHRubEdHTmM5N0JsT2xvYmdpRC9DRk1UZ2hVWjE3Qm5GMDVt?=
 =?utf-8?B?bVIvejBpSWN0MVFQaGs4UzNOVDBiVDJCMHZoUjJYM0FxamlKRjI1U1o5TkFr?=
 =?utf-8?B?QmkwbVQ1WGxwbUxIcEJvK1JkOW5aUUprdmc5NktMN3k2Q09SK2FhalhCZFUv?=
 =?utf-8?B?RFlqZ2dXUHN0bGpFZit0WW1RYTQ0REZFd2RENVVvMVI2cFZ6TERsTTVyeUNO?=
 =?utf-8?B?MzVNbXdiM0NhYVhNZVRFK0dTNkorVkFRdDJpUmV2R2wyK3RibjdQSVlNUkk3?=
 =?utf-8?B?N0pVZExVRFZ4Z1puT1paVWtjajRzcFNTZTJyY3l3aXRVVjVmN3dHVGJBQkcy?=
 =?utf-8?B?K0w3aVd6cC9xdVNtUzJLcUxSZWlzN25aMytuWnJjbHd5M0dUekFQUW43bVRQ?=
 =?utf-8?B?VFFMb0NSMzNtRzdTRnlNWmJqVnZIWCtxeDA0TnNjaStaa3pmcHdRQWc4cnBF?=
 =?utf-8?B?L3Q2RENIZ0JvRlJhSDMrUkVUQmZEWTJDdm83emEzZTdZWGhWWm1KdUtaeDkz?=
 =?utf-8?B?ZytuTTlJSnNKdUoyeXZFek5YS1NEczFEN1psN0NFSm1OQlp5S2wrczVqeUUr?=
 =?utf-8?B?enhRZlpOVVh2eER1b1ZFclF5TVlxSEdrYmlTMlU1c2JXeVBXeHlkL2oySnpq?=
 =?utf-8?B?SXpJWFRVWGJHTTE1bVh0RFRXeTlLZmNWQkNqS2sreHVBcFVaMThVcWd2bzJi?=
 =?utf-8?B?eko4N3E1Q0ZhWlYxbUhSZisxcGhLUHJNTGZVYkhUSTVlNGRXMkx1TnA5bUdy?=
 =?utf-8?B?ZHJRbEVaZUNHLzlTck9FMWVLem9FaDlxWDE3TExHeXE1SllQcXBlc0szUjVI?=
 =?utf-8?B?QS90UFB0cnlwNUxZaVVOcHBFbVJiaGRXZ0x2d2Z6NjNzK01HcmdmVlg3NlBW?=
 =?utf-8?B?bThncFZkRE5jaWdITW9aakYrN25peEx2VTgyUEZNZnBBM0pWZ0V6OWFsaWkv?=
 =?utf-8?B?Mm42bEFQZTZ1QWRseGVIV2hac0taZHVxQWhja1NPbWUxNUlaZVhwNWcrNGFP?=
 =?utf-8?B?bFVseTl5Zmcwem8xOFAzZGV0WERRd3R3TzJyNVlTUU1hZXNtU2VNcHBUa3Nq?=
 =?utf-8?B?ZXNBdjlXZktUaitHd25EdG9zaWx3UEhQWDZ3TkJFc0krcFdRT1kzRW9OS0NI?=
 =?utf-8?B?NnlsMFp2MnlOUmRoZ2sweXVhdUtjOHpGTkwrSzViOGFhYjRlMVo2Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ab15f1a-dacd-4d3b-d761-08df578f8dfd
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:03:38.9851
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YemJdeJhKISpXLEITfGXiMZTx5EU2u8p8fnmXTi4f4KkCkUFidaOYD5+QhMXQXP3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6710

On 12/11/2026 5:38 PM, Shubhrajyoti Datta wrote:
> get_ddr_config() does not report failures when reading the DDR
> configuration from firmware. If the request fails or the reply is
> incomplete, the driver carries on with an invalid configuration.
> Report these failures to the caller and fail the probe when the DDR
> configuration cannot be read.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!

> ---
> 
> Changes in v5:
> Fix the error path for the when the get_ddr_config fails
> Update the setup_mcdi instead of the probe
> Update commit message
> 
> Changes in v4:
> Reordered from 5/7 to 3/7
> 
> Changes in v3:
> use sizeof outbuf
> 
> Changes in v2:
> New patch added to bailout if the cdx_mcdi_rpc fails.
> 
>   drivers/edac/versalnet_edac.c | 25 +++++++++++++++++++------
>   1 file changed, 19 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 6965c7bdc919..73feb7b061aa 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -539,7 +539,7 @@ static const struct cdx_mcdi_ops mcdi_ops = {
>   	.mcdi_request = mcdi_request,
>   };
>   
> -static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
> +static int get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   {
>   	size_t outlen;
>   	int ret;
> @@ -551,9 +551,15 @@ static void get_ddr_config(u32 index, u32 *buffer, struct cdx_mcdi *amd_mcdi)
>   
>   	ret = cdx_mcdi_rpc(amd_mcdi, MC_CMD_EDAC_GET_DDR_CONFIG, inbuf, sizeof(inbuf),
>   			   outbuf, sizeof(outbuf), &outlen);
> -	if (!ret)
> -		memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG),
> -		       (ADEC_NUM * 4));
> +	if (ret)
> +		return ret;
> +
> +	if (outlen < sizeof(outbuf))
> +		return -EIO;
> +
> +	memcpy(buffer, MCDI_PTR(outbuf, GET_DDR_CONFIG), (ADEC_NUM * 4));
> +
> +	return 0;
>   }
>   
>   static int setup_mcdi(struct mc_priv *mc_priv)
> @@ -575,8 +581,15 @@ static int setup_mcdi(struct mc_priv *mc_priv)
>   	amd_mcdi->ept = mc_priv->ept;
>   	mc_priv->mcdi = amd_mcdi;
>   
> -	for (i = 0; i < NUM_CONTROLLERS; i++)
> -		get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], amd_mcdi);
> +	for (i = 0; i < NUM_CONTROLLERS; i++) {
> +		ret = get_ddr_config(i, &mc_priv->adec[ADEC_NUM * i], mc_priv->mcdi);
> +		if (ret) {
> +			cdx_mcdi_finish(amd_mcdi);
> +			kfree(amd_mcdi);
> +			mc_priv->mcdi = NULL;
> +			return ret;
> +		}
> +	}
>   
>   	return 0;
>   }

