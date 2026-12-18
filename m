Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797573834;
	b=bhGc7Ra41BOwW+rEdJWt4LZBFStdG3xvXaoPbugYnoiHWSw0JMClCBMnB/UxAnRryt2A
	 OhvK9ElrXYBQibBUwTWYlasExhhkm7mKyuINUDFtYrqjTZRDdw6Fa+Q0eolxhM8/DfR15
	 hkiLehRIpACI7Q5G2rCDNgIRho0zj9mzIcXpIT2jynZPpesVI2a4SyKp/aoyKPZMNCi6n
	 0NghttycT9nTa08wLXieZ5Li3fsehiBujHgw4dzOhBMByJ+iLAK1zb0tU8SC3VUkxyU1E
	 qTE/MCYCs7i/eM7zBqiE0C0EZMY304ETn0Q06o+Po+vnqgARrCT3WqbhSli7tF1et4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573834;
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
	bh=MEqd538DjANnW+eHouFgB5nLFDt8Zx+3OtAtOND2x/c=;
	b=e5U3eMt4KFc7hniC6zPFmj+kMhfDMh5vhxwSyzdys7zp89L/Nf/hclT+aiqowwcBWZVQ
	 h1oqsBaZZpn6OPMODpih/SS1448JR9JC2nYyiSE0lWTwNJ7ji4RLBhAgjLsXwR3T7fyDx
	 icfe0NcpBgu4L4Ac3uMNpD86a3f0kQm2XdpRDJXXpocl8K3vi8bEx6FTgOf+Q23XiR4kp
	 mJ2t2l5KZMiBMxASAaf14ktyysVrDfPDXB5SyGQtfhEdJIvGjbgOLmVWBkjVfCW4KxMlH
	 1mvFX84GaBowEO6GdEYbwvbhd2T1YGqV5SAPwm40hl/hKA3UlS8QV7wJNTqjZhHUihg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L1gyi1YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.31
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010031.outbound.protection.outlook.com [52.101.85.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549F0606A31D;
	Fri, 18 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 549F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=L1gyi1YR
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GHcbv6Fufcu3VUTJFWP8MoJaXF57Sb3lpx9AQJODyoCRtHAYxgIC+rtHyI4WPGZRj43cZp5UxtD+GNQFJerAICGrW7meSuC3rVL7mqtVRbFto2iMPrlJkIuz+mFIFSaTjIxdfPZTxsKMUmrR1257JbiGyTyiV+o3ipaeNIy5Y0z8+WWZ1N6eZEdTDTpjTc03zaMuLaYko7O/ehtPtCRzoOUrnaV9egRc7l60TtGYGTKQLRKRJ6E52p6LPxc4y/Rm1unkIT2z/TyRBcC2ktSp5Y/mKJoy+tq78mjzO0WRMn+T2YYOr26RebzK+7u8y3W9NxFoRVd9ShfxQQoAS2B4gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MEqd538DjANnW+eHouFgB5nLFDt8Zx+3OtAtOND2x/c=;
 b=gLVvxWo6QS2l0CAaDc0pjtd4/HpwkHmKu+ZbmKsCZYfeb9JM2L8H4A8t3RsGEGZaDlVvOVqETK852RTLXsetiFZ9NGKITuO5bdzisO8NLWfA5mAOcjXNVWRu6pBBg6SmO0EIeS3NOamD3/4T1k6/v+CnAp1etdns9bIqztaUsBeVGu2UA4k5n1C2M7oNf2cB7nMYyXsSIlEtDB7f5on8hfzdlR9sHV2r562+PTvDsbIuVCJsrVaAlt1dmLijYqNgonbmGO631nSWgXmTrgTqOIkZMfebipuBnqczXiAPIwgOc/INGtXJVgEKFvOHlTqIZiAkpuGwpOwARq3gYS9tbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MEqd538DjANnW+eHouFgB5nLFDt8Zx+3OtAtOND2x/c=;
 b=L1gyi1YRyGTQkWqroDOR0RjrnmdlgnGvNR2G5HfDXz2cC5WhIKZ4WZHLtzcFvUFK6vZrmobp8FQ0YerRQRztzJGKKvigo+Cd7PePVdL0i0M3rHmJZuMvP1H/vXkOECrBlrtt7P3Y93QT0dL3qxbF+woCkRNhzKXCYm0kfM+UUbIqkIqXIdYATEXsqe5iF6Gv4SLVLtx7B4tkao2N3XGcY882dNs0vVcRg59OiQB6cF6kaLxnIAp2lD+PjhUPkkuUK7Ri1U0ZCVqjrlOA4iu2B6ARoZCr7o1WEbBnvhXWT+n7OE/wN/naswrb/U+Anf64dAyjq2nNNq5pXGYwNXfT5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15) by DS0PR12MB7874.namprd12.prod.outlook.com
 (2603:10b6:8:141::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 06:03:49 +0000
Received: from IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f]) by IA4PR12MB932075.namprd12.prod.outlook.com
 ([fe80::5a6f:1f74:6ccb:cf2f%3]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 06:03:49 +0000
Message-ID: <0e5acfc7-26fb-4125-9f13-83e6bfb889fa@nvidia.com>
Date: Fri, 18 Dec 2026 08:03:46 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V5 0/5] net/mlx5: Introduce mlx5_nodnic, a driver
 for DRAM-less NVIDIA Mellanox NIC functions
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Carolina Jubran <cjubran@nvidia.com>, Gal Pressman <gal@nvidia.com>,
 open list <linux-kernel@vger.kernel.org>,
 Shahar Shitrit <shshitrit@nvidia.com>, Simon Horman <horms@kernel.org>,
 Mark Bloch <mbloch@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Dragos Tatulea <dtatulea@nvidia.com>
