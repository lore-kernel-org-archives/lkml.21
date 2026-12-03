Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309837;
	b=uANBAzyFMI7VyPN6bQnnXAv1mow+7Q5l75buJfLpFEUhE4+eU994FUalKXpmPXIdeByu
	 kpleqkgj4+U97rMfhDI7BUKjWrKRguKihp/S98wGWXGFI3a49VJvPO54qClKFeX+G3XcW
	 ttyfazwmhVMUuBgporQrc0viD0WOzHx5y4YgTldHEQJoIStmBlgu3/PmDZTM/XB+hX8z4
	 rqQG+D1G7cZIsmlI0/N9okf1OyQzhYFM7ANHdaTp7nIRLU9E4h0MPzvpy5HRkkklCHsw4
	 HoZUOVS1yk328YyFzxoVLCyYFeEX4gJEmyP0mhK7s3FELW3Gl40qYw3qnXF37SPyJPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
	b=b2jD8/u2zMGrapMIQsMw3Erb/VJBTsx3jANFIsHFWa+HTIfrJm3MlN+J/kEoIJRumYJz
	 yKE7N2GjfgkIZZAr6Lb2c7EOTE+Rd0fWLKeCus53bmMsRjXsDktQkj3dJAv5laO0GZuOM
	 utxlFWCHzgRT7l/6ADhgM5W0n8TfcvVv1FiY329Dcbg018ipoqExFC/wgdgZM5TS2Hzsn
	 FN888a+s3/smjZ+adD87H2yAnpgnibCK42dYudT+yS6UumrtHvdC1wxih489b7V3GSzb2
	 jI866wfAuYtFXHONC1MqPVTUdbHhKi7RkTDWknidyPjn58RFXk/dYYvYDD32YCfCTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLvk/GJA";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07789606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07789606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLvk/GJA
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso12665712f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:57:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309835; x=1796914635; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=fLvk/GJAxNlgaMyiqINqgJVahm1ScAyv38g9VBcDTopnmS2UtUVQiC+hPUDFaGj1It
         IDVkoTIaxVjw2uJweBpdhlIWF9Y6l5wH2gs9BqhYECVeB2lEkLc9nuOzVZhJPwr2qwEX
         az/Zk0Wm9PtwQP8vBLh3f0CGHXZyy3ZfLn20Ux0Z+UYwXieYbUeiyi6khn63JOeOrAad
         rlhRajeq0CszUaAIkC29i5uCZg7Cr0+PeM6P+5BuWEpxBYy1ok/hLCzd2IT3n0BCn5rw
         uVrqZYs0K1chUeMG5tzaJTaNgdNRi4LtQrm3bEfPCM7HmsYltHW6AXyCbZxwIGLxmR9Z
         sznA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309835; x=1796914635;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEBuAPbXxTBy40Zr3qVl7wajK1QVnk+Yj/VUCWebQuU=;
        b=WT+JshIQHKANGD4PGdZ/TJ9Ygp5zJQR79Y9iwbmnjqSbyXEtntzBTt3PJ/mPopF9oA
         5EHpu/pYE3AP2z5jdGrJTb0fcnjHMCIAYoP94+XM3prXrT1fHH+kVlYC/QkTtbxnMfrI
         cRPTQErwGzAFJxwKYL5hgrkN6raNVBmaSp7E4n21thOHRl/bKxquK0kTM11QnQzOLKxp
         iMegv6gf0WdTxmiJG1TS/rXYrCjVYR7QajBo9pQO+JIsNVbpyVMg+gDEt/54/lB/6fWG
         7IYIx7ReGJLY2Vcqm+ACN8l1Sdec4vdkwmBRAkJ4Q1xTHluPOnqoW/e5gtzCQPB8fvjh
         h64g==
X-Forwarded-Encrypted: i=1; AL+hErECOovR34byKbAmyyFbuumSGzWp4qy5Yvti2SVsEzgpFJknZVio30G3Jy77TgJrW5AqgJoHkYtKJHQrstU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+V5ziMSJwcKZzBd6ZKQLMj3TVGxGXRTQJi0XNAkaPmvnVH6++Q
	K1HrjVmIlXL2Y0QK849JZZc1irItU97f0rfAN8fqouZ5LGVj7KF60TI=
