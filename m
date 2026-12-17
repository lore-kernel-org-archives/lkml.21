Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466666;
	b=hZeEGI1QstW1Ojn+8wswpYWjG8Z5Q1Zl/ntlAHfszHfXXmN23smbYvOP0KaEH2Cy6w4H
	 UKAzsn6zvTwAMK216lAHIGhT1iS4/PDIt6XF61MirBUoLYamWcsbcHESjGUtgg5DtDehS
	 O4D6XXewcK8y5Jowce/towV84/UvReS/tfRe71W+7sGmuINS6OG/x8L1hGL8U80LRU1oJ
	 dGNW58t7qxAyu2tddbOVwNPxQwZfF4odozd35aJWKs89q9CeZyopGbhaoPJK3LCc9m8NZ
	 Z23IbVpnD7xr2YVBE4IDG3eNSYl2MDwEmAHYpVfgbW/xqdnul/tdu2Y+ylcm1jdwbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
	b=w80tIVqEI0a90FEVMVcx8CVnGqg0zpyzBZLfpCP1hhGcERQUZPo9GzduFaKQ15g8fImX
	 d1T946Exx0TNd3e7qv/2mRalNEiXhqSpRoAFofC5xlT78x4Kh3Cq/gdorbvfD1p5h0ajn
	 YFFE4qoR3gaiyzkgMW4z2osc1GV2PQh+Y05GrS/0rQxdx0BQSmigz0BFiRyR2zI33hdWP
	 0G3fil6qewt7gjhSWtwNPQluzIh3e8/Dson3rNO059+Zci9LEfC1cJo7+RvjhfohH1a90
	 57wSXTuid9hDdC51fkMPFcpx6bBtv3PGtSczG1Vk6OWG17/AOjPcjnDTJR2EW/gUCoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIl6aGk3;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D197B60A2605
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D197B60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HIl6aGk3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso1770505e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466664; x=1798071464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=HIl6aGk3pU8JphXq6Yo+JjrHRGIth1mPBHZYvzakTyKHI2Lc149YyLq+MpVmsFBBUj
         7MNagsWhJYkGsjoQtnpcL/wk+XGuP6zdnNNvCRl2apyUbEgn5GPmWjiDKPYBjdrRuQ2P
         dGu82bFOl9e+m3fGptUV9sdR/fVyCh/heXC0b5YiZNJ8X5YdA5Ju3fqQTsjp3lY8ncVE
         9OIAFPdj0436ooBTDg5YZvzNBQslLfw31EY6e3GNSod/mdHtfAbAmuNS0rwQUjZYQ/BI
         mdN0KTznfu9W+3UpouQo2Lw5a634CXomkrU1fpK4YmIUsyDvM/LcT5meRZ3fKde+Pt4I
         58fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466664; x=1798071464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0/GlautAUJy3X/w4IBOr65+T+UWWq8jxtVwb3BemFc=;
        b=m7BxNG5bxJ8TTkK/4/Kve5F5pDGJuLfHUCb3rqbQDloSztEWbVhZHalzIMj45x0CnB
         5oxrWUjuRTihyGYqnqiQxS6CVc2OjpHi3J6Aa/jT9IjDaX7oxJ5YKkk20uwYcQOqL+Ez
         PWZiBNgtOaY/apfOp4W8kd8ODVWx9bGN2U474RLNeB59dAsaYTFZlSElhasuhXNPNMOi
         982k1NfJgYjDPH8AKcFqmQRHo+SzlMRJ2dJpiaMFU1xnbrHrdHHkkbMRt2VIeBekJ0Cb
         Q/f9bmM2hFMsEGYfBUuLoNROg2/EMe5AhuYHlP1Vc63Trq9XfcqQ09UDLR+kCdHYgqCc
         uUoQ==
X-Gm-Message-State: AB4q+uHD4DuJWRLQYNoZewxQ4I3JSQy2IlcfHB9YUnii0e/P+fHDUdJY
	n6IZSrUaDn01RkQS+VRhMLxcDoBSJeqAv7Yx4kldr2o8JlP8aRr2XS+OUG70qzRM
X-Gm-Gg: AZFdTZd3eG5kL9I2VmMHuP2qq6yKcnfQcYHOI8iYrKif9phHi4qQlWPhtXrwHxijzqN
	OY6WckdhJuU0/JkcGoA/eo/HLNW4O55U/3l1nB2wXat/RnyP9BYbchmMthTIkJMFp94M50EoQ0N
	IIbmlgPVYN1DKbu5v1l4bVObaIJNkElP6CgHrewowgtt7ogFeytKBkhuH2bVG72jZOo0uTXSB7m
	f4Vds7Bsl1aGwQEa79UEjNOlOTaaRNkYAwg7BYzOghvwJXCOruqNG3s8x4Sj7Eg2cxtFWgU6LLZ
	G/abOpgreOeRR9LE3BVIKgn8gyl52uwbDfQsLEz5cM7VlhqkBWmVrsCXzGTO1NnXZNZyLQUZxj8
	qAi3jgj1p94qMvKLGHp6dwxEQ08pvtoxbTFwxwT6f+7g7tBK1jnopf4M9eLS/un3jnKxEfLnSXP
	JYm4/xQEk/z1jIgnhJszg6tb4yqRVgWrw6S/a3MjyIyTucmTFKPuoXj/o14RVZ35k0JqNn0cPxQ
	lmnzuOjSC9YkkEdt2qMDFEBcTiOz8o44DzVgV0dR82zzjwixFTOfNPUc3/jg1z5yKzCoXssULiI
	dszZzx72zuEYk5tZjcBEs4iGj+kCqOw5+397bzBTj8h40hiAq0Ed68/JNC5y2TaGQhjQsnvxcwE
	7/CO1G5wSCUsi2ndc24XlTXzeIEUn0WkIR4dB6j9NFSI0lw==
X-Received: by 2002:a05:600c:474a:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bd9e0ce4a2mr2080675e9.21.1797466664097;
        Wed, 16 Dec 2026 16:17:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:43 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v8 07/13] accel: rocket: Add RK3568 SoC support
Date: Thu, 17 Dec 2026 01:17:29 +0100
Message-Id: <20261217001735.3242899-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

