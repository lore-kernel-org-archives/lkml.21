Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796018728;
	b=acJ4nAh/YB/g8L05pl7XNtkA9a2ZE3dUs2UlyZEXhfEY+wrzWPOASALcGLA2bhQHGOW+
	 tYyP+lYDqVjIgaraT2zew8WDx9nbpHsPAcDOa+Evoo4sEJhLZD+HVEVj4BMonBKTdoJWr
	 sd9V2Vq9/2TKaSCzOY/hhS0CTwsHKAwVkadZ0dtNfcGtFu56A6JXJaodOFfyRcp8vUZen
	 lTkVBO2AWY2JFAPVqiaYKcMiDv0JH+FSNGSmhDsg0HcMreCeRR/0iuznQHKoeU00whOgY
	 qjYreqUML7fzL573wsBFXvZ7H9ivIPInWXawkHfw3K+3vBClwLjM95p5grad/XJt7Jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018728;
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
	bh=utOm8hiY08SFCRTpJK6+cyKmCgWwxWK8LHJ+gO+DUCI=;
	b=U7eHYloZyxyRNGYxzcTRf2w3GH1G/PxtbdEbOW42BqlcC3NGKxQzXcW3UTwToxLkk6YJ
	 71IG3vLveAfFZ4yAevL6CCY1Q2x7AXFBH8iGF4jIa2zWrN7Di6mJ9ICqnjVU9YPi7Ti+S
	 wdjSRWUC7Y5l/2kIDz5iV/sri/N6VIsXtfWRSgeUOQlvoo1e6dIXCvvqUnMbfqtsYYc4N
	 kYQ/RGnfQYNdVLwOm0mtxiuBfnBdph3e2vAYW6IHxN5zwakn/nHybTA/xbMFS0Br6YVQk
	 vW6VVPtVb13HPwPyb6oPxViU8Terx+BJ9wxNelMr2bSHXiOehgJoANrNTDs1+geqALw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mIOfecJ4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.27
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010027.outbound.protection.outlook.com [52.101.46.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A7F606A31C;
	Mon, 30 Nov 2026 06:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05A7F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mIOfecJ4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xJ1tG/Mrd6eUVTKsMuZZc+IKucutsEG+LroxAEuhXG33KanmWEenpONQf/xPP2sOit+Ebn4vTlLPehcZR/oLW68qJ7ls2yYnfGCOL+pN8TzmrFaJjfougoVSnRr9mtSwHvNaMyRZqGWwov/Lzjzj9B8a5V6UOk2pJMj59szB25vlxHOD1SBLdzWKU1iqV35ZXyuntk8T5cGup8aQXX+3bYyXDblwI3kP4/xTHBVdJmfoY0BugLs6L77Q61EY55AyxOMnA78tGR3Cka/kh+awD6MWjqE0x5ahHdoO8gHZuawNL3+YP0BaaDShbdQ+qFCx8r9a94abj8+zHnHFN+im9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=utOm8hiY08SFCRTpJK6+cyKmCgWwxWK8LHJ+gO+DUCI=;
 b=rWY7hW1cmUjl6u+7JlspRMTSWKKcme1z+xwj11W3RRPgJSX4Q6dWyA67Gosb/Q0b5u5F8bzKtaau/LYHPcYrn84FFlUQW0KBqwvKmFHEoBiA9xbtV78SkKC53jmKsffjMci90GHN9dTCTZ6bFdeHWramuyogPKHWcol7zMRXtJlD9n58me8vxTefWaBEri1y3S8UWBRrA/PD2nJPE7YktLnAHeOn8M3Vg8YcHRszhyLbgfeo8pYZOasHwO1BtzPExgPw8Cp5NrHbqbEqkkkFLN3D1ca0EGnktiDuQa91QBCD+rAJGubAHBLgvPscorSW29GLsRcT9twTpPaqYMTv/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=utOm8hiY08SFCRTpJK6+cyKmCgWwxWK8LHJ+gO+DUCI=;
 b=mIOfecJ4nfF2xW9Lz2xUKgqSjRTE2KllujAi9z61RFl1arRy3tcW3TiifPsle8W34pI2lYAR2e8sKI+SYWGQT+CxfhoVkeTDwKBGooYkUxu/wz5YgsOHJQychF1AZXkfDVdmXQsqKv1Zqwx6VFSjLgR/fcS7kAiV3F85FPkMHLY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY1PR12MB9697.namprd12.prod.outlook.com (2603:10b6:930:107::6)
 by MW4PR12MB7214.namprd12.prod.outlook.com (2603:10b6:303:229::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 06:05:23 +0000
Received: from CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d]) by CY1PR12MB9697.namprd12.prod.outlook.com
 ([fe80::3a41:55a0:8203:596d%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:05:22 +0000
Message-ID: <277d4a54-4686-4076-9183-682b1553d40e@amd.com>
Date: Mon, 30 Nov 2026 11:35:15 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/7] EDAC/versalnet: Add bounds validation in
 rpmsg_cb()
To: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 linux-kernel@vger.kernel.org, linux-edac@vger.kernel.org
Cc: git@amd.com, shubhrajyoti.datta@gmail.com,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
References: <20261127163853.3563991-1-shubhrajyoti.datta@amd.com>
 <20261127163853.3563991-2-shubhrajyoti.datta@amd.com>
Content-Language: en-US
From: "Pandey, Radhey Shyam" <radheys@amd.com>
In-Reply-To: <20261127163853.3563991-2-shubhrajyoti.datta@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4PR01CA0034.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:273::7) To CY1PR12MB9697.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY1PR12MB9697:EE_|MW4PR12MB7214:EE_
X-MS-Office365-Filtering-Correlation-Id: 068fc850-0919-4cfb-ee75-08df4ea7eb5f
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|5023799004|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	zlO9Vx90oC7sAdV1Vhif0b9tJVxHAsZt12MdTDUJeaAaDk59mBj3sN/UNBRoxVKuaFTbru12gVzRWVPDlRVnaWYzxdc/Zh5HvZnTwG4WXaTlM0yO6gnsKObUNvt5oI6rHVyznn2iduzPzbc8MCUSPRRvLn0Gy9B9xpW40zHLYgwBZRfq0AIveeYw+pBe0MXASeqGlnX5dTmdyD45LjOGlotYGxS0DyaO5+bDYh+etuw0Hj+chYjsO5xcI+/icPhOe4fASxSb5GyE3py2OOY8gPqlzMmA2DBoYJYLlAJEkZ6N4wLWSHFk+uuFPls4MHd65krm6acvXRc0EIcvvKOPBCkUSCjlVywPpnvFnIXuNFs+MoB8aNlZIKSIlNjn9N+A1RALKsgGHaV9ZMRx+DicLU6fHbfMA11WFTfYvgHz0kNUL5TgnKJH1zl69KHoq5dI7gVHsMBFUZKQBoec7CxB8Mljf83osgA+MjMTc3TBMg37ZQauilGEboW8Em0B3Ejqro9z1Mo9R5uX67mk3sSHO2Ds2B3AOsGhErTQl+6Vy6RmncHXoKIDgotBmeHF+8YlXy5qw4SUsyPbiIy+u/8UY3hoTpt1EYb1IsGwyhMZmgy8tbbyHQHoXaep25mzPdFdmV8C9nZkbZEP389crmfrC63SI2xQ0dd7rIopfNRZWWQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY1PR12MB9697.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2xyRGF2WUc0SUZ5N25JcUFZNC85RkpyeHkyaXB1VEg3QmUvdDFkRTFjMW9K?=
 =?utf-8?B?TkgzZzY1b0xMNDRXN1BkclNWcUNLOTVOY1ZrSXo4MC9Id2lFcDErd0cxU205?=
 =?utf-8?B?Y2U1ck5RNTJmeHpMeGg3UXNXN0FpTEJxMVh5R0cyQlhoWGxwbHZiODZhNW1l?=
 =?utf-8?B?SzJSTmVzWGxTY0FkZVh1WXZOdjlNYmEvN2dkMHY0Z0J6RnVoRzdsTWFlamJJ?=
 =?utf-8?B?dzJYS0NpZnVFd2M4SlBvMVc2cTFNeEVPM05jamU5a3QwWUxJQUc0SHlTQThj?=
 =?utf-8?B?RGJUK2ppUkxlYXdoT0tqMWh1dUVvNXdKcXhRRCthTnVYNDFpT3RjNmJSQ0s1?=
 =?utf-8?B?anlzbDZUMXJVb2hNajVCcVJ0NHJnV2w5UVBMTVJPbzB5Nm5IQUIwWEhzTW15?=
 =?utf-8?B?ZjBra0phTGNxelpjN2pMVXpoZklGRTNxM3V3M3drR1phMDJyU1R5bmhkQ2l2?=
 =?utf-8?B?L3QxSkJydUJoa0xsTHdQVkJVQW83UzNoZlZDZHRxekxPNUY4bFc1bFNtVWU1?=
 =?utf-8?B?cVI1ZVlMUE9KaFhWT2hqVUtBVC9JVEJKSFFoSE5RMG56eUFOVWdDWU12ZEFz?=
 =?utf-8?B?cDdSbmdNOXFITnpXZW9LTjNnVENkSXJoOXE2cUNzNGd1TFh5SzJOWGFzcjZX?=
 =?utf-8?B?MlE0VVk3dDBmcXRFQkcxUWFZSC9oNjFQdUVqL09lWnk2WHVIMExJSTMrVGZ0?=
 =?utf-8?B?KzlHZ2pZMEozUkt2emFYdW9Ed2Z0a0FXb2hmcEhCNFlGbTB1UlJoNnNKdm9J?=
 =?utf-8?B?NURjNWN6RDhxT0tYN3ZWaWZDazVQMWF6S0E1U1B3WVlQWlM0aDNYSHVOYy94?=
 =?utf-8?B?NlFSMGZPSjQ0Y0xvalNPaE1iZjZNdzN4akN0cThBc21oNXNZZ2pYc3U5QlF0?=
 =?utf-8?B?T214eWRBWXVTcUg1aGRrQTVWQlpQRG1IRllGMXRMSWlRR3RXTkdNcUMzVHJ4?=
 =?utf-8?B?TmlmcEZXQm1QT0FRVU43RVo1a1NFdkV4MlhzajFQc25GclFJbjdOT0tFcHh2?=
 =?utf-8?B?SnJ3YzlWRENZTmkvNjdtNGFJeE4xWEhiWDNrU2Y0aW5XclVpYkJVckl6OFl1?=
 =?utf-8?B?M3JvSlhiNEhNdVNRS2wrS1dWU3BzejV0VVVicUY3ZUlTSkxrNDR6WFpjaU9R?=
 =?utf-8?B?RkZXWHlBVW1XWkk5MjdENWphS3k5THV5eGZOZExDYzdscytnYVFFWUIxalpK?=
 =?utf-8?B?UU1KRDdmSE1TR0pXQ1BvZG5JUHpSZEVBMDRNRnQwYzBQUWd5clBXZFQvNnNw?=
 =?utf-8?B?SjRqeVVIY2pNTHYrVjgrNldJTVU1YmpzaVlZdHRtYlB4cXlNM1A5aVNjUE42?=
 =?utf-8?B?Yi9LK3BhMllUY3ZOQVFxMmQxQnB2MXh6TkxuQkJ2UG1GaFExZnI1TnVGTUFw?=
 =?utf-8?B?UHhjenpRdlE0bzk2SDZOWUc0K2ttVEV5MkNlbkR2WDBmc0tWYWdEUEF1dkpN?=
 =?utf-8?B?TitLTFExMHVEZGxyL2liZWIwdlZ1Y0tDREhwODZ2TEFHQVJHYWxnbkQ0SWZL?=
 =?utf-8?B?TDlZZkpDbzhwYnFqcE5NaG50d0VGSURNS2NqeVhiZ0FNSzIwNjNMV1M3UmQz?=
 =?utf-8?B?ZFplVTN2cjdSbmZIQWRxdmtUNFp5Ulk1SzNVcVZTb2YrbDB4dnUyNStEYjQ0?=
 =?utf-8?B?dGxQamRVWTZCUFMwbGNpdTBLa0NPdlBLZi9GNXd6RFVMYVhJdjMzV1Z2OEY2?=
 =?utf-8?B?czZuT2EwdlE1RHRUZGlZQ0FpMmRyTWJMckRQcHEydlB5U3draTNXejVLSXQx?=
 =?utf-8?B?RERZYitwaFdXMjYvNmZJZmJhWmsyMEludWM0Q1BxYnowS0tpd25SZUVTaWM5?=
 =?utf-8?B?LzdKS1UwaDVET3lEUDlYeTlINjMwSDBvQi9tbjFQZ1MyUXk4akp4bFRTdzhx?=
 =?utf-8?B?Y1FDU3lWcll3ZlJhS1FVRWRyd2pnVmZWaFpROHJ3UUpjSUdKbmVOdHE0VTVj?=
 =?utf-8?B?V0lvalVGNUVrRFNoVVRUUXpZemdXQmhiRjRPNzNwcVQrc2NPV042S2dCMVJZ?=
 =?utf-8?B?cFcwUDljREdnUlVMYko1VVd6NkpPZ2l1WmhLY1pSMGNGSE45Y0pkcmdBMzJw?=
 =?utf-8?B?MlluTCtGQ3lZWC9kNkl4VVVMWnRQZlVKNzRiSEdoM3hNWVJsVU44ZlNNa0or?=
 =?utf-8?B?ekE3dGs1bWlUU0FZK0s5cDlBbDUyUTNCUlB6TThSaEVJREFpR3I0NXBVT0hx?=
 =?utf-8?B?Nm5rR3A3SFFtUEd5RlNTQSsvTG1kdTJVd1gvYW1UWVBjK3RTUkFFbVB4d0pl?=
 =?utf-8?B?bXgyOUdDU3FHdkxLeFNCWk84UFJ1SC9XQVB6MS9qYjdOTUJVZG53MUdBVS9t?=
 =?utf-8?Q?Uj94iGc8jy/bgjyXGC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 068fc850-0919-4cfb-ee75-08df4ea7eb5f
