Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424322;
	b=UOOGd7wwkZOnxZBBvfU0ixL2Z2v7jkHCyVVPziFRPk5zPrDkgIYx6fjoN0t0x4pG/RP1
	 A8d66AiGwrjcYNpQ2+U2s7Gngx0meKTTiuByBgwkb0hELxmsUKnvg7JwNr945kSmrdKRe
	 f7F4K9XmnopJf2RL+xfv1IijjyijIWOpxlUCdE/Ij7EM5tdqThrW0QrcIrl9bon5VEWyg
	 nRhgcA+1PoUWT9O4VjZSYC1DWOqDqvGXvyHlHimtDcUA1H5PWMUVF4LGrV5iQJUN2kLFM
	 dgYpGQlyw4pbijihTMLgVWwU3kswvlUs753BaGCBUoig68v0KXvn+p3qjs/MTbW6hZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=;
	b=aqndj9uHXpVyfuYX1ubJcXLRnLS9PlAci0KHl2fXd5Ee3BZEwCJUpZCARkGxTXxi0uZX
	 gdZhwiRMRPDopucv4A+AC2bZr7wOFBDS80mFnWXnpHqk3YQEePPpHNixukQ534yZb62Tq
	 ENxAIq5x4r9qfAv/fEQTu2cRTjnCChDr0HOmUlkoUAyS0BpgPlYyPHHKa6Z/w3iwSuezC
	 XOpTlxoIeU+cH9ri20E383hS4St0ahQGHgsFsKaMxDnNgj4TeHs5CLCcJ6pivTbZZBmDu
	 ikRrGkGJ4J0fHMM6a0IGudQ9wWvXJggRb0SZ+PYCOokhJpb4SXkFXXjDZnaFsOu/3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmAX7xPc;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CCE606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmAX7xPc
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so17361065e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424320; x=1798029120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=;
        b=FmAX7xPccu5BIdTWDmJRwzPQo+zTGQjyv+gzOEU2jZ1/7TmwvY5KypfiFihbpyi1Ky
         s1pIFJQEbb4Xb9WODJnwdR4LL2adTYiyfSz3ZhKDu9EP0B8aXmqnikaYR8rC6rgJ95Am
         +NYQpPbQv6WdJLayzr7a1rW5p36TkRmGbL69qfJN8Ri2cSN206zcCMaL9PEgqZxBH9+O
         kC8bwY4Lmo6iHSkdd9ErtX+1sDG/GSCnx7e/9Q6HPpRA/+zv5YlmV9PpivfdEyZcehRn
         xR5+fyHgr6uLas/QohsTOWmcRWmxNQmR3EcHAQsU2CiByv8rQ+pKY/0dkchP+8P0K1In
         tHtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424320; x=1798029120;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXRex3BkVX0qe4b6bihTKd0NTmfkidYkGAjHnVwi9rU=;
        b=N4OIISvzTuDa7iqEX8QtpA8nL33qybmfAIVwMAbBBbqXHzNnSFso+QyG1NNBczriMp
         JAieKvz7axToxHkhMsNiPuG8JAL0FuWQQH7XSQeh/RDtOl1ioeFSAvI73ea642tWlNFP
         C2E+wL2NiStJ4hscUMTQ576bAWkbChkCMAp7mKE86I+PdpPOOyAxGLmJ+KmT02L9oH1Y
         D3DdBSKfb8/2FUN2hB2fUCnVeVdARfj6M5zQh2FKTgWMCkV5+NjT+kHdKQ8Qr1TaF3KZ
         zQxGzpf2F2DR8h2mZ4K/5JzXrUfsSy2e/b2khp0B/m6SWKVKdnl3JDv/WT84FP1iRBrW
         wRAA==
X-Forwarded-Encrypted: i=1; AL+hErH+58pZenGgQ8yxVB1PBqdfFF3p05oFiVEx5s4Lxa8xKxFwJ+a3UQQsg7L4E4xILiQyYLQa1iJkO1GzlLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQNE28TUZZWZJjR2L0HsY0oUea6MuyIIlKY6qlG2H2bs85HNyz
	CgR3POvkkURFpZabAQKeOnkWe4xQ6RkOg8ULFw+9CGpG2wklRx+8NfMo
X-Gm-Gg: AZFdTZf5r4gSGZUR2JhO5fMQzAfOvdVhmFiYoJ1xa2jkV+ctRTd6aJuq0sycrDZmuWO
	QrA7g3PIblwatc6oEItlqq/44+wUWbFfIeY+qsWSmgFgguXjemibq56gG9iaD5MXP2Ikr59rIgj
	DMyQKqcYVmSpuPfjTvtGruFXpvKjjVmN+YNnjxGd2xKjmcof69v0Zh6T8EX09SKhjgjfdm+cn9g
	he1ciXvjAfNh1SNN8YnmN0+GZjzz4XtPc+Jg1gccMrbGgj7U12x8ify/w/Xj59D0suIG64nfOCs
	tGMlInJ0MJcL1Y9xj+JPgpH9P1jp8DLLjcUoqZOrjLDeYXZM090zZaQQYhe4dqBBjBHcFQnXoMw
	9zfl5TAgnUJquexeocgSTecVK94TwO8/xPcfgCNpqeqsT37VxBhhkqhus/MEXtSEUvND5izDH4f
	CoS9res25XYgWStmVNKvFU4MvcBDXOc+nRezo0eFrU2IJ6eLpNiKAPw+wCOjgOJ7D/9vYAxjjq6
	LFyz4ouw6HJlxZXzuNxF9ja3rWshat8QRab9qFVEc8PRDfi8VSQsjSwV0cK79wYaOJCkrjm+YYs
	8OBgkOcid5PtECMVXW6GjcmZQD6S5T523o6Ynoqrr48yEUBYtxOVRPPb7Gz/6n+p9s8zS5mqt3f
	+AIoTANdbsUwWAaehpJNCGsCwUgjAX2nasspO9XKw8oItekfp+cdOfRy7+gsDXVHRjQPf90inIa
	JQOunyiPtEpSre7H7PwtyLnhIk
