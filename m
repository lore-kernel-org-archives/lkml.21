Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331423;
	b=iAh8VwcXoY9amefbrTrzdo+pFm0YJ7+Wi7hGqC5DQHaEhDg/7hoOK2KEktxcJyFHl+bO
	 BFRxFuXf+Zc+mNiHUltGK77WnPchg5PdW+3fFrYR3FrU9t16MA9MUVX0wHUKXqj7XHy9+
	 lppB8Cw3Fcipez9P73gIoFz/allp8SQac+seECYxO9vhYHiZYywInvJONghuEKtxNuhVq
	 /6MbOB7/KVO5KHDzr1a++e46i4ORPpWN5UYrsAH4sf6IH0Uv/62YqX3LRcIkiQhZ/sXTo
	 6WsDTjZMHaO1RBCv62NkyKlBPf7q0wp8YH2MiPNKjuwo32nWaZXF0lMKb3HvsTacRsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
	b=t4nh3pMrJ1LPlYFoqfeBeXVY0P6uI0nB6Uw545m4miLmC9C/5af3jLYob4+wmNmVpB76
	 5QVFoABPuRejwfIvzS/8qZDlBfMwQZ4k9AhO4TtPOwR5ZlhJNS2m4KBMZjtHN9S3UwsR+
	 lGHisF6EMcM8gyictScD2XvWsOuCvoIpT2S0ZGm2d4+Ny4P8Iw6BiGVXSzPYHV3wgpmNb
	 hqse59jKXpPgJyO2zEJwPXZopbCpXE8J8tTEqGqHKfdf7EhJpKVh/3fr3Tb9bBKgYj40o
	 y/f2KeLJ+PqOaTy0F13Mo4C7Lu7Yp+voKC68XDBoq9MvgMj6IaxDoLDkA+vfZ2GfOag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHWM+P1E;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A8160A262B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A8160A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHWM+P1E
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso466066f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331422; x=1797936222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=GHWM+P1EvDSnZB0mML9wOPOWnkxqCt3g97OY1/nWpYbOjEH1tw2wx1bTguKZu8BTp7
         uo2ezJC9FP76WKDu7zxcl1av6HurxvyzkG02i6wE3YLXePlNcg/GwH5gvjtWmfUBu5ZT
         HNCanKThmvvUhkZxq+A68LbqhnfVNIXihalSPscp7LVw6C07LIBqzOk/bA3kY1x6vEpI
         pD+Y7P2Dir3SAPIqoxfEdARR91Re2NK0miysCr+oj70X8N4b/aBv5J4nQqSM9ObpTLaX
         JbrTQvjyYzFWn0QzN1XW/Hv5zqnR/KB2Oy5GO95yDmNmRZKhimh7O/s6I87SMDaCQHFc
         rWBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331422; x=1797936222;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGA6g7B7Z1PgpAi40CRBkgGrJuO5fBzhBFX4r8Xi9C4=;
        b=pVJnQabh49DxHwu5Qloeu7k6t4wqK5mRsVAnQBO9vk/KwkWoAZA4c64p4ZS6bmD+ig
         uVdEvGL5oJVpMA7UmMBobMr6RaL6o8MbX8w13jfTlJs/MtGtbkFhy9cwqvtiXNIKq7qz
         Q6XkWCD4/0BYMwIpFMKUnCOqgnHpjKF3yZ/pMBqUU0M7X9EJDHEtf/r0am8D8GUls7hQ
         kwRC9utY2ZVoBUYDCEyWCmaMYCYRoBiTtoTeUKTMxq8bSRwfXQ+QlsFOlD7fCPGM1vW1
         XgAg3DkC8QcJF1d4fjxsH6g/jPevwS8Q2y11GEv5rpExWl6KN/0LUXpy/3/A3YWEdXbX
         1nTQ==
X-Gm-Message-State: AB4q+uF5R7U6ALW6L9wuoCmZ+NkCsgl2eSyBvlox+LKaNCY2y5dFvCVX
	qikBQB9F6NylTPXhk1eCVwQLO2+KtxWLafdCf05lfLPHqA7yXFqWc38vqqxSMUDi
