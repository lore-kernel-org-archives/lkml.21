Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868074;
	b=roMMEd2ucNKPcjMMRnndqtSKWV/+oDXSaWaT2gBwNRPcwxjXBm4UUmsi2ZCh+eVZ4LwT
	 ReFFCVVDAW4zZQZrNsbWX6gwT+fD+sryj8SRGJesZyixgrvr7Zp8oHazvi6cludAM1NPb
	 c3yUyZI+BkNpyltSBa6TWIlpLmy6iYP5lKj5r/3bH8aorexe0GLtWP47BXnNk0Man8wJW
	 NwQ/4AWHhTSX/y9CcDmhbEbthXkgUn3GQ30cso8TSQ86AhGS746QIfQv9vMY2TCou/ejV
	 bTYHLLHsUHF16IazwENKPdumQFh+Vpg0TFl5JrzV8rf4zIxdma2K+9Q3VkKFLbB0KPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
	b=apCj/dMWBqhgU/Ol3wpasFtm6faEn35u7V7t0tnvykizGmoPrZf+wPkPP+gNepMNmTV0
	 GkOd/lD/WSINldxXX1fZr2qKvVdil2sKL4vxt5hJSkPIjNmdxXcmrR5tIWTpUDoZk3Elf
	 jn/vbygAaS/RNslcpGWDFyQFhxEJ1NwT/WZSAA0Qn6X9FdK8zJH59opa3Gxp77jnvr3lN
	 FcwddRtF4o7D9bVLIprhLtKgCCilf5s6SxgXFQPFQqvIVg6gXMv/LNokgM3RJG4XZ435c
	 jXXhwH0Oma8LZkM/VMUYddu/5k1GJy86E05WFOhOc+0pv/t7gboPKxh3hHTFALl0Dlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ixmzwjuS;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DB4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05DB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ixmzwjuS
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-951589aea94so241941485a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797868073; x=1798472873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
        b=ixmzwjuS4elmesjTKDnH22/hfsI1dEzRSE8zoqUi/aumDNYxb/KByadLKNqfME+PY0
         l/CkUosNgE1/DVJosCl3mNxKxf96dOhQYQdJb23+lD11S1l3/ot2fNiNOzWYXgP/XGsx
         3yOnb3wE3CjqGpw+NIfPG8s2SBMiNJ2+jIkRwEiuln7oVWbrBHOM0w9Kamg9zFRdkSr5
         4hKamnoPUs6gvkaG2BVdGsunmLPLBV0E+xQvUW+f9DsFGA53rPRl/BTlNrMsgt/0WOqA
         Khi6z5W5d7ufbze1fje43YqkyEnHSyKgKwy+dVKRMMmWApCOS2kpau/9s64y2G2yHT0m
         Wkcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868073; x=1798472873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
        b=Lpi13CXEsyLQf3Fekok/GkpiDiRuaZgwY8XGPxXUM0s8sVlG8aHXHEt1c+3RbyyK2x
         5286r2BT2tfs4TFA4h1ABcmgpBzR70qbBVwaGcv9YiJh1ytgBVKaqO0rd7bWAhu4KsGE
         Y4yTdWzfV2OYtFmjkaiEcRlOw6KmEZlgmYW9HDuyK+94nMdORzSiHXOxODC8GpEK1Jc1
         ltRcsy4SzW0iX55OEjxak9TzNHTZQ8ZcPJjmkdNrwQIasCjrie/9Zm+hPsSkha+lq3FT
         0jEMGuTJA2+XvfG9uXDs2fLspPfKoLTX/nyJcCU+ycJXY3asILz59l8NyfksnM6qupFP
         ABuA==
X-Forwarded-Encrypted: i=1; AL+hErF2HWsepgPT3lfYBEKRQ22w2H5sMRy3S2bUCEdZ3CxfYhAaZxGZeJuaODi3fh5rC59Mbw+uTvanq4U5yug=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+WUl7V3FGZoCBoqoJu8DpkD6u3ZWoHeynWQKK1MiY2iU9z+01
	VsQS7YaGvhEjZ3rPkKV+AhGVtAwnFftDPyYj6pIpEQBq9mrVrMDmBKYnH38hXobUbqc=
X-Gm-Gg: AZFdTZeud0NNLg8yXeVOtAPJrjDMl49BOtchC3i6Pr35ND0RWHqo/CMGlWjjXc33Z+X
	GQ/lg0W5FABNUZ47DvYlInZPOrE7/xixt6kKX26C6fSNr8ucN4We1aEr5pPahbY+YycQwFxqwdp
	t8rLK4EipVZ+LeT5ZjsReuPLnjckRVP0vs1vqaGXke4hP+9fH+Jz9hIcJgvnjxZ1qEObKbHU0gD
	41eiSJPiZt9tgiTs8g9UEvpLJQhxMxPpeUBq8QN2rAqJ5RBOUFzLCopW1ZtUqgiy/TCjG42wDLH
	SLo2ZRCNDSrTYkCZTGcKgcPy8xNhB/5k4t2oOabYoVdgrb+UbDHMsR07VMjZw5tQUG/EI9a+0al
	5aJHmA82UPrTf332o46tMLOmbGVmzgA2AbGBJH5zvo6QYJCSv++eKn/yRIxTc3PvjX96TuEjPuc
	glknkZh2LSconhnrRxDBC8OwpOQ/HaiI319wrnhDdEW8XaW9Xt9jAN2++hNmBSYhZbbolxvI/+z
	nqgtUeRhQ3d6V71UltO0rfeBhnibXbxPsg9E2NiSgBE07IBut4vYGjoYbaSvxiDhGfQ5fVw+KkE
	ULmcveUKOPpaTQ1KdBV9F3WaihFahzz/hg19tISYBDClj6eWhsUeZ6Jc6mQqEG3SZ28fC9yEpJF
	9ni8N3buzGP5y0eg1nRYJexbCJqPdthE=
X-Received: by 2002:ac8:5dc7:0:b0:536:61d4:cc6d with SMTP id d75a77b69052e-5606a620b24mr123630941cf.53.1797868072905;
        Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a669940sm65125521cf.16.2026.12.21.07.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xffc7-00000000hHV-3nez;
	Mon, 21 Dec 2026 11:47:51 -0400
Date: Mon, 21 Dec 2026 11:47:51 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"T.J. Mercier" <tjmercier@google.com>, kernel-team@android.com,
	linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>,
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>,
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
Message-ID: <20261221154751.GB134039@ziepe.ca>
References: <20261217234536.2274583-1-cmllamas@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>

On Thu, Dec 17, 2026 at 11:45:36PM +0000, Carlos Llamas wrote:
> In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
> DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
> attribute flags. The DMA API expects the flags to match as explained in
> commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
> released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
> as well to silence any "device driver frees DMA memory with different
> attributes" warnings reported with CONFIG_DMA_API_DEBUG.
> 
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: Leon Romanovsky <leon@kernel.org>
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>
> ---
>  drivers/dma-buf/heaps/system_heap.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

I think other than debugging it has no effect..

Jason