X-Received: by 2002:a05:600c:3e19:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bd936affb0mr39823975e9.7.1797424319855;
        Wed, 16 Dec 2026 04:31:59 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm204185855e9.15.2026.12.16.04.31.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:31:59 -0800 (PST)
Message-ID: <ad27bf2f-d89e-4114-8c6a-b70094aee243@gmail.com>
Date: Wed, 16 Dec 2026 12:31:48 +0000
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
Subject: Re: [PATCH] nvme-pci: validate dmabuf size and sg_table bounds in
 nvme_dma_buf_io_map()
To: Bilal Hashim <AeeSec@126.com>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org
References: <179610715173.42980.4278125034253504647@126.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <179610715173.42980.4278125034253504647@126.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 06:39, Bilal Hashim wrote:
> In nvme_dma_buf_io_map():
> 
> 1. ctx->dmabuf->size (size_t) is divided by NVME_CTRL_PAGE_SIZE and
>     stored into a 32-bit unsigned nr_entries without checking for zero or
>     overflow, and nvme_rq_setup_dmabuf_map() indexes the buffer via the
>     32-bit bio->bi_iter.bi_offset. Reject empty dma-bufs or dma-bufs
>     larger than UINT_MAX.
> 2. When populating map->dma_list[] from the scatter-gather table, there
>     is no bounds check against nr_entries. If the sg_table total DMA
>     length exceeds nr_entries * NVME_CTRL_PAGE_SIZE, map->dma_list[i++]
>     overflows the allocated buffer. Conversely, if the sg_table total DMA
>     length is smaller than nr_entries * NVME_CTRL_PAGE_SIZE, trailing
>     entries in map->dma_list[] remain uninitialized (kvmalloc_flex() does
>     not zero-initialize) and could be programmed as arbitrary NVMe DMA
>     addresses.

A bit of a late reply. The 32bit overflow is a bug, which can't be
triggered b/c block already rejects large dma-bufs, but it's bug
nevertheless, great to fix. As for the rest, 0-sized dma-bufs are not
a thing. And I can't see how the sg list can be larger or smaller
than the declared size, unless I miss something? Otherwise these checks
sound like warnings.


> Validate ctx->dmabuf->size before computing nr_entries, bounds-check
> each write into map->dma_list[], and verify that the entire dma_list was
> populated.
> 
> Found by manual code inspection.
> 
> Signed-off-by: Bilal Hashim <AeeSec@126.com>
> ---
>   drivers/nvme/host/pci-dmabuf.c | 16 ++++++++++++++--
>   1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/nvme/host/pci-dmabuf.c b/drivers/nvme/host/pci-dmabuf.c
> index 161e4ff..3bba66d 100644
> --- a/drivers/nvme/host/pci-dmabuf.c
> +++ b/drivers/nvme/host/pci-dmabuf.c
> @@ -22,20 +22,23 @@ static const struct dma_buf_attach_ops nvme_dmabuf_importer_ops = {
>   
>   static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
>   {
> -	unsigned nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
>   	struct nvme_dma_buf_io_ctx *nvme_ctx = ctx->dev_priv;
>   	struct dma_buf_attachment *attach = nvme_ctx->attach;
>   	unsigned long tmp, i = 0;
>   	struct nvme_dmabuf_map *map;
>   	struct scatterlist *sg;
>   	struct sg_table *sgt;
> +	unsigned int nr_entries;
>   	int ret;
>   
>   	dma_resv_assert_held(ctx->dmabuf->resv);
>   
> -	if (ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
> +	if (!ctx->dmabuf->size || ctx->dmabuf->size > UINT_MAX ||
> +	    ctx->dmabuf->size % NVME_CTRL_PAGE_SIZE)
>   		return ERR_PTR(-EINVAL);
>   
> +	nr_entries = ctx->dmabuf->size / NVME_CTRL_PAGE_SIZE;
> +
>   	map = kvmalloc_flex(*map, dma_list, nr_entries);
>   	if (!map)
>   		return ERR_PTR(-ENOMEM);
> @@ -58,12 +61,21 @@ static struct dma_buf_io_map *nvme_dma_buf_io_map(struct dma_buf_io_ctx *ctx)
>   			goto err;
>   		}
>   		while (sg_len) {
> +			if (i >= nr_entries) {
> +				ret = -EINVAL;
> +				goto err;
> +			}
>   			map->dma_list[i++] = dma_addr;
>   			dma_addr += NVME_CTRL_PAGE_SIZE;
>   			sg_len -= NVME_CTRL_PAGE_SIZE;
>   		}
>   	}
>   
> +	if (i != nr_entries) {
> +		ret = -EINVAL;
> +		goto err;
> +	}
> +
>   	ret = dma_buf_io_init_map(ctx, &map->base, sgt);
>   	if (ret)
>   		goto err;

-- 
Pavel Begunkov

