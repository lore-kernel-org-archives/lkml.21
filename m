Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128951;
	b=p63R5F7MN0aEhIYrqZnOEiS6hd1F89MWYf7LLzkkO4pQa+YvLslAzVwuJpW+JlimeVuQ
	 25P7vwDHOzd7N86mqDqdf7CvESKks/xQVpSGhSHmKjPcZH7zGhTiU0inma/0Ks/T4LBGj
	 855H5tm6EM53Ys8ZdHDf8eCzYrU49AWQVRY8wXh0Ptji+BdUkoimvRQGijfIbaCD6mvmP
	 1bM99axwrqNvotXnBI/MIC/JJqJX6U87vf/UZJglVEeoOM7TAFJxXwSKYfEnQwmStV1DC
	 8umhAzN9ga4uTrIL+iZ+WawFz7odQk146Z5oIu5rAp5edLHa9hO3SMSDxo+xbGw6i3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
	b=443cPB77+Q2PH9UMABsI8TBfqADoYJpQ2OvNG6/Tz7fJ3XkHCzAtFElUKIkT89bRa7Hc
	 0XH9ltTh7ih52ZTF30cThH2F20pJLt0+cvX4WZlp2nrgIlRiPtT5QU8nij9qePd3+Nwq3
	 VcOqPZUapxbFzP//1l4HKRtQrwCm6xIHuZ6Nyg7b/Lrj2ca8ifcKvbGGLMW5ylsw81SuQ
	 kw87A6h1jExTKyQ8PNxpAsC0lyFF1ODnLmVYCJndhqBZuokThMFsO5LrzudGuTa6WsitP
	 cB7OUj3tTpc6OLwFTy1t4RblI6zJTZbdsZwBCz2x9ChZNiPSLq2qc1TAiGtYwqrfOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjBjnq4d;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD9D606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 16:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qjBjnq4d
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1937861b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798128950; x=1798733750; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
        b=qjBjnq4dol9nhnhaVo9CrDpJb3PyIiejqPrzxqBqZvT1dj4+tHskYoQKm7KvK1eE29
         kmuB3+NvdSR6DvSl85+jYU7uLWNO1PPheuYlscM86n2YdKA045JAqh3c5CVlARS+9seK
         +uf9u/3NrKrPPhgZrUtPo6TSYBBi8DgwNiZc0PAlPm19ix9lo/qhJ+HbToSFFdDTM1Gk
         89WHyDCIMd/yKgHaPevdzcWi+dvgMKH7St3KQUPKavzXEeRGsXb4uLmQIrgVqzNQZw5p
         mAlfCU0YJODcRPpJ3PnQZPclxWurHO0nVQlfGf6O8aTJ124ik86SuO7YnvFHqxxli8gP
         MTWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798128950; x=1798733750;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLzvY4eKpg0p84LSdGfVmJHvTUbevsr3Fczv75t8eVI=;
        b=U8lqGgjL6YKa8WjeHJxGRpYriIJVO/vCBdnfr0JcInyCKYM/qh2r4GZJpwNdYuvsG0
         XKwNRuQ+FCzBJKmAT8LNsB4p6c1mmf4zyLI9KGKn1BjfJPWDrvBg7jYJgBKJ3i3N5Oei
         ouTINvncPdq3s/kTjMaN/yPE9Lb3cS6SSd/fUvdsQg6UsefZZfvPocFneHCcFsOjaamc
         9sjtDvyoCWqWzRTBUs/DEgQeBD6dx/Al413RopW2Y0scnfeQt96qixnTNXTQXTwfhDRh
         ySgd8UEOIaGdsrLGA+r44u16RsqIDIGxSvlrOofXwkJcNy+tGiG9bk7zLuKFFV1G0axR
         /nsw==
X-Forwarded-Encrypted: i=1; AL+hErHWW+HMtlg7qpOKiHS8Re9SwzM5wnr6iJ+FG5o8XJGwBDxZSk3BCUvvx/Y7zlEHYcL6LJPhuyS/w6bhGDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEV7m/p/2HJCKpBozlTyFEpa1grPVaJGcom5G+PO7BOXcCs7jlm
	kXL3b5hkYYvCkfM9aQjfP8DqS9P3noFzBqjCRAcETIp7Q4b9BZj4idEeFeB4HA==
