Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797361990;
	b=DnwJuzSeN4+BJcgU6OVvLONMWJmxIY1oPVTP9iE9zEWdo54sZHFxVxEBWR+Sb+5s4qqy
	 /55hDHomF+VKmeW9y1BxKNVeEkZMAEoZ2QBBq1VFrxqJR6Zws1iH0dKyPgkR/Yagts2ED
	 0WtrDWLyflyJQnvIvrbLOF4JOtkl6mY+55vy2TsScLElnYd2wo1GG8HgbnZdiO5wi0h/P
	 t41C0hUtJdzyRUc87H1hqktkXtjkzthPfXWSdUt9hgrg/fooxpwVNZ+yu6T7wy99ket0R
	 wspJkE1KOJ/q8l1gihwfr9jTeZVXbTyQ7BPQUnR+NUHGFMES04uQ19cjbJdYLpj4teg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361990;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=pjnkbE2IqvAXBbeRiqt6uo84WKV5gDMblvLNg3qdLfk=;
	b=Po8DkhOj5oej6NCznkqNJPrGJT1k5c+IU4sHlQMOkUiZoP6+NZdvbJbV0LDU9JwZ/fa0
	 DVPqnw25j5QH73pdJmoPVLBJ1rBxuuetTW+JiEaiqKGhyAfJPg1UFnxZi667PspeELCTl
	 N7oT6dam/8H9fvt3Q5PPF5+aWW82cn0sFCmShnbfzBNxgkGRMNyZJGMpkCYp/nrMnvxh+
	 fThWuB0cR29on3peRK2JSbJYvL52o04ySY/th3vKRdRabrYRSQkysssJxbdNwJaqV9FGF
	 zOSP7Qdgrmnn44FF7gwatGiFlR5um0NIIi5O7G+wSTDP64p3HGlBaPdjRw5vrdmNGyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KtIUHtSH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.12
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010012.outbound.protection.outlook.com [52.101.84.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDDB606A31D;
	Tue, 15 Dec 2026 19:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BDDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=KtIUHtSH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ywrkuT668atEU8lXSGH0l0NjiAwrYW7PWZFgvcRYbm+Q8tBlXvxKC9aJxbEWtozj39h74L/K3ZMjlAV86AjtdPfojpWHB+YbeJZ5aHVOAVUaj2U0z9BwxkXeZV3ZGyXGn3rnquMu9Uuyy/KVEBTdedk2MYhNQgWOEePe+ulvhUhHxnmzqpx5Oz2YK7vnAOdW3rBwqZFG057cA6pFfwGWOTquKSsIdorrKxz73yO+UZHjj+UgFnkG+4Q9+MgXeRZnE7avkCRI+FDc4tbMRKabdYK2KeWpIcpzeCJdF86gktz5NIzRNJK86Xh/OnbEgrVEgr0XWbjgK8b3txLML3W0Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pjnkbE2IqvAXBbeRiqt6uo84WKV5gDMblvLNg3qdLfk=;
 b=g46IcRT2bbsmuUL2+kJ/uOYWtFGdF9uraY+rbOhh0UaWppgFZ2v4kJQ4jucOUSNP5avv4foQIlrRlBADyjgiWxZY44b/MLDmz8ZzHERRnkfif21Fr8B5fZo/gC1AGaNxrbjAVDyd/TZdgzhv5Bw2uEVNo1OWU9y87FgkPhPSgYkFMLeXynUJK3505MbcG8VuQfpfZZKjEHeA70j1Nf6rmpvGZp/9V9GfGdvfrrSbJIMzpso13L7Osj1kI/b0yGI19PYxiACnSREYcyOXCY1mPTqsl2KnEy1SnmpDUqxSsCvILXHd58VVyNXk4LCNyydakIa7eDFUfm5kMvZVQ7PWqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pjnkbE2IqvAXBbeRiqt6uo84WKV5gDMblvLNg3qdLfk=;
 b=KtIUHtSHK6XpGiu3aa5xkPGQHqSCKxUV/YZIJjZDCkbgceYq7rm/rCbedyYmzmKwxFcgzyyWlnwqvzS1unZ0yvwExqT0kGEMJQQy3ChNq9jtWKtI53lyWlyv6fT0f/wyNtZqU20MG6M7EyNjT4MXB5lyFnM4S+7ibOxSC2VR8dvGfd00brjsw7ygHDq3q9PJy+z11vru2WtlPnrejaKlgI/lMnpeH09bqQ/GkKnQMUl0IfiEKaQn1HahIMkNBCQjX3+rTPR68PA3hnBuHSR9zZN6bSsEW1i5aJEc77WnhcvUEu4zi/xlPZjVz3zt9yN9XPydvEVi0YoosDPYqENuow==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB488259.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 19:13:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:13:06 +0000
Date: Tue, 15 Dec 2026 14:12:59 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>,
	Matt Johnston <matt@codeconstruct.com.au>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sam Agazaryan <samagazaryan@google.com>,
	Frank Li <Frank.Li@nxp.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-i3c@lists.infradead.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 2/3] net: mctp: i3c: don't deadlock bus
 removal against a pending TX
