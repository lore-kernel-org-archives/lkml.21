Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341959;
	b=wMiGJ7uJV36e1ec097zhTVAwEsgyWKV1C6LME4BpPnH47zxNXrN7bKn3t+MiqefrSeuQ
	 D0RmPJwR/ZScrZ0qD6+LuB7SInfTs2g+1pHUR6buW7CA/9hxeGHo/EUnMVgFuwlDHUdDB
	 PpdmX/CNqOQdkTU5PS1y9Zc8en6M+9Irdoe41QxnXUzejloZT5559xG9bhIjP4Gq+Yd2b
	 h66adb/7x9VqEjLgurU3MiVQ6WHDW0u4iA2g8xr/uWP6jwL/gm09wVhGenmBMeDQ3aJXJ
	 HbezVMO0Xj/2HHC2bA3v9dSXbKZffC1+JmTG0zb80nrggd4LWemOQrDyPw41vvONSLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
	b=3V4EcIoe58K1rtojNUAcTNsxxTDZomd+RMWhC9qm29j8xyiUUHzzgeIcdjrGQ2DikbHZ
	 vzdQ2eHY6ldevztVbGa8lPDRHJl0tUJAWMfiKw2jyVRqoXzmyYtXKOn8eglG2nD8WQ7+v
	 UT2/ybkjylSjC593Ge2bw+HFoSMRetqKr78w7EZ4qH4A9tfyhzVSeBbtbHESzzNxbF8io
	 YAjuBxlmND/KOInhWKLKHG5pPjfBdajXbk4xUtLegofHg30+1+AS8fd42G9KpxITtIB32
	 0ea51HCYYi9CSp9hZG3w/yBK42+T7u4COqFAlyBg2i5nufHduP2HFQvfAHOgGiSPOuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77223606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:25:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77223606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m49S629l
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so2901028f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:25:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798341957; x=1798946757; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=m49S629lVMVgloCxHNk/Ljnv+aE3fwja1GSOwe7VDNI98yvwtDxGHsY3dvumCvOGf4
         E6vif5MCWigQBWAbMwkMD0IwU/mPGNe39mP6VhEvg8oasPQvOkd98klT9YGxZQ/HWFnC
         Ailg/9Arj3dsM6cWl8XgQs0VYN3cCXOoz5dG8UTTXPLDoNLxqFXK1CeNXh3CtsrT498E
         GcKCwTR5XSitR9BOx43MecYg6WSkILteenusai4AzupVXJ5vB+IPPp9HFzS289+SRtdJ
         C3tUBm9R3BsZ4r5piFfAsM9Cr6SeH85b+z+WK8IsInXPEQlyfhsDEMDIrsjejwwXLyfJ
         xCyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341957; x=1798946757;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bDXGKpKhaKiPit83rVQhH9n/2Q+cc1Z+/BzNht3ds5o=;
        b=H6LDBkhDGnGZCumw0jicd0zXWVt8k2TVhAonmwc00ozuGkMNVj83SQIF8niYkcQKbF
         1CeQEQSC4FqYq4MfDLbNYdR9QeaY6w1/65ZElRNCnG6b9vs/iKfKt0+swRRtKxzMfIKg
         W8f7hKz3Ff3Wq+cKdLs7jXlZnw7MKBxOgVx0MxuJxhppRABFUux1F3amxWlQvrC5NQkN
         PxQnWV7aYZyJJhsN/kruixLh+P6DreAFlxF6MbvhOanVJL4EUlapYpgK1OPIxYvid2Vl
         9/mY2Nok0IiEgsdOpm8UTcS+8RCrCMsLTCs8bfZ0wUb4+agYs1Q2d9cyT68LUd65tMWt
         /7iA==
X-Forwarded-Encrypted: i=1; AL+hErGLMXWWTgDdQMB6WPWxpc+EnIQvRjSvLAv6JGhonS71FRo3Zwi2H1HxQLYHgqJridnkLjHwaOy51ChoeVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzgGqmex7zfRnK24zKmcoE5VuF2jC90uXG8ENmDTZkUl5SF5Ll
	VUTK12tyE+Hzx3u/xcIGYdHkxls5jYlULiqLmm8K0ySutJHp90bbKDIOTV4aIazRf4M=
