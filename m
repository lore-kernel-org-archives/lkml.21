Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233698;
	b=nuKI6Stevh14ywdrhz0jTo3sPZEJdRiI2kEK3PrnGoWBMnWEnI+Um9onHGqP2auIlWW2
	 ceAMDdIA8rCT51cJQe7EYNm4Cyji0aJIsttRhdrBs7MASREzY5W+KlDDblHA3gEfIgvvd
	 i7T8UivLaLvX/8YkhPSaGqtUfRPloFKuIWhXexguRdePRAqILYin77mUg4o7RSuHU4gU+
	 AI2q2UWvYe0KFWHvp6Oj3ciqd/pyGKbFIgkFPnuLCS5nyvzVIBT8f1f/TpkeL+ilmjQgW
	 BXUF7/Q4QY/vO1QyZJPfeloO09KUu21jP9TE5xZmfGZkCuqy4rJkd1+6kUTEXhuQx+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233698;
	h=DMARC-Filter:DKIM-Signature:References:Received:X-Original-From:
	 X-Lms-Return-Path:To:Cc:Content-Transfer-Encoding:Subject:
	 Content-Type:Mime-Version:Content-Language:User-Agent:In-Reply-To:
	 From:Date:Message-Id;
	bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
	b=4Ha0FoETSutsLWidKRDObtBuI4P97bb+ZiSAkst889uhpfK1j6I/0lVAlHNJsWS+DMDU
	 xInmVan6xL6BaooKLxxNjN3ZKA869UqIMpzfVCQ82IFh33O+ESIFP+U/+oD7Rd9yXvNuA
	 9HTq2FqW40kIBdx3jLbibXfkLP7CywAPFc9v7i05/DROFfwne8K3o+Mm6e7p9zMQJZAyL
	 ZbtFCEIbehj7Sdoa00J2cUnHyu0XeujlBG2x0VNJIgkqpAwPWdXFE6YnXDli/WmuxrVnL
	 iKfsK35yvtLuYK2QBREf8OUK0W9m0GtZz9kYO677jyO3uicFij9rEHhNropMnpNDYaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4DF606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E4DF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=w5ZPZKyQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1797233686; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Vb8Tub2BTrVOfyF8Li4qLBn5REzIOSpsvSc7Bah0cdU=;
 b=w5ZPZKyQSIKeEjkcn6IiTcatYoDn+9L6DbVhBwmRdyzpYmDQRknj0uPhKuwRF380E+6Mmi
 idXLczvf1eGKERH1Z9XcQJxgAakk+5pxrVJHu/wkxgsfyDAONfm93GKBz3wrUWwYgPfi0E
 4mgDUcFRhylDYBxDdP9Ao85sEtklrtaRZzFNBtz6dn/75fdWZoOEv/lsZKDNbb8MNQ56J+
 lM2DEHA/iuO/7jRNASbb6wkCF+GgqkzH4LtDK3/B98JBQcQDNIKndrWIRVJGy0VVo61sbc
 Fnz+BpUkJaFInGCD3F+R1ca2fh/BWroKKMuJk90GgO4sYEmPtw4vGHqD0wMPjA==
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
Received: from [172.16.155.39] ([120.234.49.250]) by smtp.feishu.cn with ESMTPS; Mon, 14 Dec 2026 15:34:42 +0800
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b1f9c14+1a110d+vger.kernel.org+yang.yicong@picoheart.com>
To: "Yunhui Cui" <cuiyunhui@bytedance.com>, <atish.patra@linux.dev>, 
	<anup@brainfault.org>, <will@kernel.org>, <mark.rutland@arm.com>, 
	<pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<alex@ghiti.fr>, <thecharlesjenkins@gmail.com>, 
	<linux-riscv@lists.infradead.org>, 
	<linux-arm-kernel@lists.infradead.org>, 
	<linux-perf-users@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Cc: <yang.yicong@picoheart.com>
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drivers/perf: riscv: Fix crash after PMU driver unbind/rebind
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Language: en-US
User-Agent: Mozilla Thunderbird
In-Reply-To: <20261210055041.60488-1-cuiyunhui@bytedance.com>
From: "Yicong Yang" <yang.yicong@picoheart.com>
Date: Mon, 14 Dec 2026 15:34:40 +0800
Message-Id: <bd7b1b20-b4e6-4ec8-971f-707ce374298c@picoheart.com>

On 2026/12/10 13:50, Yunhui Cui wrote:
> After unbinding the riscv-pmu-sbi driver and attempting to bind it again
> through sysfs, a subsequent perf_event_open() dereferences NULL in
> pmu_sbi_ctr_get_width().
> 
> The built-in driver initializes a single PMU at boot and has no remove
> callback. Unbinding therefore leaves the original PMU registered.
> Rebinding fails with -EEXIST, and the probe failure path frees and clears
> the global pmu_ctr_list still used by the original PMU.
> 
> CPU PMU drivers generally do not need manual binding or unbinding. Set
> suppress_bind_attrs to disable these sysfs interfaces.
> 
> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI PMU extension")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>

Acked-by: Yicong Yang <yang.yicong@picoheart.com>

> ---
>  drivers/perf/riscv_pmu_sbi.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> --- a/drivers/perf/riscv_pmu_sbi.c
> +++ b/drivers/perf/riscv_pmu_sbi.c
> @@ -1587,6 +1587,7 @@
>  	.probe		= pmu_sbi_device_probe,
>  	.driver		= {
>  		.name	= RISCV_PMU_SBI_PDEV_NAME,
> +		.suppress_bind_attrs = true,
>  	},
>  };
>  
> 
> _______________________________________________
> linux-riscv mailing list
> linux-riscv@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-riscv
