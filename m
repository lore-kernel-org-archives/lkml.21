Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299822;
	b=QWz2xVAJcc33XFcip2l9NQIxWjiAYTYmIqzz/nJtD8w4sECWANYR+LXW/r4hvhUVU10p
	 s83poVn1rRBmq5rwXcdSpP+re6l8mpZA2LivDp4meq2T0LDQljRzuggpqkZU732ej6F3k
	 uSWrFlMNK81io+vP4bMm+1m35WIfcOC4rM3AnXaV8KmMnPkOce9dtt+M+zdB5gMKemfvh
	 s0b96UvGFLWRCtbS4C77cG3j0t2IuangiooudestkAvLLsF3HadRyJS5EgkgeM93ilj0c
	 WfHirfaKGWiU0dvPHVUaH0dwTdpNqSkjADDQdS+EpVq2xs1nyA3A2lj0GzfKU0DeYKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
	b=TCppnv0QHGYPbePCVwX1YZmaKmbgiK+Uym1xd5YNbvGeU68lAz7kSTX6xrM8zNVZ3sqn
	 Sr/F05qSO92a91UnEu3XhOVmKVaucnESEDSwN58IvJTtPESedocWxXD/bKtjzcQ5Dmlzd
	 94z7DJdXP11kemj8/efU3Obi8mbG4d4PG6ws9PH02x5iN1i9AC3SlrBnejOZ3RghU6HJz
	 32+zhAE1k7Y0eTdwokNT2YuXR78nchW54KmWznqJlxIwHxnFQiy3RG0yy1nLlErVLStUp
	 N5wUxLdz6SprYZurudMH4ug/6T3CdPkYV0BoNgogIRaoyMrOVymU/T8fdKLU/FfDzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jsI/bttV";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F9C607A7E2
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F9C607A7E2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI/bttV
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10838754f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299820; x=1796904620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
        b=jsI/bttV6yinVJfcTMmvR5bejTcR+3SQniiVbteDDuwpp7Ks4ovGa5nQV+scI8sOc5
         Ohj8ua8xmtwN/jEytKUeictSXnk2aw7Kt1iYRj+3O3tc05f5hkU60bbx1Z1yQOreb5zn
         ur0ZGUEmqLxL9onUxi+d8Fet68WaV7Q7YQ7bdylJGmiaJiH4AmUXCujQ6Zxx9KUkraFt
         Dxz+HEuLqErnZl5MFoMSpyJxkOw1xCzaa0MkdSPifBjSbLLKkvxZqtrLmTysCYY6JwZ0
         im/s0HS+RB/g55k9eXEKOgNMbTNHrk5nCYumW+AN+0yEsDXvMkd7/yCtbuNDROJWrMh5
         qoTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299820; x=1796904620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
        b=ihiudkZNi+zRBEJk4sqhBMoChwiFYhAbK1VIaMYFTgJCE+vkyQvVZVcwbbgYo/h9xQ
         YhJaRcZbFNsOSZ6bbwtiUNLw+Q650bC591bGvQ9ICTkvtBX3oCRIZSlDsE8+5QD4L4yQ
         M48BUPGd5Ryslzxp5FZFnu+mFSHoCrm8p+6hydY4KQyK1sGgjNPfYcSGjnIResbdqhIf
         8r9hQAL7Bc6vI4CX5zV1DW1Anzf75ruGvL9E+Y1M19K9Lr9p6zrHNZ56tZVdgE5dlQln
         cQCZ9FdA50WAzWO4DznBClAKJ4idzRmP3NZXltlxF/n3GSl6jh2QLMsVyPNeg68UCrQq
         xozQ==
X-Forwarded-Encrypted: i=1; AL+hErHYdTI6dHkVI1uT3C0BgxLntGJYBx6SPE+d6Zf3KlnPpFtBSc1O45Ej+VjFYYhirCAN8vsxw+DAPLO+XoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EMsvt0YvZZMFN0LGYm61mt8cl5aZq0Bu3RyJg2+mwKQG//Q3q
	7OeWmvQyb7ngPyMpDw+ZsD1iryT6O+cYoypUn1mrt2gMuusa+lHmP1MjmHObGQ==
