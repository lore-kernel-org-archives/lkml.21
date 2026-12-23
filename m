Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797994994;
	b=WFFKXNY5RlGOx7icZxHDxJ+dSgeAA+2yGsN+UzHZTkGWMHjLv8Ha/V4UX6HSbex4G2+Y
	 TycWTWgDXLslcbOoT+HnMx3NFbpRDFT56zyyJQX6ob5SRhP7SuIFz5sXTI7run7FJT5ul
	 jPLToNopVmKmFxBeRuFg4/yjiZJV4tH0+JqRgs1magbbVCnk1cxrUUnjy2oXtq255XqHe
	 w5mZt8HZMC6ADk/X6Y+ih/ZH8xYcdwiusb/rti74jjfEPZu1+71XFr5/v+2SlYfrTCrE2
	 ybHFrI3quAvDVmgsoUG7tZ6tO3ochhZ4q2Vj/UhC4nyn/tfD8AWlDEmgA2vG7PUN6Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994994;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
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
	bh=VNqH5RjPpKx6Xf7DzmzuAMPM8/rR6TZFVhT21PAvxMY=;
	b=Sjr9A7ImykCAsLNH9XGXSfkbQW4EroDu8wOYOtqQT+mSsla1oP2lK4j8V0AKZQzq3DXA
	 mcUdpP9U5pAyae7WivR/SVyyvUBKhLz5ARyP2lBIk9XOmLiqZBgzgIa7JAiCUvIm0ZA7/
	 wj0snxheSiMNAkElrKW4Vgx67E8DKOd3jUWtm838A2Uwu7a/X3b6NEXmAZ/3EdlvdI7dv
	 Z31zxh3va7CHDaUnbyk9dsyH4GcxQU5Dr0KMJ37PXq1vcNWD+/Io+HDkZWFxcLzEfBD/t
	 dEqeRB75bMx71Rzw6/NiNx4DUVX82G7Cb23J+Sr9sC1PdZPC4PC4t50mMlkkjKQk4aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="d94p/qC2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.38
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010038.outbound.protection.outlook.com [52.101.201.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D13E606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:03:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D13E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=d94p/qC2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a2vtAkfCFFaHGMjECXTTjbVWFcbgAw2y45pe9VbmzIxof/02+sD5P84FWCC/kFON0VkK8TNBXrarpzpnJ7QtNwpLFPKxBqqoXynRRl60tSwY9J8AULmdP/lHiFfhEAfTwGQga6TKyFU/9QAy207q+swIMkdf6TKRnurq4E0rZq//nWbuKBQOu6tkbHmoDMc50Lsl+pwa+pwB+x24+OWFXE7AggoRT9uqEhKMNPprJqEpYaer8nRMVeImkx1Kh8/1dkt4046hno8w8c14e2pM1Xt/ujk1ophE1P2RGmCRlvK0GeFVR8JQm2UNsVtnOr3BaWPp8galPsB9W70wwzp6YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNqH5RjPpKx6Xf7DzmzuAMPM8/rR6TZFVhT21PAvxMY=;
 b=RRi2GGR/3UH/PyibuveIAiWINKoflty0CX6JGC5e/ALaWF7kw8I3lI5VxTgG5L8N/ZYCbbML0jvBHWE3N/dgJ1YGPY4k7/JDy6TMl6MKqWkJnaOG4kaUYX+411W4XanIbOr6IC1oNV8ukI3e+ytoR3zNxQ8BTZIkTzDHQDV0Mtg6OS8M7GZTx4haS7OH66pe9NaEC9yk/TqahlkvxnyygIv05lJuK0iSLzlkycnXdebuTxDwNSemdjqshHAr5yEwpL1uibdUqxyy8+NQ6OMEA5qdFqPKgFWy5WZOIzpDCT/SfJULgFdll/I5YZyMjJZTTBn4Qghem/agln/JbH/22A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=gmail.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VNqH5RjPpKx6Xf7DzmzuAMPM8/rR6TZFVhT21PAvxMY=;
 b=d94p/qC26yl0cEUDHmgDIwI7YZHJEIJ0FnenVTzO40GwfUn1J8bVKfiKyHXpfVmfjvoUUvpUJP10Qhs2xAva/Xyqy4j5uQUi5WG/A586l7t4I/tI9n96zTDiz0qKdKobMEoaNdMV2IYwHezZ69mSK5BlLl1lYUEt2nSxhf+oN94=
Received: from BN0PR04CA0177.namprd04.prod.outlook.com (2603:10b6:408:eb::32)
 by MW9PR12MB999210.namprd12.prod.outlook.com (2603:10b6:303:301::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 03:03:10 +0000
Received: from BL2PEPF000352CF.namprd02.prod.outlook.com
 (2603:10b6:408:eb:cafe::af) by BN0PR04CA0177.outlook.office365.com
 (2603:10b6:408:eb::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 03:03:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BL2PEPF000352CF.mail.protection.outlook.com (10.167.249.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 03:03:09 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 21:03:09 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 19:03:09 -0800
Received: from [10.85.37.185] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 21:03:05 -0600
Message-ID: <30e4e3e4-802f-4f26-ad11-ed3eb544e012@amd.com>
Date: Wed, 23 Dec 2026 08:32:59 +0530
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
Subject: Re: [PATCH] sched/fair: Cap per-CPU group shares at tg->shares in
 calc_concur_shares()
To: Taehyun Kim <taehyunkim.mail@gmail.com>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
CC: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman
	<mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>
References: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261222163945.101132-1-taehyunkim.mail@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352CF:EE_|MW9PR12MB999210:EE_
X-MS-Office365-Filtering-Correlation-Id: e16ec985-df06-4627-a313-08df60a14657
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|7416014|22082099003|18002099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261021135927099003|261102123227099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	6WpPpF2s2mmLQdEboH4yf6Gbi0Aznn3GEY8KghPfTmqr7ZjLvQuBqZotU/Fag6HNHD39df272QQURDEiRlfSqWjwBCjy+yoX13F4j/GTu61axBsB/oxD/mrVpN1cI+TT59Cys9lrxBe3ROEaThoAnmoytUI+e/GeV6bUhSVdwt/RrCPBHVsECS+CHTNxcN0YPzKnQgE+WNZCL8kfEvFyRUEiUpUOfE5MAFJqCiaM1oOnDBbLJmy3KMvLkn8sMgyggyP2PmAFYBdioPvVGvopSLWa8cPH2vr0WbkJE3gRMv2uEaSLFzrMNauRPR+TTtlPpRWqXLAlyTIE4kDLoS5ndr39YihdsiX0OnNAMSKtESF0NhbGc4ZUEsxJNRqNuZOcx5Qn7iyCdvRYa88hJTqX4YRRCRwXdX6xjIYVbA8IcRiERnDaMYQlJ3AU+I8+qGId89tf9DDca+axY3h2EHop1cWiWxDel/giFpDHZhapkilu6L53p0gwG75wImC0Y0lbBeD8QlqSe3/8HkOgP/dk2AE2CuJegeMrFnvxZXo12b5uX57ItJEDsUVWAQN7zqpjZhSfUSZSfmqNK4mWcgtr3saodpCYwRbIBptHcdBizDMxJHRfthyrs1E0oyWkHUcmn4yYikyCiCcmLwz5JsynjW19uhVwHe9o667PPJVdaJSpu0Ah3Sc3P6n9rgnZtVrXPwab5CvDcrwL2UQ4hqd4JQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(7416014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021135927099003)(261102123227099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	XmePAbg/jo+qdDToQvGB5LwsirFyx1XXXkbQa+YPySWohVqJgQwjMSEE2XAKkxvUwjQlharrrtVBS5DGj3nZ+EGIpI4IMg5XvjMz3wUQ4Vg3rh622zgG9NMkG5YJx6rkqyN7TNPWB4uDUJb/MWvnRRTn9GpC7nxdAmAHoB6SrQ3DcjIQ0FNQ4R7fbocgtp1/saJGLHufnyj+oGDEP8xrxvyakGLgf+Cet4MlbklMhGDmu3MUZG6plNlod21Fr/tU5pb707bpdtaLaUW8T3/Uu6h1bVcAb8Mrc8PhLlk0wrEzCChVlQI/nNeRgIPuT74WyEjcBOj1GMYDWsTHynkhYD8C76b5ex9+lGtAwRnet/6AYTxLLqtVxQalwb+bcp1ShzxjfLBnJveDRMl6dbGh85HMQng8vewtwY7fFQse4VjVKZhwOhLPpQ168yxYppa+
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:03:09.5668
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e16ec985-df06-4627-a313-08df60a14657
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL2PEPF000352CF.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW9PR12MB999210

Hello Taehyun,

On 12/22/2026 10:09 PM, Taehyun Kim wrote:
> calc_concur_shares() scales tg->shares by nr = min(tg_tasks(tg),
> tg_cpus(tg)) and passes nr * tg_shares as both the total group shares
> and shares_max to __calc_smp_shares(), assuming nr scaling avoids
> unnatural per-CPU weight inflation without clipping.
> 
> However, tg_tasks() derives from tg->runnable_avg, which still scales
> up to tg_cpus(tg) even when load concentrates on a single CPU:
>   - Pinning N threads to one CPU via sched_setaffinity() raises
>     tg_tasks() to N while keeping all load on that single CPU.
>   - Running one nice-0 thread on a target CPU and N-1 nice-+19 threads
>     on the remaining CPUs via setpriority() keeps tg_tasks() at N
>     (runnable_avg is weight-agnostic) while skewing load/tg_weight
>     toward the nice-0 CPU.
> 
> In both cases, an unprivileged user in a sibling cgroup (with read-only
> cgroup access) can inflate its per-CPU entity weight up to
> nr * tg->shares, breaking cpu.weight proportional isolation.
> 
> Cap shares_max at tg_shares in calc_concur_shares() and update the
> comment accordingly.

calc_max_shares() uses a nice -20 equivalent load cap to prevent this
exact problem. I suppose calc_concur_shares() can use the same scheme to
be consistent. Thoughts?

Also, this same problem exists for calc_tasks_shares() too. Could you
please update that as well while you at it.

-- 
Thanks and Regards,
Prateek

