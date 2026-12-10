Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888614;
	b=wybvaBRZyECPBHM5rqJLisFwX1ebLCBzhVvNkhYYy7RsNe8NYAsNH+adcF80884r+zX3
	 sKm/zyc5PZz5sAY8kcdgrFGTV2vZyyts9Wrk4dkI/KQeBmOmbG/qHACJtWZcON0dogoEY
	 Nkn/XA4iy5943GM6zY/p4S2zCitT8rpBu9fAaiTFUTGf/1T0V1k4+I4YuUKnXccau+raK
	 5vcDbiX/5SokUaFecg3VfrpAPyHjZU6+36Hh5JZqVyfDzFyQvBJhkQ0hIms4PE0gXeoZn
	 q4HhtjSHbjKIwlBjzO2lHeyXhMF7o1le8DTdQIyoPf+bPQqB65EHhdiKla2mrMLWltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
	b=i7Yad/Tm+xc+tHzUo9n+rD7RJ26lwZeaRZW16SvedgUcgd02yLpZLL7HxjP0xzdkiDiK
	 kfE9DLffnVR9XlMQ4FRih9xKKrBVask4aiPbo0oofm6SyVYOY7LTI67/tmjo2NLVZuPaQ
	 md/nyUVeO7gM9rYVKI+0i7xDf6FodTSF4o2FWD7iH02k7/szIIqV4nnLG/5kDbwx4CrI8
	 iR2cbtHMfi77bDv0vcDHys6V3S/SNhZorOI9BokgGHzruPyd2VFdHRc1tW6WfPqXIiS9A
	 MvyQZ5KVMMoe347QkGaQyEbY+8deOMP72PGrOEWDGZuiodO5JIsiWPYw8xudmKPBZLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZkgH8Rm;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28247606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28247606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eZkgH8Rm
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1046728a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888613; x=1797493413; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
        b=eZkgH8Rm+Hdhx8qmemq6zDY1cgku1g5QaktczTib+oIcVlU1w4fNqtGuQgVX6ox2OC
         1pdX4EqXJaetdSqGABRXI3nSnbeBESwgdjoIP3m3fIYwssC9gP/DaUZ1HDGhzIv2LJzV
         bTMfRy+B3KEp/fnVLirOcDCnt+SADQpo1qtMvJrXqIK4mkfhaD4AXLJyJ50FxIzrK7qA
         hyTNHi0nTt3TtiulvrOcdbwbVPfT9nNunQmQGzgKnfAsLxXgb6f9khQ4zOhr0L3ZhqJM
         iqmqowghQASvBjUaLTuMbGUlRv70m0uOyWhJVdNwaucPbxJkN/3AaieR1R4ARiKhfu52
         uOzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888613; x=1797493413;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EueIr2e2g1OboTc4iyAe/LqMn5nbZz+DyTRuxKgIPu0=;
        b=0oYBs2JXNgQfWRnTxG9DPLzjxzsRMMmyG8CCDKibnVXStFKw2+S/leox8948x8cEkI
         4kdTvZJl+usGBnVprZH7btsO7PXbQ0vm7GffmUJ4GPXN8f0xknE9KIWZ6X2dZojiE8CQ
         Ham5jUhKSsQXptBiLO635SqUI2ZluhQpsPL3FUZp5Qd/gEuDmatWVlMglRTlSOJkNqYz
         QhMLM5b6ZsbhywfVE3OCPrQSnNc0F8B6QgoLInz0wfbxT3QNu7HbJv+3cNjpA7BBuYvS
         +Bd23oe+wAG1cgGtgAiNPVoPr6T9e/7yIZ9k73xXnXMkFeSyppZNfK3Y9SzvykpSKykr
         F34A==
X-Forwarded-Encrypted: i=1; AL+hErH5PFh8bnLs+vKJP2gwPxF8QQhIln7nEP+O0B/VckCcz/7kWnETif4O0IEagdxLLH1eYyKp2eau/X8D3ds=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7Qm4DzfwbpC+0rbOZfUCv3fyfXKyNUO0LJ4Loo5fyBj2lEXIV
	o3fGC3mTnLKcvMD1cqzh+ABh1Zf/sOAEA93dnCLJMPUpCk5+n7wVPhA6
