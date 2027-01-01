Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775573;
	b=4DJw3PvtzZqf10NKSQXnaB9Oo6Ko+tYwge5NTigqD0+eRw8hzBzqKcGTdCncXrWVTiXJ
	 re3ooMHXJVHaO/rBskS+h2G03I2HwEnttS0z3qU0Rjkx7EEB2kxhbM/M46Y5zBYNz/m3/
	 wqW26znCa+OChhwNDXRSCW/jMMr5rC2OUMRq6GlSlbG4/PdLTfbiUXe13dUmUkY0N+aJC
	 TNP4jV4MUXrowl528zMuVy8AMU5Dl1UHAMHRBXXoKXD/+Lz9D1ELHC8gYrC1uibL28muo
	 O/paFPrg+CFPl3DgyXr9SIF9k5u/C704RM74WGxM7b+IJjMqlk0PLYmhNjAYSfWs//g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775573;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=3DNAn3WVVD6NFn1gXBgov/3TdgBKuWTfnwotu8NMev8fglSGnVOR9Js/tfSQNQEbK3AU
	 R00uRjgB53lxJsRnNmkhZ+NyeRD/aizTlAD4FovbhpP+wiJaJsO56FDa0Oa8yCGULSQbW
	 arb9taXSu93/sa4oNMIr75SpmRzzmrLlFwdkRncOLhJ6saqGZnOhoXFZdNrRWvVZ5gNxh
	 H88hvt9aNf5bsICKjWEd/N+9ccXXmH6vMLDFA299kkXLOgjH0GFJawNVHkXm3fCw+whjT
	 aQ+qTmRBWIvx3N0lg2+DAQW7ohlgfIwFJBvTxnXsJJOGpRGjCLP1WiUbj1ZggwGgwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HxhbEZy4;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oHWFpEz9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADD0606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 03:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADD0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HxhbEZy4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=oHWFpEz9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798775571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
	b=HxhbEZy41/nC5bKp9pBLShZXVWZP00HEMZGVazC78L2dL2bxRJjzJADM3hkXPKisrLkfLh
	qjY7dv7/XEmsPHZv0+4Yvx6ucXZFY+9kGJA0VPaEBcTi7RpejwmQyHQOTXPVpvZoHKIfeN
	4w03JCiktPEwR7phLwLFML6YDFqZMT4=
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com
 [209.85.215.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-446-cyzFCYPjPXiocaS8TJPyqA-1; Fri, 1 Jan 2027 03:52:49 +0000
X-MC-Unique: cyzFCYPjPXiocaS8TJPyqA-1
X-Mimecast-MFC-AGG-ID: cyzFCYPjPXiocaS8TJPyqA_1798775568
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136b8dso5209776a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 19:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798775568; x=1799380368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
        b=oHWFpEz941PSxTmNK/1d5qj1QKggu15gyouSs8jKA2AvwX8bk7GN41DH3igv5QnWXq
         ZCo4jGs/nDJL6GH0OfoyPjDqP4UV3vSm8xEjQkvkopz3JGZ0eNW5+Ob3Dq5uzcPKXtmb
         U/9yMunfjkdQV/Our2E2H/I14X5yosvAA8fLI0/1iEr/Z7H6UY0eYZBEv23B7Yc9Kcsc
         43aud2P9o0bFygsOXyL3b62R1XeT+3VDDZVWUnzDPac4RyRGJItPPp9TivW4ql7dXwGI
         5YjYese2rgaXxcS+DWTUXCtXRmPyfgTnBzxKIhahdP/DHIOwU0Fv0nYD6aseD9ZLpkrW
         ey4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798775568; x=1799380368;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bzbNYPyN/yCeY43umoJbb0b0n4Xx0cRAprvCWkItC0=;
        b=EcAoSSYHvmIZuNSXez+hDLHXTwYl7j+CLOfnLr+rul0QtTvMwF13ey03vTOYshv8Xh
         4N1+Av08hdHDQWvG2C9+Rd7ODmpr2mnBKKIY7oBrlVL9F6WzW59bNWAyzX8dUwBoE3y0
         ZrPZdsYaCfuxhZfKKtDQkw7lHYmd/03vDZA6j9ELIDMOzXd/6x0FxEr35jE+LtE3XdUJ
         Rly8ZcwwdUzhZ8u5n0QNLCE01Na/BAg03B1jRXA7G/eEm5albE6ke3bhrkwD13+i+s51
         SLWyPsAn7Mx4WvornlrkHW8mTcQtHHt1gu8fAqcWbK9hAHG4+MmWBa3GeuDRmddsXoJi
         pRBA==
X-Forwarded-Encrypted: i=1; AL+hErH8ONNoUHrMKHGfYiviYZ6CzgeisAoLWSnpInjv3NZYhzDcfNfKPSDihY0nM2arDEPAE9P28rKhdD8XCK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjnygwDTQSOU5lja4y+VrUKwkzGZmgGO/dC2sK6Bf0pGOf0HBa
	bM51o5zlGAA6v6KM0faoQ2FnD6hFpbFgcjpAt7yHupTXjWSAR8zs+91PDIDKEsMRnZecMgVFkTU
	kEc8bPrrCJY69sJExP/pRCggaZY7d3lsz1fEm8Gt8PCnS60dJQCYBOD/figSkkdPEVA==
X-Gm-Gg: AZFdTZd+QukmadHx0X4zW4v9a2KoPEWEepeW0iTBF9WwpE+wvlYoAP7sRRBOgXKK6VU
	koGXOJLX+VHs8ral4cE5dYP88+L7rNY2j7HV4cPwESUpCd1vzutjgjHgLIOt17he73D17B/FADt
	5tGhAt10+Y6j08qgEJv1v8VU4YPDt7LV85GIxvcFxiHcNh+ikdOun1Q4HqG2Fd29eRz7cUzokuh
	7NpMLAH7SwgHuAP/T+F77B/045MB0Kks/8sQvzlxKUa74MvNXaUC3xrOcDcWBm2Oe/ZHMb0YZ/C
	Mepl+mljclz9oBi3TMASvQELgHn7nACWpQe5ETex8pK3pwDMPTYBUgUnMFgE+MNjk4mBkGelFiA
	dqBaPLpAj1ZYnpcExkmljLuouWA/MB5h3JaF14NAMFYX50aTdNYk8cmVurMb4qNa02+qUdVxBxt
	YA9PQyxQarPA/cKsaboGJsxFVil+Q6wpSnT3KHBCC5Kuoo3yS+mgeFMw==
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556690b3a.10.1798775568379;
        Thu, 31 Dec 2026 19:52:48 -0800 (PST)
X-Received: by 2002:a05:6a00:6c85:b0:8e0:cc88:c39e with SMTP id d2e1a72fcca58-8f274c64e52mr22556678b3a.10.1798775567964;
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Received: from ?IPV6:2401:4900:1cc5:c01a:a412:b717:4b37:5af0? ([2401:4900:1cc5:c01a:a412:b717:4b37:5af0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246273c8dsm27507499b3a.41.2026.12.31.19.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 19:52:47 -0800 (PST)
Message-ID: <b3f4cc42-1452-4025-84e2-ee3bcce59b6a@redhat.com>
Date: Fri, 1 Jan 2027 09:22:34 +0530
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
Subject: Re: [PATCH v2 3/3] of: kexec: remove stale kho properties even
 without kho support
To: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org,
 baoquan.he@linux.dev, pratyush@kernel.org, robh@kernel.org, rppt@kernel.org,
 saravanak@kernel.org
Cc: devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, liveupdate@lists.linux.dev
References: <20261230185325.3308678-1-tatashin@kernel.org>
 <20261230185325.3308678-4-tatashin@kernel.org>
Content-Language: en-US
From: Mukesh Pilaniya <mpilaniy@redhat.com>
In-Reply-To: <20261230185325.3308678-4-tatashin@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Pasha,

On 31/12/26 12:23 am, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>
> ---
>  drivers/of/kexec.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..e6ccc66df002 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
phys_addr_t fdt_mem/fdt_len/bootmem_arr/bootmem_len are now
unconditionally declared, but with CONFIG_KEXEC_HANDOVER=n the
function returns early after fdt_delprop() without using them.
This triggers -Wunused-variable and wastes stack previously
elided by #ifdef. Move declarations after the IS_ENABLED() check
or add __maybe_unused.

> @@ -271,6 +270,9 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER))
> +		return 0;
> +
>  	if (!image->kho.fdt || !image->kho.bootmem)
>  		return 0;
>  
> @@ -288,7 +290,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Regards,
Mukesh Pilaniya

