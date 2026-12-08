Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698765;
	b=rx96No03rrKF8Vxn/mhCagHXoQlrEd9WPGsbDR8x8HORM8OMiySFw7I2v/nItIjaEQCr
	 xf0lwhjOei5hEfulWjrsoctsN5j7wpPAFJA65UDkx3u31ed3eq8zOsjXa4SB+YJJN316s
	 rNIq8T6jbPoPuuNy9t4CGmv4u96tJdv9gbzWL3s5ETAwuYrSvzohO2rl7tS4o+hLJfRAS
	 2bnE8kBq6HnjFvTQsW6rhLcH/o62Q+EOYF/QFY+fPJR5U/UywDUZwinDVbx4wIkOeHFJW
	 kqFT27p7i/dUm3QMYtRGYFJmpcWHDFav4XU8eFS5C0r+nGyOoekEgzgyl1OwyvqiuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
	b=Ziy1+teadqOL9sIV9ybVayAEe3l/1QTXaR4fWQUdDYJaX6vd8x/NO3eMPUJeE20xERpW
	 LeHKqIOLVXg17QcMGq4EvT+ABvWlzqZ5rURzitZM4QNCH7UeFFJI/4gm6hO5FcA03pi2Y
	 H32SlNb9OuMoeo1u82IJLFs4THbxGzjAIXZgLDVG82VeWkslbCx7N/vrt1TRDo1/GSagP
	 p2aPo0vn9Eg2FJ7je6OqnuYzN9Xk5gXJk8OZVEjMGKPk9l0MsRXkHTI9nFMusyZI9Fijp
	 OdcyE3jhSOZbN10wsN6B7DC/p2vGC/ML4FZ/tWbAzMy+RafeJm4G27PtDG4oYZBSb8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zyg4u2;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE864606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE864606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7zyg4u2
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso876726a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796698764; x=1797303564; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=A7zyg4u2aImFgnT05MOn3tAO22tKrRBzfhCNZtLMrluXHWNB6Dpb4ggTOZG/kO6iRW
         WLKly7Q+yae3IrmDWkeCzFqgFW3/jnVabsfJ9gDzPHdd9WTNTFYVjPasvfRUYPuUcUYQ
         EQPrlVkOn7k0rAVlygq/eCWGOmusDu7KgmMr1qA39FyBYdbCb/fZ8w510anMhrUr/Lv3
         Yic/qlJbkbDGtQZ9asSuXEIn/rU/1zDhFWQmLnJ1DvfonY7NJHLp7cPO2AMyqabJhdAk
         M0+c3eZiYNiCumi4v9Iop8skkL/bsqLtXim48OopQJsrSCquEcompIm051Bklj7Csoql
         JAuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796698764; x=1797303564;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQ5MpR9ikb+7SSNeGy2pQwWspNoPilBHwDr3H34arik=;
        b=FjymcuKPQqHXwRE5wzMVqHFyBfNLM8iQUuomGx/r8TL+jXrhmwImmQTT9CVh6qFfMc
         0jca2+HO7ICzTMkAtlD+ZAFNCaY3lh5emO5EDyaYOZW6rwmEmK679p6Au1WKzGjimb6Y
         qvPvVg8klnk4nK25mlutjOfawbtPctu/wuuQC9tnrFDxl0rrnCTH7w01OSIKSARk/P0U
         8OY1hgRXTfqPj5YtAQC/m8fjtmjgHGrH+FKPiqHGZ4imKqOmAGHI5JhymnNBngwDNPDg
         ySHsm7UbRQ6ianxaZCI0XipsSRqSbMurJPL9WjBRUNAm5upDE6hGDFM6NJupoPZz3Gkc
         YJ2A==
X-Forwarded-Encrypted: i=1; AL+hErHKrISoWj7sV7KvkQ5HXtkvuP3a0oRzS0dErP+Vl0SXt32TeWE7810oaftDcS6rWR4KR84YQ+5OPpurxWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkFD8NBGXGM7G5ukdBUOfkT8FkcaPqG2JqSMst9kxakEn13v4C
	bo1GU2AvS1B+yC+vSE1w6FFGa2CCTpYnT8H8G90woXYUokXU+davwM66
X-Gm-Gg: AZFdTZf+zKB521q3hNbQCqH8sO9TVWHrioPxscVhAOYe2+uhOXdB0fwAeDgxwR8T9H2
	ozv4eehuvT/Aq9sOtnMBPBk/tdKSv4+j26dWBNJB0E6d/KhFzMjkJMXXUFY9ANbxWojikJsysDV
	ugVQwUPiTluPtUSpvYKP2a15Z+ZbLMFs2Z7aCH4QMcl0o5G/2JuOfMMwZAwwYK3rlBHeLhWYn2K
	ftTCUxUQpn4F8+3eLrSuvZA8+hiRMgE9lS/bCO3nEkDltY15k3VQF3Y/nxcCXKYv9Re7wRI583u
	PB/C2dnewMPE4LLFom0Tnr/8GYjW5Kk1XQejSEIlrzzZIAuq5ORX1irIv8OimgYNYNSoJ8ToXBK
	sburKTp4FeGUJspeduPaBYjbdhVGQp0Bn4b6VVa6eEi6IOqlYfdO6ooPNXmZnLmoB4wUAE3EefH
	+KNMmMqhy5SeICcbrgQy01qUdfYfGD0T5DA19/KbRXPWfaMyutlFfFtC/pS7c8RxJX+gTdYg7KS
	UHocIagl9AgT+PTEEeGTBLn/CJO/IqhOcG4POjWPfHfwTb8QUWc7Q3T2vlzpRzvceKz7D7lX6AY
	qlzXXZTj+kAXugfhmNBsB8VWVsP3CuqmtbM=
