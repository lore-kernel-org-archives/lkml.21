Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502578;
	b=ztTkd+yy33KOuIHIve+S9tx4Mbtw/A9vcFXyvuIkSQht6LagymtnuhBQLnWaUS7iBrpT
	 s2WBWKWOzCswcgYfNSPxM5UEYscI50UZKodFzmzenqitvgYa3/zoDx4zHD5ypW8qIz2NP
	 GmIhSkRgH7T6ujzb9nd0WgQd/S/PwJnG+e/7pMKA6o4iexq3fCIWq1krb9bN/M2I4YiVU
	 M/ESPRjd2slPPPfYcDwvrhyDqBdlX42QwYyFvktitototUNEk9hNL7slynitiSE35SlNz
	 g92MHdf3owgUXTmgSiUQqX1aenvBvpNZYQa1A9zjpNy5A89Fm1Vi9E1gpgcAmr1GgLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
	b=zkrJzLmR16QfQiN72lyT6DADxCptc3m6TKsVnjLZyydElE4sGUowCyoKVoFX2yBOWFKW
	 GqNv5mn6qRrZlTKvq/jv69J+fSkbqYPWPtjjm7Rao7Y4QgZKx24rh7EkwT5s9E7kN5/LQ
	 z4CBE81LPd/khGxTc2lut+6k+r94I9uNW8KBOjvMT3VXVaVq8IV74E+FNQZePH5vxtzL1
	 5+mhP5NOD5FqvEn0amZyLkchLjYRoggTb9bfZ+DjsoJVofdj3Itr2OpVwhJeGTKZuKE9S
	 NHB3ynw28PmJTnQcZ9wiLdQfIYCNuOPsX1sb41UVUNPZ7AAVf8IGGj5abKKHicMHP+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fllPrTmq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA23606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA23606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fllPrTmq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3495625e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797502576; x=1798107376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=fllPrTmqQaVERxvwPSsNHn6EerXnaNpS0D9XvmZsDwEt5i6Ha3il5VkuzL1xEFp4Wj
         FrrCo5RImWb5TSBbyR8WKDSRcFgk3EDkDQSjoVgRaOBIzTxMPnes+tx+0CEV7NlNw6Hj
         PuzDRJ4N1pl7MDqTrTS0ElHHHFYbVavwKA5jiCTiSGsizs89+Hpt2ThMHMwl+nn8US0r
         3b6dj/w8rWVeCqgFGizL1jBLYjQQ7ZhpP762RNaNtDFFUfoyKh2iwbTM/kf97sXeDKlW
         73dGgn1Gyj9Z91JjjViYiXRddG7L1+4dlwoCd/iLdnnS9AT9SB+NxM7u7Po17oQnm6f9
         q51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502576; x=1798107376;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPaSYpPhrC/WNRR4C0mPk4HVnyVxA6C9ronbnxUTaCM=;
        b=FhIXqtaWajiMBNGYnrBjfMUqm24DjRyDD9gEDhvQs+6RaXL/U9kpWKV3Pr3PJ2NRAr
         EbihK+zSXkTEV/cQ5qjtzQ7aLW0vA7nOe0h7uByjrfhJGim+NAxZwG64NgPo6ScqjqEW
         MlQ4GjUArMPoiC/OyButFmQ8VVO98kPE2JQdxt+CqKt6opsU7+/sHSn8I8ZCoLw4EdEs
         KaqNoIHzVXwRi3zDe5wAjNsg9GCRmtLP9H6aztFCT1MgKV3POJ/eJ/hfEFTn0wK3xjnA
         Wfpq/vpX7IbSe5J3QDhkCUtKSPuChcRfUHdEF4zi+4Tqz6fHhRB9Jp3tmiKUnQ2kX6E8
         b94w==
