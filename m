Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628284;
	b=Xc46PHobfUabEowC1YOd/dAEs3v4OkKy7LXwwVJJTY42djzHVZxsJQQ7KavNsTBfG5Hx
	 iB0pHHoXq6j2vtWw3WQ7NOF09j5nwOkCawhAC3YmQgt9CfLOUntov6KU5tc7Dr5Nyc/Ce
	 q9+SBg2cX87n/F5HRvOUqb8SgpN1yUYlA7GcFrh5/f0CbijRi2RuzEnOKiw9EC8RWJ/r8
	 lGn2VN+I2xzHpJ+3l6gvkjgFpXr64GMjioObOc8FvhximsqrrOp7cCq2hqsefguBh2u5H
	 utCO1eslEMkaiMINHhX2TY6YmhqAuvRzimqkt3BY6YO4O0bCnnZ/6PYqfNwEv53kckw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
	b=Slmsp1Bxg2wqzrHVoQaPVrfV0fXg3USEqPNG4E8kelJvAuchnx2xrgtq4L40SmT7OXUJ
	 hFcADqaZZSPB7btGinX6R5Xs5qJ8swssg64ntrbh+jzLUphaULu3IRNihCJg5okiehx2K
	 Hflfo/pZOBIkK/7J82LlCUEr+OV5mYTwRvSc1B1bYA4F1ZnoN88dJ2ublFhau8yyj158K
	 UvJWzUlsJbKqFky4IU5QaAKXyqi6G/aUuVYwo0cZio0eEdgZW3RH1okuIxSSrJ5/+NZD+
	 3UoTBqLczMoVclhVUP8DIylWNejcnOVBeTjQjF+Uxf5cxQJtWsPwjpTSncKEhl5Koqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdX37Uwb;
	arc=none smtp.remote-ip=209.85.222.198
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04230606A68D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04230606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bdX37Uwb
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so770017885a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797628273; x=1798233073; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
        b=bdX37Uwb3Ow1wR84vN5AS5RTb9mHziKUtgQm1i3Z/kqlik1xtUeFX0QjDW1Vl8T14E
         yasdK3EYeo5PWRBHVlO7/Nds+heO8jcAkCydB0stGIZNQeFiTTsStLnd+uYAc5HStM+a
         4klcTCADUAnItnpdG6i5BryWxKakGE4gaVYjfB34A5zJfbbKVrh7KIDkQALMGi6MGjit
         YwINFBh/pCrRF3tFm7SHLwfgG8asELbZNcOX5rB1z2cGjoRPHHFpN18NEAFU8kLx5nqH
         2qy+FoCa4oBeNxnHTqH32hiCcKTx6UXZwxu0mA9wQH7AHfF70Z0OR+P9Ejr45J9EPAwS
         BLlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628273; x=1798233073;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=micw2AgjGP/7ppwBBgsWkOxIj654iZw4SUZ6t5x3XxE=;
        b=Jlt2jrQUeKBoid+YD4YvFCq65tij/dhkv8VyNz95uYvMFiYRCCdSxgUSlKURGgrdVQ
         gomB5UIiCZRAjrCp6ePmd5Rqv91bDnVQGgKPuLrK1vwD+veDLf2DG+dbpH3RmjQyLoXH
         AsXJUQfkGUZTYp18UE47MaJcJQI1lkoE7CbOqVkjzQeutzmefX9YthNZ6RFneT7QK09c
         8tbJRHBkgHVM8ihlkprXNj5FXgUBh9UwxYODujzCBZle0uC5no6ODCvAe1UhyIijuFT9
         ls9WRhhDNgWIbvicaojjI6X6YocDh8nXFkS86oiRi30qKmLwMmdgxmJ8Oxx2AEMtTlzP
         27nA==
X-Forwarded-Encrypted: i=1; AL+hErF6clo02iFQeySd2ug1gEob4yC01813JsZ4EyhdyCszyYKEfGnLN32TeOwKrv8rYaBPYgBR1sLPZ61I3Sw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoJdWX8HwGyllkz7ASo5IW5v3hjSthdRq/Tk0iFQCU75PWIfL9
	iTfPf18u+ltwvBKepllrwpfOvOxcGuuUYwqGUYfXHvL0OTSLr9MvxXY7rAyfWNHLi25TxcMzidf
	JLCtqibV/hw==
