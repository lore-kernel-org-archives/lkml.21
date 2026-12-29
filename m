Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526002;
	b=SLHWKugTT31UgLTDZBrjSbdcgxcTXQ4cHgK1Qalg2rOmNJrIMk6nmYlUAZzUTAe6sDux
	 n0Gj8rUASmkuTq0Z4QGPhn8ufvi6hbLrghz9bSQr9weTz+s4cIxTk2px/TA8HtZ2pXwvZ
	 HFAEVKFo+J7g4/TetG8B41rdd6KG/69ekrY+3EnhoioZ9kQ0gH+S4BrK2hsuwSozwYVWR
	 +BLC4MqTNVfnk3v3bs08W2eQIywukDooMTlFhgNm7QX5Se1jKBRBsPSJAfxaaJBKDLlT+
	 iOEKoSsjxaXrVuqANjw5CmfnyyxGVK+PWiZoWl/Dw/chUU1i4kCz1UveZ4k42Gz77Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526002;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
	b=OV94jt2sv2OBj0GucbcseAw5JpS6OenCblOuqOSOjh9V2BrH0afSYc4WGEX8KfUadrFu
	 rFE8DKaAfAcdV3WhMMpXd2APpZucnoolN3dt6CH+CIDsSzsBsARhP+VTntp510TRbTuCW
	 4WXeNxzoEnbzOMn+6X5o2ESWNt3F4s0ySl7CAVWunTTUU8kgVHG3TQ5vCIZPsBXhSvXRU
	 yurHmUWtlo6IoATSQSjQox9CyrisIIrUlVq7kIDIXql9Oe62qxhex2PaTTOG8D7uUrCCX
	 DsIYZd436NkcoOkt/qrQfgJ1VcSFKbYJybkjU0+NfzulOThbU+NNLNBAO9S2hNaiGcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EFC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EFC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-58c765b527bso4152114b6e.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:33:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526001; x=1799130801;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YLmeV7mv2OCFC9tLa8CLYkIZ8WsHuWh8S6+cT06VLA8=;
        b=fnrU6FBX0yWqo1pfmA7es2sbtrF3olx/oMkRQhEvvIsqidW0p8LEyLvy6k1pWvA6MI
         XPPcd++7e+iun4zbN5pViNoQM//km8V+Xov/K8KXTqOVtegkn4VKSQuJDqI+oUag1Nva
         8ZmjJdDslupLz7o30WcsqhxDcZkyvsNlW/X9SaWO4loXp+9RlU/g1PIUlGT2Ef4bgYOi
         0yczJ9l6nkaW/BE6mkKAVCtEYI7Z3rC+cE7tWkaLvASGpZUQVMThg+IBXmH/cjOTKnUM
         zutCR0VaKT9akqIyRstJnGR78R+qar7YyLC3+Q2IcMB0SUstoLRw9DJBmYg0JbMwv2ef
         YiRQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ4/+o1NfgSBqroNBpDVnMBIz07YW6bgqKdr8WykACh/9DW/Fs3OnKTmDFOpnoe3I4cRMGebzEZT/vBSo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGumlmJHX+mv4R8w3169MAtgjWVaeTPgAmBrfeBZs2via2oI+J
	48fjps/bBY3AaWwhgf5q21dYC78/2D+nIcxBsGiCUv99/fMVn8QGok3M8RUHt7GeyDflK3vDSUa
	nIwSQd5SA3unrTTmS5taaWyYZFq6EdqIPCxaDcGGdWUztZMk6vzHnz7RlK6Y=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:10c9:b0:593:fc35:32b5 with SMTP id
 5614622812f47-593fc355e98mr4674683b6e.67.1798526001057; Mon, 28 Dec 2026
 22:33:21 -0800 (PST)
Date: Mon, 28 Dec 2026 22:33:21 -0800
In-Reply-To: <20261229063257.29813-1-syedtayyabfarooq08@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b335431.cb0b2b3a.6cf20.007b.GAE@google.com>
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
