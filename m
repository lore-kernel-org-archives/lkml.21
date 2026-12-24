Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126483;
	b=W1AOjUUrggURWELcAce0rvF//HT7lFxRSdFgAB84Mquj3zmvkKQLrxMnBap7d0S4JvH8
	 hRAOABJc/AicpIC/V7EjEm3y0Xz3s1MBX8S7x/dx/PEhzZgBjzTqA4OKko2UGqZweUPNV
	 HgD3VjQo5PdZRcI90UYdAAooq2ETpHQo742AgfFykQ9JVpaAcVHD3dpjwRmWmcFPOBl8L
	 CThlN6BcdEydBtUR5wylul5MvpSBSnzy01idvV0haxY/BHAGJrASZ+9B+mU8ep9efeBG8
	 /8eNwzlFOt0mb/eerUinscYotPIRcr124t+zo0pXoNjUzwEAdfOnFXhb9GcrBeElTwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
	b=O50XThx1b7WAPli8DgZbsbYBoJ5fg2i/UTpa6d9+EJNEliz2tuKIrnC2lVyf4DgM+g6M
	 x8No45nrxYTduEn/1L/Ujo1wsjrepGeeottqs30N532iB84wTYxUutS/ZiAZw5QAktL1x
	 S4lNy+RE8zPW+kJB14KpKMiWAIUn6b9ATG0dHHxkZQBssGtTrLrJ2p4G657I2Ru/X1T8T
	 ur33TqRzgmi/Uukq6fCTImjGiwWt8r5b0tLKjtzLQW5a3qwtUqu0kCYjJwz7pWZP0yMIB
	 zJaTahrk/tLG0w/nr5uM1sScfSOrSV8PXOnGAe95OcRn+GXXaYMhzOogxmvyi0CfSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2FD606A338
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2FD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f13c94e364so1305017f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126481; x=1798731281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=Jp07pAq64O7uzrb/7SIHu1AwE8IDEZL2XJ7WGtS9pufJKO87SgTGnZ1M154jyEoK5U
         UU9av9MwhtWuKhWmuf9Uk31vFgs6RLMSoJFtI2zDOGqKMUHEK3w8c/D3caSBBoFYuRnh
         WwKV3IU8/IVyA0Q/4fTjqkg69DndO9LugPd9Ld7mPfFwFn4oZJx7IpKBJQECrGQ1MSVp
         rncFLyt3RgFvVnonU239g6UT+brKxY0YWdvA3MToE7z6PavExRI8+uBR3z5VjxLia2uv
         yRElmwbuMFLAfXgta+EYm7Jtl9PQAM/vkemU0m49mWa7coYjhlO+Z+cjb8hEvmOhDLVY
         pTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126481; x=1798731281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=o5XXAQdVnXIteGcMFUJy0hwBAMTUaxL1/yDbaBGsDp4AgyZUrKE1WNqWoULs4obQPY
         PVKQdQtpo815DchKTktc2/4Imry32Xu/Gl1TK8qigasxhaWq0kgSRSH/iIla08g+GFdX
         ohbj8A8PVKqXGk7z+DNNWAd3O+xCWVJYuUsGUtqzJitzKYdo6OWZ3XaAl7z6IVPsamwr
         qyMw3qqfBDQC4FsKwYlLEn7DTi0X1d+43C6oTa63QmEUOo+CCPzZf43khxkeOWqDv7Fp
         iHBFPHPtBr8iDnGv6Lu4WmNFcATtXuY+F9jK0hvVKSa2TD2WXaWUnqN/40To/anz8fWI
         WByA==
X-Forwarded-Encrypted: i=1; AL+hErHzRGY46QjYn823vh35qGdMxJZOUIfEMplw9mJD3Q+IdtfyN6fpJhszspKhu+/3CgTtndaxUQj2/47MtMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFu8lf3zXZ0wBdnlyU5bq96a7GDBS2VZ2hhVYYE6Pd+0ktbk6F
	qxjj1zAApL/B28Ty5Q0CTMiFLBy7AqN05XOAuHARFD93e/R9l9ikZ2t9
X-Gm-Gg: AZFdTZeIVs8FD1uUAvQe3loSY2l2U77KUMl4/TwhVdik955H0RI1WYYk2vczaf65igW
	82tdWOPJ0gbBGd2ps+Xg1XZH57/ttGCFNQOUBm8BeVV3bfgJcm4Cc2mssXPliyn5hctIlOHk9fW
	6mRJGQ+QsJeOmnVXOE98LootjwBqlJCun7fsi0RtRupRyeE+GUQFZ+SgcQG9S8MiMbT7f2oEH9L
	RxxOEbFQM7Vpdm/d5OVaLdTp93ik5SIBThqWtd6x9aTebLTeh/fb5GDOhEyHuK4iBrBXhmvkKpy
	Ph7msNvWE7kzgELoO1ymxJmHLp2VGGx3S366q5xbjLBRRCZIhxh3HCVNEpcym2/Aw2akPTRSS5r
	82UjGdViGSjdLPWptg8GuRJ+ygYD1nmDXqHYf0+IdWpNHhNixP+07N2JvrjcXyM6zQIQOStrNFf
	aeqals+eCvIYzZ/8f2Ag/23riLTQwWKyEmKLSUOhOoqgfOGM9TbR5IQ/ZlESL7AIXCLiPRW7zyW
	ss7vl4oCGrDiLJZob7P4OmoCHxMkIjzp1BGhvuB76TMh5yR1qMwC2zdEKWGequswd2Ix2/df6pq
	eDtzlYQeS0JOGEC+VCYx6UYFYk43GPLJAT8zjnS2TSI2y0yDeG6sPRey
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id ffacd0b85a97d-4effbcc109bmr17604128f8f.24.1798126481338;
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:39 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Thu, 24 Dec 2026 16:34:36 +0100
Message-ID: <20261224153438.320788-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271251@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-2-mehmet.fide@gmail.com> <sashiko-outbox-271251@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
> sibling controllers that share the same IRQ line?

Yes. v6 drops synchronize_irq(): the handler runs under slave_lock and
i2c_imx_stop() ends the transfer under that lock.

> Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
> flush the posted write?

Gone with the call.

Mehmet
