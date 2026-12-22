Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953847;
	b=wob8cVJ4PBh+TyhlWdBYyVVVV073U8uXkTNbcLfaAfWF0orV5xc/7zoUnR/o/En9d1YE
	 OQrm4PIi/SFoMtWMQ8SoW5yTLj2P+7DXHvXnSiFjjKXqueeddnZSlVW1B3viRbEcHal0w
	 igDp2legskxBpJTUBhboODr4EwhcDvG90XzHy9Sfn9xiiWRkV4WSE+kAKEgzjWfDiHPsE
	 2BVnd3WlEOMNsmEobhqacLUQ6Q34mlRoydThDwMdd17z1CQXTy8D7hFsH9f1OMeK6Zg64
	 Gy61L5wDxgkM5UQYuS/9l0mKvExZd2RI4wBuWlr/VFlx9M4U+X5cmQldxOdon6aG5mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
	b=bDg65xxO0Lgu1k4ioET32D02FAnioG070lhjymyIOc5LieNOMRUyZwQBq0xU/89UDCse
	 TiD32CCm6Y67EtwtaFO7Cqxav2g/Wxg2gXF6nGSD0xhxjZSasRJLn67pACeFoMeBM68iv
	 3tR6W2TTWPscNOI1Y1nLtF6a2y+F/MWvnuerZX87OEOgp1Mhy30jO+WAYdUxM3sbxDvMu
	 8HQa5qkweRsJZzbI6vQmBGXBZN6bTLGRPylnAcTk30hAtyMazuc8svAkEAvfiAJOMR2Tj
	 azQi6Y2kPMciD+1oUFXeQrDKosCiJjGOOet+ZWLUsVR+RSHnUWqkNCvt04PBdMO1x3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmYXJ1b;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948C5606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 948C5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBmYXJ1b
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so4987015e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953846; x=1798558646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=kBmYXJ1bkALx5ru9e2wnBOnIH5x0dgvRWqEpTXaGGdVYdlxW57q/iyvjJUaKhhFav1
         aG0RfTFxeO0uJHdUR/xuZkwGBttLSmtlyf8dbaRxMIM782HiAhb6fLnfg4sSg65R2dN7
         T6iZGhy6ozZszdgBjm9OYgZAmBIoov3T6mRpphQ+N4PgjoUROXvcfl47bvn5yui0PVLr
         ManEDeD3pQs+4Eac3y28fLrR8hhpz154uuKiX+p6OerkCKloVNt5OAos2sApPdKwOg5h
         Cli+AUgUieKYjl05pPyr9l2737LbbeXzEWziiKQwLWCs2byZtji/AZAk0GUWcEk2HcNV
         kLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953846; x=1798558646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m7rao81lVSAjsTaTLGtRqCGoWIYBZ99+YpjqlWhcgVI=;
        b=NTqNV5hdWzbmAPE+SRO6QNQet32VQUF5daL7mW11ZrmYGRe8Rc8HdlZICv+w9OAovO
         yxzI5yOl+50MWH3BXq6e+F3lxdUZgWHbkA4QQWGgQxR/RuPg32vE+k79qlf+TcHxImOI
         1aNFOaeSQTLa4T8hKkRSEIQyUCAugOejWGHfyT5G4sPmHaNxVV4uYk8UKPFDYzK/DJnR
         rh/9a/xBdR8xT8e8+klckNaxKG3EBF8vTjTodykg8ZWnJ/hfzOmpILIJMAWw1lPnNozB
         5mHOQL+nMWsOfq11noSWtkZ4ysknlNO3aOSvQc1dHjir9om7OkDZypQAygU9LT2KgsHA
         7WXg==
X-Forwarded-Encrypted: i=1; AL+hErH+aF7Z8UKl+8WG5qE50f2fgL7KSIzm0ZkEA6ih9lhLmLlDqGKeuXEsviMK+XZi6epeOjMVvzVHQ9DbuDE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ60r8q2RGroDapnLOywPcUf4Zv9ipeBEwQAuNtkHz2tvqcUUk
	AspJmCnVmOpcJnf2ZGvcChrEwkcZRuJyGdfVmSoMV2E3OWNq03cpnGXS
