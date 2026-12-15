Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345756;
	b=mwwOraMD1jK3ZKIS9i/5wakv56NV7MIQDSA/oTgC02+ARyQBk/7VMgI5TKsw0B5bl6wH
	 S7/FYPPLZxocWkEvlEoCrg5kH90i86N9oks6vPUmzfvaTz4ptPzpQSfXoujzOzRi0stAs
	 W+Ltl5zCMHika9dve0oskZ1EyuIe0nlm5U5EMTWLRff1ZyJaLYZEfyg8mcDkiDtDoDhZn
	 QBORqGcDWqoVTVqN5yunr5bQ31vOb1eWWfZH2aKjpMtLjAaobJy4FVqbwSAsCErbsgEVB
	 5L9mqoH6xbDqufIJzl6OgyF/8FLdciNtWp8so+HxsqznFrH1mFSfW9kwSjA8dwCtMwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345756;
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
	bh=PS4QeBQ5gH/vrt0LbM+JynRgliYYcQ0zn0VjBUSf+/U=;
	b=Rv4iQDIxSdvL4xdKYbQ9LeP20R7B8gEMwRZnCE+iqRVBL9tF5RiVlGxPOZtkMN5C7xTa
	 kh6U7OK3/A2hc3CY7mmX4fVXYdpq6hHvdZyh9WtmGEEjngZZTqfSSf9o1NvSFFOUepgCN
	 RLdQ9cOCXjSv2eCkb5w5MP+wHyjlhm99s1yh3Uk8iljtxILCE+7/n6EZeSL0LEVQRrFnY
	 UmqcZKG+3crpp2cWCk0++yAx4lk53gE74TZ5K/lF0a8iYEGaWyope9z1po+cJKFCtF5+M
	 rHT05DTRA4KUN+ycyvpfcwEXRVHccpaNYgmnoajAMWLEJ1IAtvgfzSc2lR3wFRbacLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NaPMMJ6L;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.18
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013018.outbound.protection.outlook.com [40.107.159.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B8D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=NaPMMJ6L
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TWplq2Q4mzrtnU+LbPCnBsctjX51915ZznDZPBiqhNBLDa8dCUbrZb5rjT5AvYUlscd2+h18TGJkWT+EYW3w9+Jf2TqfbjpF7CCI1g+xSuDjxUVHJi7SBtpCxUWfjblwyDp+zULSOfQu5hWpZmpF/fi8zsv92CaANS0dd6/UWAFmKkEOtZCAtY5iTKjsJ1QM03BdX3UmGHO0ffMl9ewl5JYaZssyqLyUC3xzgrzYsmBZw4FJqT/8pEiM7hrnoY7qPRJiKt5lafFsgcKqDG839VzkS1qc7lL3q6Pi2pnlY3Twy41uAmNRJ8hZCV+Nb6sXp+WM92ZshXLVdUK0M32mJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PS4QeBQ5gH/vrt0LbM+JynRgliYYcQ0zn0VjBUSf+/U=;
 b=VdtKm4VjWeBJ/cKFL3sJPnAQ2E6upiMTSIPAongh8si0tHcSMlHXm0eMOPR1vp4o/bAC8f6vhtn25ubvZRdm59jktJzMOz/O8mJJSJhsXziGkjiZMHbGDSOF0pKFkxdkcSTkfigpniltcxgmBIq/Y2GOugkZXGmpsLfC+guBLg1knDZ0PUUROPkb8DGspB70u3vbhISo3IHzuAwYUFACcILzEMtvzcai5Z19ZVzxDvTK4oalpWi0BXg1PKeqpjalLzcUBth4mjEFpE0UfiiD/lIzJpCKdv8TDlw6Ibf7/HtXmeD6uljkkiXfVgWYo5b27PAUDAVikk+0DwWQOVXbsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PS4QeBQ5gH/vrt0LbM+JynRgliYYcQ0zn0VjBUSf+/U=;
 b=NaPMMJ6LqnfBG12tds5XetTItP1pZwgm6D27DcHimIQFs2MKL2yhcxleqW3K/E/nklPpuEY+oIz2iOe9UrW809i1iP/M/suwOwyfKdukPCaP6MVujWku019SOWR5e0siLsRwX9q2RELHaDW+/yQ+kXl75r3BNdHoN6qgeRhkT58Vg2a7KOtDovIAuoKJ4IdIaH8lxCoWRTk2fGr6SqO/I/300+7HS7VhWeHHPrC8xHbl0w1TOZ2S585g/2/KtFlc8i7n8ZWhcoLCPUcddIsKNP0laLzS4lqKnyRq0QDIfrWkjV7hNzUFL7ugrntcYblgX6qIJFvqOpqCvx1b+995JA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PA1PR04MB10293.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:42:31 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 14:42:31 +0000
Date: Tue, 15 Dec 2026 09:42:25 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Anatolij Gustschin <agust@denx.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Frank Li <Frank.Li@nxp.com>,
	"open list:LINUX FOR POWERPC EMBEDDED MPC5XXX" <linuxppc-dev@lists.ozlabs.org>,
	open list <linux-kernel@vger.kernel.org>
Cc: imx@lists.linux.dev
Subject: Re: [PATCH 1/1] powerpc/512x: use dmaengine_desc_set_callback()
Message-ID: <ayFR0b_jMOdIXUCi@lizhi-Precision-Tower-5810>
References: <20261102162614.3797495-1-Frank.Li@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261102162614.3797495-1-Frank.Li@oss.nxp.com>
X-ClientProxiedBy: CPCP307CA0006.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::8)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PA1PR04MB10293:EE_
X-MS-PublicTrafficType: Email
client-request-id: efac4aff-21d2-48cd-a5fd-b4f8b6afec58
request-id: 7e77e25b-f605-4240-0499-08df5ab9a664
X-MS-Office365-Filtering-Correlation-Id: 7e77e25b-f605-4240-0499-08df5ab9a664
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|19092799006|23010399003|1800799024|56012099006|11063799006|261009223027099003|921020|18002099003|22082099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PGXmg0VPcajIOCO4BaT+t7HOXw65Jpcab67a2b2CW3ZCT39BYSGEsNLl/qhcmdZO1y1ERZCetzcG6UD0uTHWLTXMsXEcybdwhQ0Se9W3t/DLHFye06R6++BAvEY3jUQ8RncNSGvg5spTlVvoewcrrCUD+gNnn/HGNQgr3YPf2Qyw/ycp9wXHEOVp/rzw6Wbzp6VJsZjoh7nPI+9UH4wOqCmKWlGyHJkO5AuFfiVdHAuNKS62eXE1g32Q3PWpiuDCzjza0kn42+AhjF7ap5588YLtJTXUsrgjkciOdHi6xpKOpR4lIs/5pextR3fBxtOAECglJiXEpUSQ8UfyF9U9h9CUaityDUzuiIUrvhlBvJeUO8Dc9UL5IDJ/FvdbKmpSRYLnXxEReFbtc/PLjcVkCwALHGy74L3Rs0iOHS79Gkw/0pg7EcRz7mw/QPG6D4zCfTVoQDLr5+SNPaT9Fa6ezcRb0F+66SN/0t0LyctfOWf8yW21On3B2LSF1wNC5iwHx+7Yl3Zlq0LlatOY1HHlSApP4KL8Rt+YFVfVkSYofmLOxxh/8IsnSNHVGb5pN4aVSRjqe/kj5Jfge1nSuB6Ca9fE+Y21iUzlidaYhBMsSIroym1NXx76VGFNM/WJSdxbBqacbOfStLnSNd3ihVGZwZ5JuwME8qeu885VKPU9i8aRUfJjNlIWY7IAFPENgwhuZaSxBZbTqIOfru4qM7AZzw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(19092799006)(23010399003)(1800799024)(56012099006)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9fsqxCgr+i947/IWY4CguThSxV57WTaH+0lB6VVkPteSrIZV/EgMSDfI4HCB?=
 =?us-ascii?Q?YQvX1ZE8CPjvM9qGbxRmk+cVjlJ7frTv/IXe34ADAEGPwuB9Hp1sg1SDxZt9?=
 =?us-ascii?Q?j40n2KaWOTerhsm5sHyC9cCPOVt9VxPiKXnXVhff1f31CSg7MAIYgg5UgKNK?=
 =?us-ascii?Q?yzFPIaaQHYcMI5GyiNCWn0RkCeGpnKf6rlR+Fk2Sobjhi/kCpVv+nsNiSLJ5?=
 =?us-ascii?Q?nglKQ4TKn1GreGkOVeWzLvnw4f5yJhCzDRNL1d91b4pD4L/8IcSi475jjONL?=
 =?us-ascii?Q?35tYZzxP8JVS3V17BbG0fKA4IvMuGBSduOIjFjLkFdtOO6168noKefrVW/Xt?=
 =?us-ascii?Q?AiH1QWBpvPtebLEaZsSKBV5jhRSBsR1on6ZJkufg8+0/rrUsRMYg8K4PxhCT?=
 =?us-ascii?Q?NRL+T0pF+gRbXGz5J1JNZSDM3OE7JuY8qL5Om4G7Jjmkft17iKVhZ98CeU2I?=
 =?us-ascii?Q?8G/cWi6twCz8UubxLkrGRfw8t+M/ijKo1BgwtRFZF+XnwO2pANEUaMzT4oQ9?=
 =?us-ascii?Q?aKEfJ8mUmlIuspeaLJ5/RoqWXta5u2W8Z3WenkWQcSXV3H5CjbWxlSEym5Gq?=
 =?us-ascii?Q?m7ob2DaGx8NsQZqvatz3lmOEjf8KYkwY3tlqzYnE7qoi1npYtzhgCQRhNb2j?=
 =?us-ascii?Q?g1RMhG6oRP5ei1Og/uudnCxJd2TN9XkzLGu7GYZyUzhT4KHUKwSXxftSQiMU?=
 =?us-ascii?Q?tICxi9ciGRfKThlQA+K4MzE1RzqOpTS/yLbbH0cX1xW2qOKHPqARyZTZESuv?=
 =?us-ascii?Q?CTkvRQTGi5eufCG4j9nZWK45w5zlstTKBbu/IVw1ccg6aWvbeS4VK+RL8u33?=
 =?us-ascii?Q?IqaTEkhMoITu21O342ei8EoeyU/8Ovm7k8hIjdmS7OEHwmt+cVr1ONFGU0lm?=
 =?us-ascii?Q?ltwJJsMe57GPNNIoOw+3E6u13WIEsNTZ00iVqYo++FZhpygkEttW+ET9GCqu?=
 =?us-ascii?Q?5K6QCiDMSpnLDgg2w3isLZJidXRJjmniNeVMF6643J655Xzb54FgPg26ZI1L?=
 =?us-ascii?Q?sKJ1S3rab0QOSRRUnvLkAJaFDdiCMOgdKUoUIcbkco+fKAg1+ghfWpJ5ImVy?=
 =?us-ascii?Q?yE99G6nVB9q4yqbZU7MQQzjfcL467qEzw3yqX6xpUvuhWJWNMDX4q6UfZVfB?=
 =?us-ascii?Q?qe2wvQN2tG42mfT0+CF/h5ZFBsZ9rW5LJRgBO5o+aDAlmmKgQeforcNi5VJa?=
 =?us-ascii?Q?dqUctSHpj+rJGUqC1JPI01UH2sOWuMtcNIZD9UngchM7j2R1Xx7KvyjDL1YU?=
 =?us-ascii?Q?p3YkGgVA9wv2jTdlVXNz4NTJRwme0fIUFse2Dcz068HGaVO7tvkRH1P+upPr?=
 =?us-ascii?Q?BV0mGJScZlnjm0KeNsXSUWwJx6ALD3elW5bA7BZjRDeUzBnDwE4FuMybWgHw?=
 =?us-ascii?Q?/1H4esk/ibIS6vkZGFbQRaSGT72sH5mOSY2E1SAhDTIJ7MQuHVubcmZ/1198?=
 =?us-ascii?Q?UJJ5ycgPNsdre2KyQ4YryOvyykP58cF6Ggz8HjEpdf6X2gkcnPHxXdysszVH?=
 =?us-ascii?Q?UPRe28hcZ9KY3gKAqxWkXliEcMnWam+++EZWhQV5Z1ae7XANilRdDzd0PPZV?=
 =?us-ascii?Q?vjhsKZpEJGPUoUxWK5gvl+VM6wFk9rBZ8/NQjKH9/6Avs0QzF7TN5EjgNVtY?=
 =?us-ascii?Q?QuwGdK7OPg+N8qrXtrAc1aJ9yHF8f/BUSGm9lKxXDywrIeycq72wGHFGME1K?=
 =?us-ascii?Q?qNT0vWO0RxBFR3SisjXssh+WHkvWWNV3hzNk74tXrhTfRVAzIzyGn6e8lSrw?=
 =?us-ascii?Q?mEQb5LL+dhk4ufpi2Q6TN8QbClsC9g/DVuEQNCheyDn0oBp9Gq2Q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e77e25b-f605-4240-0499-08df5ab9a664
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:42:31.7854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yMSu7kyDQnktD/aYmJZR7GAwP3yjeV4K0myzNru7udspqaHc0V6rICaUe4x6xx27KpWFTPshez+jyUE6ZPaLHnHrXxf2NaZu3LzVrqVMfHV3rjtbT7ZwOHBfWnbcbWo/
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA1PR04MB10293

