Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114161;
	b=dB0jVKPJDuMNbjN3VGPpuQpfTGOz5/rvHyNnk0P8cz40TUrbyxqNDUkDX6TrqBIe+HE4
	 6PkQYogjUCOZvMpy0Ue/cE9E1MPYyFxOKyizyRfneFPNWfLilSDhkhFgqSR+oCB9eLoii
	 I2092Ic79gKwkNk0I0EbmSHE846O4f7KF3gmdBEyNBFQAvFU4UCL8ye2naPj6/UVFUXMI
	 tohv65p/KMILhIb6hD7yz8ZAwOW+2DMfPfnt5vXWTpsY6swCKV9uAKsu8HogFqTw1k8T9
	 PC+1rmUDPs0pNizS+QKtd4mfyrpppAavzVRUSnh4iMkPalkjE2w8hsnlhzXkUB+Nvfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
	b=g+kTO5BsQJlwlaLB4m+C5DXUAjwNGlVyYfNtkyn9j+K0TaptWvqSccWzmpbmQMO0i5Y/
	 9KWpe256JPsmwfsL7GwNVNB30q6LuJQi4OXf1GZrAd2N8v4A9d30wK8eeNxCCuQ2ID7h8
	 jTlImVnWwjANzbLtsYfcUEivE2li1qXRitrM9E6Ldloq33GoV5M0QTaba0WoUu0Cy6mMd
	 hzR79K5uHfN7btNvNcF0Mkjh8Rfj1fUmDcMT2mc1137wtHSE+eJBJiEu8BdAEdi8XDzjE
	 jvFx4sOeDy22pqYExFpGPdZ57d1LidRiZduD+OmG10QEQK4bsp85sw3UaDeO0kTI6pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wgrA+zwD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9701606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 08:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9701606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wgrA+zwD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so107632635e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796114159; x=1796718959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=wgrA+zwDMIU4xjAhzos+QDZWDhv1J/J5TX9evW0/fgTwiOnMJQPyUVN6QaL/kZaSIr
         Mf5NYXujD166oiGt6E4/TjJ2/tAHCtU+lzYz0dpZfd0jDjvpknLgeQiI31jqQOomY3jf
         ApsNgQZhSVSAiTvRq+6/9bBhJkce51+oLCRJafKXG52lEOuic5Y1bukd2xehyXxSMudM
         Zpy+iYK6QwpV69rnEWi8ZI/ExcGaQiOglAUbLlbGHukYKZp8aeV46+ppZHyKS3T5V0eY
         XBEzhDyprF7U6YTAizR5IMLnCxWtZqY4Xs5w+bB2FdNe+safTLdpOs7pKOkEKYQu4RtI
         gUUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114159; x=1796718959;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=chGfDRTJJF7sEjnmNfw0JuSC1U7ee6Ryh40J6FU2p8+NvB28nPn4asogvhill5zqxD
         4n40J2K/lMjWdlViD+4LTU+6zVhQyNI5uHS6osVH2uC1jf0qIjkqJRslV8f7alFDO+vc
         5yXv20yicWFgtTefJnupTzLrtL+We/sbXHnxgaCr+1AmgpYUBuG0h/EtJXwPO6ha3Imk
         NolLecRNXOw/my0/4Qx2Q39V5hJcZGjDac6x0nMxOLk0jV13VyauP68ikLHv5irVPtS4
         FC5KFT3MzArShSry0G5VC+NQyb3llpSb+SXmaHaVxfffGAMTomMX9zxLCbdUG4L4Zm6H
         hIaQ==
X-Forwarded-Encrypted: i=1; AL+hErHe3sfY4yKzBA17elWKC8NMHTjrU+LKIOimjUw86PXlTRiJ0R9wgNgN5peCmDNJWV3DMPEyBbhqDzwN6WY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+J9iHpmmM3u5AFUDSpZKPopThwUwTyN+YG/OXplmGMolUoAzEh
	CRPeZx2t4am4A6mKVI866+lXF4TCUevvNdSER8KJdlK7K2awyvMfVSGLaLD67F3bNGA=
X-Gm-Gg: AZFdTZdT1IovJlz9wrhG5nCm8ZhGqdYveiBapMZgyF8/lIZQABAExc4pLv6XOAB4j8g
	M9+Pq2cd8s9MraL+gsyTITDLwWeK7X1qzCrIStcuEBiBj7dVQCJZXiRaBBCoDMf6Zb+vzFoWETq
	BAuVil83b4uLLR3ZU7hUNP5umfnQgC/J9h2QAocSzzyaaxZ8Lhkd7KYoUUKQHcgA+mMKrIMr0mu
	gLKIx6f9GS4MB+LsZotbLqPLiDu+PgGJJ8DzCzoA2BqgQVv+LHeQJB7SsvGrQwEFJlxNUQW+73x
	vtxEQQeLdcrEN1yXIZ3cDv/kUPAjhalp6IkHXzQA3T2MJL3z78uklFbS+ZQObfcaUBrrfyCmxcL
	3zX8zwamFY3ifoEJ9e1RBk88voTEk+Nun0w9SXIZTDLsSC1Y0Ewr7Y20LOGY4r1wd/2gQNiwr7Q
	J4S0qDlkt3EfGm7CHfxFgO5GdJ0nI6AZuBFd8uIOQWj+O+9Tqc2r0OO08BLU+jr+tGWJqh34s92
	qAn7PDXl9BphqujNNajQ5se3iImJhEuG6l07BnbA6GFXeSfnTjzAHLElAXbpJ+aKnSpaAh45X6G
	atTfNiEb+iE/jvBL1cVxj6QnMisuwbA/FcC2MwB6dg1FqY6rXJg=
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr700864045e9.13.1796114159099;
        Tue, 01 Dec 2026 00:35:59 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm71431161f8f.16.2026.12.01.00.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:35:58 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Igor Velkov <iav@iav.lv>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the
 RTC alarm interrupt
Message-Id: <179611415847.3268139.9661846038823876647.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:35:58 +0100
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

On Mon, 19 Oct 2026 21:52:01 +0000, Igor Velkov wrote:
> The PCF8563 on the OLED/RTC add-on board drives its interrupt output
> to GPIOX_5, pin 4 of the P1 header, but the rtc node does not describe
> it. The alarm interrupt is therefore never delivered and cannot wake
> the board.
> 
> Describe the line as a level-low interrupt of the GPIO interrupt
> controller.
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
      https://git.kernel.org/amlogic/c/49db8ad2807a09ca535c26eaac1b4dfe13b8db9f

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