X-MS-Exchange-CrossTenant-AuthSource: CY1PR12MB9697.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:05:22.7078
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sctOcQJxqECUXVeuDXK95bW3WIUQ18LsJhvwV2h9LIDuUxfdw+FKLCQDh1cuifNY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7214

On 11/27/2026 9:59 PM, Shubhrajyoti Datta wrote:
> The firmware-supplied offset and length values from the RPMsg payload
> are used without validation to index mc_priv->regs[] (REG_MAX entries).
> A malformed or buggy firmware message could access past the end of the
> array, corrupting adjacent structure members or kernel memory.
> 
> Add bounds checks for the offset and length before accessing the array.
> 
> rpmsg_cb() supports messages split across two RPMsg callbacks. If
> validation fails for either part of a split message, discard the entire
> message.
> 
> Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
> Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

Copied from internal sashiko run. Seems valid, please review/fix.

The new check bounds length only against REG_MAX, but nothing compares
length against the len argument of rpmsg_cb(). Can this read past the 
end of the received RPMsg buffer?

rpmsg_cb() reads result[ERROR_LEVEL], result[ERROR_ID],
result[TOTAL_ERR_LENGTH], result[MSG_ERR_OFFSET] and 
result[MSG_ERR_LENGTH] without checking that len covers the header.

