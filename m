Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075888;
	b=oc0rIOvSkwyAq/bK/ZVQQ28Uo6szJDjrjbVw4LUFARN4jSm9LF+1kLHX0N3+mwJkEgQn
	 1unqk1CdnVFJxyAXYsSH6C45HnGMX0U26zjtIFf5r+N2oe00KJZ9MxGiFdzr4yoQ5FSOo
	 TrXTRa0Ceq/BMFEisBiw+w1BjH6xntwvq9I0Toyv4dPjhjt8RGgxlAtTuEVG0A9IzV3id
	 33YyQzL89EIMUFppuUuCLvFZhBbPZoE8RG+F/EvIJNPtEXO7N4PmQNCe1bL3tNb5QBAW4
	 Lgvc+fTlLqSAuFNvo847L9MqyQyi5/aRxlrxDDX7dQBC0iR5KYlurQhi7/Gfeb+OUkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
	b=l/6tqjfL+qpBePzj6pKGzoe066ns2qNWDdY7HrxGiWX+Sa91YYYKY6XTMmEYUwnsWBd8
	 tKWQvXOzEVoUaEA806MSoG2quMTdH9YEaZLBnZK1Pc70BzDaZI3/uJDQBnEN4SxD29wy7
	 GnhQ6bo3WIJ8QgTuA5maLLmt43U4p6B69dH7gGvSdWEnSE4T9AHF0gkLT5UlaPWDpalf8
	 WCm257EZ/ywDBemE7f6kANmFla+9FYvCB7V6hivhUICZVO9fyEorht8N9pRb929j2QsgM
	 hKpBWR+JBltVn8qpmdThWLR7Z/pSoZWlfGm9t5yf8v8Jk+4JSau9uJQD57AjlhhMSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/mnduCj";
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22C3606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C22C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/mnduCj
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-702fd86d674so2430403eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=z/mnduCjpvByfzqW16yiR0y1qOXesrbxH2hPCJFnVJst4KwlDFwwwOJogsQEDggI54
         s/jGgfvR9g0+F76ugmjyPAfnwq/Bxx8358O8jujM5O7tLeyq7PqlsNxP8jnKLV9YEM1S
         Dek0oinyiV6KNw4SIGMDZAxqc/7lZw7icpg1FTEApL+0WB+h/JmhFDA/wFe4hmb/g2Yl
         iikxbHP5+aRw5TCBqF24zIXdiMc63M1XKPF+iQ7Iq05l1JtbCiX6VfCNOYHFn40Bai/d
         ZOt4EsA6Hws5iKYgu1Ri7CgYMH2nZ4JPNmy8ETx1UshbS7rLFzxpzz9M+tliIU77MJGW
         Z/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=egUqgTaUiYE3BdL8xA66zSBzIJFaGasvWB9j7y3JcDob78st85MtqIdVbBigl1vMhg
         ZcCUlZnl22c9aeC2R1wsls3rDGzXZS1wpS1aGR+TEsWPg+CLXA/VUCrUq9XL5SrHZo1j
         a500mpSme6KKAUJM01QkezNiMmUq1H/H/D8pnK894+b6MD4RAGv8dYcJjdjPOqHlhmKk
         yhrojryw+z3Qdr9jau4q2XDjKvZdY2b6qfmSQdnF8iz/ovxjY9GXsVTsQMhVrzYv8Yt5
         H7WEtZp+Uzdrg/7VN1QPZnPkpvjHA+DZDz7TNge2B21q7Yr6QrPTwk3j3RaTIgN0C2ys
         v8ZQ==
X-Forwarded-Encrypted: i=1; AL+hErFB4Gv0k7R0QSPj+7aKdKXfBZPoXGN9FkBeMddKrU2OXeuwYMHEUQLk9TmsNiUEU/7xLnYaSTixzSthCRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Yx1Ii5TGtdrF9cNzG8c6mJnJ5Z+9pTurYPE4Bhck8jLnWKuo
	sGxvK3l+r0MpsFY3zfnC9Xa3tn/ajoS7lNaR1oxmuTOzLK7LLxrsC2jP
X-Gm-Gg: AZFdTZc+NtJhUUVjS24Nys+wefa/tcfUkTqNGQzwrogKz6ElHi6tDWSDww9RxawDu0D
	RmrYIBM5AaYsBr0TRuJHlw00ZAmTPd3OXLCtJ0tU89nRdpUcNUq3btZa3cP/tDZQJKQGHBchyNi
	DbE6Gli66vzHoAm6xoiNIX8tldONytAWeboVaQbzOKpUMVztI/oeSDBJlFjjSo2X6UZq36C48dG
	WIfcrDd8XOPWL/ZpSOeiN/xdbpG0WdVBQRDANpn5PnWae4L/0OD1T6sjKIIiqCTRGCZlrAMKoFJ
	mBvuwMt5vgNRW4DFN/Kgi84gQuPN3rSa8aZl3MFDTJ6VffqLlHbeLwud7GHIhLKh8e30VwS92/T
	i2L/9mP4Qpcbdcfe8b7ZmIWlliBPZHd/4fc/jQFNTeF3IK+Yaax7ktYaF7+AL16hPED+j8XuP34
	rjJXmx7waqabs8I0PUqKRV6oxt3BQE5FvWrpyLlIYm+S+u5PknR4ZRjsWGHOFdLmw5FvFPB3G0s
	scsjAjL0UP218GY5lzzFTsD3QUuqneQBOVZYT3oNeZv/UviBVkLuZl6aBRjsFsoqykGyFy3AdZ8
	7v2bqnXPycZZ6VAdEZYFOZo0SQk98livJKHEW7h+uH42R2hmIFeydnhaogLuuKpgJ8UGtS4sL6L
	TOYBlSjCPTUEs8eco+cOgqVI2cZLptxuPdo/APBL5f2tkJvvOKqtm9z25neVT91IaWgi+zP/KiM
	nutwD1gqMaJDXr
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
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
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1

