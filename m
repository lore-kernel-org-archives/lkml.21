Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743965;
	b=sFOy3nysWHIx4qZPDAmzY6HxpbLCPGvfRiRnDee0dgadFJrs1SBNhrQ3IWBoyh7eOP3b
	 6o/hBCWw+8RBQhYP4j9fp39kPjqpL2VTcwUFFbtOFzyVzNXtu33J3wYU2KWkaRXdyxTS9
	 cBPVBV5GM6bRvi44tqLFldHwFF56nSLNjsHLj1hmfGlbUgayZWlCpyWncgZBa1uJIYR+q
	 tIFJr4AGwIUchCo5NfMoWlPCPEA+lDqhSqkE6k/bsaLHQu/vXHtnNE6/qNgVQR2LU7YoA
	 aJ/G/RsSsi1cbemhhxBzxnUs62VtuTChTmfijNKz6s91UQ1Tf9l1oGfWNGOkRu39rxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
	b=gOqNheSGBIRh3ZRJsDWxQFLyqZEezJZO++tVAUbCkEjwoXJJolhR44XiOCUn6NIl6vDb
	 4bhRiCNF5DWiDqyDPUQwW2GuM3Eb8P2vixnbhbyJb33bCEjbRyWmxHXN1Z5NFVZNNqjlh
	 Yi+xQEiTa/+HKGCxEPlNt3ryY41pqWp5E8O0dtaXS+E9V50Wh0d60MKSMUw0Ge7qjUDnX
	 eP6TUNwp5/5B7m7csSzKOdWANvyZUGlyQuyyxel0DAm9ANe0ECUKnTBrodusS9Hps+2yj
	 J7WaTCJ5rO7378wxXOUt+vDqQtM7L0hd39WDoVvgHMLMoXaPVxgxXShaebwyTZ+YJ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=htfmzvD6;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA78606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA78606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=htfmzvD6
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2661504a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796743964; x=1797348764; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
        b=htfmzvD64wMPUqoAkC+oLVYeqOVP8EGJFfZhzSpV3ysHXddXUu3KMnJoa5rG1Vxrty
         sVJlOqWKQgitvNJXxJMXInuND93KfMkFSPz6BJRImJ3DlGzJYPDKgZaBl0ZkHla0usZ4
         /cE3l2nvAFPYVX3UcXmc6yiKRm5SCuCRxAlOQcRunpFibAzIIiK1MCxYplGx9/02iAPL
         b6u5VsXLPq6hgyJWTGhZfai2lcgLTk41mAe1qwZg67wJxuFrKbG53Px9uMpUZTVR1EpX
         IrC2y00E37vINL4apLvIdjZPqRWeG4kKJmWStPl7ucfwdTrSzy8i7axT1QcXhth7XfTO
         UV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743964; x=1797348764;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SetA8rjWI+Gs7yoTIQVu/8UqXmkbXRpeiWshrPqrgqg=;
        b=oJgIKT/CEgL3jsxd6X40jhk00bVmBf9kLAdzJWwnlAq5ZBLd5USoJlm0nsDfZe6DKy
         fXn9y4eYLu8SIQeKuYUM1HE1NEc87ubb2FeV/Hjyc85wb5/r28PYCHRaBtf1/pAdDcI+
         1u56mc0gdeAMEweRrMZPZ2FH6A+4Jit6cQ1zMFw46KtTnNB2R6K3aKIVvBr487cDAciY
         5+XvLFTV1TpYvQ3RbEf7UN7aIvfLQHL4/F81CqjIsn27lvfN5szsbFHMiqSEC/KG7HQp
         A8nUvbQZuJpUrr1trNWu89yEBJ1NT2G7BY+z0nUJhbh60wrprkIE5gZN0+qFJBG/FNYV
         bZLw==
X-Forwarded-Encrypted: i=1; AL+hErHubkdwfXzu92+clDCiNleVWn7cPDD4Zojdil17+tVgvy8lcZPwF08qd55+qZBnaMoMUCZejjkUW+JkxHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoqmHOwkia8LzetRrHuIlUkwkjkmt0TF30shT3NzFQaE66a8kV
	INyRT0CfNTGb8Gf3eJG3YpnCvvi/rMsTT4ar9jza8eqMG8T4SRKORjIbR2xeHQRbUSg=
