Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107189;
	b=2YBnpJCW5y1gffkbcbPqGynkUOHA+jlX3yk2fxb3gzre8yeyX6M9YNMvfjS3GNvDXyid
	 HErpmvtIusanStWiWPt1OjUTV2zBUDl9tyTwpHxW53N9SK5wPmL76Ktd7DMzxwyJXW7ST
	 POEegKHB9QrbWgp0vcn8Ibllkf0IKYKtSc/lCnPtOARF2/rMGX2B6eLVxK02+QhhQ2ETG
	 v3O2S9OumI+UO6IYEqADGOcjcJB1g2AIxmv/m34VglJgyO74oKQHc++WScXcayjvqqtlf
	 RwUh61WF6jRSSOqgr/XW7FS+xqTwKuP9wb9ON/hcBoHXX2Wb+pFceNTkH/A8JQeTufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
	b=4KnMrK17UtPCr/SMqQuE208sbuxY9qiPKyAfvlEnvtBVpVYgv5UFXhyn9XASdMh2GZ8Y
	 P5Qxl9l2qq3DAhBpSL81A78PS+v1BHs7UzAfuELhRFRsWigBfxqvk/u9sGTrh25SUGAiJ
	 /nhTXXrwQuSfdiHYbdH4FNY86mTpJzg/9aNV6TOCzc/2Izkp0vOCUynwgt4/Fwy73B4F5
	 fvDbcYJYiKdbjrExN/r4oaVPr1Aikm7IVXOyZWMuhv3GzqGQ0LreJUeFvevDC1W3h0Eiy
	 2z+Uz2Lgi1fZAUurXHGMcp1LkAPwSLX09HdDPczElOkhE0HjpvQ3ksQ8G/97h8VvVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="r5w8Okx/";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B304A606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B304A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r5w8Okx/
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so19720335e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:13:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798107187; x=1798711987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
        b=r5w8Okx/tSmUl9rh1O/fAAJlkbqQPSKFIhnTpDBC5FeEiJfsfCNq3mNzouSHO2R7wo
         1lgVcU+o3l6Geg9kMWV1YL/UsVYWd25THhv6b6CjBvKdYPCKyEiEnKvAUtOnoqZGOOrM
         zF7pvhxmDgaoL2tFL4FqofwS86LKsjyKGcWSCNOW43VR2tXFJd2d0Hq6bdFzzV4Z6rQc
         Yznd+Qzy3qyMzJq1Bz7/rdqIz/mc/qR+K/s/Dz2vbAiU6ZVjrfCrmE9lHvXQ3SxFMfz9
         X64ka5zNGSdAzuVpVPdtlkjNt/y0PBEDiPE+5i3zEMCP1sbp+MXm2WkBp66Gwd/yjKrT
         bpUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798107187; x=1798711987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQMXWsB3DWzn4I61ZsVoCCil7T84VsHtu5R6UIR7T/0=;
        b=jdp/HN/IJOwYUMUH8izqmGlgY8jqL0mbi0D5HYFzuQOFnqHWaBacPhnASHl3ueEcTE
         CfH6alFPCZrZVYYXk81yqcKsI+I7JxhOMdBwZbHJSctd4EjI0kki5jTshBYoYUUmvrUB
         QivH5WNg//XyrpUy8EMJ8aCaVguzr7E7N9XN1ZZBSxIPGeSZmjcdVBT6PgCUxxkXxuoy
         g4HDMF9eEB/e5RrTm692WzKQk9dFnKYQoCYH4Gs5YadC/66/sCAPoO3BE4yCCKQhglkX
         u4s760CE4ieWydcCXANQN7umAKOawNBwrZ33+D0KlV9jBmavs8jH59KdkrEXwqiFbX/A
         C31g==
X-Forwarded-Encrypted: i=1; AL+hErEkgZcU8x1NPJn8i7bF0I9sjv/J4kMNO8b4cKgn8fCUuC71H1Np+GsPfwl9kiCj277ND7MPXtISVHIoQLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uESNCzdbTfHoVMjuXTseP4Ajj+WCefu+/yp3dUDtYdP74nWm6nB
	M3MprH0UDFA0SvUvZwWUvH45XKE47+nwb+zHceUE30+4EH+EVDTbKlhYWHEvZ4ZTShM=
