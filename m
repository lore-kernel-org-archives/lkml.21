Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796232707;
	b=5cYeJss10t3TJRffYTYJYL7a1NqphkiAYIAMeTG9Vl2wYo0StOzBNRWxEyYsMxkHBN5D
	 DVzHwiLB3jHKZs4GTB1leDKZAJSEy/9iNxxbw/krL2aIe3NXzMYF2aqtcj+ITJyFvXZ3y
	 kqNdp/mRSv6EYtF/P0nNe1Sc30Wk5okGI8bXRhobbXx8o7+p6DrzGyrYE7Lbu+GAvH/Yg
	 axX6EUi7G1JI24t5bb09FcON8lo3oh8dhMgr7JS3UBeZ+12iTXiTk6HYwV3HXCeblNq8F
	 5W1yvgBr6bmRt/D83GbgCaM9mOzBWsFezcRM/YwaMbgmD95nfeaubTdL23smh/JxgAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232707;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
	b=MVOYf0+8zyzCBd3ZGxZG9asPhb1BcGma2XBHbOLrNfk58XWKgkeDDQj5dmxFEm+XgS0i
	 wBaxmGBAeuuMuLf+tPRLzT4mQzcCp/xGaoyXs4xvtttxAKk7lM8ZkP8F3YbxTGDP6cZe0
	 VMXI0hLtwNudkeKQbzqFtRKaQcgF5HE9t8LUzo2Q0pf0SMzDVuyqb63ZAG2ErGUWioXAF
	 2tvPZfPCHNThe5WVkCBGjgu3V2V6EMf7C8Xm9cJrK9jhWDFCw1R2nlfKz5VqCYZndYfCM
	 A51u5VoQ7N7e0z+UKLg/2XL3S8AsG8BjKZf45vcKUPxaVe5QdJ/7CpWrtyAM8jb5Rhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CNmY+8XG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.40
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012040.outbound.protection.outlook.com [52.101.43.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B17A9606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 17:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B17A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CNmY+8XG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mA+hxFTG3vvPsFVbvY4qu1n0fDlpUium67A6gDWgK/vmzNOWyb1XkJaTNVAGZl1UDWKiFlPu9SF/umPemoyZELZMymrW2byqdqrCA9kG0hB8/w4orooj2oAnMqDar5bQC1ATFHuLENgRX6SJ3KxCwDHkuGQDbebM9516ElbLreI9+f+Z0c0wGheJmForRE5zfMu2iGUbdeEklU+L3cdhZ3Q/+wsPGt9Ssdm5R8jDq13SidljtM05pupCKfwW1I4XFv26Qe+/3SyL6BjgvjggknAjNBIGjmjFGqIZT7ybD1N5l4byGmglLcV8NV42LJmUkustkD0Hbr1TjK0+TQiymQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
 b=qVxG2rNzTR4U0DXK+Jn5M83jEp0ig6J5DuQMDN6k0SjDouiHrXaI4vAVczpmooF8ppQqJ0DkLBcU1sccOiwS9pJ3WpqyZFsXRYxreqBM5ues9pQy3OBIWhcDmdF5LsRD3QotO9FxE8yowyOqm79VUfBNhwlCuMiaFPzqPSy6942q4vclj2yYLwRNVaTRHHC9jkJgae5TToG/V+PtkLjjgholoS2F6KIAREDFXSJoAwHtG+GPf2OKHMqhSa6paYLr/xFsfEdxGSj6F3GkPyGydmjWF9fB4ht9LeBFgauSelhajYVoBnwqKcw+sst+ZpqPXRjLKqwxXnDTYx2zvkYmTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BZ6UjF9WZo2SmAwut3aKzfFUZTJhiTj6LMy6wjU03o=;
 b=CNmY+8XGMpw51Thv5krND+s4YM0wsq4KN0FXN5i0AVz+rZ+G6Cdnn0XjAChDNyD3GqKXJW17HJFd8ct6Na5xg4L/5Xj1Hqjjn+75Sfo973kGXzsFt9w6O5khL6fOviPNgSXWgdbIIDcj8L2p2SIivEJckQx2OTACZoYkaztPogC/+iRMTJv2tA4IPK0/FadPHqhDPY6rDfPI+A+feVP6uqd/I9xQlAHAMWm9RSllHG7iamq01xtYLm5M6RMD1Zj9gv0RMAuggjbBfUtNm1YurJRULL45gI496DIFGB4YgvXB2mJLl7ItO+ie4I2FgDWEG6Ie15+DEG8XtqF3jCYIeQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV1PR12MB392019.namprd12.prod.outlook.com
 (2603:10b6:408:514::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:31:44 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 17:31:44 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 01/12] iommu: Pass in NULL old_domain when
 attaching a deferred device
From: Jason Gunthorpe <jgg@nvidia.com>
To: Nicolin Chen <nicolinc@nvidia.com>
Cc: will@kernel.org, jgg@nvidia.com, robin.murphy@arm.com, joro@8bytes.org, 
 praan@google.com, kevin.tian@intel.com, smostafa@google.com, 
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, jamien@nvidia.com, kas@kernel.org, 
 Cristian Prundeanu <cpru@amazon.com>, Breno Leitao <leitao@kernel.org>, 
 xueshuai@linux.alibaba.com, john.garry@arm.com
In-Reply-To: <d38f0479995fe866a56bfcedb55368816622f9fa.1794942324.git.nicolinc@nvidia.com>
References: <cover.1794942324.git.nicolinc@nvidia.com>
 <d38f0479995fe866a56bfcedb55368816622f9fa.1794942324.git.nicolinc@nvidia.com>
Date: Wed, 02 Dec 2026 13:31:41 -0400
Message-Id: <179623270141.978469.3052142459099127389.b4-review@b4>
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4PR01CA0265.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::29) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV1PR12MB392019:EE_
X-MS-Office365-Filtering-Correlation-Id: 80a693a1-bc40-4686-d773-08df509a2281
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021135927099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	9KBb/kAVEuamrtB9Wxo5rny4tz10pf2BLo3oA70iLRuaJBrSdElaT3z6SQCuP5fpGJl0xm+WDaWUx1luY2MHb1IEGxyKkMzgtNOYeZJcq5GhEI350nXPU1Ml2BcnahtRrY7uMC/Ll/6HPSmJGAoOM0L3/X2DWTk1yjDAW5kuwHc2czO5vy5wl2ZylOGBaYBcvUD/O2GnMrI08rRfDOIJ4I9Hs1CJhp++AmlMzkKqXVaBqN5B2cY2Jvt2B5Hly8LM76soEV8yCdYgrjTuNY7HrXBQSLIWr3FABV931ccowWN+k/KOyhN5+2bK9mcUzCF1M6P23IQj1ItBBs/VJfSuYQlKaf1pazcC99261XNZTdoSbsqGCGZhNeQmpBDt1iQ6p1Dnff/wLqqDh8dqjSVaX0HSbI/xK+eJUDxD47fq6FmvOmrmarrlLnWyME5kG+Oq0AyI1psMV8BwHDMNHFoW2mR90nk444AoZb2j3yObzdvwkIsL3achDFNk2dI1VGA8XYiQOBMuaVRfoCJ6QpUYmul7JFqVPE/wjPWrpXkZkCqej8tWCULDLHeOGgzr6g9p2tJaBl4Yvp2G7VMde5JJ6g7DLZYd3HDnz8srttAgZ1rDhZuGgZJdPKp8eUYUFJm6WEOZKc5Q1ixnuMXjR1qlKIyNc9Es3KOVAgj8r7jbte8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cWI1YUZ6Sm9idnhVVWhBdjJQS3BXV0xFdGx3U2R3Y2pQNFd5RFQxd0ZzdGNB?=
 =?utf-8?B?NDFLVmd6UklSMVFZY2xvRHlaUk04c2FEYmt5dUVBV3YzV3ZkNXd6OVF2N2x5?=
 =?utf-8?B?YlJzMmEreEVmRFcrSzVGejNMN1c3c1JjZGJpRFE5S2JzZUZ6NHBDcnZiWjVH?=
 =?utf-8?B?UjNqb3Vwa3VWVVNpMFBHZWxWZ0l4V2kwTFYzNjIwcXg4TG1aendJcVVDcGM3?=
 =?utf-8?B?QUJvWlBtQVdQNFM5RHhzalY2LzhGRVZhWjNmd3ZETU9neHAyYzNyRHAwRUVM?=
 =?utf-8?B?VTNjQXJQU0V6K0dyNmJNUHV0Z3hjaXFZQUlOVDIvQUd1VW5nbFdTOFJ2MG1w?=
 =?utf-8?B?ZUFWc1Ayd3FJVVZEd2drMXo5K1NnNkdGRnRUNE5tTWtiSlVEZkJkQitySzRL?=
 =?utf-8?B?dWVNV0RUa2tqdUhYRFA0dlRBR0ZSYUsvbW9wUGFGazM0V0Q1c2xER1lxVzlh?=
 =?utf-8?B?UjFRaUk1T3VIc0NBcXNsNjRsTTlCd3FjQ1RMVHlCVFRQUDFMSW9NYSsyMlll?=
 =?utf-8?B?OUV6TjkwQ0ZkS3ByeDd2Z2Z2UXE5czc1Kzg5dGt0YTFuanIwQS9EZmRIaG1W?=
 =?utf-8?B?NG5KU20yV2Y0WnFWRGE3b0IzWmQ3c3dvanFaT1VZM2Q5YWREYTFHRzFvZFN5?=
 =?utf-8?B?Z21iZjVKVVN2elpLbGlzYnltOENhMkRGSDliRUdWcUxDUUoyajZEbHpaTmw3?=
 =?utf-8?B?TWpPTjBCWHFUK21oM1l5VklCSVRLampNYjc0ZGhGMkFISjVGQStLU1prOFl1?=
 =?utf-8?B?VnI5SGRjbFplT0JGQ25HeHMxalFXaVFMN3BzYXJlRk1zbXFRY2Q3bEJSbHlP?=
 =?utf-8?B?YlRUdGFQRzFIeEVFSENrSitGRDd2NGdrYWZ3UHE5cDcxRXMzZVJnY0NZc3Nj?=
 =?utf-8?B?K1RXNzJQY1hLWVYrRk9iODczQ1BTZXhPK3ZnYzFWb3ZCSWc0V1lKUENUK1NV?=
 =?utf-8?B?QkloN1pnVHhjNytIeDhBMmZXVk1tNXZVN2hiZjluSG5KaldQdnZCdFRXRGdV?=
 =?utf-8?B?dm1INHNJbG5BYWZhMGhLdldnYnFkbnp6Ri95NEhJMmFweExJL2U2MGdQdWlx?=
 =?utf-8?B?ZTA3dnlnV0x6ekFCRC9nNnZOMDZkNEE2V1JrNWhMMEFYQk02eENlRDNRcnJq?=
 =?utf-8?B?RVNCWkpybHVkVmJiUWZOQ1FKMlN0elN5TG0zVGxuZXFQNWRMSHNzRWVUd09O?=
 =?utf-8?B?VXJpNjFiZUJYZ0FxR0xrdm1mZmhYQ0YvRTRoeFVQRkd3eVpmYkZpVngyNVB6?=
 =?utf-8?B?WlJJL0hBUktkTGsrNUM5MGJxcGhOak9uZVZkaG1sL3JDYmNvR3B3YkdWNWUr?=
 =?utf-8?B?b0o2Y3BXNTRIdVkxV3o1cVBaSUlMbkNjMWFQellMcmRBUW1oWUlIcm5meWxw?=
 =?utf-8?B?UTAxb28xaGNPdUlpVnJFbTlMYUVQOS9yOTBZTys2c2IzSXAycE1rWW8xdkY3?=
 =?utf-8?B?ZDFFQytKWDhoVUFaNGJUY2NhcXJ2RUkzcUpLdHYxaW90WTM3ZjBMWGhob0gy?=
 =?utf-8?B?ZGVzM2huMFhJcGtwaWp6UG0xOFZ5YWdJN0JpaVdMVUJPWXVjQ0cweXhmOTM3?=
 =?utf-8?B?K3V3RVg3bS8vTUlOR2ZZZG40bEhwRDIxSHgwN0cvWnlWRkk2ZTdmMThVMnVV?=
 =?utf-8?B?ZENtZVRoR2RBWEthLzhiTVlzYjRFTUdnTmZOUGpxaVlRQVMrN2VyYkFhZnZ4?=
 =?utf-8?B?U3VCMkdyZ1U5aHV0QnR3UisxdTdGQk5VS3BYTjc5L2xuOWxuUE5Nejh1a21Y?=
 =?utf-8?B?N0tFS3hvRERkTGFqSE5KVXluU2JFSTIvek0zSTc0TkY0dEJSb0VyNFM2L0Fz?=
 =?utf-8?B?Z09RdFljSm9MdXRaQzdLYzY1RTFFU3ZTVnA3UHMvakhJR1VjVmRNb1kyMDNw?=
 =?utf-8?B?RVJscGtwMWNkeVJxVGtCbFdxOTJsY1RLaGVRaW1xNWJ0NlUyYjd0YXM5WlhE?=
 =?utf-8?B?WmNjWVNMczQ2THc1OXA2STMxNWtqMTBCbXZHZFA1UStVZVlMcjhRdWdJTkRB?=
 =?utf-8?B?Z3FDelpoalZBcFI0cEdDSkhYRSthZUdBcmNPKzBzWmlDS2xFWGllRlRxVktM?=
 =?utf-8?B?UnAyMFVqU2NCSy9qYzVFSVV3OVhabTcybmV2Vm80Z1ZDem5vVFpVaVBjajlD?=
 =?utf-8?B?ZmNWcE84Q0dFam5xVk5JTG5TSWt0TTdyZXYzVDhSd2ZOOVF1c05YdEFkK1px?=
 =?utf-8?B?ZFhITXpaWmVPOG1nOEVZZ3k4MG5tOXpycGk0TXh4dDFoRFBBTExod2tXQ2Ju?=
 =?utf-8?B?amJhTHIxVEk0NG9UNjk4QkxuZ0REK3dFSTBXeEp2emtGUjE5cDNOWHI0ZmVF?=
 =?utf-8?Q?szk3HIA1YgCRamy9iH?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 80a693a1-bc40-4686-d773-08df509a2281
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:31:44.5155
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0HHcrGmmUBbXUji5PqIF3r6osFEaR6fqhl2URN8kqZvSbxhdeH0S2Z+4ZOjphpgX
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB392019

