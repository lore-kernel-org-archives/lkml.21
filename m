Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075900;
	b=dKeZAyeHfhl+nsVKUQzEeuUtMPg7oDOUjjFDBUXUCXsyVG9yzDx7D5NmIJMtr0E9mbEh
	 yx//jkw6rzX59TJCPvgETQnFZSTUxQEb3gwlXrW2sKjVYSY36D3GWZUVDcdJcmiGb6GEa
	 Sw+UPYuC7biTrVgHGgcuCqo6vnYIdsAyFO0zOxsl8BNPwADi2r1cFeczzSZ+59lPcd/rA
	 1DfzvwY84Q6gnjFsriagdKN07n+QezfHTUcFBbOyICQnplf8fTl9R7IiHhdtutnkentHa
	 vKZLdJIWwRcjDPtQQlTe12Uwx0OGKyhYZxg75POp+zNOP45Hfz+LfMYuJghuaPs0jwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
	b=jWSeFUCo9RcT3S0/8zIm/6l7P5TUE4kMdooBUzHovs5rgcV56DxrsIIybsHRWQJjnPEV
	 B2PfzQkSX2uCJk60P36ruFPf3J3krGV0fOeUpioO4TIsNRgGGxaveR0T7YSe0n5SjJntT
	 I0qy2AxnB88/p6Sx44S8E377lSV8ki3u/uEo4HVcR9n6wPpkt2BU4t/6kz5habSE3ZnR3
	 f6FRtZwziUIEaB9w9atchaPvjTYVvqqwB2tPgws28FTg0SPCdLbJKU7zbtH7dOU8QtTuD
	 Vh2I6SpK6H7w2aBMDV2iAwgo9m9Ffy7diTTlX7oXiTeF0N5kGFjOgqexNwOlY3bj7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E3C606A698
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E3C606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8665653f0b6so1579815a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=ap155CEIgwbEGYndkPL44fY0gBKsf/7WssELagaV/WHntz6bAhqRDdtN3T2trAECyy
         897lifV0NWLOCA9heHX8gfDruYkM28g+kOzzll/CNUUxz21KfEAh/TaewW1TB6M3PxNo
         vxK62VYFqU4+kx3hnWgaiJWCFOttfLGkyLUT6S+4oQkcFcugd4COgBk7K4tE/oRtjW2t
         R3MMaqfcbaoPZ5S6ROx+HmAlP/9xlu4+jy92jXtj2492fphhl2e9ly7wntj2uG3cFaft
         bkFavgF1RE3lQ1/Yk7zhjZgHGD9ku0+0wTNlnO2xAXAsZ0sFO6K/b66b/m9BP3ayNJNN
         /Ltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=X6ze7nZ8g3XDB8M+5on7hSgiHPT7qWCNvydzyGqeAYGgSIEZvv7mRs2BOyqABQ46Pa
         fdm181OcDePI4TLarjKoAe9CxPu9WM30h9y55vg3ws9NsuB7wGyJ7r82zn9O6cUCVkBM
         xcx2XRj7aHZYJBI4wvFxY1sXO0zHWSUggssGTqOYNLBRc0puwGonfOTTt7qDOWaOySuH
         3+sSerVsKb9CoYAW5FAwmq5xBuyZFZ4Fv9xTmusX8HbGVg7L87pNbCAc9X51bl7nCNIL
         iQZVWObIFMEbTAuhDMpozfWpkXXrm8REsvBfeY/fKv7/ikZueC/ZV6bnZjubXt7dTTuy
         2nfQ==
X-Forwarded-Encrypted: i=1; AL+hErFd6xjm3zLE+/wTgjadDblnk7AqECWBqSSYbHpBkCxC1mJ5lTr5D3skavfWGGtjH0XDfgwieDsxtMyCBsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrCrR8TXrmja9WsDdDDz1qtd8PpbDIs+9tsonzQ0EkDv5Bsj5w
	qpqxgKDiv33PmEGWFgcTH8Ld2wCbiS+/DzJQjl4GEUWH+p8RxFMMqoTr
X-Gm-Gg: AZFdTZd8aYFB44G9DkTjDlasZ3WAkSCmKcASPAzighFP4WBcOUASrz3LduiAKOM8wi2
	a/4j9Uttc6ejANVsZj0FqKCIa4WyVdAJdAN5rdqmz+pgITt6WILku8ZqMoUrySufi0i83+9Lt8j
	uKSNRcTgyAE86kfNGuMcBeSEOqqWjES2HprL4wYD/kBacGR6ByTvvHOHYUaudanCVx7AcwpvuaG
	LcITNrcnMO5T+RPO3ETI914NN5LmEFK60BLC9B0HvPrMb5K62cUjkoL7MrWeazRxBsAa1rQ+Iye
	9bDBzWQbt5fyECdCzzFqw6RExxKFsG/2zPCXGg5FvoyXwb/Je2iJyy6fQHklp+D47zp6JSjhpca
	47kiWfp5potiaWQgE8eUFqAFRp25KGdkZwJT5Cd9zQZM766cWU51pAmTYaxX/7n69KPt2AIzahz
	OiA9K1kPHhc/p66Xaj29RA/OwQ34typ/FNNAjbGOaXgIQkMqN0W7I+4PY2XFnd088kl6w7Cm1H4
	9gBzwqh50k4xykFefJdXwljV4H8Pi48fQYc95nRMURwFOJyB3CgcxXZ7zWImMgBmcB/YH2W/+K2
	+PvvkCmSQHPVgkalQ0pMakKKtY2gpw/2npSIS7RttTwRICBg6+Q8QtgaK6lKor9FkkUl4sgE+De
	BHdfTf7S92fZSpjBezV33fSXhdysKmbLctgywe6jakUiLRvtrteR0T/yILw1ByipL0ZAe/4mhDI
	SdqtF4OUrgvZNA
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1

