Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320016;
	b=gpAQrjBhDtyQLdQQtoX7ZKYiL9ZYxSf8XeVoHMRmLYxxWXouLGs3/blIbtyXMluvGZc3
	 LnBZ5frBdxXnzn2tNdoowxXHkIYY9KlHFF5G+jE/M/R8T+NmSO3xnvJcMkOTFwg1JKPH9
	 O8j5jes6TNEugNDdna96yoXdcZFYqqPwAgw6kId0wHSGGBV3pnBshW64x9pEkS9BSO2fm
	 tHN9/PH9/Yw3khXNtcat+LOqgsXVOb6Hkvot2oih1lS+Ce7xF1TZwXOq5ftckBz6JyUfm
	 yVqHyF8vGMDwNRllXs/Kw5EDphoLx+scpB3DYuFfvppFzjoipu+3FbzJCdbv07G887g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320016;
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
	bh=ABK5JR4feRA/BvAHf4dXNs6SuxdDJFxhlNkjDlSLiO0=;
	b=fAEBcv+vK/FuzMTaiPJKFIHpdc/jsV3CMDz6/OXSPXKDs6z1BR4czh5BE6B5zVSLcMRV
	 zl7q3tRnwEy3axEHvpWi3iPF5vD2PKP7OhgA5wBKRL64VMW40VqkdzEr5qZVsOV1HQ725
	 gJs2WPGldp5wJmaVraFDnaYT5HhpIonNySCx7rmAfkbgBSr3GpRihENtLv3pU5tJ3PQzL
	 yxqVfsGlSdK3doI+CwbG6Pt9wKBg3XtR7af1wJhy+Verfhn7hv3kB5mvZ4LzxJE03hYL9
	 2x8EqBR9NUyjQ0u04i9MLISFNFvJ+6Z5oXVvOzyqGiSXNfy61+IMlHGh2pDJuw6Fadw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N4qpt4Mm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.13
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011013.outbound.protection.outlook.com [52.101.52.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80155606A32C;
	Thu,  3 Dec 2026 17:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80155606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=N4qpt4Mm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6VLoEQzUwjzWWo6LLepAeFEEW6rjTJMhHcbez0utPH2zyXzDeDthZPHBFRIv1fVeOb9WfNb4owlBMzIXji3OSXrT3voUmBLWoE11XkQe2iFI0y8KisCD4bOGm+e83K7hsbS3eKKovW59zzKykpGcMLqQrd0GGBGN6h+u+fd0/8jTKQrDlp1zo5KNH1mojhZ8rmCJkeNgDOZsIGVT1qcW0gjxqXJnNfha/lRLjLerUcFB0uHvdQSMCkagQZrSyRIuTMobTno5fn3QbXIwxqYlGHe+49WCpKUa9Vsmyi86HHCcl7oByU6pYvJOm5jmTsvcAmuQYi+ezqgxhdbOQlFhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ABK5JR4feRA/BvAHf4dXNs6SuxdDJFxhlNkjDlSLiO0=;
 b=K4Qks46bbwWa9+8kpcRS6nrbPglnn/aFTpNko98L5qqNOUzyF21HxnUXpAgkIrvFsCG+0XDR9ntEPPrca5/J9zzxinvH36ajPNs8RfFfHQZ8uWDqyw8oqxU4VK3w3yKU62vlO6/zFUyFIc1ks2wK2zsfzxtRcXY2tzF+18CE0CNUvGncUWiNRdzqV2u+U0seAwDEbarsUAgN5A3fV1UVJiZEOV7Dk8f3uTteNM1duG064V4DfvV8IWLR+Sy87dioDqY2G6bjIeOGpwU8Q+b57dZlfl2U5jAb+i+wQCiM760SlxIqksknz7DkpCLSnB2bygZRWIMX5O+z73DJSQI0Gg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ABK5JR4feRA/BvAHf4dXNs6SuxdDJFxhlNkjDlSLiO0=;
 b=N4qpt4MmBo48u4Frnxn8BAjnztc77OfKMDtoIZgOk7qwdf1Tbrjnaq9KTVAm7kRpx0EsbwJEd2ZdUAvbtvr+BX/yxEeRScIU1S7dYHHe9YX7kJDwmNOddlnkDNP+yKTebUVcrH4836yej4JQAEO679L4nrcRBRIc8X/gySPPun8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN2PR12MB3485.namprd12.prod.outlook.com (2603:10b6:208:c9::22)
 by SJ2PR12MB7991.namprd12.prod.outlook.com (2603:10b6:a03:4d1::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:46:51 +0000
Received: from MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9]) by MN2PR12MB3485.namprd12.prod.outlook.com
 ([fe80::7ac:5acc:f8b7:65c9%7]) with mapi id 15.21.0639.012; Thu, 3 Dec 2026
 17:46:51 +0000
