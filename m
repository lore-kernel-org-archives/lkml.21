Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075892;
	b=nhTl8iH+Rl/2PQFxx6RZJCuz+pBzxpmXgogIdEHLDAW4gNV5bG3drXqJCLggLiZdAOmH
	 lHEgRGp8ITugQGwzAVXnrs3qhG+EPczq6He7qMzwFL2gUKO5/JzVsNAqPRl8zUYGVx5PU
	 hcHXpmczw+P625MKr/1+nI+WRH/3SILapwMk5peY0v/wlzhKqv1xSc3NCmP/QrP53sLzY
	 uYxXstNAlMvtk/C4fRg19eODG9eSdsD0G0eJJqIY3S7jtlUQN1ctezgrEgO2yIXqVYe/R
	 nUBVvlq9iVCZWPmhrTM7vkL0g0CmXVc3ocFxOrqVmnr2FYg6hLWFxdjPZiT1GS2cnvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
	b=kMRdo2pEumranlmbgwo8KSBfgG7p4BxkNi5SWcWB+mnj3k7/LrZZVk0L0C1pOF7FQ8vZ
	 e64vF8vTT3ijZ5eKSCCRfTH/d7UFEH/MyFTjxchrYLaHBGfeFGG9wQV0dl8JAQeJcp+wc
	 MoQQP5nykJW2nzCCN+L99STV1WADTjIpPpmeI2JEFzXbK94xiRmbGa3T+Pfai41CMiCfB
	 +pftt/Me33sImCzci7BrLO1DyHpncKi82NohQtKXV8koW8sVwz2BYVQJJWPcQB561C5zd
	 4paGQXGcqwZNo/j0B9Ndpo9ZTG/35bOMTEmy82+675L62C0j6oUZZ9EqGkBKm8QEmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BCC606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96BCC606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hGn6cgO6
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-86652a70a63so1527045a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075891; x=1798680691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=hGn6cgO6BO3Vib5Hsr/3vJMXtaMl/ZJQxUfu/Wc4eQ0nN2jV7Rqcv/Vt70NQjaRm0w
         W+VSmNJ1iLTkpF4MFk3DqXo1J10bv2jOXLvXxeFTIIodXqTrmVbjuX97ipBAK1w9ZnCE
         gd4pAdRMlgvGqi7V4k3NXlAHX4iJncuuX8lZRn8k5UIWSh/AlYRWs1TXSP/rM/S462X+
         BMKGoEw1zfgQiSCpG9a2a2zIo50j+bC6miJNzq0SAe/2RcP1RriDMCrv0/dP82e/kJO6
         RgvntV9JBwYZsbLb+8ncv3AKE+MIBFBO1p9M2pSLbSuLYdkFcnV76LWktmwTVqtkGUj7
         KCDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075891; x=1798680691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eBnmqSy1g/jh8ddp5Y67k1bNzXi2Q/uRAZSSK2r0duQ=;
        b=oBK6xYMdcmpGB+ysyTQhJHbt/f5j85MwQjuIoeZK9sAmU7VZygxYcVVoaIf8ih91pB
         Onw+nlzGwi3juGq3WOwj4yzzbeTEgM/0vsbghU6JKJImYtDPhXdlZG7xDZnfU6yOrRFM
         WYBZmglVSbCy2LlXszwDTmREm3cN+XUaXiZEIFNTtZQKnKYyDm/bCr/KYymiMpFTqA0b
         5r6eAonbrTVHT8WKKlvfLBoZGW2sRzYq3pbYL70hTe16OaWYsq5PWl1rwNeob9Anac6t
         I9Q2PhrTDcMEcW2qws9Mn1kaO9/I0Cbll2JDoB2mX0BUQVBsQE2GyW6Ipybxl6U1tqHR
         /udA==
X-Forwarded-Encrypted: i=1; AL+hErFhR5KNLlU0kLneRRWgHZpDDrPbnfYC+7oT/NXa+K5Ubk4oomAtc+E6S6wmYIBJ7Xg7qnUuXZk2HZtH95M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp38yy8dqNxUjxDLFq+IsQ9wee4MOI6+UrCwv8rV/eHcmvUh0G
	7Cr51WzFuGRdGNVxkGO4x2GPKUeKGpNV/0JLSCQHPflK+6tTLseYiT0c
