Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797523701;
	b=zt9NkLLyor6A8nb5xVHcoIIgS6Vxa6R5G9Ve87EbhPi0kZg1p4STVBtkF2af4mhoEDP+
	 GZ58X/3T2ku5X2ytgmquvN1h56M+Pu24fwJdkAe65/ip4wQ6TyRY96tmgQSEh6pQdu2fq
	 VKX8eULlX/PVWGNVvl10Hvm0H0pD91gUGBL18mjODcIG2eayzfMzx9AgiaUe/mfnt/sBG
	 s8mdfHn3CGcRiTbKJnMTAjk1iQMJHJrw1Ey+s/7Stu8aVOGQdAL/40PijHK7Hfz5tmgFT
	 sopI8dwvJeCi2YYhYH4y6RQjarA7l6BSXdt9rKKlIn1+tUWQlQm/h6KazZEeXmnu9Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523701;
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
	bh=PFQJQ4K8HJgKXKBmvfV+jVOCLx+Bbs/Y/pA2KS7TuxU=;
	b=wwr6HeD8WO1EH9QRrxXGW8BExmkKDIev+X/5Dx0b8wA2ANJrLWbvL2EuB82W4JbMrx78
	 DmRSNfp6CApPfyjrwYOjnxX6bJ72orl2HKgCuxLAB+uAC0lC+XxGZAdF3g120OwEN/Z+c
	 VwUtByb6SFZ7xAR2eOKJkRCpujpaYPK72q/ISJqkh9xb70qZ+hg7hmjW4pDuTrJnxLSp9
	 /A7X8fkadVPm1RSSsM9eMX62GdP19KeYyCMtoHmLPTD3QfGg9Rl/qQdNyx9SGj2z/ogkx
	 bPKCCkEQBLzBJR7plGfKaaTPUdVeYLzXXnFWo5dR/eDPWoO3uAnRNHo9B95sitRupMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tS1O6MmW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013000.outbound.protection.outlook.com [40.93.196.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F676606A32C;
	Thu, 17 Dec 2026 16:08:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F676606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tS1O6MmW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qAKNXg2vxy/4cutgptJ9f5OQ0MnUO73pZzkO0TzHqeJoTjUL4EOgai/uOFtd+ynxPsgvn4VKPkoKJ0ELJ0Gxjo9/pMlbEDoD7pv8xXGZPUn+o0cRPBPIeCAm2sUcSeokVPrv9pjycHiFE8NJKLSIXyXQEvRi7sIV66KVzghR3pSCsYURuigO/KrTd+68On5xxPe9a3fCp1nPzwQyx6k3nx0nYb+BqQ4acEAh2TEihX5PUdWmLbAo8ZIELqK2JVRQR4/ghSYPx5drlIfe4fh51xle+ooXAdtkMlyiOK2YA0J6B8ei+bBdpb/YLaYR8i0rrY8D5o7G+TfU5vsN2FrApQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PFQJQ4K8HJgKXKBmvfV+jVOCLx+Bbs/Y/pA2KS7TuxU=;
 b=H6u0BfCF1W3MLfA6uhzjfr5qYsmuN78CZSqa4fFIg0nSWkGpWNntEf2hkdS6EfqBtNFGMQjiqUkFoTcDmTaQr+y0i6rikkE/Dyt/PNwCgJXAfxwdJ5T34kj/r9ueJSNhfX1KhY0kPdYgQLUFSGJjFVHuQ5oIH3jV6w5FudpSVxsFn+q5TJ3vsZ5qrZ40fuSSU7iAi1CFp9Huba3e1g200ng2M+vW3WI9ZvZvu5LLymXXq3ri18IlSXxf0JXBBmzJZPRKcav3DktCNcDUwF7DWiA9ni68YuUosVwB8n9VUHr5c9kZz0e8tLzOE6wPb801bDj86ZGviAxVDmTRgQnk3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PFQJQ4K8HJgKXKBmvfV+jVOCLx+Bbs/Y/pA2KS7TuxU=;
 b=tS1O6MmWChD9YL9S+sLt3yqrAF8ayxfJGt6poJi9gsDzdVv6BkKHvPHns6zs0Uckh0cy+8CHXsw02YKsWbjnq7UPtLMDEMmROcKq4GONakuM5e7wNv0epJdnQ65gcSGmE9VbXSAcuJjZ5PlvnB6IztlJSxbno6MgTEcIznpgHds=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 (2603:10b6:806:541::5) by DS0PR12MB6415.namprd12.prod.outlook.com
 (2603:10b6:8:cc::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 16:08:13 +0000
Received: from SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42]) by SACPR12MB069464.namprd12.prod.outlook.com
 ([fe80::890d:2b20:66fc:7b42%5]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 16:08:13 +0000
Message-ID: <a7d49457-c299-422f-88ac-36f763dc821a@amd.com>
Date: Thu, 17 Dec 2026 21:38:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
To: Nicolai Buchwitz <nb@tipi-net.de>
Cc: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
 <20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
 <e560ffe61265043d63dcf6c504b2a5f8@tipi-net.de>
Content-Language: en-US
From: "Maddipatla Venkata Sai Krishna, Tarun"
 <tarun.maddipatlavenkatasaikrishna@amd.com>
In-Reply-To: <e560ffe61265043d63dcf6c504b2a5f8@tipi-net.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0091.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:268::8) To SACPR12MB069464.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SACPR12MB069464:EE_|DS0PR12MB6415:EE_
X-MS-Office365-Filtering-Correlation-Id: f9f5b0dc-ac43-43f5-1600-08df5c57f410
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|7416014|376014|56012099006|11063799006|4143699003|22082099003|18002099003|261026140227099003|261028144727099003|261022075727099003|261021135927099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	kmI9LtF96IAD/Y+aO7TTkozO59+ZEE2czeAeRC4bebtia8q+YUX8m4wS9/afvDsLqO/ZrUf5uIjwb3HioVfbe3h/CNezyoRQUUqclFsPG2VCtDura/yG3yeivDI9uaw3x2IlVAJl9gz5c+Omotuyw6HlLDkX0fCRnFbVXnZblzGafNe00fwp3Uiq9AF8eFJREk6DXhziOwAYAOWLSVMOVijvoplnr9WIZhu6FiGzMFPN1HzI3U+olUobL3yJ5WER1bPlF+jeTSMCy26VenAa5TWAy/5WWZnbL8igm24BgLNxqKt/LD2NtmyulEL5GT8+k71moBWYCutsGY8/5JVA1gd8d4KTNhGt8uzsHMVGPTQKk7YSLyFK0XqkutWoCNPjxnT6LJsdck1jX+Z9fLGXMreiNOwzLK6kYfRqlL1uz4lYXBt8lpRkyQcFuc8XwLt3fcDQg1xlaBW/l3h4mieroNm07HixkEXevdm1T/snojdCMqbDEu84rh+3KEwo+13p9cb5mt5rOMMATyYNpKb9Eq+gqYGiWigjdDsGLJ1HFAeYSt5hq35kmBDkuZpXHqSj7kWdP0u6OkLdTYfKO4TryUSsIOBh1SaM8aN+lKxJbAMajpmn8vznB5vpyDGGATFCoLtRxQc/QMYrpOayu5dEPXnlMyX4BPSRqu+DMiWbpio=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SACPR12MB069464.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(7416014)(376014)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261026140227099003)(261028144727099003)(261022075727099003)(261021135927099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UjlOeGtpSVdiZVUrNEx3ZEcwSVhjK3hBdEIycHJzTjc3MDBHbkxYRGhMajN0?=
 =?utf-8?B?dUQ0VG5mTmRsVHVhN2dPOTI0b3lQc25wRmUvK3k1WEEyaVJSclRVWmtyT1o4?=
 =?utf-8?B?SDZyZmpUYjRQcUVnZkYzTmNyMkxpT1RzZUZLUnR2SE9FZmMwU2pvaGxSVnB0?=
 =?utf-8?B?TUoxK3pNZmI1OFdzcDJlQjVQeW9LdXBaZnd2TTBmUDRuaDlmRlgxbHN0bkhJ?=
 =?utf-8?B?MXM3ek9MMXZuSklocklHNW9aNDR4YWtuZkxJZXFWWHJoUjE3cWd2cHRtMGxC?=
 =?utf-8?B?enBKNGdzWVlyZldEbzhUQW1TMFY0TFJza2JHVFhkM2s3VHJoNXVZU2lMOHdo?=
 =?utf-8?B?UEhRQUxueFljRVI2UW9XeDlKckQrSDlhbUdiOW0vNURWRjk5c3NmN2JTMlEy?=
 =?utf-8?B?OFI4Q3VxNWxwWFo3SDhvMTRFQ2NqTllOVVNKVm83R2NaUDZ3TGJRZXQ5NktR?=
 =?utf-8?B?andmemxVTU9LaGN4Y1Vod0VGczhqRGEwOVFxekNTL2NiUzlQbXRza3Y1NWpI?=
 =?utf-8?B?RU1NbmExa2Fjak1ybGRHZnBQSkNaa0JZaWprTEpuNlJmbkFsbm9zTk03N25u?=
 =?utf-8?B?a2hWVmZ3dkVYSjRjN2FMbGtpNjZmWUFWbzVjb0JtMmxJTDg3UGFrTGNJQmJr?=
 =?utf-8?B?TTRqOFpyNzY0TmR3UHR2cHZmRkhFdExoeERtWUFSdzFFUnRNeEJXaFQ5UHhG?=
 =?utf-8?B?UWlOOHlpckZuT3VabHowNEtDUm9BYkdma1FxazJ4clNwdE1CMUZJcklxSkRV?=
 =?utf-8?B?bzhKY0wwN3ZoNmQvMlYvZXh1SXFza3ZibUR2aXRHdlBIMnprVHBjb3NXTjRF?=
 =?utf-8?B?SUdacmxHN09rMWFzNmdvbmFxblNuNGVWM2UyUURDTWduaVJ4UjlRTFlNNkRl?=
 =?utf-8?B?RjBWQjIzM3lWS3YzWngzQUVPeFFrcjY2ZXMvcVlrUkhCWnFRWlFXOGYxVlFM?=
 =?utf-8?B?bUtKYVYxMVdiVm9VaWpLWTNad3lRdjJRTk1rQUFVVjVrRk9zQW9NdU43eU92?=
 =?utf-8?B?YXpFM2xjbnhvd1ZjODNtbUNNbTBKZExMemtQWjNFa2dPZytxemI1YzFxYkVL?=
 =?utf-8?B?anB1ZXFBTnhJdy9CWW52MDNaZFJuSVNnK1A1RzVBWW5rcUN4WXZmaGZJbjZO?=
 =?utf-8?B?eW0yUmFLdnNXNUFta3JBWEwyK25KTStreWVFdktkUXR4RUQwejM4YnpCb0ZS?=
 =?utf-8?B?a2Urd1lVMytTQUJWOUZybkY5Rmw2cUsvaGRGdjlTZUwrQVM1czhESGV5WGox?=
 =?utf-8?B?SWpXWmlyL1AvK3o4eFJtR3lUUElSeXYrQm5PQ2dRVXU0UXdHUVdGbVhsY2tx?=
 =?utf-8?B?cUNyZzZYVmJLM20xckJwUzZhZjJmbTRNNS9HcHpubXI2MmZDZjlEMXNkbUlW?=
 =?utf-8?B?ckRrdi84YW11MEdPRVQyWEt1b0s3MGRYVlRhOFEwcDRoakNtaFJPVzNLalo5?=
 =?utf-8?B?MlJUbC9hVFlVd2w0blk3MWYzNEYyODQ3c3E3WHQ1WktZeDJDamR6VzJ1SkY1?=
 =?utf-8?B?K2hHMk1pRU4zUU9FeDBiMEZLK0hUK2V5cW1xbkNtWU9hbGwyVXd5NWNSRGkx?=
 =?utf-8?B?Qm1YNE5HcnczQ1F3SC9lUHJuQUt5VnhlOVRVeXAyZmk3UStLdlBRUXg5VURL?=
 =?utf-8?B?WkFSWHNtcGNweER6SHJnaGg4bWw0T0lkOXFTamRKK0FnZy9HN2NuMG01L0JR?=
 =?utf-8?B?ZTFtcTRqcVdqTmVaUzhORWM5a2djRktJeHFneGpaT1pyTkpQQWIvNFVTVGxq?=
 =?utf-8?B?alpuVUVEcmFxNnZ6by9DZWFtZ2Q3SGYzOERiOXowWVBiMFdRaXFtSjhDN0lG?=
 =?utf-8?B?OGdrM2p0M0hFOUhIcnNJSzRRVHJHb0JGeVlKekQvTnVaeHZRYXNVakQ0L0Ir?=
 =?utf-8?B?TVMvaHQ5MFQ3QlFQSGJhMldIbHdOMGhUYWFJUU5ZUHp5amdpMjBvRTR6dWVO?=
 =?utf-8?B?YlhMWjdDTWxCb2Q5clhxYXRVem9JbWJEZDZVaDFrZG1EQUJQZGsyQkh5dVNj?=
 =?utf-8?B?MmdqVjh2VmtQd2hpbUVTQ01IZ2JRcnpaV29sZkRjTTlMV0dyeW5uZ25uZXJu?=
 =?utf-8?B?bDJaTHBGVi9HS0xWekFVWW9ORVo3RXUwcFNGOVd2OFVBZEVQMkE2WEJodWRv?=
 =?utf-8?B?WWN0K0dBaGd0RVZlT09UemxMYzdXNjU4eGxxRzR0WFAzeDk4ekhYYnlZWHZr?=
 =?utf-8?B?enhuUFJFQVJna0dyTkNuNUFuek9ZQWpYQ2hWWW9ja0R5aGZnY3JDdFFybXZq?=
 =?utf-8?B?NE15ejI1cDk2QTBzZjZhQi9hNjI1dytEeDQwVXRlSHpibzlmajViNmIxWStp?=
 =?utf-8?B?V0Z6d2h6T2doQTluc1B4bVdxYmpzdjFodE1zbkFpMVgrY2t5Tk1MUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9f5b0dc-ac43-43f5-1600-08df5c57f410
X-MS-Exchange-CrossTenant-AuthSource: SACPR12MB069464.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:08:13.7772
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V7Q95AfOCc9BCjNE2lmg06wy8Kvxf5yG9exQrhjXG76KxfXrV/0E/tmjtWTqpVvu7OQ6e0Hpr8ppF1nXvCGdbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6415

Hi Nicolai,

On 12/15/2026 9:00 PM, Nicolai Buchwitz wrote:
> On 15.12.2026 11:31, Tarun Maddipatla wrote:
> 
>> [...]
> 
>> Enable this support for Versal using a pause quantum of 0x7fff
>> and RX watermark thresholds of 90% and 50%. These values were
>> selected through platform validation to provide sufficient
>> hysteresis and avoid excessive pause frame generation under
>> traffic.
> 
> Is a zero quantum pause sent at the low watermark? Otherwise each
> pause stalls the partner for up to 1.7 s at 10M.
> 
Yes. When the RX_DPRAM fill level drops below the low watermark, if the
last pause frame was a non-zero quantum pause frame, then GEM sends a 
zero-quantum pause frame which resumes the traffic.

During validation at 1Gbps, Wireshark captures showed GEM sending both 
non-zero (0x7fff) and zero-quanta pause frames. After a 0x7fff quantum 
pause frame was received, the link partner continued transmitting 
briefly and then stopped for approximately 30-120 usec. It resumed 
approximately 2-3 usec after the corresponding zero-quantum pause frame 
was received. The pause was ended by the zero-quantum pause frame and 
not by the 0x7fff quantum expiring.

>> [...]
> 
> Regards
> Nicolai

Regards,
Tarun
