Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620730;
	b=0xsZ6pPZeohzBScbqPM6SCeAOP/yPbUsVUGsX59uilvKwRtP7WCVVStxSpvvxgLMUdw8
	 wFpilXXiKWBAWBZo6qIzms6vQ/Lq0f/UnT/tgKIOCLS5pns0c6dks5P4G7kVUWoZWhi3b
	 7FsLZo9Y8DS0+Y7pxYGYKDuBd/0SNPOmxcXK3TOa5iNcYiZMpWkd/wqqQLdProUBdA3aU
	 31Wt77wGxmiLYyx64NNTvNgpYs1oL1SiqINRGAYeQyVEW6VP1aFbjha/SBRjwS5sxCcnV
	 ASJz8hWJx6XKvdb71ITkFyXwXGrXdun6wFzcCrnx/bI+opiAyJDSHWYct22Z5oyLSuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
	b=VQQBcXz3inhGvunRPP9LN1GBpuY14XIOTHN40wfr0Xhky7hRQA+8/q4H/hJAXhbkEkJ4
	 1YDXs2e65w00TK/NMRZZP2lWKJzQEwh+QBwsa6euVPpN3oajyBjwMC8UbVxxweGqkc8Sf
	 iLYbZdK4qJa7iK4RSUzsXmIqbXn0FjYkZqFowYR2gqsn7DuuhkchyWh5mKlN/LVGyMsl7
	 OLr4+GJckMtli/T5cCay3paVnEBMyOAC1MtaNubgEWZ1tXVRkvBHKrdIfSRiagjpj2FNr
	 3+DmRBhrN5dRm2jpBnKJ0IU4g/U/bTSsOShFTvnZQiRfB7fDRJo6VPN1OHbJI9JzlJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367CA606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367CA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pTELD1A7
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8247965e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620729; x=1798225529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=pTELD1A7RzyD5Qlhnr8Q/TnZDZmwMwzoYsUYRDbBczKdvLchwbNCIxmB4c6WZJ/9JA
         hI2H5mzly/TB1Qoe1D0nAc5uazKKdqgrnEzptULF4V2HJXvzewSz2UdELAsHx54Zxjah
         Sr0x5lxixMBNcg8kgbQG4Moa30F806TVVmCOMjb/3Y4HpLr9MQhDGrPEMmiTrx3wHF40
         4RV69CAe5DJMnLMHTxyY3p+owmX1Po7/YIMevEvrxTtijpVJBcgPlnJV+U7cWB+WA4ux
         AeXbkt8PmzkIHG1r43vciqmm5jhHO53JXvzAbFDP6r3m55WVUgwpHo4raQz7y2AY3G2O
         PI8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620729; x=1798225529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bSrE6FJQeQP+GiDh45TgwzLq4HBiElNLUJya9/NzH3k=;
        b=KaAwGH6DA4pK0oJUWtsAL+epXGRZmg2xflV8zZEycSsmn8IzBYngqSHMXOku0GB4g/
         pBn5awt+MqRHWK3zyVY3igYgeUzUDr0C2ouAbRZ3HCdw7ymIQnd9b2XSVaUZCGKJr6Sh
         nybBB6CVZSXG4Ug9hIDCSSq+aYP0Ty6OFwzroGjYAxn4vxDYJfn90LHxkEbusM9hR6Th
         Mj73SWmOHHbtiEt2GNC0LZ5VYG+2Ln2sK9mRc4yWUH0vRzF+tARoxEtUDfDzmRT9jVk+
         Z4wHIgtdd8Ybo/K0SBZVK+MAmzvF12KLQzfCYS5Qln4+ouz44BIkhrRAUtgaqnI0kqL1
         Ciqg==
X-Forwarded-Encrypted: i=1; AL+hErH+N27I5d7Bg5RHI6tbwMNxnPgr4GN/EgjNxfhusle+hfiFyjw1y+vgAfLWxDygvwrK+SQUOsZQ05mAM18=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwozJJ9NXdPC5MqvBp53epfpyBqZiKDJIdJDhPvAick37/HVYi
	IL/J9Dyf9G1X3JQTJ7dt6E6rT7vX4LMb4DcHY+T4XXNiJY67Po4QsMiH+1/UWDCkjJQ=