Message-ID: <ayGRO9j6MhTC64dQ@lizhi-Precision-Tower-5810>
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
 <20261214-net-mctp-i3c-v3-2-1a2e037c7a35@microsoft.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-net-mctp-i3c-v3-2-1a2e037c7a35@microsoft.com>
X-ClientProxiedBy: CPBP307CA0014.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:2::8)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB488259:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5e5ae1bd-5687-47bd-a60f-838ecd8bcebf
request-id: c725a4ac-4309-4ec5-8d3e-08df5adf72d6
X-MS-Office365-Filtering-Correlation-Id: c725a4ac-4309-4ec5-8d3e-08df5adf72d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|7416014|1800799024|366016|23010399003|56012099006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261021123027099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	86CHG4+1gpuvxL6dhlQ0snGsZN0kkpsT4IWxeP5Q87tWeOPhoEWVbkzm23vP9lT2qA0ic1WJUzELJ53uxUgjcwNWk8/FVCOhY9NorD9y4GndENkivvEX2ujPBCJjHDzHJzLLbdmS1eDDh8MZmVOcNqwRARpseMBSEw0wKDL3udnNMWeoSMqkOKVcn+A7Nn8ezFpbYT1GIus6ywCNHgsG6aD16ibdcw+jX5eSN7/UrCxEjnHKRFyfZJNIyUWGln9SZx5E9zksWw/D/wG7DFM+FzMnSvZ/JO4jsQWeamfpfdsvHPpXNatbsdohEqY6vVNVQPFcehgaTicUctIS0RTA9AbT5O/8kTj5SE0IFxem6K/ZrKo0L5Yo+S6YCVz9xpI3oOPVLuMD/E0lTHnBTle89wn81rTTjEdkSfHwfMbSLEkLh/y/Fk5+ZGhyG2dcud/Yp+ZjXNWbijdap465N1kDEw4DKxrbAK3dU+YuMBzQVeeZgWg/yQUB5o4clKz4zNNv9ujSWV+VYWfBkuPucNi+ACfEk/9+NaIGUR4kye8fagABiVGy5rONEFDKxdA2vUh/dcsGwaa6rsajwe7BsvPUqdHCLZLYfcR7Y9733xBfyasEWlwIPJlkqLo00+5JxS66YCq5b0LRgGl53XX3yFjXJoa69yGD95nz2XWN5DqHHq4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(7416014)(1800799024)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Jh7vZJhM4xHetCTnkJXVcm0JHjFVapyUtAHKq1T8oI0T3KXDcpZkytAiJ70f?=
 =?us-ascii?Q?kaSOwIAdKEbZf24uSuU8FmX42EWM/ZNlm9+1leuyue1WI82zDyNsHkdh0bPj?=
 =?us-ascii?Q?Gwo4a02GBqHU2+p5M9lZAvA5//92FJp7B33dYaZWfsp24EfdG2+78lMYzmcB?=
 =?us-ascii?Q?u4LGos3UpQKVmI0EKNVwUtVnR0JIr/Um34V8SvVPuaSlwFdV6zLojzMCV+xM?=
 =?us-ascii?Q?jOUC1hipqcZuzXSNGgQqSNI80PrM5C5bvWuryEsdtCOXiegICNGSZUW7uhzg?=
 =?us-ascii?Q?9gCAb69PFUgY1ynoRIuhhq01FArVcKMid//D1sgshAxzRXxOqrOk2CO7JUy6?=
 =?us-ascii?Q?0GjQrsv30PLG3b8dXOjeX2tcas12rAfkOjJDwsXvQS5c8J5AMzLDk4Q+pfp4?=
 =?us-ascii?Q?+T+rR8NY4VUAzpEfFQJIMXeL+CGYV2/gfduP4HmPMBwXD5GjeJfj8XZwF/fc?=
 =?us-ascii?Q?wjmmYMOXGXd/BPeMr/eVV2ZzjTJmsWqWgpCOkK0LQXHAu/MKoIJFBHay4Uhz?=
 =?us-ascii?Q?ru2jWjkYb+hufv7TUpJSS7whdIldH0ogUb6Zbfn7cXGhNMOa62cZuqAFtw8t?=
 =?us-ascii?Q?YaD6E2K6MyTYfuTFFxYJep0D1qKyQUshxFQcVsm9q+Gx29lJabxHFdD1HoB2?=
 =?us-ascii?Q?OkH0TiqHpYV/G9XK/JfqAkKx73wquXSshQ9VTSTC03zbvZPmYrum27oB9cbI?=
 =?us-ascii?Q?65e6xJcRqi5cAoftLETgJS+VRDb+hf7D7GEMhMEa3yG/hKRvCwj86nP3ZTwK?=
 =?us-ascii?Q?9QF1MFEWNeeB0ICF8CIj/2PpzBiFGgAf0VA6yIx+Na3MmzMCaP8O6n8Y6zct?=
 =?us-ascii?Q?o0p5U05TpkyWqNnf7D/w2m/wOzMCbXyFFgAzpZWFuA6RtxRGv0qpq1uAxuX/?=
 =?us-ascii?Q?kcGfy+g3J/0kTvCKO8w8KZoQq8n4DHgx7uDiIUd8rgQuS00xFLCNVvmNBHxz?=
 =?us-ascii?Q?uDu8gDd2Zr0EaT1UlOMFUi2C9Zwb+bkSv6qBPeImepvZnFDQXCP4VChYOoyA?=
 =?us-ascii?Q?32Zex/ZSB9yJQGQATeq7mRsJMNq1viq7aFzGtY4aEWlAnNnCqBAiG7zJ1Vtu?=
 =?us-ascii?Q?gmry9YPL55+oZuhxAVvunfKru0OjSbjIyIRRJ5GdOXRoTnwpiIliXH55UOG5?=
 =?us-ascii?Q?nGpULfLZP+3zDBn64QVaUNVrQkx+7cFc4dsdaVHbegNsX6w5xZVDikdQu1WS?=
 =?us-ascii?Q?z9rk4GW+qg+34iKf4xU9PooWgdpCuXNmdiDtwnV6Wwoy83xdtbtxT4OHLOYC?=
 =?us-ascii?Q?d4lv9/OvdtMOJkGz8gKUtxnI6S5Ckkms7WmUXMj2TCi8nYst82CV7D4dspcM?=
 =?us-ascii?Q?AICp421ByAlX3g3pmH52RIYptebYEgJktsYOQHF67aZGCW63CTqEXCnswHQ/?=
 =?us-ascii?Q?rrIZ93JwlE4f72/+wPYXPp8ah3b3pEoACBBHv59sH1hdnQc6himbTR8bPLJ5?=
 =?us-ascii?Q?w9qoTqNpV23axC286w7Sb5l6SK+qH1ZURNqJVm4CeBwV+P1El7zxPDKz7uEE?=
 =?us-ascii?Q?K1nqnkpKgRq0VZwAfybFwcCbwZ53Z2uEH65mFOZgilG1SlAGaAisJmnVxcLZ?=
 =?us-ascii?Q?g75Pr4RXH5wYad4/W5wn2AmNIWPKudyEPsK//3pjkuJwrpKu+BjB2WBXWUsy?=
 =?us-ascii?Q?Z44O8SXBnEgAY8G+ME++I2Q04pXTGtH4nH7SAEFUmB6na5Qspufua5n1XT4g?=
 =?us-ascii?Q?/dvaHgepwP6dmG3kRQxRqbzWiORDN6ETH5x0rMTbTg1sydsw8L8CGdrCVW1o?=
 =?us-ascii?Q?Kc/R3cu/9UZrhb46Dfaavm0oPDLDWPUh8GA0TqmY6XcBDzjxWD+j?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c725a4ac-4309-4ec5-8d3e-08df5adf72d6
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:13:06.1578
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s9epNJ92Kftt5wbcKtRxugBeDYdOMT8+IswNzSO37Z0NWNe2igj2LkABrqjMv1OLOZAbl12sI+k74FAKzedJieq05VA3bJUD51ojg+QQbukFKePyGbdpSoQo7S7sCpdS
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB488259

