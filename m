Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609988;
	b=H39BZ2RCr4qVFqc2wlonduBp78sh8k3Q1rL9+UD2/jizFS7zEyJHSztU2WLIz07q/vWE
	 rLoaisSHYjxtegPqAaXLPodCmOLNN1f4M/bDUGbT8y+aBHHhyaMZzEheCh3sE7gPpzVIT
	 wPyE3pna1yHca73qvg4zAEINJqL6L++iNcMyl9qc+hplOhArskl4Bu/ggW/cPSyOsx86Q
	 V1oQTwH36L6XpNr+VVb14niYr7cBP5WeuJs39AK2vvluKQr5nc+u18vDcb2NW5OA1ErAA
	 vJtpC5ibDRlhyrcvEHANIwNFOyrf6OEH9OKy5YAQcpUNqC1ITYALaPwE4hZGEAzZ16g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609988;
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
	bh=0dTDCwuPg5zATESPOfxHzCKcb5CLbTa7Gq0R5rDRmUw=;
	b=eT2UBG9PBJmHLRusXSel8YIRZjl4Ca/Hn0qNAmJdU58utSQspVCgM52NcmqfRPTwtbcc
	 qtLeW0nZqm0p/4hFsrvPnzfc5kKIEV329ywJKHV6m6MYbSViq9HppiokvZkktoFYYlDpD
	 0QEpbXSupOP/r5LUHLBr8fmtYWhq4LZ6/jmRZ5ZANxISRPZlvyCBYnxNbAz9l2JglkYbY
	 quOxXKa1HSq+WXqyOGXvlDbnugYmxWoIWGNe3ZiuRSosowv/wnQaP2NdwxU0OoYHvtYd0
	 tv/ks3ZZKjY2f2XObbasIJPEJz4JSin99cXubkYlFTjfKbjU4inRaAgmVAKnJOObdwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OqKVbl6T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.66
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011066.outbound.protection.outlook.com [52.101.65.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DCE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DCE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OqKVbl6T
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GFR6AayN2ONvSID1+StU1Gqn/dBfXNLcnPJavJXIId7ASzn93LPjwu/Bw9y7rEnpmhaylcvcwDRv0D0sFKNm5peJoD+DgbJC7XC88frBbXJB+M2eBN9g9GZ1P/rGmVH0kYeAmOz3uAJOEX2n9vChea+z+uL5DteeyzdOHRufVUjuemHD+cnntvFRk4vt+l9Vt5xD/F/ED334NMr3ihq9oo5lCQ5IZn1A1AdgdW+ZELqYsgCIdNNTx8ZN+XxIw7T6aZVUviFmohJ32YAH46tujqSHB45DySgcpYpwLl0yYWjn8fXAkCApapbnqYeVHAOBAxfFDQe8meXV/6BkDz2NMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0dTDCwuPg5zATESPOfxHzCKcb5CLbTa7Gq0R5rDRmUw=;
 b=DS6uI9IQC1tbzUtSdnUggsaCUWwpnvmthrGGa0R3cCt6KVE/8OLqQ2Lrul7EoJb5IsKjTpvo7HsVVVX/Vosws1hdeEFiu13vzH1fZZwRunI+4Rfl0GNsnWSQhG3gQrhAzzJZ/g/Du2czsLDSeol2JlP5GSVXwIl3qlolmqFXi80cIIzp1MxmAz9Pub390nO6F9uJSbeeXT3NNKtqsA5xI8lTTFrgz+hrS519im7pyl591oKl+IacTceOUvyI5UpO0DNsWspubhXgZJxRFD1bIimXBP7rrJwzrkpd2S5aa1tqsUP6UpkDGWjNCoCm58FLDK1YC/W4ZHVHG+mPibMypQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0dTDCwuPg5zATESPOfxHzCKcb5CLbTa7Gq0R5rDRmUw=;
 b=OqKVbl6TmTOkaw6egtcUrNeSg7oGElu7vmEWQn6zfv7USLTEo5I2uGjyyC+XzZBeB2ch7cumz9b1nymYn5Rmy0MvoomGqz/rJLhXK+Gr7AQn6TofI+tXDPKoqZbDBq87agbAEo4h/d2Cvqc+FISHOeCs7rNpl6HORBG16wQn0zfqsxBVTBExE/+Wz6rwbVa16sFHWeBFgpX82/INL2STU+B13MVciGrzVRULC2ngpT8KFYLNJmxGU8upuWcD8rX9Rltbpi14EgL/5rmmp27w7KD683X56ClsFV9bDWoXMMjhFYVMaxkXJ+HoP0CKCrLckruyU1ju8TYsgT4AieuXTA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAWPR04MB9816.eurprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 16:06:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:06:23 +0000
Date: Fri, 18 Dec 2026 11:06:17 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, lee@kernel.org, Frank.Li@nxp.com,
	lgirdwood@gmail.com, vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v24 01/11] i3c: master: Fix NULL cur_master dereferences
 in sysfs
