Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652506;
	b=Ril+z7HIE+AhMGg/K+oqjWJshOgyutuNzvJg6KnmSQWTX3sm+yQPYAycIMnF+0A73i1O
	 FGHqidNDcUQhcG82TVy5EY+eKgJiaSFa9VrWLauT8JPLbKZ6CZslf6uq8VfIBNT4AXvv1
	 +rh1v1nU1Jo5kGeCnCa32Zl8bmOesUMna92G5kIsLO69gzBVc+HMNcdT7kbg1DiptW1AB
	 RzE9SZp8a7VV+NS8m0ghsR7l+9zykiZAh50mUUMKVM9nC3jEWLLnVypxS/2gVsWuACF5i
	 YPsgReRaHTOWpI8L678Zh5/6T7I/Ky3vInr7UK6EvZK7h8qgO4ehRvaOWP8QfDk2N5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652506;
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
	bh=5a/r+tnbNSvJoOoDJkbKBvccNkn97iyzAxyHg5p5M2c=;
	b=5cj5tIBjF32pTdWHReOl1BoA8k3lwshQY5i2xTxV7V6+7cVlxdvR32g+dTj8j/tZ6Ta5
	 Piir/DOGHezVimJat1f2XTS6LlELfGyT+NdFfSL25ScZdb0UkKM24QnC3xMNxUNarZPC6
	 gGywG6ISLY8lUj0e8hDJjbjRI+44Byzxd1pwCVy034bJ7zmLsl6BP5Ftnw79Y4qaomeCB
	 6CuHWt2dscWAMFIpEjQ74uU8hrEXgezaAs7ilZW6HDQTOEmrn/SETBmjAHy0nhIFiuvLg
	 znh/nqvQij1EQ0TIdAUwzosV9zWGZedOF8iyrYe9khMGRXPeyC+zpJ3lSR/2N1Gf/OQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y4VUdUGE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.42
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010042.outbound.protection.outlook.com [40.93.198.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92742606A31F;
	Wed, 30 Dec 2026 17:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92742606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y4VUdUGE
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xy8/7BRnn7LFIvKtN1/HWnQ6UJG26A7vqoopD9dgEdXZD2i+Qyp1Slsgul+sVXpvlbW74T+RKNsYMemgISXnw74kPtIqm/uJeWInCxoZb+nmcHZso9cErwJ0N1tpnyIvw78MiNGJaXvNVPgEdruCecViNT2EVhRgEzZzf2WDzh6aK+17whhLMiTEv+f63z8/0pEwli5vGS0py6llFQfAy7oY1zM+wk6NxdLdDwUFYCPtvMyySjhe7sN9cs0f5c+fOm0hmx9wkeKaylyi6sRHDo5EhMgjLLGQiIOs9z/Fc5fH0kdHtdWjxHsaJbIpSs/n8sLnaZm+sGHuuT71hPEPOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5a/r+tnbNSvJoOoDJkbKBvccNkn97iyzAxyHg5p5M2c=;
 b=JTUUY2Uc1B544I4tzinKRBCL/h/KjtbrLmi+M6LJAKQz4v7LK3L0j7o21HWlIBxyLdLTIm3Zv59SxnpyjXymp5rX8QrA/wvk2oRhyXN0PePr4RDBXJ+OHy+kWSo6v+vr9o2y+2vxQStD69jBIOHEaqWXQpZ3gOdozwx7CzYbQd1oSQQwMFmPpm17IGyD0Pa4cl9AlzofSE8Zdeh7idm8qghZS1isTTIJcMyKGYtJaj7W0z2/em1w3SHlD9AU9U2s7gTq1jiU2AwyCENBX+kxnYea5ZjeadRbDaFmZP71uxe2jGb1PWCDpy/0b1EwSF5WV1dLHIM5vymUPwSD7IdycA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5a/r+tnbNSvJoOoDJkbKBvccNkn97iyzAxyHg5p5M2c=;
 b=Y4VUdUGE4GACOVugVy+OZkwZGmEG3ljKU8jVS/89doEUE20FjOCQEXWN3OnqovB2UFvCTSnfZ0BucRM5nqP66Wk4L99M43uJr/KmBS9ppRjS/mpR/rGblTTf57FZ522Tds8+JxIDYGTuO1BCjGTYy1xAWIQ/S1QBVS5Kd9Oiep6NKp95cIX5oRXmyoOyekzScygMchXcGW4HlkgtmrGpAWHY6yAFb4jhhEEBxyk4H4rxzidBWcavemjbfu3YSMXhj73MuUeTz/n73HruY/ezTZe+zjlQklUeVIHZED6Mi5OtICQ2Ma7lLrzaOI1KzgwC//+6ulCMMRPJkVoGSY6MLA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by SN7PR12MB8026.namprd12.prod.outlook.com (2603:10b6:806:34b::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 17:41:40 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 17:41:40 +0000
Date: Wed, 30 Dec 2026 19:41:30 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Pei Wang <wang-p23@mails.tsinghua.edu.cn>
Cc: Petr Machata <petrm@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Jiri Pirko <jiri@resnulli.us>, Moshe Shemesh <moshe@nvidia.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] mlxsw: avoid devl_lock deadlock with port mapping
 and health works
