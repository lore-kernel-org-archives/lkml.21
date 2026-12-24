Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075882;
	b=umpVuW4CjznqyO9vuOg8nKsBt0qV/Z6Od9JvjuM4DeJRMCo8vZRvckaAyT3WvhoR9gcK
	 wXEKaRYn88ExP0gCgOr23iiNJ/xoDYkKJ9FZC44DXTkYupPwpI0zFmuPAlPNFg4+EsZh3
	 xSCOug/N7rylVrixLwxdXIFyG1P/XJBfihWoM8OeHXhcDTqG4ZZzy1tKYVwGyhCVS5CMe
	 wwGGYBojoEhfJ+ycxVrIMA3/7xhI6G++Qn6fKt/8IsuIU+nWEYikAelWX6kS5OYTL8tGG
	 234anLEzVYq5fh9BKLjkYMZkak4qKCoEhWx3aMUqrrFm79POP8YZc8BynFT7OUY+pkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
	b=bc3bIKV/sxd6y8lM+GvWVb/6ZNjzBdTILv0C/vJ+F1Jf4HuYGE+QuNhURLuMA2yzrBD6
	 9ARZ3NggVsH4NyTYaYAc0zzASg7OJEiefqygT3wZ0q8Y+uUab3fzedj9KZx12XvyYjTbI
	 hbyoD0dxOL0IqMXPdwxhA2cP7hi61dW5y8NEaP6S1x2yLuGQvwpmTMW0e6n/gnpSCu1q2
	 m7Op5Tar+YiKB+TKyP/Ii31lA5gClSZlKu47jFEflLGXJchSpM/3KazMboDO3MxsIROGw
	 1ZCOlP/Z/o+WRIedo4cFjhscQuBJXkJWDQLGl+nGuVVQgdYpr0b5QBjJfMUhkssKKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C75606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C75606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RT1ZGRsU
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7401ba7613aso360783eaf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075881; x=1798680681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=RT1ZGRsU24cIyfmavtsVBusTjark9nHbIeJLRNOOg21oOZXCgnz1hrVxlu/6alPtRi
         +Q36dwztYjJ26ZznwMHG/vAdlMUR5gz6XGAHL8tk+kAfsrnecHzy2CsLjGCSExZKHwv0
         ope5TRYUbqEf0td1wz8O3vA+EkDnmRBUU/IJQyfvlWalrZQc+hO9hU3UKqcibfo3927G
         MffN0Ihru6yVRQZbELCN0wOA3N7r9QRFgYEwZfjvwGosHKotcpO45nCefrIypJOMH7gW
         ZttHaeuaCn8Ng2Xim0hZy6tA3lC8A8iY08FYGG3PHkS6kzAzzfVPyrGHhlWNUOrw4xu6
         tZBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075881; x=1798680681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dqaSXlNVNIP0TLQ6DJBJ802lnBMut/HIA2XP1U/mGA8=;
        b=FVEFI7DEy8ayBGgKb34xzhar5n/D+2OKT52+t5pffUn22lbyo6GtpO3A3aVxdBDMJA
         FdPhSSQVl7OZkQY7LlIvmDCb+ETA0I0bBD4778g1yirgbGg5GvQmipF8U9CIgmShOM/f
         ARwQbJ7DgEQQ0jInjPzsDCBeYNheOgTn2IP0UlZgwEVxrnpm/APGeUfE10ka8Zm1N06c
         PMaRYfO/4LOdVEGI/7oiG3UnHASRWfKgwrECu/gv60D/SiX8+YVYbQaCKW1cFhmts8sN
         zlh+I5KcAFtYkBtnhFpWdXdLaghKwsV8hJHZbdZr0PhBe1yEqR5ekLE0Ag4YrCOQI5CV
         r1Og==
X-Forwarded-Encrypted: i=1; AL+hErHFsWoXnxuL+kA7olpdR28H42H+wJCvlZC6lgttdmvXLSBug9dgJF/0DO3Dd5fjSay7Njtmow8kLFHosSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8JjpHsEgC7r6aLktfxdnRUyWkFTy3HECPqLltHNbPAg9rb8SG
	0b/QlfAsJAarqkgD4TSNyk3T1RF67tXGt2OUpVb4n8NQ1q4k15Ox9Ow8
X-Gm-Gg: AZFdTZfzfXEVO7BR81uSI4qQl6iweFVkuMEcUMKEhDFDlu5hXjxET+fHXCZ6vHvthaG
	4bkq+5FOWrz+1ggKxtxAgHIlah7pH3Lgqpy+OqFhZZhi1xqYrJXfNgQOgNWPLxjXWGA2Oz1bfJd
	SR8H8iPS/p0eUdmcc8tPOkBdW2j5fu/0muQW0i5EtyvqbNVTpeBGnemx+rcB87ecqvz707I6X8N
	ZLwqI40rMT56R7mI/1UX1xryL5yhDhlD6r7qEv7HIcD1/zr4s57++e1lB3B8GHz6MwGGiqGhOTf
	xRVvqhqx2dlT2nRj9kDpJRlnTbSuyIgq3VcQG9Tyn2vJ72lRwQqSmobA7zVxIBdPc8fcJKjCc9d
	T7tiUPUma4TCnMNOxjFz5qImpowwLyldkyZ/JfDG1oZsSD+tasTv70d6qvvtDXWgd45njrmeJxC
	r9rDliFUbiRzU4etJ5FmpKWnLi3TtOFXTKZHbJhe8/kjhgwBph1Qkk8Fq4RqhVbnvfVP0VhEf0C
	oQxPU6T60mciIBq9F1EJMylfWGyzSxlgEE/v0bW06kSDXHQan2JMDG2n508y9sdQQJaRo2dV5Ca
	8Z0hb5pWiQfTCohqPeJfa3RiDORTa3plEyRoHjGvHKGMG5YYyy5gM+6rwL51gWbVmwoGjWZIHZ5
	G6DqF9HTJRFKoxIWHm3iFv+IIz/anHmZERBi8UxtujrcnRDNBLTxpDBkmSjjWuMIK2NZw3eJ9bD
	AqhpNltQ8YXOpZa9Wu/eMZzSP1BLtF49jtOg==
X-Received: by 2002:a05:6820:1384:b0:71b:3b7:f5c0 with SMTP id 006d021491bc7-73ac7d99553mr6117548eaf.66.1798075881039;
        Wed, 23 Dec 2026 17:31:21 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:20 -0800 (PST)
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
Subject: [PATCH 03/12] clocksource/drivers/integrator-ap: Put the clock of the unused timer
Date: Thu, 24 Dec 2026 01:30:19 +0000
Message-ID: <20261224013057.3518964-17-oss.patchbox@gmail.com>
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

Integrator/AP has three timers and the driver uses two. For the third one
integrator_ap_timer_init_of() disables the clock again but keeps the
reference to it.

Put the clock as well.

Fixes: beb5818bd012 ("ARM: integrator: move AP timer to clocksource")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-integrator-ap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-integrator-ap.c b/drivers/clocksource/timer-integrator-ap.c
index a4c700b11dc0..5f736b1ec9a4 100644
--- a/drivers/clocksource/timer-integrator-ap.c
+++ b/drivers/clocksource/timer-integrator-ap.c
@@ -217,6 +217,7 @@ static int __init integrator_ap_timer_init_of(struct device_node *node)
 
 	pr_info("Timer @%p unused\n", base);
 	clk_disable_unprepare(clk);
+	clk_put(clk);
 
 	return 0;
 }
-- 
2.56.1