X-Gm-Gg: AZFdTZcoSBq7PQKtwk9cUrCXEfIQSsUA8ZAiNXywKh45FFg8ZKLxiUCzZNLohyRgAnH
	Ld8+/QyTO1ctDK8Wj0QUQdXPWkpzapZuFCTJOW8KZx7u0YLhca4vViTr/mvIyjuAAjo6ScPUp4i
	7Kb/Tba2eX5HBzSMrpWBHZ8MZ1qfoW4+O+zhn9YkhSaiRo63ozxjBnibnnarDFEuhK8TUhTeIYL
	unxvWNaHXVztsNWFcU8JyPHfiEqmZwHbFcP0UgnQhh6gttFRw04mtCFumoeBxwqdqMEcEe81j8U
	W2/WXjlN/wSMRG+R+u+rUakbmcdFnRfF1EIpttBTq5MM1Unp+gy4TWHDyV8oyOdhxGIt2oeWkEe
	PNMSMA0T5zCWcBuGa9WU/ZRTPTaNPta6QLFHjEANMUCQU4FvkOqQ6/8mMlZG+vdWDl3pxzgTvP7
	xHrmoEhhdE5pl3SXfRP4mxGD/DU51uC4sqQrxed0Dh2lQKNjtWWsKLXACMi7Z0EXBDS6MvfdLIW
	/BqqYhSTAkAfNYkGDjEDRo6htMwPKtxtkvn9v0WeZA9JwLbDuuPKUkMP0Z4OywCGeZpZHx6fl20
	NYlnHRLf18MNwnT8ZxfXMo3m+ULPWC/1t6dezw/xtu7iGRcKMuOJ/5p5w0QKCTZHQPb8wkRbKFp
	7NHBp
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr67801061f8f.27.1796309835222;
        Thu, 03 Dec 2026 06:57:15 -0800 (PST)
Received: from gm-5411.seco.it ([94.32.53.128])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm86982649f8f.8.2026.12.03.06.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:57:14 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: francesco@dolcini.it
Cc: andy.shevchenko@gmail.com,
	brgl@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	emanuele.ghidoli@toradex.com,
	francesco.dolcini@toradex.com,
	gianfranco.mariotti94@gmail.com,
	krzk+dt@kernel.org,
	linusw@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH 5/5] gpio: fxl6408: Add interrupt controller support
Date: Thu,  3 Dec 2026 15:57:09 +0100
Message-Id: <20261203145709.23443-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203130516.GA189372@francesco-nb>
References: <20261126180315.98034-1-gianfranco.mariotti94@gmail.com> <20261126180315.98034-6-gianfranco.mariotti94@gmail.com> <20261203130516.GA189372@francesco-nb>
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

Hi Francesco,

Thanks for taking a look.

On Thu, Dec 03, 2026 at 02:05:16PM +0100, Francesco Dolcini wrote:
> I would suggest to look at the sashiko findings.

Yes, I went through all the sashiko findings on both patch 1/5 and
patch 5/5 and addressed them for v2 (dropping num_reg_defaults_raw so
regcache_hw_init() does not read reserved or clear-on-read registers,
and reworking the IRQ and suspend/resume handling as noted below).

> Anyway, I had a quick look.
[...]
> > +		irq_chip = devm_kzalloc_obj(dev, *irq_chip);
>
> this needs #include <linux/device/devres.h>, not slab

Good catch, I will replace <linux/slab.h> with <linux/device/devres.h>
in v2.

> > +		irq_chip->init_ack_masked = true;
> > +		irq_chip->clear_on_unmask = true;
>
> Race condition if we unmask an interrupt with one already active? The
> register clears on read.

Indeed, with regmap-irq, clear_on_unmask discards the value read from
INT_STS, which would drop a pending interrupt on another already
unmasked line (and regmap-irq also updates INPUT_DEFAULT_STATE before
masking when reconfiguring trigger polarity, as sashiko pointed out).

For v2 I have replaced regmap-irq with a custom immutable irq_chip and
irq_domain that updates INPUT_DEFAULT_STATE while masked, saves any
status bits latched on other active lines when clearing INT_STS before
unmasking (waking the IRQ thread via irq_wake_thread()), and handles
RST_INT and wakeup lines across suspend and resume.

Best regards,
Gianfranco
