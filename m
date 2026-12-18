Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797620731;
	b=CbqvHecnDBGBR//INaMskbku6965VCvMQnJ/qKlUI06Jge0JajhEzWHOk9XJSAeu2fyd
	 JOrQYDPdNa/bRaID/9FXDQSTBmFGU9JKqjckbnue7gEA9/l/Z4WNG0fthbsGN9JK4wYFA
	 IvNdx7Gjn6OckqSQZtrSH3nyCH9L866jH2zgpoTX5tjxvcVioC/6PqXyrOzpDczVLycbQ
	 M0m2C5WQbJS+z1vLJ3IRSRrFRzKTTWllgEVRFx0rIR72Vw46T/FiQ9cP7U3C5e21arjGR
	 MjwEsiPUn1/lC0dRZK7HshyeKhu0ipbdgvMH+3WYslGmL3NOI7Zl8/ErCoxxKFK9bGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
	b=Ztz8t/6clj8HRoABEpYMx8ocjAD5H/KW/YatwBgMsx4JBAf3ldgrotjvhnLAMDgUCdlm
	 HPyQpBKV2/Gfk87Apz06wULlTp0DRLUAqcVrQI7VPV+alwifx1E1lSj4J6U8nFQMCAXza
	 17tytuWDcv1NlMJaZa3KvDT/6Km2/F8RyxyV8UMAsvOZ6D30gUZYFyhU1fvfnqp6lUoZw
	 nxwr7ql95i/cvuZ0n/DyHGTleSrDnpCQcBxAaKBPfi9+n0h6KlOjZ4hnMvKCaA0LAAB28
	 3ToSqVUp9G3FDm/hxG1vImCguFAuqaC9xnSK9aiIv85NS8swPzp7kOYzCHZ4l8tiuvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv8Y4ppe;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4541A606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4541A606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dv8Y4ppe
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16979625e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620730; x=1798225530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=Dv8Y4ppexwWFbHi9qlKeTxTqOz4Hb/nycmKwWM4JOaz8C2QYhxLFT8i6vEuhkzklWp
         DWqQP4fx1YmKQcp85gJwVDbLDmXG1mJ02D1Yh3vmSViKzPknucphU4otKTOVjV5/Gxx0
         OiHIn9ESoi8hQBy3zq6ugH9HdmJXVAWwosxU2ZC/mUad/wJfhfaWvCluJuWhpOYbCnIq
         HX+sq0SX8cUxfVf7OgVL0h1D9JfPMQWO4YgRDjVB8oe8Sto25pvC3eQJprvMpzbGydOt
         oiJHViG83IFbQF0ZekHklNtl0ezGmzDzggVm9KBcM2Hx5Zqf1MuqNN9z4rJjVhJhhBGh
         8Lng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620730; x=1798225530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=koSoUMK1wiKWsGuIwe2zpP6419G06gE6pRHdrok9UkQ=;
        b=GhTSld0EfCeDETJpYRpxYvSo6gtu16MCoBqjUOt1E22glidBwxMN/leqxACr7NijIk
         aikcavgYi6dqLkA0jb6Pt2nAsZqoBeCtauz7gFNjpI5JVk30AthuxUtydVApsitFd9B1
         NcB9l0CT0YlRQ+cWA5NJh+Qb0CLgSJoJ7ljM3T0TldxdWSlaOLIRiwLVlc3eo5Rp72z4
         K3zwrAXQ+X7R/ZEaBbsNrgcm6CWWwfiwBalq7rQNLrscf0y8rH3xSKy/imTHLuE2dCZ5
         zHtAOf09N9xc/m5DhuktE8Fwx1fpgG4kzZ1LSLjBrrrvdcyS6UuF/Yk6xL2rW+bi/OHp
         FOHw==
X-Forwarded-Encrypted: i=1; AL+hErEnKofz7ksUbCpU5fmnHeFkUFS9oA8bhMA2n3FlKfxT8zmlseS96hIP5YCINgJyuIkjIhK3DbG5hjVAhWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaR6Y6Ye994FzLFbz6BcnY05Sh/MQMu7RG+zB4zgv7HJuYY4Ly
	W8iewU0sgEwr6mCzJqSbN3dZ0zGeLb1rxP4305ASxranmkEnw5yCVCyZxHSngySNUk8=
