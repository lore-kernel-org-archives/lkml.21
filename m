Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796013482;
	b=ZfqZxjcqjsjYNjZBuRoz5+808Vh3e7m1Izt0W9SHGtmNMqb2B3FICQMSrp9N8QL36XGe
	 geOY3HLjyZmavmq9DSmUC7gmmVP+2FkaVPzGR0rXcTkpnWaPPV5vOe41nCj+gV+ROOR1Q
	 gDygfNSA0Y2XBU1zy58OM5xN4i92z8ltGH5XJX5ifBBD1OBgO6ih0pg0jBEFTKlDx/41o
	 YbR1WnhD/TQ67sO7tZViJ708uYNsNLDmiHWYFkj/9DoZSYgWRxMDBGDh+/xvJpmbiRdzJ
	 fakJDL4MRoNq2JLwJcKzmbSo7Dy8MxEvIXEN0zCzfIzasiz5vkTGgDGPPv/gN1VUTNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796013482;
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
	bh=tf+Qh8TnJaj+c8bTsgiVc1VSFEdjYFw7miPGPv9alrc=;
	b=l3WbBh8AVwmbeh9PRtzSEIyAyFy50LTUvDwr4Zr2a0HdU7a57BZ4qA/YXvowR3avrDbz
	 hk5951F3u245a1DGrf5ceyWQNNGMYwvFdUS2pGlmVN/44AEj2oMtPXC/mvhMy54JmXaCg
	 WkePRsshzYVZOorqQi+RERahvoJfhFArHRK08Wg6j9ZCPSOrZXiESP8xJ8JQkK7/cUOt3
	 jJYc/gP9voS9pfQqB19obtHR3PggGb7uu133qHNdgjcQkZbklKFEzSKu0m6QGEW2iVg/u
	 0naw2Hy6oB7Xl3VmpdKB9ttSkfjT0eYoWVfLbjFATOY6mfdIVTy9QJJEYIFhXqErPWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zVQ9IsZ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.14
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013014.outbound.protection.outlook.com [40.107.201.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF66606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF66606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zVQ9IsZ7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oHqsH9PFfxVEDSOFtkZJD+L4Ae+ZxH8PyGv2TcEnV3//uaFBOxf1neGmmF5IcpMUUQWzk1NUSWYmfzTBQBbWgB9wsNf18Ke2k4WGglxxtliElSEkSgHWevIqogt820des58ASYe4rOe/gF+jxZGefhz+ivkZXfApUwKpU/DFzDXzaUs3sWpwQ4W0f8IaGTpfm2GVX3rRay5qlSIZdScPhZq4eG6bmfcqIb3LBje7SlqJhLr7YICwpCmabAnH9cKpWj02cwPv355v3ba4REI+L9uZwKcRYzvEmLOMtdc1Y9DxjAKxWLIDGOMbU/yUo65rLmKDY+krwcqLDqeulERJpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tf+Qh8TnJaj+c8bTsgiVc1VSFEdjYFw7miPGPv9alrc=;
 b=jRhgFmPjXIjY2XSNF3sDnIDQqwySGLS87rXDjvko3pbpymZ7xljApz29upOnnT5Zau48BWN/hMp7SmhQcmofL+Fw65G7X1QkECwbQGjZfvv5bjxUJCvsE3ZKN8bCydnEr8swcK+5vCcN07An6dT+FIZgP0sCvQcXnwPBrYawDPfoNyE4tQi4SI4YMruYxWHMuxmo+y2sLxeEghKtkWFSQwU3/mxsJp3fKiNBwzI2ne8iGetj8x5XL/738y5SeSKHKJasFGG3j1qHAinUqG2A134prPe+mH9on/oG/WyWVz78qVsua/2zVnN+EV8Nxo8Cg+4JIlc0P+nxvW1OK/mq9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=debian.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tf+Qh8TnJaj+c8bTsgiVc1VSFEdjYFw7miPGPv9alrc=;
 b=zVQ9IsZ7yw5EaLlauuRCtOIeZam1qwzlH7fBEN+FUfe1VswDPgGWAvNsC7UhdDoEYC0l/Tg8N5sfj1HN3qJefV67HdSnuvG2ZurCvnBvIBRZ0vbYjtker6M3QPbwpjfo4wuuSRyXHkfhAsS7TDir2ncevjbo8l+TYxsQYlIOkGA=
Received: from SJ0PR03CA0175.namprd03.prod.outlook.com (2603:10b6:a03:338::30)
 by PH7PR12MB7869.namprd12.prod.outlook.com (2603:10b6:510:27e::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 04:37:56 +0000
Received: from BY1PEPF0001AE1B.namprd04.prod.outlook.com
 (2603:10b6:a03:338:cafe::5c) by SJ0PR03CA0175.outlook.office365.com
 (2603:10b6:a03:338::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.615.14 via Frontend Transport; Mon,
 30 Nov 2026 04:37:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 BY1PEPF0001AE1B.mail.protection.outlook.com (10.167.242.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 04:37:56 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 22:37:54 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 22:37:51 -0600
Message-ID: <ba8ca63d-c8db-4922-9cb7-480d2958cbb9@amd.com>
Date: Mon, 30 Nov 2026 10:07:50 +0530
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
Subject: Re: [PATCH] sched/topology: don't claim sched_domain_shared twice on
 the same domain
To: Breno Leitao <leitao@debian.org>, Ingo Molnar <mingo@redhat.com>, Peter
 Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Vincent
 Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann
	<dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall
	<bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider
	<vschneid@redhat.com>
CC: <linux-kernel@vger.kernel.org>
References: <20260810-b4-sched_shared_leak-v1-1-3eacd249d0a3@debian.org>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20260810-b4-sched_shared_leak-v1-1-3eacd249d0a3@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE1B:EE_|PH7PR12MB7869:EE_
X-MS-Office365-Filtering-Correlation-Id: fb0c7fdd-0362-408d-f8be-08df4e9bb449
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|7416014|376014|23010399003|36860700016|18002099003|22082099003|921020|56012099006|11063799006|261026140227099003|261022105027099003|261026121527099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IkBzAeiUGHooOaAYZ0JSvzHlnZzIs2D+9Xc5lODLeevP94Na4NBiJeyMqkixkKUFbQnD7EM9iZY0PpAS8Azhpx39R6lPEOq26eQcTbtQWlQhcw16IEemeRc6XOc7shOUmZ2Z3pjA3oE/lDJjRsbiMKItK9zMWVzdhLCJHu2wNmSqupRVgWu+GJiC00aYT2aU1TMB2k3VfADUOJHjyb56Mo/kbqYSTLXFPn5tRgIebvdsB1OG7DTBYlUG2WlLMPAICssobmQbhhbiyuR1zS7nJ+CpzxNVRP4sLcWBzX5pC6BfssRMfuYmst3v+WxLId35Z5uxB7kswQNTRMFyG30W8A+ZQYjAmnsM5iq9v7WsE5INEGu3202vvLgwZMldOXTqeV4XxGZLXNOHHL5nS+t6Yt0fPwfC6G0Ai/ixXgnJsrfjp77y4slYVsj927euOsBmOCnT7ciMSVU5zstakqdDoMYXMW3ETFlenG4azwHomkpdR2GJanRYW25/TbsTyztYkD+AqMptTL2cRTICn2oXqTjUzArEykxO4I6Zf4AIGxsF0RPtikKR0b+74lxzAxxwq/ykCN5jLZ+hvcJphRhG7u7nnoYTrMaDWxLmjXNnJ6QJclVnrkduknhrzZHZIkvsN7EcTA0eYo90ZbbLNM36ssZaIiDYox26G3PutHQjrdIvOySRBFM7qjp1BJpAcOYPxGmEehHDJABGo8fXWi3Azw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(7416014)(376014)(23010399003)(36860700016)(18002099003)(22082099003)(921020)(56012099006)(11063799006)(261026140227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mBVq26ec/+AsFVgKVlsd1jfIxM2ubVHfUD1jb6hBi4ckkaY2uifSpsrZmuuyIGBkziGb4eM38+LxBn/JAHZFgve8tAr4VmA1pTLZYI2zxbrPwPPxB8sppk6x/52skRVpGXoPUJC+GxbW/z8GPxhleZNt3NSaI0iw8ijtBquPSpaYSKqaygV4Q0rdhSkrB2OAYnmG64YJoIzirOSQSox8SRu8I4/QxdxdBLVMm/q6CBSGpUm9VDPSlsEGbqaJIjQGe5lHUXKxMMDo00rGdGpCruABGWglUhuuavPbm8qYE3LAqU6Rw+0KR5WAKcoEylFrqTVjnGd4OcMV8EFgHq9mv1tsNSON+0DrfIkPpZ46RMrf6svD8GnRGfPZYdEOLQmVLc6fMyqPd/OygKXLqwLPrm/bKf7IhHnX7EGAbhmI9NPaXfm3RXVNugHl9KdpuJjD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:37:56.0286
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fb0c7fdd-0362-408d-f8be-08df4e9bb449
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE1B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7869

Hello Breno,

On 8/10/2026 5:16 PM, Breno Leitao wrote:
> diff --git a/kernel/sched/topology.c b/kernel/sched/topology.c
> index 5a29e506c25d5..206552d51ce2e 100644
> --- a/kernel/sched/topology.c
> +++ b/kernel/sched/topology.c
> @@ -3169,7 +3169,13 @@ build_sched_domains(const struct cpumask *cpu_map, struct sched_domain_attr *att
>  			sd = sd->parent;
>  
>  		if (sd->flags & SD_SHARE_LLC) {
> -			init_sched_domain_shared(&d, sd, SD_SHARE_LLC);
> +			/*
> +			 * The asym path above may have claimed a shared object
> +			 * on this very domain; claiming it again overwrites
> +			 * sd->shared and leaks the first reference.
> +			 */
> +			if (!sd->shared)
> +				init_sched_domain_shared(&d, sd, SD_SHARE_LLC);

I would prefer pushing that as an early return into
init_sched_domain_shared() but this works too. Feel free to include:

Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>

P.S. I think you should also add a
Closes: https://lore.kernel.org/lkml/akeMbyZGmbjWSZqp@gmail.com/
for the record.

>  
>  			/*
>  			 * In presence of higher domains, adjust the
> 
> ---

-- 
Thanks and Regards,
Prateek