X-Gm-Gg: AZFdTZdSdVEPh72ivK4kfPt8hUFSdblK4/4E+w62XjytWkqYJ77vROAGRo5l86ehy3V
	R39t2jMUskXdNeo2acoU9OSDm+rQxvaapc8vdI3vgQD2kgDeAlW+Qdnq23PXfo03A0x/a1XhLON
	z285A0eWNTtffTXfwmb2GKKPf924KSVBWT8N/XTw7mV4RrTPi3VYvJAxqnZw5N2WI21s+NpFUiT
	MCAczJCByWvH9aAVGMg/nW0VcvUcRqXKaRBGSYnancf+TtD64uzmqdXg2qufWPvYl8YbM85Rla+
	EYcKgpEGL1X8jNCYPD8ijbiu6LP1Ta9P7vb0xL63yK1gnoJibex8OxqpMzlsWRzMHgsgU6NcXj/
	tNd/yHDjUhcl+NbR3MOz+d+baMVXlkRuNlvdpL3YEXj/Z5Y/flomfa4zFAPFulOs7nje6v33a7X
	HFvdrnFs+SM2wHMNzpY8YJBSZGRWehWWaWEPLf/XHLY7FyTBhLbslRgfS852b8isuCbm2oX8mKy
	2teiPub3xgJgRr5oSUFMRjvwKyhr8eMXa4dA4s3Z3nhIxBo2KX+B0toKd1YZgHRR896KfkDmq+2
	Ms5v2JNUpj0J1iWhyXH2KnX5Nv0INS6fVwTfoml2W4Igo6X/frSAjZ6OLav1WID7jLBnV4rtUD9
	z3aGhELdmKXzC0ZN/oXv6n1rzuFU34c6pgSLNlNcB
X-Received: by 2002:a05:6a20:a10e:b0:401:1e06:63b8 with SMTP id adf61e73a8af0-41c56ea0504mr5730242637.8.1796888613348;
        Wed, 09 Dec 2026 23:43:33 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm2314663a12.18.2026.12.09.23.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:43:32 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH] mfd: airoha: add EN7581 GPIO system controller driver
Date: Thu, 10 Dec 2026 15:43:21 +0800
Message-ID: <20261210074321.385708-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axnG1S3C390grrCm@monoceros>
References: <20261209124817.322096-1-shanshanzhang711@gmail.com> <sashiko-outbox-258771@kernel.org> <axnG1S3C390grrCm@monoceros>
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

Hi Lee, Uwe and Christian,

Thanks for the reviews. I have posted v2 with the following changes:

On the Kconfig dependency reported by Sashiko, PINCTRL_AIROHA_AN7581 now
selects MFD_AIROHA_EN7581. This prevents a configuration where the
pinctrl driver is enabled but the raw-regmap provider is disabled and
falls back to a generic sleeping syscon regmap.

On the probe race, the provider now uses PROBE_FORCE_SYNCHRONOUS. The
provider is registered at subsys_initcall(), while the pinctrl and PWM
platform drivers probe later, so the shared raw regmap is published
before a child can create a generic regmap for the same node.

ARCH_AIROHA is no longer used alone as the default. The provider is now
restricted to ARM64 Airoha platforms and COMPILE_TEST, avoiding an
EN7581-only driver being enabled by default on 32-bit EN7523 kernels.

I also corrected the consumer description. The EN7581 GPIO sysctl
binding has pinctrl and PWM children; MDIO is not a child of this
controller, so that claim has been removed from the commit message,
Kconfig help text and driver comment.

On Uwe's comment, linux/mod_devicetable.h is now omitted.
linux/platform_device.h already provides of_device_id.

One clarification about your reply: I noticed that signature.asc was
attached. I understand that this is a detached OpenPGP signature and not
an additional patch or review comment; please correct me if I have
misunderstood.

I kept the provider under drivers/mfd for now. The parent node is
declared as an MFD/simple-mfd device and drivers/mfd/syscon.c is an
existing regmap-provider precedent in that directory. I can move it to
drivers/soc/airoha/ in v3 if the maintainers prefer that location.

This patch intentionally covers only EN7581. The checker finding and
the DT provider being fixed here are EN7581-specific; support for other
Airoha SoCs needs separate compatible-specific analysis and should not
be silently folded into this fix.

Best regards,
ShanShanZhang
