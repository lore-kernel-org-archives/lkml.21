Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798295340;
	b=DoTffvnhydbCHFmkEx33htc77j6eJ0F5u3Q6mcw2KZEfGsOnKIT+EuJopo9u17S6Dcu6
	 BdwNKSR5l8m2q5GEZZk+0IC8Y5nknaYgSJRQwPIUMev0sInFsAW+mGQ47GTsnp0hgS21h
	 o4Ey+R0Lry2xSzHy7I2QAu52owUdxpyhXfF2EAdHgfAxnH57CJtzdYsK4ECZ67wSXsd7O
	 9Mw7BuoRQ2H28kZfOA8bgj83X3xRSFeZ3Zk0wPayvE/2Jcx0oXMwTEUDZve0617cbxZJX
	 oOfEQQyl+233ggWKGBoxHsC72J8VACEgou9eGRcF+FDosGE/OReWXmFt0uEfUzKKM3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295340;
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
	bh=QgNngK5SZ5yBxfbr7LuXnZUVi2loJGmt7Ly0GcFlSqY=;
	b=jWaSXQCc22fM3R0TbDyZM/BlyzAT0A+U4yZn609FU8BPp+CNKt34sVBkqIhzJ6i0oFWR
	 NvP5SBA2ztR9xo1SDGbvrMLDAYZ2Cb5bvV1M69tQQDS+z2G+JS/JqBHe/qxgDD5l4wb7N
	 BuTBzcHrF5zOX1oL790PQGBCjUpqESJcTMpDkWtlP56oX3e0oXbAaJaB+ZnZg+eAPG6/1
	 9QsRY3rbiZbi6wOGIHKqbUKAI4qNonBo0YhmAYpiAu8TOMtb4pb1MTBZoNOPQ8qix7znY
	 vBAo9TdmKdYIA6ZJw5/fA5/LoEHF5rlYEGC29S4CqxvgMH5u423Jh4s+E5OcE+cOZWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E2w0HRqr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.50
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013050.outbound.protection.outlook.com [40.107.201.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1960606A31A;
	Sat, 26 Dec 2026 14:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1960606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E2w0HRqr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CD/7avoMv4CHDAUEo4UyiCIosDN5H8FWWSAbhqdRUE1iO1LC2EjyL8WXYW/RhzblVpPfPpstX0uCjbcARnAJ/hjjkL9tm04ojHKVGluB8mVIVpk4TWK+QPVSUDnptdPaK1B2yANo+XAdBt1cukJTcV5lnDeT1rjjfd8edm0jHWgh9RsVhNftzlfmxuPe4732CgUyrfsWtYBCdNpOuEeZ5faG8d4bMeyKfqG5ODY6o7gCFBSJCgE05REfNYFtOfPQYJKI6ujlIzRJhjV8DocnO0Noynho0Ic/LIb7M8iXYE/kule1BHe1iGOzXnOBU7YAf+UwLLsJEVJPdFiKoOMGDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QgNngK5SZ5yBxfbr7LuXnZUVi2loJGmt7Ly0GcFlSqY=;
 b=Oqfde3pus7qlZdulyw0s+WOaG1UkfiA55J5PkErAw+ijn5DKis0giTdHAT9d0edEFEGjlwuVc2BwJo4Hl2yFK1j0iXKc0bS3+hxXjxWMHIlw1NVjJBKbTmWQsjMAJoV8zvpwZBeypaG7AKrXl6jrqNTdwVwJz+0X+acVpdMy3UAaxHlrPWQdwVurNzC/z0HPm/pxlNATObV9ymJYYL/xgQYQFNr0Itzu8r2mF+m7aU8CGf+xKjaWW5iV9aJR5Y4y9cvO117POncxmeV7fyRMbfhlkYXjNbjoLJz8uwtaNzlXF5ZdjWDiViTr/DNhoE5ZedcNAN8Rk2P3UPpkE6WE/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QgNngK5SZ5yBxfbr7LuXnZUVi2loJGmt7Ly0GcFlSqY=;
 b=E2w0HRqrmhufeKVFRkAwWh48o27QaIIl/qkRl+JzxiM2iQ34up5SezHtvw8/t4PPBT19H1u2wCkZzGBmN7aMHoRjN5j7MbO13z+HNdL9MB2Km4RjxXMQ4RiQY9wEupkZuB8zfk2Zyk7tCv3E0ZKr4Se3VvfY/TWXda7ubliwIB3iLgiZ3795PzqwEaoOyM9vxUX/oIm9pLzF9Y3VMVMuaYzpFdnPnQqOuQa61oxOBTIljFddYL9Jne0aZEXJS1272+KlavbsCKWG9QkqcaU9rVoPy7F8eQL28RLsH9DpwMQqK/5yQQphlvol9HDS+NiSvtHOv+6/t2h5tZ4KSQJZdA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by DS0PR12MB7725.namprd12.prod.outlook.com (2603:10b6:8:136::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sat, 26 Dec
 2026 14:28:53 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0755.013; Sat, 26 Dec 2026
 14:28:53 +0000
Date: Sat, 26 Dec 2026 16:28:43 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Xin Yi Hsu <xy@heapracer.io>
Cc: David Ahern <dsahern@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Taehee Yoo <ap420073@gmail.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ipv6: mcast: fix UAF in mld_query_work() and
 mld_report_work()
Message-ID: <20261226142843.GA3539069@shredder>
References: <20261219191612.148848-1-xy@heapracer.io>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219191612.148848-1-xy@heapracer.io>
X-ClientProxiedBy: TL2P290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::10) To LV8PR12MB9407.namprd12.prod.outlook.com
 (2603:10b6:408:1f9::13)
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|DS0PR12MB7725:EE_
X-MS-Office365-Filtering-Correlation-Id: 05912f88-f2c2-476d-a113-08df635c90fe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|261223233116899003|23010399003|1800799024|7416014|376014|11063799006|56012099006|261009221227099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|3023799007|18002099003|22082099003|261021123027099003|261021121427099003|261102123227099003|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	w+6sg0eszO7pKXG8qaYYdiFgmtwT+omJ6W0EBxTIElqoYnuhKd9dvLVPB4pRa/W4PDWvkAYMamTj4Cwr9p3r5jmTWcGoTtO7e/7OGX1zQ0uFvSPugsieXU6/SgdMRQIdn2p+6FHKVy8GoHijS7k6WW2aPi5Yj8j7e7+zH4DDqWRtpjtnndFKARlHEpoHuuAjxW0neT8A67TE4MZyZZUt3glcAe+wrby/IOXLll9lKvCMTBQegmHRQc0XOEHHcCvZ5cvkO+V/X+S4FsfCTOi0MZ1AEuAPj2EpKLC9kESn9EMjIOzNXvNQAtjNWQW4VpGJ8tK8I8A5lNQ83K+2zJP9YiX/Sa1j7EVDWXId/Qlrn2vVFk1wZnD9HeufazanBOuJpf5htW/H1btZlFPx+J41mlQo0/pbwvCrf+d0/cMNBM/dQLb2PK0HrTh5W1tWTGdrrvQ4G3sgs5XpIkQJXeTze7xtYxUTIgpRuI6d2q5CMd9fehtRkqZ5k9ET11ZJMczZlidycvVkwosfudLsB44oswitAOBUO2xG7BsMJ7WYjDbskeRpORBF9FViYH5Fk4ZbAAJuRY/TGuuZAkeiz02pIVRHuYwz1KPRsvAxQe8fB41JEUnIRTP+TfBglR301GLv9g7exo/yHO1yqkZHLpIIJoHGCfSRumopBKki1FaA1ic=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(261223233116899003)(23010399003)(1800799024)(7416014)(376014)(11063799006)(56012099006)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(3023799007)(18002099003)(22082099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ka6b7oqhhe1Z5ueq6utAEOgeeWFRzxCiDaY1kGAOHCUU9PyOooKz4oKf7Wa/?=
 =?us-ascii?Q?090dASoOLKk5IUuM54g5CM0UJBJHOQO8R2qxuVLSDvzGIOBSebz2nERQqoa5?=
 =?us-ascii?Q?5LC7I9Ydbd+kk3L9gx+8K+HpDsFdryM7jMAGCiH+VltGb54dkozIHZkYdA/k?=
 =?us-ascii?Q?0ETSiZEKvEcnGtnl7ETRfoz/mSxcFicx13sq5NVcOuajc6QOIAuDjHmNLXMB?=
 =?us-ascii?Q?Ra4x5rTN0fFc44qecbqgk+QRz2c1oCYbTeQ7odwTyI13ro7xDXWTgU+GQo9i?=
 =?us-ascii?Q?3d8qM5c6wY0jDmMUHCSJo4/zdnifOnC9QoIu6X2HtBC8dOP5MudX5drTkW9J?=
 =?us-ascii?Q?88ws5p24oZzyv/wu06zalo9A1+YqyUzp+zzQztAnKYHjgGOzz+ev9Cm82qJP?=
 =?us-ascii?Q?eBle5uZIVRrnbYB946Jgt3fThCEF0O6OZiXKtkx+Ob8ornRul2dqrlq1/9JX?=
 =?us-ascii?Q?26IeuiAqXCE6DhNaO1OwvYN1FxqirIrs3w/TFjtom5/2hfmisiJQHLVUI1SM?=
 =?us-ascii?Q?M7O2qBgX3q+i9Ucpo2f7l9bmUurNTx+/9B3nEVNsk5us/9YKkRnjvNzlE+s9?=
 =?us-ascii?Q?a+OeeaUychiVmDQCm0kCGkYO11XdkJ4cJ0+FuOmzebzhd8z+uMrCy5YtFjKy?=
 =?us-ascii?Q?azjcsF4arBHwMfHiIRklTeIUKSAhTwaz34Dy4LGjbDkwH48bB57UiA/n/8Y1?=
 =?us-ascii?Q?RNvNyGYb/lLWT3sIBP0rkvo4G4/6mP3ZwouYFwgQ3eDN7krDyy9ZXFkUNeBR?=
 =?us-ascii?Q?skzDT0sWNyE3MO3ni4At+y2Ns3bAyTKwQhmzShOt+kvhf2mBcp+XQj5ALhmk?=
 =?us-ascii?Q?6XVy5tqJr6u9f9Kv0kB0Fd1C2/3XKGKtGDYLtaQ0D7ywjtOYYaTvKJKMnWvX?=
 =?us-ascii?Q?+nIGRtSTuhq8oqgL1qT/e2Ytl0DybtgR+Elnah87+do1TyLNM3atORNNBf5l?=
 =?us-ascii?Q?pJSV010FOrMTJN2wi+MVGOT9P3uyEUf+Aqz9kA8TkccVQeAfiuUszJdcubqJ?=
 =?us-ascii?Q?iz3n1h9qm4Otu0zYnRL5oWcbqYF5tVyriI3BWRxVVV5U8xen6U5ek0Im3OFC?=
 =?us-ascii?Q?2RzuCTKk3BE0+glGaCKrPA6oWUpXYmadbSj0pY97Nbe0yjL6PpqrLu5gnuyS?=
 =?us-ascii?Q?qwdJfwMDmwZrk0wrTlfP64lHeX+XA+caLSjcLao+letf6PP+Ic24xjXCH7Dy?=
 =?us-ascii?Q?L8tPzZM3gbAimT8UiSBFH/f/csGtTxq6P6doHO7TBnboAEHVTQZa/FzpiyJU?=
 =?us-ascii?Q?sHrctoiwzPltMoGRKGTHENyHYxqMlGNgC2iBt4cVbX41Bq9lV8CYFgDgnQEu?=
 =?us-ascii?Q?G/hQD6Pe5wKGGfBi9xfz4w+l3k3BgeuhXKxSdPnnMiNG8Xddosb3u6svdRE4?=
 =?us-ascii?Q?Cw5gNSHrE8Yev0fsGyqZrE8Yd6PaYPg3/MDiPjQthZf9yKw9RhYQXdJQIIuY?=
 =?us-ascii?Q?hA7Y60XMd3GSKlPNaWIgdAzBuQXCj7rfs7Tx/3cpA66sre6gk9ArRzTgVnIl?=
 =?us-ascii?Q?hlfU9iHAjkzdRiTGSt+WJ4FFRX6z6A+emKH+zPDp2+nFF9P/S3XOTZJTyjpX?=
 =?us-ascii?Q?oyua3LeM2AIngSIw8ds7MS8jb34l+5jytKglsEHhXtKGAoQQ/5kfDHGaFHTO?=
 =?us-ascii?Q?pL/IY+SWLHOZ7O3nFp3z0+eIGWOg/ta5aAQeAAkICa4mR720aFEGA54WzZQU?=
 =?us-ascii?Q?QZQK2elX8bXUozc/uCLqRgIOb7gh17Wcr+bLz9C0zBcvnvpnoAeYMT8sCv3x?=
 =?us-ascii?Q?Rw3RF149Zw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 05912f88-f2c2-476d-a113-08df635c90fe
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 26 Dec 2026 14:28:53.1943
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /EI1j8lfnKWulMcqSIHJgvClO1B3LpYo5Q4xlr4HeyK201v1jWjZXQ/6pxgRtkK/xPR21WesA6i/dI35Z0atxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7725

On Sat, Dec 19, 2026 at 07:16:12PM +0000, Xin Yi Hsu wrote:
> mld_query_work() and mld_report_work() lock idev->mc_lock for the
> inet6_dev that owns the delayed work, but their helpers
> __mld_query_work() and __mld_report_work() re-resolve the device via
> in6_dev_get(skb->dev).  If the original inet6_dev (idev_A) is torn down
> via addrconf_ifdown(dev, true) (e.g., MTU < 1280 on a non-loopback
> device) and a new inet6_dev (idev_B) is installed on the same
> net_device before a surviving work item runs, __mld_query_work() or
> __mld_report_work() operates on idev_B->mc_list, ma->mca_work, and
> ma->mca_refcnt while only holding idev_A->mc_lock.
> 
> This can be reached through two paths:
> 
> 1. mld_query_stop_work() uses non-sync cancel_delayed_work() under
>    mc_query_lock, so an already-running mld_query_work() that has
>    dequeued skbs and is waiting on idev_A->mc_lock survives
>    ipv6_mc_down() / ipv6_mc_destroy_dev().
> 2. By code inspection, a concurrent igmp6_event_query() or
>    igmp6_event_report() can pass the unlocked idev->dead check before
>    addrconf_ifdown() sets idev->dead and re-arm mc_{query,report}_work
>    after ipv6_mc_down() returns.
> 
> Concurrent unsynchronized updates to idev_B's ifmcaddr6 entries cause
> refcount_t corruption and slab-use-after-free in igmp6_group_queried().
> 
> Fix all parts of this race together:
> 
> - Pass the work-owning idev directly into __mld_query_work() and
>   __mld_report_work() instead of calling in6_dev_get(skb->dev), and
>   check READ_ONCE(idev->dead) under idev->mc_lock before processing
>   skbs (purging the local batch and clearing rework if dead).
> - Use cancel_delayed_work_sync() outside mc_query_lock in
>   mld_query_stop_work(), matching mld_report_stop_work().  ipv6_mc_down()
>   unlocks idev->mc_lock before stopping both works, no mc_lock holder
>   takes RTNL or flushes mld_wq, and mld_wq (WQ_PERCPU, max_active=1 per
>   CPU) attaches the cancel flush barrier directly to the executing
>   worker without consuming nr_active.
> - Switch both igmp6_event_query() and igmp6_event_report() from
>   mod_delayed_work(..., 0) to queue_delayed_work(..., 0).
>   mod_delayed_work_on() returns false both when queueing an idle work
>   and when skipping a work temporarily disabled by
>   cancel_delayed_work_sync().  Using queue_delayed_work() avoids
>   introducing an idev reference leak in igmp6_event_query() and also
>   fixes the same pre-existing leak in igmp6_event_report() against
>   mld_report_stop_work().
> - Check READ_ONCE(idev->dead) under mc_{query,report}_lock in
>   igmp6_event_{query,report}() and move mld_clear_{query,report}()
>   before ipv6_mc_down() in ipv6_mc_destroy_dev().  For a published
>   inet6_dev, addrconf_ifdown() writes idev->dead = 1 before calling
>   ipv6_mc_destroy_dev(), so the queue spinlock release/acquire ordering
>   guarantees concurrent RX handlers observe idev->dead == 1 and cannot
>   enqueue or re-arm work after teardown.  On ordinary NETDEV_DOWN
>   (unregister == false), idev->dead stays 0 and the queues are not
>   purged; any skb queued during cancel_delayed_work_sync() drops its
>   temporary idev reference cleanly and stays bounded by MLD_MAX_SKBS
>   until a subsequent event (while below MLD_MAX_SKBS) or eventual
>   destruction (matching existing mc_report_queue behavior).
> 
> Discovery, validation, and testing:
> This issue was discovered with AI-assisted static and dynamic analysis,
> and AI assistance was also used during patch development and changelog
> drafting; all changes were reviewed and verified by the author.  Path 1
> was reproduced on an unmodified Linux v7.4-rc7 KASAN kernel (no kernel
> modifications or error injection) by an unprivileged user in a user and
> network namespace via concurrent MLDv1 queries, multicast group churn,
> and MTU transitions across IPV6_MIN_MTU, producing:
> 
>   refcount_t: decrement hit 0; leaking memory.
>   BUG: KASAN: slab-use-after-free in igmp6_group_queried+0x263/0x2b0
>   Read of size 8 at addr ... by task kworker/1:2/120
>   Workqueue: mld mld_query_work
>   Allocated by task 123: __ipv6_dev_mc_inc+0x37b/0xab0
>   Freed by task 117: ipv6_mc_destroy_dev+0x477/0x6d0
>   refcount_t: addition on 0; use-after-free.
> 
> Per Documentation/process/security-bugs.rst, the reproducer is omitted
> from this commit message and is available privately to maintainers on
> request.  This complete patch was built with W=1 (0 warnings) on v7.4-rc7
> with KASAN, PROVE_LOCKING, DEBUG_MUTEXES, DEBUG_ATOMIC_SLEEP, and
> NET_DEV_REFCNT_TRACKER enabled, and verified in QEMU/KVM across 13,500+
> rounds (167k queries / 42k MTU churns) of the private unprivileged userns
> reproducer with clean teardown and no KASAN, lockdep, or refcount-leak
> warnings (kernel selftests were not run).
> 
> Note for stable backports: this patch builds on in6_dev_hold_safe()
> introduced in commit 9b26518b6896 ("ipv6: mcast: Fix potential UAF in
> MLD delayed work"); older stable trees should backport that commit
> first or use equivalent nonzero-reference acquisition semantics.
> 
> Fixes: 63ed8de4be81 ("mld: add mc_lock for protecting per-interface mld data")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
> ---
>  net/ipv6/mcast.c |   66 ++++++++++++++++++++++++++++--------------------------
>  1 file changed, 34 insertions(+), 32 deletions(-)

This does not look like it was written or reviewed by a human. It's OK
to use LLMs, it's not OK to send their output as-is without reviewing it
yourself first.

Please ask your LLM to read Documentation/process/submitting-patches.rst
and in particular the "Separate your changes" section.

If the problem is that the works of a dead idev can process packets
after a new idev was installed on the netdev, then please explain why
the following diff is not sufficient. If it is sufficient, please test
it and send it as v2 with a short commit message and a decoded and
trimmed backtrace.

diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index 9a14245a4b9f..875a6184a5be 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -1606,6 +1606,8 @@ static void mld_query_work(struct work_struct *work)
 	spin_unlock_bh(&idev->mc_query_lock);
 
 	mutex_lock(&idev->mc_lock);
+	if (READ_ONCE(idev->dead))
+		__skb_queue_purge(&q);
 	while ((skb = __skb_dequeue(&q)))
 		__mld_query_work(skb);
 	mutex_unlock(&idev->mc_lock);
@@ -1715,6 +1717,8 @@ static void mld_report_work(struct work_struct *work)
 	spin_unlock_bh(&idev->mc_report_lock);
 
 	mutex_lock(&idev->mc_lock);
+	if (READ_ONCE(idev->dead))
+		__skb_queue_purge(&q);
 	while ((skb = __skb_dequeue(&q)))
 		__mld_report_work(skb);
 	mutex_unlock(&idev->mc_lock);

pw-bot: cr
