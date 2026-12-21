Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854724;
	b=IyGzi29hQdKbDvXPSf/GVoHg0ygGyRab/1eGc7243TpGhL5/rriztLTms8T1dp7DbKYs
	 pdmK/JiIPmrzereef+M84xhqjiB9vpAlMVDK4VbkxVMceFqKsDXHxMMVwvg8iv5lewjmi
	 x5m9UxVxVVMHQSKN056iaffK2M0dWrgoFlPpfDQhEC/PzEFuXnQ434aGY+OmQUVG4Gj3N
	 bUdxJLoG8TdWM/ZZyaefWw1DnyCH0R5D8bMoacimCNXP7qez6hcGvVYd8+IKP44JClYxT
	 FRiDtFnAN7ImrwAtoAwM+JYibKhVULaFux2tU7zTunrmzLN0AZRrUjLACEGuovDfGAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854724;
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
	bh=2e7vMIDWMIMhhaog/nsIduFRwhpZ1YL/H/kHM55aCnA=;
	b=fwBEwOX7OUynneP+i1X2tOzGIwbeYCzb9jrv/4dCbWfgokLIgjtPEcYt+cWsFnd/Qcgz
	 xZ+w5CYUNigC2ERlCCbDcX9wZ2k531WkEipXouk7YRtmym2ji78zngb86U8dV9bNV6HlR
	 qpGa0se+Hp1bCehTzoT5SCiBpiI5Ii7DZppQ6WngE5pl1RJvVjKpaZr8HlkGHfzEOZX5H
	 fxNYC6Gqi00yx+jqYs/fmJUinxcCiWjqwk2CCKWsGH5TMUNlIJgNU5YiGNx3dnKiSh935
	 0jzkL5LjQv4WEpYoLdRTiF3eR0eyZQmB5eB4MYwuM6l/xy/7lA241BhevfbCjmuiRdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Nt1n7RPT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.6
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012006.outbound.protection.outlook.com [40.107.209.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA247606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA247606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Nt1n7RPT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t5kIMmau9Bgb9N+Crdj/YQRMaCQhD0Z+i+78IwGGvXiarmFV4k3F8rpPRmG/oQAbdpEqdw2piFt21QYOKKTLV+3r65wqrHk2R1s/LvnwmW2YJS+dXjTXeC/B8PqSqnQ3oyAwP/y777Xa7Jw1SytX679H6RZ0M65v6bnRiVjDwtZK+I1efLtzBWMMlcppVELkKJcC7aGi9SNamZrPFbjbcJ70kz/QI5vnkNDtyTP+J7W/NivBCaSX1SLN/7HugnIs1IRAyC4vtWRja6Ob+r7yeEjZSnHjfclSObNhWcLhxVli69wO6w2mvGamsidJF4vvB/kcSQYiizgZseAQZii/2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2e7vMIDWMIMhhaog/nsIduFRwhpZ1YL/H/kHM55aCnA=;
 b=CCSLbJWeg3yG4T4A57T+LQfgztat9S8M52GZ+Xd1d+EJSkoPoJlMw+BfmX1r/K4rbtfTGmtwwLU7lx0PcZ/7KZu7EatZrKktTcvqqaHbABb1KC4EsZPFIQWAxmokwj6yHrlCfnH5BPwvsjLlInpieSwikuK0KfrWs2EScvGWLpbQuEQpLNtcOO7rcfRmYpmCSkessCeDNKYWcnRxLV+9xro2mcfF/uYJ1/Q0hgMnguGPlAHWxPL7x91M89vGMNdntfWN4bM3zg9vD5wiKU0jsy+7U81MGl3wUNRff3lSoDFqdyixQSIow5GSaU3O1nt2LCOQ8QAVyj3EcOuBZmsdoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2e7vMIDWMIMhhaog/nsIduFRwhpZ1YL/H/kHM55aCnA=;
 b=Nt1n7RPTd9RuEnF+XepYQIjdTRoSqittOLKocmpRwS9HHgZiKbLm5PefH4kBkTNM/WVyATHgisutDSaZio72pIIHEkGR5EIoV8ZdJ0saqcPKL9fvnQ8QMic2JeiuQtEulHZcF1CoqzLPXqozqJpN3lBrkT2vvcotjmFd0h++9lA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com (2603:10b6:a03:449::13)
 by SA0PR12MB7477.namprd12.prod.outlook.com (2603:10b6:806:24b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 12:05:17 +0000
Received: from SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69]) by SJ0PR12MB6942.namprd12.prod.outlook.com
 ([fe80::20d8:2aab:1836:8d69%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 12:05:17 +0000
Message-ID: <24d8f115-9547-47c1-86ee-59669f24c853@amd.com>
Date: Mon, 21 Dec 2026 17:35:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 1/2] i3c: master: amd: Add support for in-band
 interrupts
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
 linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com,
 Shubham Patil <shubhamsanjay.patil@amd.com>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
 <20261217114818.3323126-2-shubhamsanjay.patil@amd.com>
 <ayQXKh1lKDpzc-2n@lizhi-Precision-Tower-5810>
Content-Language: en-US
From: "Patil, Shubham Sanjay" <shubpati@amd.com>
In-Reply-To: <ayQXKh1lKDpzc-2n@lizhi-Precision-Tower-5810>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0030.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:17a::14) To SJ0PR12MB6942.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ0PR12MB6942:EE_|SA0PR12MB7477:EE_
X-MS-Office365-Filtering-Correlation-Id: c5e1e890-2850-4f24-d414-08df5f5aad96
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|261009221227099003|261021123027099003|261009223027099003|261009220027099003|261021121427099003|261009221727099003|261009223327099003|10067099003|3023799007|261022075727099003|261022105027099003|261022113327099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|11063799006|4143699003|56012099006|6133799003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	6f2QWR/xBy9ORuJV8rJtiD4d2mg5roRs1OTPWUXxVVxDTACaujiMYgK9xkRyc/9JudDRggX/+Dsjhy+RBclj8orVRLpkRn5F8SyR5vEZUxRiyJVU/dZL4stm9en0vUw3HhKcB2mccoi87DU1q++x6UcirjebcMVwUaCdA7x8K32p05GcMTbIs8gss2fCB5oayjd2ljC7Q8cSnTQhwkku67cusUmnGUR62mAWLZwsfgT/8JeP1tCrIAIxGBvkj1Q0qRIwqZnqY7SbQhQbyva9WBIRR6siqgQxU5T1U3inMsZEsNJe34XZMo+fRskMkPFokbL/a6klSHt+0K+czJiXZbvDnmCE/YSLG7gh2JicQkYOQoT+4DoKunPP/KxDmQfwP/YxsgkG0reeHRwwSTM5tg5STqW2eAxWCDEolVAZpGMA7zdhX2umAtDOyql8uT03T7cc1kgvoPfUcehUZQyh4v27Lh1DyirnYTMnKaR23FStYXwj8DJiXggVe9JtmV7GAR9Ud65/UBDxpRHq+0Ej6FNXvODDQ4ZcqilU9Z12Yhik9KvI0P2h2T1r/2cFunyM8MJ2g/RJM4GFyqUlyNU4XcoH2Ck3+CiLr/oavMQ1hda3f/JQLIdKS/jIYqWp76GtJGP2c7dI2Dd21iBAZOl9YL5xv/JO5GErTASRUNlktbs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR12MB6942.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261009221227099003)(261021123027099003)(261009223027099003)(261009220027099003)(261021121427099003)(261009221727099003)(261009223327099003)(10067099003)(3023799007)(261022075727099003)(261022105027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(6133799003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dTNrTVV0RW9aT04yRmVuNGJIaS9QRVVSTXpZNWN5TUM3YU0zTnd6em1SMWo1?=
 =?utf-8?B?UTJIZHpSQjBFR1V4Vkdva1BPUDlmR29iY1FRbEVnMy9QZkNuOS9CdG9oMXh0?=
 =?utf-8?B?NFJwWDNxdEFSYmV0ZE1zcnlDUWZ2Y2F0bzNhSWZUSVdGQWJESU1qYWhVeUV2?=
 =?utf-8?B?Z3JvZERZV3YrQm1vOUpLZzFRSGkrRzdzYjNFQzk0SFNITjJOeStuTmZNUzMy?=
 =?utf-8?B?aGJFTU9hYndsN0hRQUlWTWlvN2NERlFQeXZQUE0wdm1OYzA1NTB2VndiMUhO?=
 =?utf-8?B?dFFMSVZBWVA2UWVqaHc3Qmw2TzN2aWRZRlp6Mk5NVTEvYjIwdkZYYTFqb3Ry?=
 =?utf-8?B?b2l1Q3NVQnFDQ3dNWFp0cFFubUdIVjRubVBUSUFNYzc0UEw1U01hRFhPQ3Jy?=
 =?utf-8?B?RFQ1c2l4NGhZUnhTWkhZUktOblBnVEc0c2E5Q1BZRWk5UERkcytYWEllL3BK?=
 =?utf-8?B?SStZLyt5ZVNHZUVKQTVTdWdGaTVqd3U1RjZxTStteEJPKy9HQWhwZS9mL2Np?=
 =?utf-8?B?VkFHa09JQ1pKMk5ZcmtpRjU2UXBIbjRlUjNkZGltVDVzVWwvSGJ6emR3ZnBa?=
 =?utf-8?B?emJ4a2pnbUpuYkNMeHRRQXU0bFVJck5XUFEvRDIwT3BJb2h0QWRxbUN1QnBa?=
 =?utf-8?B?bXJ4V0w5dk5ENTRLdCtySC9yZUxiR2FaSmY5Q2pzdVpOdFN1Zzl3Rk5GSDlp?=
 =?utf-8?B?VnVuVmx6Ui9zbDAwNHFidzE5R25MOUN0U2RhOEFKOXR4TDU2QzJVVjhjTG9F?=
 =?utf-8?B?WGQwUU1uWlZJaDZ6V3BsU3dpdGdwcHA2UEhGclNJS3Y0Q0dnR2hTZGkwb3h1?=
 =?utf-8?B?QjZQWUxBSFJJdXNldWJXWHBibEl4WTV6Nmlqa0dPTTc5a2R1R0NKNUxVV2dh?=
 =?utf-8?B?UXJzcUpsSityS2hiUkdsTko1WWhlUGtWaVUwdlZmUFhFM2lKeFpBR0ZvcFU5?=
 =?utf-8?B?dG1TUmNtTWozcjYvQjg0MFNvc2ltbWdwVkFiMVEzSkJURTJ0TGg4TWRMMSsw?=
 =?utf-8?B?S0c2N0ZDZDg0bzZpZlpGQ1Y2U3NpNktzWTIxOWdvQys2enBOZFhLVVROTWl3?=
 =?utf-8?B?N0V6Q0xUWFYxVTl1a1RWVTdob0JZOHB2bXVVMC93aGVxaGNtc3BRRzBLK1B6?=
 =?utf-8?B?VnNLanhGbURSL2ZsUTNiUkJXdkhVMmVxT3JTTmRuSTYwam1OeUVyMWhFUEFq?=
 =?utf-8?B?K0hYNnExREFKNFNDN1BqTTVNdGtrUllkRVRiR3dhMHJUZTZFNzRHQXIrbjcz?=
 =?utf-8?B?VktRbWZZdG1aUzY2RkVVRHN2WWFCVXNLKzhHN1RwQkxpNVhzcG9zOU9zTVAz?=
 =?utf-8?B?VVdNcWRUaS8rRDNBY3MxYkZwR3gvVEJjSjZBQnFFb3BXV3FHK0NIUEZFMXRU?=
 =?utf-8?B?bFdIemZSUmQyTnRGZ0FiQUR5VjFyYktTMHFyeGlucEVrMGJOaDlyQzFuSjF6?=
 =?utf-8?B?SFhWOUZ2UU1iT01Eajk1UEpRdmNUVEt6R1ZnalFvcXhmREVzbWNKK3hHRzdk?=
 =?utf-8?B?cnBaSThyK2wrU0t2bS90Q0tUVHRuNWowTFVSR2NhNDlxemtxaFNPMzJ3ektT?=
 =?utf-8?B?QU9lQ1BiN1R0M1VrOGdDUE90OW9oMkNVOEVPZThQbUxpVnNMTkUzYTNqWW9t?=
 =?utf-8?B?UDhDNDJRcXYxdkpaV3Rld3gwcVpRcm5xYmxKb3c4OTdWV0diQ2lXS2NsVDJz?=
 =?utf-8?B?NW8xSWMrek0yR1cxYzVUWUJOaXZ6M3FFNWxaM1Y4dmZ0L0lVMFA1dTVYNTRv?=
 =?utf-8?B?WWUwVjA1ZVlOdWJ3QUtUVklTYit0eHdoTTRaTXhXYWY5UUR6VFp3N3BFMEx1?=
 =?utf-8?B?WDNobjl0ZWRiMWxxckZNVWpINkFpQWtyTk1NL0JQaVl2VE1EQnFXTFNqYjJE?=
 =?utf-8?B?Wk5nQVpBUkdPZWgzL00wRm9ZdXp6YklIeVpOYU1pZ094aFBLY2NnMldFV1pu?=
 =?utf-8?B?c25mL0doMDJaRVk2TEltQXVFcU1ZMWpReXhHR2VTRkNLOGMxSTI3S2hNRmx1?=
 =?utf-8?B?WjgvUkRpeTBCU1ljOWh5WDM4d3pqZlNFOUowU0VqQm5PMHBUTkRmQjMvWEcx?=
 =?utf-8?B?VEliWnBmeXF1Q1lxV3FXbm55alBPUEoxVzl5T2FHbk80bzhXK3dqbFZwSHFS?=
 =?utf-8?B?LytBcm1UWjdIY2tQZnRteDEzTzBrbS9RS29meHUxYm5FcHY5Q1A3dTNncmlj?=
 =?utf-8?B?LzFLY2lGMEcvVEV4eFJNNUd3OHdjQUh5Wnpkc1JobEpyK2NJWVRnY0dJSUgy?=
 =?utf-8?B?a1BPQTNRRGNySUQwWVVTcjAwUWdRZGlKUldmSUJzNWVUWUFLVFArWm56Z0dB?=
 =?utf-8?B?M1JRbnlQcENDbHBFOElJTW44VytKZFlMWkZvbEUwNlA1cE1NT05Ydz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5e1e890-2850-4f24-d414-08df5f5aad96
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR12MB6942.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 12:05:17.7233
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SZP/6LE147Zpud30jZPtDTswk/hXhrxzRoCERdXABR8jyTfGdAhHKn/1ulzo9rr/q171pb1w+1/igbzy6qJD/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB7477

Hi Frank, see my comments below and one query

On 12/17/2026 10:38 PM, Frank Li wrote:
> Caution: This message originated from an External Source. Use proper caution when opening attachments, clicking links, or responding.
> 
> 
> On Thu, Dec 17, 2026 at 05:18:17PM +0530, Shubham Patil wrote:
>> IBIs are reported through the optional controller interrupt. When an
>> interrupt is described, request it and check whether the controller
>> supports IBI.
>>
>> The IBI ACK-enable bit is writable only when IBI support is enabled in
>> the hardware design; otherwise it reads back as 0. With the core
>> disabled, write this bit, read it back, and clear the control register.
>> Register IBI callbacks only when the bit reads back as 1. Otherwise,
>> leave them unset and keep using polling mode.
>>
>> The IBI ACK enable is controller-wide, so arm it when the first target
>> enables IBIs and disarm it when the last target disables them. When IBI
>> is supported, enable the falling-edge IBI completion interrupt to
>> recover from NACKed requests.
>>
>> IBIs share the response and read FIFOs with normal transfers and use
>> the reserved TID 0x0F. Hold off IBI ACKs during transfers, wait for an
>> active IBI to complete, and recover the controller if the wait times
>> out. Demultiplex responses by TID so an IBI queued ahead of a transfer
>> is passed to the IBI path.
>>
>> Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
>> ---
> 
> Please check sashiko review result also.

sure.

> 
>>   struct xi3c_master {
>>        struct i3c_master_controller base;
>> @@ -170,10 +210,34 @@ struct xi3c_master {
>>        void __iomem *membase;
>>        struct clk *pclk;
>>        struct mutex lock; /* serializes transfers and CCC submission */
>> +     spinlock_t reg_lock;
> 
> All lock need comments, checkpatch should report it.

Will address this in next version

> 
>>        struct {
>>                u8 addrs[XI3C_MAX_DEVS];
>>                u8 index;
>>        } daa;
>> +     bool xfer_resp_valid;
>> +     u32 xfer_resp;
>> +     int irq;
>> +     struct i3c_master_controller_ops ops;
>> +     struct {
>> +             spinlock_t lock; /* protects slots[] against the IBI handler */
>> +             struct i3c_dev_desc *slots[XI3C_MAX_DEVS];
>> +             unsigned int enabled_count;
>> +             bool suppressed;
>> +     } ibi;
>> +};
>> +
>> +/**
>> + * struct xi3c_i3c_dev_data - Per-device controller state.
>> + * @ibi_pool: Generic IBI slot pool backing this device's IBIs.
>> + * @ibi_slot: Index into &xi3c_master.ibi.slots.
>> + * @ibi_enabled: True while this device is counted in
>> + *            &xi3c_master.ibi.enabled_count.
>> + */
>> +struct xi3c_i3c_dev_data {
>> +     struct i3c_generic_ibi_pool *ibi_pool;
>> +     s16 ibi_slot;
>> +     bool ibi_enabled;
>>   };
>>
>>   static inline struct xi3c_master *
>> @@ -206,23 +270,93 @@ static inline bool xi3c_is_resp_available(struct xi3c_master *master)
>>                         ioread32(master->membase + XI3C_SR_OFFSET));
>>   }
>>
>> +static inline u16 xi3c_resp_fifo_level(struct xi3c_master *master)
>> +{
>> +     return FIELD_GET(XI3C_RESP_FIFO_LEVEL_MASK,
>> +                      ioread32(master->membase + XI3C_FIFO_LVL_STATUS_1_OFFSET));
>> +}
>> +
>> +/*
>> + * Discard an unconsumed IBI payload from the RX FIFO, keeping the FIFO
>> + * aligned for the next transfer.
>> + */
>> +static void xi3c_master_drain_ibi_fifo(struct xi3c_master *master, u16 len)
>> +{
>> +     unsigned int words = DIV_ROUND_UP(len, XI3C_WORD_LEN);
>> +
>> +     while (words--) {
>> +             if (!(ioread32(master->membase + XI3C_SR_OFFSET) &
>> +                   XI3C_RD_FIFO_NOT_EMPTY_MASK))
>> +                     break;
>> +             ioread32(master->membase + XI3C_RD_FIFO_OFFSET);
>> +     }
>> +}
>> +
>> +static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da);
> 
> 
> adjust order to avoid forward declear.