X-Received: by 2002:a17:90b:4c4d:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3b5e067c394mr11578076a91.60.1796698764040;
        Mon, 07 Dec 2026 18:59:24 -0800 (PST)
Received: from [10.125.112.22] ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8cc85sm1760609a91.4.2026.12.07.18.59.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 18:59:23 -0800 (PST)
Message-ID: <06f1d27a-3565-4a23-8178-febb0ad7ae98@gmail.com>
Date: Tue, 8 Dec 2026 10:59:10 +0800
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
Subject: Re: [PATCH v11 7/8] of: reserved_mem: mark /reserved-memory entries
 with MEMBLOCK_NODUMP
From: Wandun <chenwandun1@gmail.com>
To: robh@kernel.org, m.szyprowski@samsung.com
Cc: catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com,
 chenhuacai@kernel.org, kernel@xen0n.name, tglx@kernel.org, mingo@redhat.com,
 bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com,
 saravanak@kernel.org, akpm@linux-foundation.org, pasha.tatashin@soleen.com,
 pratyush@kernel.org, ruirui.yang@linux.dev, robin.murphy@arm.com,
 ruanjinjie@huawei.com, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
 kexec@lists.infradead.org, linux-mm@kvack.org, iommu@lists.linux.dev,
 pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
 baoquan.he@linux.dev, rppt@kernel.org
References: <20261208024932.2843062-1-chenwandun1@gmail.com>
 <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261208024932.2843062-8-chenwandun1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/8/26 10:49, Wandun Chen wrote:
> From: Wandun Chen <chenwandun@lixiang.com>
> 
> Mark non-dumpable reserved-memory regions with MEMBLOCK_NODUMP so
> kdump can omit them from the vmcore.
> 
> The marking is guarded by CONFIG_CRASH_DUMP and either CONFIG_KEXEC_FILE
> or CONFIG_CRASH_HOTPLUG, so kernels that do not build or update crash
> ELF headers do not pay the cost of splitting memblock.memory entries
> at NODUMP boundaries.
> 
> Mark the regions from an early initcall, after iomem resource
> registration, KASAN initialization, and arm64 pKVM setup have
> completed. This addresses the boot-time issues reported in [1].
> 
> The main reason to use early_initcall() instead of any other initcalls
> is that some drivers' initcalls (e.g. virtio_mem's) can trigger updates
> to memblock.memory that may race with fdt_mark_reserve_mem_nodump(),
> which does not take a lock. Therefore, run fdt_mark_reserve_mem_nodump()
> as early as possible in the initcall sequence.

Hi Rob, Marek,

This patch was reworked since the version you reviewed: the marking
now runs from an early_initcall instead of unflatten_device_tree().
I dropped your Reviewed-by and Acked-by accordingly, could you take
another look when you get a chance?


Thanks,
Wandun

> 
> Link: https://sashiko.dev/#/message/sashiko-outbox-238578%40kernel.org [1]
> Signed-off-by: Wandun Chen <chenwandun@lixiang.com>
> ---
>  drivers/of/of_reserved_mem.c | 29 +++++++++++++++++++++++++++++
>  1 file changed, 29 insertions(+)
> 
> diff --git a/drivers/of/of_reserved_mem.c b/drivers/of/of_reserved_mem.c
> index a5cd8c2fffc3..4c1ae270814e 100644
> --- a/drivers/of/of_reserved_mem.c
> +++ b/drivers/of/of_reserved_mem.c
> @@ -610,6 +610,35 @@ static void __init fdt_init_reserved_mem_node(unsigned long node, const char *un
>  	reserved_mem_count++;
>  }
>  
> +static int __init fdt_mark_reserve_mem_nodump(void)
> +{
> +	struct reserved_mem *rmem;
> +	int i;
> +
> +	if (!IS_ENABLED(CONFIG_CRASH_DUMP))
> +		return 0;
> +
> +	if (!IS_ENABLED(CONFIG_KEXEC_FILE) && !IS_ENABLED(CONFIG_CRASH_HOTPLUG))
> +		return 0;
> +
> +	if (reserved_mem_reserve_failed)
> +		return 0;
> +
> +	for (i = 0; i < reserved_mem_count; i++) {
> +		rmem = &reserved_mem[i];
> +		if (!rmem->size || rmem->dumpable)
> +			continue;
> +
> +		if (PFN_UP(rmem->base) >= PFN_DOWN(rmem->base + rmem->size))
> +			continue;
> +
> +		memblock_mark_nodump(rmem->base, rmem->size);
> +	}
> +
> +	return 0;
> +}
> +early_initcall(fdt_mark_reserve_mem_nodump);
> +
>  struct rmem_assigned_device {
>  	struct device *dev;
>  	struct reserved_mem *rmem;