> When a driver defers the default domain attachment of a device, the IOMMU
> core skips the attachment in __iommu_device_set_domain() but still sets the
> group->domain to the group->default_domain. Since the driver has not seen
> this attachment, iommu_deferred_attach() later finalizes it by passing in a
> NULL old_domain.
> 
> However, two other paths pass in the group->domain as the old_domain for a
> deferred device:
>  - __iommu_device_set_domain(), when attaching a non-default domain
>  - pci_dev_reset_iommu_prepare(), when attaching the group->blocking_domain
> 
> A driver uses the given old_domain to clean up the device's state in that
> domain. However, a deferred device has no state in the group->domain, since
> the driver has never attached the device to it. So, the driver would end up
> cleaning up a state that does not exist.
> 
> In practice, the first path is unlikely, since it requires the device to be
> attached to a non-default domain before its first DMA mapping. The second
> path is reachable when an ATS supported device gets reset before its first
> DMA mapping.
> 
> Pass in a NULL old_domain on both paths for a deferred device.
> 
> Note that pci_dev_reset_iommu_done() can keep using the group->domain for
> recovering the device, because pci_dev_reset_iommu_prepare() has unset the
> attach_deferred flag.
> 
> This will be needed for the SMMUv3 driver to support the kdump mode, where
> it relies on the given old_domain to unreference the invalidation entries
> of a master.
> 
> Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
> ---
>  drivers/iommu/iommu.c | 9 ++++++++-
>  1 file changed, 8 insertions(+), 1 deletion(-)

This makes alot of sense, I would have mentioned that the initial
attach already passes NULL, ie:

	if (group->domain) {
		ret = __iommu_device_set_domain(group, dev, group->domain, NULL,
						0);
		if (ret)

So there is no risk that a driver will have a problem with it.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

-- 
Jason
