Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452735;
	b=sYRfowkeUYs9g5EK4Dr7QgJha6h/5qiKDVqsPjE1QAdo2FyBL6Vz6e0NZcnlaYb6wnFc
	 6u/MpHWvZ0nVDs709od9PkKWdzCurX/Htnbnn53Ddha4bOCo1JS6uAA6o37ePtInr3A4B
	 m9ycUTaknRBJpuckmSnbZ4fxu6y6VRz7xa6JCBgriSBsbUbqGP7/nTYimRuFKmcjgTxNN
	 AhWj0F/OxWnoXNRUofWIHkfA2uqzfslPc+7td6ZGRby8ydvaE/ozHMtm16j683FGKokrm
	 Nm1XH0m9dpnAOOvrrf8p1t7sJsYp1JFM+V9y7GiCoeiKv3D/5malox9njNOhCNUP6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452735;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
	b=3snTZ/YwzzCwG1cUEijeZjdRyPJMV4js6omG5lbYAD8ssQe3wiBHZbgX9sLgRxZd0iSv
	 lTTkTNfPmOSN8nYNY7gAQh20RRXPiWrWNOlCYMFJf2Eme3MYd+/31Sv8ZQZV+hVwOtQii
	 /kZ5Uu8UYI/Cfoe6bS2Qh+DDu3pjgQpxqDd2PQaMimb3lWxsc1ovuWDZU4Vefqqc6cGbA
	 FPFT4QAqijiH9De3xQoyCF82e21lcLlenAhW4M89gyjfF3zKSvN0ZY0wfgc63WcJR09Ix
	 7OHfvULPWws7MDkKe5blM7amHDxc5+hEfmUUNj14GSr3qh04vnXlEZnZt43Yjn2Nd7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F266F606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F266F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so4500254fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:12:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452734; x=1799057534;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
        b=yAnWMLVLub78IQwmWCc9kmh0NabAwHkrXYd5iqpbN2BQuZUdVbeI6Sd44T1NT+oBUI
         6pBufBNwvUW7N+kDkwi6OK4P+E1wI8a+nzvRyElfEy/FAFBPU/DIXDZGlm/ldJ0JED2F
         4aXAtcx3JO13X32E0Dq0sBnb2YVM3P/xaIKybbIa1uCpfOu6xfRm3bBq1UOn48gBa63F
         7u7aQyiYxGzva6sr+rop8xAvDZGkyiaDc/kwlJ8fMDwYz9eKdP+TbNlYa9YXJs57xUOO
         ZCPBZLm2m4FvgCpFqP5yIlj/OVCtLfvY7oNT9qtdOPlBkfryk3S4q5TtKoMFwOYXtREi
         8Z+g==
X-Forwarded-Encrypted: i=1; AL+hErHlPKM4Bj6POGnjujGZdb1DbzBybRwbyfWPKeKvC1BlMhnxMZB8ICPRhAqrglFEUvoCRmjpHavzkWs6IXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHPJQuGpYy2enMZhMgyR8+lAD16KHwXlvqmwcFdKz5g8qCaTvM
	eP+ZCadbqBw3s96r/IqR59kgI5v2CSpj5T9u8UHVPnqOlUcKmHDmumKGkRjs0URia9/mFqrMzIw
	ydKVgEUrBk1tpS2zmEmonzX+tQTbOpAO+1EA55BXIuSYr8F5dIpei3ZvJty8=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:c233:b0:4c3:6c2:4f29 with SMTP id
 5614622812f47-589a2a2977emr15361892b6e.16.1798452733986; Mon, 28 Dec 2026
 02:12:13 -0800 (PST)
Date: Mon, 28 Dec 2026 02:12:13 -0800
In-Reply-To: <20261228101146.25221-1-syedtayyabfarooq08@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b3235fd.be6d0952.1f44bd.0012.GAE@google.com>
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
