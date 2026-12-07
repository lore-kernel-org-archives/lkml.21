Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.114
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796628398;
	b=oAMSlq5Eq9XtKHKfCFoaUS3fCLUvkF2Se9xAvgEcMAX0cJ6H6/0NCBXiOFpelbMJaBiq
	 sXtYz2eHQAOHe5u/6MoF4XQw5Yp7GMiqUlbW/PefuQoSK/7cUrvikUmyody4yy+f2Rz/i
	 qDubRAJxxuBpOEPcPlc+LpUhxDLibwt77hJoc/Y3jJ1UABg1ymjAiAYIXjmPD2eehmBs4
	 m68e4OMycyJ0i5Ngw4rkHEt6b5XDkG2ae0QdHS0GvQiutRqcEDwjgOcry6n6XmQyI0GXz
	 otjfaQ09hq3bmad99fnbsS3rCCmPO70yjDCsPPjOjHoq3ktj7icAXK7tUN6zNiuyI/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628398;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=KZ7OxtEPsQsppnGQWq89Sjbhq+gnAva4dVCUkPBnouk=;
	b=Cs644JP+A2HamR+oxwZ8/WqZkf9Pr8eB8rYwT+V10RMtBUfTlzIkq04ykoMMpcDksA1s
	 NE2e/U++RiTegHYT8Y666NnpZ4jzz9Nze/D27YvoZSAcyN3pcvhUUlbZt1PWDB0+6q74g
	 b+JlfzTRFH3Akg2XHE/OtUXF/gKRNkPQnHJbVHzF/IutsoHk5FAlIVlleuyYPV6BLhih6
	 5JxezdLkfc9csUfd/w+FA8tUWwYBHNqAIN+VbIuxPp7oPvpk73NDxQiWAJgY/BCTxbAnZ
	 2yrXe1xis6H3BjdD/g1vcy6PsbLXMYPenr2GnFqbT76FGr08lZTE9jnHpPbqbnb/jAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vaisala.com;
	spf=pass smtp.mailfrom=vaisala.com;
	dkim=pass header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=o0wOGXgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.114
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11023114.outbound.protection.outlook.com [40.107.162.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490C1606A31D;
	Mon,  7 Dec 2026 07:26:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vaisala.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vaisala.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vaisala.com header.i=@vaisala.com header.a=rsa-sha256 header.s=selector1 header.b=o0wOGXgA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QqM4fyJ5iYepKLZLZ1W69cA+R9emWAkTTTXyY9izorLrdRv6UXG6RG1Oqkv2Eh2Koe8jKVCZwrVSrJBoN4A9dukGZMb9O6+YwU3ZGKFTVKUx7R0ONLxYXmnZ3aCx7jnLOb0ydeWL1yktyjGUHXlpWtEn26EYJlqFriggctD3qubGtzaX3sF4U/KXT4Cwrp8Dr6IN8tX6jqeSjzsXjSDnUOLSvrqprtHmn9/2DRA2qilnfCFho/FHCu9IHLJAFdqL3P4+gQoZLFteYjpl27rm/y1fJ5mes6UCQM2AhPLzzpwAZhoxFpYf5TZOgzrzrV+dMpjfcIAJHKiZjcTUWEJbKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KZ7OxtEPsQsppnGQWq89Sjbhq+gnAva4dVCUkPBnouk=;
 b=AcrDms7MEYRl3QPEYXnlv1HO0BK76xYlQiiAm00eNF7r83DrSxSrD+qcirrWoEi4e/+dexzAwWEvdgNk2IQz6R1ZZP6lok41IBzFTeJL0/AuEls8iPy2/JnEXrmL1iHwmK4AgRQTrU+yrK1LWnxo2mUs3tiWAwbbgzgKyfrZ/ohBZdtwfWLOu6eMcnM7NzXQhOIc8+cEjX+GCkfn0B9TaZmI+71aQHSgG1gmeY6tnrxjFuSJXihiWVO+BQT9zY64acnTPS2EB4O+ryoDfXF7i3+gzmqT4AHoLgfjtc+xYbPRYkFmzkEZGCrRXIw25BIOsni1eoo4Yb0mvQniC8kdpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=vaisala.com; dmarc=pass action=none header.from=vaisala.com;
 dkim=pass header.d=vaisala.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vaisala.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KZ7OxtEPsQsppnGQWq89Sjbhq+gnAva4dVCUkPBnouk=;
 b=o0wOGXgA4Bw8c0/xL+RkFXJuH7AKLZqi4nrYamv5bYgseN3sUCqJ7r7fSRVbPEyRZ0fgewnXwZJYXj3Ruezc286tsarlS0bgDJ2+KXqEWGXher/nTl9rL4UdsdboZ1a6fNFHC0jVRIVLpVYo3XyiihIbGbzcaQaKBBay9+EeJORLvMyUhmTG7KbU6rcNLj021fK8aS4kZfNV3mh2mY+YHs46xmmTB4RePeImqXZPH1MyuUynUnsyNJD1ma+8Lw+vHosjLXcIxfnfv6TAwr3hatMsyFJ0I8hrN0eiK0TOZWoUBhgwr+ihLr0x/js/0ajBZE3kpxcW5qtMKieP/kYeMg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=vaisala.com;
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9) by DB9PR06MB8957.eurprd06.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 07:26:31 +0000
Received: from AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583]) by AMBPR06MB107719.eurprd06.prod.outlook.com
 ([fe80::6a5e:f07c:3763:6583%5]) with mapi id 15.21.0662.004; Mon, 7 Dec 2026
 07:26:31 +0000
