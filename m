Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156279;
	b=JF1URNHkINTN1iNkM1QohUedzXuBwb+gLc08No2pgybNnfmbyK8ycClLlP8hkHYYzbxS
	 qr+g2zj6QF4270YdKEMBiIw5RuIAAPb70czab5kP28xC0/xUOTTP7TFsnXmZ1+6SwvGfI
	 u1wHE25CIDEyBpVCJB81bKxRu7orEDPghzlvEaLJT0YIMPvxg6x3QVwv1P0bd7jjJAL1S
	 8yfH6buGTLsoiSjdvGoNRqZ0iox7S3idpZqr4HOMIZ5HaTwrbPrtvhcwdFp+OmRYilXxD
	 bZ6r3BA2S/tlHCphP+sHWQ+sAAn7EMcQi3AWBKif6F56PQCYAexCWBctcOZ/FU1jN9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156279;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
	b=kK9DSf4nD5t3Iz2IQcJJFWnHMn4L1xVHf4OVm496iV/sWiCaDTMi/uVmhKGUxfe4VGSN
	 sWS0DwyFMpoZbL9+6cpYHwQkbhdQ2Bxl2wY6Xa9F8XBYYXT8iYxLDi/dyPe/2JkSx+JUK
	 GbtgXT3hMEE/6/9V0G7QqFYcYwPDqkIRylKk1oa7bYaxJSLvRnmX30a512n4AyHMKnLZr
	 rfZk0YSpk0KFQfSfDEuJkR60BuwWcuw2ozA8zmBlycLdTmKNMZxQuPrrVVGkmeBP/f2KM
	 q5fx0s9Q8E12dP9pfqHHO+iyzTSYfORwocpg8zS15WoRAGLfd3LoKYcvEVRMswOXXAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00B0B60A2600
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00B0B60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3829095e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156277; x=1797761077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t+Qpk1dtAgAhwhFNonRwqVGT5IoADahoiY8sa2Ede9s=;
        b=JPOWU+4cIvIJS+kF3RQz3cEOHG8mgqEhs6d4Os3+ygaK6do2jC8JFDKbBvt1oh16T4
         gHKTA9QuXuDnE1TCy35wmVjMOUZtYeZZYV+oWc1wfUhHK3zVn2O+AOZU5Bf6ofRS1Dgz
         b5oSY9661xxSS0bntpYqR1JKWjeOiwybC+LozNpZCFUhJlyuua4+qd3GgiTeaH3ab0JM
         JdSyc+4JMmG3LBBByCCWQaxyKTELQClVnnO8OsyDrf06yz0TfRx5l+RmDj6+CR91R0G5
         dqBb7EXiQzrc691T10/P5ZrRIqevSZ7ZCEJKBHdU/MbMYJzRQVdkoMz5ltsJmkdAr5lH
         Zs0g==
X-Forwarded-Encrypted: i=1; AL+hErHdHBLaVdLq8iKBvlDtv06WdH8sF/om0JZ7d70hX9PbzuA0LpC2HfGl91hVopY1Dl+vwSlSQSINFCub1gw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2ql49DUoj6ERMrCCAhmsZgAD1U5TzPe6luUj1iBTamvYPhFHf
	We1xIWG4aUuJIzKhMKzzRtEccwKsL1RSzXQhbH/y6HTylPebXmIWBzfE
X-Gm-Gg: AZFdTZdToz5/llDHXRaVjKI0CxTlv3Oiq4hqCGtYcz/tbZ+Z89gHFb1D5Eyj+ecxtHC
	cGRqen0ViAAL7zvhovsZCZ4FVGbz0emUG8szOBMPFMRb0VvOd+S4YVNOsLV2EmlUGCYi3Fn0Oev
	NbLF2ZiGlO83FWhEBjAOQqbTGGzsXfHksoqKb4Bsmj1FeXODbMYfXJbIZBgPK2gugMbQEhzVNSE
	gCl6FGOnh0scy5dTa36H8Y33Lfwgi6E0AJ9N4Ah1vomNHP7AHMHuqMa8CQMUD15UQVT4N/s0ZVW
	f2HDDJXj5RPrPvdPYjE84l1mHnnEYE+IGTggYOcUXWSFcfENfSHeunO8RU3ij6WygkjnKDKmxag
	/SUJm/HnZLv1Xiceo2exjaHKUU7iKZlgCKJJuNbxxP1WBW72HnFPIT+CAz3Gu0BB1C9fOhWHHtR
	YEU7B3xqIUkNeO+r/x6PVndH7gvRZwJQ1zrMOBjzcwYByrsaMSEQE0uOwHPry0YqLkynGcn8aYy
	Uvfo1V0B7x4UYChUrt2dHWyD+6V8v8orLTr1LoS95D7saAfTu4JlqWqrtYR/KCpd3eFMe8gHHBt
	EZPx3KrWvFUBr5ZzYqQpbTefXBoMpQMV+cJLDO06nDZSv0eydaRYrmkJrOxZXEIw0lSQhCVOVRc
	kcQnKjkMLKtaj9wZNjki9laUP
