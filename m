Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315059;
	b=m4P/wJrCOnvm6+Olqg1c27e31r80cVlUSHaymaaXqdnhVymK5EIkXRYz8j6nIWfOjHb/
	 m5jIvT3nkVYp4Q6yuhB4PxyW52E0cQBTr5BfIISKmKeNNRLSkOkN+5K0bbHtyKNRz1ZSa
	 big6CKYG0R4ZlERTB/RYwlN8xv9XpYqAm3y6fkoPjeIqFHebBx0qa9Wk17VXE9d/jn3eX
	 0/OIsDMONEABDFmH4sjx2PIVa9EAnbJus/huIauKqmgc8NTfkF+Dt62KNbmOuvMTyUUtV
	 s7R+NM+o2fI6B4NLf2wE0vuFPodJGxNsjkyHNDO4eizK49ta6j6i3vqqDulH6ZDVRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
	b=18fkA9cr39f5yBTlRHRjbJHed+nVgtFo/ZVRSstAmkEVh2QZaBW5ux7Q0ehk+ZoBuGNj
	 Q4LA+NEyeVKrTvK2QyPENw0NYqswsZoDg03P5yw0jPF2jF6QdSojgA/6EFBcxyWgehrm7
	 1P/t2qXSVI+hcWwDl8WDisL4vnNiirzIm/72PQ89NO20Nt1XJl4QTDmIU53InfM3gBjyl
	 VSuRbDtru3/9+n/pRwygx7Y+bf4Fv4fq0bSP7Rye48vi8wdNeNNYp5a+KblpCbTvofZwQ
	 F42XyX3Q7vB7+y/FTemtga2e6W2IOzX8ELMolfXnkmTt/D4BcPMTQ63puwdfnydl8PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F5E606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 19:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21F5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qu4xNEA1
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59a3761303so650103266b.3
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315057; x=1798919857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=Qu4xNEA16+NiBzFLkNMnltwGJggCdczgIlaN4ehYAhKDShEB0c8ZXFdd16LZtPOHPp
         PiyRD+rJ5qsVw3xzm8UTFfUrBh8KRenFfO9Ks/bOi4WYluXcY8cL7f1BrwYXWYWcf198
         MyBX8AhTgKSkMyD7JEorDoHR7qQAeR5KFw8IXajeicDZZjOu0KXy0axDTvRshHRzm5Oi
         u2YbmLisUI0hIQX9FmsmrNjcOfmxuQi6lQ4qG2ujF2gyPM+wuFWObFdt5VlpHHlX/sHA
         lYl99flR5rNW2UzeIM2N5Xb8JcXGjS4X0Rm5lM7EnE/eQczT8GoHAUuuiN1kHCLFyuc8
         unbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315057; x=1798919857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=inBLpdm3DHjelqsWeCmenNNQjGEFi7DkKyiQk/k1n2zOsvQ2eVPc0+mZL6Oc5eFbed
         had15EC42Csywqf2E30OPN0lsd21eZkCKqptv/YsSKq7lBX7jAhrhIgyZDT5Omeb87l4
         lVmdeu6kpUSrI/3eD/kgPJShnNRVWaSMNH62sAh9fVJVh1lHapopJZyPsKu50sGlAkOV
         LfRY4gSei5hGbj8bXKd+/eiJklborVssH/7EcczW1XpBrt+04Ew5FrEC5GsdLojgdnNw
         BOwHCv8Fr7ZjVoUe3ul5IaVBz2qcYJUwPkasauO/nnSsJFbPRZqkt3fTRgO6YIpBwYOy
         u6hQ==
X-Forwarded-Encrypted: i=1; AL+hErESgq0TxmwHb2sZsm5jdXzPt4MoT9+EVOzDzV+45ohSrKcz8mFm5Iple9ie7X5YRs7iw2fYnSDPy3g/9QI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG98JsA2Aax4Ts8xHT7guZOBKP+JpygFU38Z5UgYW9mTI2rqhYc
	+71d1eEmIMSM7EwQLbEgiwPgE/FemdzukwSm2l7FC+tUMr4rHxwru9lK