Message-ID: <ayVZ-ZE4epyxQ6Ll@lizhi-Precision-Tower-5810>
References: <20261218065004.3915317-1-lakshay.piplani@nxp.com>
 <20261218065004.3915317-2-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065004.3915317-2-lakshay.piplani@nxp.com>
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAWPR04MB9816:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1164a881-e178-4dfb-afd7-511b0ef4f72a
request-id: c2570a85-f78f-4229-3a8f-08df5d20dcdc
X-MS-Office365-Filtering-Correlation-Id: c2570a85-f78f-4229-3a8f-08df5d20dcdc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|19092799006|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261009223027099003|56012099006|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	RMDFfC6P/4ZhsCTZjukFSGXTZpfoisf9+WpFYixVlLZuzbtHFdjJksh1LTmUI+rjCn0+75h4cinzCaQkvqrMchm50W8SVHmtCI+3gTkvEdmOLu0J/unD01CeP3Z9qwPEEP25b33y4DNmjxZXG0zJrur8h/EgLVSt3cLjK+xnqNjGUi9v9MlL4lXG/C9BP6S++Cgzt+ggthqdEKeza+ECZHgy6+W9GhGjI0Ue1ZBYY7g9nUXC2zEv+KuiyCPjy8HRfANYTWaxaTj6xfu9mL+9b74eT3A8R+Z7gcSXQTSgjypJhwNrlshhmfWRJeIMZaLP37Hrg7/QTmSecL1CW3aUHC65KI6vdadpFBVzsoAoF+Q55ZwhklvHiQE1aCsbsBKf+IL61CWSQ6THl3vThOC/nJotZs7u5CqY9ZPYm7ghw5uE6NXgYoPtQoJmfzU/pUDLweobBjl+iaWZ4KJs/qrRyTeCE0tep+0ERK2pD71+PghCXCkGW/oG9JNIqBMuIRGg8aLztHGghGD/D4bb0VEFMFOvxOelWaKAA4mS9oLrFTe/8EJSGpyp/EgN5fKegcshJupWt1JuurBm60OV1maCDmHLepB4Rl/wVf3khlp7W8I3lVGxgWnsZ2DYr+K7w021wk/rjr8BEQDlQq8CzwkwuzaHEzCOyzBf9ZH7pojpwNU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(19092799006)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261009223027099003)(56012099006)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tjcL8bO7Z5GBA2llum5G1LOQH5D5CxnUygwPNlxQjON3DY/p3ZU8sVrYZcqT?=
 =?us-ascii?Q?i63XTY7FBVoIe8drempmhTJBxuIPev5O+xs3yDL31nxWZWq1EQtLoivdA4RO?=
 =?us-ascii?Q?LjaGLoj8rRZ2xpABvrsIZrzKBWMjhOwqxnw+gtJxzIqU537WAVwNabm8eRIA?=
 =?us-ascii?Q?cxKEIcK6XBCTUdzsWIZcf0xfFSBKdlKPYu38JSKMw8YCy4DDqKf6Fd69f/gf?=
 =?us-ascii?Q?JzqSzcpOOYtrTln2aWJwfvjFm8mLLSMBRqfWjguSqvM+2C69XxzvWQgmKy93?=
 =?us-ascii?Q?tRbbLQvG/MIi0X2vdrdEFPBm2c0GcyqgLY1KFqZmklTPY166rSGsrwA9+X0+?=
 =?us-ascii?Q?wefffs51V19h+3J8xL0fB9tOyA0czItnI+uzwLlOKdPKaGDLop07xBECTxJv?=
 =?us-ascii?Q?Xm2Xh6IZAkEAN3Nsq5DY5AnxwKxsbTfuVT9EPTpDSHjBKpktfco4XrRy7aAw?=
 =?us-ascii?Q?YNx++RmPRg6x5OCjqZvI8N6Cj+0YNyV6ceV5iVPe56KB/2cBQzsD8SO+kBkC?=
 =?us-ascii?Q?Pt0JMnmLADvMjWixkRTV2/IK+9MOnDiB89/0mY+tqdpR8OBCS08hYBHfJU1C?=
 =?us-ascii?Q?oLWHzz599vhiEl1Cwkehtqphbw2d5wFz564UHG7YgMA4pV5iQkYN2VG4VkUa?=
 =?us-ascii?Q?J1/8hWRLNpUSwSwll8cnmR4J9kYh2Sxn46ZbQasrmWlJ7aIbpurD1q6a/Rm1?=
 =?us-ascii?Q?1+2H/BXeJvbKiSMTL6qCa+PLCTiAvuVWju+U/Kb4phoJ7AsjoGd3Nvq2/Y/H?=
 =?us-ascii?Q?cK6HfaefFXmXDCa8QsMfiF6di7gU73qlWuNli80QNm/bFtBzSNaKPa7cqPN3?=
 =?us-ascii?Q?14VR+XOSz4U5bkKiALRQyoiANMTEHZIpaLTx1X+SdwDx073yh/ELG5/XOZIf?=
 =?us-ascii?Q?qK1VAJht2Zc2A4kPb63ZiF9pxAA3jxSSGmjVLcKFf3kc8Fe/8C8GtCa0l3HN?=
 =?us-ascii?Q?5q3asN+qr406tzz/OwJoX4JrCDQO3RKiiapfalQ3h8fSKkKwpOrYByuyjueD?=
 =?us-ascii?Q?1fC51Dkf8hlabpdRh09NDtYgGkCw/+7FMKcUBaQ0atIYViVDk/gi5ynpQJEz?=
 =?us-ascii?Q?58nfgbIOVzMPH+1tp6E7SCvjTsluvlkRRNgbQy8Jolf6H5Xlr9Fq/CemW8pZ?=
 =?us-ascii?Q?aV8HG1ifEG/6VL4KRL5hkIC2cSpxNtXOrMr+NzWxa1zFeFgz7KcyM9Hopphu?=
 =?us-ascii?Q?G2oOiystf8IaUrmJlEU6sU00te3m2tkTl2JDAoiyBGTDFYQgOQRaS/7rY3kN?=
 =?us-ascii?Q?QRVSmK7Sd3RMx/8RvGzSTlk3PPAjjgxMZA6C9mydlUKB+rT2EbyinNR7v6Sq?=
 =?us-ascii?Q?bwNQcVMnZomuJ1vcnvlvYhKiQ8pWJk3oVZZnEBj2pX7p46cS5UuwhAMZhB0u?=
 =?us-ascii?Q?M7TuU2eh66BVGNfrEQ/p7AwXhck8YG7ZXTeaV4MWYDQi1KqJLiq7CQ60oP3o?=
 =?us-ascii?Q?8dXXi+bxKzT+1qOCuwK973gFEvuiiTGmz81jeY6ZhI/fd1ip2qFyrEGDuize?=
 =?us-ascii?Q?UXkJ0vM1naKfdT5g7WWixFufA6uN/9fT/wzrz/i2eKgNZO7scpjUsKNlmamd?=
 =?us-ascii?Q?99zFQToOQJ8QZ0zw39m+sBO0msQFOjtEH7D+KNk+gtobEw7lrUS7myNqTegQ?=
 =?us-ascii?Q?lhZhd0g+4xFy3nkKx6OzOJvlOz+O8YWTd/uZ+AqPIwerCdP4GGiv2rPlxOTW?=
 =?us-ascii?Q?uc9UUik9Uprmt/vzc6g3+hfDUHe9xO8M61dZDevAQSgt4Omzeo5ZdcQKIlRs?=
 =?us-ascii?Q?mBW4KaLjLc5lAd83D++fh7XuHVTG9wNz/u+JIcKTf5QXWaHuPa3Y?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c2570a85-f78f-4229-3a8f-08df5d20dcdc
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:06:23.7252
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2zuQokYvFJbyphDWuODfwRUpJ2tKvaUsjWbG50wmKmp+CPURFFvj5n1Bi1kHZMAXZA0NSIRbU0PmhCRLiPQB+vF4iDqb+3DECJsSND4oYuqa3aPbGGntgvPF6BB4EUBs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR04MB9816

