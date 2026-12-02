Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188014;
	b=DvSEorvwDltbMY4XRsu8o0POFjKX3IKPYo/r9iMGbFitV6sgiT/jtreMCVcWM12y9hOh
	 nF2BwYv5xHXAv7siKNDaSjiKLEQaZDrgXTrhGXty1ChMj4841RZI2gFVZeX/5wRksPdGb
	 lBpDsWOQzAQoD2F/Er0i6u5lEpMCQGy1CUyDIuIeGvMX+JXBS/9cP3T2JUV70Tt0nn5we
	 Pj5S+3OKRjbrW84SZ/Ev6O0ofLE70cSKIYJ+qMwcxgrFs9zQihZfK4tau+hDuxmKGEEil
	 qPKvCiNIKFA67iTGAg+pKYie6l0AaLpTP61WOPcezB64C9eMiu2i4C+ObXW2zi7uU0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188014;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:CC:
	 References:Content-Language:In-Reply-To:Content-Type:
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
	bh=iQz9FtLyEZvv2Du9RR4dSe9kWh6snluylGPBaqlgPEw=;
	b=xuyDIbhEQvquklHfrb42SYs+DeRzmwmdW43SG23QPOltqIBWDKqbU02pfATeeo1O/V81
	 PiWj3Mx33zO/6YYt8bI99ad+L8LlXg7YBAmI2xkzgJe0K8qx0wYPq4tYgtz2b1cluDvSy
	 ElDQ1B4j3rEuP2eCRXIvUIko2cKvvqW8oSrGFVM0fxAJiBA+Eok7kDEBSvRtwm4sWBJkU
	 GSmUHfgfUteemfTRMA3PD7JljDwMbaJyW5hkmx69XtDj3OxBexm4o2i8e1gTpCoa7DOQG
	 fjtWyReY1EO/eCjcXKmHS0c2PSwgz2T7kvM0p+f4naUf9iMdSDAxptpem9qDQszUdDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JqEgp5Ge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.64
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013064.outbound.protection.outlook.com [40.93.201.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBBD606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JqEgp5Ge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y5kcQk8hYTC6+21TVQKhWc8bEmDOXFfPgXQawanvsg/SynbtdL10BeSBwke0Y/7awFkkxLgCtEHDfg0sd4dCb+2F3h6DwG7msgMcl8GtHbXhDQvsnDR40e7lCQO9GC11Ovgm9olTcZYmGMnOTX37iRU5VNXafAjDbKlWkqZh0Hqmm2qLed4Z7ZIWWLZsGoxXb7370ewKS2GFv+xD8yw1B/d4TwIdexD4Atrb/t4130cRbZTYCI2SKCFEgEn+yI8cBsG9t03rINzDqNlVfDiLkIx/6yTt7Er8uqo2BeaKZq7nl/P78pzeSSPRzot0esX/WuYSfgJrUlXNSV11qIZyig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iQz9FtLyEZvv2Du9RR4dSe9kWh6snluylGPBaqlgPEw=;
 b=LAGEVY8HcWdbQ5WxoxjeJCZd0JmS3HlS5y5bqUiaq+EHSecYoQTKkE8OIdfYU1Ael6iaB1VslcEUpVYP8Y1nWSvPuOFOZ3AxjYlxYU6OW7M3B/bZT2XdtVMQaW9K+yJQNkK6ydr51YmskIGCaTF0qrHBbGkxeFqhXAUZrzYcEL+fwq+Zn0SU+LC/iLOkJ4IN15X5nosen6IiZ/ZshLMhqnR+AJW03rH/3g6eL0IbwUCj1HEqz2wDOS6N3vul+nU1nvwLG0xJ4G02ngnduGaLq5dphnBM7FOlN3Nq8rv9tZ1BcaCoFozS5NhLagBHEy1oBRxSHE/lAyJUr3EehjsLWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=google.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iQz9FtLyEZvv2Du9RR4dSe9kWh6snluylGPBaqlgPEw=;
 b=JqEgp5GeVrUUYOXX3cxOVgvloTibfnPPzAfCaKat9n84JoAD394+IQsTnawy6P19WT8w4hEl507+fhyPDQ4A3cHyhHFUYHvDCUAQh802+QcdHKB1QNYCAdRhLibiFVNSvB/My4ty+WtWHd2aY54kQ7C+1JUZJa3CZvPvzKhsdqo=
Received: from CYZPR19CA0003.namprd19.prod.outlook.com (2603:10b6:930:8e::27)
 by DM6PR12MB4419.namprd12.prod.outlook.com (2603:10b6:5:2aa::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:06:49 +0000
Received: from CY7PEPF000000E9.namprd04.prod.outlook.com
 (2603:10b6:930:8e:cafe::e) by CYZPR19CA0003.outlook.office365.com
 (2603:10b6:930:8e::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 05:06:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CY7PEPF000000E9.mail.protection.outlook.com (10.167.247.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 05:06:49 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 23:06:47 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 23:06:37 -0600
Message-ID: <a97433d3-3c8f-467b-b5c4-c67580f8e005@amd.com>
Date: Wed, 2 Dec 2026 10:36:36 +0530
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
Subject: Re: [PATCH v34 03/14] sched/proxy: Reschedule when a blocked task is
 woken under a proxy
From: K Prateek Nayak <kprateek.nayak@amd.com>
To: John Stultz <jstultz@google.com>, LKML <linux-kernel@vger.kernel.org>
CC: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Thomas Gleixner
	<tglx@linutronix.de>, Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>, Andrea Righi <arighi@nvidia.com>,
	Johannes Weiner <hannes@cmpxchg.org>, Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt
	<rostedt@goodmis.org>, Zimuzo Ezeozue <zezeozue@google.com>, Waiman Long
	<longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>, "Paul E. McKenney"
	<paulmck@kernel.org>, Joel Fernandes <joelagnelf@nvidia.com>, Qais Yousef
	<qyousef@layalina.io>, Xuewen Yan <xuewen.yan94@gmail.com>, kuyo chang
	<kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>, Zhan Xusheng
	<zhanxusheng@xiaomi.com>, "zhidao su (Xiaomi)" <soolaugust@gmail.com>, Hui Su
	<sh_def@163.com>, "Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	<kernel-team@android.com>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-4-jstultz@google.com>
 <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com>
Content-Language: en-US
In-Reply-To: <03af50f0-fa65-4abb-8053-79b65318ebd8@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY7PEPF000000E9:EE_|DM6PR12MB4419:EE_
X-MS-Office365-Filtering-Correlation-Id: 767acb4b-a985-4220-1502-08df50321267
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|261026121527099003|261022075727099003|4143699003|11063799006|56012099006|10067099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	ugXdpWON2H8TU002BZWh7UPhVJwo5Mgn3A7sZY2LI7L1bpAjATGgYLDxaFp+fIIwHnF2mf9iGOINQhnHjWwD7lz17gmWdR3Ymv9KbMSkwiZ4nznBrGcA5DsHtnZcOPrkWsMaZy3JGM0nlGpUOrGMHapo+hPkg6ROCL3jnQa2WIRDR46zXVtUGXvKsQ4xTiVSwxNUs5j5gpKAwZ5qGnxoXVWAkwTryRCSkJOIWlZoefPYOfGiQFh0bX83Qz0ms2BfTBRWb1DUUOqGlO4Rfoal6G+aag07Xfwg5L5iF68t/h8cz3NUtcNHh7o8G0xCEWxIdKpz/Ntn5WusHpIlgNQRYma1el0D85lOZYdRN/31rMX6FhEHaMgpdDBYMPOhV+FFGz7p2ycVCqFRJiqFgisyn9JEWisT1pQ25rd9Tjuy0G8cDMw70SuJg/OjLscGBnc5doHEic6v6TO4/Oy+W+8aIcKmX/QjVEWDgecmr0qU6ANAdONyViJwdHVWtFmGkCKFM8dhPMpLcwvipWzAybDs5rIAx9FmLdEieOJ9PPapy/oi1rFIiUVZpLKdL03uIYfqxEWfQo6aJjftG7ui/snG/7FnNhvDKczxful9IICVrjMSKMXcuW1Md69XrZX8z4XBGQFzoQEoBPt3S370xBkSVaUMXYmnS3Tky1Za5HcXHL1GEce8qH/NmXjnjxm9VerD
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(261026121527099003)(261022075727099003)(4143699003)(11063799006)(56012099006)(10067099003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7KQogrdvKUwt5Ng4nb2FN2k7tBllXGqHRfhvil0Q/IhhgR/GyMiYZVM2Z71naf0LEqn5i6mslS8XJ5FlqvI/jV2g4Xs0hNTzVics25T+HGFgHh2Qtb40yZtJGK0SoEPDR3QYO5q+cium/Ne+l8yQ0hj7Kk9e6xG+l3ViZN3a5Rrlx3DvYWYU/eLcex/W2yVbw6evm4a45ZE7gkKIerv3BbdNjprB87121hEp3GaUWTqLFAXIXrqBKAbZwyeQ0E68AIPZFvSiNLbXBizGX8AxY14zPUAv7tKFQEfDDZyk5fx7Q2p6NgE7GNcgmE+usZPfeqJnSzwZ7gEaN08b8ahjNLVh9+5yT7ToiPp4AKmbWBAuc8O1gqBsbDYCj8OtjKm6o/LsmLLaYdV52s6fLdSLzhdKDsVYpJgSm3+bzMZnclfN7TK3zVviW9Ae1Y/ANSW6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:06:49.6357
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 767acb4b-a985-4220-1502-08df50321267
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CY7PEPF000000E9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4419

On 12/2/2026 10:30 AM, K Prateek Nayak wrote:
> We can perhaps re-arrange the checks in proxy_needs_return() as:
> 
>   if (task_current(rq, p)) /* implies p->on_cpu && task_cpu(p) == p->wake_cpu */
>       return false;
> 
>   if (task_current_donor(rq, p)
>       proxy_reset_donor(rq)
> 
>   if (task_cpu(p) == p->wake_cpu && !rt_dl_task(p))
>       return false;
> 
>   /* Do the dequeue; Don't touch p->blocked_on. */

So the enqueue_task_rt() and enqueue_task_dl() do actually look
at p->blocked_on to queue that balance callback so I guess that
clearing is needed after all.

But the re-ordering should be still fine - if task_current() is
true we still haven't lost to schedule and the task is still
queued on the original rq.

-- 
Thanks and Regards,
Prateek

