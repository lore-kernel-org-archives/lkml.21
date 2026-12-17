Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491776;
	b=JrPMqWlIjg+LqorTd8Qd2926yS+WY/LNfdEirULcOBmBvW+lOCEDGsnaaX3+1jmFD5OK
	 vmgmnJePZtHqvdEnzpwX3aXrrRWp1kXCHMoufSgfY7Ob789fAovuScvDxTkMBkWom2kic
	 6p31IPOaeaP/ejzkPIVr16IuWTjDsgDAUgE6QfAsoL6eZEeUkwsNthuBDyCOWo8IHsLRJ
	 qkSLJ3E63jiODjKvO3Q2I5FAIHd0EBoliuwzvO1G0C/ioH8So7xXrfKvrQ/tu5A2bia7T
	 cfEGH2/NmrFF3vLCayEywCSozWiIu/tf4MeVXqks0ws0G5u4cilAsBuBX8Cjw0RkFTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
	b=C7bkpLF/rU52cxQSYftvgpQ3vwX4U0p6pm2nhfe57TkGSS+wpHJi6/g9hQHawJ09ebpA
	 MNB543sgmDZ74sdGy9DYJzz/lrFtq4PUUy7ckCefXSXa2z5QnzONDgBaMEwBO5nvt+Cca
	 rVAP4h0d5vMxf3c+oIdfJygn2DrIoc6/RjvQxZBFaur77KuxYKIx6/OBo+QvNfdK+7pNy
	 /AtLy03IU4k8PDki7zyOZuTpF8oQRPtHyDmpgieRT/yWYbSKefA1eK274Rl6wd0KW21m4
	 6JEm50VPMMBSHspW58Y8MpT/9TkPR/6saSTqMzhBAaajcqKA2gy8oK4wCxavH0DRf8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lD+MfN;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FBF606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85FBF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q5lD+MfN
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so2932635e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491775; x=1798096575; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=Q5lD+MfNZoI4oMsrGsWcECP7Hr27+qXvBg/pgNTpBTueDQ8VZaSQPMxJoGOfL+Fjo6
         ors6ZxjFGqwz4vE8B6zM3hiw2l+NlpyFHSAL1YJFIN1CxNJkvJwt6eZUCRlvNaphM8lX
         VcyYlewgKbJCVNUK4IRGr7KesY3OQ1tckGenhdTtVggCTzvbvcwO+66Y+VVry1UyMybV
         Y/N/sh6tLmH51Zd9RM1SkZDiC3QMtHp0CJPgi0xOMOqM5QdFPg5u4XqDI2xOfzI/Z30r
         W/pzmxv3L8bpKHINsh0nLxHfLISB3cRI2gTzf0EFfQd9XUkaPqFHoMyaRbioDRQDQ2f0
         PNtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491775; x=1798096575;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jo6DkyFSya8iV2FV3iPQSsIshjVUkZx81V6kGpj+W2I=;
        b=laGIzAW3Scd19iw5BgbqntwYJJNGmBpRW9Ob/IblD3O1yl9XNIhHF52UntAdkTtvOf
         EzmTn+xKEMgVM6cED2gCaVo7RfcMndaafxyXzP8jR8zB6Mf8ke6KyXaVVdUPY0xf02GB
         y21ZIZXYrNgb29v8dUu0AD/H5to2ZWYJCNzJJlgHiXbaAnmeeI+imvQPJCeTIzEXWbTo
         1Xmavoh/It+jTYU/T0VnQQuEqBY1Z3fP+8oC3kTkM3O5Xgnu3JmweAAbtXihXjiaEYL9
         TchCfbh5pzvKl17v6aK8Won25/jID7jpz1s7TlWfRKds475IKkQHY3YbQBfUO1Y/uagr
         L5KA==
