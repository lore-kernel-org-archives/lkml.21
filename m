Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821654;
	b=ZUt9v/utXjMddUPZF6/o+wZFEVkr9lufEijbl+d70BcHhQpuSNeQ/MW0qDtzKW7caCis
	 pCsFrecfMHo4MvPJZfD3pRD0hJJ0gKmdDPWUel6idLKnlJySWicecshtLC9SBp1NwlHwK
	 GnpTMIcHL5XtQH/NOoK8jW8FTSOrtEkTLMvNnvnQ0qBM0gZvM4xsYsda37VFxmecwt9kY
	 wtwdJsrvJVMf+8xfFGzOP9n4i6cSWbJsiWA1DQeBaY/5Pkk8sAs1FMbabqdHUCvrcyV7V
	 O91DlocLtnU7jR+5vWyQ/BoLjbmkTt+LtH6h/9TJVd8wPGpcVWATTp85TRi1jUJ5c+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Reply-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
	b=VTSUGB6bbcVY3DV7r5FU1XwJQmzRInBg4MrS4hAPJMPKdAkgP9AxUZ7rrU+wWX+o5H71
	 yEoRPNT8q3vxKyteGSAfgb2lcM3vcs+poojA/Fw6gz5xRRrmO8ZbHCZ8bTODIFcr6puuz
	 65yZ2ibjk2oOFtnc01lWCJRwDEWMtubp9YCyPWRg2jwl+J/QkORW8A7N9gOLPuYlC+EVH
	 UtmCBLsQERgbZLn8ZdZXhe/RqDAgfEUjRyQV21epLRhQ3kkpftImNhiWE20OT/ul8P6rs
	 KoT1zjxeVIcxXgvwYPLlGc7TO/SPxgdb4Nw4iMpuhzu4NZYr49g3Mw+aVJQMtGtv+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=minyard.net;
	spf=pass smtp.mailfrom=minyard.net;
	dkim=pass header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=bIRaMYxQ;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D999606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D999606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=minyard.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=minyard.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=minyard.net header.i=@minyard.net header.a=rsa-sha256 header.s=google header.b=bIRaMYxQ
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dda625f63so403836b6e.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=minyard.net; s=google; t=1796821653; x=1797426453; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=bIRaMYxQCm7F/npx9rC1DVhj6Sa0vws5yBDYL/rLCa6p3PBAk8yDhTWe95Wt8OCkdi
         fSem3SFfH4FOEoDEaQNlfy5Dpaa7K40Q+rL0VhLHcuBb7gvvkiYjPjHwNkrA1bwG+gXF
         h/Ngus2215153paekxan1bCbQlgm2DlGfrTIQ3IdZvIDayrZdz4BHawqnvfEjz+dKFX9
         qWQ4K/kAtaOHk+gYaZG0UFT6xCH3QPKrnxbKKJ8OiEJlr0UjVZx+h878eKf2Sm3qaPx5
         nYQCDZBn4ZBGJ+kE+apI2kHGaq9F8ix3YIQ8KF864mnO0Wlc3fZ12K16oWc7/iR5MEEq
         NklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821653; x=1797426453;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7DqVj5otsZISfRTbhvi1R7W3tgjCmMfXVFpyPbo+oyo=;
        b=hXJMczI1gL7QQB8cHuF45BiaspR1fbLo+/nn/uv2JK0qTXyHYd/QaPM7w7ZpXhu4Pd
         TYOa3/jzMUm5LRJgqBB9BlS3vkFZPSGGgXLRn/OaJNhE/0ARHrLVPWlxj+yfG8JrljIn
         0oTH5FZqmOasdcPkPQIszLDMokfNtUwI/XLMSunTVXyyP7GTkJdsLco4/u7+H8RGOcDc
         dl6coCwYeRzympMoFZDG4kgerY0asx7xoVM7pkrJaHeE2juTy+iSWkVKX13W9XCT4NHL
         TDOHscTcsm7Q9Aqgp8B4YAMIjB3VNmITPcL1r7Fm7xJ5i9c43jfmjDVOZW9fZjXf4W4/
         /i6w==
X-Forwarded-Encrypted: i=1; AL+hErGRG+tpDUmScfT82wv+WHWAyNcqmW8A13zD/WSeQxutzwS51Mnx5q22FkBlvUZUmo0GaYaZRzGr9J2ZHP8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qDriFA/PiHyInaXGpeL2gYTdExq7drwEyQCy4wFyR1n+dXaGZ
	CaqIuEW88ij3wKntxm5ogeI4CglI/1C4D4izC1/H+mqJ4EloJlSN0/y6iqemyrNy25U=