On Mon, Nov 02, 2026 at 11:26:12AM -0500, Frank.Li@oss.nxp.com wrote:
> From: Frank Li <Frank.Li@nxp.com>
>
> Replace open-coded assignments to callback and callback_param fields
> of struct dma_async_tx_descriptor with a call to the
> dmaengine_desc_set_callback() helper.
>
> No functional change intended. Prepare make to struct
> dma_async_tx_descriptor private to the DMA engine.
>
> Signed-off-by: Frank Li <Frank.Li@nxp.com>
> ---

Anyone take care this patch?

Frank

>  arch/powerpc/platforms/512x/mpc512x_lpbfifo.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c b/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> index f251e0f682620..0c1a4599e8aa3 100644
> --- a/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> +++ b/arch/powerpc/platforms/512x/mpc512x_lpbfifo.c
> @@ -260,8 +260,7 @@ static int mpc512x_lpbfifo_kick(void)
>  		ret = -ENOSPC;
>  		goto err_dma_prep;
>  	}
> -	dma_tx->callback = mpc512x_lpbfifo_callback;
> -	dma_tx->callback_param = NULL;
> +	dmaengine_desc_set_callback(dma_tx, mpc512x_lpbfifo_callback, NULL, NULL);
>
>  	/* 3. Prepare FIFO */
>  	out_be32(&lpbfifo.regs->enable,
> --
> 2.43.0
>