X-Gm-Gg: AZFdTZfXeMtTaA5CrqwiK+a74ipS9GNqP0yoG9WCafnZP2orpbGyhO+NDHKFEI1J7cb
	L54vV3SxW9ZOz5LrSXd+lew74nFOyMeoy1ZsFEVnOK6zzCrL9SFqjT9YS3D2Reun9lPfnjc/tH6
	iH7EGVE8gYImRc9fBfuzz8edFA5AAPTcsJ1jZl44GDr2acv1CIwKe92lQXZJqGg1BBwPHG7nEK0
	B8al50yO9L7dffGJCnyu58aYB2GW5SMxgJQqjepsw0Ug5vvgZEEgwm9ms8KT1jmO0Cj0B2QIsnF
	S25/phMtTW85JhC00brRQWEXRWMdKRD+aE440bs8gquEpD19aLwqEDPH95XsGTdcN2YuGUE4YWz
	aDqPEAEKMpWpyzoyps5JLJim0qUN15sPr68iyuVZy+RDuWJDV9U/nxaL83L7duVnzxqBlA9bQ1g
	peHMRvHq8tVZkDJ/xa9PhcuRGP67DNkFxVOSMQxAOd9idQgkDa5DlHYdGo4K2BILuzVePA40gyC
	68iJ7Xu/6n3halFiZIozyDYEJFpg2NCcxUGFjyGJ1juG/p+8UIrDy9HHPdFvgAz7BJP/e47j7b6
	XOw/j/bvmLmHnrH0Lm0E1BJcKsmv7A==
X-Received: by 2002:a17:90b:570d:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b5e0636a23mr13231134a91.29.1796743964054;
        Tue, 08 Dec 2026 07:32:44 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bda8dfesm4783374a91.9.2026.12.08.07.32.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:32:43 -0800 (PST)
Date: Tue, 8 Dec 2026 09:32:41 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Yonghao Zhang <hyz3367@gmail.com>
Cc: andersson@kernel.org, linux-remoteproc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] remoteproc: core: Clean up after a failed recovery
Message-ID: <axgjGXH-ZWPKKe7G@p14s>
References: <20261124071409.972-1-hyz3367@gmail.com>
 <20261124071409.972-5-hyz3367@gmail.com>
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
In-Reply-To: <20261124071409.972-5-hyz3367@gmail.com>

On Tue, Nov 24, 2026 at 03:14:09PM +0800, Yonghao Zhang wrote:
> Release the resources on the failure paths of rproc_boot_recovery(),
> the same way rproc_shutdown() does, and void the power count in
> rproc_trigger_recovery() when a failed recovery leaves the processor
> offline or detached.
> 
> Fixes: ba194232edc0 ("remoteproc: Support attach recovery after rproc crash")
> Signed-off-by: Yonghao Zhang <hyz3367@gmail.com>
> ---
>  drivers/remoteproc/remoteproc_core.c | 31 +++++++++++++++++++++++++++-
>  1 file changed, 30 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/remoteproc_core.c b/drivers/remoteproc/remoteproc_core.c
> index 8c3fc85b8f04..3e700c94110d 100644
> --- a/drivers/remoteproc/remoteproc_core.c
> +++ b/drivers/remoteproc/remoteproc_core.c
> @@ -1800,7 +1800,7 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  	ret = request_firmware(&firmware_p, rproc->firmware, dev);
>  	if (ret < 0) {
>  		dev_err(dev, "request_firmware failed: %d\n", ret);
> -		return ret;
> +		goto clean_up_resources;
>  	}
>  
>  	/* boot the remote processor up again */
> @@ -1808,6 +1808,24 @@ static int rproc_boot_recovery(struct rproc *rproc)
>  
>  	release_firmware(firmware_p);
>  
> +	if (ret < 0)
> +		goto clean_up_resources;
> +
> +	return 0;
> +
> +clean_up_resources:
> +	/*
> +	 * rproc_stop() has already switched the remote processor off;
> +	 * release the resources of the boot this recovery was trying to
> +	 * restore.
> +	 */
> +	rproc_resource_cleanup(rproc);
> +	/* release HW resources if needed */
> +	rproc_unprepare_device(rproc);
> +	rproc_disable_iommu(rproc);
> +	kfree(rproc->cached_table);
> +	rproc->cached_table = NULL;
> +	rproc->table_ptr = NULL;

I would rather leave it to users to trigger a shutdown via sysfs/debugfs to
recover a remote processor that failed to recover properly.

>  	return ret;
>  }
>  
> @@ -1848,6 +1866,17 @@ int rproc_trigger_recovery(struct rproc *rproc)
>  	else
>  		ret = rproc_boot_recovery(rproc);
>  
> +	/*
> +	 * A failed recovery leaves the remote processor offline or
> +	 * detached, where rproc_shutdown() cannot release the power
> +	 * references: void them.
> +	 */
> +	if (ret && (rproc->state == RPROC_OFFLINE ||
> +		    rproc->state == RPROC_DETACHED)) {
> +		dev_err(dev, "failed to recover %s: %d\n", rproc->name, ret);
> +		atomic_set(&rproc->power, 0);

There is a number of failure path in rproc_attach_recovery() and
rproc_boot_recovery() that will leave the remote processor in a CRASHED state.

Thanks,
Mathieu

> +	}
> +
>  unlock_mutex:
>  	mutex_unlock(&rproc->lock);
>  	return ret;
> -- 
> 2.34.1
> 