Okay

>> +
>> +/*
>> + * Claim the response for the transfer in flight into @master->xfer_resp.
>> + *
>> + * The response and read FIFOs are shared with IBIs. A transfer stops the
>> + * controller from ACKing new IBIs, but one ACKed just before that takes effect
>> + * still queues its response word and its payload ahead of ours. Deliver such
>> + * an IBI here rather than leaving it in the FIFOs, so a transfer cannot
>> + * mistake the IBI's response code and byte count for its own, nor the IBI's
>> + * payload for read data, and the event still reaches its device.
>> + */
>> +static bool xi3c_master_claim_xfer_resp(struct xi3c_master *master)
>> +{
>> +     u32 resp;
>> +     u8 da;
>> +
>> +     if (master->xfer_resp_valid)
>> +             return true;
>> +
>> +     while (xi3c_is_resp_available(master)) {
>> +             da = FIELD_GET(XI3C_ADDR_MASK,
>> +                            ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET));
>> +
>> +             resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
>> +
>> +             if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
>> +                     master->xfer_resp = resp;
>> +                     master->xfer_resp_valid = true;
>> +                     return true;
>> +             }
>> +
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI from 0x%02x raced with transfer\n", da);
>> +
>> +             /*
>> +              * Clear this event before processing the IBI so a later IBI
>> +              * completion stays latched for the IRQ handler.
>> +              */
>> +             iowrite32(XI3C_INTR_IBI_MASK,
>> +                       master->membase + XI3C_INTR_STATUS_OFFSET);
>> +
>> +             xi3c_master_process_ibi(master, resp, da);
>> +     }
>> +
>> +     return false;
>> +}
>> +
>>   static int xi3c_get_response(struct xi3c_master *master, struct xi3c_cmd *cmd)
>>   {
>>        u32 response_data;
>> -     u32 resp_reg;
>> +     bool available;
>>        u8 code;
>>        int ret;
>>
>> -     ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET,
>> -                              resp_reg,
>> -                              resp_reg & XI3C_SR_RESP_NOT_EMPTY_MASK,
>> -                              XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US);
>> +     ret = read_poll_timeout(xi3c_master_claim_xfer_resp, available, available,
>> +                             XI3C_POLL_INTERVAL_US, XI3C_RESP_TIMEOUT_US,
>> +                             false, master);
>>        if (ret) {
>>                dev_err(master->dev, "XI3C response timeout\n");
>>                return ret;
>>        }
>>
>> -     response_data = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
>> +     response_data = master->xfer_resp;
>> +     master->xfer_resp_valid = false;
>>        code = FIELD_GET(XI3C_RESP_CODE_MASK, response_data);
>>
>>        switch (code) {
>> @@ -331,10 +465,28 @@ static inline void xi3c_master_disable(struct xi3c_master *master)
>>
>>   static inline void xi3c_master_resume(struct xi3c_master *master)
>>   {
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>>        iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) |
>>                  XI3C_CR_RESUME_MASK, master->membase + XI3C_CR_OFFSET);
>>   }
>>
>> +static void xi3c_master_suppress_ibi_for_xfer(struct xi3c_master *master,
>> +                                           bool suppress)
>> +{
>> +     u32 cr;
>> +
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>> +
>> +     master->ibi.suppressed = suppress;
>> +
>> +     cr = ioread32(master->membase + XI3C_CR_OFFSET);
>> +     if (suppress || !master->ibi.enabled_count)
>> +             cr &= ~XI3C_CR_IBI_MASK;
>> +     else
>> +             cr |= XI3C_CR_IBI_MASK;
>> +     iowrite32(cr, master->membase + XI3C_CR_OFFSET);
>> +}
>> +
>>   static void xi3c_master_reset_fifos(struct xi3c_master *master)
>>   {
>>        u32 data;
>> @@ -356,6 +508,12 @@ static void xi3c_master_reset_fifos(struct xi3c_master *master)
>>
>>   static inline void xi3c_master_init(struct xi3c_master *master)
>>   {
>> +     /* Mask all interrupt sources and clear any stale latched events. */
>> +     iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
>> +     iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
>> +     iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
>> +               master->membase + XI3C_INTR_STATUS_OFFSET);
>> +
>>        /* Reset fifos */
>>        xi3c_master_reset_fifos(master);
>>
>> @@ -437,13 +595,10 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
>>                return ret;
>>        }
>>
>> -     if (!(status_reg & XI3C_RD_FIFO_NOT_EMPTY_MASK))
>> -             return 0;
>> -
>>        timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
>>
>>        /* Read data from rx fifo */
>> -     while (cmd->rx_len > 0 && !xi3c_is_resp_available(master)) {
>> +     while (cmd->rx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
>>                if (time_after(jiffies, timeout)) {
>>                        dev_err(master->dev, "XI3C read timeout\n");
>>                        return -EIO;
>> @@ -452,7 +607,7 @@ static int xi3c_master_read(struct xi3c_master *master, struct xi3c_cmd *cmd)
>>                usleep_range(XI3C_POLL_INTERVAL_US, 2 * XI3C_POLL_INTERVAL_US);
>>        }
>>
>> -     /* Read remaining data */
>> +     /* Read data queued before the response was claimed. */
>>        xi3c_master_rd_from_rx_fifo(master, cmd);
>>
>>        return 0;
>> @@ -503,7 +658,7 @@ static int xi3c_master_write(struct xi3c_master *master, struct xi3c_cmd *cmd)
>>
>>        timeout = jiffies + msecs_to_jiffies(XI3C_XFER_TIMEOUT_MS);
>>        /* Fill if any remaining data to tx fifo */
>> -     while (cmd->tx_len > 0 && !xi3c_is_resp_available(master)) {
>> +     while (cmd->tx_len > 0 && !xi3c_master_claim_xfer_resp(master)) {
>>                if (time_after(jiffies, timeout)) {
>>                        dev_err(master->dev, "XI3C write timeout\n");
>>                        return -EIO;
>> @@ -543,6 +698,51 @@ static int xi3c_master_xfer(struct xi3c_master *master, struct xi3c_cmd *cmd)
>>        return ret;
>>   }
>>
>> +static int xi3c_master_quiesce_ibi(struct xi3c_master *master)
>> +{
>> +     int ret = 0;
>> +     u32 sr;
>> +
>> +     if (!master->ops.request_ibi)
>> +             return 0;
>> +
>> +     /*
>> +      * IBIs share the response and read FIFOs with transfers: stop new
>> +      * IBIs, keep the IRQ handler out, and let an in-progress IBI finish.
>> +      */
>> +     xi3c_master_suppress_ibi_for_xfer(master, true);
>> +     disable_irq(master->irq);
> 
> do you need sync irq? maybe irq handle is running.

disable_irq() calls synchronize_irq() internally, so it waits for any 
running handler before returning. The subsequent XI3C_SR_IBI_STS_MASK 
poll waits for the controller to finish any IBI still in progress on the 
bus.

> 
>> +     ret = readl_poll_timeout(master->membase + XI3C_SR_OFFSET, sr,
>> +                              !(sr & XI3C_SR_IBI_STS_MASK),
>> +                              XI3C_POLL_INTERVAL_US,
>> +                              XI3C_RESP_TIMEOUT_US);
>> +     if (ret) {
>> +             dev_err(master->dev, "XI3C IBI completion timeout\n");
>> +             xi3c_master_reinit(master);
>> +     }
>> +
>> +     return ret;
>> +}
>> +
>> +static void xi3c_master_resume_ibi(struct xi3c_master *master)
>> +{
>> +     if (!master->ops.request_ibi)
>> +             return;
>> +
>> +     enable_irq(master->irq);
>> +     xi3c_master_suppress_ibi_for_xfer(master, false);
>> +}
>> +
>> +static void xi3c_master_reinit_quiesced(struct xi3c_master *master)
>> +{
>> +     guard(mutex)(&master->lock);
>> +
>> +     /* A failed IBI wait has already reinitialized the controller. */
>> +     if (!xi3c_master_quiesce_ibi(master))
>> +             xi3c_master_reinit(master);
>> +     xi3c_master_resume_ibi(master);
>> +}
>> +
>>   static int xi3c_master_common_xfer(struct xi3c_master *master,
>>                                   struct xi3c_xfer *xfer)
>>   {
>> @@ -551,18 +751,18 @@ static int xi3c_master_common_xfer(struct xi3c_master *master,
>>
>>        guard(mutex)(&master->lock);
>>
>> -     for (i = 0; i < xfer->ncmds; i++) {
>> +     ret = xi3c_master_quiesce_ibi(master);
> 
> I have some confuse, you check IBI here to check IBI happen at address
> arbitration phase?

xi3c_master_quiesce_ibi() runs before we submit any commands for the new 
transfer. The poll waits for an IBI already in progress to finish before 
we start using the shared FIFOs. Any queued IBI response is handled by 
xi3c_master_claim_xfer_resp().

> 
>> +
>> +     /* Skip all commands if the IBI wait failed; stop at the first failure. */
>> +     for (i = 0; !ret && i < xfer->ncmds; i++)
>>                ret = xi3c_master_xfer(master, &xfer->cmds[i]);
>> -             if (ret) {
>> -                     /* Count commands sent on the bus; the rest never ran */
>> -                     xfer->nissued = i + 1;
>> -                     return ret;
>> -             }
>> -     }
>>
>> -     xfer->nissued = xfer->ncmds;
>> +     xi3c_master_resume_ibi(master);
>>
>> -     return 0;
>> +     /* A failed command counts as issued; the rest never ran. */
>> +     xfer->nissued = i;
>> +
>> +     return ret;
>>   }
>>
>>   static int xi3c_master_do_daa(struct i3c_master_controller *m)
>> @@ -603,7 +803,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>>                /* NACK on ENTDAA broadcast means no devices to enumerate */
>>                if (daa_cmd->err == I3C_ERROR_M2)
>>                        ret = 0;
>> -             goto err_daa;
>> +             goto out;
>>        }
>>
>>        master->daa.index = 0;
>> @@ -617,7 +817,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>>                        dev_warn(master->dev,
>>                                 "DAA: reached %d devices, stopping enumeration\n",
>>                                 XI3C_MAX_DEVS);
>> -                     xi3c_master_reinit(master);
>> +                     xi3c_master_reinit_quiesced(master);
> 
> use seperate patch do this change.

sure, will add new patch (patch 2/3) in the next version.

> 
>>                        break;
>>                }
>>
>> @@ -625,7 +825,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>>                if (addr < 0) {
>>                        dev_warn(master->dev,
>>                                 "DAA: no free dynamic address, stopping enumeration\n");
>> -                     xi3c_master_reinit(master);
>> +                     xi3c_master_reinit_quiesced(master);
>>                        break;
>>                }
>>
>> @@ -652,7 +852,7 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>>                        break;
>>                }
>>                if (ret)
>> -                     goto err_daa;
>> +                     goto out;
>>
>>                master->daa.addrs[master->daa.index] = addr;
>>                last_addr = addr;
>> @@ -671,10 +871,6 @@ static int xi3c_master_do_daa(struct i3c_master_controller *m)
>>        }
>>
>>        ret = 0;
>> -     goto out;
>> -
>> -err_daa:
>> -     xi3c_master_reinit(master);
>>   out:
>>        kfree(pid_bufs);
>>        kfree(xfer);
>> @@ -997,6 +1193,8 @@ static int xi3c_clk_cfg(struct xi3c_master *master, unsigned long sclhz, u8 mode
>>        return 0;
>>   }
>>
>> +static void xi3c_master_bus_cleanup(struct i3c_master_controller *m);
>> +
>>   static int xi3c_master_bus_init(struct i3c_master_controller *m)
>>   {
>>        struct xi3c_master *master = to_xi3c_master(m);
>> @@ -1028,10 +1226,19 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
>>
>>        xi3c_master_init(master);
>>
>> +     /*
>> +      * Interrupt when an IBI completes (IBI_STS falls), ACKed or NACKed,
>> +      * so a NACK that parks the controller is resumed even when no device
>> +      * has IBIs enabled.
>> +      */
>> +     if (master->ops.request_ibi)
>> +             iowrite32(XI3C_INTR_IBI_MASK,
>> +                       master->membase + XI3C_INTR_FE_OFFSET);
>> +
>>        /* Get an address for the master. */
>>        ret = i3c_master_get_free_addr(m, 0);
>>        if (ret < 0)
>> -             return ret;
>> +             goto err_cleanup;
>>
>>        info.dyn_addr = ret;
>>
>> @@ -1045,16 +1252,367 @@ static int xi3c_master_bus_init(struct i3c_master_controller *m)
>>        info.bcr = FIELD_GET(XI3C_BCR_MASK, pid1_bcr_dcr);
>>        info.dcr = FIELD_GET(XI3C_DCR_MASK, pid1_bcr_dcr);
>>
>> -     return i3c_master_set_info(&master->base, &info);
>> +     ret = i3c_master_set_info(&master->base, &info);
>> +     if (ret)
>> +             goto err_cleanup;
>> +
>> +     return 0;
>> +
>> +err_cleanup:
>> +     xi3c_master_bus_cleanup(m);
>> +     return ret;
>>   }
>>
>>   static void xi3c_master_bus_cleanup(struct i3c_master_controller *m)
>>   {
>>        struct xi3c_master *master = to_xi3c_master(m);
>>
>> +     /*
>> +      * Disarm all interrupt sources and the IBI ACK so the controller can't
>> +      * assert once disabled; reset the refcount that tracks them.
>> +      */
>> +     scoped_guard(spinlock_irqsave, &master->reg_lock) {
>> +             iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
>> +             iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
>> +             iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) &
>> +                       ~XI3C_CR_IBI_MASK, master->membase + XI3C_CR_OFFSET);
>> +             master->ibi.enabled_count = 0;
>> +     }
> 
> use help function or call _init(), this already appear at many places.

