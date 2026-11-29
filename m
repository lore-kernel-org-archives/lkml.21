Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795963640;
	b=gmq6+ZG0W5KZOnuUc4ch5B3aru3VOpa/mMLcJf5+uh4/vvII+c9sCc3Ktzr1N/BMI/K0
	 ZZxjqI1jiBJakDTatXnuHON/zCB4xgZ2zvrU9O7H1wq+lIeHoDNF0vjidmBdb923/ri0t
	 HwwUT5qfAecL/eYY22lJcOWNKOARx5ABC9jphNN0nDUjDOX+5NeYpvQvKDCT6DL5gyUss
	 KhWrpUGAZAFcbkzMOB990c27GmuZkEV50VQnj24nqmrxu9v+Oi7+i25u5lvTjyzVMCYI9
	 uK1zDaRdNAk4vqiU1VsnkRb4oCzgxEuoOQi+9vXLXcDNs8UGYoR4AUY5nogUoNnGZHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963640;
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
	bh=wpgvbP+4qPYNczfhcAMg9+vbe9EWodb48yAgaaKaQcY=;
	b=KhVbd37GnW7MRXEI0rGIdLw8bRvQY6n6uAXSf4eDZKbvqc6C0CzGwolQCpThAFjBuess
	 4/aSSCCZl5qrV8Cg47FA3TI1Vxbe8wJZbg8pxwlzgW6jkydzYv7R7x0VI26sdzcZScYcY
	 Vybi/3urCbQPMYE2Cn48vecpGbx1hd2vWsuZDJmFPkgQ7qAHrDtbQxJfuQ4IcPNM5hh8w
	 DSRZj+p4hKboQ/vunjhV9CCUCS4RMA/DO+ke1cS3byNLGoY47K4/qVPj6kpPCWThG5vm6
	 RPpIe3y+SmA3w5+tVtd6gNk/tf202dKHwPtKVjNrEg7lqAn+UGiBCOEddts+QSlW13Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Oj843RL2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.12
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010012.outbound.protection.outlook.com [52.101.193.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C94606A323;
	Sun, 29 Nov 2026 14:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6C94606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Oj843RL2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cVpOHspnL18Tv5FwY8pMZVVHHeVBTkKIYO1atbxA0g4L+eRinXV/6AbdhxoILHx2nQNH9Pde8w50YKjtKY+IK/xiVLNbo3BNOouLe2q+m5f32qVk/bWd+NUxyrghzVSgOJ4JZ9FgZBLzJ5C/deoGHVwYzDlXRl0FaEzhXNbcY39uBCRNYlrWwgouZnrjss5U756/+y44ddRimKx6jssWKaa3aTIeNzg1nUw6XyFpBxFPY6AIOBG6QunQeddwRay8NNtk47RU3O9/SCP4zXtJyPr6uruxDPKMjBMc4/D2YEBBYQmprdaN/3YnOg6/BPS3NCKWKvSRMmBNy+j1Az+c9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wpgvbP+4qPYNczfhcAMg9+vbe9EWodb48yAgaaKaQcY=;
 b=ic+lgn9hTcM406iZao/7/QspI7AdWYHO8XR3G/kX4ASjK17zq+4jDgblEdJZGudIkrKfDMkJmKgfL5iIccd1xanmVN3sQIRU12IUS3DjPN9MEJAmrvot6lCOg2bF+qdy80PyqJJB6qBgadlQJZ0SqXA8Gt1Fh93A4i0bB44sIU5qHlTtgwG5zKVQ3VoDqF0IdKQlxz8j+4+ATumWMe0sRCRPBR1mFu2myd6jGuYehz3itm8WIc5mGWptuYF+hRAneOYsysCfA7aOtQG27gHqR1dpiAgx0IZyng7QKhp2yveZF9yIa4ZvAkFaTKelCqiHlAz3vHuNEEbKMbAXeN5+LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wpgvbP+4qPYNczfhcAMg9+vbe9EWodb48yAgaaKaQcY=;
 b=Oj843RL2bKe1W/JfXE7ROjP9yaH7AkafWaUTFgNtMYNqTI3VAhu44Cb/lBJx7+2n5O6uuKQv++/TVtOXvgHiJT3FXVcVdB16Ot6wBYiFM1Gx+6l0JBGHSMf9vTmT7LPvKXB/9fxVjJYuyG94bM2LiBD5ckEqHV6qD0cRZLlg0SAmjSaEh1JSUcrqrRS5VYGHnBiCZ/Le0VytxACFP0VVVNnHDU4yFNi845D9nIODa2NEzbomGmqe0tODq3MyAcv4o80KW0rvlbdvT3gy42lVIOqg9kdHa26yFR/nvXWCASgdq8dkenRaPZuMvW3wSBwAHcqmOkKwLdmtvjoMx4XVNA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL0PR12MB5505.namprd12.prod.outlook.com (2603:10b6:208:1ce::7)
 by LV5PR12MB9828.namprd12.prod.outlook.com (2603:10b6:408:304::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sun, 29 Nov
 2026 14:47:16 +0000
Received: from BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21]) by BL0PR12MB5505.namprd12.prod.outlook.com
 ([fe80::9329:96cf:507a:eb21%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 14:47:16 +0000
Message-ID: <de24ca2c-d503-4031-8e2b-529e3fc7a68c@nvidia.com>
Date: Sun, 29 Nov 2026 16:47:12 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next V3 5/5] net/mlx5: nodnic: Add health monitoring
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 cjubran@nvidia.com, gal@nvidia.com, linux-kernel@vger.kernel.org,
 horms@kernel.org
References: <20261126182448.707782-6-tariqt@nvidia.com>
 <179580622522.3135.9739046341225289422@kernel.org>
Content-Language: en-US
From: Shahar Shitrit <shshitrit@nvidia.com>
In-Reply-To: <179580622522.3135.9739046341225289422@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0015.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::11) To BL0PR12MB5505.namprd12.prod.outlook.com
 (2603:10b6:208:1ce::7)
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
X-MS-TrafficTypeDiagnostic: BL0PR12MB5505:EE_|LV5PR12MB9828:EE_
X-MS-Office365-Filtering-Correlation-Id: ba6a0b82-feb1-4258-698e-08df4e27a926
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261021135927099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	YWwaUsmxKf1l6dVcK0MFQZY6GNpcoSP4VD6zzkLejZLfFL1XR0zPp9NlVdSNdrTWFTrhfXCpHobAmLLL9YeStU1kGSsPxeyxtdbcE1ohZURQ03Wenw/F314tdLqK/IAukRaYo3VNjNque7oCB7Ovx6KWSBgYyRhAvSrS/VLyVk+iSX8U7Dqdk2RxStHgczEcUUtvv3w6//fLMPAgYbA4KSy8C/b4uGi4IY0JewvaXKBuEoI4CZDv8AC5DF6plDpPZS+Bp0VEqSEtCwvqu25CE4UaN8uOhzShp0r9KiD/tg9F9IhQv3etekNfDYSx1++6tAEMiocMeZ6CeXvFPJIyTDhPMzhLz3McL5zQTPELVUNMwXP1HTFvqm4wQQ+bZgxRQ/rOOmkqsDyOVYiw/w83l2E7O5wnK73fiVAsL5+q+P8/ky2RU1gMARffbhD5Mz2EEd2Wqq0n5M3qTTVFbPG8FITycGfswwfNbRmwvKmsy3h5Ka6SJfgdiijiFYqJ0KKr6gVQcpaOVEOibYSv8zusNaref79HLl/w+cBioXQsKtbTAAbRcS0TSTnXPWUjiuJ01y3o8ip7xnhqPFgp7tMk2KimaJeYgBB3NsW01DuruUymnCkrf4x9k00HIyxhLikMlJ0DptrEtBJazMMp3BgVweNrM9uqUa3CgTjNMmlbMWc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL0PR12MB5505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261021135927099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vkd2cjM1Zkl6LzdkYjFsaUp2T2FtN2Vva01nQ0JFRURSbWJLZGc1SEorbHlF?=
 =?utf-8?B?NmhDMVM0RkdJTnRPSzg0SVoyQUFEVUoyTkZqVWxWa3IyL09YSUpHNlVna3dv?=
 =?utf-8?B?RkR5YXlJZXhxaVRNcVArQWo2YTJseHMwcjlPSU1RWU1ITk4xY2MwdVd4MjB0?=
 =?utf-8?B?YVV5ekg5a3YwUXBRaURDdnZCRFB4THQ5RDAxUWdJT3crTUZEbFMvM0pCZkY3?=
 =?utf-8?B?YXN5dVNYUCtKNVV6NG4ycFZOSStnbDJWczJxZVR0VG4rOXFaZFRMaWx2WTYy?=
 =?utf-8?B?d1FmU09sa1JTd1k2NWx0aElZdTVSUGNDcmdsWG93VmJ6SWtZRzk5a1JYeFg2?=
 =?utf-8?B?ODZZS3oxbldqQ2dHSGdBL0hTM0RlbVFUSVJ0RWZzU1RBeWhuMFpyTmx3VFJ2?=
 =?utf-8?B?cXR2TUVEemMrSHR5Z3FxMitoQjFLWVg0ekliaDhIcUpVemxTVGFJQlIraWlv?=
 =?utf-8?B?bVFsUVBrNUZsVk1xTElpYUZCbUZma3JGeUNjYzZNa3lNakxaUlJaTzJSNmU3?=
 =?utf-8?B?eDFSb2xKV2NiRm9nY0JGaHFYYnRuelZ1T0ttRGJjaWZzVFNzN3ZhVEpyMnNk?=
 =?utf-8?B?T1BML1VhYVNiYm5YOHZCdWlQYVRCV3RXODF6WjZrREtESE13ZlhMSE1GWXpQ?=
 =?utf-8?B?N3BteVlOVXlTdlFIR013OXUvYXhKKytBaDFQbnJsUG1MR2FYRXp3bG9RWnhW?=
 =?utf-8?B?RUZCNUQ5R0dJckNRQTJzVjBQeXpMQVc4Z1V4ZDgwbG5PRE9ZTVNNSGNpajRK?=
 =?utf-8?B?UExNS1daVUdmdFZWMXlEaUxGaEVMTm5VL2xnd3l2Q1VjWW9LQWJIVHFRc3NS?=
 =?utf-8?B?RFhIZU1TSE1Ec1ZrZGxWamhxUTNqc2x3bWUya0d0bEIvVTRyNjRLLzRiTTZR?=
 =?utf-8?B?YnVrRlN3cXZVMnVxZTY2bnRhZXAzc0FESWxNa1VHL1Z5dDRsKzhLRzcwVnR1?=
 =?utf-8?B?M0NndTF1REJFZENJSlM3WXJadzhHTTZueXQ4T1RwUWVFaHJVRmVBTDRiRlRt?=
 =?utf-8?B?Y0ZFNzA1NHlwdTNQYXlRMXFvWGxqRDd3NGk4STFmWkpaNGNCS1g4QlR2MUFi?=
 =?utf-8?B?TlFUejMyaEFxMjBzeHFVNmkzcndYbmtSS1ZRaWdVVVpxV2gwMlZYOHVCKzdY?=
 =?utf-8?B?UXNxMERRMzBoaXhLenlTWk1lb0pnamI1cHhOUmtleVUrUHJBcFNPYTN6aGNr?=
 =?utf-8?B?MHRoeG1hcVRXSFVBMkhFQmxFWU43cklORENzSDg0enZQcytuc2FON0hYT2wr?=
 =?utf-8?B?Uks5MmcrcU1JZmJDam1YTUZ6TmgvMUF6cHBCUzBIUytZV0ZITTFZL1I3Q1R5?=
 =?utf-8?B?Q1k0QmVkcmpaWndNZ1ArZXhQaWZJeU5kMmFsUkdpaVRTakFrRExyeWxzWjMr?=
 =?utf-8?B?SXVhTHIvaWVYMnNjVUFPYjhJTGRPcE16Rm5nTS9VQjNMNkhVNkpvb3FjcHRs?=
 =?utf-8?B?dW5tU081dlpWVGZBNElyWDlRanhtaTNEcXFwYzF0MHVKMzlEN2MrZnU1OHB6?=
 =?utf-8?B?K2dJUDB6RFNOd0ExaFUrQXI5QklWMnM2TkVPQTQwMXVlcVJVeG5XUjhjanNB?=
 =?utf-8?B?OE1hUmZYTGhBK1hFdXJLeGtRbXQrN0VBZEl1Q1RFZXY4eExtMFlCRndTWTRV?=
 =?utf-8?B?dWdDaHZoOWNXK213MS9jczUvQkVVZnRhNkxMb3lLWUdQQXN1ZERwcGhtdk9U?=
 =?utf-8?B?NU9POHRnT2FHSW9TOENhRGtIdDZnalNvMEt6RFpLR1N4Y2FrMFEzRFhGREtS?=
 =?utf-8?B?Z3NYUnpEMmRoWnR5WUlHQXEyOW81bmtpZVRFRWF1cyszVlFmQkFSd1ZPWWJW?=
 =?utf-8?B?OEt2Qjg4SmJ3QnJEMjVvcFlpaVZDeENjcTQzWWlxTkxRZ0U1ZG1LN05rbDlt?=
 =?utf-8?B?SExiWUZLWmVRTEs1SGJGMGNLRDNZTk5ORThSSUNnUFFEYUJJSVZIdDJBZTZV?=
 =?utf-8?B?Q3RoM2J6bW9uUVlEb1hsU0UxSkJHUG4zc2JodzI5a2FiYUtNOUY1NzYybVlu?=
 =?utf-8?B?TllVem9ldDRkSmkvK3R5bkxxL1B3MUc3elFlMUpGbnpnQnllV1FBM2NBazlF?=
 =?utf-8?B?akZpV3pac0IwY1lzK3BBYmE4NjNQY1VDNXJLam9ZUGtmblUxOXk2S2QycTVq?=
 =?utf-8?B?dEhNR1Y4emh5T1hxdzU4MndRa2VWeEJzdXNXUVpkL2pJTzV2QXliZDNBNkZJ?=
 =?utf-8?B?SmpXZ0I2TzZWaUp6RmZjOVcxamtUR2lDTDhxbEZFcFk5S01sYlFEUnRzMVhI?=
 =?utf-8?B?WjRHTytobjdoN1ZadnJCL3R0NitJWjZEZklCUks5OEdTcnFqWkxmczhXcWRs?=
 =?utf-8?B?elQ5ZnFMa1dVaEQrVnp1emFjUTFKdUtNVm9kZGkyMDZtYk9HT21IQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba6a0b82-feb1-4258-698e-08df4e27a926