Message-ID: <1351cca0-816c-4bdf-960e-5f59cad0e641@amd.com>
Date: Thu, 3 Dec 2026 09:46:48 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net 4/4] ionic: fix ethtool coalesce updates racing a PCI
 reset
To: netdev-bot+sashiko@kernel.org
Cc: brett.creeley@amd.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, eric.joyner@amd.com, abhijit.gangurde@amd.com,
 allen.hubbe@amd.com, nikhil.rao@amd.com
References: <20261202-b4-pr60-v1-4-b1f6706e065b@amd.com>
 <179625854521.3146.11030796304497825514@kernel.org>
Content-Language: en-US
From: "Rao, Nikhil" <nikhirao@amd.com>
In-Reply-To: <179625854521.3146.11030796304497825514@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0050.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::12) To MN2PR12MB3485.namprd12.prod.outlook.com
 (2603:10b6:208:c9::22)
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
X-MS-TrafficTypeDiagnostic: MN2PR12MB3485:EE_|SJ2PR12MB7991:EE_
X-MS-Office365-Filtering-Correlation-Id: 1978226d-cf74-4cb4-9266-08df5165695d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|18002099003|5023799004|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261021135927099003|261022105027099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	/3+DqHB7BwQqp+WtUZxGWTQYyrrBgMfakIPqjd+IXoIqCA5ERh4+Ql0UC5hsAIG4MUpLxWgloeSD3Rl+lb3xGkwTf6BWjQ1q0NpoGZnPDxow64OUN+nm7wPqZ1iEXA/3jJA7cxcbqWSto++NKKqLr+rVsMy58w9t6el4qW+nw8eg1/86nN3gV3D6vk0WlsguflPEhKN5vqnVV6ljTUVVISOABPDgOpR0Dm8N+74+kqX3vq/lu/VdcaEc4Z/XLvtOFD75GVdjgIj8tN2K8JKkTnvsEZRwemAEMjJBqC4uiYIEI+CDQE19j6zFlFPZ+qpkZr8JBBQv8HRmuy4fm/54irk41mVXQCq4IOIQcT7N5yJJGXTFtPOXLbzdgNoUK3NBMADq1qiKfh2Y/mOTJVfoYMURl3hjofH/HxxvDJGVFF1qIksPWzdDxABt5el3x+ERmBVLeeN9Jms3nIGkIUXtWfM4ZxlxuJfaiHop7JO8xJAq92JxFdyAXnhJ7aS0328ChUtYt5QR+xqCC9XWuHlRHLdlBxn29z3FSjB2kBFhtAttnz1oMSQLCPDJizjWIvdtxynvN46t1innJeOsRQ/iXhfQnhlQe4ExB08poup2OCxA6l8sz/udjdwAXxHHDXFOClTm3Y3LsmOO5r5EVpyaQ/SKL0al20suc3KFZ/SsnA4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR12MB3485.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(18002099003)(5023799004)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021135927099003)(261022105027099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UXlNZk81dTJvdzZSRnRLSUtUSForL1oybGlkVUtxZjl3dUZuaXVRYzVpV1Iz?=
 =?utf-8?B?clgzK2kreVp0YUdtV0lJY1BjeTN4RGorNjBKSHJMQUFMQVllaDY4Y1ozTmVD?=
 =?utf-8?B?N3I3cjVaL09wbkN4dmg0c1FiZnI1RHV3dFdhSUZFUlk1enU1U2NQRmlLMXBD?=
 =?utf-8?B?cXhoa1pDamtzTCt4SmtHdFRvbm5CMXZ4ejBuc2pGNXlzZXlqbFNzZU5wQkZC?=
 =?utf-8?B?SHVCc3BPQjE4d2VJb3NNcGtGdjE2UG1pL1FRMDlrNWo5MjJ3TDdESVE3SExa?=
 =?utf-8?B?eForVlpVVzN5VVFkaTBjbUVkT09kM1E2Y1doZGRzWGg1N2V5RFhMMHFVNFFN?=
 =?utf-8?B?eDg3L3daQjdVVTg5NUl2YUtma2JudW12N2dUd1pwSGk2UUdtK21jNHRsWnlH?=
 =?utf-8?B?SlhQWkFHUm9jdWFQbTRvMzFaUXc0WEx3WGJPWjJUTm1hSHVBQjdmMEw2MFBm?=
 =?utf-8?B?dHBJQnNFamFxU05PclJYdzgzcER5algxaVJ5UlRJYXVPVU5pV2E0WEt5TzRV?=
 =?utf-8?B?aHZuRWFtdEo5RXJVREJuZGNZMnVjeWRwSVk0N25kVGR1MHBxUTFtb2haeTZU?=
 =?utf-8?B?ak1WMU5ZdmVPamZoTzNBcTZHNTJvbkNzbkpUMDR0aHV2WUpIclpFVUhDbUg4?=
 =?utf-8?B?dUNOV2FWU1pwRXBHV0c1ajJUOGJCM28ydHJYRFp4K2ZDUm9nL1FKK2MwOVYr?=
 =?utf-8?B?OS80M1d1TmF1NDVib0FacDV4dUN6YjRScmc5RjdSclc4ZTBGNUNJMGNuU2Yv?=
 =?utf-8?B?YWpLbmNvR1RQY1hJNGVja0ZKcDZFd1BvMU5UelI3VVdoZFNveXArdFJQMTQ4?=
 =?utf-8?B?M3grYk1CelRnTWt2djJzSXhiQkloU1VUZTJCQzNzS0hEeGtKbDFoUkVWbjBE?=
 =?utf-8?B?VzgxRUtZRlBqY2U1b0c2OFJVY2RhOEk4TmVHMkxjRVY4VlJ2ZE1PM0p1S3k2?=
 =?utf-8?B?QVk5SGI5dUhNQjA5aWJFL1ArUDcvTENNRWpYSmpMY1B2a0NpcmtOZkpUakhz?=
 =?utf-8?B?M213eXp6eFNsQm16UDQrTk8zUTBoc1dqZlNTWkF6cHlWOGFDTnN2eUl1OCs2?=
 =?utf-8?B?eTNXYW5MZmJIdTBUNkVnV3dVUUNxL0R0VEc2SGR3TWxySGtTVjJ4dkY2bE8y?=
 =?utf-8?B?a2lmalZ2WXpPWWVjUC9EUG9qM3MwajFhbS96VWNRVGF6cW4rRTdwQnIzT1dK?=
 =?utf-8?B?Vk1tZ3BjSFlNZ2c4T3EyV1NYSEVOTDM3OGZzNStCT1VwaXdzckQ0UmFsampo?=
 =?utf-8?B?Y085YWJSQVlsVDNMMk9tVHlVeGp0UldOR05abFBQT1FMVWlxVktTZlgycFcv?=
 =?utf-8?B?bWFUaDZKUmVqb0dJUnBoYVk5dzRiTXp3UDhrVmFJQVRzK0VidnlkaWZUSFU1?=
 =?utf-8?B?RUVqaEVNMnZhVk4rZjF4VnMzNDNvR0tUenNQM1VFT04zWTROK3Q0L05XRHgz?=
 =?utf-8?B?ODgvQmRyVlRPWFY2UGtEZ1BZblZ3SXVlTUhtaVNkemJlRmk3TFN3b2pRMDcx?=
 =?utf-8?B?dTY5QnpJaktsV0N2YUpPSTJnbCtiUXR1RXF5dUVjNG5yaWltdXRaV0hoSlpl?=
 =?utf-8?B?WFdOWm9FeWFKZGF2eFJsZTdqcVg3RDFoVlZpTEN2dXN3ZXpsVE1Za2VqV204?=
 =?utf-8?B?VmRlVkdhS3ZvRVUrR205ZlA0QmZEK2pwLzFMQVlIMTJOZE5EWWlzdEtMMlRK?=
 =?utf-8?B?SE1qZXk3clJ4bjR6UEpZdWdhQm9GZzhHblpCUmh0Y1MrbHFlNEloVlgrUVB2?=
 =?utf-8?B?Qkp3NDd0d2FkNUM0aHJmdjhCOEYwMmJ1QUxHTTJWcDcwc052ZkJmaGxuMWw4?=
 =?utf-8?B?ZnU1SmhmZnFFbGhZcXhoWDR6cFN6VUVHeTJ0c2NzYXVJTDZoKzNLeFh2UmxT?=
 =?utf-8?B?NFJzVXpKSGZ0SVlmNzNKOURlMk5Cd2RPQm0xbHd5YW53S0IrT3Y2Yk9wVmFN?=
 =?utf-8?B?bEZUZXBvRkpkdm1GL3lLSUlabTZEbGRKNVNUU3NkTERCNDRnZGZhWFUzN091?=
 =?utf-8?B?MzNBQjJGL0xHcExvWWNNN0dNcUU1VFZsTzd2ajQxem9sNWs1TXArak9tTUhj?=
 =?utf-8?B?czRkSnU2NVBsbU9mSjF3NTA0VmdvNXZoOC9ta3JSckgyYkNMYWt4L3dzZUFU?=
 =?utf-8?B?dG5uRHd3VFdPUWRUVzVuUm1rQWJmTXVBZ2drUmdNUldLM0JoTFg4KzNsWm0y?=
 =?utf-8?B?MjZpSWtQZDcyR2JmL1QvVnRwZnBiWjJlUFhYVUNmV3FWeW1oMGtaSS9hbDZB?=
 =?utf-8?B?SHpiTkpIWU8yeG1objRoWXltbzNXRGlLbEhHUWt1VjZVRXhyaVRyeHpIdSs3?=
 =?utf-8?B?OWoyMlFRZGFZazQ5bVB0WFFuRlFBVTBUbGI4bU9nTENFc1VWb2x3UT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1978226d-cf74-4cb4-9266-08df5165695d
X-MS-Exchange-CrossTenant-AuthSource: MN2PR12MB3485.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:46:51.3226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: poNaiJNxo/7ltTxMyrsoDE4Wmq9Kr7GGhWeqoFqQ8QCHNTq61cnuVL1BtJQxziLdL/A8cUlfVbwe3p22hTQQOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7991


On 12/2/2026 4:42 PM, netdev-bot+sashiko@kernel.org wrote:
> [ ... ] 
> [Severity: Medium]
> Is the PCI reset the only path where this race happens? The firmware reset
> path does the same teardown, also without rtnl:
> 
> ionic_lif_deferred_work()
>    ionic_lif_handle_fw_down()
>      mutex_lock(&lif->queue_lock);
>      ionic_stop_queues(lif)    <- clears IONIC_LIF_F_UP
>      ionic_txrx_free(lif)      <- devm_kfree(lif->rxqcqs[i]), sets it NULL
>      ionic_qcqs_free(lif)      <- frees the rxqcqs/txqcqs arrays
>      mutex_unlock(&lif->queue_lock);
> 
> Suppose an ionic_set_coalesce() call has already passed the
> test_bit(IONIC_LIF_F_UP) check. It would then read lif->rxqcqs[i]->flags
> after the qcq has been freed or set to NULL.
> 
> The fw_down teardown dates from c672412f6172 ("ionic: remove lifs on fw
> reset"). ionic_lif_handle_fw_down() has held queue_lock since
> 2624d95972db ("ionic: widen queue_lock use around lif init and deinit").
> So this patch closes the firmware reset race as well.

v2 will describe both resets and add Fixes: c672412f6172 ("ionic: remove 
lifs on fw reset").

> [Severity: High]
> This is a pre-existing issue, but does ionic_get_stats() have the same
> check-then-use race with PCI reset and firmware reset? It runs under rtnl
> only and tests the flag without any lock:

It does. It predates this series and is not a BAR access; I'll fix it 
separately.

> [Severity: High]
> This isn't a bug introduced by this patch, but ionic_dim_work() also writes
> this coalesce register, and queue_lock doesn't serialize it. Can it run on
> a freed qcq after BAR0 has been unmapped?
> 
> ionic_qcq_disable() cancels the DIM work before it masks the interrupt and
> disables NAPI:
> 
> drivers/net/ethernet/pensando/ionic/ionic_lif.c:ionic_qcq_disable() {
>      ...
>                  cancel_work_sync(&qcq->dim.work);
>                  ionic_intr_mask(idev->intr_ctrl, qcq->intr.index,
>                                  IONIC_INTR_MASK_SET);
>                  synchronize_irq(qcq->intr.vector);
>                  ...
>                  napi_disable(&qcq->napi);
>      ...
> }
> 
> At the cancel, the queue is still enabled in hardware and the interrupt is
> still unmasked. A NAPI poll can complete between cancel_work_sync() and
> napi_disable() and queue the work again:
> 
> ionic_rx_napi() / ionic_tx_napi() / ionic_txrx_napi()
>    ionic_dim_update()
>      net_dim()
>        dim->state = DIM_APPLY_NEW_PROFILE;
>        schedule_work(&dim->work);
> 
> DIM is on by default, since ionic_lif_alloc() sets IONIC_LIF_F_RX_DIM_INTR
> and IONIC_LIF_F_TX_DIM_INTR. Nothing cancels or flushes dim.work after
> this point.
> 
> ionic_stop(), ionic_reset_prepare() and ionic_lif_handle_fw_down() then
> call ionic_txrx_free(). It devm_kfree()s the qcq that contains the still
> queued work_struct.
> 
> When ionic_dim_work() runs later, it does this on the freed qcq:
> 
>          ionic_intr_coal_init(lif->ionic->idev.intr_ctrl,
>                               intr->index, intr->dim_coal_hw);
> 
> In the PCI reset case, ionic_reset_prepare() has also called
> ionic_dev_teardown() and ionic_clear_pci() by then. That would make this
> iowrite32 hit the unmapped BAR0.
> 
> This ordering seems to date back to 04a834592bf5 ("ionic: dynamic
> interrupt moderation"). Should cancel_work_sync(&qcq->dim.work) be moved
> after napi_disable()?

Yes, v2 adds a patch that cancels it after napi_disable().

