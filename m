Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056107;
	b=M8F7BtwLaV43nudt08O/urfpoQhZHwG9udmM/Fwpv6BNIvTjH/Xgd/2zlDxI0MgmD03J
	 Z0/GNMhtfWxDXgiXAtw52pOQgWeTbjddT1K0210BHzxGREsOvXW7dAO4hVn0GVCbr+zZV
	 /RWQruu0nKkIE6QgrkdfQ0X1+e7VMs9LydQt69FkbY+kAI2NiCaAKmif1GNMFoRu2I8F6
	 QJuYnte7Chhakwzy+LZfhgScKJd9OjDl+tbwagcLM9dRBiqVhutV6yfpdAkn7U4t/D1rW
	 6W/rcuH/VnXYquKiJ8xxR8VVuYCn19TpEKdhHr5+4X1wrE73qb82yVd6MoM+2Mr6obA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056107;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=aDw5DQnL1mJh95L0HK1CE7IQLSodNNTT9G2TrlxL8U8=;
	b=kUGqiUDGSQOlp2gWc9QUCOABHc4yInB7uyYG9ZfmquZav1/WHN9enTEgYZ2612Spr32U
	 8GZ9cZzMknlg4yNnyv0Vm0d0zrpxNMpLIwtf2+AmunIT9spTXo3TwOmyO3pwP0nkl4o4A
	 A7Ac9hhHKmOPAodStu2yt1T/XUegHlCL3pF4vUX3E00/b81l3Cw/vqT1oum8+Z0B4DShh
	 TN9otIT1EMSRrLsVkgxX6xSRuoait7+kbANNJC+nSs2MdJBVscJCLu2/yoB8qpd72q57g
	 0BkMINTjMYJqFP3JesHWNnHoK4IRDaERIYq5FEeZaKnX6ozdC4kYCxHWWyAwl3WcJnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CD7LQtmQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010018.outbound.protection.outlook.com [52.101.56.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF8E606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF8E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CD7LQtmQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u5Vw/W/qD2Sd3CFW2yvDaKWj/1IqfVN5s8zRUvg3FB5oTUafXg1vf5IEAFDqvTBDimxLKZYxEK4Ln7sTxPrOUZyX9JzH1rxeZqTqRW29uelLt2xHXDphKN9VXXzw2hXx57ZP5rvvphgkOcEJCNrb2Oz+PFERENwJoAiNzyrCfilBvtlYyK8RImb1LzytzlK7hWDp7sBkQzmMhw/19bQC+U0+ipQfJ+O2Pmg1f6T9/WLfZfMR06M7mpIbFoyVFGFBVZXhRHHBhh1XCOOpqi/15x36XmVzrUtKT+8Mmo3NFVpnAQoxsgQWnAJiBR26AxfZ6AiM7iiehRSNUgKlJv3lPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aDw5DQnL1mJh95L0HK1CE7IQLSodNNTT9G2TrlxL8U8=;
 b=abDBL6yvat4IRSHHFG0LBdVMCG+P7L/JgMDMPOKcrgv+u+phGErIeYnq3Cyeq7q7LxgUAZWdt1ViJ+8PltlXROZm6em2yvlxZIb+U7vHhSvR3HgGDnL5V3jICP3a99nV3TsOk7X34+kbqSUxQQ+7XRgpTBJBNOVOrxpD0whzUJyKIbH41s/iAnoVCYkekmjtfpjfIIuYVzTIzFUD4YS0Oc35SBWlg3EPVO6tjWBqDY15GbNDNTs3xchasuwfDcQEnp0lJeFtmOAPSJQE1pmfXexzPREo5g8CIJk6cOG6JyBvmOxUfrXqqgqiFfFMoFws3lMY3RBPTlMosb6OWs02Dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aDw5DQnL1mJh95L0HK1CE7IQLSodNNTT9G2TrlxL8U8=;
 b=CD7LQtmQfsdubo/MAxBkML9HBT+nxASL2356TXSZRdjvq5dfRURXdUVoZTt1CPwv5H4CTw/bRCm6w5DVybNJ+0gUfT/7k2MurvY7o6oFbRWobvhFm+7Hkzj4mTQOcKTm2sS6nHsUef0vLr7hsuoMPlM5dHiFNMiN9yLW8JIDJblTywDa1ZKajczJKc3sbrrbjPRjFAG/Vu3WPK8s+UKc12ZKLCq/jKPLNkjNDsdt7Zy97wtcpMhjb4m2UDsXkmTyPlUH6cHmFMphAxUSRnCQS3NFzYm3vR1JRFZ7Xhz9HhO3Sf0YjvBDXI6YNPTE+IWyixXTqxRSlkmY0YRifktw0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by IA0PR12MB7721.namprd12.prod.outlook.com (2603:10b6:208:433::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:28:19 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:28:19 +0000
Date: Mon, 30 Nov 2026 17:28:12 +0100
From: Andrea Righi <arighi@nvidia.com>
To: Tejun Heo <tj@kernel.org>
Cc: David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>,
	Masoud Aghasi <maghasi@disroot.org>, sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.4-fixes] sched_ext: Fix unbounded format
 string reads in the bstr kfuncs
Message-ID: <aw2kHAG_cG8uZq4P@gpd4>
References: <20261130075303.1261456-1-arighi@nvidia.com>
 <9a62510c0dd0fe29ed5a40e89aa80e83@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9a62510c0dd0fe29ed5a40e89aa80e83@kernel.org>
X-ClientProxiedBy: FR2P281CA0086.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9b::14) To BL1PR12MB5174.namprd12.prod.outlook.com
 (2603:10b6:208:31c::19)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|IA0PR12MB7721:EE_