X-Gm-Gg: AZFdTZeJOC90Ca4WK+5PQisVBMZ64pfl9GFu3XPdKKWAUCGnl337gDIHDbqxGHB9p6P
	XczcYhz+PV+xsqtsCP8vrNYtWUQ9PEUKQ3gUbJh+hDs8yPxzOA1dYMlgwiM7AzrVhZze5tXsEDp
	QXg+kti8jnsy1KZ2+GLR31xos3Ut03++vxcmVk5BdpJFIn6OKcn34AVwR5ucwhM8TH2r/Qd/moB
	nxrafDUkoz0KuPqCmY3Pq1MLLOBc+xrSFO9mTjdlUMLDOYD7MlWOnlV6IOzHETwiZALR9Nfw7Ia
	9PwDszLmAyhwJwMa57EFVf5GLRH0pOasYiTOuuELz66Qkml1ESE7JPcewYHiSXYf5bZ0XN5DDtr
	Q+FdSxREvZDRgOk4FJtRoKay2vNi4a2x7osi7fc47XxB7dVJa7cdg2lcdica81FYggkeQ9blX99
	W45Qg08k1o/Moh5a9SysnSQOh9YCWKll7srnBVBEuKVZN+t+mHoPU+aniUI8Ta+Ck3HhEqObSQ/
	BGksHnRsvL6AObHG3AEW7dnqRL10U4j2QXsTkCEbVGSxB/snzo3AFVvtyQGCW423swu4iL6m8RZ
	d2HUlTRzptH6vAH8HK3OLAmytroFtdgdstkk1nXdKv92Yp85Y1pDTDpD6WOUnsz2+bGkRScouwe
	w8LcB56v6rA==
X-Received: by 2002:a17:90b:2745:b0:3b5:6f17:c2f1 with SMTP id 98e67ed59e1d1-3bbbbad0dc6mr7546747a91.63.1798128950017;
        Thu, 24 Dec 2026 08:15:50 -0800 (PST)
Received: from google.com (61-230-32-152.dynamic-ip.hinet.net. [61.230.32.152])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm6921773a91.1.2026.12.24.08.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:15:49 -0800 (PST)
Date: Fri, 25 Dec 2026 00:15:44 +0800
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: add "memory" clobber to arch_atomic_*_return/fetch
 asm
Message-ID: <ay1FMCgoOU9QkMaX@google.com>
References: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>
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
In-Reply-To: <179784542785.438758.16122252794934104699@otcaix.iscas.ac.cn>

On Mon, Dec 21, 2026 at 09:30:27AM -0000, wangyang wrote:
> Under CONFIG_RMW_INSNS, the CAS loops in arch_atomic_##op##_return() and
> arch_atomic_fetch_##op() list "+m" (*v) but omit a "memory" clobber.
> Because Linux's value-returning atomic RMW APIs act as full memory
> barriers (including compiler ordering against unrelated memory accesses
> observed from interrupt handlers), add "memory" to both clobber lists,
> matching __arch_xchg() in arch/m68k/include/asm/cmpxchg.h.
> 
> Not build- or runtime-tested on m68k hardware (verified patch context
> against current mainline).

I believe maintainers expect all patches to be tested. At the very
least, they should pass build testing, and ideally, they should be run
verified in a real environment.

Regards,
Kuan-Wei

> 
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
> ---
> diff --git a/arch/m68k/include/asm/atomic.h b/arch/m68k/include/asm/atomic.h
> --- a/arch/m68k/include/asm/atomic.h
> +++ b/arch/m68k/include/asm/atomic.h
> @@ -48,7 +48,8 @@
>  			"	casl %2,%1,%0\n"			\
>  			"	jne 1b"					\
>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
> -			: "di" (i), "2" (arch_atomic_read(v)));		\
> +			: "di" (i), "2" (arch_atomic_read(v))		\
> +			: "memory");					\
>  	return t;							\
>  }
>  
> @@ -63,7 +64,8 @@
>  			"	casl %2,%1,%0\n"			\
>  			"	jne 1b"					\
>  			: "+m" (*v), "=&d" (t), "=&d" (tmp)		\
> -			: "di" (i), "2" (arch_atomic_read(v)));		\
> +			: "di" (i), "2" (arch_atomic_read(v))		\
> +			: "memory");					\
>  	return tmp;							\
>  }
>  
> 
> 