On Mon, Dec 14, 2026 at 10:56:22PM +0100, Felix Marti wrote:
> Bus removal holds busdevs_lock while it unregisters the netdev:
>
>   mctp_i3c_notify_bus_remove()            /* takes busdevs_lock */
>     mctp_i3c_bus_remove()
>       mctp_unregister_netdev()
>         mctp_i3c_ndo_uninit()
>           mctp_i3c_bus_free()
>             kthread_stop(mbus->tx_thread)
>
> If the TX thread has just taken an skb, it calls mctp_i3c_lookup(),
> which waits for busdevs_lock. kthread_stop() then waits for the TX
> thread forever, and bus removal hangs. Module unload, which goes
> through mctp_i3c_bus_remove_all(), has the same problem.
>
> Since commit a7c01fa93aeb ("signal: break out of wait loops on
> kthread_stop()"), kthread_stop() makes signal_pending() true for the
> thread being stopped. Take busdevs_lock in mctp_i3c_lookup() with
> mutex_lock_interruptible() and return NULL when interrupted. The caller
> already drops the packet when the lookup fails, and the TX loop then
> sees kthread_should_stop() and exits.
>
> busdevs_lock is shared by all buses, so a TX thread can still wait
> while another bus is being added or removed. Cross-bus serialization
> and the locking around IBI draining are unchanged by this patch.
>
> A GitHub Copilot audit identified the deadlock. Reproduce in QEMU
> (ast2600-evb) with an out-of-tree module that registers a mock I3C
> controller and one MCTP endpoint. The following is abridged C:
>
> 	rtnl_lock();
> 	/* i3c_master_unregister(): bus removal takes busdevs_lock,
> 	 * then waits for RTNL in mctp_unregister_netdev()
> 	 */
> 	kthread_run(remove_fn, mc, "mctp-i3c-rm");
> 	msleep(200);
> 	/* the TX thread takes the skb and waits for busdevs_lock */
> 	dev_queue_xmit(skb);
> 	msleep(200);
> 	rtnl_unlock();
>
> Without this patch, the hung task detector reports the TX thread
> waiting for busdevs_lock and the remover waiting in kthread_stop().
> With it, the removal completes.
>
> Fixes: c8755b29b58e ("mctp i3c: MCTP I3C driver")
> Reviewed-by: Matt Johnston <matt@codeconstruct.com.au>
> Signed-off-by: Felix Marti <felixmarti@microsoft.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/net/mctp/mctp-i3c.c | 9 +++++++--
>  1 file changed, 7 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
> index f21ef8d82c30..f2ba4217c877 100644
> --- a/drivers/net/mctp/mctp-i3c.c
> +++ b/drivers/net/mctp/mctp-i3c.c
> @@ -344,13 +344,18 @@ static void mctp_i3c_remove(struct i3c_device *i3c)
>  	mutex_unlock(&busdevs_lock);
>  }
>
> -/* Returns the device for an address, with mi->lock held */
> +/* Returns the device for an address, with mi->lock held.
> + * Returns NULL if no device matches, or if kthread_stop() interrupts the
> + * wait for busdevs_lock. The bus removal path holds busdevs_lock while it
> + * stops this thread.
> + */
>  static struct mctp_i3c_device *
>  mctp_i3c_lookup(struct mctp_i3c_bus *mbus, u64 pid)
>  {
>  	struct mctp_i3c_device *mi = NULL, *ret = NULL;
>
> -	mutex_lock(&busdevs_lock);
> +	if (mutex_lock_interruptible(&busdevs_lock))
> +		return NULL;
>  	list_for_each_entry(mi, &mbus->devs, list)
>  		if (mi->pid == pid) {
>  			ret = mi;
>
> --
> Git-157)
>
