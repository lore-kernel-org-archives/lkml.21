Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315137;
	b=Owl8KvhlJ5ijBd903zDvazOPKd/7VjcD7kMhw/WynpnAIFJbz5WQInSSH5NwSChYdIcN
	 VaztjonjqqbDy4ZNISiwGdbNdc7/4sQYodVoYq9j8Bb8WCp06rYKdZpmiW8INE46bLZXr
	 nghLhD6SQzptUzPydNlwJxqjpEkYmd2Gk4nn5tzKxeNNg3OSAmZ+dhW6JlYzs4XnnRRnv
	 5xVEtTwPXy7/WbuM6vG4AqT5ATOgcFhorF//WrLbMrOn0IR6NqoLi2hEd7TL/uOYSVBNa
	 zgntAe2vw0Skv1ciBePqSIG5ApcJ6KHtRVn/Yg4Z3sw3Nyp71McMYNCYLSj6OhTI6iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
	b=JcRLfEoKDU7YT8Gt9Zl62t5rXWRNpP7asLgFBXMC+BNbVVHfaiyQvIOXwOTpebLYSEi8
	 zg69hhNDxQvPn46pjEYSDUu3GZKMiNGetuqXqf5OUXq6lp6Sj4EUO1dOdFuH4YIkK8LzQ
	 8VrFuYObmSACswUKQqk5c22OSI0jEcyIuqszACe/ZqANYxNxDVwIxLpM2zBX80sKDUm96
	 hxfVNU0Z2gbc4+4HhcU+kLjT01QaFjXxVm1EzZBVEaDuzIiPdhFkrF7FSWqaquIfxE0aX
	 A9eXhR9eosLg3u8v7My73i8HpoPSX8w/lwJuLoCXaYPA1nVjvazd2pCaLaHDEXPMLhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="za/x03Zl";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB2E606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=za/x03Zl
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so126094415e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315135; x=1796919935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=za/x03Zl/rWg/zeaaltVFw4CVoR+P+pbItdMTq1Fgv9aZIPYkh0WunEmadvwnt5FZ8
         2CJ+aKfr3VzAHNn+M4BqJSYeESKLRgfy7ZvkQIPhjuXEHn2r+YrEcP4dvwpfk20wfmdR
         +iFG3W1M15/jq9gwwQwCDD0qweVlCPeaMD/anIVX+SrkREgys5+R7BgvZVIH5z539RdI
         x1n08OnyVKSF+/Pz1vgVfKZqRVe6uzhkT50lkqIDPQOXfD1O9bkOJP3nQuvlDWsCHFQC
         slbKv4ZssEA2bZ3Bky0N4vT/y/AAdKocWgWIGW294HoodH5Osio3Bm5FKqvGxyiUZktg
         bRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315135; x=1796919935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l54rhdyhxlMNX2GFn2CVOvnyOIlnvJdYYt5/lKi1Uv0=;
        b=1IplEQkw36w+xLd3kPQfel6EhTzanSQ1VQhMCgztAA659qzTYale0GnVFuaoPyE3Qz
         W1SaramFnE888+kC6vzxz3oS6emLfKEXEkzuO13OIZaYmHmY0gI+wHsN73Li8nj3hlyG
         PalVUs/W6aPF1hwoWnvriwiy+7gRzpch3BT+49xGQ1j5ROOiU/wJZQdtg6M3uCCiCpyC
         +7UmzxzmZ0SUP9mxNSMTz6N3tHzor5VuUntN9jSnBWYcDe5jhahIBtXd0+TVqLKmRHwQ
         LZV3TD9g0PY7wtH8dFDAqUAyYIx54i/dfZLTYF5zvmpHLXQvlgdO5PUB8GA0zGyy4cw8
         fxGg==
X-Forwarded-Encrypted: i=1; AL+hErH3slH4TpQ0LLHiR/QOEK4iDCP6WD7HGEaVMoZJjnzExbg5nJkQ7FPvTDA+XN56n/JsAvwkqvOj7PAYg2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BMRISXU5sMDAk7u/iZp80PBV8ua/AJGpqhX5jdtGZ2XzqHRdB
	SD8Y8N+SBc1eDrEWUGriXjsF/Fw8OTxp6esb6w16CT8bYaGLvlzq4GRq
X-Gm-Gg: AZFdTZdmREd9UZfLQajsJ4On6iNsnoFUYbG7M1QB5VxShOmn5gpgtV7tEuJR29s+99V
	Vl3Bz3ASmG0ZFN1mi84T3GuN25sKXJvmkypI52ReHF8gUgSUZ2WzBNnZjGjpaNICZWs0M6GX8cr
	OMGkZcsXRdymtCT+lvrdmSAZlMEaPgcav9CP2nNhcXMqMOlu0SIXRHxWxt3bHu9jQueRcx4ElYs
	pfPIjSiIpKHjhMGlM12CGDAZAi1qfbRmEbVEy5gNuRj+mqx7yYT3ixYmWjnbY0V86yVw8jO8n+S
	Rz41uccyYEAPcwsMIARuU4ooj8u1udMChaC9uRzcq3MURTC74v9E+/BkalaLTnKjAAHA8m/g4tn
	Km9OlYh6jX6yJ/HoZqlMtnLO5BJuIE5re3EDRBs6cfKQzz6+dl22CcXiU65GzkqHHJC/pQJijoD
	SsDYWQgTS0+7/EWEUmFYVrcR9eMUBNTsrjZyNhsFrP3BdofpKCzPOAHcNLoNLqraG5oYbGHQfD1
	thSsJP0Fz5qQkECF6teLx2GX1fLlbnUBZ3dLaZrvYNARV9clVsTwglEcV9CPcDb1pzMDVhSNa0X
	UuLlgaPMGEDYtRi+whuAsVd0QcGMcNF0A3MikSPKQZBw0b/GvBlroqSW
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr897381365e9.17.1796315134876;
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm87241495e9.7.2026.12.03.08.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH 7/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 17:25:33 +0100
Message-ID: <20261203162533.2867249-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-247848@kernel.org>
References: 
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

> Can switching from an MCLK-matched rate to a PLL-derived rate leave the
> PLL powered off during pmdown_time?

Yes. v2 handles PLL_EN as nau8822 does: the PLL is turned off and its
frequencies are cleared when the system clock is set to 0 at the end of
a stream, as in commit 390cdd61a947, and nau8810_set_pll() turns it on
after programming it.

> Should nau8810_set_pll() clear NAU8810_PLL_EN_SFT before updating the
> PLL registers and restore it afterward if it was enabled?

v2 turns the PLL off while the registers are written and on afterwards,
as nau8822 does since commit aeca8a329502.

Mehmet