X-Forwarded-Encrypted: i=1; AL+hErFx0uQlRei1IV5PHfwqsN/Tew6yIoEzov6Qu3wNpDX+EOzOxpn1w4oCHjnPcSrj75j05aY4ViXm6aGLSFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmmm3KksGBXg/fndIDsO617GQSl96BvSPNakbhnjPiiRdRBdvp
	CeHd/qGgkDHEpkJerIj86jLvGYriIHF6eilRQ+OWaArLnpVjIYgIvaOu
X-Gm-Gg: AZFdTZdh20+von0F4O0QyY3eOldgJ0WcNMo+8x33RKpkxETQPKzzDC3SwUVQD4XeiqM
	GfuH4GuOWgOCsA/H1I3ViBis6sm9znxU2ID/yzy7K/LDpL1oZGtoSWMFJkgkR0Ddanlz9DGgirW
	aEFYw8nWU8/S892FzCL3LxIvf6wodGxke+95ZzLvi3PdrkxyjWpXezmLuBTUOCFkFlyr4g7zTo8
	qGRj0owAA4wwdXIBLnb9Y2DTBcO9t6VYHRxMxyNtehrVK85njCr8V9kX4UL1SwNCpQI7nNd8wiE
	GPB8DmZUH8wrXXcK11q3eZcYbnDZ1QabP5aUJWu+wXXAuvR/IXfUZZrIQeIskQQ5EdTjCcTzUQL
	zHbOu4xXZqT86F7HZ3qSp8LS7IbIDica6R/5QYNH2Pfg45RHzM0Nem5VP6jB7lcBg1s9r/zLilg
	84bPnoBqj5nA0sfX7DTgPg8Gr0cNgQLj0VxOEfiy3YIuNBo/JfmK06PlzuHAhm35kQkq19Fmg3h
	sPa+5Nvucx7sngdmG+ZrLq1OLnpgwFxp+WwZIWPRtaiyqu3MNVuLyoCTFyh6F7hDejkKhCs79ow
	zwQMK6xQ25apyJuiVYSKsgpfu2nx8TskEDDeygqRj1gSgQED8dTlmPGqsildCDQ=
X-Received: by 2002:a05:600c:1d02:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bd9e0b40b9mr14416865e9.8.1797491774768;
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm195157305e9.14.2026.12.16.23.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:16:14 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org
Cc: lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	lee@kernel.org,
	u.kleine-koenig@baylibre.com,
	ansuelsmth@gmail.com,
	mikhail.kshevetskiy@iopsys.eu,
	benjamin.larsson@genexis.eu,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Thu, 17 Dec 2026 15:16:06 +0800
Message-ID: <20261217071606.366715-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216092244.125599-1-shanshanzhang711@gmail.com>
References: <20261216092244.125599-1-shanshanzhang711@gmail.com>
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

Hi Linus, hi all,

Sorry about my previous replies. I used an AI tool to help me
organize my English, and the replies ended up sounding rather
robotic. I also didn't give enough thought to the architectural
questions you raised.

I'm sorry for sending duplicate emails as well. That was a mistake
on my side.

I've decided to withdraw this patch. Please drop all versions
from your queues.

I originally found this issue with our static checker. I don't
have an EN7581 board, and without hardware to test on, I don't
think I can properly address the probe ordering and device
dependency issues or justify broader changes to syscon or the
driver core.

I'd still like to leave the original finding here in case it is
useful to the Airoha maintainers.

The EN7581 pinctrl driver obtains its regmap from the parent
syscon node through device_node_to_regmap(). If the generic
syscon regmap is used, its spinlock_t becomes a sleeping lock
on PREEMPT_RT. The GPIO irq_chip callbacks can access this
regmap while the raw IRQ descriptor lock is held.

The potential locking issue reported by our checker is:

  raw desc->lock
    -> airoha_irq_unmask() / airoha_irq_mask() / airoha_irq_ack()
      -> regmap access
        -> generic syscon regmap lock (spinlock_t)

This is a static analysis finding only. I haven't reproduced it
on hardware and don't have a runtime stack trace.

Thanks for taking the time to review my patches. I've learned
from your comments, and I'll be more careful with future
submissions.

Best regards,
ShanShanZhang