Message-ID: <20261230174130.GA1617628@shredder>
References: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229213339.9986-1-wang-p23@mails.tsinghua.edu.cn>
X-ClientProxiedBy: TL2P290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:2::9)
 To LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|SN7PR12MB8026:EE_
X-MS-Office365-Filtering-Correlation-Id: 3373ae25-1b4b-4c4b-25f5-08df669c2943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261009220027099003|261009221227099003|261009223327099003|261009221727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	nNEid7E8IeW7p6P+dX8Xpbh8JrajBw3/We8jT6JhZIOPfOAdVMxVHWPSMrFmm9bqXdC6OjjcBR4rGiHfvvIdYw1/L6LattvA64y5oYbZP6z35BAZvre+TiNEGjvTMnkiaRrabxdjYu4R3bMXa6lCjlTDwvmcRIIaN7gTrl6mRfTzQxtQH2M5+x+QvTLoqUx2Cs6Xxz/ZTwY9Bpyd9Aa5bU9f+Zgg8W0sydNdoFKr9ePhGwbH8MEMZE4cFt/5mPJIr5NBbm/bJOQUUafW+UWg4JSc01nJcou502qs697x6kqT52/FXPEg2cshUZ9HqCoNCwIiBa7uAZfZcK/qTorrL/f07Uz2v9A1wJyKgqgP8BxFO0ngyEPS9v9tnWTaxVnZfyM8aIrB+Hug51xXAMaecRDPWaBI6m+eHUWXGnqXS8D8PtaGLiqFh1ugq3ybd0DLZobRl667i91kpbkA8O3MRVD2cOswoy4XA5+vRJYrzVI0tb/H6grjdDFfYjgFjt701sULz8zIl+03uXZjN76ddRkGfNjGOhZl2fXHtnJcjFtKsp1g48vNBJdMYKzxYKs79OViJ5fXSuJRr8GPO+cPmZfNB5QxAlgC3H3g4TcYnemRXKXjr+sP/wIiET58E+pEfvfPmZ61sG/quJUf9w2vOhtACNWQaCSSiLndCHBBh/E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009223327099003)(261009221727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?I7k9dNsHaYYpyX7IjHqHlJt4eDE0ae/WGV9so7/wIMRtUwnZhAxsYOzS69eJ?=
 =?us-ascii?Q?aqVxEPKNqFeG0Tl+CvbMGKLyH0tAIWxvfvyvmUiWygftJxMKnCAHhrkb3Fmm?=
 =?us-ascii?Q?l8AK4ANQsWYEFUIdLLfw3HDI0bV4iutCWAg2pMUDP1ppc7qQYOzClm/W6G3I?=
 =?us-ascii?Q?UjRlp0l73rccw++Aui3UJLJ0Deid3eZNqCx8WmYJC+PBKVfWj5MRRWHNq+LS?=
 =?us-ascii?Q?nUC5NMZn+cL6tKw6nCV+i3lJzP40h0Sze3lExjOHzXEMlNEK+XbqdgnWBuwS?=
 =?us-ascii?Q?MaREP4s/XfX/Sjd1NidZCvYAfA7ZdCF3Q+EjjPQsIg23H7GhpfSAsNIh3HF7?=
 =?us-ascii?Q?BJUz3Dw9EnurL0f9GXXJOVO5eNg+3xvU5nMjztHYRLvuTzsKrslv58qvtrL0?=
 =?us-ascii?Q?ty8W72lQaW2cf3K7JeBgLipjrZoBj3ffhayzw3EzufKV642rEYz+m5Pi668s?=
 =?us-ascii?Q?tT/MEWATKHuqnU9kbDcA/RIgnIU9W7rA4pJD1f3MrEdlrBB1a4GjvJkjPW2h?=
 =?us-ascii?Q?1DlErw4Ts+1O9Xx8PdNSeIzCQO4fCtyOqnGbrC8ozq5tes1zZzJFeH7VWoYY?=
 =?us-ascii?Q?G0ApxfXe5doU6YDQnKMOqOGTwMheR2Zvq6gN/b8lOKE2GsuWqBikYXhYVOS0?=
 =?us-ascii?Q?djMLcIoZyI/iPaUnQrS+E1ZDHyweKw/nu9ezhSDuLtWgGtIuUY4QdCMtFOZk?=
 =?us-ascii?Q?Z0XUP9/XGoJYGKOI4vQ3DFmtCBGtO8xf0mSJwB0/IvLMGc89xeCKeQrbFpwu?=
 =?us-ascii?Q?KwyPwYxPpeXnvenKBpmLKZ53EtQ0mqZpIiQ/997R2xvEczqWgrpt7JG53+X9?=
 =?us-ascii?Q?wcQvA5ESvNK7d6bCxlzE2TP3+i4U9kOR07H9L14Pah5+CwnY7YnoBS4l3uac?=
 =?us-ascii?Q?ABpeNNY/4BWJhpaerWtuPkN8I8hbP9OniI9PB9we7g+Go5CDZ0F90sRt5JJU?=
 =?us-ascii?Q?ric36zNeWTwe3hvpxE3yj1XomWwrUSGRmpFJWpS3PeN4NceP2LcztjSGZzH8?=
 =?us-ascii?Q?+5VJSEmctvisrNlee2JtSGXZJv6U9GXSsk4LzqoawuPMvDyCTg6gNjeX+jsf?=
 =?us-ascii?Q?JMtFbUsWXP+YqftT4kL4jH0UyEIRbujL2O8IzOHJH9w/TZTS6vV5QWZDPRCd?=
 =?us-ascii?Q?iVu10k7h0zC6BEw0CbZQZxu8QdfbD+C+Xvai4llAhTNTeyWWsLPMnNhy+Ccp?=
 =?us-ascii?Q?FtZZFcncLfMlUH7DfpNq0EKwufiGgK3lGEpCcZmjt4LCUKjh9VMLwAbw8jmh?=
 =?us-ascii?Q?yd5Qe7m8EPz/FsUw5oeDWTW9AEZZBUGVQ9ECT/Anu7cW1LG4MFg+jhBqEdPw?=
 =?us-ascii?Q?RdiFL0M4dMqf46CT5/DF0A5xxNGx3NtlCZdUusYETBylE8ci3tnvcuyPsbdn?=
 =?us-ascii?Q?d+PstD2fFfavzrCmH4xabQFl4qDxNyUE2/Bd72Q4lWlVBQBhIscS2wYCkLtb?=
 =?us-ascii?Q?JdsOpCoUX70lB5WKj6p0n5M3/wCJ9Z35OZKg86k+O0N7LI55iTia6Yt+OANw?=
 =?us-ascii?Q?aDYFy6Uky3zrTBtvNKedqDxyXRa6Nuf8VNqtGJGXdqTDRfDzOoU1lsB45Wdt?=
 =?us-ascii?Q?pI5+WSMGpGTGrXhCuacon7k1u3v3JheZEVUt+aL8WaEqWba/aZn+d/wj7mtH?=
 =?us-ascii?Q?fmYomEqxdl8ILPo6XDen/abFX0gKySA4cLQqsXsL7IXPBFdRRWOhT01zYkoO?=
 =?us-ascii?Q?tvWzMNOPxXIFN7ByKLJtDPsbQFbD5N939FcQYHMAgNmySUU/?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3373ae25-1b4b-4c4b-25f5-08df669c2943
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 17:41:40.5314
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6PZFj1h3z/6ZCI4LNrRAoPEZ/5yGEs/1ADuAupmcuuS3H7u467EX4s5nXbtxpo/dmhvwu4/1SqkhkwyvBaGufA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8026

On Wed, Dec 30, 2026 at 05:33:39AM +0800, Pei Wang wrote:

[...]

> Fix both lock inversion paths within mlxsw:
> 
> 1. Convert mlxsw_sp_port_mapping_events to a delayed_work running on
>    mlxsw_owq via mlxsw_core_schedule_owq_dw(), preserving non-reentrant
>    FIFO ordering within the port-mapping queue (including port_mapping[]
>    updates outside devl_lock). Use devl_trylock(devlink) and reschedule
>    unprocessed events after a 10 ms backoff when devl_lock(devlink) is
>    contended while !stopping, avoiding mlxsw_owq starvation and
>    flush_workqueue() livelocks, and mark stopping before
>    cancel_delayed_work_sync() on teardown.

The port mapping code is only used with line cards. We're going to
remove line card support in net-next and this code will go with it.

> 2. Move firmware fatal health reporting onto a single per-device
>    work_struct on mlxsw_wq draining a FIFO event list, so
>    mlxsw_core_flush_owq() under devl_lock(devlink) never waits on
>    devlink_health_report() while FIFO order is preserved among health
>    events. Start dispatching health.work once initial registration
>    succeeds before devl_unlock(devlink), purge undispatched events when
>    the MFDE trap is unregistered on init rollback, reload_down, or final
>    removal, preserve the fw_fatal reporter (including its cumulative
>    state and any cached dump, matching devlink reload conventions)
>    across devlink reload while rejecting .test() with -EBUSY when
>    stopped, and drain health.work via mlxsw_core_health_stop() before
>    acquiring devl_lock(devlink) on final device unregister.

This one seems real, but given that it was not observed in practice and
given the planned line card removal in net-next, I prefer to take care
of it in net-next with a simpler change. No need for a v2. Will mention
you in the Reported-by tag.

pw-bot: reject

Thanks
