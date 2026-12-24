Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075896;
	b=MbBaKLf+fcwx0VuSRHKC4Tn+JnWlAzZkZWaY9OoueOugEanOPSQV12WzG7fPYwmEykrS
	 4+R3diA7XF85PKcrWcRImkrnOkDG5gP+EqLaWEdeBqcafSYi+cR0Uzs5Gg9Tj8VfyCYNN
	 RFWL3+I760bu8zQmpZ6Tp3almQpX90soCrg9uh0ZSUwM8igJ8yov42S9hSntBADnrNKRB
	 IQEGzg7HQVy0dUp/t9ZW57joN7ChUtTeUI3cgC5JsvA4JUYZgemYv96zrNw+G+1j3pb2N
	 Q/osmkwAfsWOZlD3LwsfcKqsHPZVOGz8dHz2WhOTIBi+kQ3cnKbz02P5YmUEhzKmJLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
	b=RhhvCa1cr0lguKkU8iwwqRha9ZRGPXY/ejDKpN3F/glIB+W7SX5rJ1Miu8QYqZgJI9Vy
	 YHT5mQsYK5DckPwE/rFFt9ZCLrqLh3n9U1ovdu5k0aJzxZT16M+k+1E7M6pRam+HwwLIr
	 +exRsqcATZZ5/FlXjh8sr+E4VD3FnNWnDhPnrSTkGhHLzQDTIN1m5BzgcdZ062l/79MXf
	 nbH2bmrBr/JJaPoLxbUtf3mo6jhaK5X9qQDkmndB8BA5W5NvOJvJFgvlv2aAutfowy+4X
	 s3iXFpoKnraDZqh2GSliCt+E4n/fD9nG54RM+f+8zCjAp8mGgAeplNMP1N1zLHBvQ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90649606A697
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90649606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTG9QwdC
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866744e30b7so1338598a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=UTG9QwdCNU6PXJwm2Fa7BO5atcRaQWgM8Ztb3ct5FfSm4G3fKGWC2cVgvisiUg1C9o
         H4etn+29VVnDh4oCi9/nszfHUC+1Lpahr4WOFAqrAw2tjeUtVuPJBD/TOs7EITe0EjD5
         o5J3Xk8v+sd9DbaVX2CwaQ5buubUQfB5AUXV6aSz0f3RSaw1EC7e0JTsDhtPxep300tr
         0FutbwpmTYdD3KSdxGbQp38tGt0REM4n9j6ZecKwLC+VcwCZWnkMi3S/nDbwnn7efX76
         VLvU/Ri4oKPd7eGvIob+DsDYkUaEi/x18msKx7X3uBT6I/Ak5OFWf3QyKyqGMiYp/jDg
         Ua/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=024ZzFaqvymveakTxavyA7nYmx5vhfUTXG4V47nsI7a9lkZogvcNwVpPjop4sI9NiX
         f7NLqK2M/E3fRjpFXQ+SPTnXEF3D+vt4/dlSfy+k3WIDhDPduVZupyzdK0tkFmwUtojh
         PZUwu3dk0OL+qtw/frmbgvnqBizwkQlBB+OjTIOSfwQHz9/fWyKaMOp5jeGbTXVimWtq
         v8ADDAeRzoG/bFsdryNz33YXd7jadhaaRDExEsXlqtO77iodqxPkxQ3Jp6rc+Sm9TsZi
         A5ohNwqZpVcVGnvdP5mebhFrXNscZJYHLtZq24jXbLy2D4tic38Xxaz6I9gP28yVg+1J
         xWOQ==
X-Forwarded-Encrypted: i=1; AL+hErEcKr3qB77gKGbhC7vNh2eZ4XpLayaDs3qcrGpyYiZjZjFzVnAS3OtM6C2Jq+yNlRfd9acNfTaQLNWZoeo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9JpTfeoXuQUs50EQCd5oGCQdTn3Ao0nwWKl+xIMdKBADgzeUz
	zlqzYGPo73TYh2PfG2s2fYA5tFsHKrgGAJWr+BvqrLirxqeyZNs9iBHJ
X-Gm-Gg: AZFdTZcxJUnw3YeJVpEhFhLVRZV/9o0EdEHjmnKvuWvzsO36blKLcAeS8Qenk69XrSa
	UeHGBBw5k/JD2uoKsJS2sfXPfXpFea9+puqopHyfZfZu82EWF8i0U3bfIlwlROQkD9F3MeqlYlN
	svKAk56KxB68pMZ8C69cm2C0solXWc+fsfkLEIRkN5ilLJHZXhEg0KuRifUJu0+dSG/LIEDFJ0f
	4ZFHtGsFX4TCuHyoZ0DhH/92o/OywHxZb0TtrbtjRK5K1R5nWxsHio+j5fyIwMtyPojhrS+BJ3a
	hpGTAoqNe7/2ADljlWPc/kmoWtWU7GEAqiUxgnBPgVk2k/TizN1Yo820w5BquAei451VElyvbHk
	M3Vy7CjNJ7BK00TicgOzzl1Kf3XM3hg06fQogYYcbaE9oYHiv+L3y5LgrH8llxgZJLVldMDkjHv
	RAuQbiSx9Fm3D5nP/bTCb6ygh8JRTGy45b5kEQs5XMmWCmk7c+b0HQc8nn3tCeRB+aoZf52EaKB
	CxJcj6wjqqVNt/2IrgPqsNsrlDmvpZQD+FJhIbPqTLo+S+hRwuQ31aRCeWfC5gQXw2ZdyLm1R4y
	19Im4E/0O/23ZlrIAquWFPh+eQNOfHCWsulr7JahGoQC/SL7fjqpwHXtQhEE5Bukh6G/suqE+3r
	Z4VL1Qct4ROjgJiE/DimAUtZQ1vsEwlDlRpVHW/lx/ARkjSk04vMpjJ/a0as0nzChl5QesS9/g+
	p6SS9rRhC6eaaW
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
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
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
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

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1

