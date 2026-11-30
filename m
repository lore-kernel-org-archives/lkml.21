Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034505;
	b=ZsDAIGVfT43QSUC6SXMJMq+irN7k6xDF05Z44XcyE7Yx3dWs1v5RHOdb/Kulig8fMRQ7
	 wKwwZV2ks6zIHdxkiSKYi8g3gTEDGkQb5sI3b98vGllx4MD6S3VshHlHewzs2yYPDUQQm
	 J1avIoT557uYWhnc2LFbe8+X2eoqLQUvUgsLHqUTzvAvPhFXO8mdffoGsYgzuNB0SlZ69
	 ZG4KcKrjt9VJX0a76AB+v/VwPVYWitjLlObYDA1jdH4V75lsJiqJg/derV+vdWo5Y25pD
	 UBpY3lMhwsJbO3OXfbz0cPNNrrROL9EPr1dDUvWc4jLGMlqHs6HR92q3PC5SLBzqlIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034505;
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
	bh=SGyD7I4hj/iivhiR1Wc+ApELg9/ry2c2Zv4P8+dyZV8=;
	b=OWAkq4qcKiwfKKMGvZRUybvfOUy2h/1T/z47yExq/JZ/L7Jak63Di6OGoUhIRDmKHICQ
	 FEI+IF6x1cBspw6RvfmhEz2wTDrviTOmX2qJCi30p3erHxnQNIZpykZ2jgIvdlqQDjb/T
	 +s3HOEBeXMdosA5/SJgJ4ZJrOupXHdSn57uzfz3PFRocK7a4CTAjik6SlL8ayjLuG1jal
	 la3hzMWqhua4r5bII70V3vwGgR8cf4APCqOLdqXqPrVVagFbmxeJCqcLvV7MnugZLnqRR
	 2mIustFoLtUKI3hPfGfBN5ilvv6+kr7mKnAz8Uu5QQHmJPI8YXuXp+MtHVwHBnd3ZDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hN4pRbHm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.12
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011012.outbound.protection.outlook.com [40.93.194.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26DC8606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26DC8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hN4pRbHm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SKL758aFImkkhQj5CqjB0hcg98Lr487j6rPr6RlzAq8tOrVHKYmKjXT7NlkqJAUcxYyiz0SDlE/r5/5h4+3NBkhtgNeZ3jfYIfhDblpM00v521rTh/o+FYw/Jh4V3pFYW4gMd7X0UygXgm4Z49Ci42Vnrq+BQAOzlbU9HC2duNzxWv6H7JqPoYIwYIEL9hFdwLroajgF7dhqmtbFlEyGH0xRxmOXp/cacoo2BnmLl0TLX77bfUKp1sZvpvJbIm/EldcTZvQisCUXFMn9LD0H8yIT9nrCGObNVbWNS/xPyL6bmVwtdV5u/sWomiee0GTrXcDNgntGwuEMgv2fmRCa8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SGyD7I4hj/iivhiR1Wc+ApELg9/ry2c2Zv4P8+dyZV8=;
 b=R8WsAVBgRXHYZzP4lNPn/SuMNJ8yx2lxi9SGP3uCuEuvy5uKrc+3r//8GdDjjGP5Ye2cvSNOiHcpJzPKTcRZNwtqxZvZMkCsXOEr292EagJS+hUEXSc/Gc3HZ+WeqU2oHTn0aujrnYqzc1dCP/AmRXzZDaLZAz74hFFgSuvaxeBz+uNs6WSLnH5laxrl7RyAUABE6y1Gdrhns4YunHgyX/SFJV1v+Q6UtporkDSB5alRgqrWIvCTRrqU4/qgDhCO8fzLfidGc/Ar7WWEWDrKXSNpUcpzfChsrao9uKtygcGhGwJKYbKT9jHT6nS6hsh0r323eNZSL2HrlVfRJjz++g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=intel.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SGyD7I4hj/iivhiR1Wc+ApELg9/ry2c2Zv4P8+dyZV8=;
 b=hN4pRbHmzjfoTBfQ0JF8C2BAOLh9O/of0QYrqwk3m6BVuHj0K87kWuT48Ou0JitSUmLz5Mv0sj9yYHjSjsOXc7jGxsG6XUZaUwrIHc32KMyu7UJxgD5V4pvaJi1UDNWcxtdvjT/fsuy9oYMZNJtGm/Qy8OXFfGleYVJV3Vmn0t8=
Received: from CH2PR14CA0001.namprd14.prod.outlook.com (2603:10b6:610:60::11)
 by SA0PR12MB4461.namprd12.prod.outlook.com (2603:10b6:806:9c::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 10:28:19 +0000
Received: from CH3PEPF0002457E.namprd04.prod.outlook.com
 (2603:10b6:610:60:cafe::89) by CH2PR14CA0001.outlook.office365.com
 (2603:10b6:610:60::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 10:28:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 CH3PEPF0002457E.mail.protection.outlook.com (10.167.252.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 10:28:18 +0000
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 04:28:18 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 04:28:15 -0600
Message-ID: <411e9712-b75d-48aa-8018-516760ed8204@amd.com>
Date: Mon, 30 Nov 2026 15:58:09 +0530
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
Subject: Re: [PATCH] sched/fair: Expand SIS_UTIL scan depth for small LLC
 system
To: Chen Yu <yu.c.chen@intel.com>, Peter Zijlstra <peterz@infradead.org>, Ingo
 Molnar <mingo@redhat.com>
CC: Vincent Guittot <vincent.guittot@linaro.org>, Andrea Righi
	<arighi@nvidia.com>, Christian Loehle <christian.loehle@arm.com>, James Buck
	<jbuck2005.linux@outlook.com>, Usama Arif <usama.arif@linux.dev>, Tim Chen
	<tim.c.chen@intel.com>, <linux-kernel@vger.kernel.org>
References: <20261130081607.3814336-1-yu.c.chen@intel.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <20261130081607.3814336-1-yu.c.chen@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PEPF0002457E:EE_|SA0PR12MB4461:EE_
X-MS-Office365-Filtering-Correlation-Id: fccc4038-dd10-455d-aaf9-08df4ecca69e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|32650700020|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	mE0E0oSRYVO7hBlS9Rr62ge2ahds7G32/iuUE1kBoh/EIy9l/iqb7DEypYDerCsARDqYNs+VPZ7BrZbMIGReLcn1JQlnPgP51K9BUKk+MBWnJVFCfjI4vCjVdoqFM/9536VlUK5Jz9SK7ewSHQzq+stnjVZZPzvRMM8zDsrImmg4G0YBjo2slS7yd73feXHSSuOb1RNVBZQQV1WZMa/ekDVhJucS71xBVU4DdtnCQNkyzzAoZQwJxYDS66XdVDURR3X/PgBKTc2mYqDMjjp7JLrkhFFvncxfn2yvKGj/9IjLaIFE3mlHmxK4Bzn2HaJ6d9FWu0RcpxucgH0FfuEh1smW5/n/QYIITA44B8UYL6fNpVw67AE9gzfzC1h1kPL+7mhDZMaoiyFb+4mxPvpOdOu2CgEio7ShKHxYbDAuxTPHcrr8aojkjHnWfpPaNsdRpZJX6CERHmx+DIAZTpBzcweFrCZlAauIHRRvxkqdtmK3m1QT2EimZa95v3nlwU2O+EkX6+ySF79oy0m3rYpXWAISgcpthbKgi6+eWQ7976H1Ik44epdr7sZeyne+2OWDNZTJdOBJSZ8SqP87o6JDXArHNXr3/PaFmKTFhwEtzSRPt7pX0TJuAyXBQOVFR1CQTFbail5Sv59a8VQdFG9blD/7ehmRphaRXVrfiBuU8b3x+EKJFhvyG8CyOLNVsI1xoOaZJIGl7aHd3Hfi2ckCeA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(32650700020)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	wV3oA+04WnqjS/1VoIRkVFDrpJ+UJ4reutmZA+krjHDwUFucddTtXVgyuxrhwNfTuMYSvrrzk8U5PeAp0jM1F3c0z4wWk2ffgsjznONsEEps2p2Qf9dFOrCKuGFlAQnQXxeSLRqg23FaUltOF7Mb1jGXMbdfkMzN5Xt9WUW8Jqk6CLWTGGHsdZR8OAVtcLuueoGaQe+4u9x9+Rltsio+04g481jDz2GKzD98a/djCD2QlUPKn9Gw66nfoFtNDu3XxKsyZUYVl7hq9vYQ6bbLbm5z8DunmiDaIeuL445vFvG0idWQs+tuc5eKANOMSpn3UAWCBqqWkES97aqv9nvybyLAcFahGlAC4ZXA/d84QHfkd9TA5hD9DybUkhdWmWNiEmeIi39ZLdXbHhbEdJ7VZxg6zpEEg4q4WmkkwHjFcC4Bs7Owpa3icAfyPIabNQJ6
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 10:28:18.5040
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fccc4038-dd10-455d-aaf9-08df4ecca69e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH3PEPF0002457E.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR12MB4461

Hello Chenyu,

On 11/30/2026 1:46 PM, Chen Yu wrote:
> It was reported that scanning more CPUs on a system with a small LLC
> benefits the workload more than limiting the scan depth, because
> scanning more CPUs does not cost much and work conservation is
> preferred. After commit 61ea17a63719 ("sched/fair: Add SIS_UTIL support
> to select_idle_capacity()"), James reported that one CPU-bound
> multi-threaded work on his big.LITTLE arm64 board Orange Pi 6 was
> impacted a little bit.
> 
> Expand the scan depth so that systems with fewer than 32 CPUs per LLC
> behave like a 32-CPU system. This way, the scan number can be scaled up
> for such small systems.

Following are results from my 2x128C/256T Zen4c server.

tl;dr there are no surprises and a few winners. All data points that go
negative have run to run variation and the stable ones are neutral or
better. Feel free to include:

Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>

Full results:

  ==================================================================
  Test          : hackbench
  Units         : Normalized time in seconds
  Interpretation: Lower is better
  Statistic     : AMean
  ==================================================================
  Case:           tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
   1-groups     1.00 [ -0.00](11.96)     1.01 [ -0.53](10.38)
   2-groups     1.00 [ -0.00]( 9.23)     1.05 [ -5.11]( 3.15)
   4-groups     1.00 [ -0.00]( 2.59)     1.01 [ -1.28]( 2.08)
   8-groups     1.00 [ -0.00]( 2.72)     0.98 [  2.15]( 1.98)
  16-groups     1.00 [ -0.00]( 1.66)     0.98 [  1.91]( 1.18)


  ==================================================================
  Test          : tbench
  Units         : Normalized throughput
  Interpretation: Higher is better
  Statistic     : AMean
  ==================================================================
  Clients:    tip[pct imp](CV)       SIS_UTIL[pct imp](CV)
      1     1.00 [  0.00]( 0.60)     0.99 [ -1.21]( 0.11)
      2     1.00 [  0.00]( 1.34)     0.99 [ -0.52]( 0.11)
      4     1.00 [  0.00]( 0.25)     0.99 [ -0.75]( 0.10)
      8     1.00 [  0.00]( 0.05)     0.99 [ -1.24]( 0.47)
     16     1.00 [  0.00]( 0.17)     0.99 [ -1.12]( 0.28)
     32     1.00 [  0.00]( 0.09)     0.99 [ -0.77]( 0.03)
     64     1.00 [  0.00]( 0.23)     0.99 [ -1.11]( 0.18)
    128     1.00 [  0.00]( 0.39)     0.99 [ -1.26]( 0.09)
    256     1.00 [  0.00]( 0.16)     0.99 [ -0.90]( 0.33)
    512     1.00 [  0.00]( 0.91)     1.00 [ -0.17]( 1.00)
   1024     1.00 [  0.00]( 0.07)     0.99 [ -1.33]( 0.30)
   2048     1.00 [  0.00]( 0.11)     1.00 [  0.09]( 0.44)


  ==================================================================
  Test          : stream-10
  Units         : Normalized Bandwidth, MB/s
  Interpretation: Higher is better
  Statistic     : HMean
  ==================================================================
  Test:       tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
   Copy     1.00 [  0.00]( 0.56)     0.98 [ -1.55]( 5.30)
  Scale     1.00 [  0.00]( 0.61)     0.97 [ -2.73]( 8.24)
    Add     1.00 [  0.00]( 0.45)     0.96 [ -3.62]( 9.34)
  Triad     1.00 [  0.00]( 0.44)     0.96 [ -3.73]( 9.41)


  ==================================================================
  Test          : stream-100
  Units         : Normalized Bandwidth, MB/s
  Interpretation: Higher is better
  Statistic     : HMean
  ==================================================================
  Test:       tip[pct imp](CV)       SIS_UTIL[pct imp](CV)
   Copy     1.00 [  0.00]( 0.30)     1.00 [  0.46]( 0.26)
  Scale     1.00 [  0.00]( 0.70)     1.01 [  1.33]( 0.25)
    Add     1.00 [  0.00]( 0.48)     1.01 [  1.49]( 0.25)
  Triad     1.00 [  0.00]( 0.45)     1.02 [  1.60]( 0.30)


  ==================================================================
  Test          : netperf
  Units         : Normalized Througput
  Interpretation: Higher is better
  Statistic     : AMean
  ==================================================================
  Clients:           tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
     1-clients     1.00 [  0.00]( 0.10)     0.99 [ -1.40]( 0.30)
     2-clients     1.00 [  0.00]( 0.25)     0.99 [ -1.14]( 0.27)
     4-clients     1.00 [  0.00]( 0.27)     0.99 [ -1.05]( 0.23)
     8-clients     1.00 [  0.00]( 0.28)     0.99 [ -0.88]( 0.23)
    16-clients     1.00 [  0.00]( 0.20)     0.99 [ -0.99]( 0.26)
    32-clients     1.00 [  0.00]( 0.51)     0.99 [ -1.19]( 0.55)
    64-clients     1.00 [  0.00]( 0.80)     0.99 [ -0.90]( 0.69)
   128-clients     1.00 [  0.00]( 1.20)     0.99 [ -0.89]( 1.07)
   256-clients     1.00 [  0.00]( 1.08)     0.99 [ -0.69]( 1.17)
   512-clients     1.00 [  0.00]( 1.98)     1.00 [ -0.38]( 1.83)
   768-clients     1.00 [  0.00](27.74)     0.99 [ -0.61](28.47)
  1024-clients     1.00 [  0.00](17.72)     0.99 [ -0.59](17.95)


  ==================================================================
  Test          : schbench
  Units         : Normalized 99th percentile latency in us
  Interpretation: Lower is better
  Statistic     : Median
  ==================================================================
  #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
     1     1.00 [ -0.00]( 6.54)     1.00 [ -0.00]( 5.88)
     2     1.00 [ -0.00](19.21)     0.92 [  7.69](35.25)
     4     1.00 [ -0.00](18.56)     1.30 [-29.63]( 2.86)
     8     1.00 [ -0.00]( 8.25)     0.89 [ 11.36]( 3.88)
    16     1.00 [ -0.00]( 0.97)     0.98 [  1.69]( 1.97)
    32     1.00 [ -0.00]( 1.31)     0.98 [  2.25]( 0.66)
    64     1.00 [ -0.00]( 2.64)     0.94 [  5.84]( 0.69)
   128     1.00 [ -0.00]( 0.97)     0.96 [  3.66]( 1.53)
   256     1.00 [ -0.00]( 2.17)     0.95 [  5.39]( 0.22)
   512     1.00 [ -0.00]( 0.51)     0.96 [  3.98]( 5.43)
   768     1.00 [ -0.00]( 0.49)     1.01 [ -1.43]( 0.70)
  1024     1.00 [ -0.00](11.28)     0.92 [  7.57](10.34)


  ==================================================================
  Test          : new-schbench-requests-per-second
  Units         : Normalized Requests per second
  Interpretation: Higher is better
  Statistic     : Median
  ==================================================================
  #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
     1     1.00 [  0.00]( 0.15)     1.00 [  0.00]( 0.15)
     2     1.00 [  0.00]( 0.15)     1.00 [  0.29]( 0.15)
     4     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
     8     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
    16     1.00 [  0.00]( 0.00)     1.00 [  0.29]( 0.15)
    32     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
    64     1.00 [  0.00]( 0.00)     1.00 [  0.00]( 0.00)
   128     1.00 [  0.00]( 0.15)     0.72 [-27.71](18.44)
   256     1.00 [  0.00]( 0.44)     0.99 [ -0.57]( 0.44)
   512     1.00 [  0.00]( 0.18)     1.00 [  0.20]( 1.35)
   768     1.00 [  0.00]( 0.91)     0.99 [ -1.26]( 0.00)
  1024     1.00 [  0.00]( 0.60)     1.00 [  0.32]( 0.44)


  ==================================================================
  Test          : new-schbench-wakeup-latency
  Units         : Normalized 99th percentile latency in us
  Interpretation: Lower is better
  Statistic     : Median
  ==================================================================
  #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
     1     1.00 [ -0.00](30.82)     0.68 [ 32.00](27.25)
     2     1.00 [ -0.00](18.14)     0.33 [ 66.67]( 0.00)
     4     1.00 [ -0.00](16.75)     1.00 [ -0.00]( 4.84)
     8     1.00 [ -0.00]( 4.08)     0.92 [  7.69]( 0.00)
    16     1.00 [ -0.00]( 4.43)     0.92 [  8.33]( 4.56)
    32     1.00 [ -0.00]( 8.13)     0.91 [  9.09]( 5.00)
    64     1.00 [ -0.00]( 8.13)     1.00 [ -0.00]( 8.13)
   128     1.00 [ -0.00]( 0.00)     1.00 [ -0.00]( 9.01)
   256     1.00 [ -0.00]( 8.63)     0.95 [  5.45]( 2.02)
   512     1.00 [ -0.00]( 0.00)     1.00 [ -0.00](34.62)
   768     1.00 [ -0.00]( 0.15)     1.00 [ -0.00]( 0.00)
  1024     1.00 [ -0.00]( 0.56)     1.00 [  0.41]( 0.59)


  ==================================================================
  Test          : new-schbench-request-latency
  Units         : Normalized 99th percentile latency in us
  Interpretation: Lower is better
  Statistic     : Median
  ==================================================================
  #workers:  tip[pct imp](CV)      SIS_UTIL[pct imp](CV)
     1     1.00 [ -0.00]( 0.14)     1.00 [ -0.27]( 0.14)
     2     1.00 [ -0.00]( 0.27)     1.01 [ -0.53]( 0.24)
     4     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
     8     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
    16     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
    32     1.00 [ -0.00]( 0.00)     1.01 [ -0.53]( 0.00)
    64     1.00 [ -0.00]( 0.27)     1.01 [ -0.80]( 0.00)
   128     1.00 [ -0.00](24.01)     1.10 [-10.35](29.02)
   256     1.00 [ -0.00]( 0.23)     1.00 [ -0.00]( 0.26)
   512     1.00 [ -0.00]( 4.83)     1.08 [ -7.58](28.30)
   768     1.00 [ -0.00](11.38)     0.82 [ 18.47]( 0.75)
  1024     1.00 [ -0.00]( 2.33)     1.00 [ -0.34]( 1.75)

-- 
Thanks and Regards,
Prateek