X-Gm-Gg: AZFdTZe/pjZ4G2YmeMQcClACtGij4r0U6nvy9j6xwNduGEWJCoZxZBvi1MyEP62HrAR
	ygvhsLUu+yQXxw76ULm0nSmwLBmJ4tWf//BShSH/eNbP21U2PCYimLM9HmGTWW2U20IIFJfSivA
	V1O2ieJRIBgS4reJ4YF7DwaFamfRXsedtJYGjooCjLfSvW5q/0uBlUmtWPUUbO3ctlMpyr+3ilH
	j/cziEOl1vxL7woqndgvBWCMRn/tvUA/tI8YuD0YcdyytV6GXeXqrNZcsNzN5XuC0g52uyw5w9F
	MRvXXaqFBSH9zH75QX1DQWAZjLBkYVX7vRw/vdR8P9IAFYE1pEd7yeYCHzs0+tpcYY2yyQo9rQt
	8guJrGfKZjalQZc62rGi06dkG+512RA8/8UYdXEodLrZ8srq7Ni1zuT+gir7kpR9n4qPXi719p/
	Qr7xQaQ5n5sOofrULqrJTIXaDZ8TP2RZPRSwFKxcm0OJDve5TXMht3tzZA3CQVFiUUaYVoK4XG7
	jtthsEO75+pRF5FGSzbMOz6T6DN/l2/4DDNwKxlXYS+ewzqa0UqDWTBzQK96zB8AGUYNcWMODHc
	eX+qI0HEueQOCLN5KfczHQac1qDjdTKKBj2fyG32NuFVROluLmGtHze1SMYzyrxw7ePA6+JJOt8
	=
X-Received: by 2002:a05:6000:1868:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e558ccac15mr15416673f8f.40.1797331421499;
        Tue, 15 Dec 2026 02:43:41 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:40 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	Midgy BALON <midgy971@gmail.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: [PATCH 10/15] accel: rocket: Do not kick the RK3568 NPU clock to 1 GHz at probe
Date: Tue, 15 Dec 2026 11:43:27 +0100
Message-Id: <20261215104332.1959585-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 support started the NPU by asking SCMI for 600 MHz and then
1 GHz at probe. Drop that callback and leave the rate to the device
tree (assigned-clocks), and later to devfreq with an OPP table, as on
the other SoCs.

- 1 GHz is above what the vendor runs this NPU at: its rk356x OPP
  table has the 1 GHz entry disabled, and in TF-A every rate from
  600 MHz up comes from the NPU PVTPLL ring, whose length is trimmed
  per chip from OTP. Requesting it unconditionally, at whatever
  voltage vdd_npu happens to be at, is not safe.
- It is not needed to reach the NPU: with the PC_DATA_AMOUNT fix the
  NPU runs jobs correctly at the 200 MHz assigned in the device tree,
  with the power domain doing the power-up and NoC de-idle.
- In this tree the rate set at probe does not last anyway: the core
  goes back to its boot rate at every runtime suspend.

This removes the noc_init hook from rocket_soc_data again, as RK3568
was its only user.

Originally-by: Jiaxing Hu <gahing@gahingwoo.com>
Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 ---------
 drivers/accel/rocket/rocket_core.h |  2 --
 drivers/accel/rocket/rocket_drv.c  | 23 -----------------------
 3 files changed, 34 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index c8cbb96e0..f542c43e0 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -93,15 +93,6 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
-	if (core->soc_data->noc_init) {
-		err = core->soc_data->noc_init(core);
-		if (err) {
-			pm_runtime_put_sync(dev);
-			rocket_core_fini(core);
-			return err;
-		}
-	}
-
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index f3062ae0a..d154ac271 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,13 +18,11 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
- * @noc_init: Optional callback to bring up the NPU before it is reachable.
  *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
-	int (*noc_init)(struct rocket_core *core);
 	/*
 	 * PC_DATA_AMOUNT counts the command stream in units of this many
 	 * 64-bit register commands: 2 on RK3588/RK3576, 1 on RK3568.
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 9f567082c..250f4225e 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,32 +253,9 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
-/*
- * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
- * with a real rate change (an intermediate rate defeats the clock
- * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
- * NoC are handled by the power domain (genpd) before the NPU is accessed.
- */
-static int rk3568_noc_init(struct rocket_core *core)
-{
-	struct clk *npu_clk;
-
-	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
-	if (IS_ERR(npu_clk))
-		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
-				     "failed to get the NPU SCMI clock\n");
-
-	clk_set_rate(npu_clk, 600000000UL);
-	clk_set_rate(npu_clk, 1000000000UL);
-	clk_put(npu_clk);
-
-	return 0;
-}
-
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
-	.noc_init = rk3568_noc_init,
 	.pc_data_amount_scale = 1,
 };
 
-- 
2.39.5