X-MS-Office365-Filtering-Correlation-Id: 591f5318-23b6-4fc9-2f46-08df4efef180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	svVtOFXGe4XTvXE9PXFpbXcYds8HnOXBCL6cdCHhqd52WWxtp0kOW8mbSR1kgFLRj2kK1q81/hruoBRyqlGPlfW1uWng+F2TPb0Wu/UcbTTFy/yVQNBr9GQI8z+kZ4fSgIfJNmJepjD0V4fRopPFEl4K8aoKsO0qkeCFnOs3ybbt/Xr21u/2HIiSDcCpcoX4qbQZHDwCS1bwnfGJ8nR6cI5vB+oMsE4/Sq+e3HSb8p5C2Eu5eL4YH9o9o3CSiCmU6HWkSwfQHXbgk2l+xeX1yesOgT/ozM9O64zxKIpShXnYK37vjsyWQ7AntPS8fOR4kDQIk5DdthD7Z4aTkcYrpOR5hS6njyFwCdLbVD5qlpuZz70g7oGKjJrdDnQzXqq2PvJq7n6+5sloYKzEFi+qnxqB0PZJh9Y4++uid4w4MR9a13EfAtgFOqAGD6Y2D3vt2fUENUU6LT0qIXrm31wQokFvQMbcfAsv0io0/tDMq+Ruqv5e6xwHVFV7iU2ZInpNt0OzMJSuMydNKJaFVFXYoKnRSWd+Kg8TR5XwjqAkZ85JAZW356FdHo63G3vgGLNopqmdA9qICs43bYCEpoTkhDijoYH8KKs3dcGURb6ZZdQcNzxLfDq3fJOSmat62HMWyjOkc53SU5/aN2H2sOgYKbvyePMxns0yYVlz0+EjWqE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?wKDdaqBC7DY3L+0ksWbCYM2pdFuonKy9GI214D2VO5Cmr/nmPgRvWEp5mfg+?=
 =?us-ascii?Q?Kx2ET6Vkq5L18E1hXpCl+u5ALKHvZxpoPTwXxMbwQ8jtbiLpcBFlgib3Zpxp?=
 =?us-ascii?Q?R7cE53ZIpmPek4l6JGK3Xe0dYy0ArPHsZB3cZF8eJSxkNcsDER4Rg99pl5ld?=
 =?us-ascii?Q?FmIsvGZXEhXnNtK5A66JwiEHIFfDtyljvt9XfKin9HY197axLNA+VNe6r8NL?=
 =?us-ascii?Q?3mnITFIGC8dm0h66j+gxDkegBPDngqCsATPNalq3i0JABJZFR71CN5Hie14b?=
 =?us-ascii?Q?phgfpApYkz5n3WV31LOyGutD0PedduG/3rosev+muEAGHqV0zh9yZNutnNsn?=
 =?us-ascii?Q?lFjhX1v1I7XQf93nyTjrLrKCNLLwMoN7rNsmdgi69tc/hbzMJjEfJDf5DaWL?=
 =?us-ascii?Q?OCGaOjGTbpfV/LdOQQ2/Mo9jnJNUX+wD8kMzyb+OGlTwz8OoH/UTjr+7v86z?=
 =?us-ascii?Q?4cM2PCVJ7hDht15tEoCxErdkyp3YQN0/1jgsxTs3jaBCkyA72Si0TkUcrsIO?=
 =?us-ascii?Q?RNCnyS1rYlXBnSWGbb001WM793CI/0DCzL9aRxa4hUVkgTLRX568rAn7x4pM?=
 =?us-ascii?Q?azZ/3u0OwXMFOc19Ovr90yB/FIMyz+Xe/qGMfC81Qvd+G5ocSdmFL5QI2liJ?=
 =?us-ascii?Q?Kcf31xqc92Om85AUt1xlFOdwZSrijGaCPLxFrx3yQY+S2qwSiE51zoWCBvW/?=
 =?us-ascii?Q?HDbgr6K1s/m++2yCuQplCHxWULEmVn7E26dEZjRL54HUl2d/tYtHLRpLThq4?=
 =?us-ascii?Q?dBQhgrXR6PrFJHAiAG+Th7oSXk4uHfJiBrVSMgYE9OpR6mgnxdo8SdHh4oui?=
 =?us-ascii?Q?bOrhvk7fMkha9NTZLvhSb7ngcKv8sqKS3a0T0UxpEtnDNMYKw5N7rEhtNvfV?=
 =?us-ascii?Q?/0r84JpZ7OJ2KvCSrVMWxIDAF/ZU6VBnj9V9tXnXvnmpd/sW8e5l63Y9RN+C?=
 =?us-ascii?Q?RGR0QBzCinFYv8MrjWDjQowTbYrM/DSDo5by8zLhP+oaYWpE1HUFMZ/j4qJZ?=
 =?us-ascii?Q?/GSpk1s3PfkWbyqncINW/DbD21yJTks1zZTzB+HdXgiLuk2uuBIdMBk7SDGr?=
 =?us-ascii?Q?5eCdv231mZiHLYUuwiC4xhRWXrGlOyM2zXqqHcHcXZqAX5JILWWM3Bl2Vp4W?=
 =?us-ascii?Q?bvEsV8Kju1qEZJ3Uo9LXzxEL1f08Lswh1Dsa0HRdJZ49Zr4eQ87jRSfs6QMh?=
 =?us-ascii?Q?k5cNzlo0qNFIiEfOpjZvTPJB7mLlPweEF26RcW6Ku46lpA8GRmZRLqzRWKXG?=
 =?us-ascii?Q?wTnQugdJPiLc+5iVtxXpiwtse1aOa3JQFDBfvqwpiU8gDx91aLFdyff1GsNA?=
 =?us-ascii?Q?URtVHbYBd8pb57vNaQFWPaYC+uB/cK0IBPvnlfh6OVISAevz4Nxg6gvekrkx?=
 =?us-ascii?Q?nirv72wbg7E3hNOAM19Mhz65auujHLpukjSvkjLMFUiconaPCIQeCx7V8ADM?=
 =?us-ascii?Q?WFXYdg+Lm/UOtG4KFwTr6LrAsqTvGk+KASOvWWiadubgAq3ShWakwJHhP4+v?=
 =?us-ascii?Q?QzZCzX4TcrISkIfd07OZvElCeffXtkN4+TEHHuPyjvfCWO2cmdTQyS+mn1Yi?=
 =?us-ascii?Q?+7VrCwCONzPUyGMfZM0B7KZ9TZhun6vqWSHgJ2FltLo/KWp5erEm8Aeh74ik?=
 =?us-ascii?Q?kLh0KWYaXQlJdkreDHon8izpBTlilFxs1UcUW0woLUNr4EeVq1JCWQ07q3th?=
 =?us-ascii?Q?Ejza7a1Ngs7ueMeQAZUhxcrGMFHLTj39b6SUnaoQlbhmeqmIr6BaJEluX3FO?=
 =?us-ascii?Q?7pyuJ9nP7g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 591f5318-23b6-4fc9-2f46-08df4efef180
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:28:19.1599
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JLw2IofwS7VcNPOa0u6Jij8GczzsL6I+Qi5eiiDYj2u9lgkVe/nVzAXTZip7K2v4OkhTPYPjqu2fQdtUEO4TGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7721