X-Gm-Gg: AZFdTZd0V16MUaN/nBk75GTCGt6ULHU+VmUsQbtP3iHEqd1Ql7AHqdZ3BosFYWz7flx
	ely0ubZM07adlxF+a8D0LLNixvs/97SWQJjxsME9qqAI0KufyKx63eJzVqdue3hu/Bsl2KhwCmA
	ZjQeXKtjThOtUDfaE5TTf9jcA8vREjpACco0R4IV/XEsQG7hWyVUD16XMCeXxb6+ewEG+Rdtqzq
	ED1nmaUMV5E36esfvDyuc+D3IIGzum0kB8moBZ0qeSjPLKSDKDOw0F9lPf9DiOK8+Z0GAWmzPKZ
	Fk8iScn9reZIaPOnBEIPH3kIDgL5vx4eOBdFjSJBYQElFbpBPTw8xN3qjkbkTcNU5BE20sJ3Alu
	7N5HvJ2CL3FS4FMonhVKJthBKA1KgxWFioUDCLXRTlT1epiyr6JH++NCGhsMlHDV50A0xs0q7/x
	D3RVKFTWxTu5RBCWYqZC7uIxcbnqu0gK+0Plso+c6Foh8fUqVGMOpdgA1faNmj36jCeBQ71zeN1
	utK+zNvnaAQKgiaPqpT2ZJRoL3WRFpjFrHJG9XaRGrI98irdLlbsMTPmm0riajdi6qe1naeyuEB
	jPq10GgFw+HygASttjcpuT6pgFtETCnjgmQ2rOQYwQ8QvEaRvvOO2p6h+BIAEgNqKCyb7GPbGfz
	Y9z8jSIgeo/biJw==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr849390966b.43.1798315057211;
        Sat, 26 Dec 2026 11:57:37 -0800 (PST)
Received: from localhost.localdomain ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm627920866b.5.2026.12.26.11.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:57:35 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sam Protsenko <joe.skb7@gmail.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Sat, 26 Dec 2026 22:57:31 +0300
Message-ID: <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com> <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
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

On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> So maybe clock should be taken by APM/ACPM device? Does the firmware
> operate/needs the clock regardless of kernel driver?

Yes -- the firmware needs it regardless of any kernel driver. The APM is
a separate always-on microcontroller; it reads RTC CURTICCNT over APB
from its own power-sequencing handler, which runs on coprocessor
(WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
driver has probed, and while the AP is suspended. The consumer is not a
Linux device.

There is already a Linux node wired to this exact gate: the RTC
(rtc@11a30000, clocks = <&cmu_apm CLK_GOUT_RTC_PCLK>). But it is
status = "disabled" in exynos850.dtsi, so in a default config nothing
claims the clock and clk_disable_unused() turns it off -- at which point
the firmware's APB read stalls and the SoC warm-resets. Leaning on a
board happening to enable the RTC to keep a firmware-critical gate alive
is fragile: the firmware needs it whether or not Linux uses the RTC.

Modelling it on the ACPM driver instead does not really fit either. The
Linux ACPM support (drivers/firmware/samsung/exynos-acpm.c and its pmic/
tmu/dvfs clients) is the message transport to the firmware; it does not
own CMU_APM gates, and tying this gate to its probe would reintroduce
the same probe-order and AP-suspend gaps -- the firmware's RTC read is
internal to the APM and is not driven by any ACPM message from Linux.

So this is the case CLK_IS_CRITICAL is meant for: an essential clock
with no manageable Linux consumer. It is also how the two neighbouring
APM gates in the same table are already handled -- gout_i3c_pclk and
gout_pmu_alive_pclk are both CLK_IS_CRITICAL for the same
firmware-owns-it reason. This patch just brings gout_rtc_pclk in line
with them.

Thanks,
Adil