Message-ID: <919b0223-b4e3-42b0-8fa1-045bd4b1f22b@vaisala.com>
Date: Mon, 7 Dec 2026 09:26:27 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v5 0/2] mux: gpio: Add optional enable gpio
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Rosin <peda@lysator.liu.se>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Conor Dooley <conor.dooley@microchip.com>
References: <20261120-add-external-mux-enable-gpio-v5-0-0b622c1a76f7@vaisala.com>
 <5e599725-2623-4123-933b-c53c277bd7e9@vaisala.com>
 <2026120756-lying-turbulent-c0bd@gregkh>
Content-Language: en-US
From: Tapio Reijonen <tapio.reijonen@vaisala.com>
In-Reply-To: <2026120756-lying-turbulent-c0bd@gregkh>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: GVX0EPF0009E318.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::4b9) To AMBPR06MB107719.eurprd06.prod.outlook.com
 (2603:10a6:20b:819::9)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR06MB107719:EE_|DB9PR06MB8957:EE_
X-MS-PublicTrafficType: Email
client-request-id: 09bc291d-1475-44d9-a37f-073b573919c7
request-id: 174f5305-4567-480b-a3f0-08df54336a1d
X-MS-Office365-Filtering-Correlation-Id: 174f5305-4567-480b-a3f0-08df54336a1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	J1L4cSq0SXu1baVTb8hHnmzckq4KE8Nlxrnk6xQPWbiv7FF3GmVtpkrvT7KJdacN12xpUdXPtGVL4rPVVMahDGGl9xL3aVB6jZIhg83z9UlkWOgHRQUfomRFb4Momu4iWCXVcwmQT3D3q5w5Pr5KikcA9+yfrCY4r2HiyMMKbY2Ym+9W2LhpFn98JftxuhQXGBezEOc8P1WZ5k1iwO14VoO/Z8kkd8WulPqarrm1ed3UDEMBX0uWGEd2GGpUQUwrMZBCiw7PP7oMBoyMqob+049B17qQKiDKt8QwblNLZ4l0ku1/Pc9XkxXhjx7WFptzPrUMNHsKK7s63pG1E43sEMpREDTnrbF5IgXaeqkYgNDUPMgmiqdF8tMI1zvu4aAqem4RGTG5P8W3AzqEJekFF3S1fxBLM2cnnMUBC9ToCqkJ1/pl3NK/fSe+H5x9Jy4FHbYfpoueIO6TitRuQSbgzgtWdmrgjURaTfc15wiVofcNvtgTp75UEEH3ka3sFg8R+eMUVno/LsMacCks/6ucvLA8nVFZafUrhVgpVCKfDBgTHQBH+69/J+t1pQ48su8uAtHgusfo49H2HoK3c1KGVp5FSLmxvLvvQPamIQIMp5U0pUeD2ExlHjNwBmJQRMSKP0Gm3mDNO3un0F7YwraJZKCHmoM0U+mY4+LsQ88e5iM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MTNDY1N3VVcwK280TzZwMlRLUmRXSlVmZDBQd2hqUDFOYTY1VVBKdnhyTy9R?=
 =?utf-8?B?L3Fkb3BxbmcvSVF4NCtiYXdwMnFYbjA0YVpaUUdjMjdyZ3BhWm1TVFVCNkhE?=
 =?utf-8?B?bXZCWXc5dU1MQmJSZFdkekhiVWJ2NWxlOEsyQXViOTVyck45ZEJWWWxreXp5?=
 =?utf-8?B?akxic0kwOXJVU0VMdjh4ODZ1RmhwalhkcGVvQ0VyVFdCV0hzc0t3Y2tGVGc1?=
 =?utf-8?B?cDFqNUIxL3pHZU5DT3FBKzBCckl6dmVIblhiUUxlTktSd09NcCtBS2hQU3Ey?=
 =?utf-8?B?NDZvN20yWFhFVlpTaDhSYnUvVDRtRTg5VWk2VkdEZVVTWTNMNWQvUWZRejRY?=
 =?utf-8?B?Sm1zaVRwWW5FM1VxMlVuRklTNDFHMjlXMlR2U1UxTWROVlRONTJWSVg5cWdv?=
 =?utf-8?B?Z1NyY3dFTStaNTNZTm1XWkFHQjk4WHNYRVJtdzNBZWtLVWxzZXFHbUVXSUhH?=
 =?utf-8?B?OFZWa3JBWWsyWVZtWWtjek50b2JmWGpVcVk5bW9QZWxIOGd5ZWdsTkNJVHVC?=
 =?utf-8?B?aERHMTFnVEJRcklaQ01iUTNnVHVON0MwSGwvUExkWHJUQVRSWTJLVnVaM2tJ?=
 =?utf-8?B?a21sRjNrbTRXS0MybW9oVjJMWHJtcVc3R1RmUFBZUHVuZFprK0E5a1NXdzZJ?=
 =?utf-8?B?clc1Vld4czVXUHVOR29rVnZ0TkhqdGIrUHJPOURSNURwV2N4SndEdjRzQW9p?=
 =?utf-8?B?WktHOHFaSEJnQXprMlFMSFBsTEZpQVFodVgvU3FmTzBSdjAwOGFVZCtyekxK?=
 =?utf-8?B?dVhIQkRGMVIvenIySTJseEtBYWhNYVMyYkVpcElyZjYxZkovSUZDOXRJTHdz?=
 =?utf-8?B?bDNIR1BpQklQWDFoWGpGSGFtc3pNL21CNW1NYSs2N2xVQWMyd3pTZVEyMFY1?=
 =?utf-8?B?VVByRElPeUYwU05Hd0FYSjgwTkxCUzdQS2I5TUE1TExjUWN6dFdtUmhPZ25S?=
 =?utf-8?B?NnZFVHVmRzA4WmpXSGdCM3hwUGdlNlFxRWZTSWhqWTZ4dzlJbm0yVkl1bDFu?=
 =?utf-8?B?cGI3WW9nb0tGM2hHS01vRmhXclN3NFlIVDJwYjFQaU5kQ25NWGxWYUM4R2Nh?=
 =?utf-8?B?NU9CYThUN3VqbVJ4eXcxalAzTlVNWUtZbEpNb1h3emZ3YXBMS08raWlucnBx?=
 =?utf-8?B?NlB6N1laUFdMb0V5UHZqWFgrRnN0VnVMMjluTFlFTm5XYXo3OWx2dnNDZUpT?=
 =?utf-8?B?M250VnJzSy9TekdWQWFMYzR3amZKWWh6VEZtUWVJUHRNNUlQaENwNXI5dGxr?=
 =?utf-8?B?WjltOWI1WW9jdzhSNG9YdVZNdGZHNmJraHlOR09GNTRRcENxOVhVVGFacnRE?=
 =?utf-8?B?SzVFTnV2NHU5T3VnU2Y2Yk1HcGtGR05OYnNQVFdpbHd3VVRwaWpOZnRiRlZy?=
 =?utf-8?B?TGRhUmUvS1J5aDRvMXFZYnVVTDlqWFlseEQ5QzgzTHQrYlVENzNWN2ZVc0lB?=
 =?utf-8?B?aXlVb2hnSk1vaG5ZZjVrMDRYdjA0eTYvdUNmNVJLMHRmR0ZuWEVOV3FIK2oz?=
 =?utf-8?B?YlpiR0hZSmhLaDRpdVlORzNHQUs3MXJCQnR6ZUZISDRRbWhyVjZGU2ZpdTRw?=
 =?utf-8?B?MjdjeU1BM1JHZ0UxVTNIZzR5N1g2b0c3bThJVWRSSEpWZC9zRUJkSmZwQ2ZB?=
 =?utf-8?B?ZGdHbWVYUFFxbjBIYnRWNkJ2OWFZWkl3QjArb0xTWms4QUw0NEFrcTRDM1ZP?=
 =?utf-8?B?VWM3NFl6blJMZTlKbFVJMk5Nd21iYkZXUHBHMlJsWEhpeTNpWGFMbjErcTV0?=
 =?utf-8?B?SjgvRkZPNXVldGdCNm4wd3hHTGZsSS9zekJCbEJOOHZkQlp5MTA5WHdPRUM5?=
 =?utf-8?B?NWZ1WUF4U0JUQWJ6ajI5Wlp5U0tPS1FZdW9hK1cvYTZncXF5ZmpNVm95bUpF?=
 =?utf-8?B?TUs0OVY2SVF1VG9XYlFaa3JlcVJva1NGeHdJWm5kU09DeGFMWlhsODlFNWtu?=
 =?utf-8?B?UWZ4V3M2M0syN1R4NVJnRjFrcW5KNmJhd3lnUEgzbWhrR0YwaU9zSS8xaGhC?=
 =?utf-8?B?SnpYSEFnQ09TTU9KRmhVTG9OR29PcEp0eGZvWmZDZU9JdEVjczlxVmkyM1do?=
 =?utf-8?B?d1dRdTI4NWhnVVBOb2x2T0hUSGg5KzNIMHlPdkJEUGNvQkhFS2ZJenFLQk4v?=
 =?utf-8?B?UTRUcllyWnNqSzdqR0JlZDFkOWlhVUptK2lSamh0NWNMN1ZreFJDZkZVTHRE?=
 =?utf-8?B?RHhia2FTczFyRFlrbHpDeDE0WE56T2Y4SHRDaHRIdXgybUpIR1NlR1hZa1ZN?=
 =?utf-8?B?QkVWVnRvZGd6WnBqbW5CZkY5UWNHVjByQWR5SUgxSml3MXNkbVVLV3d2U3ps?=
 =?utf-8?B?aUFLK0ZhblV4UXlsbmZaSGh4QzFSdkljWUlQYXZqallxaVdFNDFjU0RuS2lY?=
 =?utf-8?Q?/GFAE5NPI09R6Ttw=3D?=