Should the patch also check that len is at least the header size, and 
that (ERROR_DATA + length) * 4 <= len?

Is the offset != mc_priv->part_len condition safe for messages that are
dropped or interrupted? part_len persists across callbacks, so an
interrupted split sequence leaves it non-zero.

> ---
> 
> Changes in v3:
> If it is a split message tben discard both the messages
> 
> Changes in v2:
> Sashiko comment
> "This is a pre-existing issue, but are offset and length validated before
> being used as indices?"
> 
>   drivers/edac/versalnet_edac.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)
> 
> diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
> index 2019a0f102c6..405d994303c7 100644
> --- a/drivers/edac/versalnet_edac.c
> +++ b/drivers/edac/versalnet_edac.c
> @@ -607,6 +607,22 @@ static int rpmsg_cb(struct rpmsg_device *rpdev, void *data,
>   	length = result[MSG_ERR_LENGTH];
>   	offset = result[MSG_ERR_OFFSET];
>   
> +	/*
> +	 * For a message that is part of a split sequence, offset must
> +	 * continue exactly where the previously accumulated data
> +	 * (mc_priv->part_len) left off; otherwise either a fragment was
> +	 * dropped or this is an unrelated/replayed message. Reject it and
> +	 * reset part_len so a bad fragment cannot desync, or be used to
> +	 * smuggle data into, subsequent split messages.

Trim this explanation. Few checks are self explanatory.

> +	 */
> +	if (length > REG_MAX || offset > REG_MAX - length ||
> +	    result[TOTAL_ERR_LENGTH] > REG_MAX || offset != mc_priv->part_len) {
> +		dev_warn_ratelimited(&rpdev->dev,
> +				     "Rejecting the faulty message\n");
> +		mc_priv->part_len = 0;
> +		return -EINVAL;
> +	}
> +
>   	/*
>   	 * The data can come in two stretches. Construct the regs from two
>   	 * messages. The offset indicates the offset from which the data is to

