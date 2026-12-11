Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796968539;
	b=mO8sT1aDVFSRaTLtsqtMcCiV+GLGu+x/pVBO8AReinFdgy9DQyTgTSsxlBrNEdYPTfyU
	 xB5r+vqnBW7NJe6LqPiSkbi2JchyZiDo51SR0S9EyDIovMUQXy2LIINC4DQUcP/3KXzpc
	 7efgWvOCPzntRLK1YqRMxE2sO0X5xf0Cd5r9wEVNzgoTx+xDlk0jcagoCX5EHQqhe4axs
	 k6ct73ZyXWNDmAByjbU43N2KcyKeX31C7ixbksefIjWDnXdh9jGNulCzXFShfxqzNcwxp
	 wKpg1jePVPNz8NBzlFCLp0qbUupV4j5Gz8vbYgGwHAj4iJbJHLVkoxIGgOzGx1IRU1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968539;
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
	bh=piy+At999rSi89SA8L7UByDgv6vPd36TC4/hFZ6GjaQ=;
	b=3vgut9+rpMQrEKCbxtv6wq3M4dk1iurPH6AI5eZzo2DblgUxp+HS9qq/OkfMmX70kUG6
	 f7CCIjEGo81lG9SoOuyhWyAIzJ0aqDk2/47wYhllvm6Q5kGrO6ypSFb4Gp1ntPPNY8r1O
	 QIexvNg8lMKFX+C5l5wBCfshZlozH1FT5mE/AnPjgjRUW3Iz8euxQTl+Q4R7P3+jB8Hp2
	 q4jrF/572xux+qm2cBJ3oQB3GqhWK8vd5uW/AZtoujWt2vOKxsHzdkDdbbceki/hFKcwP
	 omRv73RSM178azCoj+BwfeAu230lXpg6NXlweMJyRUMLlay9yyvS6/qttfvteiSS0uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d4l5DdJC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.60
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012060.outbound.protection.outlook.com [52.101.48.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CA0606A31D;
	Fri, 11 Dec 2026 05:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8CA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d4l5DdJC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HSIn0TGtJvy/sTxrGgUXC7gboPnaziffW35+21ldrIYAvS3ImQV2fu4vplnLeFru8VSiZyM033HZ5siDjGhA+NI0pqWQdQGIzo00jxSgJUa+zaC6TCYjMgXuNOM4U0tyUKYxl7xSG802fDtr9Q7BZnviGjH5hPTsT1nNEhmIkUl79MyfVz6/mEcVU2zA9nOWM0FSExLYhjzZuXUHlYMzGZTtRMiQygZPm4mUdkhKivkLZ1V6sYuqtuDTHL4n7W6g+2/nEtJWiLlZ/rlMfIKvIYTmEyDX2fA4EjT3/n/CUigQY9df6y5Pvv1TLEhwCei3Tmw4flqX7tsUe5CviBvvew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=piy+At999rSi89SA8L7UByDgv6vPd36TC4/hFZ6GjaQ=;
 b=O/VrWKdCc6Ipn9LhENLmGo0UXRtJADL3unvZhIpyJLkQ9SP35ESYHU5YuyJ7cbH/i2Sir6r6F38Hy8AQfTjqvL2LNlMUu1iFisfTfgQJey9E5lF9kvehSc7Ak8EjmUfi7DM/OzjIg0yVF/dHYbqmuZiLn1+A/Uad0VjtTx/b9XHTAl2I9scy7Xo/OsRrQ5S5PPJrUa1ZwER6IYZGKFGRiMye4HwlEF4qRYYQpvwZlxC4T7vhKMUnb8ckx8sJQuBMFHzzEXLmqkNVCo+NT82+oWsbnJtbgaIACabemm/6dWqIFYDITZCctHFKasUPjqTgOYPJoz1il5fBg3tuI6gQ+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=piy+At999rSi89SA8L7UByDgv6vPd36TC4/hFZ6GjaQ=;
 b=d4l5DdJCRlvIK0JUtze8Jg23Ks6NU3oa9LR2MHRdZjPPPwDuOhw43PLYUjgVnaUDCyLiWlqBE2DRQkGUGNih31mbLPdpRn+RINuYrfTj/2nFFFLs8ycUREdItIHBbZTbwxQVYYgIKiLOyl6ySpyYBAkO9o/rIqUnVJPmLm2iV7g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS4PR12MB740486.namprd12.prod.outlook.com (2603:10b6:8:4be::21)
 by MW4PR12MB7468.namprd12.prod.outlook.com (2603:10b6:303:212::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 05:55:33 +0000
Received: from DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543]) by DS4PR12MB740486.namprd12.prod.outlook.com
 ([fe80::7c61:8be6:5f57:543%2]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 05:55:33 +0000
Message-ID: <f680ef90-53cc-4422-98f3-fa031802c713@amd.com>
Date: Fri, 11 Dec 2026 11:25:26 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: xilinx: axienet: Derive RX frame length
 from residue in dmaengine path
To: netdev-bot+sashiko@kernel.org, srinivas.neeli@amd.com
Cc: radhey.shyam.pandey@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 michal.simek@amd.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 git@amd.com
References: <20261123164251.48234-1-srinivas.neeli@amd.com>
 <179553877690.3135.3125454257939180385@kernel.org>
Content-Language: en-US
From: "Neeli, Srinivas" <srneeli@amd.com>
In-Reply-To: <179553877690.3135.3125454257939180385@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN4P287CA0079.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:26b::6) To DS4PR12MB740486.namprd12.prod.outlook.com
 (2603:10b6:8:4be::21)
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
X-MS-TrafficTypeDiagnostic: DS4PR12MB740486:EE_|MW4PR12MB7468:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d1e135f-4cc2-4cbe-6150-08df574b5edc
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|366016|23010399003|22082099003|18002099003|10067099003|261022113327099003|261022075727099003|261021123027099003|261022105027099003|261021135927099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|5023799004|4143699003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	or9uQInXDymD2u83YxsP0QexcIrxSwLacNEle2qxdxb2WNjltaHVb4FgXT0oacvCATFTr4x6NrM3ykbAZgoIbEa8wkZ0botnl5Zg+uB4raY2wqFDkTQW80xpSSOwP5fNRogEccbvc+DJrxd55LBXiwKtWPXqjGRHr5QyBgPH9EIPmfbLNpj9nmRQxFFlDJ7Gb0TPVY8hVcYKFGJEPwQHcfXz4rukiJ5clDltbzFRvQ7mdzs7Ohdq0LwFVsI0hYovLCiQ00VathGzAqQyYckXDPICdIk5OhXL3a/YrPTibMkXTZ5yICt1xBIP2KzXDr/fhrejt1EBKwVnz+x7PvEGgBzkm7aMMDW1cKRvYJF0kziRCDI1sfdcCCE+e/s0FVRTEYaZgCEh9uoqGw5H7wDxb6t/cn82pNiBo6lNm4t2U5b79gDTjKIU/RlF/Tcvs46ofvnMwEscy/wXbKjciPdPBz8s3/IU5LdQQcKh3sSKFw3+qjozw4qc93ypn4NpVSYUF5gc6TdOHffP0UwSGN2cob6n97dM6ubw/fe8tgpzoRvjJhgp80+AP0aQiDyARbTOJMNPSzyuw9w4jnLW49Axjfde8hZvIKGk6RPmPeldfvUqy/dp3HmBGiSv4gwKUEfiiHfHvNGBwyvKmJWU+6d/9epcRJj2fVi4doPySO9cCKc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS4PR12MB740486.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022075727099003)(261021123027099003)(261022105027099003)(261021135927099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(5023799004)(4143699003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TXRNajRLODMzNjZaT2cyYy8vM3JSRnBHc2JZZ0RTTVEzbTNYTlA2OUNXZTQx?=
 =?utf-8?B?cHJ2NkgwcmxBQ05aeS93Q3hTZUFoR1ZmVXFxeEpRSUxWdmloZ1NQbkJPYjR5?=
 =?utf-8?B?NzhnVFZDVTdBS2JrZDlpb3R5OElCY1ZLQ3I3NGlxeWkvS2JxUHB0MHZrdTRG?=
 =?utf-8?B?TkxiS3ZMRGFwdk5ENEEwdC9YRHVuSVYzc3Uvd0N0QlVFKzhDYk4zS1UxQTln?=
 =?utf-8?B?c3dsK2lJV1lYbmozTnZTRjBMbGs2L0tlaUdJcGRoaXQvTjVTRXd5RkhIQ3JW?=
 =?utf-8?B?YlE2akxtUVUrMERlZC9URzBmbE9SSkx0cnN2RWswNWMxb3JiSVlvOUU2dldH?=
 =?utf-8?B?Vjc4RmxDcjB3OW4zOVZhZjF1bXE1MnQrNi9VSjh3RFNiV0Q4K3AzM1JFazVV?=
 =?utf-8?B?S1lJdTA1Y1ZuWUtoMEdkYml0ZkN5bHUxeHQ5QXlpQzBuOTEzMFZHTEMxZkZv?=
 =?utf-8?B?bzhRV1BwK1VSOFRNMEMvZmttSTRmSFJuYVN3SFFVa3lxSWN0MG9zdk81bDR4?=
 =?utf-8?B?Y1ZtYTJrSzFNVEtpREZpQjYxeGhKK1hpREdmSXZCUVBKWkFraEFEbmY1aWdP?=
 =?utf-8?B?VXNWeGpCN3BNeVJvR2pqUHBrcklSeXphOVhXczVBVklyRUR2elNOZDFzWnJD?=
 =?utf-8?B?a1NhVGxneE1wK3lnWHJBU0cyaUw5dEJUZUhDNTVRaUtHejFtTzM5MWwvK2FM?=
 =?utf-8?B?SUN6QWFjUE5EcTJOVDBicE5NMkFPMFZaQm11dzhOSnZnN010cnpWUFFLbEI1?=
 =?utf-8?B?MU8rQXJkT3NwQnlwMi8rUlRXMTVFYnJDQllqb0ZNK0NCd0Vvb2Q5aWo3QjRm?=
 =?utf-8?B?c2pHb1hGVXZmbXp5R2R0TzdCbnVHVVdaNm5VT1d1Nk5oWXJtb1FvOExkbkto?=
 =?utf-8?B?dFZRU1JYWmtmM0ZxVWdPOTFEa1NNR1dyK2FHTExrcjA4WHZQcVRMWG9OeWNv?=
 =?utf-8?B?L0VPNWtpK1JYSGc5NnRNL1dnWnRZSUttWTN5RDJza29OOUI4N0pBWVlUUVZN?=
 =?utf-8?B?eUliMGs5YmxBZUR0ZnZodTM5cmRaeGgvaW1HQVZVR3dkdzZBblA1VWdkVXRP?=
 =?utf-8?B?L0s2TS9SZUxTbjlvT1NZaEZjQ1E3VjBjVzN0a2FtNnBVVDlWSHBnSmh5ekpi?=
 =?utf-8?B?WVNtMkZVM21OcDBFbkhjN1kvaUt4ZUFxWEJtYitKWUU3cDJQayt2MkRVb3Jo?=
 =?utf-8?B?RGhScGRqakZmZjJzbk0rNU9jWjZSV25Eb1h6REZVK2tWSVVwSTV0NzFXdlMz?=
 =?utf-8?B?QUdacUZDZjdoKzR3L2djYjlsc3Blc0N1cG80S3lIcTBRRjJ4MGRoYkQydFdJ?=
 =?utf-8?B?a0kzc0FjK3NLUEVKdXBYVWYwdDExOGhBUWpaS3lSbU9XY1N6Y0N0RmJBR2NP?=
 =?utf-8?B?TFZvbnREYkRkVW41VnNjeG1TTlBsdkx2akhhMzc4V0dNUElDTXU3cE5lWHhP?=
 =?utf-8?B?UXFOODZBWE5QeitsZE9Cenl1WW1qaCtyV3BDWjI1QVhQVGpWSnlXL05pTk1v?=
 =?utf-8?B?bktxWXFQTTZ1cTlRL1hMbzJJcnJrTzcyTHRFMWtxZzB3YzFPV0lRRG9DNjhD?=
 =?utf-8?B?VnF6NlFyTmtoYVQ1QThxMGNMNlZMWGNRWFRxbWNpRVBxeEU4YU8yNGNvWmhJ?=
 =?utf-8?B?RFNaNWxVWmdOTFB6bUVBTUFabUFpY2tTNjh2T081TzdocjVlMFRucERnMERG?=
 =?utf-8?B?UDREZXpmS0tOdzhIMFN2RzRhWUhaeWVzaXVkSmdKcGQ0WDZCZy9SRVpBbFQ3?=
 =?utf-8?B?TnNzbGRhV1lmcVFpendtbUtTbUpPMnM5bzJsalh2a3BLY0wwWVBNL3djN1g4?=
 =?utf-8?B?VDVDMjZuWHR3K29mbTlkSUZlS3AxeWprRDAyb0RUcmZrZUt1RW04RE0wdzhO?=
 =?utf-8?B?cjA2b2VzVEtIOXpYeWJ4ZkNrS2pQN24vSGs5SFExZGFwUHlJQ1htUlRkYm5P?=
 =?utf-8?B?YzRjNm5Yd3FRc1o4R0dHdWZoTDhlNGYzL1lYUG5LRThORysxM0hJUGg5L1Rv?=
 =?utf-8?B?MmVxU2U1YzVITTJNeXlkZDhnMjVaQmdsZWtSM2VFRTJvaGEyNGZGa3RoWVR0?=
 =?utf-8?B?NEtneFcwTnlTVG1kNTg1VkErVFR2NkhoZXpPQlpLT3d3MmxablBVTVRMWHE3?=
 =?utf-8?B?QzdLbkhnd2w2NU1wUUo1N2pDSjZmblRBNy9NajBzN1JGZTZZQStlelBLaXRM?=
 =?utf-8?B?QXpPeVI4bFgzbXZ1ZW0vNDRTSUpuWEt3UjBwelhiNzhKN29ocWhJMmdEd3F5?=
 =?utf-8?B?OEZ3dVRVeVdpcUNKOTllbExYQmErck1laVQyRXpuYUN2SVlXSGduVmlNdjhu?=
 =?utf-8?Q?sP61eT6cfBsWaiVD3q?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d1e135f-4cc2-4cbe-6150-08df574b5edc
X-MS-Exchange-CrossTenant-AuthSource: DS4PR12MB740486.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 05:55:33.6801
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aZamhwxOKVWst/klp+PvzrhhA2wVRv7u7zBsz/vh9ThpFjA8xkuiYvqxJ1VAozfg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7468

Hi,

On 11/24/2026 10:16 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 2 · Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The commit message says the residue-based length is "correct
>    across all designs, including multi-descriptor frames".
> - [Medium] The commit message says that summing the residue over the
>    chain gives the correct length for multi-descriptor frames.
> - [Low] This patch fixes a real, user-visible RX failure in the dmaengine
>    path of axienet_dma_rx_cb()…
>
> --
>
> net: xilinx: axienet: Derive RX frame length from residue in dmaengine path
>
> This commit changes axienet_dma_rx_cb() so that the dmaengine RX path
> computes the received frame length as the posted buffer length minus
> result->residue. Previously the length came from the APP4 descriptor
> metadata word. It also detects failed transfers through
> dmaengine_result.result and removes the unused LEN_APP macro.
>
>> diff --git a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
>> index 7e83c4b5f1931..5b4998e2ca148 100644
>> --- a/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
>> +++ b/drivers/net/ethernet/xilinx/xilinx_axienet_main.c
> [ ... ]
>
>> @@ -1219,30 +1218,27 @@ axienet_start_xmit(struct sk_buff *skb, struct net_device *ndev)
>>   static void axienet_dma_rx_cb(void *data, const struct dmaengine_result *result)
>>   {
> [ ... ]
>
>> -	/* TODO: Derive app word index programmatically */
>> -	rx_len = (app_metadata[LEN_APP] & 0xFFFF);
>> +	/* Actual length = posted buffer length - residue. */
>> +	rx_len = lp->max_frm_size - result->residue;
> [Severity: Low]
> This fixes a receive failure that users can see. Should it carry a Fixes:
> tag and go through net rather than net-next?
>
> The line being replaced came in with commit 6a91b846af85 ("net: axienet:
> Introduce dmaengine support"). On designs without the status/control
> stream, the old code had two failure modes.
>
> If the channel has no metadata_ops, dmaengine_desc_get_metadata_ptr()
> returns ERR_PTR(-ENOTSUPP) and every frame is dropped here:
>
> 	if (IS_ERR(app_metadata)) {
> 		...
> 		dev_kfree_skb_any(skb);
> 		lp->ndev->stats.rx_dropped++;
> 		goto rx_submit;
> 	}
>
> Before commit 8bbceba7dc5090, that ERR_PTR was dereferenced instead.
>
> If metadata_ops is present but the status stream is absent, the invalid
> APP4 value is passed straight to skb_put().
>
> The stable trees that carry the dmaengine RX path won't pick this up unless
> it has something like:
>
> Fixes: 6a91b846af85 ("net: axienet: Introduce dmaengine support")
>
>>   	skb_put(skb, rx_len);
>>   	skb->protocol = eth_type_trans(skb, lp->ndev);
> [Severity: Medium]
> The commit message says the residue-based length is "correct across all
> designs, including multi-descriptor frames where the residue is summed over
> the chain". Does that hold for a frame longer than one posted RX buffer?
>
> axienet_rx_submit_desc() posts each skb as its own dmaengine descriptor
> with a single sg entry:
>
> 	sg_dma_len(skbuf_dma->sgl) = lp->max_frm_size;
> 	dma_rx_desc = dmaengine_prep_slave_sg(lp->rx_chan, skbuf_dma->sgl,
> 					      1, DMA_DEV_TO_MEM,
>
> xilinx_dma_get_residue() only sums the segments of that one descriptor:
>
> 	residue += (axidma_hw->control & chan->xdev->max_buffer_len) -
> 		   (axidma_hw->status & chan->xdev->max_buffer_len);
>
> So the residue is never summed across the several descriptors that make up
> one frame.
>
> When the MTU is above 1500, axienet_device_reset() sets max_frm_size to
> mtu + VLAN_ETH_HLEN + XAE_TRL_SIZE and enables XAE_OPTION_JUMBO. No maximum
> receive frame length is programmed into the MAC.
>
> If the MAC then accepts frames longer than max_frm_size, any L2 peer can
> send one. For example, a double-tagged frame at MTU size is mtu + 26 bytes.
> AXI DMA S2MM fills the current BD without EOF and continues into the next
> BD, which belongs to the next descriptor and the next skb:
>
>    first callback:  residue == 0, so a truncated max_frm_size frame is
>                     passed to __netif_rx()
>    second callback: rx_len == remainder, so eth_type_trans() parses bytes
>                     from the sender's payload as a new Ethernet header
>
> Could a remote peer use this to inject a frame with its own choice of MAC
> addresses, ethertype and VLAN tag, getting past hardware MAC filtering and
> VLAN separation?
>
> If the remainder is shorter than ETH_HLEN, eth_skb_pull_mac() silently
> fails and the short skb is still passed up the stack.
>
> axienet_dma_rx_cb() never checks XAXIDMA_BD_STS_RXSOF_MASK or
> XAXIDMA_BD_STS_RXEOF_MASK, and dmaengine_result does not carry them.
>
> The missing SOF/EOF handling predates this patch. Before it, APP4 on the
> EOF BD held the full frame length, so skb_put() hit skb_over_panic(). With
> this change the same input instead becomes silent frame splitting.
>
> Should buffers that don't carry both SOF and EOF be dropped? Alternatively,
> could the MAC's accepted frame size be limited to max_frm_size?
>
> [Severity: Medium]
> A related case can happen inside a single descriptor. Is the summed
> residue still correct when the dmaengine provider splits the single RX sg
> into several BDs?
>
> xilinx_dma_prep_slave_sg() caps each hardware BD at xdev->max_buffer_len
> through xilinx_dma_calc_copysize(). max_buffer_len comes from
> xlnx,sg-length-width, which can be 8 to 26 bits.
>
> Nothing in axienet checks lp->max_frm_size against that per-BD limit. Two
> examples where one descriptor ends up with several BDs:
>
>    width 13 (8191) with MTU 9000 (max_frm_size 9022)
>    width 10 (1023) with the default 1522 byte max_frm_size
>
> AXI DMA S2MM ends a BD at TLAST and starts each packet in a new BD. The
> legacy axienet_rx_poll() relies on the same behaviour.
> xilinx_dma_complete_descriptor() only checks the last segment:
>
> 	if (!(seg->hw.status & XILINX_DMA_BD_COMP_MASK) && chan->has_sg)
> 		break;
>
> With a frame A shorter than BD0, the sequence would be:
>
>    frame A lands in BD0, and the descriptor stays pending
>    frame B lands in BD1, which is the same skb at offset BD0-size
>    BD1 completes, and the residue sum gives rx_len = len(A) + len(B)
>
> Would axienet_dma_rx_cb() then deliver frame A followed by len(B) bytes of
> stale buffer data, and lose frame B? If B is longer than BD1, it spills
> into the next descriptor as described above.
>
> The old APP4 method was also wrong here, because it reported B's length
> from the last BD. However, the commit message explicitly says the
> summed-residue case is handled correctly.
   Thanks for the review. Both scenarios (a frame spanning several RX
   buffers, and one descriptor split into several BDs) are possible, but
   they are not introduced by this patch. They come from the existing RX
   design, which does not check RXSOF/RXEOF and does not validate
   max_frm_size against the DMA per-BD limit, and the old APP4-based length
   was wrong for them as well. This patch only removes the dependency on
   the APP fields, which are not present on all designs. I will drop the
   "including multi-descriptor frames" claim from the commit message in v3,
   and fix both issues in a separate series.

pw-bot: cr


Thanks
Neeli Srinivas
>>   	skb->ip_summed = CHECKSUM_NONE;

