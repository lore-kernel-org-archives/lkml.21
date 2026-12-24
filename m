Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075880;
	b=uvyyBrSk6Y8xVPX15Dpl5yqcgvW6kkqHOKLUUhrmxFy0lWMlodsZZyfNID58ab5hvhx4
	 f5KqlLEf/1N27OJP1VUFMIDUSoF8V7RYXL/cAjbtWNCmC6MVpJxaOMg+cQ4QUAX7PpjS7
	 zaxxEnJhNyzJa9Y/XlE/zQAmZQU7Mtps6eZC4unltrQ9A2IetCwBlzLqxIX+gHeZsoWhS
	 V+uTto6kl4ig4XcSXSSTEQxPISKQobZv5h2K1kWYt4T+9ti6GiyZcBpoz8+XGZPPIWvh0
	 PWpg/ZdSExGexZYY+ieqkZOju9u2iNgl05VMcWCU9YbHOVxl7Y/LJ7nVGWgydG1cGLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
	b=RNWBXdpcVyi+etksB7Pg6osoIgXd5if8cvEgKIi4XINqxNAELH2s82Jea4zDca+onO+P
	 roYbGOeErzRxOjUZLlZxesW3JpVkfp/mGrYEaL6Ld0AYLeRa/K7UM5snaLZn85Sm5nKdX
	 ibrMdtES4EqRQaqnKr+j72XrgF2ebJp4iR3qcSHPdS+yRSjJAUS5oayKwzdTm7yTb0Vvi
	 cW+JzSmLMNhHnzmT8NAvIumQrMQvyTczw1bmAQcsbFdU59n2DLRjpUUYs9GC1h9mN/KzJ
	 I3KNIEXzINcDf//oWd2ijXfnLAM+FmqktcL35icnTnqPj+nSXY7onMI6PmA5zJSNXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="So3fuix/";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C217606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C217606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So3fuix/
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86662cef137so1217390a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075879; x=1798680679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=So3fuix/Ufx0WnNKkzz3TX5apDQ5l3hB7QlPhUCR6d1SD8bE/ivdTP9VUU0o/K7dkF
         E4i4hiZ6+/aMY5iX2L1TxtHWji0dR5jk2gfTQqShPmpc8bP/g1Y5DweTmsHwKMF7+p5o
         7QPOYHD8Et1vBayVCxiwgL13oxPCPasRgQcZ9LcxC0m/FP6xsQQksnzoUmtT/a5OI953
         T+jXcZyi78n+fTSKreUFH8R/AcWiXznEftWWLBybsjActdPq3lj5B5kb0gw+oGPDpli4
         wYWOvjkDL7uCtx5FpDC0JLn5shyPG/bSDx+3Gv+q7N6Z5A1Rg8fWlgpnPN3WvJU4Y4NO
         gAww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075879; x=1798680679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=NnusHTwHNz+ikXKOOCjXVXdeLsR+2XD7PzQPHSdoRRPsmPKbASECFGRyxUJS9uXEws
         fdU45Z69eM0QvKxlYllL9lc+4Dn/xDfHNDaGMPMhIkZYVmxckPAoBLJ5e8uxkaquztbd
         rKhSHEXBFhlwJsz3/tOorbBnbA74xLBAiMj5qKiyhHQ9pIqhRXOenCkL1Vgm1wChUuug
         mnZZGLxyid55/aXEUPYk82sCO0e4heitk+LRqHgoMwCfS4HwY072Uej93y7wH00g43GB
         x1BQtpGIjTxadkinWYv2Mz5npmyPq5GgCFpFfK54j3jk0zVx4JQ5Dm+BKZJXLfgyQlVK
         5fPg==
X-Forwarded-Encrypted: i=1; AL+hErHpoG4RR4i4KhwafZBOfwcYOnbbQHrHoZXLf+cry2Hn3GsvsCdq/SXvzyJswXaeSEqCQOVo7lBkp8MxfAA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsNDI7S8yiUJFbmdKTSuNWgykXGRVIb4wGQjfK/gqhWeYyfxMW
	+//muLl3ke7B6OMEf8NR70P2mzoafoh+YtlIcNQZqxRQWu6zE8WNMfOb