References: <20261214094222.264902-1-tariqt@nvidia.com>
Content-Language: en-US
From: Tariq Toukan <tariqt@nvidia.com>
In-Reply-To: <20261214094222.264902-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To IA4PR12MB932075.namprd12.prod.outlook.com
 (2603:10b6:207:12d::15)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB932075:EE_|DS0PR12MB7874:EE_
X-MS-Office365-Filtering-Correlation-Id: ab310932-48e5-4ef9-5ff1-08df5cccaf50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|366016|376014|1800799024|18002099003|22082099003|261022105027099003|10067099003|261022075727099003|261026121527099003|261026140227099003|261028144727099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|6133799003|11063799006|5023799004|56012099006|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Gd5n4Lll77ZrYgs+sjGpTQOlfnxH+x1m0MH8v/MONl8FHLLBE+wFnQvIxbrL/OJXUk4o9JyWLZYjaOB8S+XSdCaXd3zP6g0VVeEk1qIKC2q5oYUyD8R558yKB+sqTYdff1USDzupoy3IcoMEyIVTzWQL8sQ8Y3VkxVH77S1XXHKFk3LTnZcajA3O0X8bASOWNEYJrf9J0KMHJtuJOybW+gPdTtLu8xAi09Sbx4VMZCYjATjPhX8G6jVprf+BIRk2mINoeNmgJDtLg9fyGk2z8+ZzeLgVywDdKCYAz8pfjh0bqv4niXpOKgqFX/EDnud84uMfwgRnyTOcP77ObSlqC/erRt4yvZl3xmUjINhURgkOYEkwJjL4UqKkVvUZofrSr1wcEomB4n9Ez5mk1P/q58EYKCpO0YeHSZuChjnL7mxdB3MS/oPQivgsWQ5KUz9CbktEuJNObJX9r8aI7XijIszrh+CpcS+pjnzoneNOsCS2odfXCJ583ylZ2kAHRln2ZT2KZqyo5MHsxZnvk9KVN1GMnhoijEur0wC9/8oWw3EsoebmQcbRETXrAvoNJDsRgm848uv3ulTcMrqB6APzvVXPzDFkl0vkkAWdN7QrZZ/1pgoN1CFNdXuzB4/CZ6y6D+fjvW/zLNePl/YUIWmfW2lbWipWuGidD+rix9JtFUY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB932075.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(366016)(376014)(1800799024)(18002099003)(22082099003)(261022105027099003)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(6133799003)(11063799006)(5023799004)(56012099006)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dkttdHFMY1QyMmhNYmM1WTkzaUZYblhGT2xBZGpmdFBjT3lqbkVnbnRBcVhB?=
 =?utf-8?B?WGJhTTJ6MW96SGxyc25JTGVESG1oMTAwNUdpWU1Nc0xvTzZsRXdQdFhGY1pX?=
 =?utf-8?B?RXdiV0RSY3FKZ2tWNXg4SWE3OW1EMVlvTjZ3YktvUnVUb1p2TktmbTM2cnF2?=
 =?utf-8?B?dk5PRjlEbXRqNzlXSXI1NFIvcldCZDVBOWNqN3NkY0F3QmlCNUZiRmlNaW9Z?=
 =?utf-8?B?MnU5WXViMGtiNHRRRmtqaEZBby95TUYzVG1RKzZxek85aVNNWllJb3RReCtj?=
 =?utf-8?B?Y1k4cy80b0JNZUhPaTEyNjZmWTJFTU1JaDRBSDNWdkhVWmJVMmljTXNSQ3Fo?=
 =?utf-8?B?NkFZYlZ2T3BOR3NwdkpucUhTcUhDYmU0Zzdmc0tBVmpRVmhZMkxOL0xGUi9Q?=
 =?utf-8?B?S1lxK2hDUWtOeTMycHl3dithd3drQnJQMGpGamdxbThZclZqRUo4VkJ3Q2di?=
 =?utf-8?B?ZkF3V0ZEZk9vL01RODdFalNNbGwwSnRjUU9yTkpvNFpkeUgxb2l5RXgybWRD?=
 =?utf-8?B?Y3NHMWdBQUdHSjZjem5XeTdQaWtjbmpCUzUvS1dsemVKVnEzeTBteXVReW5G?=
 =?utf-8?B?dlpnUnJoSVRudmwyQmt1NGF4V202blZNcFdqYnV6TnQ0cUd2eUFkcXlGOERS?=
 =?utf-8?B?RWM5cXhxTkh3bjBrVC83NkVidExQaEFTTjZmTytpV0JxWG4vWElFaThDOUxx?=
 =?utf-8?B?QklITmxXUHJaM09MYkk0WG92M1NkdVlsbWlvaXVIT20wb3pUUTZESmtSMXFN?=
 =?utf-8?B?bFNubUJjYXFDUy85VGlTTkQzOTZ5Tk9lZTNTNWFCNXpOZjdVTFFOUVYvNjln?=
 =?utf-8?B?NVVrazBSYXpHMFhrMmtBZG9kMnp3K0Q1WjFsbzJyTHRudW1zbGFobXliMENZ?=
 =?utf-8?B?TXc2MHl0Y2VFMG04bmErWERGQWY2dmszaDdrdjVmc1dsN1p3VUQxazMzZVRP?=
 =?utf-8?B?UVU3d2l1TDZYYSsyVzRKa0FveEtBTnk4aG5xcFJtdUxwZW51UkN6bDJ2cUxP?=
 =?utf-8?B?allzWXFBbjhJOERadnh4eEJ2ZzJPZFNsUlpRK2hseWx0R0RtSks1TVp3SzFv?=
 =?utf-8?B?Y21UYmdUTS9ycnNDbkZkZ0lOdllDdS92MVpVZFBEYzhKd294VHdjeSs4U2NF?=
 =?utf-8?B?aGwwbWxzTVhLMktzQlZXcVlVNGErRGJFd3I2eGZPazRhaU1JVTJDMlJTNzNl?=
 =?utf-8?B?YlpEUjZoRDg1WFA3YXpRcGx4T3ZRUHQ2R3ZOZEZFY0FCVDAzZUxRZTY0a1lH?=
 =?utf-8?B?OG0xRzdLS0w3M0FPdFBTUlRidnRCWUp4NU8zY1NHVnplZC81c3MrN1FnVDFH?=
 =?utf-8?B?VHJqVmtqaFM0UU8zWFd2RjBjMUo4c1ZDT0dtRHM4NHFaSkpSMWJpdUJmOVRt?=
 =?utf-8?B?V2ZXOG43NXMxUUNFUnJGbXhTVUhmbGM3dU5weENTcUVoRzRPUFYwWlE3YmUr?=
 =?utf-8?B?cWUxRkZwSngwUk90dXpoYkRuYXh0WjljNUswLzBlRzViYStUYXJwZ2g2ZDZw?=
 =?utf-8?B?T2dQWmVPRFlSc2JrRVBqMG14MU8vNFF0OVN6VTArcVdNaFVtYXZROWhucHpK?=
 =?utf-8?B?TG10NE9VVm52emZKMUI0Zm10YjNVdFVxNDdkQTBLMnpPMXdIbmlVOHlkL3Zu?=
 =?utf-8?B?QXhpRm9Ua0w1ZVFPWjlOd040cWdDZ3FDcmJGVzJ2aXI1QXBNN2QwalpQT1Ey?=
 =?utf-8?B?ekJpdXpOQWFQS2gzWlczTHNVYjJYTzE0aWUzNVJzZGtZSFFXRlNKZ1N0bW8r?=
 =?utf-8?B?enVMdStxc3ZoN3pCdk90a0gweE8yQjMzSG9tTW5QYUVxWVEzSnNvRC9OcXhy?=
 =?utf-8?B?WUQ0QUtGaU4vakFsZnVoS0JIeVJIaFJXcGRYSFQrL0tHQWJJVWhVYTVPbDFX?=
 =?utf-8?B?L3hTM1RJdGFKL0hWS3M2UCtWRlpUUThORVpzd2JGaEV3cUVpNzZnelNsMXdp?=
 =?utf-8?B?cDFldnY1VHFkQ0FML3FidkhVSk1kbFBhZ1R0VTZjTDhNbll0Q2JsQjBpbTFK?=
 =?utf-8?B?aVJ6byt3Z0gzcjB4VFh6K04xa1FIOVFCZGdwWlZZb2swTnhwUTlMNENBemJl?=
 =?utf-8?B?RUJIWEtkSDNvOS9SSk52eDQrQnRScXFid0F5MmcwbUxkN1Q3MWNyNXFiYmh6?=
 =?utf-8?B?V1RmL3RsYTRKdDRmK2NBOTJsaElhaC8yWGpCTU16aUErZnNjK1dvNWtRQklL?=
 =?utf-8?B?cUNhYzZuWVNLZmhLRVhpRmtMbmhnT2pDRktET0dIbjdWcXAzMFRYTUNOeG1u?=
 =?utf-8?B?RFNZY01BRk9VdElmamY4ZmpPM2k2T3JSeXJJdGUyRmlOdStndk1Cclc0bStI?=
 =?utf-8?B?MGdFeVIySzBBeU83dDRmU0lkeEFma2R4QVgyREVtVS9EMVA4emZYdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ab310932-48e5-4ef9-5ff1-08df5cccaf50
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB932075.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 06:03:49.5252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dr+AIG3TTj1JFeOhBCsciul34SDB1y+HMefFolrip6HcFyAamWgAvodEOziv9nIvRfb1goG6zpWt85eaMqiK+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7874