X-MS-Exchange-CrossTenant-AuthSource: BL0PR12MB5505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 14:47:16.0609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LoI0ncj/unCkvBc9cWPnnGEkh9STMGLUpoG4Ebn62BAhfDt/D83d+SZbo3UlZS3ISWPJOA4f8gqHZY4CEK3FUw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV5PR12MB9828



On 27/11/2026 21:03, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] When mlx5_nodnic_poll_health()
>   (drivers/net/ethernet/mellanox/mlx5/nodnic/health.c) detects a fatal…
> - [Low] The commit message does not spell out several behaviours.
> - [Low] mlx5_nodnic_printk() in
>   drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h is a variadic…
> 
> --
> 
> net/mlx5: nodnic: Add health monitoring
> 
> This commit adds a timer-based health poller to the mlx5 nodnic driver.
> The poller reads the health buffer in the initialization segment and
> detects fatal PCI/FW conditions, health counter stalls and syndrome
> changes. It logs them with a severity and moves the device to
> INTERNAL_ERROR on fatal conditions. Polling starts in probe and stops in
> remove.
> 
>> Detect fatal device conditions, firmware health counter stalls, and
>> syndrome changes. Report health errors together with their severity
>> and mark the device as unhealthy on fatal conditions.
> 
> [Severity: Low]
> Could the commit message say more about what "mark the device as
> unhealthy" means in practice?
> 
> After the first fatal event, mlx5_nodnic_poll_health() returns without
> calling mod_timer(), so health polling stops for good.
> 
> The INTERNAL_ERROR state is never cleared. From then on,
> mlx5_nodnic_open_locked() returns -EIO for the rest of the driver's
> lifetime.
> 
> The patch also adds a new severity-aware logging helper,
> mlx5_nodnic_printk() / mlx5_nodnic_log(), to nodnic.h, and the message
> doesn't mention it.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
>> new file mode 100644
>> index 0000000000000..a2038eea9717f
>> --- /dev/null
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/health.c
>> @@ -0,0 +1,303 @@
> 
> [ ... ]
> 
>> +static void mlx5_nodnic_poll_health(struct timer_list *t)
>> +{
>> +	struct mlx5_nodnic_priv *priv = timer_container_of(priv, t,
>> +							   health.timer);
>> +	struct mlx5_nodnic_core_dev *dev = priv->core_dev;
>> +	struct mlx5_nodnic_health *health = &priv->health;
>> +	struct health_buffer __iomem *h = health->health;
>> +	u32 fatal_error, count;
>> +	u8 prev_synd;
>> +
>> +	if (READ_ONCE(dev->state) == NODNIC_DEVICE_STATE_INTERNAL_ERROR)
>> +		return;
>> +
>> +	fatal_error = mlx5_nodnic_health_check_fatal_sensors(dev);
>> +
>> +	if (fatal_error && !health->fatal_error) {
>> +		mlx5_nodnic_core_err(dev, "fatal error detected: %s (%u)\n",
>> +				     mlx5_nodnic_fatal_error_str(fatal_error),
>> +				     fatal_error);
>> +		priv->health.fatal_error = fatal_error;
>> +		WRITE_ONCE(dev->state, NODNIC_DEVICE_STATE_INTERNAL_ERROR);
>> +		if (fatal_error != MLX5_NODNIC_SENSOR_PCI_COMM_ERR &&
>> +		    fatal_error != MLX5_NODNIC_SENSOR_PCI_ERR)
>> +			mlx5_nodnic_print_health_info(dev);
>> +		return;
>> +	}
> 
> [Severity: Medium]
> When a fatal sensor fires, this branch sets dev->state to INTERNAL_ERROR
> and returns. Is anything else supposed to happen to an interface that is
> already open?
> 
> As far as I can see, the only reader of the new state is the check added
> to mlx5_nodnic_open_locked(). Carrier stays on, the TX queue is not
> stopped and the netdev is not detached.
> 
> mlx5_nodnic_xmit() never looks at dev->state, so it keeps building WQEs,
> updating the DBR and ringing the UAR doorbell of a device that has just
> been declared dead:
> 
> drivers/net/ethernet/mellanox/mlx5/nodnic/tx.c:mlx5_nodnic_xmit() {
>     ...
>     mlx5_write64((__be32 *)ctrl, uar_base + MLX5_BF_OFFSET);
>     ...
> }
> 
> The close and remove paths also ignore the state:
> 
>   mlx5_nodnic_close_locked()
>     -> deactivate/close queue VSC commands
> 
>   mlx5_nodnic_remove_one()->mlx5_nodnic_dev_cleanup()
>     -> mlx5_nodnic_write_nic_interface(dev, DISABLED)
>     -> mlx5_nodnic_wait_fw_init(dev, "teardown")
> 
> With all-ones reads, the VSC gateway lock gives up with -EBUSY after
> VSC_MAX_RETRIES sleeps, so each access is bounded to a few seconds.
> 
> What if config space still works but FW keeps the initializing bit set,
> for example during SW_RESET or RFR? Could the teardown wait then run up to
> MLX5_NODNIC_FW_INIT_TIMEOUT_MS?
> 
> Because the state is never cleared, a down/up cycle then fails in
> mlx5_nodnic_open_locked() with -EIO, and only unbind/rebind recovers the
> interface.
> 
> Should the fatal path drop carrier and stop or detach the netdev? Should
> xmit, close and remove also skip device access once the state is
> INTERNAL_ERROR?
> 
> [ ... ]
>
FW fatal errors are currently logged only; recovery will be added in a
follow-up.

>> diff --git a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
>> index c44b0fdbe601b..6f8677bf1aaef 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
>> +++ b/drivers/net/ethernet/mellanox/mlx5/nodnic/nodnic.h
>> @@ -78,6 +78,31 @@ struct mlx5_nodnic_core_dev {
>>  	enum mlx5_nodnic_device_state	state;
>>  };
>>  
>> +static inline void mlx5_nodnic_printk(struct mlx5_nodnic_core_dev *dev,
>> +				      int level, const char *format, ...)
> 
> [Severity: Low]
> This isn't a bug, but could mlx5_nodnic_printk() be annotated with
> __printf(3, 4)? Without it, -Wformat can't check the format strings
> passed through mlx5_nodnic_log().
> 
> All current callers in mlx5_nodnic_print_health_info() use matching
> formats and arguments. mlx5_printk() in mlx5/core/mlx5_core.h is declared
> the same way without __printf, so this follows the existing pattern.
> 
>> +{
>> +	struct device *device = dev->device;
>> +	struct va_format vaf;
>> +	va_list args;
> 
> [ ... ]
> 