X-Gm-Gg: AZFdTZe8vsfdKOfBi3ptH9/5MxSgn9LEo6K3myCL4cGJ0q8bXS8IY6AHjDiHeajz7S1
	70Vo7MxWO6I9GDx5yruBdc21XHufbdcQvFtOTflas82zqc14MghD022sKTvsC6OXoeTcLxOMCKe
	X5SVcCqSDGDoAQoD8W+jzJKHQaPsmjunPHDZAhZ0GTCdG1KyuA0h/fqQ5/sRZjfyrLkbzTKHRgQ
	9k5oOtvmr+wUeUUfdEjsEHGQ+IpTKwPnfHJlW40EoktSkuaE4aZUWODt6PvhE4ndsBiPbtNhyqm
	TcK9Cwx1mV8XbqOJxmT8MsocJeU9ZD3q5FdGePsuOnLFDH9BsnXGSSs4F4Eq/KMc0D0WTsubVdb
	l3g/zCmHCODEsgJIuVHzGouzL3yL2oXg7SAPHhFFhks/OawFRJ3ckBsZ2wzXjMqfTtXk26UvwFa
	ULWD08Y/7RwL4Z3RiheXH9gJsqE2wOz4sX3eZRpGtFxKE9Mupd1maUgKpqnPTPmEUvVBVaUIJr5
	b9GYOsHEkXbrDMzXcH3UFw0tWpThbdDaxqS4iU8lO3qIEjFCdvQsh1VuMWXbb+/A3kEZoBUcTih
	FT9WPKDFaJZ2JLBZPyxBbZ9WivBomqLsJF8VN0az+t7TatGh+bb6CklzxElRURC2USC0ziI0Jwe
	WxEKY1yqem52U9a6JsEmznlaxs6CREEf6HkQOSrcZdgqksZrhlg8e/F3E/c0ZiJU4nL95aCaHEw
	Tm995mrtmkUmLYxGseKtqo9s8K+4adOeP1/A==
X-Received: by 2002:a05:6830:2707:b0:862:c685:84bf with SMTP id 46e09a7af769-86683efa73bmr6765099a34.4.1798075891641;
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:31 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:24 +0000
Message-ID: <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

The error path of rk_timer_probe() and rk_timer_cleanup() disable the two
clocks of the timer but do not put them.

Put them as well.

Fixes: 468b8c4cf396 ("clockevents: rockchip: Add rockchip timer for rk3288")
Fixes: 5e0a39d0f727 ("clocksource/drivers/rockchip_timer: Implement clocksource timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-rockchip.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/clocksource/timer-rockchip.c b/drivers/clocksource/timer-rockchip.c
index 540a16667145..31adeeb13d74 100644
--- a/drivers/clocksource/timer-rockchip.c
+++ b/drivers/clocksource/timer-rockchip.c
@@ -153,7 +153,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(pclk);
 	if (ret) {
 		pr_err("Failed to enable pclk for '%s'\n", TIMER_NAME);
-		goto out_unmap;
+		goto out_put_pclk;
 	}
 	timer->pclk = pclk;
 
@@ -167,7 +167,7 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 	ret = clk_prepare_enable(timer_clk);
 	if (ret) {
 		pr_err("Failed to enable timer clock\n");
-		goto out_timer_clk;
+		goto out_put_timer_clk;
 	}
 	timer->clk = timer_clk;
 
@@ -187,8 +187,12 @@ rk_timer_probe(struct rk_timer *timer, struct device_node *np)
 
 out_irq:
 	clk_disable_unprepare(timer_clk);
+out_put_timer_clk:
+	clk_put(timer_clk);
 out_timer_clk:
 	clk_disable_unprepare(pclk);
+out_put_pclk:
+	clk_put(pclk);
 out_unmap:
 	iounmap(timer->base);
 
@@ -198,7 +202,9 @@ out_unmap:
 static void __init rk_timer_cleanup(struct rk_timer *timer)
 {
 	clk_disable_unprepare(timer->clk);
+	clk_put(timer->clk);
 	clk_disable_unprepare(timer->pclk);
+	clk_put(timer->pclk);
 	iounmap(timer->base);
 }
 
-- 
2.56.1