X-Gm-Gg: AZFdTZdXhaRm44fPrF0v7C6AaqXxLQnTHTdg4kpiPGICCg+xyEO2Cr5d7q2QY6+S1dk
	GG8y06tiOS5T5+r/TTS5+yGme1rvVqnumQiYz3E6KfWQzR179fv9WtMtMdDqKOXnDOUACdsNpg7
	AZ0SkK+NqaMStGKw/see77BOLBXttfJndMC2i6ifJyAMBqVEnalEfJDtytjvvaqEw2htQI4zEtG
	hzE2ONgxh+76IwKIWLH+mENOSmSG147Wsx9JtJ8dIeHDSVpW1pM59uhGrgN6LIg/FhX5cacn6ls
	jUJOWAxDbJJ/YVARPaqAvq6QsCGoyFSekvMpDRrd7iK6NmtYTgCYHU42HWBwPIip6tyj/W+9dta
	dYtkfIMQyne8KJ7tKI2l9DFyg1WNCCfz28+WMBMKn9yLc6B+YRB4f/EcpeWRy92m+L0KexZ6Tff
	/ocSCPJtPoUICEc8Fnqc0DA88BKnmflZHwgpnq/0WGTY+Fn3MEUG4PbIDPHxby/uLFALCSDv1UA
	JsZUaCMbsgiR2ontyorHEjHUQXKOekl0M1mhKBgJfRvmBGCkP3hi0WgPZJE+ikwNvMnt/v+mz05
	iRG7WCTMk/nSAZjZ+FW0g15o6LfG/Bk3/pZOzf7Q2qg3+EuvE6AbXYiMpxzpF4l7SOZ7FKbSCOd
	V8lHj0QqAaKFKh9NHaHOV1mDoJetFBTk60wphiNqvXcdm3zopjl10IYydgbk51T0d
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr46833865e9.17.1797953845894;
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (ip157-104-231-195.pool-bba.aruba.it. [195.231.104.157])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm251430705e9.9.2026.12.22.07.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:25 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Christian Marangi <ansuelsmth@gmail.com>
Subject: [PATCH net-next v3 2/2] net: airoha: npu: attach passive devfreq scaling
Date: Tue, 22 Dec 2026 16:37:09 +0100
Message-ID: <20261222153711.369425-3-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222153711.369425-1-ansuelsmth@gmail.com>
References: <20261222153711.369425-1-ansuelsmth@gmail.com>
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

The NPU can scale to different operating state from idle to normal to
turbo. Attach a passive devfreq that will scale the NPU frequency with the
CPU with the use of OPP table and opp-required properties.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 116 +++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 4d3195eb00f7..b6ca13d05b96 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/devfreq.h>
 #include <linux/devm-helpers.h>
 #include <linux/firmware.h>
 #include <linux/platform_device.h>
@@ -12,6 +13,8 @@
 #include <linux/of_platform.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/regmap.h>
+#include <linux/pm_opp.h>
+#include <linux/clk.h>
 
 #include "airoha_eth.h"
 
@@ -118,6 +121,12 @@ struct airoha_npu_soc_data {
 	struct airoha_npu_fw fw_data;
 };
 
+struct airoha_npu_devfreq {
+	struct clk *clk;
+	struct devfreq_dev_profile profile;
+	struct devfreq_passive_data gov_data;
+};
+
 #define MBOX_MSG_FUNC_ID	GENMASK(14, 11)
 #define MBOX_MSG_STATIC_BUF	BIT(5)
 #define MBOX_MSG_STATUS		GENMASK(4, 2)
@@ -656,6 +665,104 @@ void airoha_npu_put(struct airoha_npu *npu)
 }
 EXPORT_SYMBOL_GPL(airoha_npu_put);
 
