Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507930;
	b=rVOeTlNlMXTyaAtLagq+QezfRvoG+BTjVI20UGY3Pb9NzgXnlSVpDSLh5t2Rc1OoNz5h
	 nMOetj7OZ8YgXAvuKBzO+yJp1CVrfCM1pgDYgwGGsslhYO6VqkKWrnCsfGt0hiaJKDpqq
	 JMsFhHX5+yWXFTyNr9aGJZrt45ne+rVIgBk85cDze7x+2C/6LN3QBLb0CKT+k8k0tHMgS
	 vqrpSdX7gBqiMvmLTI9/5aLkUoXOQ4wPXP1g/aOR3Vry1sh273FuM96kTZXKbVCxSKPtn
	 +8Nf+9lfI1Sjs7cBtoqxGxtPIuDeMP+XXE7QwZfNrV5awL1TlI5/Km6SghE/xBBc6nw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507930;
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
	bh=o8fmmnflG0hKnOU+MBPWaoUE75SWUfgnKkccs6UG/Ms=;
	b=YerFSk8yGvfVQmeo+RhQR7oWojzIJ6ZH4SSbUVdnlPTshJ3kXOf0xMQpq6NaRTydL5iC
	 o6D9A2H5vx9UQra/IrVBGLmB7BvPWLvRevIZpBbxRVZGAAEJ82zKzBBQlYHCZO4vMZDr1
	 tKi54nhNVmyY/mW+Za+ofXWDyuUTDhqPcIQmrZ8GRO0TD6R2SPDvOdh6/xM/Vi0fIT3eJ
	 8z2AtmxY5gti1g+Vf6ALK4xQE6Dp9VGqYw+0NmfGkxZaTEwwVUo0TCzKJBf/Jbqhx5+BE
	 DVbu8ycUXqxexrqUYiOQnx7ui5MSsLO3l0Zd7mV5xKh68SMoBQ0O0C3pxltkw85Oi3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SVz5lk3H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.50
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011050.outbound.protection.outlook.com [40.107.208.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C2C606A32F;
	Thu, 17 Dec 2026 11:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=SVz5lk3H
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x7XIClQ0g0C6HJp9TtPtBUXWKzNXE0rXrsjPeOrESsAHZbz99fcObn8LJqe6cC8bTAkcu1trcJUgbEKvCDOsisHp2sI4MLCfAz8rPrD4mlJHIINzVWfcuyeET+fOXxB+raOD2Z4cKIDDTvSiGr9q/woFVqodHneB8U1bHTVYNudIQwtmxlMnpnD8ZhGZto0OsP7D0zasTKceDRReC6zeFaHSIxep/5K/QU7AObglNhYPTyCfuIKXuuTjThuhhSwrvrwbMzG+RbPoJXtgwbBR3qlr/D+AMFC+zITfuDfFvyVJ9RFxkBXA7EcMgvjQLr1ep1jXIIDKfctiQt09VwNEVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o8fmmnflG0hKnOU+MBPWaoUE75SWUfgnKkccs6UG/Ms=;
 b=qAhUik5T4eQMC5hESTpy4SdLVI8fVwJqMVmYG5m6UxDM+5GhQn+qyubiuN4Zx7bv6TJQ/jFwWGGdlcRufK11ZZD5+jGby+atFaQeWteOWHelH/lt9rFt3B7DXADGfEnMTCBnjKW4+Vyjn58zTgrDH5FEFA46VAwBnqpP8GLLZCy7XSF9lin8mr5grla0Z/us00LNTb3q7WaNq3r/2dPfU6J9gWFCE8bd09A8vYCnGDYg3eCBusJjJH19MDx5grTQJxw7IEZ/pecjFcdPe8LTdTlBqlkgj2IYkn+gwbOBTCA3eOQZyZENO0ycoc1dmKvYjwuhUSMme9fJCQMBctm0wQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o8fmmnflG0hKnOU+MBPWaoUE75SWUfgnKkccs6UG/Ms=;
 b=SVz5lk3HXI74tRUv2mU44s+I9Zujfnm1LJ8uIVLF+p3DqRSoBz6c0B7tigQrmLqYiIIY4i8XPDBhOFtoVckpSJi6m1Umc0HW+kGWMBwHxd4v7sOy1Wf9ZWJrn8gox2je77ITyVQN2HyNGsSOgOD+pucBQeOznHdgdROpjIGktlUmC3I/qz5vxsO30c1Au+ob1dqXjc9nfztmqO9h+gTaboMH+aim+Bm3l0aI1qa1+4Z8UYUjtli89d7pStN1wWGJ28zoYXkyowu0zgXi41HWD1VJn/gu748HhhGHT/XdzWRnKn1En/9SABpDpbTEDbSTVpwFa49MJntNR0rvAMQGxA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LV8PR12MB9407.namprd12.prod.outlook.com (2603:10b6:408:1f9::13)
 by LV1PR12MB999330.namprd12.prod.outlook.com (2603:10b6:408:3f8::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 11:45:27 +0000
Received: from LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96]) by LV8PR12MB9407.namprd12.prod.outlook.com
 ([fe80::208b:424e:47e9:8a96%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 11:45:26 +0000
Date: Thu, 17 Dec 2026 13:45:12 +0200
From: Ido Schimmel <idosch@nvidia.com>
To: Qian Hu <qian.hu@mediatek.com>
Cc: David Ahern <dsahern@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, srv_heupstream@mediatek.com,
	chuanbing.xiang@mediatek.com
Subject: Re: [PATCH net v2] ipv4: protect skb->dev access in ip_mc_output()
Message-ID: <20261217114512.GA2550268@shredder>
References: <179747892670.67561.5549392180937640002@mediatek.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179747892670.67561.5549392180937640002@mediatek.com>
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To LV8PR12MB9407.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: LV8PR12MB9407:EE_|LV1PR12MB999330:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ef5ca46-d5cd-4f62-804e-08df5c333de5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|261021121427099003|261021135927099003|261009223027099003|261102123227099003|261022075727099003|261026140227099003|261026121527099003|261022105027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	2vkEe25n2wtaUro315BJRtNS0Fi7t/I0f/UFHp0hoVYBAXmeUZ0JAAF/bi9QR05Hv97KnviD2jB3Ie8rcVVKMs76u5OR6lpDZcvOId9Hme3dUeW5Z+8sPyeQlgBnW3UyCXAG+jl5QHz3PvZQE04+rLaeeZfFXOHuK9DA8KXjJVufZXFJp1AkJBP9SNfQ+UmzfdDMBzcSO4GD+6TE12bUmwYx+x6MDtG4/Lt4aokD9d87H3c1E5a1q4lSyt8IJnqDZJIjvFKL2w6jczsHIOnFK+izXGZbBiUxQYf+tb1Lcu9xBPn7VMzfqdB+D7dHBsTn91yajD4HHcV/fr2OZdYX31U0xWZVBmnl7YghWJrcgOPI3YZp3OUfwkDhQvpPd64BCS/3N4jy/Y4lX+pUj6vfHsWLy/ODaO8q/nBS6tOAc3+3ROYAVhsWgx0ZG07QNCsGbZvnonGGGkCpw80GwpBRfq1La5lBH+QGRVeOWKTcXoQ0vDN/KTkC1H0K4HoOytyrBgDH5p3aMm4EWUyHvhpq42Fa6D3R8ypA1/1QNzYGDP7pqvuYe38paMBk2AhOCMda2vhKAQYEon4vQUf2lXehbY9GcObrb0m4/KUdVQcf8lJ0EID+Dc7u8z+FqQBrwCOltfyeC6yH+yR/MYYFxFRUdBjocJW0f7q1k8cX6BH9/HU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV8PR12MB9407.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261021121427099003)(261021135927099003)(261009223027099003)(261102123227099003)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kxdJNsxzKK2lT8vWdHiaN3fPB1DBLv/W9J+BtUCE5PO9cMwHwD1Tl04UZWXN?=
 =?us-ascii?Q?5LO+GjYGIBqDABqxf1VaDf79OY240Ts4kDvcDazisW5v9+eF6WHr9lM+aVix?=
 =?us-ascii?Q?IzJUrIDihsQVwqewCCzOrX+XyhoctSjeXeJ96F3DRrXwnfkXoCygTzgmYhA+?=
 =?us-ascii?Q?3+Iya5wnepx/TfnKE3EzeTdG+aDDFdNF/mXS2z/+6uncH1qIS2GfHYZxfVmv?=
 =?us-ascii?Q?OWcRjAvpkhIdFDzU3GU4CJOaJ7iC4WGoemdF7ayt7uTgLFJdlS2EUBqx8G9N?=
 =?us-ascii?Q?Za16m/cTqRhQDKWzg7WRx7LaDNtKbdlxWeWkCP8yNjVEr1CA7RCkv7TbQ7J4?=
 =?us-ascii?Q?KUhq+jHTtyh78HUYAVNuYvO8aK44idYf67lgbv/gcoR+Io0AeX3T/2BS0PaQ?=
 =?us-ascii?Q?XDzPZIKETZJ64QIczm4sascK5av6/fZt58OxAUZMlc6Y9UyxmAtXPQVqXMIR?=
 =?us-ascii?Q?ToV8Ewowji6NvXRH9Ve8Umw2N0dNrOULWUB35GhouCV3qEVYJj3U23tWzi48?=
 =?us-ascii?Q?Ya2uEGGgfpxW9Kwp/wQWio3G8/lqnW8hG76PZKzGDfFHpcX5iBqqTt9vkPQG?=
 =?us-ascii?Q?m5yjRDXNGYME7v312nNZPz7Xxgkn5bheu6k5q7HJhNKpUO8tZRYtZKHwALR+?=
 =?us-ascii?Q?aps++oYm3Mb0eFvQKC+lYgAAyTUJpqVq7axp3z6cr2J5dqQTe8plIVZGYOoi?=
 =?us-ascii?Q?4/YT+t/ZIe1OZa1tLSZ1ne2jtcVBKPl4lrAIbqz8HtL3MwyQ8ufJEza35YFD?=
 =?us-ascii?Q?bVH6auJVFZ21n0NgGxZrp8Wa2t+rMeEa9LWz+d2/Chr8rKVeN/8014SH0eP9?=
 =?us-ascii?Q?cLCMy9fiEzvtPiveCQ5UdRNoeijdVHJ8EH7DuwqHdu6xxnm3jAOyreBaCXUd?=
 =?us-ascii?Q?Zg1JTZUILpvjimuAT+WKTdhQZo8XjXcPMI+SawxcxI3+J+qIjRgEVv3HyzsE?=
 =?us-ascii?Q?m6q0rcUMfgBXReAF8WVKQyt66aWmI9nOHDWjwggtrAYE3N/Od/8K45i2lHmD?=
 =?us-ascii?Q?rhjEiS91vsIQXuL+PLqWJOVy5/G7qDaXpql8t/HhxxqhNd8rZ0TVgdCT0bwz?=
 =?us-ascii?Q?Fs7IBtmpmCDxASz18xmQ0IXWup7DUUuH8XdwCrTBu/gC8m4b38iCFVbST6ig?=
 =?us-ascii?Q?mOimEy7V9KH6Y/KYHvA9I2JBSY5OGKGk6aJcfcGb4D5aWy2vSd6p0DjwvNjz?=
 =?us-ascii?Q?TxK7TJO0Yh46rs13VNVJlDQfDFMkWkGK0nGYvT5vqwG+Uw1rO1OGEt5dluZ1?=
 =?us-ascii?Q?6XGhiAbhG6Ix4SgnKWN/oMaORvfeol0/UkVsWJSK2e0G3kjzsTaIQw8XNszn?=
 =?us-ascii?Q?01a9lzNGpEPfLeBXZJtStRZSmjl+v2+AW0b0pWQjXdJn86k2RM0mP5thi9pz?=
 =?us-ascii?Q?o3Ch98sMaEF01qiGRm0YnxmjDxWQlj6lkxaIhLPh86/Po0oKyK+DVqMm/N0j?=
 =?us-ascii?Q?CoV10NFObFanLndc3F7cPG/TwOLDnfoVfP7rOT3EAQtFTGu4zEAI6dkkp2p4?=
 =?us-ascii?Q?soc0ONQLFNl5bQ3Cw8SLwFKu8c00iLXQhdC+bUH4/pPzmNYXR5EgC9hzxMtc?=
 =?us-ascii?Q?g0xIum9dUPZ7NRY8KAqZ/qDC6h74ou4rjX6UapIu2t4eQCUeg8aZVHmQ2wYx?=
 =?us-ascii?Q?kiTQMO/CVsJ6lJfSiRC8PXbTHjFWa8rDpdSweaXFj3AWckAXvN1Qk4KLdUQy?=
 =?us-ascii?Q?ZdXL+fKuPuoCcWhV80AYqC/mKHGXk24kesWF6SADK8WzrSy3?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ef5ca46-d5cd-4f62-804e-08df5c333de5
X-MS-Exchange-CrossTenant-AuthSource: LV8PR12MB9407.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:45:26.3175
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6t6NHoHLErXG4TwXLHQom7nljlqvwnVuJEaPjtuvpyce/WSwlosClySuN5eS07bSgivXS+PpOHjBx50jldmP2g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB999330

On Thu, Dec 17, 2026 at 11:42:06AM +0800, Qian Hu wrote:
> In ip_mc_output(), skb->dev is assigned directly from rt->dst.dev without
> holding an RCU read lock. During concurrent device unregistration, the
> route's device pointer can be replaced with blackhole_netdev and its
> reference to the old net_device dropped while ip_mc_output() is still
> using skb->dev.
> 
> In the multicast and broadcast loopback paths, ip_mc_finish_output()
> replaces the cloned skb's dst with a loopback route while keeping the
> original skb->dev, and passes the skb to dev_loopback_xmit() -> netif_rx().
> With RPS enabled, get_rps_cpu() then accesses dev->_rx on the stale or
> freed net_device, leading to a kernel panic.
> 
> The following NULL pointer dereference at offset 0x48 was observed on a
> 6.1 kernel during concurrent UDP broadcast transmission and AP interface
> unregistration:

[...]

> Use skb_dst_dev_rcu() under an RCU read lock covering the synchronous
> loopback and output paths (including the ttl == 0 early return), matching
> the read-side protection added to ip_output() in commit 1dbf1d590d10
> ("net: Add locking to protect skb->dev access in ip_output"), and already
> present for IPv6 multicast loopback via ip6_output().
> 
> Fixes: 4a6ce2b6f2ec ("net: introduce a new function dst_dev_put()")
> Signed-off-by: Qian Hu <qian.hu@mediatek.com>

Reviewed-by: Ido Schimmel <idosch@nvidia.com>

Thanks. The same fix was already posted a few times. In case anyone has
reservations about the RCU read lock in ip_mc_output(), I explained why
I think it's fine here:

https://lore.kernel.org/netdev/20260929163614.GA905623@shredder/
