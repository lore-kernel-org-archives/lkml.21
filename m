Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796010869;
	b=f0ra0gQuyDbZ1+Hhn17G63mYpiD4HCFx+jScnJabED7AMpx8HPufWFQQn1UwirC9dh0r
	 T5voCKg06GtLZP1xSFcnyVOn4+JPPxCHlvb5dC4L2nRR8E3ybgjVHr+nu/s4ie9ZEBhPK
	 3vQGi3j1607KxY18sAsUWzxuNu0lO1rtvrcK/MTPWqy12vhn3ClKGzqMxluHtnrIpGBLZ
	 4JlhRWta4S6IRGpUUK/vqyex4gkVoK2qYt07jyUscKhTFgL5ZIFSXwkGofPug0K50MEhC
	 Bv7WDb527bpuxnZyFEu463ecnlyB5TQX+8F1v0IEDMw5sLZUBl+x1Ocj9Jz392jqe2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010869;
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
	bh=kDMOa0sxw+5UTjeN5P6IPlp547dLhunAiKCcSGYA42A=;
	b=jnmHSZL4CUmSFxHjPhAZglam1wNvtF60TjbkjFsxt4hmuu0vqJWwIc2buzIHdoBhyp//
	 hoWet7MqeWlqiPFrGZDSwfO/DWj/N8va4046Vqecq4vJbktOKrTlFxtfSibDQAWpj3GdS
	 EblZyrjSMZ/JCXJ0Et+v4YG8ad8JhqQecrGCnWRR3GTUbRqL0LWu/g78agYn071YLJJq2
	 otX+vTXAwjVWOg9TedPgI4I/hJtauLD2LcLiu3WDrD+q5zkiMgo4dj/tIHXaDJIXlv8WM
	 jNoJ2kJeg1zxcksYpT1YFk3tZMOUBPt6uYOBwJMW6FWCxtWCx+HI7yWD23D76MxByRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="mO6p/iE0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.63
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011063.outbound.protection.outlook.com [40.93.194.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73AC9606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73AC9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mO6p/iE0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cIUi0OsZMdy9W6PbMviYBs5kHmrRqnjEg/WHorgQhkInSzms2kfIUnsfJMk1yG4qdnl2TyoNg8pByTRgRupVOz6UuwObsjuUfolNwg2WUk85W5IDt8khxYP1WFppA/J1BD/nymWiRdtgUh7/JXp6J8gEARXPUTByYv54AXGjNX+NjUfz0D70cwQvjTWdfrLbtpBgvDvxxNu1bQ46d1NuOJCd2ljGmPlxpS/TyjXcX8Z4Mwzq1D4lsHqTa9xCYyanm84+aKunzkzfwEsQwxGBC75uMtbhmUDI2EAxOS4EUk8MscLeoldH0Up33rr4eF7CtJD5dV1zH9AToVbaqWZU4A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kDMOa0sxw+5UTjeN5P6IPlp547dLhunAiKCcSGYA42A=;
 b=Lco5Seutuk+Daz5UKCrepR0dXgNeILToJwDfj05ZMWTaVKRnGqqr32e7+c+0202rmb4gGrSF0yy99w+gIXhiHjCNQNsDbk7N2e1D55w8XKib5O3p4qljeDUWBX00Naq8c4wX0K+VlY4E3H2IoxTGORmH+lJFgK2qvK5atSqjuYgDIk2hCXK1fGNfhnkuV6rOvxiBFHTNGWl522vVP63qmFagpj/7fGhi6wDI3AxxTKfLpXhdEpgLhO54wVGcxTGlZ0q6WblpTTMlvgsro28u5maqz8pxyj0I48il5sv4PYWvUS2swfupA2jTlo07/IkDgRuTb0hrUQpdHNavCksUvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=arm.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kDMOa0sxw+5UTjeN5P6IPlp547dLhunAiKCcSGYA42A=;
 b=mO6p/iE0hHLttLMZL5Mhf6gXS0ma1M2GXyB3zvKkI70smSfPDfobud9pczCIy79KRzTVMdlrLffh+Gdghawc3FUoTlyQcbn6t2DvehjNq+1GJi4Cd0PcXUZ5Wcwu4dF/pdxR7i2oVFyEmmkxFQ9RzlIyAjOcnQJ1oyMOPQx09wE=
Received: from SJ0PR03CA0276.namprd03.prod.outlook.com (2603:10b6:a03:39e::11)
 by SA3PR12MB7830.namprd12.prod.outlook.com (2603:10b6:806:315::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 03:54:24 +0000
Received: from SJ1PEPF00002326.namprd03.prod.outlook.com
 (2603:10b6:a03:39e:cafe::3b) by SJ0PR03CA0276.outlook.office365.com
 (2603:10b6:a03:39e::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 03:54:24 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 SJ1PEPF00002326.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 03:54:24 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 21:54:23 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Sun, 29 Nov
 2026 21:54:23 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Sun, 29 Nov 2026 21:54:19 -0600
Message-ID: <4c3bf78f-55e3-411c-92fe-4eabaff6a23c@amd.com>
Date: Mon, 30 Nov 2026 09:24:18 +0530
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
Subject: Re: [RFC PATCH] sched/fair: Skip PELT on !CONFIG_SMP
To: Christian Loehle <christian.loehle@arm.com>, Mehmet Fide
	<mehmet.fide@gmail.com>
CC: Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot
	<vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, "Mel
 Gorman" <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
	<linux-kernel@vger.kernel.org>
References: <f5f09e6d-a69e-497f-a740-a24849b75b6c@arm.com>
 <20261129193248.858301-1-mehmet.fide@gmail.com>
 <cbddd151-dd01-4884-a485-8cda8cac789d@arm.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <cbddd151-dd01-4884-a485-8cda8cac789d@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002326:EE_|SA3PR12MB7830:EE_
X-MS-Office365-Filtering-Correlation-Id: a209ffe6-9684-4f1a-0300-08df4e959f9a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|7416014|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	TRRza75q6l7/yKBGVgxHWShsqOrMP8KKcqQG/pO+n0iqZ6lLjl4ce5d1ehFC7+tMwRcGrhU3YM584ZkD+yh4EWSx2AVP8rxOGeWgy5ycxY2Cw0GR8KDYlyzQ42aLmeFZWbUpIkNp7y8nMPzazF1+JP5EdtxygA58vq0RgeUcgOdzRwEx+Yyj2lki7lEtKKtaP88gTPkfAZN0ViXSn47zwK8tPSmsCgnO6YFIHS41jyic812gQyhPxlGmJ4Kk7cNGay6Dpyp9LAvjZ0bHx3Bgj1Uyp6fXBUCYtJjSgUHYT/N60mVdemLglPZ9Tm6CBSF4Yw4tFH621tV9+v26dhO8cB+PB6JsMbYsC8d9POoaDMsHES8pyL14sWiKT58iIN5PQTMCZ0GLDBm+OQkJvAIGYN4E7TwQ3u13v5bPaCThS7lkwhcBsaMJ8hV7sewahEpb6GWD67MTxk/6QftGEYc8TUDmuHkrd7ZRIJXHNQxKw86l7Qhro23b2FsTi0f8NqzNDrfP5g20iVot8DdvWA0ywRnq6orYh6QQW+w1ps9aM49rKpHCV6IuHpF5og9Y7aW5zWC6nCkPQYsF1Qy/gciixIyUE0XzfJSl1vwsYcxvAFFZEdLpeCObwPFT6hEwAneLJswTAISfjIOGIenHKyUYGeywlVegOGHSX0VdTAboXKbwKJZj8K4MZ6IeyuVk+UISoIQD3kojkbPK7/U+491W4w==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	NOHrWOGJBzN2v5qwJuuP6dDwT1mq/M1KZvBEsUSAypp5v2DET0tHJw3koO4CcUyOXlZ8O5q62/pn8TLIEtX2RMeaj51wx9ZzU9A+151OIxSOmxX45XhW20JkmYLr1kT/skqDQprl44iPTfSOIB6AjXFAP1y+0ZOXJ4mcJ9Cr6sK0V0326RmzwsQllqZsU0je3WjOilmXd+B6LKhyzRs6LGtlECdC1ExwFY4Fx8fDGPV7r+cWkYKkhmQTuSWEvxk0kZp5HScitCuMSrZEGYCwSNiasknwHvwNkUHxi/NJ8yRl+iqzeCvM12NAlGE3eC0sY4QREau82R9ztvBGwkSxDmaoN0eI2BZLr07pz4q7G/EM4Yc2aJBAdgSNXL4lUKoXhJ8dtZxuMye8aVLJGKmLC98E8n/RB1h7XdpoSXZ6Ybc12CshCEa1EKvVbtJ+9Y7e
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 03:54:24.3998
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a209ffe6-9684-4f1a-0300-08df4e959f9a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF00002326.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7830

Hello Chris, Mehmet,

On 11/30/2026 1:23 AM, Christian Loehle wrote:
>> I went by the cover letter of the series, which asked for UP
>> improvements through "well-placed IS_ENABLED(CONFIG_SMP) kind of
>> toggles". If seven of them in fair.c are too many for 7-22 % on the
>> round trips of a UP board, is there a form you would accept?
>>
> 
> You'll be glad to hear that I don't call the shots here ;)
> The feeling I get is that scheduler folks dream of dropping support
> for CONFIG_SMP=n altogether if there was a way that they could...

Peter and Ingo did drop a bunch of CONFIG_SMP specific build handling
since UP builds were failing frequently from not testing those
configs enough but I agree that even "well-placed" sprinkling of
!IS_ENABLED(CONFIG_SMP) is pretty ugly in scheduler path.

Enabling building with schedutil for UP is the right thing to do IMO
too so ack on that direction.

-- 
Thanks and Regards,
Prateek

