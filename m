Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326611;
	b=MJPfLZqwMoN/zTZYEYlI6t2XgeSq/mZNTxzYqPE4XmjdFxb0ixrZ0KgIAn6WBiuRlzkO
	 q476qsabRfmxVxny4SQg0WfchB7jzgLdvA83U2wm2BcGPk9tm/7uVuv7wSrNszz62fkFR
	 MNVjyvooGLTf0XU7zOk7ibznMDKDNEUvSC6FE0xdEf1lOCmWJYOOGsjiT40rnYbyz4UfM
	 qlGbavDqo3KWdO7v4EeX+20kR24Rw5OOQsJv+oHZ/XqFgcatkbJ2jIJdRTkA75wVHEz7M
	 WsHmGKkzXHo7Bt117gvVGU6mQ92gCmkrLZJXe1YkbKUdLaVk9Z0rcVhfabLGPaNWJdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
	b=ZRg2H76UoiyOS1JuV0w0buKanawEDstM58KndO0G6VGT2T6QMKt202uBXZz2ptyc9ot8
	 3P0PrSXClIqGlKUt6fSWRuhfOV8GEpr4UmUoMxcYdNp0XOz7IvSXS+YmOe9QSTKB8Huz0
	 GZOnYxtZth+RfyedaMoLx/NERvBt8I8fqRY/TLcDL9xDRxHjQMW55JVB3stHASqJO1tAX
	 HyKKV/R0TMUX4H13AK4KAbUsIzu/33bzBAxioju++75qRrQttaBVgQipTfbOBrNzTjKan
	 F+W4skjQu6SZhxIg72+MT8bFEorg4FBQJ9rtnZk32DfkR12MMFHGYLB6J0YgapELXCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcHPcKjB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FCF60A2613
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81FCF60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcHPcKjB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so985575e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326610; x=1796931410; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
        b=AcHPcKjBVry9jxKyK4HzNBUXZuZ0RRazIy8ogoIY+1O/GlvG5kqAJua9GxkAsntI02
         84eeAR7X/9s8s5lUaCo+hHzTkHF4RBUTnWJY9euN1QuNF2e90Zy8gjjcSbqTu3OIvre6
         fPnFQ5BFMhnLd48k4Z96+jm53/9WCSTYLvFSTnJhHwFCb5ASCweQUiHvyySezhtm3wI2
         957gS+TwFX6Ql81osv27yokhVNXQkuok4Ps7usewLSV9QNkHqNFv+LhGbMjLJ4TImgTp
         We2s06MKH5+wokcZQdwcqBtXp17gReRGAtzqIE9kCseu1sJAjws9SuBYuUvZR2ZZlo8w
         CN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326610; x=1796931410;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H/pDpVcMYVNjkSl0+sUYf/qghyB/tGKm5D+9bCAHwV4=;
        b=m30tGF9qY6IQIHr/Fw0tYR99yEr4xS7aW3ffa58BBAmSaARtBNJ8TNGbcokiDCNBd4
         yslpyrpa+nP/VXEczFjZrNesDvIGTqsJ38i5ou1eFzvkL+98cUQLYD0F51FZpii3TBpC
         upxKwfYVX3t/2uRXkGMjfoAG0oLlfxB3Ce0E04seU+5JSxOsPbqJF8Oc3Y75VQ9Th8Qx
         0t4ITZCHlES+17pbH69UcS8tcXDNBPIrCjgs/xLUd6u8t/0BRo6BYfJtCSKivCjQ4HlX
         WpDaLVPZsqW+4Eaf20t62AYilHofuE04NfcPXplnNniFgHdbLd4fbysRSu5C2mUmM9K/
         npHg==
X-Forwarded-Encrypted: i=1; AL+hErGoTX6uTx1i8hJL2hoM+eGIa3Ie6S1fc4fnI38iuXXrZBdHbMojXp6EBNnOZMp3i9YmvZOzC9mtRqQY/Ao=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yKbxtqfsQ/eU/CfDvvGFg51MUB89pwRqc6w3cLMq/YCo3LUZf
	/IX2CEwgBAAT6+BC7l7sqzvOjJwOkAkDRH4/t4n4u3754kcVx1Z88CeUbygVzXm+ScHfWjpcEPb
	zSbYv
X-Gm-Gg: AZFdTZe9oVPBH3GzP23Kbpdi9EAbvjDHeY7Mfj4pIusTQfUv7pTUOWYL2WKCDWNHHng
	NwG1/yRV/KmNt/2SBuu8bHvZKoStuq9DZOqpg8/Sk8Ad3OhKRQSt7S9bWyUQr1eLYsANIy/C0Ft
	tn19XrOoHlYwi/3B8IDI78ATVrqYqB9WK+3MTVF0dIOe+MT1F7V3o20GwUwevY0rbaeb/4vstB9
	ZGgKlSuYBiYZ2G1stcD3cKU84I+11k2bl6O9E4J7yZnoivg/UP7X5AsfAmpJS6JDsO5TU+r8uQ4
	J2msI6pEN3aM96F0zG5dEIWaysA28VQX1myH/bL87MzR3HbwEM14XxuRU4zZIVbxKtiBEwskSNT
	Yzu6b0SYZ2ST1qK2vVtiIDK06fpC6zGuOQfx5CCE791x18/ePcHJkcLABe8Zk6mS4twCuj/QWr8
	pSxtaoL1W4CP6r/eaPHi+gx9FqkQjI0QJxPNwgtzUVaHsG3Dqh+jm2vj2Rrcw6p0t0g6z0c9naA
	oxG+xDm2fO3UIa9U9V8aboQu8K+g/9aUfuKdojRhSI8FHKdb11hxW7xkGTEuBkflpHk6XKZx6wb
	8mux+x2AKSLkQF2CQ9vn7R7cGbQIeQOA4tVpnx+btCVM5/+gaA==
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bb888097b0mr928317125e9.9.1796326609855;
        Thu, 03 Dec 2026 11:36:49 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm105223395e9.6.2026.12.03.11.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:36:49 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Nizat Mikayilli <nacht@dxdmail.cc>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
Subject: Re: [PATCH v2 0/3] drm/panel: Add Anapass ANA38407 DDIC
Message-Id: <179632660915.1541542.15287340253369873833.b4-ty@b4>
Date: Thu, 03 Dec 2026 20:36:49 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

Hi,

On Thu, 19 Nov 2026 20:01:11 +0100, Nizat Mikayilli wrote:
> This series adds a driver for the Samsung AMSA10FA01, the 2560x1600
> AMOLED panel of the Samsung Galaxy Tab S9 Wi-Fi (SM8550). It is a
> command mode DSI panel with DSC, driven by an Anapass ANA38407 DDIC.
> The binding and driver are named after the DDIC.
> 
> Only the 120 Hz mode of panel revision D is supported. The init
> sequence comes from the vendor panel data, without the
> brightness-dependent gamma, HBM and ELVSS writes. A fixed delay
> replaces the vendor's wait on the TCON_RDY pin.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: vendor-prefixes: Add Anapass
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e958fa197d5a5c60ace67aa0aa5cd5cae8d709b1
[2/3] dt-bindings: display: panel: Document Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/175aac4cfd7755679732b78975e196ba1ed1b63a
[3/3] drm/panel: Add driver for Anapass ANA38407 DDIC
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/ca92eaa7e716b907be6d989a8c4d4e67db04b1f3

-- 
Neil

