Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056126;
	b=Zr6K3yn5qpOpozpXmf8YJHqVbps2xUIuUb2/N/4mtd7SM5wa8xELtdjpqaAKS98FbpDM
	 lVpyPsrDuDNjC4RxaXiz8FTlgxL8pYoaygyqXBnNNF7crzdo7oeL66fcNwq/9lRz6V9pK
	 jRH8s7XwgsKl6t/NTYCUC+nR+xgUQv8m5GZlleoZiEVcqdXA/J6Bgd0Nbf6hrEGT7M6hJ
	 jm5hUpd8HcEfPGeAEpKV6x8d24ac5C/k116cPqroAQ8w5B0Uie12cR+N3x8gOA8KdaymN
	 xN6Z7bqz52F+VqCkiV3x9yHE1crHAxqVdn7IQgkqXxdP1mfaZP8fGUPtejIj1LxXCKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056126;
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
	bh=tblvRn1FBX716nvoHdbyF5bnMlhSUUCnqUSWkzrsQrQ=;
	b=y3rBmwSIfE5oAA7jn1jbuNT9rJlrrXLssLT+ukIwTXSymjxbLg/a6kWmhh5+2YEH0krB
	 81mY/XSvk67TyrSuL8FU5YNt4WOxqTdVyX0okkdKiVrYZP9IVVlrbpF+lYTsQkLbLUYzC
	 zWClnuSYTKmopS4CJLKzewIJU/1woaM1+w/PShT0nipzAnsojAs7M0kW9LUayTmmWprOw
	 2QE/J55tIy+6YGtH8bDhIAFW7ZEJDulj8O7ouC3XWB6v4+oTeowqozJBpUINRI4VUToR4
	 GyiCRBn7kPaV46d5Uj2NgUl2ZfZkVFMWKUz9RieLc1RviK4o2tmOGMnR2Rz7Ihhe/kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bHISCiPL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.2
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011002.outbound.protection.outlook.com [40.93.194.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904E7606A31C;
	Mon, 30 Nov 2026 16:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904E7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bHISCiPL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UuBYLjeMSjYctqVAhxwj2P5pHaCDfGlk+r8v4+1G2ME1pgVN9fyfVGqF96DO1ImvM/9PaktAiuaaWChmiE4cSTTNZrG43D1HDw+rke57zlzHxyDhkuKvnRjP95Xe8Cq9gB/48aQfAReIQNQHBHRf3IUXiSWPubV8iKWDXQYodNoyMx4eTpCqWgMIaN3bezuzjzhozdrMhVSJsP6EV8AUPzxh+WhF5Oty8SaaBMkvidGUcHbWiYOZkZ5v4EIg7JcF1JR+lvrMM7mpRV6YbJL6lB8rZGOvlLBtLqs2ZDHYJPqv/uBJJil3QF0NNCVj9Y4wYTDGCuT5dy5QvYPXDNZy9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tblvRn1FBX716nvoHdbyF5bnMlhSUUCnqUSWkzrsQrQ=;
 b=hlBO8VZyyN9fJ6AbR5gx8I4210I9crrlxtc5aguD3OYfn+bpzms8WIgN068GqBjWm9qoscD4JEVLYYmeOeVoMSaQQl0IE4YhtVeoK4yHmy8mSrvohnzX0nHFC7sEDmMJPPJw1hBYHFyNWOZiq/y8B9oweAsapgW9/NV+mIXLqqw7bT070fU/nfLwueR2Lq7M+a1HnWntRNl/tKSr9RwTxyuqw8XGr7HWv6KOB5QNyqNGH53udiYRndN56kqLuglqLACVBmFIdbPddVGdvPgo4sGfrl/5doQwTaY6WCz1z+e/c+XmOGF6D6cqt+zoIZi/ff67yPAZvYcOUstwS2yU3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tblvRn1FBX716nvoHdbyF5bnMlhSUUCnqUSWkzrsQrQ=;
 b=bHISCiPLng8SbcttrbOwa511SNAiYbCjRfmbdE2/YsbHsA+6g2J+Mv5BC7FyNuQYXZWJ8oBWE0h7yG59xzEmcsYuaHyg5M5N4FbqfnWPX3GubWDQM5/23nMaUJsPaOAQclBy4Gdradjq9yCAEJFQ7PjedKal03JAA6RaHEOwzpto7rEaok3f95i6061PIXTOiWvhL3GrOUk2S+Q2ZtdQalxhUz3svEpAtIkGQVJ7I/sKxRq5veRQiu3RPOZPXilvbQtzX/ssNE/d9Ucwpp1WArMQCkjAEYNy+cNC8ii5MkN9QN9bJohVTbG2Ki1tT9Zo65XKYu+T8EncuMCXB+YOuw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA1PR12MB161209.namprd12.prod.outlook.com
 (2603:10b6:208:5ac::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:28:42 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:28:42 +0000
Date: Mon, 30 Nov 2026 12:28:40 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Mark Brown <broonie@kernel.org>
Cc: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>,
	Arun Kumar Prakash <ArunKumar.Prakash@amd.com>,
	Leon Romanovsky <leon@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Willem de Bruijn <willemb@google.com>
Subject: Re: linux-next: manual merge of the net-next tree with the rdma tree
Message-ID: <20261130162840.GS114472@nvidia.com>
References: <aw2ZzMlBrkJvRd-G@sirena.org.uk>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw2ZzMlBrkJvRd-G@sirena.org.uk>
X-ClientProxiedBy: YT4P288CA0036.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d3::13) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA1PR12MB161209:EE_
X-MS-Office365-Filtering-Correlation-Id: bad41313-82e9-4fab-5aa6-08df4efeff34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021135927099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	f1IeCPZ1BY3BnlE8Sadwmbzd0p4cOPgyPI+nTT95fshAcROE/wJxWFxrbEXSD1mIh1W5csMWFcQqGOo5dCZnseS08FvyKFVDKCPHsgw+xDRst22bDPfiZxMceOIRbGjQI2SEXR8drcF4CJ7AoRcqWFNPShv1h+EcU0BsWoyJPVm78Jeo5KTww1Jzap1sTcZ+mVvltTa5AYu54vMnb/Ni/ZcRZWyIiJos5rRQJS83fozPQ6VCu3j6vgJN2QmNXX6LO2c/bxFKK0MH/7yGYR5Gin87CQiXWlD+2PTxumBc4kQJrhYQmmKo0qmQPXWkeD9o5r4fLEkrwSozXLr7dwADgNkPqqzvWf3DG2SHUFv6w6iWBppxiVYp7tp4NA6n+A2jZ0mcQV2mC3E2TMpUXj8sAqLwBmkkfkSc9yR1naNx/rxoTXUZSttdvNwqKOFaX1/P0N6yAglCip7ooCJ3rWob4xhXb3jn8YMLdecWD0ZyGUQLwGuFuTUmk6KD1hl7nKkGZF/rNpmKxqWV25WZ2ares54fGruwF9S5UbSwbi0f4wXrlKLPa1OEwnkJbLFPMNuOiso13p8ePl7naeXq/a4rCBf65tsK8d5/DGqNN65+sOn6KvDBYdLj7aCzdULWGz3A1X4DOHZHvL9EuqE2CBLW9iUosd/6BtvMYqMbuhd8bHU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021135927099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lQB8GQAKo5wsjif4o3P7ycHRon+8ZnS73oDJhvSDCAg5X3iH9A+xh/XwTUtm?=
 =?us-ascii?Q?wFQhzOMOMmqBpUcY/pmfwmngrcmXPTEVAxqPF46htVg1hZufkbHLOaIhwRfC?=
 =?us-ascii?Q?Aa8Bj5cfGC0SKRxc2OGCK/ApdflKwKK5gKBwNwMm60BHNVtPSQ+gUbjMoSgS?=
 =?us-ascii?Q?ATtTeVfQwCAIG2KCcCLFhcIlC/Wlmf4ZxW3eSnDH+erMKNg31X8S5gxXifnw?=
 =?us-ascii?Q?7c5VJXj8QEhtBpB0zD22elkLkIJdEq0Bq9fn3cWHraaReOANBA3SwNW+dQsg?=
 =?us-ascii?Q?GJdU3/pM2f6jqLF3eMLNdKi6lJyjtHUEQtcglPHG3+3ORMm127BRF4yIZh8J?=
 =?us-ascii?Q?AAG30y5+PvtTxIlYvi/XtERUoqzYP08vgkXewOsqf7iA6o7ev4Gk4P7p2T8J?=
 =?us-ascii?Q?bhIRCTS4uEvboThRJwsankS2qUY0gEjCwAy3THzbR8klDHgrDF1ruYkeJ6AC?=
 =?us-ascii?Q?ruLo6MLd/C2mDmeTDqQbq7Yg42XwfHY2AU11NUd3KVmK27TXY1HZM+mf9A4Q?=
 =?us-ascii?Q?qc2hstd3B0vdJXGapKRfcNU8RVW/cNlvnermyI60T1Zgog0tokhhE8pocb7w?=
 =?us-ascii?Q?P5m1+C0+yZpxck2IQGSRy7DaqramIbAPzrpZ6qZ+HI6cwT4tKxzArg+OOESo?=
 =?us-ascii?Q?CyZPpeI6pGWaTCmEYVZyvspZsaVRSs0Kr6k2LZN6MQo8+cW2NVmQF/fyA+Mj?=
 =?us-ascii?Q?2QsrLrFHNEuBJiLnTsM/y/EjaDcALP2myJkfHcHsa97A2JwvIpgRp+1BH/uT?=
 =?us-ascii?Q?IwfpIvZKTwTJ4T8u+TPmYsKJBSGBiA7bN+QKsKj/Y9ANKsYdifIGUfJiOmsE?=
 =?us-ascii?Q?E+5LpZzi8cf+s+MnUawIiQL2N28ENlVegn9hEwc9f/WTGpsoqe9EmwYGneRd?=
 =?us-ascii?Q?lcds5hbHu4VzwsylmlLSNwcI0YPDxxQKZg4SaeA+LJuF84sGppR1ZZx9PqWc?=
 =?us-ascii?Q?brMTYjxG5ZoKQ4qTU7QoNHsMKBNx8TqOKGdP3R862Y+fyL4D3mk63mRRh8Uk?=
 =?us-ascii?Q?kzogmZ4cV8y6y2LsSZaom8EKbDbk19vYoqX2S3u12gJcqP4IP+0YdeUh/utv?=
 =?us-ascii?Q?0UDGD7JV0ugVX77bh3hNHMuQexotZfD3qQ9IXthPd5RUidEutS1XkcqZIrz7?=
 =?us-ascii?Q?R/tTKdv0IxhkQTqEGVwPitW8xok+ZIxyXcJEPORIa8b+U/FhhpGeGCMtXFkb?=
 =?us-ascii?Q?RBIXlH2IgLQ7yzieI8gwc2KBXqZSSB6sbCadLHwMiH9hdBpIsOPHFp3JDwn/?=
 =?us-ascii?Q?SSOwaog+JUXN1ocTpMufR+BhOimGo5RBxjEeJR9EhmleBPvJMlatECAIbk+r?=
 =?us-ascii?Q?h5SF0scprESiZ2Wmg8uK/NBtWr1aibwECUuCIOmqc13zHxhPB53W+CLLt06t?=
 =?us-ascii?Q?QMPNgxzA+i8RRGSmWDsW+IauB2ViOZ7f3Zdnh4HIEkEfsC9BagGmvMMhbY1R?=
 =?us-ascii?Q?8GW9LGdP6xoM9kXSAbu1xKaFzmXH47RTnbflb9SgVThWKMSFcxZDXcTF1S2O?=
 =?us-ascii?Q?Eq8D0gPzfeYWAuT2ZLjsphyOhcInNUd0rl9ddmHS4lzRfwJfZLmvduu9AuNY?=
 =?us-ascii?Q?uXU4jmtZk6I94YBMgtHHNIMfXa4/7rC6WIGQ6Tr0hBCXmiUifdYbBRaAbH/6?=
 =?us-ascii?Q?oSISrxLekdoo/vLbFWphuwLds+BZklsC72xsLWoEJCj1lwmvFQE9qNNOgPWY?=
 =?us-ascii?Q?2JhuqAxriOqOJJIbpaQloDpYl+84FxL894fnNVxGqVecmD+A?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bad41313-82e9-4fab-5aa6-08df4efeff34
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:28:42.1620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: duXCAobzuujwAaZBxiCm+d+LDZQKY0I9K3/9uAEHoyYGoVBojR4bfFcKoHh6Q7g2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB161209

On Mon, Nov 30, 2026 at 03:44:12PM +0000, Mark Brown wrote:
> Hi all,
> 
> Today's linux-next merge of the net-next tree got a conflict in:
> 
>   drivers/infiniband/hw/ionic/ionic_admin.c
> 
> between commit:
> 
>   f3085f053e5e6 ("RDMA/ionic: Wait the device command timeout for admin queue commands")
> 
> from the rdma tree and commit:
> 
>   54b7ae13fea95 ("RDMA/ionic: Use the ionic command timeout for the admin queue")
> 
> from the net-next tree.
> 
> I fixed it up (see below) and can carry the fix as necessary. This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
> 
> diff --combined drivers/infiniband/hw/ionic/ionic_admin.c
> index 859893568538b,b463ad8b4e804..0000000000000
> --- a/drivers/infiniband/hw/ionic/ionic_admin.c
> +++ b/drivers/infiniband/hw/ionic/ionic_admin.c
> @@@ -18,8 -18,6 +18,6 @@@
>   #define IONIC_ADMIN_BUSY_RETRY_COUNT	2000
>   #define IONIC_ADMIN_BUSY_RETRY_MS	1
>   
> - /* admin queue will be considered failed if a command takes longer */
> - #define IONIC_ADMIN_TIMEOUT	(HZ * 5)
>   #define IONIC_ADMIN_WARN	(HZ / 8)

Hey AMD guys, what are you doing?

You sent a patch to net that removes this constant and a patch to rdma
that changes it? This is exactly the un-coordinated stuff that makes
Linus angry.

I think we should revert f3085f053e5e6 from the RDMA tree??

Jason