X-Forwarded-Encrypted: i=1; AL+hErGipwu+qjsLWzcpljj+FGIB7q+Dl7DdZYLeyFRw0r9S/TEVDRSUchGifHmsy8c6s2ao2UdVFDImYRjblKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKxfkiwRTiolkPxV5JexIk4yn3w2KnIgcUNbtyuKS/2A79OH4h
	/HrliMCfr+/SY/mv22W9OFhG5tbUmXVAruirgD0kv/X2sHDHVY5RIbjLQq34BMAj8Hh+Pf+sbAk
	SZv8CIeo3/w==
X-Gm-Gg: AZFdTZcYbvnLnxOXbOGZOIO2CIf1HqaA9twNUJ0UX3xe2SpDDH8I6f/rbv66LgMSpls
	6W739Bfms6Znlt/m/tNKxs4qPbOkmslsI8t0PwCOZrGDxS+0ZN+SmJBwjb9zd5nDh0Cwd2Ba4m8
	ljO3fMiKdVeoxSVP9YAfVAqH8kpSGnVfq8COgKVp3FpZAYz6NUSulzXEn1nErYp8Qr4XKJoURxa
	gRnOHkNs5o3bxZhfYEzOm+OVY+kRx3xY/YnKTakfivh58AUB2CNSVm86XDJ7wNcioWhQCsBu7jK
	ctZCqg1E80sW58Nvssw2Yc/VIc1z7e+RRs/aN98C/eyN3P+UXH5XWg6zopB+GlReQEM+g11T0IL
	7qrjWMNN5uQ90LtDqLWaEf6QgORoNhV00t541ErBWwocqZ7/tw7j3Iy1MUSrmbf63pu5Y9R1zhy
	pdFzuvxaiLEcgXw1/UavIa1F7ActmUUWDcrcf0p5QnK91jyK0pOZUx3SeQ6jMSzw8zsX6CZc+Fj
	hPsrOMRHeXFyZqRi9lmVWQNMOBNbbZOARN/P4fc9LwVMcvey+ymOyRfW1xGpPJcM6MiTYB2XTr4
	a4sc9Q/Onro+y8eRD7UjejL7mgD1guEUbGljPSpSXH6k2IrWCfgoAyc=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr25468715e9.13.1797502576399;
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm6611468f8f.25.2026.12.17.02.16.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:16:16 -0800 (PST)
Message-ID: <f0eb08ff-6474-40bb-ba69-83f7232acc17@linaro.org>
Date: Thu, 17 Dec 2026 10:16:15 +0000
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
Subject: Re: [PATCH] coresight: catu: Avoid calling tmc_etr_get_buffer() under
 raw_spinlock