On Fri, Dec 18, 2026 at 12:19:54PM +0530, Lakshay Piplani wrote:
> Virtual I3C controllers created by the hub framework do not initialize
> bus.cur_master. Reading the current_master or hotjoin sysfs attributes
> on these buses results in a NULL pointer dereference.
>
> Check cur_master under the existing bus lock and return -ENODEV when
> it is NULL. Preserve the existing behaviour when cur_master is valid.
>
> The hotjoin store callback already checks for a NULL cur_master.
>
> Fixes: b0cfe49a2e3b ("i3c: hub: Add support for the I3C interface in the I3C hub")
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i3c/master.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/i3c/master.c b/drivers/i3c/master.c
> index 9928c5dffb5b..38cabd832783 100644
> --- a/drivers/i3c/master.c
> +++ b/drivers/i3c/master.c
> @@ -626,8 +626,10 @@ static ssize_t current_master_show(struct device *dev,
>  	ssize_t ret;
>
>  	i3c_bus_normaluse_lock(i3cbus);
> -	ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id,
> -		      i3cbus->cur_master->info.pid);
> +	if (!i3cbus->cur_master)
> +		ret = -ENODEV;
> +	else
> +		ret = sysfs_emit(buf, "%d-%llx\n", i3cbus->id, i3cbus->cur_master->info.pid);
>  	i3c_bus_normaluse_unlock(i3cbus);
>
>  	return ret;
> @@ -770,7 +772,10 @@ static ssize_t hotjoin_show(struct device *dev, struct device_attribute *da, cha
>  	ssize_t ret;
>
>  	i3c_bus_normaluse_lock(i3cbus);
> -	ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
> +	if (!i3cbus->cur_master)
> +		ret = -ENODEV;
> +	else
> +		ret = sysfs_emit(buf, "%d\n", i3cbus->cur_master->common.master->hotjoin);
>  	i3c_bus_normaluse_unlock(i3cbus);
>
>  	return ret;
> --
> 2.25.1
>