X-Received: by 2002:a05:600c:c0c8:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bc3aff58d4mr23793915e9.6.1797156277357;
        Sun, 13 Dec 2026 02:04:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:36 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 11/22] clk: meson: vid-pll-div: add rate setting
Date: Sun, 13 Dec 2026 10:04:10 +0000
Message-ID: <20261213100421.907799-12-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

The video PLL divider only has read-only clock operations. The clock
framework cannot change it, so a display that needs another divider for
a new pixel clock keeps the one the bootloader set, and gets a wrong
pixel clock.

Add operations that pick the closest divider from the table and program
it. The current read-only users do not change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/vid-pll-div.c | 66 +++++++++++++++++++++++++++++++++
 drivers/clk/meson/vid-pll-div.h |  2 +
 2 files changed, 68 insertions(+)

diff --git a/drivers/clk/meson/vid-pll-div.c b/drivers/clk/meson/vid-pll-div.c
index 2a3cdbe6d86a..be36d04d6cf2 100644
--- a/drivers/clk/meson/vid-pll-div.c
+++ b/drivers/clk/meson/vid-pll-div.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/clk-provider.h>
+#include <linux/math.h>
 #include <linux/module.h>
 
 #include "clk-regmap.h"
@@ -95,6 +96,71 @@ const struct clk_ops meson_vid_pll_div_ro_ops = {
 };
 EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ro_ops, "CLK_MESON");
 
+static const struct vid_pll_div *
+meson_vid_pll_div_best(unsigned long rate, unsigned long parent_rate)
+{
+	const struct vid_pll_div *best = NULL;
+	unsigned long best_diff = ULONG_MAX;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(vid_pll_div_table); i++) {
+		const struct vid_pll_div *div = &vid_pll_div_table[i];
+		unsigned long r = DIV_ROUND_UP_ULL((u64)parent_rate * div->multiplier,
+						   div->divider);
+		unsigned long diff = abs_diff(r, rate);
+
+		if (diff < best_diff) {
+			best_diff = diff;
+			best = div;
+		}
+	}
+
+	return best;
+}
+
+static int meson_vid_pll_div_determine_rate(struct clk_hw *hw,
+					    struct clk_rate_request *req)
+{
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(req->rate, req->best_parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	req->rate = DIV_ROUND_UP_ULL((u64)req->best_parent_rate * div->multiplier,
+				     div->divider);
+
+	return 0;
+}
+
+static int meson_vid_pll_div_set_rate(struct clk_hw *hw, unsigned long rate,
+				      unsigned long parent_rate)
+{
+	struct clk_regmap *clk = to_clk_regmap(hw);
+	struct meson_vid_pll_div_data *pll_div = meson_vid_pll_div_data(clk);
+	const struct vid_pll_div *div;
+
+	div = meson_vid_pll_div_best(rate, parent_rate);
+	if (!div)
+		return -EINVAL;
+
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+	meson_parm_write(clk->map, &pll_div->val, div->shift_val);
+	meson_parm_write(clk->map, &pll_div->preset, 1);
+	meson_parm_write(clk->map, &pll_div->sel, div->shift_sel);
+	meson_parm_write(clk->map, &pll_div->preset, 0);
+
+	return 0;
+}
+
+const struct clk_ops meson_vid_pll_div_ops = {
+	.init		= clk_regmap_init,
+	.recalc_rate	= meson_vid_pll_div_recalc_rate,
+	.determine_rate	= meson_vid_pll_div_determine_rate,
+	.set_rate	= meson_vid_pll_div_set_rate,
+};
+EXPORT_SYMBOL_NS_GPL(meson_vid_pll_div_ops, "CLK_MESON");
+
 MODULE_DESCRIPTION("Amlogic video pll divider driver");
 MODULE_AUTHOR("Neil Armstrong <narmstrong@baylibre.com>");
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/meson/vid-pll-div.h b/drivers/clk/meson/vid-pll-div.h
index c0128e33ccf9..d6f0313e5791 100644
--- a/drivers/clk/meson/vid-pll-div.h
+++ b/drivers/clk/meson/vid-pll-div.h
@@ -13,8 +13,10 @@
 struct meson_vid_pll_div_data {
 	struct parm val;
 	struct parm sel;
+	struct parm preset;
 };
 
 extern const struct clk_ops meson_vid_pll_div_ro_ops;
+extern const struct clk_ops meson_vid_pll_div_ops;
 
 #endif /* __MESON_VID_PLL_DIV_H */
-- 
2.56.1

