Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843108;
	b=BroMMVfIzgl7nXmxI3wY+VDpfE8BJzIzQQM/ZMkShkaVMnHNhU8a0dEkp5oWZbDqNSVa
	 pkpqSERlGn2PHwRGI3ttHzEvBE3nAM/q7yksH/RI2wQXoktyCpH5JZVDna213Q4iT5udC
	 I43U6SHHKtS0t06HrSNuqmw7a0mbSz1pNkgBGo49L/LhYFWdshXjno1hVn5+3Chjjz5Dq
	 I8wkhrMtI6jHrB5vOqUygGnDKBstbP9A1qruAKiXn1QC8GXAQXvlI7i8y+tYk3XtpvIo9
	 fk5oqZZ/QgqkjoWiNEUwBn8EnaaLbF/TWy25tmhIKS70Qzga8PUxruQuOkklMPuJskQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843108;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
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
	bh=VVG24GqOgSDKxdHgZLn5SQP1bg+vsF8wGH/qhrBbGmQ=;
	b=0O1MKRObiPl8MTp4WERzCZ7OwOLCEhmgEjGmnDpXQIfpEVYvNzgO+suvwfs30LMJmYFt
	 INzUyO17ipZt9PYybZNFFvOmW1htKqpz71MqqkSneNoGz2eX4qWcewosQVmeQi968A/7n
	 grzRXAeOYB/rBoSnWH7tiW8dbs25wxzUIrNdO7L9Kd/kuKPAGYGmHszV05qi2h4byl7bz
	 TBT0fX5YvUt4OqPAsb27wn3cIsF45vTFb2YvHuBC+AqS41nqGsXuwz5xMNMSUm7VQjmT6
	 8PqbEfEm+EwmznuOQ6PwhOq832ujrrLzkAAbgrLSd+PO7/KoFGNHnBtwsQVr5ZOLYAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K5LKLA1k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.1
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013001.outbound.protection.outlook.com [40.93.196.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D6F606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D6F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=K5LKLA1k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P3QsNp2VC2cKQ8z6xl34WhRzpaXOEvBhvkoOVQqQ3EiKVm1O6Yx405QsRSiJyAZZ4OYhJwAUX42yh34oiHV/qS3lOwUqjGvTXvpuXlnxcr9qjw5swFfexajDz2kakeW8ctCSO8yB/au2rdf+MWqpio5LVr5WsJc59Dq8RbuBvjnEkwtu9UR6baaZUdr6vcsHHW0BogjFj/hwgeE5GMeHEYVCKM1/zJEmZ0A0s85Hn3SOeOVQYKOMYKJGxJwdTDOPJkFlsyCHdPSNdJA7HFm7nX++dOzyHattjST6C5wHDLaPQUQPKi3x2PuXqPAtmqqhJP5MzTwEBpPwYhwcIMC7VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VVG24GqOgSDKxdHgZLn5SQP1bg+vsF8wGH/qhrBbGmQ=;
 b=CvegAAZ8xDQhYBc0OxdCNFQq9Fzq1RKI3G4O/8vGTMMAPh73X/fudGb5DT4v2Gh8tU5iiAQ9XPOWRb9JdR5oDGRoQWeo+vevxQcZ9+9/MaL7KRDsxH+DwPCzHINPPpuew5gFQntJ0PRCGOwxUsn3fwpQH8OOYVdMIkeKcKG00+0FNOanI4/ox+z03EFwH3BQ9Vq4k/tttENr3XsMtsZLc9a5zKtrRyFaLXJSeZi1sj7dPkxXf4oCsh+rz37odD7tDJ+C67y0yDkMSK8rZb4+qlJXzAjHBl2DX7rG+GQs8IcD5zV3rSI+044KhUdJue5E5WG6b7tzfSsAHQeQP5fENw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VVG24GqOgSDKxdHgZLn5SQP1bg+vsF8wGH/qhrBbGmQ=;
 b=K5LKLA1kuCJNyf9+LgNKNW8dzGdEBJC2nX/XMvC36t+Lo1Gi1SawlW78sqimRO9ZzmjXe/Ml6oPpwfGyd6Wtds9VnPlwiqkVHMgv7215VVuwLGOliAuYmMbxcVdMrJHS8UZlx3e5b1lvhII/GxNmVs1Py9Xt5Tii9z7+7fTmyj/+Ky8jCNHHAvRozUaW4+kUnSy1tn2glOL55GLd1Av3s1nfUkAKaW+aENnQ+7wGuGg1YRQUhh5X5/y8QhdKp8gVZwC+ERb/wTL0+bjtlirL7urI+Nw/kBra+KaEMAIPSzjnkhw51/QMYs1Rk0P3LbsyXnZCtCGmc0p4jSE+8TxyqQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5174.namprd12.prod.outlook.com (2603:10b6:208:31c::19)
 by LV2PR12MB5750.namprd12.prod.outlook.com (2603:10b6:408:17e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:04:45 +0000
Received: from BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9]) by BL1PR12MB5174.namprd12.prod.outlook.com
 ([fe80::58de:822b:868:96e9%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 19:04:44 +0000
Date: Wed, 9 Dec 2026 20:04:26 +0100
From: Andrea Righi <arighi@nvidia.com>
To: John Stultz <jstultz@google.com>
Cc: LKML <linux-kernel@vger.kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Valentin Schneider <valentin.schneider@arm.com>,
	Connor O'Brien <connoro@google.com>, Ingo Molnar <mingo@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Thomas Gleixner <tglx@linutronix.de>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Suleiman Souhlal <suleiman@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Metin Kaya <Metin.Kaya@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Zimuzo Ezeozue <zezeozue@google.com>,
	Waiman Long <longman@redhat.com>, Boqun Feng <boqun.feng@gmail.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Qais Yousef <qyousef@layalina.io>,
	Xuewen Yan <xuewen.yan94@gmail.com>,
	kuyo chang <kuyo.chang@mediatek.com>, hupu <hupu.gm@gmail.com>,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"zhidao su (Xiaomi)" <soolaugust@gmail.com>,
	Hui Su <sh_def@163.com>,
	"Shubhang Kaushik (Ampere)" <sh@gentwo.org>,
	kernel-team@android.com
Subject: Re: [PATCH v34 14/14] sched/proxy: Add deactivated (sleeping) owner
 handling to find_proxy_task()
Message-ID: <axmmOsVZ4fse0wGd@gpd4>
References: <20261202035248.1210026-1-jstultz@google.com>
 <20261202035248.1210026-15-jstultz@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202035248.1210026-15-jstultz@google.com>
X-ClientProxiedBy: MI3PEPF00007542.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::4d0) To BL1PR12MB5174.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5174:EE_|LV2PR12MB5750:EE_
X-MS-Office365-Filtering-Correlation-Id: 71e6def3-b9e6-4290-7997-08df56274912
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
 pBoG0tKeR+80MewsOwPpNRid15oigBv2eB+1ZaItfpqUmVkCaAzTAj3qi8D+ycVfWhPOhgcrOVKIe4yC8IPXAIMeHisvNuiZkEhrI4M8kfIBteRHrb0njQ30HoCsjAz12XqeiIglmAFegkYqs1HdepdI3DPGozbDIV8Rz9+SEc1mQQ6qbdtHCO6/nGqgUMb5r1D5xO6IicTonBB9XrHStMNyANrKxbLjGHqM+p2sncSFZJjvm5BwdQ/Gwzr19dkReVhkTotUwYHdsbfrBu/q0cZs1hD0T5q0DXonjU8z0aczQbSs8gM3qzot/MUenUua3fQMkKUo8g8S1AhC3TbQUiW0T69NXaBAanwUAU1vyC5/iqrZqiLJBiGaL2i+nKosQRmTdhLa899zfyONxy2hBPNgnr4qp7TAh/lkKfDSzFaGIsU2u1hOkbDnQHOPwOKiItDcEN3f4XMTfvz+/MZvCubBteQbG7l1mR4i5zz1HSORZduaNWU/OLU1TCcOrDd5RE3V+CKqEt1jz275RCjFNcW44ldzngm4HNEqeB5/F52xk0liUCwDe/YlgSmwFAhv0GHauJR11q/4qUa5g8vIpnldSRw2I08OCaIPSR82LQREf01CmFcGyzm0eU/NyhR95vUUR+2wArE2YSt8AE2FB+Zjm0AOQcJpvtmZept1wFg=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(11063799006)(4143699003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?5PHXe9QoXc/BveUMEQ/QBAGa2qEJpjDYq+6vnJP2/WfWWGOEF3TmAzDQI9BN?=
 =?us-ascii?Q?bZN9nYcfg7VhauUnkFZSm9uHNbiF6s0Kvke3KZkihknTucXkNnRUEjaogAS9?=
 =?us-ascii?Q?9Wr1B8rhnoPNnkvYlA7XlTzXK4Hj3L9A+7pQpBk1Q8X2Ty9kBTsecclGF+YG?=
 =?us-ascii?Q?SCWNNePYVdYYdRzd/VxydZ9tIPUY8elAJ2KeD+GRCaqtg7eROwMKvr7l4rNN?=
 =?us-ascii?Q?WL54K8g9KbkH5zo6v1+flt7qPcTHTkz0F714JCf3hh5oNoZG3iFIDnzxW3NN?=
 =?us-ascii?Q?inrTMNMuzelCK9l54k85/2mIlLPZ3BovHtujkA0tNlndw6REYTx6o9Ck23TQ?=
 =?us-ascii?Q?I7jLH9q2whSo5hzlQH86yTRh9akfDdU/pjTHrcyQywNZUtbxgzDrzoxsqt6f?=
 =?us-ascii?Q?ubKeexDXU4GnsVJdZbppDSezLIWykeLvXFPcOLyIKQEE2w9XXhjVQyhQLPHu?=
 =?us-ascii?Q?tRbivbQ8UWvjX7s7w9+SqD40ty+8ffSJZFQdlISQ/C97tWwmUayOXnAz9pO+?=
 =?us-ascii?Q?YTc0r7+ySmComYMqyjB1G7wgEgC7RcxQgIzz8e2+a3V2brpF0cBS08e3B1bO?=
 =?us-ascii?Q?rAqyHQYhU3G9pynLPrFScPq4EcnKB6LwdtOAinLemjkYcjPQ8QTQHbQ0bdkY?=
 =?us-ascii?Q?IsbcaMlYbZDv3LX4PboeDgxVuoi7rKa+V6JFr+N9xf+MYtXoJ14CSxzoBz2/?=
 =?us-ascii?Q?redj79zYNsE1F+wvrb+7+N86DyDkSqsAb0JLKZJD59IfMjshUhPqZOau5scD?=
 =?us-ascii?Q?VtRAXGhEO5AMOBgysPwK/MYjo0sgrXXlt5f3kct/Vmtr41FKbWw7BCW7AJiJ?=
 =?us-ascii?Q?Kt3aF5k9iFyW+EqZdPKbtfRLKU6atp/Iss+23kBl/gt4p7Z9fbFOVM53kSHw?=
 =?us-ascii?Q?0bX2wkPQWLUfZTdOXZti9f6Bhz3NiGU1LA1LzMDESkhOnDVwg0YkAs+vCR1M?=
 =?us-ascii?Q?Ge9ePfsIETB6KeDcgFbrP7qB/kQVekPpNM+zda1F5pmSlhtGzP9KJyPRTxul?=
 =?us-ascii?Q?cdcdEWh9bFit8h8nvH28X/ggTDXX9JHuqg0AWowbki3bc6/ZeytN23WQeJBM?=
 =?us-ascii?Q?KXiOA8O490mFZZ2KUt0KLZrLE7AhM0bIb8CPpBOABXB+f1McB2es8sFX9fBh?=
 =?us-ascii?Q?prj7oCxkXaCvhIIqYd79MKl5oYWKIpHVCzVSmq6MmL/1rEH6uumc1HCLpHaH?=
 =?us-ascii?Q?zXi1n6MRTVXBXqwpPDCUHmhrIHe/BAqM1TVGfc0gv/VeNTlrX+YLwvAZ6wFP?=
 =?us-ascii?Q?mHnoG0Ahrpe+YcHIP5foiR5DukPgdCjec/z6rAL6jMLVtUCmcxYoU3Bs15ut?=
 =?us-ascii?Q?d3rJmijjat+VTgg79hUqQL23/eOHsPV79d8HLXaxmOoqnCnlNA446SpenSRP?=
 =?us-ascii?Q?jtw0tRN635XObfmkp86US7sA1f/XVfoYcHW5mSrLdygrthbTzmcZDIRidrf1?=
 =?us-ascii?Q?lh8PR7g+tudKG2/Vfe1UF8t0unOLXv27dG+Z8kLUyqIJcTj69aUd4bAiYwKM?=
 =?us-ascii?Q?NB1dVwFycC3YZz6TsxUretXFIwK6rA+dyu9OSJ8hV1eQl2cYUSMTofZp47ZG?=
 =?us-ascii?Q?rRAnmjaYubkO4+YrM05dV7Ekbno3i3PF5Gfe19LOKOXEK0OsjBEGZWb3OAPt?=
 =?us-ascii?Q?N1MT1ZA8K5AzOA315DMVmIecMxGGO51CK2unbuCqQ0ofbGRM1h0FaVECUGFv?=
 =?us-ascii?Q?Rt5IIU9iBDgt9uQOIG/nLP28Mh3U4LM1+nudFg0B7mrFQsCRV46dLUf2bO0a?=
 =?us-ascii?Q?qSaEOz+MbA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71e6def3-b9e6-4290-7997-08df56274912
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:04:44.2315
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9lvHGBrUpwuEGDHlSdkcYvCJ8g4llu34ZIQpGT+26cnQOHSDaHst/cWBnBIUcnu5b2KxuMi+3RwnA4nUrSET8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5750

Hi John,

On Wed, Dec 02, 2026 at 03:52:42AM +0000, John Stultz wrote:
> From: Peter Zijlstra <peterz@infradead.org>
> 
> If the blocked_on chain resolves to a sleeping owner, deactivate
> the donor task, and enqueue it on the sleeping owner task.
> Then re-activate it later when the owner is woken up.
> 
> NOTE: This has been particularly challenging to get working
> properly, and some of the locking is particularly awkward. I'd
> very much appreciate review and feedback for ways to simplify
> this.
> 
> Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
> Signed-off-by: Juri Lelli <juri.lelli@redhat.com>
> Signed-off-by: Valentin Schneider <valentin.schneider@arm.com>
> Signed-off-by: Connor O'Brien <connoro@google.com>
> [jstultz: This was broken out from the larger proxy() patch]
> Signed-off-by: John Stultz <jstultz@google.com>
> ---

...

> +static void activate_blocked_waiters(struct rq *target_rq,
> +				     struct task_struct *owner,
> +				     int wake_flags)
> +{
> +	struct list_head bal_head;
> +	unsigned long flags;
> +	int en_flags = ENQUEUE_WAKEUP | ENQUEUE_NOCLOCK;

ENQUEUE_WAKEUP suppresses SCX_ENQ_BLOCKED and makes sched_ext expect
task_woken_scx() which this path never calls. So, for example, if
ops.enqueue() dispatches to a remote SCX_DSQ_LOCAL_ON, direct_dispatch()
adds the task to ddsp_deferred_locals, but no work is queued to drain
it.

But ENQUEUE_WAKEUP is still the right thing for the other classes, since
it pairs with the DEQUEUE_SLEEP from proxy_enqueue_on_owner(), so I
think this can be handled entirely on the sched_ext side.

A real wakeup enqueues in TASK_WAKING, which
do_activate_blocked_waiter() never does, so sched_ext could probably use
(p->is_blocked && __state != TASK_WAKING) to report SCX_ENQ_BLOCKED and
skip SCX_RQ_IN_WAKEUP.

Alternatively, calling ->task_woken() from do_activate_blocked_waiter()
should also fix the deferred dispatch, but for RT/DL task_woken_rt() and
task_woken_dl() may try to push the donor away from the owner's rq (I
think), which seems counterproductive here.

Thanks,
-Andrea

> +
> +	if (!sched_proxy_exec())
> +		return;
> +
> +	/*
> +	 * A whole bunch of waiting donor tasks back this blocked
> +	 * lock owner task, wake them all up to give this task its
> +	 * 'fair' share.
> +	 *
> +	 * This is a little unique here and the locking is messy.
> +	 * At this point we only hold the blocked_lock, so the
> +	 * owner task may be able to run and do all sorts of
> +	 * things while we are processing the blocked_head list,
> +	 * including going back to sleep, which can cause tasks
> +	 * to be added to the owners->blocked_head while we are
> +	 * processing it!
> +	 * Thus, we pull the entire list off the owner->blocked_head
> +	 * here so that we will only process a finite amount of
> +	 * tasks. Tasks added after this will be processed by the
> +	 * future wake events.
> +	 * Even though we have pulled the list off the blocked_head
> +	 * the removed list is *still* "owned" and serialized by
> +	 * the owner->blocked_lock! As we have to serialize against
> +	 * mid-chain wakeups, who may try to remove themselves from
> +	 * the list.
> +	 */
> +	raw_spin_lock_irqsave(&owner->blocked_lock, flags);
> +	if (!list_empty(&owner->blocked_activation_node)) {
> +		raw_spin_unlock_irqrestore(&owner->blocked_lock, flags);
> +		return;
> +	}
> +
> +	if (list_empty(&owner->blocked_head)) {
> +		raw_spin_unlock_irqrestore(&owner->blocked_lock, flags);
> +		return;
> +	}
> +
> +	get_task_struct(owner);
> +	INIT_LIST_HEAD(&bal_head);
> +	list_add_tail(&owner->blocked_activation_node, &bal_head);
> +	raw_spin_unlock_irqrestore(&owner->blocked_lock, flags);
> +
> +	while (!list_empty(&bal_head)) {
> +		struct list_head tmp_head;
> +
> +		INIT_LIST_HEAD(&tmp_head);
> +		owner = list_first_entry(&bal_head, struct task_struct, blocked_activation_node);
> +
> +		raw_spin_lock_irqsave(&owner->blocked_lock, flags);
> +		list_replace_init(&owner->blocked_head, &tmp_head);
> +		list_del_init(&owner->blocked_activation_node);
> +		while (!list_empty(&tmp_head)) {
> +			struct task_struct *p;
> +
> +			p = list_first_entry(&tmp_head,
> +					     struct task_struct,
> +					     blocked_node);
> +			WARN_ON(p == owner);
> +			get_task_struct(p);
> +			__proxy_remove_from_sleeping_owner(owner, p);
> +			raw_spin_unlock_irqrestore(&owner->blocked_lock, flags);
> +
> +			do_activate_blocked_waiter(target_rq, p, en_flags);
> +
> +			raw_spin_lock_irqsave(&p->blocked_lock, flags);
> +			if (list_empty(&p->blocked_activation_node)) {
> +				get_task_struct(p);
> +				list_add_tail(&p->blocked_activation_node, &bal_head);
> +			}
> +			raw_spin_unlock_irqrestore(&p->blocked_lock, flags);
> +			put_task_struct(p);
> +
> +			raw_spin_lock_irqsave(&owner->blocked_lock, flags);
> +		}
> +		raw_spin_unlock_irqrestore(&owner->blocked_lock, flags);
> +		put_task_struct(owner); // put matches get prior to adding to local bal_head
> +	}
> +}
