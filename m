Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444632;
	b=n6C8TkYwhcNnIUoiQBIfX5Db14wkte5u814SBhBYxbc3XBBilK0d1kuaIbB/g4GV7+y4
	 domUSba3+wOt7PmFCWnLACm1eDsHnS7SrRFXo//x2S+9C2Itdi23uXhUHHzYY6dS1kGMy
	 7DkEYANH6lKzGwzfxP2N5izW2waJdCrK3NVuilyk+tL9IAArPhbufRnu1pmYaG0fl86+0
	 1Y9ZD/TFi4Xb5ftQNgp2hQ9qw8mHLAqMuFWTO/baVlmX6iLlTrRbP0OZ2apEpywGpcpCc
	 AZWEDDX19F7ZvG3sgxMoRTlGv92+dRw0WcgvSb5EsYkX+tiaUjTMlEjdwOx9y7Kan4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444632;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:In-Reply-To:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=0fLzwd9nsEJqwbjdge/qrLnbAS9fASuwaiwdNBbqX+s=;
	b=efm/IAlIig//NN26l4vx3x1kkjoicRcmQhkfj+H1oPS+p4AfFRMcYjfVc+5bI+YNzcdz
	 J5J8SJOvQtXL1Yc40nFElleRGRe5DKza8Bdyt3XGwhymp2oaEaifSupov6rKB40bnjlTQ
	 nnRlilfJkQ5Elj9O9LO0LOK4U5qH789EwI57unnKtTr0lzSD0i+iTa+t0rjOEI89dbB5I
	 PfpFkYMkoMsCJ1clYk8mFdx1DqBXHLmqqdfZ6o9CfByUqJRYk/ENPQolTEuKOrD2myCe1
	 MkWqpeIQBNOfnfsQQHeg4VD/ovORuNUf9Dm9zaMInOUkhD0Rbmc+5zPQCr+OqcuJOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE903606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE903606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-4cbf700ddccso3288892b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:57:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444631; x=1799049431;
        h=content-type:cc:to:from:subject:message-id:in-reply-to:date
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0fLzwd9nsEJqwbjdge/qrLnbAS9fASuwaiwdNBbqX+s=;
        b=Ne27IsbjQ66FHZDpUyFde2FWPw0yoOjWSZGSmRBAVeOIbj1otBSqY4TOH/2i7fy6r3
         ejdTu6Jew9M3c0LGsD+TNKULyrdJW7r4hqjqiIUNGJPmF9A28cVD0vbNjmeNzkQJuv8A
         IB3M62br9JshGg/FjcTecN0xV6cKeipA6kLBWEP6mlnLazP5zxYAhXVhlWMx6oGu3339
         rgf/2oNALGaNsb5yhy6saF4PWXprVveirivpHy5DGotirlGz3HtXkvyjA0lCYiN6YB+I
         1KV+n3RRNhdPkvlzmRsSAcJG0E2Fd5a5t+A7iLJUUap/MXZHmt3rCFLk6dB4GoYYoPGx
         56jg==
X-Forwarded-Encrypted: i=1; AL+hErHo+2wkt3SUfzfgcL0L6fKImg8WjQwjo+8mM0tVI197yXmpAOs0iSQwp54jQ3xQ4QRSP+18UCIrN0qTcWM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5BH67PSxcs3WpWGneEVqrKLVTRGp7A/wrrdGUOpsbzQdaOMsZ
	BASpY8Z5pjgcF6+RfwzndUurCnkjH97AwMX0mL+/D7WxMBs3e44HY7kUE9oqjht4vnxU1BcwWfl
	ajCuZSHVOr78rLE0GsD9o49X9OzmSkk+46ISaGtNk/QCorHcm64usW4I3PXE=
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:14c4:b0:4d3:6be7:c64a with SMTP id
 5614622812f47-5899879f3f2mr14900544b6e.0.1798444631030; Sun, 27 Dec 2026
 23:57:11 -0800 (PST)
Date: Sun, 27 Dec 2026 23:57:11 -0800
In-Reply-To: <20261228075547.23962-1-syedtayyabfarooq08@gmail.com>
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b321657.be6d0952.1f44bd.0011.GAE@google.com>
Subject: Re: test patch
From: syzbot <syzbot+0be490756ab5ac6cbbb2@syzkaller.appspotmail.com>
To: syedtayyabfarooq08@gmail.com
Cc: syedtayyabfarooq08@gmail.com, linux-kernel@vger.kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

> #syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master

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
