Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815831;
	b=tf+B5etXvQX8ubla4gKinsWNuRbnnllh9pC0taOKjYgxWC9lKso2yjmLn7W+yDKEPwAu
	 rRGBZoZ4v495nEbkA3F2mU+L3yJ0X1HeG0UbqPE0wpI1CbSOQTOJBvfaBU8R1ns/oE45N
	 bz9MfDx7ZOxncBcPYuSJyFgAi9VitjHExk3QAQY4RXhrD7ZqSOEc1TJav3kurOkW0TOZg
	 X3S7glMiDsL6WM2nOjI97p+gJgXktxo6HyHMcrOx3bqBcFzwUeTqvFiKLQeZcb6q+7e0n
	 tao9QeYINWsAGKx6ddJMfWqb2Si7c9L0xtqEZsiNd8+Kw1aK2q98keYl2Jb6CRyXgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
	b=jflkUCHhG0PeVrK3q/UmiNe59HNNRcW09NtymnmyfnPDpAbUcYl/u8a6Lg34YEoGj22e
	 JdKbuOzahbNJTsqSiQ+p5ShGDQ5qS5XQoxF7Vd+AloqY46mBaBkU5hr2FurjSTmkgl0Jk
	 RD0Lsn4Lz8GroAehXUhW4HyJT4VkfcRXNPmDwXkmkjQgZnY0wZUi1F/mbbXy60CkL2nj9
	 EXpPv7J1FNf1uii2VkYHv/M1YT7+cJ+oTH73avFpZXkEq/G46D4RtOm35hU5n4HDS6Z45
	 iAedpfCajUB/UnbuuEQ1EzIGAhz01KxG/G1h5DjUnbgXdZQotYzjgyinYRvngl/WOUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMGp2E3S;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77592606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 15:03:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77592606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMGp2E3S
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so15341545e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 07:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815830; x=1799420630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=VMGp2E3SSopklooRjlXIyIVx10hFx3uH9SlTyRfyki9VZs1fgF/xhD0nkshIIxCT6L
         xvGPpcQIyMdLZxn2+3ibZXPbfYz+JBz8FHosVBj2/UIS270tanFtOXtNFPWbb3cOqeJc
         jFIh+0VZi6cUzt+d+W+oIcnBbfQfJIESMXgHWsDhFGeB0P83nqEcFFW8Z7+pjolPO7Kh
         QTJngX0aeZrsl9DsRK9QIzF3A+MRBnV5lq0rGQHtseLV2xaE/xCkcC+6JvIgfy41cd0J
         1IECC8Ehq+oHnRv5dch7SZ0vtoUq0vW61JAhOaG6CvvhKkwufy42vBrrbdyJL+yQeHOk
         N+GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815830; x=1799420630;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=OeAtbzzeQEP+hws2FpL1LvPcFFtL9zekWMr+DvLjGzaeOCKtGOPGOpUjIencZkVqvq
         DApbkQJIYtFd6V4BNW9/TgZKgyyjh28aM0r7dkdak2geVNlmZ0DnOUzdUm7gpb+jgqAo
         xA2MR00PCtQFPIQv/lR5EquOuD1fnlPkx4/giFr3PcwWj/Oat3SQ9jSCZfVqFYTxGAd6
         7nWirqIsPpz6ZqcQWdTJnyB/lxpGTbQvT4NOMq3RZKiX6f1fUBKsa333So78eOflAQCB
         /tC+EwjSAXZXJWAezMVv4WLMJdNCND+mFQ+bypm6DzVFDIlW84ofEcTBbyfN+4hbysh+
         BCyA==
X-Forwarded-Encrypted: i=1; AL+hErHpg/cfJi9JIdsUMX+wWQJ3zpc0FE4YwgeBrqE9e5V1K3p5JMmKaQ6P2yBPTPtA4yUAF/TcbT7QICikZaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFfOhWm3J3t4UX90uuJXVH0DVRVvoOOyvtfBqB009ct47pJ4Qs
	Ka88Uahp/YvX2VtMx8HfnMQwXiwEIQDLRACa+qIbfaa/5xOomTYuac3s
X-Gm-Gg: AZFdTZfJpvBOf1ZFLcOHnpisWFDP/srwFWePQJSK1Eq0/Ch/RF25ING4L2Yi8O4EEdy
	kBcvvPn/muKSxmqsIlFh1mZQ7ilMBui6g8iK8YgDWIHAfoIUN9zAEWykIyNEnpdRnap2UwYL5RT
	2XBK4t9W5L61vSK0ZsbZR+8fXQMlADCRrIjLaPuDdaO2MEsUEg5w1NQcj+TNUpEhqPCwQtn/pLW
	YMVZgWpruTuoWRD6FKnCw75HmjW0J088MnwmM8v/xVz5iGXoCpoYsDiJlknhWzIT5p/gI5156wP
	UfPK1U7NOvHuiw2DeNzuOFaK6frhQYi0pAKZ4AHiDQSWRQltniyRH0tCfKXBoEIiMd2XuOgFyM2
	KVIB6xwvOl3Y9mHwKziKFEjGel121enrl1Rci2i9KsqRa8TJEE8+4grATbPBIkaLaO9td0boX/b
	CgGZV2duZ/Ii+eqFpKmjfo6CJCuUshQwQ9oMdXeNHAp0A2nAxfEl5OC0/gfzu1RNlyLPHEb6RJr
	tSVtLqGLWZG4F5Iie1W1mPneJvCuyYtc4ug84R0ihp+tg/e0vhcuYXILQcuvFvg9iMwXk6zL0ye
	DYehl92j9TlxByL6jvwYpS/Ou9M8Z7tCN9Ta32GW6HXKmyoKJdMIQowl6FPYnniaX7hVjkHfd94
	CB23sqZSaw0r92aUlUUI=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr222197365e9.3.1798815829555;
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm671264415e9.0.2027.01.01.07.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: sashiko-bot@kernel.org
Cc: linux-media@vger.kernel.org,
	neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux.amoon@gmail.com,
	christianshewitt@gmail.com,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 16:03:11 +0100
Message-ID: <20270101150311.1746-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <sashiko-outbox-294737@kernel.org>
References: <sashiko-outbox-294737@kernel.org>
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

Hi,

I looked at the three points of the automatic review. I do not think any
of them needs a v3, but I will send one if a maintainer prefers.

> [Medium] synchronize_irq() called before stopping hardware IRQ

Possible in theory. To reach the next session, the IRQ would have to stay
undelivered during the whole teardown, and then while the next session loads
its firmware and starts. A second synchronize_irq() after vdec_ops->stop()
is one line, but it waits for a handler that runs or an IRQ that is active
at the chip, not for one that is only pending. It would narrow the window,
not close it. I can add it in a v3.

> [Medium] vdec_poweron() enables IRQ before setting irq_sess

The patch does not open this window. Before it, cur_sess was still NULL
there too, and vdec_isr() would have dereferenced it. The decoder also has
no bitstream at that time: esparser_queue_all_src() needs sess->lock, which
is held during start_streaming.

On 6.12.122 with my local patches, a build that logs any IRQ that comes
without a session showed none, for H.264, HEVC and VP9. MPEG-2 was not
tested.

I would rather not set irq_sess before vdec_poweron(): the handlers could
then run before codec_ops->start() has set sess->priv.

> [Low] missing release-acquire ordering on core->irq_sess

Right in theory, I have not seen any effect. smp_store_release() in
vdec_start_streaming() would be enough, as the handlers only read through
the pointer. I can add it in a v3.

This text was written with an AI assistant (Claude Code).

Stéphane