To: Eric Chan <ericchancf@google.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Yabin Cui <yabinc@google.com>, coresight@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261216184318.704174-1-ericchancf@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261216184318.704174-1-ericchancf@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 16/12/2026 18:43, Eric Chan wrote:
> Commit a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock
> for enabling/disabling") wrapped catu_enable_hw() in
> guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock). However, since
> commit 6148652807ba ("coresight: Enable and disable helper devices
> adjacent to the path"), catu_enable_hw() calls tmc_etr_get_buffer().
> 
> In CS_MODE_SYSFS, tmc_etr_get_sysfs_buffer() allocates and frees ETR
> buffers with GFP_KERNEL (which may sleep, e.g. via cma_alloc() in flat
> mode) and takes the ETR spinlock. Calling it under
> catu_drvdata->spinlock triggers "BUG: scheduling while atomic" and nests
> the two spinlocks.
> 
> Move coresight_find_input_type() and tmc_etr_get_buffer() into
> catu_enable() before acquiring catu_drvdata->spinlock and pass etr_buf
> to catu_enable_hw(), matching how tmc_enable_etr_sink_sysfs() prepares
> its buffer before entering the spinlock critical section. In
> CS_MODE_PERF, tmc_etr_get_buffer() only does an atomic pointer lookup on
> the pre-allocated perf buffer. This also avoids leaking the claim tag
> when tmc_etr_get_buffer() fails, as the error path now returns before
> coresight_claim_device_unlocked().
> 
> Fixes: a03a0a08c6fe ("coresight: catu: Introduce refcount and spinlock for enabling/disabling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Eric Chan <ericchancf@google.com>
> ---
>   drivers/hwtracing/coresight/coresight-catu.c | 31 ++++++++++----------
>   1 file changed, 16 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/hwtracing/coresight/coresight-catu.c b/drivers/hwtracing/coresight/coresight-catu.c
> index d1f9c89dfeee..15934913a64d 100644
> --- a/drivers/hwtracing/coresight/coresight-catu.c
> +++ b/drivers/hwtracing/coresight/coresight-catu.c
> @@ -394,18 +394,12 @@ static int catu_wait_for_ready(struct catu_drvdata *drvdata)
>   	return coresight_timeout(csa, CATU_STATUS, CATU_STATUS_READY, 1);
>   }
>   
> -static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
> -			  struct coresight_path *path)
> +static int catu_enable_hw(struct catu_drvdata *drvdata, struct etr_buf *etr_buf)
>   {
>   	int rc;
>   	u32 control, mode;
> -	struct etr_buf *etr_buf = NULL;
>   	struct device *dev = &drvdata->csdev->dev;
>   	struct coresight_device *csdev = drvdata->csdev;
> -	struct coresight_device *etrdev;
> -	union coresight_dev_subtype etr_subtype = {
> -		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> -	};
>   
>   	if (catu_wait_for_ready(drvdata))
>   		dev_warn(dev, "Timeout while waiting for READY\n");
> @@ -420,13 +414,6 @@ static int catu_enable_hw(struct catu_drvdata *drvdata, enum cs_mode cs_mode,
>   	if (rc)
>   		return rc;
>   
> -	etrdev = coresight_find_input_type(
> -		csdev->pdata, CORESIGHT_DEV_TYPE_SINK, etr_subtype);
> -	if (etrdev) {
> -		etr_buf = tmc_etr_get_buffer(etrdev, cs_mode, path);
> -		if (IS_ERR(etr_buf))
> -			return PTR_ERR(etr_buf);
> -	}
>   	control |= BIT(CATU_CONTROL_ENABLE);
>   
>   	if (etr_buf && etr_buf->mode == ETR_MODE_CATU) {
> @@ -456,12 +443,26 @@ static int catu_enable(struct coresight_device *csdev, enum cs_mode mode,
>   		       struct coresight_path *path)
>   {
>   	int rc = 0;
> +	struct etr_buf *etr_buf = NULL;
> +	struct coresight_device *etrdev;
>   	struct catu_drvdata *catu_drvdata = csdev_to_catu_drvdata(csdev);
> +	union coresight_dev_subtype etr_subtype = {
> +		.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_SYSMEM
> +	};
> +
> +	etrdev = coresight_find_input_type(csdev->pdata,
> +					   CORESIGHT_DEV_TYPE_SINK,
> +					   etr_subtype);
> +	if (etrdev) {
> +		etr_buf = tmc_etr_get_buffer(etrdev, mode, path);
> +		if (IS_ERR(etr_buf))
> +			return PTR_ERR(etr_buf);
> +	}
>   
>   	guard(raw_spinlock_irqsave)(&catu_drvdata->spinlock);
>   	if (csdev->refcnt == 0) {
>   		CS_UNLOCK(catu_drvdata->base);
> -		rc = catu_enable_hw(catu_drvdata, mode, path);
> +		rc = catu_enable_hw(catu_drvdata, etr_buf);
>   		CS_LOCK(catu_drvdata->base);
>   	}
>   	if (!rc)

Reviewed-by: James Clark <james.clark@linaro.org>

We can ignore the sashiko comments. Discarding unread data on busy isn't 
an issue because it would have discarded anyway if it wasn't busy. It's 
doing what the user asked in either case.

Not freeing after allocating on busy isn't a new issue either. It 
already does that if the claim tag is set. It will be freed at some 
point later so it's harmless. And fixing that would be a bigger change 
than should be on a fixes: commit.