Sure, will add something like below in next version

  static void xi3c_master_mask_and_clear_irqs(struct xi3c_master *master)
   {
           iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
           iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
           iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
                     master->membase + XI3C_INTR_STATUS_OFFSET);
  }

> 
>> +
>>        xi3c_master_disable(master);
>>   }
>>
>> +/*
>> + * Arm the controller-wide IBI ACK on the first device to enable IBIs.
>> + * Per-device SIR control is still done on the bus via ENEC/DISEC.
>> + */
>> +static void xi3c_master_ibi_arm(struct xi3c_master *master)
>> +{
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>> +
>> +     /*
>> +      * Only the first device sets IBI_EN. While a transfer runs, IBI_EN
>> +      * must stay clear; the transfer sets it when it finishes.
>> +      */
>> +     if (master->ibi.enabled_count++ || master->ibi.suppressed)
>> +             return;
>> +
>> +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) | XI3C_CR_IBI_MASK,
>> +               master->membase + XI3C_CR_OFFSET);
>> +}
>> +
>> +/* Disarm the controller-wide IBI ACK once the last device disables IBIs. */
>> +static void xi3c_master_ibi_disarm(struct xi3c_master *master)
>> +{
>> +     guard(spinlock_irqsave)(&master->reg_lock);
>> +
>> +     if (WARN_ON(!master->ibi.enabled_count))
>> +             return;
>> +
>> +     if (--master->ibi.enabled_count)
>> +             return;
>> +
>> +     iowrite32(ioread32(master->membase + XI3C_CR_OFFSET) & ~XI3C_CR_IBI_MASK,
>> +               master->membase + XI3C_CR_OFFSET);
>> +}
>> +
>> +static int xi3c_master_request_ibi(struct i3c_dev_desc *dev,
>> +                                const struct i3c_ibi_setup *req)
>> +{
>> +     struct i3c_master_controller *m = i3c_dev_get_master(dev);
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +     struct xi3c_i3c_dev_data *data;
>> +     unsigned long flags;
>> +     unsigned int i;
>> +
>> +     data = kzalloc_obj(*data, GFP_KERNEL);
> 
> Needn't GFP_KERNEL, it is default value
> 
> kzalloc_obj(*data)

Okay

> 
>> +     if (!data)
>> +             return -ENOMEM;
>> +
>> +     data->ibi_pool = i3c_generic_ibi_alloc_pool(dev, req);
>> +     if (IS_ERR(data->ibi_pool)) {
>> +             int ret = PTR_ERR(data->ibi_pool);
>> +
>> +             kfree(data);
>> +             return ret;
>> +     }
>> +
>> +     i3c_dev_set_master_data(dev, data);
>> +
>> +     /* One slot per possible 7-bit address, so a free one always exists. */
>> +     spin_lock_irqsave(&master->ibi.lock, flags);
>> +     for (i = 0; i < ARRAY_SIZE(master->ibi.slots); i++) {
>> +             if (!master->ibi.slots[i]) {
>> +                     data->ibi_slot = i;
>> +                     master->ibi.slots[i] = dev;
>> +                     break;
>> +             }
>> +     }
>> +     spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +
>> +     return 0;
>> +}
>> +
>> +static void xi3c_master_free_ibi(struct i3c_dev_desc *dev)
>> +{
>> +     struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
>> +     struct i3c_master_controller *m = i3c_dev_get_master(dev);
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +     unsigned long flags;
>> +     bool was_enabled;
>> +
>> +     spin_lock_irqsave(&master->ibi.lock, flags);
>> +     master->ibi.slots[data->ibi_slot] = NULL;
>> +     was_enabled = data->ibi_enabled;
>> +     data->ibi_enabled = false;
>> +     spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +
>> +     /*
>> +      * If the core frees this IBI without calling disable_ibi() first,
>> +      * undo its enable_ibi() count here.
>> +      */
>> +     if (was_enabled)
>> +             xi3c_master_ibi_disarm(master);
>> +
>> +     /*
>> +      * Clearing the slot above keeps the IBI handler from finding this
>> +      * device, but a handler already running may be copying a payload into
>> +      * the pool. Wait for it to finish before the pool is freed below.
>> +      */
>> +     synchronize_irq(master->irq);
>> +
>> +     i3c_generic_ibi_free_pool(data->ibi_pool);
>> +     i3c_dev_set_master_data(dev, NULL);
>> +     kfree(data);
>> +}
>> +
>> +static int xi3c_master_enable_ibi(struct i3c_dev_desc *dev)
>> +{
>> +     struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
>> +     struct i3c_master_controller *m = i3c_dev_get_master(dev);
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +     unsigned long flags;
>> +     u32 val;
>> +     int ret;
>> +
>> +     /*
>> +      * Program {DA, BCR} into the IBI SPRAM; the DA field self-selects the
>> +      * row, so a plain write keeps the entry fresh after DAA reassigns the
>> +      * address.
>> +      */
>> +     val = FIELD_PREP(XI3C_ADDR_MASK, dev->info.dyn_addr) |
>> +           FIELD_PREP(XI3C_TGT_BCR_MASK, dev->info.bcr);
>> +     iowrite32(val, master->membase + XI3C_TARGET_ADDR_BCR_OFFSET);
>> +
>> +     /* Arm the controller IBI path before allowing this device to SIR. */
>> +     xi3c_master_ibi_arm(master);
>> +
>> +     /* Accept IBIs that arrive as soon as ENEC completes. */
>> +     spin_lock_irqsave(&master->ibi.lock, flags);
>> +     data->ibi_enabled = true;
>> +     spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +
>> +     ret = i3c_master_enec_locked(m, dev->info.dyn_addr, I3C_CCC_EVENT_SIR);
>> +     if (ret) {
>> +             dev_err(master->dev, "IBI: ENEC failed addr 0x%02x (%d)\n",
>> +                     dev->info.dyn_addr, ret);
>> +             spin_lock_irqsave(&master->ibi.lock, flags);
>> +             data->ibi_enabled = false;
>> +             spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +             /* Finish any IBI queued before the flag was cleared. */
>> +             flush_workqueue(dev->ibi->wq);
>> +             xi3c_master_ibi_disarm(master);
>> +             return ret;
>> +     }
>> +
>> +     return 0;
>> +}
>> +
>> +static int xi3c_master_disable_ibi(struct i3c_dev_desc *dev)
>> +{
>> +     struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
>> +     struct i3c_master_controller *m = i3c_dev_get_master(dev);
>> +     struct xi3c_master *master = to_xi3c_master(m);
>> +     unsigned long flags;
>> +     bool was_enabled;
>> +     int ret;
>> +
>> +     /*
>> +      * Keep the controller armed if DISEC failed: the core still counts this
>> +      * device as enabled, and the target may still raise IBIs.
>> +      */
>> +     ret = i3c_master_disec_locked(m, dev->info.dyn_addr, I3C_CCC_EVENT_SIR);
>> +     if (ret)
>> +             return ret;
>> +
>> +     /* Clear ibi_enabled first so no new IBI is queued for this device. */
>> +     spin_lock_irqsave(&master->ibi.lock, flags);
>> +     was_enabled = data->ibi_enabled;
>> +     data->ibi_enabled = false;
>> +     spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +
>> +     if (was_enabled)
>> +             xi3c_master_ibi_disarm(master);
>> +
>> +     /*
>> +      * The core samples the pending IBI count as soon as this returns, so
>> +      * wait for an in-flight handler to queue its slot; otherwise the count
>> +      * reads zero and the pool is freed while the handler still holds it.
>> +      */
>> +     synchronize_irq(master->irq);
>> +
>> +     return 0;
>> +}
>> +
>> +static void xi3c_master_recycle_ibi_slot(struct i3c_dev_desc *dev,
>> +                                      struct i3c_ibi_slot *slot)
>> +{
>> +     struct xi3c_i3c_dev_data *data = i3c_dev_get_master_data(dev);
>> +
>> +     i3c_generic_ibi_recycle_slot(data->ibi_pool, slot);
>> +}
>> +
>> +/* Called only once the response FIFO is known to hold a response. */
>> +static void xi3c_master_handle_ibi(struct xi3c_master *master)
>> +{
>> +     u32 ibi_reg, resp;
>> +     u8 da, code;
>> +     u16 len;
>> +
>> +     ibi_reg = ioread32(master->membase + XI3C_IBI_TARGET_ADDR_OFFSET);
>> +     da = FIELD_GET(XI3C_ADDR_MASK, ibi_reg);
>> +
>> +     resp = ioread32(master->membase + XI3C_RESP_STATUS_FIFO_OFFSET);
>> +     code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
>> +     len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
>> +
>> +     /*
>> +      * TID 0x0F marks an IBI response. A transfer masks this interrupt and
>> +      * demuxes the response FIFO itself, so its response must never reach
>> +      * here; draining one would eat that transfer's read data.
>> +      */
>> +     if (FIELD_GET(XI3C_RESP_TID_MASK, resp) != XI3C_IBI_RESP_TID) {
>> +             WARN_ONCE(1, "XI3C: transfer response in IBI handler, dropping %u bytes\n",
>> +                       len);
>> +             xi3c_master_drain_ibi_fifo(master, len);
>> +             /* A non-success stray response parks the controller in STOP (PG439). */
>> +             if (code != XI3C_RESP_CODE_SUCCESS)
>> +                     xi3c_master_resume(master);
>> +             return;
>> +     }
>> +
>> +     xi3c_master_process_ibi(master, resp, da);
>> +}
>> +
>> +/*
>> + * Hand an IBI whose response word has already been taken from the response
>> + * FIFO to its device, consuming the payload that goes with it. Runs from the
>> + * IRQ handler, and from transfer context for an IBI the controller ACKed just
>> + * before the transfer suppressed them.
>> + */
>> +static void xi3c_master_process_ibi(struct xi3c_master *master, u32 resp, u8 da)
>> +{
>> +     struct xi3c_i3c_dev_data *data;
>> +     struct i3c_ibi_slot *slot;
>> +     struct i3c_dev_desc *dev;
>> +     unsigned long flags;
>> +     unsigned int id;
>> +     u8 code;
>> +     u16 len;
>> +
>> +     code = FIELD_GET(XI3C_RESP_CODE_MASK, resp);
>> +     len = FIELD_GET(XI3C_RESP_BYTES_MASK, resp);
>> +
>> +     /* An early-terminated payload (0x05) is valid; deliver it below. */
>> +     if (code != XI3C_RESP_CODE_SUCCESS &&
>> +         code != XI3C_RESP_CODE_READ_EARLY_TERM) {
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI: non-success code %u, dropping %u bytes\n",
>> +                                 code, len);
>> +             xi3c_master_drain_ibi_fifo(master, len);
>> +             xi3c_master_resume(master);
>> +             return;
>> +     }
>> +
>> +     spin_lock_irqsave(&master->ibi.lock, flags);
>> +
>> +     for (id = 0; id < ARRAY_SIZE(master->ibi.slots); id++)
>> +             if (master->ibi.slots[id] &&
>> +                 master->ibi.slots[id]->info.dyn_addr == da)
>> +                     break;
>> +
>> +     if (id == ARRAY_SIZE(master->ibi.slots)) {
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI: no registered device for addr 0x%02x\n",
>> +                                 da);
>> +             goto out;
>> +     }
>> +
>> +     dev = master->ibi.slots[id];
>> +     data = i3c_dev_get_master_data(dev);
>> +
>> +     if (!data->ibi_enabled) {
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI: disabled for addr 0x%02x\n", da);
>> +             goto out;
>> +     }
>> +
>> +     if (len > dev->ibi->max_payload_len) {
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI: payload %u > max %u for addr 0x%02x\n",
>> +                                 len, dev->ibi->max_payload_len, da);
>> +             goto out;
>> +     }
>> +
>> +     slot = i3c_generic_ibi_get_free_slot(data->ibi_pool);
>> +     if (!slot) {
>> +             dev_dbg_ratelimited(master->dev,
>> +                                 "IBI: no free pool slot for addr 0x%02x\n",
>> +                                 da);
>> +             goto out;
>> +     }
>> +
>> +     slot->len = 0;
>> +     if (len) {
>> +             xi3c_readl_fifo(master->membase + XI3C_RD_FIFO_OFFSET,
>> +                             slot->data, len);
>> +             slot->len = len;
>> +     }
>> +
>> +     i3c_master_queue_ibi(dev, slot);
> 
> suppose it should be last step.

