Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823356;
	b=SivgGaHm1U6mFJelyd2IR9hN5r3uX1gnakQYTQ3av1fsvi4d45zajBWTuTSV8VlI6Kuq
	 mJlmWqaqMWD5C0y7ozbTkJ3L3jk9u8RBZCJiAcjFyro5l5KFpkrrgN/+WU8wdzZtRFxBD
	 8cF0uM8God9DDYNEq3HtoroxHliwlzRa+vVv6G82BWKoRq0HuQ3wrEB5FgFVMjaCXgNAE
	 HlBJfLV4QrOfLJHH7GvkJ7Sm5Qhml0V1DS838csFDPfXCSTv9TvNOkuaXJB0afMmbhwLW
	 e5wnNb2T0jhtgdZUkNuKupOm/7Gu12hPGg75FOKSuVB/pb4P2/gFnTWHDbHXHXE2vFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
	b=Xc4rzPEFdaE1iS2jqKOamPfV61aERlQXRULC5n5iMk2xAH1vApMBCKGMMH3Ga2GqZXJb
	 FxQGWBODknITd9vkM9j8GktQo/kyRXLK8VCaxPywS31ujfGZLf2TV2EBoSisS7qDgB74C
	 Dz6DV//EbQ7ARZndFBzToyAgyECnW1U+hwBo54bGxkvpYvJvz3UQcEVJ4zDNkRGVsry8q
	 eMM1Wd2GsM4Sulep/ZPEZFFmcak2rP+gE7lB6VW7ost0lajQ8+/up+vFGuFTu+oOVsrkk
	 fOE8cHA8shknjrdt2CNYcM6YPxtUVUx2LMULTmLS/g1xG+kuB1/o1O5/P7yMaxgb1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F91606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F91606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RqSFoRBU
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1927730a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823355; x=1798428155; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=RqSFoRBUcZtx4tdKl9+UXHhTFg9ARfIGtb1by1q2/AEm7WVrzF5c1ceCiUxBYoCKLj
         mLEoPJjbxfkl65WHbEPlnUUxNHyfv6I2RkIylmoksn0V3auJqUIauVps2/vKrkH+hZp9
         emy8htaBgm7mxTcj65h1e4XzsPNIxYu4BU/lCCerlMP7xq1EPE8zy3oIoLtiob772yE3
         SXBsmx8mmOR/jJLjn8yhJYEbFMjR9DNGrI8zju2iVYQwIeaewIF1zH7gFascwkxwwz9u
         x3mBqex8KTHsLeptJoLCTUxYJEMLql8XPr8tIDNSTMnO9wn2BTc9xeWVutrkygnjmqmf
         E49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823355; x=1798428155;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l3x6QYcQRV0rfPgMe7oe9p6SfloL87xk5EPRJBJPz+A=;
        b=h/Iym86Mjd0fEvaJlbJii3P1gB1T/3vSIvm/YuGnpZwsKaiHbYEqJEh1PLAmgM5lYz
         eu1z0U+ScKdWBrV0CA6Po80WXkN6v4jyIYOykFltoCry0/on8VS3i8yiMfd8lSWHfB4I
         eFxt57GBAfPYCDnY5Q6ndqwC/VH8JgM90wF9rBSEJZTApmfHfa5xuz6XRXRDoKMwjEwy
         JuSwGDHFzd3IdvCkP7+dyACjPGBa5mlw9uud+xmxryiS9faX7j6mYkkSVfqNX4uVQsBO
         ewAeEBc/phk5oIybYbTfOrgVwnSOW7pHDJvnna2H45CYwJ4qYEtoczt+zfQITTH9A9n3
         VERg==
X-Forwarded-Encrypted: i=1; AL+hErFsyNC3/G6TiUr8ublNNLJFac5xqMQD9OF1xzwvjj1HN8A5Owzr/ZYph/EUt771a6DoQ/LTSO6Sb3elMiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+lHxOqPIx9zONI8ILMOZhq0nYUXTAXa2uiDxwbxktaFyksPvQ
	In/mVtn4o8PM//OyaL3Yo3itIiwrmgyOWvEEi4x9i+2hFVUll98UymET
X-Gm-Gg: AZFdTZdl6nvXrkIxtQ31nQLaUi2YvzMaVoaiOuKC/mHGx+cXcPX1oNHeYmkJfYHGTwS
	8f7cyvJ7BICTizeInWue7ijAQjnkbvhkgCBMzKm3GJ1ikV5QOcUuZ2hbhaQFHAXvsQzv39GBXE8
	OszGMK8pJq6N81MlDyk9H2w+99GWA0RxNXy5jy13zjIwDy1niWm5MXo8vztwH0uci+qzsQaTtBs
	WxsQRa9c/zDXKBohvALFbf0YY2w0bDeaEdRWE+frXPLZWaZgBhZaH2e/hGfc4cNLq5oLfqI2pG9
	0A++Dpl++BfaD5zi4RXcIG3xYSTr3JrZL77bftH+ip+MMHZ0VTwhAjfRPIIbRLFRmhTK4rqRPZg
	Ye1aE3FPrqucwkw0t41fKoBGCE+IiMdAKy/feiI9Zv4LVtXGRZJJQjp5XA+xjyLHcMSpqlr1NAe
	Annn7g0h8fJMpBcoSZ/AqBcHd5DOFL+/p8+yFIy6SRxuf/y5BBB5HdBvfSQoi9qMNehTsPiYX6d
	x+erM1/f5I4VtozWfU3zAidBcxZNZxr/7TDmlLEsHqwT4xQ4W4+yMlmgydV6ZWHqBfOzpA6vd6I
	cjnZ3A2hU3dJa9t0ml/SMzhSOoutaG/EWCthTGZ6iZiVId88UN0SOOEKdA+Lrque5xwx+qKCIVX
	bgClcJBJ72MqjyEs7gWd2xkH/PvMz/PoAbsBka02Wbta99g==
X-Received: by 2002:a17:90b:55c6:b0:3b9:c092:a4c2 with SMTP id 98e67ed59e1d1-3b9c092aa33mr3514406a91.25.1797823355488;
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:35 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: sashiko-bot@kernel.org
Cc: Oliver Neukum <oneukum@suse.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: usbnet: preserve EVENT_UNPLUG and close
 disconnect teardown races
In-Reply-To: <sashiko-outbox-278902@kernel.org>
References: <20261218015742.2804569-1-shunsheng1218@gmail.com>
 <sashiko-outbox-278902@kernel.org>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.17557147248369854718@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thanks for the review -- both issues are valid and reproduce in QEMU on
top of v1:

1. On a down FLAG_AVOID_UNLINK_URBS device with an orphaned skb left on
   dev->done after usbnet_stop() cancels dev->bh_work, unplugging hangs
   usbnet_terminate_urbs() in wait_skb_queue_empty(&dev->done) under
   rtnl_lock().
2. When usbnet_deferred_kevent() re-queues dev->bh_work while
   usbnet_disconnect() is draining kevent, missing a trailing
   cancel_work_sync(&dev->bh_work) leaves dev->bh_work running across
   free_netdev() and triggers a KASAN slab-use-after-free in
   usbnet_bh() -> skb_dequeue().

I have posted v2 addressing both issues:
https://lore.kernel.org/netdev/20261221032225.43089-1-shunsheng1218@gmail.com/

Regards,
Yaohan Li