X-Gm-Gg: AZFdTZeRR4JJQBBWL+RFEaU8o9Lq55Fm+mkWjFY+sUyO3ylUo3Oy9VjpM7oOhxxajP1
	/TF6zId4h8DyKWNjb5ZXrKpe1qqkK4xy88qPjS/IbTrWJsAIGvJq3JQ3cB5VrHlYBFpRlhfyHX6
	xp2MdJm/0efJb5sjsDeGlyfFzIen14PAafAffW6Os18/eoBDJ5FnGMzx9g8rMaqZp7FfqJNTJ2v
	40RwFYnK/KB4q2Rh3ihYyAybeKZUYd7JLTaxnVY7G41eAeZfbqX+Hy8LqPt3/gieGouEiDPNmVr
	aiXAiOxrHLeZD39it69ZtBbm20Ey2ceh5sTChN4Vk++zr8f1egxEtez3gqS8e8uVkonKIoHOiul
	hZCYwqY/3FiQhszMU61Yw2nnbaoe8aJIQH+86T7oyPNjLDYy2b/u0vCP8qQtGX/0TGGxP9sqDML
	8kxlw0voSOZmv3tWunWeNSAZwcK7OTkL18zZTSg6MoEfR752ngcIN9iqoD7/oBdWx94RoxuZiAV
	WBieTBCyQYtwZVNb5ZfdoK5HIr3K+nylQmnDaBhsoigTJVdCj0Xuo4n9xc84t+Dhqj7ANZOGcw5
	XZuH6YxziDmEzKdvr0e/7WpSRvnET0wB7rOLrCJHpgZmxB2J/9RqUhf+G5wsan4ugQ5L9p3x+MV
	I2Bq5KWRQ+XG3abM=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id 5b1f17b1804b1-4bda3dd1b21mr69419685e9.7.1797620729965;
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ae2b32sm63535735e9.4.2026.12.18.11.05.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:29 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:14 +0100
Subject: [PATCH 8/9] clk: meson: drop CLK_SET_RATE_PARENT from the
 read-only vid_pll_div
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
Message-Id: <20261218-clk-ccf-range-fixups-v1-8-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2015; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=JhB78+Q9XUcJvHvlny1WWVGvocWQW2Pkt8XZWmpEfFk=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8SbNY8+7l1z8azr3/3PolTqe18t222hkmbSmn7O
 u8eg3VlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIfCAjQ1vGgRmtjAmy0/9m
 r33csnrWua0CVctXPrNheVaqOm/9Mh5GhsMqJyY+z3r/T8Pn8oZbV85pOnz77fLoafumr3rFqzf
 szGcAAA==
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On GXBB, GXL, G12A and S4, vid_pll_div uses the read-only ops and has
CLK_SET_RATE_PARENT. These ops have recalc_rate() and no
determine_rate(). The framework handles such a clock as a pass-through
clock and sends rate requests to hdmi_pll without change, but this clock
divides the rate of its parent.

Remove the flag. A rate request no longer goes to hdmi_pll through this
divider.

When read-write ops are added for this divider, they will need
determine_rate() to use CLK_SET_RATE_PARENT.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/meson/g12a.c           | 2 +-
 drivers/clk/meson/gxbb.c           | 2 +-
 drivers/clk/meson/s4-peripherals.c | 1 -
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index beed610e4a82..9f872f5ce392 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -2760,7 +2760,7 @@ static struct clk_regmap g12a_vid_pll_div = {
 		.ops = &meson_vid_pll_div_ro_ops,
 		.parent_hws = (const struct clk_hw *[]) { &g12a_hdmi_pll.hw },
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 2d5128c0bf9e..fb172afdb122 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1902,7 +1902,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
diff --git a/drivers/clk/meson/s4-peripherals.c b/drivers/clk/meson/s4-peripherals.c
index 0d275628e78f..be0a5b368938 100644
--- a/drivers/clk/meson/s4-peripherals.c
+++ b/drivers/clk/meson/s4-peripherals.c
@@ -659,7 +659,6 @@ static struct clk_regmap s4_vid_pll_div = {
 			{ .fw_name = "hdmi_pll", }
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT,
 	},
 };
 

-- 
2.53.0