X-OriginatorOrg: vaisala.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 174f5305-4567-480b-a3f0-08df54336a1d
X-MS-Exchange-CrossTenant-AuthSource: AMBPR06MB107719.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 07:26:31.0943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 6d7393e0-41f5-4c2e-9b12-4c2be5da5c57
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1aD8CPg6er9zCwpOK6EOGBYGlFMrW0SJC1uLS1axgGQEpFkrPyjFETxTpxGFYBn18H9cXcmsHeP3/KuXgqrnHcnSlBuByIp7bz4oNHeT0Ws=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR06MB8957

On 12/7/26 01:20, Greg Kroah-Hartman wrote:
> There is no context here at all :(

Sorry about that. The series is two patches for the gpio-mux driver: a
binding patch that adds enable-gpios, and the driver change that uses
it, so that an analog mux with an enable input can reach the
disconnect idle state. The cover letter is

  <20261120-add-external-mux-enable-gpio-v5-0-0b622c1a76f7@vaisala.com>

> Who is the maintainer of this?  SHouldn't it go through them?  Why me?

Peter Rosin is; MAINTAINERS lists the multiplexer subsystem as "Odd
Fixes" and names no tree. He reviewed v2 in September and has not
replied to a later version.

I sent it to you because that is how mux patches have reached mainline
lately. In May 2025 Krzysztof collected the pending ones and you
pulled them into char-misc (tag mux-drv-6.16); that pull had a
gpio-mux change of the same kind, 12d3c69ba273 ("mux: gpio: add
optional regulator support"). Since then you applied them directly,
for example

  4863cb2b0f50 ("mux: mmio: Add suspend and resume support")
  3c4ae63073d8 ("mux: mmio: fix regmap leak on probe failure")
  88cf8a9ad32f ("mux: mmio: Zero the allocated memory")

If that is the wrong route, please tell me where it should go. I can
also resend the two patches if that is easier than digging them out.

Thanks,
Tapio