X-Gm-Gg: AZFdTZd6qi/LTfrbBsvZL36NpxBhrRG04Nq5XoK7omyc07rfCOI9nY1b+5aRo1YOsCN
	r6Q7mxiDyFvKGUyA5eiAs44VFFH7TbMJLk6sTzffAk8YoBkyKIhwBEG1GMcTrztxX9sZFemFgyW
	mQLScUzWkUnXVc/qgbEe0Q1VhSE17THuwoBSmHCWPIPMtd5h1wLCv3omaaGaWGwSwYQhYlm+8HE
	tLyj8Ae3UvB7fpnTr5RZmpxKVQeMXFaCQYgrDCq9qnMxxRNAWe5YveAVKShtWtwgx66CLwMaEUb
	XWiu0i9xHvkm4aDTcQwQ8/j56lkWDS9e6NB4tfnQ+hTPx78T1aTEdgKJg1VNELXbxNJwKDBE+aA
	cM9vluJRLeWuEGSnSLzFBAJbA4t+K5a3IaK+zpRyC0aXUqRrqKy+mlejFTLgMxH3mQ9DLHfMdc/
	uvtQ+VyzBb228WHE0l3TAvcJ7O469PkHsVcz7MDkf+VtcGMPYdwKcJ3+uYQxrd4OKiIB1jYgPcO
	GQHJTdHYnru+uOtyqHLECc4non2Pn54YN6wmo+XBaOUk+vpW8WHp3fxzKacMQauJn4mje1Pw5OE
	LXulJMHlJyWOzywPVcLbGiOEmGqP3KQiqXFOrGPGjokPZHEkyW7KUO/TxnpEOI4eA8ojn30O+2e
	br9Xqpfg6d2mifLbPsvCtPgb286dE/2ZcxeNELD1x4jwbWekXshDsLmhVSc+/k9dPO0mJiVukm/
	I2hPpDX9h944+B
X-Received: by 2002:a05:6830:2b29:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866840bed12mr5732247a34.26.1798075879317;
        Wed, 23 Dec 2026 17:31:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:18 -0800 (PST)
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
Subject: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the clocks of unused timers
Date: Thu, 24 Dec 2026 01:30:18 +0000
Message-ID: <20261224013057.3518964-16-oss.patchbox@gmail.com>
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

Integrator/CP has three timers and the driver uses two. For the third one
integrator_cp_of_init() unmaps the registers but keeps the reference to
the clock. The same happens when a timer has no interrupt, here and in
sp804_of_init(). A failed clock lookup leaves the registers mapped.

Release both. When the clock cannot be enabled, sp804_get_clock_rate()
has already put it, so leave these paths alone.

Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer init")
Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-sp804.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-sp804.c b/drivers/clocksource/timer-sp804.c
index d69858427359..b1790edef6b8 100644
--- a/drivers/clocksource/timer-sp804.c
+++ b/drivers/clocksource/timer-sp804.c
@@ -318,8 +318,12 @@ static int __init sp804_of_init(struct device_node *np, struct sp804_timer *time
 		clk2 = clk1;
 
 	irq = irq_of_parse_and_map(np, 0);
-	if (irq <= 0)
+	if (irq <= 0) {
+		if (clk2 != clk1)
+			clk_put(clk2);
+		clk_put(clk1);
 		goto err;
+	}
 
 	sp804_clkevt_init(timer, base);
 
@@ -383,14 +387,15 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	clk = of_clk_get(np, 0);
 	if (IS_ERR(clk)) {
 		pr_err("Failed to get clock\n");
-		return PTR_ERR(clk);
+		ret = PTR_ERR(clk);
+		goto err;
 	}
 
 	/* Ensure timer is disabled */
 	writel(0, base + arm_sp804_timer.ctrl);
 
 	if (init_count == 2 || !of_device_is_available(np))
-		goto err;
+		goto err_put_clk;
 
 	sp804_clkevt_init(&arm_sp804_timer, base);
 
@@ -402,7 +407,7 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	} else {
 		irq = irq_of_parse_and_map(np, 0);
 		if (irq <= 0)
-			goto err;
+			goto err_put_clk;
 
 		ret = sp804_clockevents_init(base, irq, clk, name);
 		if (ret)
@@ -411,6 +416,8 @@ static int __init integrator_cp_of_init(struct device_node *np)
 
 	init_count++;
 	return 0;
+err_put_clk:
+	clk_put(clk);
 err:
 	iounmap(base);
 	return ret;
-- 
2.56.1