X-Received: from qkbo3.prod.google.com ([2002:a05:620a:6dc3:b0:94b:930c:2dd3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:a493:b0:949:744e:12f2
 with SMTP id af79cd13be357-94f11ff6e04mr998000985a.22.1797628272574; Fri, 18
 Dec 2026 13:11:12 -0800 (PST)
Date: Fri, 18 Dec 2026 16:11:11 -0500
In-Reply-To: <20261213150739.916-1-kerem300yt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261213150739.916-1-kerem300yt@gmail.com>
Message-ID: <willemb.281ba6039682d@google.com>
Subject: Re: [PATCH net] ptp: Protect max_vclocks reads with n_vclocks_mux
From: Willem de Bruijn <willemb@google.com>
To: Kerem KIRMACI <kerem300yt@gmail.com>, Richard Cochran <richardcochran@gmail.com>, 
	Yangbo Lu <yangbo.lu@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Kerem KIRMACI wrote:
> ptp->max_vclocks is updated under ptp->n_vclocks_mux in
> max_vclocks_store(), and n_vclocks_show() already acquires
> ptp->n_vclocks_mux before reading ptp->n_vclocks.
> 
> However, max_vclocks_show() reads ptp->max_vclocks without holding
> ptp->n_vclocks_mux, and max_vclocks_store() performs its early
> max == ptp->max_vclocks check before acquiring ptp->n_vclocks_mux,
> causing a data race and a TOCTOU window under concurrent sysfs updates.
> 
> Acquire ptp->n_vclocks_mux in max_vclocks_show() and move the
> max == ptp->max_vclocks check inside the mutex-protected section of
> max_vclocks_store().
> 
> Fixes: 73f37068d540 ("ptp: support ptp physical/virtual clocks conversion")
> Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
> ---
> Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
> CONFIG_PROVE_LOCKING=y and CONFIG_PTP_1588_CLOCK_KVM=y under concurrent
> 4-thread max_vclocks sysfs read/write stress (1200 operations) with zero
> errors and zero lockdep warnings. Also verified clean apply on net/main
> (035e85510185).
> 
>  drivers/ptp/ptp_sysfs.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/ptp/ptp_sysfs.c b/drivers/ptp/ptp_sysfs.c
> index 8e0e0aa09..f547c1dc6 100644
> --- a/drivers/ptp/ptp_sysfs.c
> +++ b/drivers/ptp/ptp_sysfs.c
> @@ -287,8 +287,13 @@ static ssize_t max_vclocks_show(struct device *dev,
>  	struct ptp_clock *ptp = dev_get_drvdata(dev);
>  	ssize_t size;
>  
> +	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
> +		return -ERESTARTSYS;
> +
>  	size = sysfs_emit(page, "%u\n", ptp->max_vclocks);
>  
> +	mutex_unlock(&ptp->n_vclocks_mux);
> +

What's the value of taking a mutex around a single integer read?

If the goal is just to close the KCSAN warning, a WRITE_ONCE/READ_ONCE
pair may be more appropriate.

>  	return size;
>  }
>  
> @@ -305,12 +310,14 @@ static ssize_t max_vclocks_store(struct device *dev,
>  	if (kstrtou32(buf, 0, &max) || max == 0 || max > PTP_MAX_VCLOCKS_LIMIT)
>  		return -EINVAL;
>  
> -	if (max == ptp->max_vclocks)
> -		return count;
> -
>  	if (mutex_lock_interruptible(&ptp->n_vclocks_mux))
>  		return -ERESTARTSYS;
>  
> +	if (max == ptp->max_vclocks) {
> +		mutex_unlock(&ptp->n_vclocks_mux);
> +		return count;
> +	}
> +
>  	if (max < ptp->n_vclocks)
>  		goto out;

Accessing n_vclocks and max_vclocks in the same critical section has
more utility.

But it already does that. The check before taking the lock is just a
sanity check. A race with that is no big deal.

>  
> -- 
> 2.53.0.windows.1
> 


