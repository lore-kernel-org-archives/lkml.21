Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643730;
	b=HkDHUlGRmxViXyg/7TXsCfuUFVNRkOhTEvAzHn0g7M4g64QkWFDJNy89FVk/evhCSL8k
	 6VjIhvq/mBHeyvPlv4TvjBu0oT9wjgjkqCsEdTAx3AKFVeJcHSOhn++/KGroLpq5ttZeP
	 fwN9PngFlTMsJKJgbaK0Tcix4A+YdtETJBw3cDUxCWrfQr58iWFg49jZdsXx5jQYLSMVd
	 ob9w2k5vquWJLhOkFjDPj9CVelc0VwxhQEZXSsnWbS4tltme6RO5ITl7M4/aXE4K/hSZf
	 sS8R2u/aqQ15m5RCNfeXj8WEytTmlX27ikNUIM1RKGpdE4Ocm+YpZkcjGzMY/0sVM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
	b=hyqr3HPZsq6GSaQniOamyC/oCaEkUV0iS7QDkJTY0VQafhqIzWDzbyO7XQ30X2lmatmJ
	 kv2dby8vNrIyC3WmW3Ree2navxqg42nAq+zDMVIsOLfSkVLG9OrjCpULYRaFBrXB7qyvO
	 iRYXpjiWjH9xRlXXuVDNoQMthDEiWpbpRZjDn6Se171OoXrQZQ1nYeV/O6lcmgMvsbAAU
	 MsAmgYrI26nEPgCkQUajmJ5aQdUSn8Q+FcRez/SZIaZZkZvtZ6tC4a9de8WfF1jO6qt/4
	 SVWQWZjhzfXaC7np8k+/+xg+9ofw2V1RjTQPSgdvdYdJzmbukbbfFjPhwaD0DCPvy9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F39606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=ZBxvEYFr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21259875e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643728; x=1797248528; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=ZBxvEYFrlJvLP5lN691QzHYZZRj6nBumMIrsGEm/uDvf14QHV7vMjz9/jQR5pXt5TY
         s3786jA158ba1o8LH4dzkMmWtZsqu9BIEEs9BIpyNXTCEcJFCgy1eJ4g/qXK2ZJSrZkr
         QHbaIZ+FbxuNPCARJ/cS6d87y6c0Dr6hTksXXBtDCo6J+V8qHwdxo7wMUSs/kPIPHG4b
         Ub1/gEa5vj8g8ezXq27GepxgIE527AOHQOmXah/V3VWTO+LGwCnN59dpO+A75C9DAbng
         IfYUMC8kR0lFxFq1tmlgcw7ZJJsUM7+4wZch8qQ7kG1OsEtDuCeH4vbxG1zuQAnodCGX
         +sKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643728; x=1797248528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=w0LokD659wc+hktikFLsMWHCVZ1H5qv61Z8DamFEsLVNqGgKjZqlnnAAxlrkfXhLAh
         o7DB4n1mboP39bP3sHEgHSpb/J+3nTTOBQgdiDfXUA4RmmJ/GxaodHR4EgXt5GuNMYX4
         /ORadq6x2BGClWIFfMJWFHqZXLNdGzjDLZktkj2+K4ddg7dvRlJiJ1oUt+nPwb2gaNbB
         uEpivCPi9EVyhkBc0UexWa0MY2WSIi4Ult8iGP5JVttgkhHw84GU+wR867pban53j+9G
         jG7LglImqbXBZdQpDX4eLhDP8nDpN+wxSEevvJlWxidqlxxE9Nyms6etM5ygtzRazMLj
         sI+A==
X-Forwarded-Encrypted: i=1; AL+hErH77TXSRAN8dmNEBIpHiFuwWQtBpIFlrQl04XL5qGTZv0M0cR7wFa0s+P6Hof+Su0ayXNs/Nx9bW7n/VcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vA5lA5jD0mJyaZF8oK3OJ+qFw4oP0XF/TkHNLIyouSKnRgJaZ
	SgYsPoJo4OSYmCAT4l6OiFHUDCnCwx2heTQExzfrYrVIgeGfcwgLskH6ujXX28crvmE=
X-Gm-Gg: AZFdTZd1K5p4yNz6HxcwHJbEZeN1H7H+Sf4FgLYLR8OFDu7mZutfAmPUGoP9axsmiFi
	lo93HY7mmp2DWyOwg7B8Z7GW9OrY7aZ0J9uQoc0ZAJrUMzCDAeoNmcB0rC3289WN2cvGkawleKW
	4db0Ja61mE9oS55U4Npk2Sm5Ppu+P9Gl5pvEy266ZN+OsLZh+mh0qmGEIj8+VIuRdWxoRwcdo3R
	44khU9G5F4ozliBo+I1wtO/YQecLzCfcKzKwsJA2LHECa6Bb6u7IQYS1j2lpBzyO4V4e0bgeNBi
	SZsst+H/+t5SyeJRxp7gAalkAQjuN5vzRfJA6DbFtJjxuVwAKCCfNYLm2JZ6wL4aqAfkMk8V6I6
	feyDUvsUlhYLRyuv5B0O7WNkv9S7KIqeeuOj2KKJ5aTN1u81EKOr9u7lgoBVGIwxZaL0LpjLSqq
	mIc1K17EM97Ex0SsQ2pTzCPY1Hh45cJfrZMDCCCDvPaDbH+Hrv0W3dtGR+yTYrCvwRG3pQT6F5z
	8SgBUFvUMIWUVqSOduL6Rnj6p9yD4ch9HNIZmEZGLt3E8Wv0Fl3M7jd0ZSzq7kEURQDWlXFKVJ0
	BAipQJK8CsrTe8mBjdF950Sz3Pw=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr189962655e9.18.1796643728367;
        Mon, 07 Dec 2026 03:42:08 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm375028235e9.12.2026.12.07.03.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:07 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:46:10 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
Message-ID: <axacgvjxg6M6vZZk@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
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
In-Reply-To: <20261201090717.2470936-2-wangxiaolei01@kaihong.com>

Hi Xiaolei,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> is called with the irq descriptor's raw spinlock held, and the driver
> itself also disables preemption/interrupts while accessing the GPIO
> registers.  On PREEMPT_RT, however, the gpio regmap is created with the
> default spinlock_t, which becomes a sleepable rt_spin_lock.  Writing a
> register field from that atomic context therefore attempts to sleep and
> triggers a "sleeping function called from invalid context" BUG.
> 
> This is reachable from ordinary userspace: requesting a GPIO line with
> an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> so any application using edge-detected GPIO lines hits it on an RT
> kernel.
> 
>   Call trace:
>    __might_resched
>    rt_spin_lock
>    regmap_lock_spinlock
>    regmap_field_update_bits_base
>    rp1_gpio_irq_set_type
>    __irq_set_trigger
>    __setup_irq
>    request_threaded_irq
>    edge_detector_setup
>    linereq_create
>    gpio_ioctl
> 
> Make the gpio regmap use a raw spinlock so its lock matches the atomic
> contexts the registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..99566a25ecb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,

Shouldn't we use .use_raw_spinlock = true on rp1_pinctrl_rio_regmap_cfg as well?

Regards,
Andrea

>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> -- 
> 2.34.1
> 