When you say i3c_master_queue_ibi() should be the last step, do you mean 
issuing the controller resume first for an early-terminated IBI, then 
queueing it while still holding ibi.lock?

> 
>> +     len = 0;        /* payload consumed */
>> +out:
>> +     spin_unlock_irqrestore(&master->ibi.lock, flags);
>> +     xi3c_master_drain_ibi_fifo(master, len);
> 
> Does it need in spin lock, if another IBI issue, it may drain fifo when
> ibi read fifio.

The drain runs either in the IRQ handler or in the transfer path. The 
transfer path holds master->lock and calls disable_irq(), which waits 
for the IRQ handler to finish. That serializes FIFO access, so ibi.lock 
can stay scoped to IBI slot and delivery state.

> 
>> +
>> +     /* Early termination parks the controller in STOP (PG439). */
>> +     if (code == XI3C_RESP_CODE_READ_EARLY_TERM)
>> +             xi3c_master_resume(master);
>> +}
>> +
>> +static irqreturn_t xi3c_master_irq_handler(int irq, void *dev_id)
>> +{
>> +     struct xi3c_master *master = dev_id;
>> +     u32 status;
>> +
>> +     status = ioread32(master->membase + XI3C_INTR_STATUS_OFFSET);
>> +     if (!status)
>> +             return IRQ_NONE;
>> +
>> +     /* Write-1-to-clear the latched events before servicing them. */
>> +     iowrite32(status, master->membase + XI3C_INTR_STATUS_OFFSET);
>> +
>> +     /* Event latches once; drain the queued IBI responses (TID checked per entry). */
>> +     if (status & XI3C_INTR_IBI_MASK) {
>> +             u16 pending = xi3c_resp_fifo_level(master);
> 
> Is hardware already finish data transfer when software get irq? Some hardware
> raise irq when see SDA is low. Just make sure.
Yes,
I tested this on the AMD AXI I3C hardware with only the falling-edge IBI 
interrupt enabled. For an IBI carrying 01 02, IBI_STS was clear at the 
handler’s first FIFO check. The response FIFO already had one entry, the 
RX FIFO had one word, and the client received both bytes.

> 
> And some IBI have not data. So pending is 0.  So
> xi3c_master_handle_ibi() will never run

I also tested an IBI without payload. At the first check, the RX FIFO 
was empty, but the response FIFO contained one entry with TID=15, 
code=0, and bytes=0. Since pending counts response FIFO entries, it was 
1. xi3c_master_handle_ibi() ran and the client received the zero-payload 
notification.

[  138.460351] i3c_client_test 0-55800000000: IBI #1 received, payload 0 
byte(s):

[  138.460367] axi-i3c-master 80000000.axi_i3c: IBI IRQ: event=00000080 
ibi_active=0 pending=1 rx_words=0 re=00000000 fe=00000080

> 
>> +
>> +             while (pending-- && xi3c_is_resp_available(master))
>> +                     xi3c_master_handle_ibi(master);
>> +     }
>> +
>> +     return IRQ_HANDLED;
>> +}
>> +
>>   static const struct i3c_master_controller_ops xi3c_master_ops = {
>>        .bus_init = xi3c_master_bus_init,
>>        .bus_cleanup = xi3c_master_bus_cleanup,
>> @@ -1065,9 +1623,21 @@ static const struct i3c_master_controller_ops xi3c_master_ops = {
>>        .i2c_xfers = xi3c_master_i2c_xfers,
>>   };
>>
>> +static void xi3c_master_init_event_ops(struct xi3c_master *master, u32 caps)
>> +{
>> +     if (caps & XI3C_CR_IBI_MASK) {
>> +             master->ops.request_ibi = xi3c_master_request_ibi;
>> +             master->ops.free_ibi = xi3c_master_free_ibi;
>> +             master->ops.enable_ibi = xi3c_master_enable_ibi;
>> +             master->ops.disable_ibi = xi3c_master_disable_ibi;
>> +             master->ops.recycle_ibi_slot = xi3c_master_recycle_ibi_slot;
>> +     }
>> +}
>> +
>>   static int xi3c_master_probe(struct platform_device *pdev)
>>   {
>>        struct xi3c_master *master;
>> +     u32 caps;
>>        int ret;
>>
>>        master = devm_kzalloc(&pdev->dev, sizeof(*master), GFP_KERNEL);
>> @@ -1090,10 +1660,49 @@ static int xi3c_master_probe(struct platform_device *pdev)
>>        if (ret)
>>                return ret;
>>
>> +     master->ops = xi3c_master_ops;
>> +
>> +     spin_lock_init(&master->ibi.lock);
>> +     spin_lock_init(&master->reg_lock);
>> +
>> +     /*
>> +      * Event callbacks require an IRQ and writable ACK-enable bits.
>> +      * Without an IRQ, the controller uses polling for transfers.
>> +      */
>> +     master->irq = platform_get_irq_optional(pdev, 0);
>> +     if (master->irq == -ENXIO) {
>> +             master->irq = 0;
>> +     } else if (master->irq < 0) {
>> +             return dev_err_probe(master->dev, master->irq,
>> +                                  "Failed to get IRQ\n");
>> +     } else {
>> +             /* Mask all interrupt sources before requesting the IRQ. */
>> +             iowrite32(0, master->membase + XI3C_INTR_RE_OFFSET);
>> +             iowrite32(0, master->membase + XI3C_INTR_FE_OFFSET);
>> +             iowrite32(ioread32(master->membase + XI3C_INTR_STATUS_OFFSET),
>> +                       master->membase + XI3C_INTR_STATUS_OFFSET);
> 
> xi3c_master_init() already do similar things.

As i mentioned helper above, will use new helper

> 
>> +
>> +             ret = devm_request_irq(master->dev, master->irq,
>> +                                    xi3c_master_irq_handler, 0,
>> +                                    dev_name(master->dev), master);
> 
> Generally, request irq after i3c_master_register(), otherwise, tear down
> freeirq is after i3c_master_unregister(). If suspicious irq happen, interrupt
> handle may call i3c function cause use after free.
> 
> Recently, there are many patch to cleanup these, suppose sashiko already
> report similar issue.

Sure, will take this

> 
>> +             if (ret)
>> +                     return dev_err_probe(master->dev, ret,
>> +                                          "Failed to request IRQ\n");
>> +
>> +             /* With the core disabled, read back which ACK bits exist. */
>> +             iowrite32(XI3C_CR_IBI_MASK,
>> +                       master->membase + XI3C_CR_OFFSET);
>> +             caps = ioread32(master->membase + XI3C_CR_OFFSET);
>> +             iowrite32(0, master->membase + XI3C_CR_OFFSET);
> 
> is it one kind of error? you declear irq, but hardware don't support. Maybe
> emit a warning/error message.

Will add a warning msg here

Thanks,
Shubham

> 
>> +
>> +             dev_dbg(master->dev, "Event capabilities: CR=%08x\n", caps);
>> +             xi3c_master_init_event_ops(master, caps);
>> +     }
>> +
>>        platform_set_drvdata(pdev, master);
>>
>> -     return i3c_master_register(&master->base, master->dev,
>> -                                &xi3c_master_ops, false);
>> +     return i3c_master_register(&master->base, master->dev, &master->ops,
>> +                                false);
>>   }
>>
>>   static void xi3c_master_remove(struct platform_device *pdev)
>> --
>> 2.34.1
>>