+static void airoha_npu_devfreq_release(struct device *dev, void *res)
+{
+	dev_pm_opp_of_remove_table(dev);
+}
+
+static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
+{
+	struct airoha_npu_devfreq *ctx;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	*freq = ctx ? clk_get_rate(ctx->clk) : 0;
+
+	return ctx ? 0 : -ENODEV;
+}
+
+static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
+				     u32 flags)
+{
+	struct airoha_npu_devfreq *ctx;
+	unsigned long rate = *freq;
+	struct dev_pm_opp *opp;
+	long rounded_rate;
+	int ret;
+
+	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
+	if (!ctx)
+		return -ENODEV;
+
+	opp = devfreq_recommended_opp(dev, &rate, flags);
+	if (IS_ERR(opp))
+		return PTR_ERR(opp);
+	dev_pm_opp_put(opp);
+
+	rounded_rate = clk_round_rate(ctx->clk, rate);
+	if (rounded_rate < 0)
+		return rounded_rate;
+	if (rounded_rate != rate)
+		return -EINVAL;
+
+	ret = clk_set_rate(ctx->clk, rate);
+	if (ret)
+		return ret;
+
+	*freq = clk_get_rate(ctx->clk);
+	return *freq == rate ? 0 : -EIO;
+}
+
+static int airoha_npu_devfreq_get_dev_status(struct device *dev,
+					     struct devfreq_dev_status *stat)
+{
+	stat->busy_time = 0;
+	stat->total_time = 0;
+
+	return airoha_npu_devfreq_get_cur_freq(dev, &stat->current_frequency);
+}
+
+static const struct devfreq_dev_profile airoha_npu_devfreq_profile = {
+	.target = airoha_npu_devfreq_target,
+	.get_dev_status = airoha_npu_devfreq_get_dev_status,
+	.get_cur_freq = airoha_npu_devfreq_get_cur_freq,
+};
+
+static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
+{
+	struct airoha_npu_devfreq *ctx;
+	struct devfreq *devfreq;
+	int ret;
+
+	if (!clk || !IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) ||
+	    !IS_ENABLED(CONFIG_CPU_FREQ))
+		return 0;
+
+	ctx = devres_alloc(airoha_npu_devfreq_release, sizeof(*ctx), GFP_KERNEL);
+	if (!ctx)
+		return -ENOMEM;
+
+	ret = dev_pm_opp_of_add_table(dev);
+	if (ret) {
+		devres_free(ctx);
+		if (ret == -ENODEV)
+			return 0;
+		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
+	}
+
+	ctx->clk = clk;
+	ctx->profile = airoha_npu_devfreq_profile;
+	ctx->profile.initial_freq = clk_get_rate(clk);
+	ctx->gov_data.parent_type = CPUFREQ_PARENT_DEV;
+	/* The governor can invoke the callbacks during registration. */
+	devres_add(dev, ctx);
+	devfreq = devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PASSIVE,
+					  &ctx->gov_data);
+	if (IS_ERR(devfreq))
+		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");
+
+	return 0;
+}
+
 static const struct airoha_npu_soc_data en7581_npu_soc_data = {
 	.fw_rv32 = {
 		.name = NPU_EN7581_FIRMWARE_RV32,
@@ -699,6 +806,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	struct airoha_npu *npu;
 	struct resource res;
 	void __iomem *base;
+	struct clk *clk;
 	int i, irq, err;
 	u32 val;
 
@@ -711,6 +819,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 		return -ENOMEM;
 
 	npu->dev = dev;
+	clk = devm_clk_get_optional_enabled(dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk), "failed to get clk\n");
+
 	npu->ops.ppe_init = airoha_npu_ppe_init;
 	npu->ops.ppe_deinit = airoha_npu_ppe_deinit;
 	npu->ops.ppe_init_stats = airoha_npu_ppe_stats_setup;
@@ -776,6 +888,10 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	err = airoha_npu_devfreq_probe(dev, clk);
+	if (err)
+		return err;
+
 	err = airoha_npu_run_firmware(dev, base, &res);
 	if (err)
 		return err;
-- 
2.55.0