Hi Tejun,

On Mon, Nov 30, 2026 at 05:36:25AM -1000, Tejun Heo wrote:
> Hello, Andrea.
> 
> On Mon, Nov 30, 2026 at 08:53:03AM +0100, Andrea Righi wrote:
> > @@ -11513,11 +11535,11 @@ __bpf_kfunc void scx_bpf_dump_bstr(char *fmt, unsigned long long *data,
> >  	}
> >
> >  	/* append the formatted string to the line buf */
> > -	ret = __bstr_format(sch, buf->data, buf->line + dd->cursor,
> > +	ret = __bstr_format(sch, buf->data, buf->fmt, buf->line + dd->cursor,
> >  			    sizeof(buf->line) - dd->cursor, fmt, data, data__sz);
> 
> The reentrancy that sashiko pointed out reproduces. With an fexit program
> on bpf_bprintf_prepare() calling scx_bpf_dump() on the dump CPU and the
> outer call passing no args, bstr_printf() runs the inner format on NULL
> bin_args:
> 
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   RIP: 0010:strlen+0x25/0x70
>   Call Trace:
>    <IRQ>
>    bstr_printf+0x182/0x8d0
>    __bstr_format+0x12e/0x1b0
>    scx_bpf_dump_bstr+0xe2/0x310
>    bpf_prog_1088b804fb0352ba_bstr_dump+0x117/0x1ce
>    bpf__sched_ext_ops_dump+0x48/0xa4
>    scx_dump_state+0x4b9/0xe00
>    scx_disable_irq_workfn+0x7b/0xf0
> 
> Without the patch, the same test only loses dump lines, so the oops is new
> with the shared buf->fmt. scx_kfunc_ids_no_tracing was added in this cycle
> and this is headed to stable, so can you close it in this patch instead of
> a follow-up?

Meh, I noticed this email after I sent a v2, which disallows
scx_bpf_dump_bstr() from tracing programs, but that doesn't help stable.
I'll send a v3 that detects nested invocations in scx_bpf_dump_bstr()
and bails out before touching the shared buffers, so the fix is
self-contained.

Thanks,
-Andrea
