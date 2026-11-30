Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.33
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010397;
	b=PY0d+4wL9V4+9HlznAsMrL8NQr7A+BKiY24qFmgfxpaqNJfv7W9Wno/DA02vyX0KHWqw
	 5DF+1fzk3c5ZrNXnMSDk9bo+hwGLi8YLnRjTwsVGIPTK0tig4LkcS8Jpd6xoeOiWhk11e
	 I4g8UFcdF9B1F0DQ9C2NliWcUmbDt2PVUJbledqFwW3Mnzkn+Ycac40/B6F8RH/z0ThZd
	 CUOzRnctjvcVbTK02DVOtjWxiMLngYaHA1Hv1KNj2olvjZXhmPlUDjYmBZVbdWqIJdf7y
	 skIFaAh8e75YYZ7XgNOmv84PHQBcW1hnjcl0qzznCkhTH+n1lqAHlrpN3AD00A0vkUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010397;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8Dz+uHNp/ovLrh577ru4coKoHGadu1+L0gYf4ygq/NI=;
	b=4jFdrg0ZscDl3Gwgh8GMln18JTvsxDCYwkc4f/jYY/YTWloLZjv1VP7Ouyv3RTa2NPBF
	 1cd7SRdFdGF4WKDPwBLOYjv1JjClINkdaczth6i5YWyOWUYLdpS9y5yzgAFdT1WtJkRXt
	 nrUVFy6F0IVhCtGhvsyqgpbJl1W691Sg7firpvgjMseNMiM0ewAuJ9+5D2rWaGwudjItG
	 jqEsreAelH7rZ5QS917iavNhrJu9FtxZfM1XSLwJ3N7lKvqTmJIE3IFesBbh74+iENAd3
	 PM+xWtspuMqzSLzvK+Ef/EJolvT6lHQNUYeilH1GyKdWREDSEbRorW3eaE9xz/wLZFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ENXiB+KP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.62.33
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazon11011033.outbound.protection.outlook.com [52.101.62.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AA3606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AA3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ENXiB+KP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IEwY6Mb2j3SI39R9t5WOFsH7TZvcMfs4F+wroLIN0MT95Ick6+A0nusDt5Up2bLooxhe5C1atm05Czkl05b+ecaJuPBZ7T/ua5wMbsjT6ZqxKHHgBqhQFcYZhpwcgL27f370rHYX/1DQL6jHbsf+mc/Ex6mPZeWlRxg3upXpXVn6VOapudI459wF2PmRhL+V7F392r7J7S+DrZwh8TOKLGNoC3GJFjs+RgeDKXgal9RfMX4Efnu6pGHeDaVBaTtfuH66nymbBpuIpGoL2mcFa5WNkbQ171cNJIxfUwdc6XUn5ZIGmFeDeJ/zxzfWKIhokGK8EgKF0vAPOeIT+Gpf1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8Dz+uHNp/ovLrh577ru4coKoHGadu1+L0gYf4ygq/NI=;
 b=izCBtdH/5BO+z5DXaVYgofw3cpqluKVYwXO8XNB82iKHkUYMac6v7lt1+i9M4OBXUe+CzZY/lF2AiMFNXMWBCPsIGnieTLNZJtYI71sH7JKD8j2s6mwcT7wvpjviJ/gwAOWcD4RMSGOxCXkkBWsMwTbtbdkK15D2KJp+VO1X0A3t982v0Zfq0KqBmoSpZ4Xi2+FATiVNjrwkcFv5Zak1x1ED3A65YPsN12ocFOorTrNll+WKPEAob1aQAdsLt3Lt2btzL+QpnQ2llsoSXVOyq7uSKgKUWrySpmPkEIjf4DjE7pMAdg++EFnLZfC8llQvUvOjSHATXdvs2c7nDNMKBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=arm.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8Dz+uHNp/ovLrh577ru4coKoHGadu1+L0gYf4ygq/NI=;
 b=ENXiB+KPF010QfqbIyvHIdlNE20d1KQneQtevd0oDfxVyh+1UL8Rb+ytdghmn3jkpdW1YWEeKxRUK/7uGaMzUVtsk9i4mWyCai48Rkj8JLuYRUlEWMUQaly4ez6etbvT14dg9ZDixNnqMPyNTqxD6F5JkbQ/RphzEsMvlGIn/yE=
Received: from SN7PR18CA0002.namprd18.prod.outlook.com (2603:10b6:806:f3::25)
 by DS7PR12MB6119.namprd12.prod.outlook.com (2603:10b6:8:99::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Mon, 30 Nov 2026 03:46:27 +0000
Received: from SN1PEPF000397B0.namprd05.prod.outlook.com
 (2603:10b6:806:f3:cafe::7f) by SN7PR18CA0002.outlook.office365.com
 (2603:10b6:806:f3::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 03:46:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SN1PEPF000397B0.mail.protection.outlook.com (10.167.248.54) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:46:27 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 21:46:26 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 21:46:23 -0600
Message-ID: <0411e39f-4561-4cda-84f9-0bd48f0c489d@amd.com>
Date: Mon, 30 Nov 2026 09:16:22 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: Christian Loehle <christian.loehle@arm.com>, Ingo Molnar
	<mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, Juri Lelli
	<juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<mehmet.fide@gmail.com>, <linux-kernel@vger.kernel.org>
References: <20261129201053.80590-1-christian.loehle@arm.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261129201053.80590-1-christian.loehle@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN1PEPF000397B0:EE_|DS7PR12MB6119:EE_
X-MS-Office365-Filtering-Correlation-Id: b18736d7-e9e4-4f40-1c88-08df4e948310
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|7416014|10067099003|56012099006|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	cofso1TSIJQ7fOpXKdSlJXSEapNI1Z8lyK4lhjzYd2n1Vs9ZPe3bawq1Se/3EH8xkWlY3TJDF9T5kH9gYaIeYDUaVqtdLmm6W/6glnCKnGRDpCzyv4iJO1StJZUS47Ii8CWrRn3+yiEwPjPUF1NswkVobflXK7nwm+0M1kjFHThgi69vPyx8ZO/kso8Qm/HsAbS3/8DFeIqQFXwsWBBLghDfZjnfj5UIqmSOxCKav5kFiRaQxLuNrRxeKHQ60AhheTb1ASih7qNdis1OIVQCiRthgg1B7/kqleQJdc+C94H4s+PuPJM8S3eqydL+nWbNJ4P7DIx83DLxsYkvWs/nRomSdnB91KwlRCYP1GZwlSjf6689VtA90KEVSGFELyDLqGhzNs7jAWIkjgWxHHVkYWXl1GrVw1nIFeFxY7P/ZIM6B2h51f4ah4dsHyBvcFQslBp52WifRv4si4BJt9PaPHdke3TEVIu1sGvJNSOgLUzm4rBEXpQCcUdt6glf0zsqaE0cPzg+EUx8BzofECO9R5/HiFMOVqCDX+h0Ah3/sZbKwVACOnQ2LRE++Sg91RevqYZRcZkxp/7403nsn+We5DhHelznjxi0dXV2XhZCCORgR5hs7CQ6DuJhPfQiROK7T9WCDxOaJbzkwVpnbsCK/whV3yj5GzDT6Y6SK8Y5dMi/34lJH0u9/zcwapGBeWHY
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bGvwtD5Y7rGceZzbyHtXRrOoi4rVfxVAgGDBQfPbC+Hs9OpbWC2l2myQ1cxSd17A9pFVR00lKlx3xyXsyl/VXKeaHJ8xWRYlzkuZCcIvo/fi2rgB6QEO7EraMxZ+LHmWhHQnAKW/RHu1flSmwkTTYqjLlLYX4jPIrmYVcKk+nX1mgVVtiyC/4HdfnIsIFI5mFF27LYh0TTY8lReuKEKmBSya9BItMz9nNuP1FGMswOcInCM2MmPnlT0F2mYrzxHR3s5Xv76a0hZoIlIRSGK+4p1n4dIiDihdpPHDcenFZrIKO/WkO3PU3HVTGy5wadKvkIabt7XgUiFNKQvhFnH58tTnWQU3acLRjEeX/PYQXIUt9q35S6hRWsyMll+NIu5HEssUlXxH8RtdhDc4acaLynJj5SFaHFr/xka+EI5TLsNwcaNKqy7aoADsOUcL+/2O
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:46:27.0261
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b18736d7-e9e4-4f40-1c88-08df4e948310
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SN1PEPF000397B0.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6119

Hello Chris,

On 11/30/2026 1:40 AM, Christian Loehle wrote:
> Schedutil was restricted to SMP when the scheduler did not provide
> utilization data on UP. Commit cac5cefbade9 ("sched/smp: Make SMP
> unconditional") enabled PELT accounting on UP, but schedutil's Kconfig
> restrictions remained.
> 
> Allow UP kernels to build and select schedutil, including as their
> default governor. Keep the existing performance default for ARM UP by
> selecting schedutil automatically only on SMP.
> 
> Signed-off-by: Christian Loehle <christian.loehle@arm.com>

I can see schedutil running with all its glory on my UP server :-)
Feel free to include:

Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>

> ---
>  drivers/cpufreq/Kconfig | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/cpufreq/Kconfig b/drivers/cpufreq/Kconfig
> index edc1299098d4..da6dd2acb3ce 100644
> --- a/drivers/cpufreq/Kconfig
> +++ b/drivers/cpufreq/Kconfig
> @@ -37,7 +37,7 @@ config CPU_FREQ_STAT
>  choice
>  	prompt "Default CPUFreq governor"
>  	default CPU_FREQ_DEFAULT_GOV_USERSPACE if ARM_SA1110_CPUFREQ
> -	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if ARM64 || ARM
> +	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (ARM64 || ARM) && SMP
>  	default CPU_FREQ_DEFAULT_GOV_SCHEDUTIL if (X86_INTEL_PSTATE || X86_AMD_PSTATE) && SMP
>  	default CPU_FREQ_DEFAULT_GOV_PERFORMANCE
>  	help
> @@ -97,7 +97,6 @@ config CPU_FREQ_DEFAULT_GOV_CONSERVATIVE
>  
>  config CPU_FREQ_DEFAULT_GOV_SCHEDUTIL
>  	bool "schedutil"
> -	depends on SMP
>  	select CPU_FREQ_GOV_SCHEDUTIL
>  	select CPU_FREQ_GOV_PERFORMANCE
>  	help
> @@ -187,7 +186,6 @@ config CPU_FREQ_GOV_CONSERVATIVE
>  
>  config CPU_FREQ_GOV_SCHEDUTIL
>  	bool "'schedutil' cpufreq policy governor"
> -	depends on SMP
>  	select CPU_FREQ_GOV_ATTR_SET
>  	select IRQ_WORK
>  	help

-- 
Thanks and Regards,
Prateek