X-Gm-Gg: AZFdTZcLotkzZd5qd4LpJvMvRfVqX3KN3MtE6CxGFk5Agc+iL3YevSdaisKuhxSLgql
	+G/QgtPfWTksHNswBTE6JYOykBuHKbohaPkAz5QQr3KIzTyVpEDDEvJ1g1YlQzqOEHvQipG/wS6
	S7AamUj/VBPKIFts8DQc/DYy+HFs0DyZ+3dNHHTCeo2HTjHpuubIxlQY9jvB2TJ7CdoTgT0Y7Ip
	hqaSv0a9SO5ZIcOF8UtPCdRFeURcnH1tNS0cj26Zms1XYPmB6GlbqdsPeggkAthfozS8LM+Leoz
	JXwSy7BsHC3UiiK/yWAlA2n19LLxqeJAToU40jwq9VepAhu+bd14TuuvDGlMQBGuaaSUvU1Xoyl
	FVgA9wCmY8IvSZkaBM3F1tqfW2uxfQw5epZT8imyusLqBPtGcHAGMSsPJqrX+WyWwvBeptVGIIE
	gcr7buS/QF+st7sWWezxVjYPar8MRWPWBbStSyCys/DReu+qWdNj7sT4oWryu0mon10lrCQynw4
	Vv97bu4DHWVppYC6VJKshBaMER7BJ61Pmai+fLtVCJerm93WcNN5aiatD1W7YOd7PkYcIDYpiHd
	S4WpM1t6k9mgfKYPrE+b86BcWgcpbrxJJQ2dxtOnj+4X4u0utexO5QPD0MSuYnG0TUMhmHxLajt
	MDEvvh6SX1xaiTN5hUSIHR8df9zn02fiUYpykH82eE2OKKcDVsA/4QMMzn3UsfyURvRWKPZ1VW8
	Wle4/WzDBmNZig9jMz5kPJQwtBOpuHIRo1BGdkxZeoEsUSZp5g+30RBgyRINkJDzIPfYlUBIxJt
	odnFcQ+gmOF2JqmiegjVgCTWd4OX1VN2X5+u1TsHS/fnw==
X-Received: by 2002:a5d:5d87:0:b0:48e:3ebc:d242 with SMTP id ffacd0b85a97d-4f00dc04243mr27766737f8f.37.1798341956209;
        Sat, 26 Dec 2026 19:25:56 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm43983257f8f.37.2026.12.26.19.25.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 19:25:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 03:25:53 +0000
Message-Id: <DNV70OBKD5MR.3RJ0WZEGCM98Y@linaro.org>
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Sam
 Protsenko" <joe.skb7@gmail.com>, "Krzysztof Kozlowski" <krzk@kernel.org>,
 "Sylwester Nawrocki" <s.nawrocki@samsung.com>, "Chanwoo Choi"
 <cw00.choi@samsung.com>, "Peter Griffin" <peter.griffin@linaro.org>, "Alim
 Akhtar" <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>,
 "Brian Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.21.0
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>
In-Reply-To: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com>

On Thu Dec 24, 2026 at 1:17 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> gout_rtc_pclk has a consumer the kernel cannot see: the APM (ACPM)
> firmware. In the handler it runs for a coprocessor MIF/power request --
> i.e. whenever WLBT, GNSS, CP or CHUB powers up -- the APM reads the RTC
> tick counter (RTC CURTICCNT) over APB before it issues the PMU grant.
> (The APM emits no log over any channel, so this was found by tracing the
> firmware image statically, not from a device-side report.)
>
> The s3c-rtc driver gates gout_rtc_pclk after probe. With the gate off
> that APB read never completes, the APM microcontroller stalls with no
> fault reported, and the SoC warm-resets roughly one second after any
> coprocessor power-up -- deterministically.
>
> Mark the clock CLK_IS_CRITICAL, as is already done for the APM I3C PCLK
> and the APM PMU ALIVE PCLK; holding the gate on removes the reset.
>
> Fixes: 579839a918d7 ("clk: samsung: exynos850: Implement CMU_APM domain")
> Signed-off-by: Adil H=C3=BCsrev Tepe <tadilhusrev@gmail.com>

Thank for getting to the real cause of these issues. I was seeing this
problem when I started to play with Abox (audio driver) and without
this change after ABOX initialisation the ACPM dies with timeouts.

If this patch will be merged like this then:
Reviewed-and-tested-by: Alexey Klimov <alexey.klimov@linaro.org>

I see that there is a discussion that it should be claimed by APM/ACPM
device.

Best regards,
Alexey
