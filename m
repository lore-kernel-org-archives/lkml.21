Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075877;
	b=COXVv2v1J5FnyzlVWmnAEn34O3USQflg1A17uMxx6/pFgeTuU7blXtu6HoJ9MScbEZRo
	 jRjLA8KcITc+s8xOSLA/p8/qMVkd+775DiaQnQK1SQ1iV0qRi8nPZpVBCq3us9ETtpy1/
	 G3dkctLMKgceybzBLX2ROpgI0iIoUSgVGQq32FaOQ0fk633jkSrZRvJuOamqNraxYW/VS
	 bL2rpFqBRjzpIoYtIEIzPNJN3WzwAhL//mtMT2Q/HLwY8OHJHXxlyBuL7JuaSMOlgtXIk
	 k8lZZc3Ru2qZ/7+8MkVQA9uZVhr8P7SN3LH/8oFFYG6Zk0i+nG2MhLDwmT9yQJwQshA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
	b=4G4lrFX2QadIhOqHyRfAPXegZbJNcNGol8R/EKH5oOOwLx9OblQRUMlatS6p5dlSfAnf
	 zYNfBbbtSGrDJFBzKorogGt6T9Jb/kdvrB6lTFXRTyYSEtckcHyq9sehkBhlbtNFQ08Yd
	 Si3l1wk+ZNqufQiifQIWTVXGvwgY9j1DHgfhEeeizhZ8ATkpsL7n49s8qHO5VmSTEXkbJ
	 np+AWAV5s5TE+4XCFaI6HLjoxDAw8BlgpPnaNiAESy+dD/xTxenojIezwQ97AmvxLM0qA
	 kklJrluO7v6fa0GfB8njG0kfMdbGAE/WPw5a50c/7+/PqIBjK98ZLLdllYsN/CORm/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C6FB606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C6FB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YrY6IK8+
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86667bee4d4so1393150a34.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=YrY6IK8+bkoVPCXzEw5fseyTMx3N3WpxxUm4GrjIVzW47vhbci3eyUjEb1lIz/ZOup
         PTQafqpEp2/z2PXRnbBRBHJJOeAaGC7GY6PzhKx5UNitAtRVzwuzJsSvzFw+PRpmaeFS
         7YLSfMEYQ5I+k8eU11Xt2RvF/d5mEiRqLNhg6CoYblrX/IbbDPH8/HWNH2K1/2Qp+5cI
         hTkfp8VM1jLfMYb7bL/HuHcf0UPKZKYuCeXJyuPqOotsqXYFruHh3KFekwngbTjSh4fs
         9a/0M5pmxvznSANw7XEO24TgAonM4LUK46i4sWFRZx/GzhZwe7XNyCnMfQq4Ixevxi5p
         T1/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=BS/C/4bwt7ESLiCPqZdbwiEfGj83lemIEnbAAgUVEUpymzFMwkI04uVjhTShiSjvYF
         EBe0xg9vlvV0ELBJ+RszCCZdZ/eSld6hkf/LoZkq6rxEbrK8DeEnlfxd6FeyZSrod/Tl
         oSJq/xsmzMT+9W3lFjoNmK5C+NUNgM+bpIXi2n2jo8OepV8uYBNdJbqSDa46Vs3IC6I/
         JrhOGUg7EF0CjgquiTGTf0oy1fRv+EsrnXea6qxNezvIIiyoQOyIvaPW+F24R51WxRcn
         GdWORvb+yEkZpWDbJzNG6BGGPN5bNrlo9P/5Bnb5C7Fom8bV31XtlY7X43ddRbhJlXg2
         NvJw==
X-Forwarded-Encrypted: i=1; AL+hErGYl0mlC/CuLcaHcoX4Dsg3XBwz1jgc3VNUOJLPDlNjEo2x5gZzyrqcAS90XoftsXtNFIBiOI/FjSDZkPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmMTjKLSbC0xCBdl8cqg7ZmiwTWyg3NIY+jldP76ApKqcBM5YV
	pjrbRmtbmDHYMCCdP7jsef8Fb1vpsbBHqqVtyfFH7N+VYkYE2OaRYL7Z
X-Gm-Gg: AZFdTZcO2bHTr0Fm9n8qxylWSNolyEAU21BH5PC0yBcZuFYXbLZ/JnS1MCTlpXzJ1Fs
	BCHuNDNDQmcijF10vTf7mzIXZDMdie0hXh9wdYa9X6ncxHpSkpD+mTXHiOcSRFB4MUjeo5sXWMS
	3JPwglDiji4NUyS+QMcDwF0a05iS2P9p1yedXhKpSCpQdoV1XRCErTAepEP3xwtk/cyM8XHNbRr
	Cb0hFt4DcUbsmrZ/XuAr1ARrbx+ycGnlnW8Wk423fv7ZZqRJnW+ZvFDAmY7HaUtbzZDPXgo+pSO
	PqHjH+mBSG+1tybcp4ugPhWJcAeqJCjYIJVQo+jwFDUVZLDvk/z6a0rMaeWbwgWDePtcw1JY1v2
	a622z0JVJh10CkUR3Gi+Fw6WhFCxvF8XpKcQqZUzkvYnhoEMbuq2oj+8kUGpji2fzsN23axqXqZ
	IKiGYifSFpU0LronCHqNQDv0xcQYrwh81dWh6e5afZ97X1jyLAart3PtBYvBhUnD436/OfanjJz
	qtsmvT/zJT9VXJ1dB+mfjnceiIOqpn2xpl7JAbiAl+qViZFVwOK6Qrmuc35+OTRxOMlo+pWLrdi
	aU1LAgeFGfMX4w6Qkk0M7kIbb65VsxsI8QUylRr6bjBDxuiXoTbmcmjqc4NB05NcoxfO5GVzUDc
	ngOZciUa18EGbFH7S2I53hUcKtc309jFwObjjkBTT6nFK6aVCSaCIaCJ91IoI0OQ5jNIJnYAg6l
	3ozpS9pJ9GtKwa
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1

