Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137126;
	b=biscwJUJC7r1LThyog2uoCLpbutfb2wO4122M6ICbbeuXSukE7+Chddg2Ojlme106rp4
	 SNKWPT8rgb2DwvSBeBhAb7SPi2U/GCePUt7o6dnXRKYKqyZc6TswBfioUstDZFoxn8rpS
	 xJZCqHnN8XZlWOSCYYiqp4NNPGXcBDrI58bs1Xzemej6e5MvG0ruqOetmqPQj5FnIAehz
	 RNYsIXNBx8fhlQFVcO2GxGcAQnZKnbL0RFekH6cDwXgtwdr72evSyyGHwuWo2zodGh5UI
	 GiM4FokzzVGpDYc2oZKamyaoeZJDBaFOXh9ltIsBdctGpmjzQaNN2w2niAiy8yMxUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
	b=dxBNMKcnK78qce5dIJOtyyTy8Qr+08vpc8GbVJvSgPPvEVctfLjMPz33Rw8OgqIJUAi8
	 8uMjYLvHUbiOtLY4UoawwSFiIA/DZpZEShkjbUMSue4p9nteL/l0L8HFN0flxd1tyQn7B
	 5pTOY0CUW4j1Fx+Wgfyor/vSSFa9d7QcW42Fqx9ZqPSkr5QQxoCICzELyPgG4GAkqtMIn
	 oD2D0XWcAzm0+HCOc9cWwv3wZNL4iGk55aOtlrhfiFIqCIZiweXVFOcaAHH3q3J+4rGs0
	 rVojdL5QKWJ4c5ozvwsYW8H3uGAKAbSpZuJNhRy4VcZl9FNm23NjfLNDIZ89fWpKBSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkENhnd7;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB5E606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB5E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkENhnd7
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-580689b58e9so371517b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137125; x=1798741925; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=EkENhnd7SPDSBYUWqrsTdlNtR2ik8p2f+LjJfv6OQol8o1KVEImdeOVnYqTqKorqjc
         nLZsYtdinjMzG70IH7tNEmJru2jLq8ac0AARkHf/swsDceEVVyWdV6ut6++dvj5611ls
         ikIJjNyyHV/EnfbDuIEgjwXwJcq+esSdaHQIQetHUenghneK2TzNbexE+5C3T6t5uubs
         buxm2WqNk9AE6jipaxYRLUqcnZSNOAttd5p4qPVIL5iBO2YlSqKWfkd/0xJR4I8qKvwK
         MUoJRiJAqFuyZz+Y+l6tViuHYbtRhUQYQgQIHZELbqyqJ1Avy3oeun+tVcqJEVB/2JQA
         iffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137125; x=1798741925;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUq0KUXW7j4f+fwjhBoHKDdUCGKnFwsfNEp39XnLRLI=;
        b=a6KKXqg+CyWe8CeHB/ie0tcOl7fjPglbHCrateBmB1jWl+k8JECQHKzQJRvcvXs6CX
         SQQQ/2iu9v+oOm4iCgpBNttiTFakPdcl6U+jhljvLaPUD0VGX8WftP6G5FZP8+NK0MjG
         fUX/zQIp9+DSaRZoN+ihb1LVv7AKOXyInqfxtN1OU2ssDL2wbiqLLX2gFbC5TIrVFG03
         R1C+8WpUIPS9ntWy1FVOTQTL0W9l1vBSLuJSPHd+AwHjSym+RP9pWneqJJnCOiQa6p2p
         dIQfEhPfF/Ypaa9PQjAputd4Qi1djuc0PbYDs4EQGXznPvjMjHrxIvPO286L5g/Hk5yL
         VjIQ==
X-Forwarded-Encrypted: i=1; AL+hErEW/KFVz50shQvDnXHiCr/tR2tP+i8xVSxdmHrNKrrQgxT6TEyc1bWWMu/76MNMi3JHbR1xSW2vYloucyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7IKAB5viAEggu2c48kaKNAsPvbfAnmazzzir+EGxKMMtgt2Y6
	ARvDNY3vqVDyV6zJyu3tW3pZsxZ18mTkBINk9CAFPIffkPwOLPWQGXva
X-Gm-Gg: AZFdTZeK2lXhU6fWtdoMFcTPQpu8n/vCPNsFTJI26krhNVFxIugyoPqO0wim4EpQqwh
	yw1V3mTC90EDgXkV/j4p3x19NPR7Fa+x3gYf198CiskgyPURoByrLG36V9VdrWvK+6371/iHJ5Y
	qD6kKSD9zbejgi6PIR/O9czyLQVN55BEh9BCY2gFq459mIMgF/0MYhjzntRsl2a3OhfcSw1nODn
	XDC/MNEl0VwXEN8zsGFqYdIOQV+AxLkf7bPeGYAQ171OSiW0/7eKboCQrSSAMtKFmcYH/693W3K
	r+HO7yFF+0pk939IQHEd5Qs3BX0QpPhnHZEZQ/jajpT94kMz5SaQqMK9qByY1KY+dOZkRw8Phad
	RWVgQZ4gRKqv2JhS6FWE1pTZMbDrYJ1nC2zOM1XhVEefQGxzKmkrpvKiieLZRwn+JVOqE6Vglq2
	4WDCZEdfjqL5ZzSjrdKEQx55eAQJe9swcT5hMdJGQx9p6L3DQhonLUFp2mLOfZEQsXROyTE9yvN
	UaGKwlsXGvjM4gbtdSJkaFdlKnjXWVdfLcKylW8aVqyVIWfLV1Sb6VLaPXx80ZeM08QTv2BnbZD
	DoIZtX73ZTaOacISEocy97FueFmuJXKWBelRQIKDg0YklwNd+7KvkLPRSQ==
X-Received: by 2002:a05:6808:1903:b0:586:73a8:c8bc with SMTP id 5614622812f47-589a334e2bfmr6377601b6e.25.1798137124747;
        Thu, 24 Dec 2026 10:32:04 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585664cfec9sm12696755b6e.9.2026.12.24.10.32.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:32:03 -0800 (PST)
Message-ID: <ad7b5701-4d8f-4554-9ddc-b97991da4fbc@gmail.com>
Date: Thu, 24 Dec 2026 12:32:00 -0600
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
To: lorenzo@kernel.org
Cc: angelogioacchino.delregno@collabora.com, deren.wu@mediatek.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org,
 matthias.bgg@gmail.com, nbd@nbd.name, ryanbrue.dev@gmail.com,
 ryder.lee@mediatek.com, sean.wang@mediatek.com, shayne.chen@mediatek.com,
 wang.zhao@mediatek.com
References: <ayZxR_p67epCvZUO@lore-desk>
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <ayZxR_p67epCvZUO@lore-desk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Lorenzo,

> >  static int mt7663s_resume(struct device *dev) > @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev) > 
> mt76_worker_enable(&mdev->mt76.sdio.net_worker); > > err = 
> mt7615_mcu_set_drv_ctrl(mdev); > + 
> mt76_worker_enable(&mdev->mt76.tx_worker);
> why not before mt7615_mcu_set_drv_ctrl()?
>
> Regards,
> Lorenzo

No good reason. If it runs before the driver has the chip back, it only
queues the wake work, which waits on pm.mutex and does nothing more. I
will move it up to the other workers in v2.

Thanks,
Ryan Brue
