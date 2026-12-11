Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998166;
	b=N1ru9CIEhiFGfy8cDR4ZrogIM2doP5yHFOIeG9pspbzHTmpAThnGPOEwHpBg1gFR8wUh
	 NaqL3Vfvt4K7rdSoigLef4nseT3qD41a5rDriSOxa1v3ZAf5+NIWKBzudYYErAwPY0TBb
	 rK+8imOh8yW3YrdKf0Heufe58X1HUxWP1W20N7Bn8owAAlQ6cOBP4E55YD1Ayqnm0HD6M
	 bqYFO9BBDnw5TZDukxvp2Hea9jCTO0L8PUGD4L2CphYRDGrFTMiohsauAlE6AQ5jpbJs8
	 FTUoU4Xa2BlVdgToQ2ZI3OK7Yih7lBBEJRjTSN+Z/NkS0IACivkcavV0JxpMSprNmcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998166;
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
	bh=XYgaGiuSybK9akCBn5PMPJVPbpCT55jHOqeYF7ujlXA=;
	b=fnT1o/+CzBgtZR5OlV6tyCIw0G4SMNh4DBYcUmDmidUfbXi/Je43Ya1ZzFVJ5eKtdNpj
	 vlVsR7h1AFY1iguAk6W2PGDpnbafjJZDboxb78P1eMCSkO371XJnQKowUjG4WPmuCWZZw
	 7eRjXVtzHsAnC/CpV7TSTMJ/6UHn1Iyu/v1Duus3fuh/aL1oPSpcyJbYvfP6C3PK9WmjH
	 W28rhkqiabN7emRHlrtLchN3TKNDI2evwjz+NfOPZyK9lchkXVJyoZwmmir1oAbtu7S8R
	 XQujgM7z3JY9RYUP9+UesWc3AYMY9z3uGWlVcFaFh94+bE+sBykFVdqmQ08r3GERa1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dR3FtkfZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.43
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011043.outbound.protection.outlook.com [40.107.208.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E5C606A31A;
	Fri, 11 Dec 2026 14:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7E5C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dR3FtkfZ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xn8HY5iKPwEGWeM/5eVhVNturlkGmkIzSV9nqebjdZ4zzFab4cqh8GjfhgijnF7F4kK5/qoIAwswE14d1tNsqDHm+deT1BP3/QqLQJnJ8PukB/3XT2Vpp0yxDR00gV2uoqkmKra4IKnYyqS25kGmLZHU93ZHyKIV2qZ3zTSeDFdyeW2GtNuAS9GZqNj7KwMlPGlFIowsJbt70fYZsawlw8sNyVj7QhDq4haJY04jJxySXgRJf24u8Ag9c9ouSzUQ7cLOJSk6L4Tsp2jd1D82ERGDyyfeTAyGidF5AdjK5CiKfaCI2+YAo+wqc20kbEe0aJRukcSE/3CeqJM/Uzg6kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XYgaGiuSybK9akCBn5PMPJVPbpCT55jHOqeYF7ujlXA=;
 b=guxnyfpwBHe9rezlAYn/Ao0zm1Llg1Ngn1TOg5groMpedGD9e36SFvdo2Suyl8B7KuEE8yZZ/ZKKiSiIIOUrpa00LJtctV2CwnaZqXhaGdqZijU2ITVela2GO7XfmlWgF/fFuY2Bf3/iyPNrUrMlpfA0d973EHR5qyNWsfvkrbMWPtbufXY8lLchww7a2g9rTTFYPp2+X6B3izOuXBSzzs8Uiv2tKxRYhdKY7JJySUcKag6eQb4PscxfEZZJAm27rBtbyWzj9KvTInbf6zWzR0o2RSQSqcz4lwonQGozzH7jkZwaYbKhWPzbkfxkyu63yhg789j26iEevQBbZVhv9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XYgaGiuSybK9akCBn5PMPJVPbpCT55jHOqeYF7ujlXA=;
 b=dR3FtkfZ5HRJvgA3Ijwrs+dqQzaLyp/+3PNp349mA0mcDdUrFrEVBtGi161gk4nq+IhnySHsIub8lkcPb+Ded/EMYTrA0E4oJmispuCwxMBGXtN+pi0hntBqC1e7IFvvFlmvVxH2vHWICKQsxGxfxZVHOIlTwA7VNmtH5Z987DM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by SA0PR12MB4351.namprd12.prod.outlook.com (2603:10b6:806:71::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 14:09:19 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:09:19 +0000
Message-ID: <645f72f1-5063-4f66-8414-4a4bc8c76117@amd.com>
Date: Fri, 11 Dec 2026 19:39:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 4/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-edac@vger.kernel.org
Cc: git@amd.com, haydenrinn@microsoft.com, shubhrajyoti.datta@gmail.com,
 michal.simek@amd.com, Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261211120936.1762656-1-shubhrajyoti.datta@amd.com>
 <20261211120936.1762656-5-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261211120936.1762656-5-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0116.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::18) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|SA0PR12MB4351:EE_
X-MS-Office365-Filtering-Correlation-Id: 310099c8-d1a4-43de-1f8a-08df579058db
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261022113327099003|261021135927099003|261022075727099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	Bert2RJIXWJnz27p/0WozoKTFCSBUgoGHkImyKINVvi2Fr4rXzudr47a7P7DcKr/GT363e78N9p0K82PSQ7mhBq6B0mzvE+cOKI2KHPszzC7jjm40GVW05mRqxZ1QyplT7H00/azGJnw8SpeJF8dVkMOjq4fELgIDI7n+HWw0nXH4mTp89l7+HXmf41w/CMs5YbGFh5w6T4VFMGbt38+yEkadG9x2a2wcvWxvSBkwu5U+Or7zE4p1jwzridkf5ASAFxaETKozJcE+2dtN371vu/k14f9OKABdOWoI5QCc6EpvfM3yeTevAmkj40ayWlBxHa4Il/cCCM9qjcDrLGM5uqCKjHh4TPWpT5kMNL54+k+IAcLF3rSoV2c/W6JVs3CkgqoVAncSoTY5VmeJXwSuLKMhQKaPQT8e8+Kfx33gTXP4cV7scJO1Vj8Z10/Dwq5/7ji6EBhBJM1qUzGvZbxoP0EJQeUbaMKKwtfPDl5l2KjRrVCty/s3uX0Hg66Wqgzy+Si7H0ccygD35428HI6JxGhVur0B25WJhNETv/VpoCojNZ9QCRKFjeYeZR7+M4nD+1eRKjdBx5pxYrmieivhRmjNkmJ9TQ8LcKGOmc9cx++NCObuXrf0qsWwP7qzg5dVkkYbj/ZMf8OS+IqazojPGYyTgLmE8bNWo6NiCw5hFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261022113327099003)(261021135927099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OGdXK0ZWdnAyNExnSzdSTUg5Z1U3UUFGTXlldDRkQk9MemxhMmFueXNMTURs?=
 =?utf-8?B?YmhoVjVCSVZGSWM3UzgrSE55RTZ4M2trSGRrRHZBSm12Vll5UHBYbHdoKzBm?=
 =?utf-8?B?Y1hNMk5qR2JZU2ROUVpSdm51RG80MFRvWW1oOW80MDNMaTB1WXdOWkMwd3g3?=
 =?utf-8?B?WEVqMWVZdUJkR0M2dDBQUjJuaDgwNWprc3NxdWlFS0crYmJYOTh1U0dNMVZs?=
 =?utf-8?B?Q1BaRnZNeExQYVpqTVIwWVpuNExHTFZFNDYxNGhjSnBMS3lWZVJubm5pMjZL?=
 =?utf-8?B?aEtZdVF1alErZlVXNW9nQXhYVW41cXFWZkRvbWQwSU83K1MxckdaMDVYeXBQ?=
 =?utf-8?B?dm9hQTltNmwwSDlMNE1ueU1hRUF1SllKU0JMM0VsZFY5bDdDUEpSUUhteGVj?=
 =?utf-8?B?aHI3MlBtS3Z1SDJnVEZldm50WmxlZ01tNy9VRTNUNkp1cWlFWEhhbUlxU21L?=
 =?utf-8?B?L3Z5cGx3VU5OamxRMjlXdks5U3ViemthaGswcytkRG9SK29saWp4MjA1dEZj?=
 =?utf-8?B?U3N5ZlkvNVU2NVVOT1N3V0JUay9teVpaV012TWEwSkdoVDZRZ2pQaUZYZVdY?=
 =?utf-8?B?V1lKV1VLcXRnenFSb2dRaENadWszSFBEK3Q1d3hjdmJHYU5DK3RwMWR5TGth?=
 =?utf-8?B?WSt2TlNWeWMydHJBM0NMclRvNDc5YjBPdHpwbVhtbjV3ZjlYUkcwV3kvdE5U?=
 =?utf-8?B?M2o5UU8yWEtTeVlBUVhZb082N1dlb3B1ZEkvbnZRa2FkbHNkd0hVVFEyUDRx?=
 =?utf-8?B?dmNpWTZnYXVEVDVwV1I3VmFiVkIzVEQ2eHNQM1lIbURGWDNNSzh2MTRCSUQr?=
 =?utf-8?B?d3ZJTWRVWDNORXNFNGVzb25OTmFFNVdValRGcVZXa1hCWnpieHFqQVBQNFRM?=
 =?utf-8?B?Rm5oZ0hPY1ZyMXQxV2kxZ2lqNXN3RnlXREFzMUhoRW40ZzYwM3BrdTR5dlgz?=
 =?utf-8?B?U2VpeFh1b3dqZ0loaUJaZTRYYUtYd0hQUEI3czVVWGJ2RHBjWUI3NUdiVERt?=
 =?utf-8?B?VHFzcHdsbjcxVzZMYUhMdHJ6UE00K1Y5YWo0T0pOaURCdFRseEMyZ2o2N0pv?=
 =?utf-8?B?TWNjZXlCUVlUVVN1QWkyc0FhZ01LWkJHN3Q2UWNnb0F4UGIzME0yVHNXVzR3?=
 =?utf-8?B?MXlGZmE0dmxRMTY2SkFvMnNkMGwvbEk4VkpsZTNtWWwwQ1YzTitrSklpYjNL?=
 =?utf-8?B?VUFMb0E2a3pINHpHNEl3bHpLdUhtenljbzdTaXJOQzdLOEJjdTJmekd3dHcy?=
 =?utf-8?B?UjVIRm41WXRSMWNHODgyODBsU3NJMHQwV1AyZ2hjYjM1RUs1K2RrVkthN1Jv?=
 =?utf-8?B?VkVnRzFqUnBKdW9XVS9VRXV5Q0t6VTRaY1AxdWxsbXdyU051VEREM3VMckJU?=
 =?utf-8?B?WC9uRlpVbHFoOTNVbCtLVHZuSGhwRzU5dTZaUFBYSDI1MEpiZHRCRExzZHR4?=
 =?utf-8?B?NHVXazRydjB2ZDV3ZG5vQUlIcVJmWWx1dVByZllIcTVGM0kxUEFzVm5zZDl0?=
 =?utf-8?B?Kzk1cFpseE5uNWZLelZRd0RDVkZuVmVicVBVSmp6SXhoRm5EdUQ5M0ZYL2tG?=
 =?utf-8?B?dUwrbnBhSzR2OTJDTVJlQlg2emcvVU5qSldGVXorV2o1bnNWa3VUR2J3U0V1?=
 =?utf-8?B?Q3I0clpSZW5ENmtuMnlpdHpvRmt3WEFMY3Qvc2VHMFVYWHk1dmR5UUpCa0wr?=
 =?utf-8?B?TUhxUVB3bkpzYWdQRTEvTzdMd0FudE8yVld6TlNLRkkzbHNhbVNlYlZDL3NX?=
 =?utf-8?B?dDJkQjdpTHIzWnh5MXZESzRpay90WGFUd0V6bC9NQzNyUHBab085My81SzJF?=
 =?utf-8?B?cmhDcm9TbXZQZmM3RTBTOEtERjhjdVZ3Q3JTeEdacDdiNXNoK28rbGt6dXcy?=
 =?utf-8?B?KzJ0a2Fha3NpUGgwOTZZNE55Vk9pRkJCYUl2Y0FpMUZOZWFCanBIZ2F6cVNL?=
 =?utf-8?B?SUpkc01SNHkyaDR6b3p5aGh5UEV6VDNwZmNuSWd1cUhvV3ZjbW5jQmVMcjhv?=
 =?utf-8?B?UU1nV0FGUTJMTUdSTHcvTGxybTRlbmczemdBakdva3V1WHhQK0llT2RTME1E?=
 =?utf-8?B?SXNCNkxITFB6TnJJdXBOeXBHVFk4TnlCMTZweFF4UVRqWU5YVDF3ZmRNS3Ja?=
 =?utf-8?B?TGFWWEo3S3FET2hRU0FSZEJkcFNyaDlobEdFYitrT0tjQW00WjdxU0FWQUdv?=
 =?utf-8?B?cXpPU3pxYTVxWW8wcVBrZ25yaFpyZzEzSFNIV1JiRDlWckFaL2lnNmdXcndq?=
 =?utf-8?B?bkFtaWNtZDFZeHdka3ZQNmZjTDlVQ1dPQXk2SW1HRU9obmM0ejVnK1gxVGtW?=
 =?utf-8?B?NjBhUGlXUml6TWdEQ3dQVEVNdy9tZTZ3aGd5Wi9tdXRqUkpqbE5SZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 310099c8-d1a4-43de-1f8a-08df579058db
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:09:19.1160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2bMftK4plPubdDFYQrQZnp7YFbUjhIHMnz+bCgJT+59xsgFrzKDOz9B4+YyD1A9L
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4351

On 12/11/2026 5:38 PM, Shubhrajyoti Datta wrote:
> Add bounds checks on the firmware-supplied offset, length and
> total length before rpmsg_cb() uses them to index mc_priv->regs[]. It also
> requires the offset to match the data accumulated so far in a split
> message, and discards the whole message when validation fails.
> 
> Reject messages shorter than the fixed-size header fields
> (ERROR_LEVEL, ERROR_ID, TOTAL_ERR_LENGTH, MSG_ERR_OFFSET,
> MSG_ERR_LENGTH) before any of them are read.
> 
> Reject messages shorter than cdx_dword size and check for the
> minimum size for DDR errors.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Thanks!


> ---
> 
> Changes in v5:
> Adapt to the variable change to dtype from dt
> return 0 on rpmsg_cb errors
> Add a typecast for the len check
> 
> Changes in v4:
> Reorder to 4/7.
> Check the received length against the RPMsg buffer (header and payload).
> Check offset + length against total.
> Treat offset 0 as the start of a new message and reset part_len, so
> one lost fragment does not cause the next valid message to be dropped.
> Check total for the CE/UE error IDs and add MC5_ERR_ID_CE/UE defines.
> 
> Changes in v3:
> If it is a split message then discard both the messages
> 
> Changes in v2:
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> 
>   drivers/edac/versalnet_edac.c | 60 +++++++++++++++++++++++++++++++++--
>   1 file changed, 58 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 19a7163e6eba..f39fdbfbd720 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -64,6 +64,8 @@
>   #define NUM_CONTROLLERS			8
>   #define REGS_PER_CONTROLLER		19
>   #define ADEC_NUM			19
> +#define MC5_ERR_ID_CE			18
> +#define MC5_ERR_ID_UE			19
>   #define BUFFER_SZ			80
>   
>   #define XDDR5_BUS_WIDTH_64		0
> @@ -600,6 +602,49 @@ static const guid_t amd_versalnet_guid = GUID_INIT(0x82678888, 0xa556, 0x44f2,
>   						 0xb8, 0xb4, 0x45, 0x56, 0x2e,
>   						 0x8c, 0x5b, 0xec);
>   
> +static bool msg_is_valid(struct rpmsg_device *rpdev, struct mc_priv *mc_priv,
> +			 const u32 *result, int len)
> +{
> +	u32 total, length, offset, error_id, expected;
> +
> +	if (len < ERROR_DATA * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message shorter than header: %d bytes\n",
> +				     len);
> +		return false;
> +	}
> +
> +	total    = result[TOTAL_ERR_LENGTH];
> +	length   = result[MSG_ERR_LENGTH];
> +	offset   = result[MSG_ERR_OFFSET];
> +	error_id = result[ERROR_ID];
> +
> +	if (!offset)
> +		mc_priv->part_len = 0;
> +
> +	if (length > REG_MAX || offset > REG_MAX - length ||
> +	    offset + length > total || total > REG_MAX ||
> +	    offset != mc_priv->part_len ||
> +	    len < (ERROR_DATA + length) * sizeof(u32)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting message: offset %u length %u total %u len %d\n",
> +				     offset, length, total, len);
> +		return false;
> +	}
> +
> +	if (error_id == MC5_ERR_ID_CE || error_id == MC5_ERR_ID_UE) {
> +		expected = mc_priv->num_ctrl * REGS_PER_CONTROLLER;
> +		if (total < expected) {
> +			dev_warn_ratelimited(&rpdev->dev,
> +					     "Rejecting short report for error ID %u: %u registers, expected %u\n",
> +					     error_id, total, expected);
> +			return false;
> +		}
> +	}
> +
> +	return true;
> +}
> +
>   static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		    int len, void *priv, u32 src)
>   {
> @@ -618,11 +663,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   		return 0;
>   	}
>   
> +	if (len < (int)sizeof(struct cdx_dword)) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Message too short (%d bytes)\n", len);
> +		return 0;
> +	}
> +
>   	if (*(u8 *)data == MCDI_RESPONSE) {
>   		cdx_mcdi_process_cmd(mc_priv->mcdi, (struct cdx_dword *)data, len);
>   		return 0;
>   	}
>   
> +	if (!msg_is_valid(rpdev, mc_priv, result, len)) {
> +		mc_priv->part_len = 0;
> +		return 0;
> +	}
> +
>   	sec_sev = result[ERROR_LEVEL];
>   	error_id = result[ERROR_ID];
>   	length = result[MSG_ERR_LENGTH];
> @@ -663,7 +719,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	case 16:	err_str = "HNICX Correctable error"; break;
>   	case 17:	err_str = "HNICX Non-Correctable error"; break;
>   
> -	case 18:
> +	case MC5_ERR_ID_CE:
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_CE;
> @@ -674,7 +730,7 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   			}
>   		}
>   		return 0;
> -	case 19:
> +	case MC5_ERR_ID_UE:
>   		p = &mc_priv->stat;
>   		memset(p, 0, sizeof(struct ecc_status));
>   		p->error_type = MC5_ERR_TYPE_UE;