X-Gm-Gg: AZFdTZd60iLPpZ0PNjfCNo1TZnJK+gVHc8NavnWIeZxPJOGWVX4Caq7sDro56aFu7OT
	DmtOPqA890XC9559gzgSta3sBitOxdfFStHV0ziw2hRzYRq5aYJJk6sISIz0x96aIFcKmTG1HwS
	yeUbAtV3nRIom+Rf8UWrqZOYWdTqlGEIT462BUx88ffqzDQb6wQYdHtkKXdal/qvBCBzYJu64KL
	VZGu0LVeCyOS3tig8k8bysL+h5g195PqxN6X3JgGU5QmVZh0ZQHrMhVQIlBTsw2VIAAJC87mAdD
	aolMZSoIG6o2lbN0BdJPMc5gerJJr3MKA5ByDswU58dgbofQiN/L706T8bawLt5PyEQhWaA7ySV
	1MnoXOkn90XYSemY4UzVpycW5ULc6MYWNfpk9GMPgWDHIl7Ko9v+Vzw2ks6wqe/hRVc4VBufUM/
	3fUTp+nvzbHdKR/+PlnfqAF8G248OvEpIhNUkFiNXNyD1/U6LLATQOOlx+Pi6GLPEhn/lJX8b/K
	M7qPDmMdPDtI3upvTt6Xx9frQio02CAzpYJsLQfPCF3kcx+IzQrEkbVRahyceNvrkMwZkgKiPDu
	t7j3xP0Oae17G+P5lQ1lYgiqJZxveiCHkglp6qNTnhk0qvj819WFcFwljAREinJ2lkmGovSDx2C
	k/HusPSg3x+9FmswX48NEJuEvVXfVSqPYla9VYQy8ysjErPCRqfLNXa13zfsNH1E3OLDgCg==
X-Received: by 2002:a05:6808:4f5f:b0:53d:55e9:246e with SMTP id 5614622812f47-57f93f3e89amr2282732b6e.61.1796821652921;
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Received: from mail.minyard.net ([2001:470:b8f6:1b:57d3:3838:9e09:fdde])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc185esm1638367b6e.2.2026.12.09.05.07.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:07:32 -0800 (PST)
Date: Wed, 9 Dec 2026 07:07:27 -0600
From: Corey Minyard <corey@minyard.net>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open
 files on remove
Message-ID: <axlSj8mIi4w2cTBb@mail.minyard.net>
Reply-To: corey@minyard.net
References: <cover.1796754196.git.william@wkennington.com>
 <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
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
In-Reply-To: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>

On Tue, Dec 08, 2026 at 06:24:04PM +0000, William A. Kennington III wrote:
> kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
> frees priv and its buffers via devm_kfree(), even if userspace still
> holds an open file descriptor. misc_deregister() does not wait for open
> files, so subsequent read(), write(), poll(), ioctl(), or release()
> calls use freed priv memory and a dangling kcs_bmc_device pointer.
> kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
> priv->lock, racing with IRQ handling.
> 
> Move priv, its buffers, and miscdev.name off devres onto a struct kref
> acquired in open() (serialized against misc_deregister() by misc_mtx)
> and released in release(), add_device() error paths, and
> remove_device(). Serialize open(), release(), and remove_device()
> hardware teardown with a dedicated dev_mutex, and gate IRQ event
> processing on priv->active under priv->lock so release() aborts under
> priv->lock and remove_device() clears priv->active and priv->client.dev
> under priv->lock before kcs_bmc_disable_device() releases exclusive
> kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
> removal, wake blocked readers and pollers, return -ENODEV from read(),
> write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

On a cursory review I didn't see anything wrong, but this change makes
me a little uncomfortable.  I'll let those who use this code comment,
and I'll do a more in-depth review later if necessary.

One comment inline below.

-corey

> 
> Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>
> ---
>  drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
>  1 file changed, 130 insertions(+), 27 deletions(-)
> 
> diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> index b303d5929..345c8099a 100644
> --- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> +++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
> @@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
>  	}
>  
>  	if (count < data_len) {
> -		pr_err("channel=%u with too large data : %zu\n",
> -			priv->client.dev->channel, data_len);
> +		u32 channel = 0;
>  
>  		spin_lock_irq(&priv->lock);
> -		kcs_bmc_ipmi_force_abort(priv);
> +		if (priv->client.dev) {
> +			channel = priv->client.dev->channel;
> +			kcs_bmc_ipmi_force_abort(priv);
> +			ret = -EOVERFLOW;
> +		} else {
> +			ret = -ENODEV;
> +		}
>  		spin_unlock_irq(&priv->lock);
>  
> -		ret = -EOVERFLOW;
> +		if (ret == -EOVERFLOW)
> +			pr_err("channel=%u with too large data : %zu\n",
> +			       channel, data_len);

This should probably be rate limited.

> +
>  		goto out_unlock;
>  	}
>  