X-Gm-Gg: AZFdTZfw43h/mK/NtMo12ZCL/aFlvM9ceP4ZEfcUYvQeBJyBbrZrk+sweKAmZi542YH
	plDh69Pb2LamLG3xa657hjEee53w8MyQg8YuQzgcZTWW8YtBQsK+clBnc2//Gv7WkrbINGXAdGT
	IsLYsHr44aQrD3L6SJV2qwPJAGmAmVW9mVbcK0i7MHzA19IJGeU30Au0vyhRHabAVWKy+MU3Ruy
	CzJBEffOJ6cF1104hNPYGf2pb9NO6x+qdBWBmuDaY8wMHtUdCNEPVFsT5T8GxAn4nRMZcBylrUv
	TcefNfoVBEP/PfHslisSa5JvrJnLMIsGVxH1TA265s2/3g2cnYVlvTPKNdAu2bL7rzNgbrv9mcV
	ero5DcmsD3f2z0AGkAqAXEXdC59IlDPjyn1x+DAUu1hy74oRCRbAc1Ivbx+zh+V8GchjqsRq1Dt
	oBkq3hnVLRCygIfJbhuvhH6cyt3qjMNSnzA1T7eF1gqZKcRYWdVWF3lYu2TaD6mr8rOoBWHB50r
	S/qfiZq4lUERhAJMgtxSPzUHh7iUcmA/165odX11sLL2Pp9+O50PYFechVwqEv233T6ALZth2LE
	UloN3chvtQ4SjYR/hBjsDICs7abmX+M7UIdWHhKsOiYfCdul3ouMrik=
X-Received: by 2002:a05:600c:1d22:b0:4bd:ccd3:7281 with SMTP id 5b1f17b1804b1-4bdcf8d9ddfmr147998855e9.28.1798107186805;
        Thu, 24 Dec 2026 02:13:06 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm393190005e9.15.2026.12.24.02.13.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:13:06 -0800 (PST)
Message-ID: <f58d85a2-07a5-4ec6-b4c3-662c2e78fb60@linaro.org>
Date: Thu, 24 Dec 2026 10:13:04 +0000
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
Subject: Re: [PATCH] perf build: Allow NO_LIBZSTD=1 with shared libelf
To: Dmitrii Chervov <fary.ru@gmail.com>
Cc: peterz@infradead.org, mingo@redhat.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, leo.yan@arm.com, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, acme@kernel.org, namhyung@kernel.org
References: <20261222150821.2074925-1-fary.ru@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261222150821.2074925-1-fary.ru@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 22/12/2026 15:08, Dmitrii Chervov wrote:
> When libelf.so depends on libzstd, disabling trace
> compression in perf record causes the build to fail:

"perf.data compression" is probably clearer. "trace" implies CPU trace 
or ftrace which isn't compressed apart from just being in the file.

> 
>    $ make -C tools/perf NO_LIBZSTD=1
>    Error: libzstd is required by libelf, please do not set NO_LIBZSTD
> 
> With shared libelf, the dynamic linker loads
> libzstd as a dependency, so NO_LIBZSTD=1 is not
> an obstacle for the perf build
> 

What's your use case for this? Isn't this only an issue on a system that 
has a working libzstd, but then why not just build with it? It would 
help to put it in the commit message, even if it's just to fix a 
technicality.

> Keep the check for static build, where the linker
> needs libzstd to resolve references
> 
> Fixes: 44b44ffd5dce ("perf build: Minor improvement for linking libzstd")
> Signed-off-by: Dmitrii Chervov <fary.ru@gmail.com>
> ---
> My greeting to you upstream maintainers! This is my third kernel patch,
> and i am grateful for the reviews!
> 
>   tools/perf/Makefile.config | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
> index 78423b0dcc73..7eaee02f0f9c 100644
> --- a/tools/perf/Makefile.config
> +++ b/tools/perf/Makefile.config
> @@ -563,7 +563,9 @@ ifndef NO_LIBELF
>   
>     ifeq ($(feature-libelf-zstd), 1)
>       ifdef NO_LIBZSTD
> -      $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      ifneq ($(filter -static -static-pie --static --static-pie,$(LDFLAGS)),)
> +        $(error Error: libzstd is required by libelf, please do not set NO_LIBZSTD)
> +      endif
>       endif
>     endif
>   
> 
> base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165

