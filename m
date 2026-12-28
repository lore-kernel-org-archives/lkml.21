Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451092;
	b=C5edb//qp+SbfznxJoFbie9g2Ds0JDTVXdtAcH/LlJ0VxkDyQyzn2S+Q9lCmXLXbGQt/
	 C02To2bQdmjfz24TMZcLvu3NRsoyZ9GHUz2sq9H8IG60K4YGjmN6gyJkPR/uMZlPO2K1e
	 DSAnxaShQJJ5lLz1v/Xkzcsp27hXitMda+d+6VQ2wMJMhYagh+gie92A4XwTCk8niLEOW
	 fKDrNLn5Q8sqZPIaMdyUHgyKUV229lfnjnORs9yIIM3GR0e4/qTUqzjua5bKSODW3QYqB
	 aSoFQDtrVwBGR1f2Vr1UR9+9cNEFCbxUmk2EQAxR9mDmiEGr8m3dfvqB94u68MsDNYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451092;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
	b=drNA1fd3xQCWGt2BNGnC8MLrohgPnuX65G5ETobl9ulE8vQ65efrFov8Tlg8VbJBPpR8
	 nGpL3cy3//4auHwCa8RBd/CVczaw5aIqOv2q+4yfzYofDnMDxjQRYO2bWBRZioF+wqwsg
	 S8t3Wlzl4TzzZmoPqQF7OW1jv7NjnsIzBo4d/O6BD2QzY7FQ368mEvUIRLaSmjbhA5k4l
	 ZiMKK5nl3PXU9DI+hHkN1qZRMFSU9FjOKi58ic/We+Iw1osfSzCfKMjjXFfc+bw1cr60a
	 n5eF+zJtjijj8SCLeNsMwIas15AEje28bvDZ+8/LS/ZPjURuBzmVvcpm4JGY4zXua9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.72
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB584606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB584606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-466d41a1d9aso5480345fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 01:44:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451091; x=1799055891;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
        b=rGsBpFsX/sYbQdIwLAoHcdLNvZ9eF4xUb9mMZU5AYxilTbuDDutRcIza1YGpAh8erf
         z4oe3+Adx6mao1RQWcrf52/cZVyToDb7/vBkzk4TpP6t57hFAKBtiw0NM+BQnE10qRk7
         H6z1Jvsnlw//7yGtVixQj6jDNJj4B74uUMS33L8hhovKyLYLDQrqdVd6y6zcrGCGhouy
         0XrP00zWNm2CudyW+l9ioU/KKnMCc4Vr+lL9U+pDVUSk4QKx3fW4tdZY99Y6KgBFOKHE
         9AzI3m5p/1oMs9Jc+BNrgOqHJAygNBrUJEyeiZVJ+6LAHDj+0RUtRojhbL9h6CVpXKMy
         F6Sw==
X-Forwarded-Encrypted: i=1; AL+hErGoTC6OHdLKp+ZwJXgOV3UFdrsLuVDlLYAUwaHzG5w2FiBERGytVk2LB4bGmnTS3JlgYBhhdo1WvxgpAuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdJ51R4A/9n+NdD6el35bYHQyMnVvJvtsvPfGvh9TiY7KRJb1Q
	x/17oel7EwTJCCqScPwh7wt1ReveAKpLdhnWlvaMRbCB8chmHkIf+0hLuLlpd22HQFCM/6wiJMj
	K8p4K0eFRTd2zfJYf5p7MxDpzpdIdwYiY00UwYqvDrzku/ExUt69YcmwQAL8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6809:238a:20b0:58c:85a5:1f74 with SMTP id
 5614622812f47-58c85a537b9mr6586928b6e.23.1798451090929; Mon, 28 Dec 2026
 01:44:50 -0800 (PST)
Date: Mon, 28 Dec 2026 01:44:50 -0800
In-Reply-To: <20261228094433.24868-1-syedtayyabfarooq08@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b322f92.00b9346b.be1cf.075d.GAE@google.com>
Subject: Re: test patch
From: syzbot <syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com>
To: syedtayyabfarooq08@gmail.com
Cc: syedtayyabfarooq08@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test

Patch testing via #syz test is temporarily disabled.
See https://github.com/google/syzkaller/issues/8122 for details.

>
> diff --git a/kernel/dma/mapping.c b/kernel/dma/mapping.c
> index bf2651a70b7c..ff6f7b7ea203 100644
> --- a/kernel/dma/mapping.c
> +++ b/kernel/dma/mapping.c
> @@ -177,8 +177,13 @@ dma_addr_t dma_map_phys(struct device *dev, phys_addr_t phys, size_t size,
>  	else if (ops->map_phys)
>  		addr = ops->map_phys(dev, phys, size, dir, attrs);
>  
> -	if (!is_mmio)
> -		kmsan_handle_dma(phys, size, dir);
> +	if (!is_mmio) {
> +		if (!(attrs & DMA_ATTR_SKIP_CPU_SYNC))
> +			kmsan_handle_dma(phys, size, dir);
> +		else if (dir != DMA_TO_DEVICE)
> +			/* Unpoison for device writes, but don't check yet */
> +			kmsan_handle_dma(phys, size, DMA_FROM_DEVICE);
> +	}
>  	trace_dma_map_phys(dev, phys, addr, size, dir, attrs);
>  	debug_dma_map_phys(dev, phys, size, dir, addr, attrs);
>  