X-Gm-Gg: AZFdTZcqs3gzH6QzhhA5tHVS6bqYAPzTuLTZsbDy9n4IoESWghfj7D119LFhSWbFGB6
	4jTx+t5repoq7dd1IlN3J6OrKCmtPzqmPTioJzOpJjaQiADTt6MxycToTN95d6j05fb6l2MFRI5
	pZjnPIH+6DXW4p0F1m1B9CoNLlSYd+9iQHvTKv6VFDNZQ48X6L1uO8u8caaQd8CqixLUAYg2AXk
	TMGVIZx9ISf2dok40OfygDw2hCL0BeNYbggAFRVB22ZCLp0oinRGnGdlWn4nc97cLvkjUGDC1LE
	M87bZCSnPRtHaVeH6UZTCgmQfc3BRa1zfK7vxunE0geGoV/B77XJz8SQga/yVXVds77vho4EkDz
	1RCOaZ0/nKRfN0xDyMHPPpxcYmlH5InphngGbN1tNW6gM5FJlrKZQAxSSIAV/VvyZwoIOILNeXN
	kZz8dmBR5bfyZnUEwcizSbG/4a30bhxMFHaWW+mHymwM9TVQE6u0hZ8qgcH52QDSv/4NwSMDrG1
	UrHjg5pJCeH7ZtMIASS1dNSbs6iya8sZ/peP0+wBBfD3MSgdLOGC3+LRxEMkKA+dVeICLbYuioN
	Qc7VYljzpJDtrM/hWrw9OpeMPQm+t5Hc7aub0FKboRQZ96zbapO4XrfQJFBoKQr8xDqnTA==
X-Received: by 2002:a05:600c:502c:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdaddfe684mr16931615e9.17.1797620728737;
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b7314sm14030015e9.7.2026.12.18.11.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:28 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:13 +0100
Subject: [PATCH 7/9] clk: rockchip: cpu: add determine_rate() to the cpu
 clock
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-7-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=WWSmcLDESHGyjm1rpQAuJqXiymdnRFO0zy7bPPGMyTI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza+eHXqrIrPzl03q3wCduoepq4vy1dljOWemFMVrc
 5wp1hPrKGVhEONikBVTZKnhrhZ/J6n1ZdZ0ndswc1iZQIYwcHEKwEQUZzD8r9u0+3igyqrPdu45
 C8N4L/imnNvUnfL08rqfs4quFL7I3cfIsGv/9CrO/pqFAre0jhyy6E9wuF4olnhp9bSnlTqH8qr
 4WAE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The cpu clock has recalc_rate() and, with a rate table,
CLK_SET_RATE_PARENT, but no determine_rate(). The framework handles such
a clock as a pass-through clock and sends rate requests to the parent
without change. This is correct only if the clock runs at the rate of
its parent, and the framework cannot know this from recalc_rate().

The clock uses the core divider only while it runs from the alternate
parent, and the rate notifier sets it back to 1 after the PLL rate
change. Thus the rate to request from the PLL is the rate requested from
the clock. Use clk_hw_determine_rate_no_reparent().

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/rockchip/clk-cpu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/rockchip/clk-cpu.c b/drivers/clk/rockchip/clk-cpu.c
index 8abefb17e853..1ae1a129ed6c 100644
--- a/drivers/clk/rockchip/clk-cpu.c
+++ b/drivers/clk/rockchip/clk-cpu.c
@@ -91,8 +91,14 @@ static unsigned long rockchip_cpuclk_recalc_rate(struct clk_hw *hw,
 	return parent_rate / (clksel0 + 1);
 }
 
+/*
+ * The core divider only slows the clock down while it runs from the alternate
+ * parent: a rate change leaves it at 1, so the rate to ask of the parent is
+ * the rate asked of this clock.
+ */
 static const struct clk_ops rockchip_cpuclk_ops = {
 	.recalc_rate = rockchip_cpuclk_recalc_rate,
+	.determine_rate = clk_hw_determine_rate_no_reparent,
 };
 
 static void rockchip_cpuclk_set_dividers(struct rockchip_cpuclk *cpuclk,

-- 
2.53.0

