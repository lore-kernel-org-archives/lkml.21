Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122000;
	b=Cu5wG8n9KAxQpY3MPdlz94C7ZGxrIWYfgikWjRhJqhUm0D4N57vH8qrVo1jDS1ZulmFk
	 znbmUet65ls69+lXksZNZ65quD6ls0EWNGgBwQ4RzWbVsu5hl9mTRSnytKVjm55ywwNuf
	 UW8BzO8WX+m53zr4Z31ZF8L5hb7mhHbSZ1NCdgWMpFGa1rhZ0IVvKJeF/fYNb3AEHDgug
	 ZXoxpis73YQ5MnEm9Q2riCWvmm02aSqIuax1AecsEtqezcps5i+wjY2J8fY3hk83xTzit
	 qHOMvbw/z1xU/Zfszd2K1osWXrd6BqquG/KuBJ0pTspoSR8Yzex2BVYyD35R8eNa8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
	b=QHNM+8HuxUO1Lrvxk7+0eaYLrwyOc8yCC4twH+qOGa3Dfe/HzRUPLpbQE4sMkS9jM23N
	 dtTTcgfVw40ZZSX6ssu2KJWM9124nJlJWBLdZK9ysaE57ItA3EsNIOPD4lDr0+agCr/xW
	 qZdStkhVPS0GaFIn2hEI2QrLbx/ElSVzuKYA0j+yXQ+qWFUSjfGLAl+rsQInyq9ygCxQN
	 h/sCu5J0Jg6ZJXjATNCXYSqmZw1izfcn9F47pFRwAP0ImDRnRXdU/YXSMvd4UNPKU0eDn
	 GlAO/oL+1cVD8JlkXsvBj6cnvgb1/GmEsCYnjserFmbL7KQSJLCJSeQfO24zU+l6yuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCsvYdj+;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F328E606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F328E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bCsvYdj+
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so2682564c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121999; x=1797726799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
        b=bCsvYdj+pIN1ZcRBc4Uc1q1p3f+9WUJ2ImP48sxxkw+e62M8/nVO6on6l7BW7+8Wp+
         rqZKvK6fdSvpOydA33Q6SJZdmsezuEWedxUFAJjeJXP9ksuwNgmEUSFq88gtQs42G1a8
         9eHtnQHTa+CAJfVTOGXB17Y6KWyYS4cySM6bB/UbreBcFDquSKgyZAIx4fMGSriqLQdf
         YXl5m9gInd6RM0oyLzZKS4lC+J37HYNn84m0zcLE9lQTXviG/ogX3DbGxcfxDeAH/ovX
         raRTLCSSY/38zokv4G52rqqCZE0Zu6K9I2iquu/Lctjf46uCrV3XyS48XCatQH8yiViu
         H6tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121999; x=1797726799;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Yt/kKY3/p4CooU6HOxd5GjNr/joGxqMACN1GH9juH8=;
        b=KKpcjKrShPDAtJxe9Ke/yw5Zzmeb6Gm6tXkDB1I6I0RtMsv/yogSOwo3Ne5iZM90Vt
         yx3a6C9Z0CLZAy+TOOf+NgnT0vzVUmAMwIVyRpoqp9dCf3fOC+H1R2RUqa+wWnRQhej5
         bW6Aupku8YFDjU58U0Nq/tegc85ELYVlopjMClD3OYVmAwZes+MFc0YjagAdwSCmIpDX
         V7FTGmmnBNlIC6YslUxZ2jBsJDBErk1IpArCKqpAoOyJ++QmIm228ChL2MEPOjDB0BWA
         6WGFySJICxgZ7jCLSQIW99hLXxrKGdyM4oxusUGJlOZ/5om4ySwllv/6Za6VTzOvd1Sd
         mN4A==
X-Forwarded-Encrypted: i=1; AL+hErGEIkSFR1dt6cf6gXM5+OJQeZdP+q6VMZ8xelL6qLJFLVRnyakDEI0T1ioKsTwt9bRtHANV+pQeRmUCyNA=@vger.kernel.org
X-Gm-Message-State: APuU4Z82VVFGnTdw4ZTK28POiql00O5OERCPk3LZHHuZct0AP1sG6+G7
	7/QxB1JqiUHjx71aJ+A5Lt9Xh2BruqSiPzr9ozlJQuqeHpEOj1Tavqvp
X-Gm-Gg: AZFdTZegBR5dH78hGaDFstCUMp+g/mx2IIgA8xlV2OREMwr576Ah6GB8BPSzs4M+C8S
	ZE9UQ8K1uSxggA/+7m/Oijq3oxVpY0HScxUcx4mPqAMVtw54hJjIulvuQMBoYgMccJYO6PVVOd0
	QQAaW82vGlAXgK2IcqkjyYgolaK44kPrhCUTefTnTniqQeyMT0n6CVTHdUonk7E/Q9NFBrCCyfM
	Je5tk03Xb/kyxc3PQr7jRKeK7thGuBo4kWwoQbj4oKwO5niJ1lpgOn0cEAnNKBZBXwDQ8+QdvSb
	dqfVRYTV34QmmsCWeSE/LeKigRGlKbsfH1vga6FagyZnBLiINxUOpJMW0br92fSQZEyrv5zR+JU
	QN+cHY5IDTUgRREHIq5ZUz23yViWN6CCN0IEXfLaQEGQhaB8/qJ5DrM0C2ZDurVPORzr3Liicp3
	8CYUa6+Leo79naCaYOsGGQ+TeL8c5VUdgiSY1rNHAnNu9seh6w8MSBzMiNw6vY6KAF/Yihs/HE1
	d5FMwnGDL3e0pMzdF9aaVWLN3VzEhzTH0jPA29bDjDvT5WNq9uf6tO1kOhccNMnbv+70KCN2HKO
	QpL7NFI3TcjR6KW1flkP5HfT6QqdGvUPH5GkeMqXGOhxhlu0tMbkc1xW6iyHUuoIeL6F7aNRkwi
	2p327/d/RLqjqJxYhdCiR8pSVpdlidx+zG6sNToSJjL5K/r7b7O+rsKtonrtfsoBumtzksDx7gZ
	Ys7TF0ZRuZSZAqfaYf93alR6R6BIeA2vJG94ThNtoZmhGZCicHQnbT1wDPicedLrA=
X-Received: by 2002:a05:7022:b056:20b0:1b5:d171:ef99 with SMTP id a92af1059eb24-1b621b7b828mr1993588c88.27.1797121998947;
        Sat, 12 Dec 2026 16:33:18 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm11449084c88.3.2026.12.12.16.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:33:18 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Daniel Lezcano <daniel.lezcano@linaro.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: nxp-sar-adc: init completion before request_irq()
Date: Sun, 13 Dec 2026 06:03:11 +0530
Message-ID: <20261213003312.225414-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034917.2884217-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 11:49:16AM +0800, Yuanfu Xie wrote:
> +	init_completion(&info->completion);
> +
>  	ret = devm_request_irq(dev, irq, nxp_sar_adc_isr, 0, dev_name(dev),
>  			       indio_dev);

The IRQ is also requested before devm_clk_get_enabled(), so in the same
window the handler can read the ISR register with the clock off.

Wouldn't it be simpler to request the IRQ after the clock is enabled,
and put init_completion() next to spin_lock_init()? That covers both.

Also, please cut the commit message down to a few lines.

Thanks,
Arnav