X-Gm-Gg: AZFdTZdNN2kVEM8OlgtDJ3SqivIZWpIpF3XzV2aWAQi/1Zuv0T31XJwmHagiISp8TW2
	xII5SgxQ5i6uY4F9gqvOzTn95VAE0IY2YTqnshOnb3F9qkTEss/UZ6vUsegVyBiXoxxOcmaUPzr
	K8DUk5FX4ml5e/GmEvgbtuVj7B8LzCyrUCLePAfvP0FFIWAOM1AudcuP2HszcpMSQ6vxgc/Ts06
	dAwCou7rGsSfcD8taO3AbgPCskJX+icamIuCWpVVoLxMdPCVzlPjNKDxcaYNwk+g/I4n0mdOAN6
	UcKk4+/tqQbl9iomCuWCoGwXHCXoepgzhKN2o9XsfcB29jcDPCZX9zPY2YqKQBDKAbk2XJZwYCh
	v0CW0GGSmKR7CE3HB2PSwIuFFuMMBFbH6VwEJcFgPZVr1GySS23ctpcIHSDogGtb3JIXEPtjU/b
	bbXbFTO1pXJlVrqJzc2iUfnb2vWU7P1f5+IlVNWCxlu7ugV253Vaj+NzgssPKo5ryx+iGy84DHt
	qN+0tFxPXYPUo8b618TjGzx44zBn01oWhUzVfF+jHP0sCTvoRJIU2JslH+UW8boXD5ioNH6+PZs
	qStC56kEI77jt4eihtHKaFegvo6QszTXHcGN/2g3jLS9GrEVWbZZqYWChacIZr719MRBTRP+O4A
	o6jf9kGJaZLkNxro79sswDFE0Y517BQ1r1Ost48fM0BPwlNf5dsgkIdsizGj6m/QPs18gnvqx7G
	QLwQZbmIMWMTjf0Dzpr8vTbqw=
X-Received: by 2002:a05:6000:1846:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4afe519cec9mr89000508f8f.6.1796299820460;
        Thu, 03 Dec 2026 04:10:20 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm80094640f8f.17.2026.12.03.04.10.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:10:19 -0800 (PST)
Message-ID: <fe5fc41e-60e0-4d3c-96c7-ff01151123ad@gmail.com>
Date: Thu, 3 Dec 2026 12:10:17 +0000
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
Subject: Re: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the
 target file
To: Diangang Li <diangangli@gmail.com>, axboe@kernel.dk
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 Diangang Li <lidiangang@bytedance.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 07:28, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> io_release_dmabuf() drops the target file before destroying the I/O
> context. If the final file release runs via delayed_fput_work, it can
> drop the importer's module reference before the ->unmap() and ->release()
> callbacks have completed.

Looks good. There is a discussion for 2/2, but I'd merge this
one first.

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>

> Release the context first so the target file pins the module throughout
> teardown.
> 
> Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
> Assisted-by: LLM
> Signed-off-by: Diangang Li <lidiangang@bytedance.com>
> ---
>   io_uring/dma-buf.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
> index 61825d59e384..255767cdb1ca 100644
> --- a/io_uring/dma-buf.c
> +++ b/io_uring/dma-buf.c
> @@ -4,8 +4,9 @@ static inline void io_release_dmabuf(void *priv)
>   {
>   	struct io_buf_dma *bd = priv;
>   
> -	fput(bd->target_file);
> +	/* the open target file keeps the importer's module loaded */
>   	dma_buf_io_ctx_release(bd->ctx);
> +	fput(bd->target_file);
>   	kfree(bd);
>   }
>   

-- 
Pavel Begunkov

