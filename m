Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403428;
	b=kcsvsvZXVtss3tz1Qr5CHoK9QINe63E9TxtZORGKfL5fCbe14nCS6wRsAiE9ph3HAxGA
	 SyeXivWBmv42i3kzN5f7klz4pdymALTeb/nbR/ir81NlIpW8IbZVYjs9tYhOQDdsXVR3s
	 D9QjjWcTbzVRm8aVyA3jpWG+FbaSaWweqjHB6Z3y4Ymkhp/+7Ay/bNe5sxbXcd45v5hTQ
	 GuVUA6vQNto/q2as2tlDpvygVXmGxADp9tbv/KkparxSb9iGxIFAr1OEMbCyZ7JkTMf0j
	 sdf7ov4Y0CgT71sIGwOSeaVWgnSSUsgysWBu5mtRjpT4eGfBhFQ4dex8Yxer1yhaFIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
	b=mbeecTqt0352Cs5zG337OptB8SIJrgcPmTuiS+vLWg9lBYoAD2qhcT5DrzFSafr8BW8Z
	 afb5QnrolcjYtiRbTDlZ2mwfV+HLyAuPqrF89+SWdhP1AqlFzJ6FOSnf5QGpyFjOGpyxt
	 zvhAAIR+g4cHhsslQQSrHjeu3SfGBYbwx+1L0qlksBCdKG5A7/EuLlNIOhdahGvyRuJkT
	 Vf6/vUoV3OSR5i9y19g2OTqLL/Wt1AVHmtue2wZdfFBnrH1S4BtAdTukF72/1+aA0Qj90
	 caPddinBdcWBtl/bpwFa8hJ7y62ijqHujPERX6CkcVDuobM0ttuf/iDKIqhGY3l1Etw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRhA9eU6;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C50606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C50606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRhA9eU6
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso13594415e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403426; x=1798008226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=DRhA9eU6ZPyLYwnScqIdklxwk29oTSLxnTgdbCCC/J7bVYOCNFOKdcy4fDMfQWMad3
         eBYeWrp2AXd7t/l6UjT4pxhNK7C9TRkr8a1AO3ReK1cQCE1Ro7hfTMTzU6DpHXnvcySM
         chlh/bKQXz6+iFZoitgZ6ckX70+Chx9+HzuvGVOZ/I14toT9C5tVZoUlpjauyEGO4xgp
         Gzbd5B8tWkQVDJs2FixvX2ngjmTxXfo504qljqwYxYztD2WPuRZ5PMx/UdTfZukJp5I0
         4tAv5yt/uFC48U1QC78PyRY3PmpJcB6EqRrmf7EpH2DcQTMLf62jBdtxfJgU6lCuC8yW
         a2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403426; x=1798008226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=p549AqU995fJVqYgmDUuP4GQx3uo8TJIpBpezu8L5k5f3KGZgLH91Ac8MuX1rqHwbU
         mKRPoQSocgc4AngjvihQ8/3rzAWc71dO3w8RqBkLOZJbH9fcsBlDPYf9O/Kgi5WC6U7p
         NDZOR/s92U/zi/Udp0srpXfQnKvGGblQZK9d83otQNT2YZ/BDThr16BKU8ZM1nUXx4GC
         T8VekOWg4MLMRTtrVkQ7JNHtF26eJwCG9iBeZHfy7ODxChvAzJVID6U3JfK2iNK0YWlp
         saRDmlIVuZMK5QC/9HTzFNgH1s9RDU7yxeWpeEx1/EqHoTwp3Ob/L0uRZHQLuhyWZv/S
         P1BA==
X-Forwarded-Encrypted: i=1; AL+hErEKG4UFYkEpSxZBpOEs8kyYY4wINmoqqlS9EnGJhSEzyTiZYXjPXEqlEDIpJ9Yp3oX0RlvkMgvDFyMjiVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjx2pwmJvLematTTJzClIt57PFTtbUrLNC+25EQWQiA2HvJj5Z
	U7/NC1cOJz/kdNggjzXx+opY+toY8MHiIcuXFNA+1qwtLdfdx6d985R7
X-Gm-Gg: AZFdTZeGqFkkXkUfifrb94BAFnS+YUaQ28uUjT3xCWx1cperrvvlAKLLXf6kw4uIgYz
	9sTG5I2hBGd/9kOafg3YZD9S+pCyVaLNvZqFwIEgyDdIWfinPgVDn+qKtFIY1RyiEhHZXju8eGU
	fWfwCS7HN4LOVxAex7bd1RAUKZOYRol72SKKeqgrUETUggqgC1s12MexCczHYSYxMqg4O72K8uq
	FML10UVFjF/m+/knYDybzj4OxvWSAdUuAj/DFUwUbOaIkk4kvgSPuNbS3LY40CW0BGBrIv+qOLb
	hhK93LzhdGU6HRYuk5L903n/5B5I8/iMB02WnbUavsbxu3MvbS8orxjXVUruHlTLpq0aASGsC/9
	e5dS9OA46pCVebnMW9gPAmOmaENW00ZSI/P2Ja+KT6o++5p/YChLNj1FwdGJRMbmcW3aDnTd3u2
	DttQIVlbuCIaR5kaqw8z31VN1oOWaiJB85+bShJipXkiuK4/YWPKPdzS+IILIKqAK2b2/OS1oFV
	BuQNBZxRLrH1vlia6bRxYDXyO3eV8yI3QY05CEpLwaeLMIUOguD3JkbFx7VXwnZzVE7rtB3Ctix
	1P7K9Ygz+Zq1PUX7jj2GZsQ2RFP7OZiAqppsnZSIoq1VmMiDe13v61QqO9z2+QAQxoXKs3K0NAt
	9XtkZkvNyKHk7ZJRkCyZDBe0iZbgEboKR/2KIhSKYZ0tdxuocy/R6pvtBC8vEYGPmjUFGNvfFJX
	kVrhqZOwtzHzqSfw==
X-Received: by 2002:a05:600c:e556:20b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd92d3a055mr19506895e9.28.1797403426110;
        Tue, 15 Dec 2026 22:43:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm111505875e9.2.2026.12.15.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:43:45 -0800 (PST)
Date: Wed, 16 Dec 2026 09:43:41 +0300
From: Dan Carpenter <error27@gmail.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: andriy.shevchenko@intel.com, dawei.feng@seu.edu.cn, hansg@kernel.org,
	mchehab@kernel.org, sakari.ailus@linux.intel.com, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ayIzHX2j3tzhE4tZ@stanley.mountain>
References: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>

On Wed, Dec 16, 2026 at 01:50:01PM +0800, Guanxin Li wrote:
> The single-output scaler descriptor is local to the video and capture
> loaders. A failed allocation in the constructor leaves earlier arrays
> allocated. After construction, both loaders can return on a scaler
> allocation or binary lookup failure before destroying the descriptor.
> 
> Destroy a partially built descriptor in the constructor. In each loader,
> route failures after construction to a common ERR label to destroy the
> descriptor and clean up, and clear the capture scaler count if its
> binary array could not be allocated.
> 
> Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
> ---
> Changes in v2:
>   - Route all three post-construction failures in each caller to a
>     common cleanup label.
>   - Correct the Fixes tag.
> 
> Link: https://lore.kernel.org/r/20261213082129.1503588-1-202635561@mail.sdu.edu.cn/
> 

It really is always better to use normal kernel unwind ladders.
https://staticthinking.wordpress.com/2022/04/28/free-the-last-thing-style/

The name "ERR" is bad and vague and doesn't say what the goto does.

regards,
dan carpenter