On 14/12/2026 11:42, Tariq Toukan wrote:
> Hi,
> 
> This series by Shahar introduces mlx5_nodnic, a Linux driver for the
> NODNIC (No-DRAM NIC) hardware interface present in Mellanox/NVIDIA
> ConnectX-family ASICs since 2015.
> 
> NODNIC is a first-class hardware capability.
> It defines a lightweight NIC function intended for contexts where local
> DRAM is unavailable or too costly: embedded controllers, management
> planes, pre-boot environments, or any resource-constrained instantiation
> of a ConnectX NIC. The hardware sends and receives ordinary Ethernet
> frames via SQs, RQs and CQs. There is no encapsulation, no private
> protocol, and no FW interposition: packets are forwarded as standard
> Ethernet between whatever peers are connected to the function. The
> interface is documented in the HW spec and has been in production in
> non-Linux OS drivers for over a decade.
> 
> Where it is used today:
> - Embedded management controllers on ConnectX-class ASICs that need a
>    network path to the host without consuming a data-path PF.
> - Resource-constrained SoC integrations (no local DRAM) where a
>    minimal-footprint driver is required.
> - Pre-boot / early-OS environments (PXE, iSCSI boot) that need a NIC
>    without a full mlx5e stack.
> - BF4 management PFs (one concrete deployment): on BlueField-4 the
>    firmware exposes a NODNIC PF on the host side and a peer PF on the ARM
>    side, using standard vport forwarding to connect them. This provides
>    in-band Ethernet connectivity between the host and the DPU OS - SSH,
>    PXE, and any standard networking application work over it without any
>    special handling.
> 
> Design notes:
> - The driver is separate from mlx5e rather than a mode within it.
>    NODNIC uses PCI Vendor Specific Capability (VSC) for command
>    operations - reads and writes over PCI config space - instead of the
>    DMA-based command interface used by mlx5_core. This is what makes
>    NODNIC usable in environments without reliable DMA access, and it
>    makes the two command paths fundamentally incompatible. Folding this
>    into mlx5e would mean carrying a second command transport and a second
>    resource model through code that is already dense.
> - A single SQ, RQ and shared CQ are exposed per function, with two MSI-X
>    vectors: the data vector fires on CQEs and drives both TX and RX
>    completions, and the event vector notifies on port state changes.
>    This is the hardware's model, not a driver simplification.
> - The driver exposes a plain netdev with no private uAPI, no ioctls and
>    no vendor-specific configuration surface. Everything is driven through
>    standard netdev and ethtool interfaces.
> - The code lives under drivers/net/ethernet/mellanox/mlx5/nodnic/ and
>    shares no paths with mlx5e, keeping the footprint small and the blast
>    radius of changes contained.
> 
pw-bot: cr

