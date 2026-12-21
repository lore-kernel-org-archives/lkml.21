Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837535;
	b=4GF9vPjVDwweJkUGE+NYpeVr/H6DGl52KmMahXh8luCH9xBYKfWV38QGKe5vjaggyulP
	 q2rNap1pPgsBndmN6vhCSAZANMdvKbwT8cKu/pArT6Mc4omk3Wilo8Ld3aSe4yR9rGmfB
	 ulpEu4PnrDYy+FEdNvHvp2x/vX0p2sZuCiyDO0gjNcEakNGSF0A0dhiDo/obcftisZrGf
	 6pC3T5K2pxL7HkMsZews2VHV1bSP8vDgB03Gsb32ToNN7n5zIjZc5+a5XyCMoZNTtpGGX
	 WURXYG8YVSGmSE4zzKW+MB8iuYbmil7TXIZIg7CJ8X9hQuib5wS0aeZLBKodVherlyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837535;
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
	bh=AwwiVKtfQEPXdDaCdBKYe+Kv1agAiFSYHuTTkM2a4Cs=;
	b=mLPUJRUFcMvGrXJspSB3game/eTHkxIk8wOLD5G2nmR+I5Tv48e2+4+8EfUmbud0qB2U
	 GX1Sh3CkO+cpllG/CewZygk4/x/SGk31y7dmLzcjcottKGLtGgI1jZIebvq8hkfeRtQCM
	 B8SkxbYYM7IabKhPwmkKMJQhMmiwKFhVZeEK2mOM82J9EwKrSyGpTTpSFclq3Ik3tV2up
	 E3CDL1G+PWWkMbzJFrrZ0aBbFoeSN4D3s7Nm6QIaSp5mZlQYZh1AsplqkslG+aF6ozQrw
	 e4SdaEoaeI7dlzrt9xiR8MZnCcyEBUe02JLvLm6jxyyIlUUp57fhELUQnUMAdki70SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iFZ6tGgR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.18
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010018.outbound.protection.outlook.com [52.101.85.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1A1606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iFZ6tGgR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbhfJp+5wfCFWk4jVGjJ2ao0Sw//hIaMhcZt+er3FKBaV0xSQvkeZ8akPB50gW6sl+UqutEIf7nf0XfNIee2VemlsWrIZb9ci4MOFunb/uNMz9uFSFsXiKwQBLq69Byb/wURVH+LDdE4tkYVb9Enrqoo/ntodq6fdpY2K5J3KiwsEbJGooErOEBTWf33xCBJSsJ2CCN6Hi7uog/AkbBVkuqVC+Fwd3IDohrl7mYEhX2CScG96sY1umuMvyEhWqHRza6QcagfBynBnyGKjzuw3QeE5i3MOlA5JqEm1aczNRH0eavm70DUtu15edFigdM3/8Q/1qQa0cKcBKTn3u71Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AwwiVKtfQEPXdDaCdBKYe+Kv1agAiFSYHuTTkM2a4Cs=;
 b=fxg5h3bzuYqOSd7IqUuovrY1gha2vCfBJLQ3EjTYvBxAxCgzUfW4mo3+QQbKbbvsPGmw+tteGZxJCTAfhr+dIVeewKH6SCMqP4uZchstVgxxjl51GBFJV0aKuTPBmYzOe4Wbv4IdLq2Gr3ejhDeX6sKojGmuGbe7HJ9EGQccLaVxWxq5PKBhhIqGXez4kEppH7N15txwfE8KqnL+933zpvN8z0j4o0bY2GBTddVDD45WNd+AcJKfb5FGi7ZLeBzw91KsJOcjrU1il5Lbe5o1/TN3/aLCv0OKEDUU3NygvIjg3G8n12Mii4qchUX1RUfeXzg7PvvyvbC1iJdOl0G0ig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AwwiVKtfQEPXdDaCdBKYe+Kv1agAiFSYHuTTkM2a4Cs=;
 b=iFZ6tGgRbCkgssA7SakpKvzxDvO83w4hI/dJS85hjGTJPumdFabNanlo9IgsyQrfq/zfBGA18FhaBmUKlS1QGSM3PyDUrpPYoGgTtsioH3j586yp+FkwZQosZxH+4/v0wO3eI+HJHx0JucabjGkwVBUYqQbi7i1o16VifR1dttY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6179.namprd12.prod.outlook.com (2603:10b6:930:24::22)
 by FT1PR12MB917062.namprd12.prod.outlook.com (2603:10b6:170:2b::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 07:18:51 +0000
Received: from CY5PR12MB6179.namprd12.prod.outlook.com
 ([fe80::7ddb:ad64:7815:1400]) by CY5PR12MB6179.namprd12.prod.outlook.com
 ([fe80::7ddb:ad64:7815:1400%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 07:18:51 +0000
Message-ID: <fa987db0-286e-ee43-21ce-4028e3f91f3d@amd.com>
Date: Mon, 21 Dec 2026 12:48:44 +0530
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.1
Subject: Re: [PATCH] cdx: Propagate DMA configuration errors
To: Leon Romanovsky <leon@kernel.org>, Nipun Gupta <nipun.gupta@amd.com>,
 Nikhil Agarwal <nikhil.agarwal@amd.com>,
 Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
References: <20261217-cdx-fix-dma-v1-1-32fea07e71ea@nvidia.com>
Content-Language: en-US
From: "Gupta, Nipun" <nipung@amd.com>
In-Reply-To: <20261217-cdx-fix-dma-v1-1-32fea07e71ea@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN5P287CA0018.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:265::6) To CY5PR12MB6179.namprd12.prod.outlook.com
 (2603:10b6:930:24::22)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6179:EE_|FT1PR12MB917062:EE_
X-MS-Office365-Filtering-Correlation-Id: d38f56b3-7337-4db9-c1a5-08df5f32a9d4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	EX67jvFm9O4Y0IkshEK8QZKtktC9CBkI7xPH/wq89NQIhSQtynaYoKb0SDfsl7wLF6ef5vIIsiHJt8GVHUb/s5hFYiSOkPbtkLqRYHkd98uMQ9xjHmSQLY4NQC7ZLwY92G2771TWADB+/946QQCfDbNokrfTGfui2twd3VH1WvtKhUVJggYlpKhN5TGKG7pjZAjZclZdw1RTmq1XUYFSMqJJOLAOQmf98lwntobQQwi6fSHwY1T0x91I79Z8IXZmqqsd0dFhjcTGuS57Sjnb3Dlz8m7sBsig9GzfiS8B/w+I1nIkbf8k+gsU0FM8kEHmouSOsttwgOcNC4aciR/ycGqb2bZwxJQrLmc4UTWFbX9CQxZMntqDg+2m14m3F8uo0J1LAnTx+67k9ouJDG65L1nkEZ4rkB9iwkY4o+pd/QXFqj+v4lkwqF9nlT7tEtZpt0Gc58ocPhAVscj/w8yudo7ssLPfbPgwokhHF75SDQVxEjAr+g/k8CzeO6q8jhEBn/1DT+AnPwMsm6In5X3UujAkAXUB+IoHX7R1/2f+Z2gr9H7yJw1zRvByf1B25pE6YxWJTgtK9/JX5p99IJ1hTsRvsRVwox59bbo8XTLRHqMezKv/0RLQt7ml5/eNbQ/49510k13rS3slifCRoTB1BjV2z4fo7BKCR74FPci7xxs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6179.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFhkL0djNlNZQldUL0lTZmhSd2ZDenVhQ3ZENlFZSklwQjFzUUg2TC9Eblp2?=
 =?utf-8?B?UDhZVVV2NmtGK2lCTG0rV0NGeU5DVmFHMEtvdjJvaXZKeU5pdXZyUUtGMm1u?=
 =?utf-8?B?M2lhc3dUb2Y5cHJUSzR3eWZ1Y1U1eU9yMEVPM0xZMjd2NzBKYThRM1dKcTNk?=
 =?utf-8?B?dS9oUWpZdC9EUXpkc3JIcFpwOXZ3WmNZZzZUUFI4bnR3Q1Frd2Uza21lSzlC?=
 =?utf-8?B?QVptTXlaUmlPemtLZ0MrSjVJMjNHdjlJQlR1TGhCSDNKeHZDeEcvY0dYOUR4?=
 =?utf-8?B?RU9USHVUYzltY1YvNjdUdlY2QU5TWEgxL1lxYi9Bc3hIYXhqaEZkK0RnRnpD?=
 =?utf-8?B?bjhOaGJQalZLSUlIYWpoN0trRXpHZUFaSHYzdVlhbnA1MHdrVkR6OEdCcGVM?=
 =?utf-8?B?Z3VURHg5YkxzTm9ja3ZVNkFRZUp4b0MrQ09lbllBVmJ2L2FSRUtFRUdXYjJR?=
 =?utf-8?B?a3BQV01CbXV5N1czak43TmZIazZoT1ZvQWQ0TjN0bWgreWIzdW4vWDZxbUMv?=
 =?utf-8?B?WGIyYURaM3ZiT2VnNzVvREVueVJBNCsrUDA2c0d3UUM1WWJFaXQ0VUw2b0s3?=
 =?utf-8?B?Zmp0bm82a28rM25yLzFlb0RVbGc2OXE4ZENqMXNvSFN5NnJWM0d3cjJpYzZ1?=
 =?utf-8?B?V0tYRjN2NXZNM0tYMDJmSGN0clI5dStNR3dSN01tSC9TU3h0bnk2T1o1UGpu?=
 =?utf-8?B?WGNwT2ltZllwRVM1QkVLeWJuZFhoRHFPbC95VnhNMkhqZTYvbzNGL2dBckdB?=
 =?utf-8?B?YXFCRVRvMkZCcE90K1dhcWVIbGYwQWduZG5FenJPcElGTkFwcXg2dnVtNWRN?=
 =?utf-8?B?WXRyU1EyVXhsQXBTT01lSHpOajA3T0dwcWJ3MG1HVTlQdHFkWFlDcStRVFRp?=
 =?utf-8?B?eFltQWdXRWpwRGxoTzNTQWM3bHY1OVphdkFpNUtFNHZuKzcyMGpINERRdzFG?=
 =?utf-8?B?TGJzd2dxVjBsQmNpR1dsbVlZVk9uZ1VPbkI5dzZhMDQ2M0d6ZDZhek9uVDRQ?=
 =?utf-8?B?ZGdnelY0aVlkUklVd2xvd05mSjRVT1pQUllRUUZaaFl1YVF3TS9qbm42MW1u?=
 =?utf-8?B?TEJ5d2g4WmNyZVRCVzdjSnlNa3VTT09PdXRtbDVQUFZTYnpya1NIc01IVk5r?=
 =?utf-8?B?WXVicW1QOFlQb3FYQUx6VG9YeE1xV01HT21yWlIyQ1dlWVFSVSs5ZG0zSzNV?=
 =?utf-8?B?Q3o1NkNCenZleW9PTVUzRVZiWDB0bjM1WTZpcjhidmUyV2planRzNGJid3ph?=
 =?utf-8?B?RENKR2VhNlpvaG8xR1R2QkZwRWNuTjJnZENOZFB1ell1WlJtb2l4SWwrTGF5?=
 =?utf-8?B?WDAxdHdmNWE4OGc1dmtlVTJyem9zUXpuYTZ5RGQxbDZiVFFRZGkySkpMMUtP?=
 =?utf-8?B?aUk2U1k4QXEwN1Vkc1FSSHVRMFpzc2pCZE8wRWJQSzRXTWZjTVhlbTdPek9B?=
 =?utf-8?B?VWxCT3IxR3hiTko2VUJxaS9abWdLUy9IZlp6R1JLSDB5Nnc1TGViVUhrVDQr?=
 =?utf-8?B?dUJmajBpUWYxRk85WHVrYTlWd3JSa0JNbHdhMXFWL1VYSVQwOTlSZEVyN1Ni?=
 =?utf-8?B?dGQwcnFBTksxTzRndy93RGUzUmRVdmtER0VUbzg2UldoNXRlU0xBUHVxVXZT?=
 =?utf-8?B?OGM5Z0lhRHltakZ5OURRM2ZQSXBSbFZiVmdVd1RwQlE0N1dBRFpxRWNwc2d0?=
 =?utf-8?B?RVhnRFFzWVQvVVZQS2tUcW5QMkp5U293cGVkUnF4RDF4QzNUT1FiSkJGOWU2?=
 =?utf-8?B?MEtYa2V6dVBYbWpyZmR4QW5aL3lDeG5qU3ltMjBsZ1ZuVE02QmFUSjllbHVB?=
 =?utf-8?B?cTRUK2J1VXlEZGwzTDVSczZYOFJBRzg4OFJwUVA4RGpYdGE0cExXOFFqODVr?=
 =?utf-8?B?QWhYY3psNEp5UzZXYklpckhWYldUaFNVeW5jNjRjNXBlMENHdXBtWU5NcDJi?=
 =?utf-8?B?QXo5YklMNTRlWmp1RXRPSk41U28zemgxUW8xQVcvNHdFQXhkOE5hN2FZR3ds?=
 =?utf-8?B?bUZlanM4TEErNWlaMUJCZml2ZElRWGhkNC9PZU9xMEVBYXA2cS9SNHlyZFdT?=
 =?utf-8?B?QS9yaURCdE1vczZkL1lEd2JOWmxrWDF1MzY3UDJFMkRML2x1TVJEeUJ0cSs0?=
 =?utf-8?B?eGFiQlR2WE5FUWxTeGlzMDJmbjlaOW9zV1NYMkVBUTA0VVA1NGZMOTRsZkt6?=
 =?utf-8?B?bWZoYlNpeUhJUVBVYmlkZjcrM1JhTDcxVWMwWFdPY3IycEljWHlKdnpnVVN3?=
 =?utf-8?B?alMrVVdkVTZZUS9PQ204NEtnbCt3ZHloZUNOeG1qcDZ0QVVGS3F5c1JtbWw1?=
 =?utf-8?Q?KD9V/J8FBSLMENo7Q7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d38f56b3-7337-4db9-c1a5-08df5f32a9d4
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6179.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 07:18:51.6184
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oAS0+7/FFjRUajlvJyknKaDM46c6BSLeIIUKIm5Nd+ywJOtNrSIICexuCiGgDvm+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB917062


On 12/17/2026 5:17 PM, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
>
> CDX reports successful DMA configuration when firmware setup defers or
> default-domain acquisition fails. Driver probing can then proceed without
> the required DMA setup or IOMMU ownership.
>
> Return the configuration result so driver core stops or defers probing
> instead of allowing a driver to use a rejected domain.
>
> Fixes: 2959ab247061 ("cdx: add the cdx bus driver")
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
Acked-by: Nipun Gupta <nipun.gupta@amd.com>
