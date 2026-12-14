Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264321;
	b=OzVacBkhVo6W0lO8SbVAfL65Pie9EhlXExvlvgMphGN0N4H2o5ljwidX3Z7Y5GXMkehb
	 qHDHQkU440f3u73MytC0mzGuGBzF0HtZm0NRU7rUmBupx32grQHhaV48F67sL5Nf2lMpP
	 ixQUPylo13vtfHBqtvjOLE/TUteD9KuI8KStXjKRDcKVLfx8RWhXbJ13f/Fku5djNUmqa
	 +aYt/PXPuTmonOeqJIuNbJuEhvTqCKk3+5KgVk4Ll9awD1k5yjz+JNM4PxYR6F2Vfz4K/
	 sMJkvYlj7kyh0ys7/CfzCAjTj16vq1mPGsylvsf7W6kBZyowqZPTnca0RSAat78gX1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264321;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4WsPZd7MVSFchsCOxy68gpJt07jF1b4OY+4xu7quJno=;
	b=0uXRjcV0postHiLp2keg2RT5LkxTdMe6Hj2kcn+/rknTzVYyJwxpCsWSVdJBtYwAQGsC
	 2dd/VaT8fggpM6ZSMUzZPPwmLGzKhbEzlKU09tAdfNdj+hCh4AVMO3AJsujfB7oj5bYSn
	 bXTePu5mJMF6FqkiAMGZ7la2W1Cfp0/6HDmnmzAiDYov+oSBH17C3kvxgJcLq9jz7AZ6f
	 zKXNoxBi6+cumBXIggqHW2AE2LQdQcsm5RNs2ji6lew8m1xJnF4nHB5iiKQzeqOYKUtZ8
	 kHoTTc9ZbETFQQlhORN1v+3I62UGAt27Al8STKKQbktTXaIxQA35CA36auyvNuW/1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=P6jj5gbp;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A309F606A32F;
	Mon, 14 Dec 2026 16:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A309F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=P6jj5gbp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:In-Reply-To:References:Subject:From:
	Reply-To:Content-ID:Content-Description;
	bh=4WsPZd7MVSFchsCOxy68gpJt07jF1b4OY+4xu7quJno=; t=1797264320; x=1798473920; 
	b=P6jj5gbpMlw70Lr1rHOD18UfyOWKAxm8tjQMCvIw014T3w2FHq0fcoPKpKQ5dPfCTIStKX7vlBu
	gcx/R1dAfjmcOhAxddtDhdRiC8QdTLIRrvvD5gc2Zuk1xeilRiRnModVfnF1IDyUoZyyCedIOSAxi
	7PBgAiUWHYCpaUzaR0ocZL+wztJSD5wMhz3USjyn5GEpNrx2cbQON6lkOSHh+fO4JLPWdcqEu5BtO
	Dj2WfAvM7vIBNIVW1ashyBOdaMev0hTEYoKewgc3jKcM2einDydCwLUKbcvouwewJ1yFeIc+rkRyx
	GZ58dGAtyosUnBEn5UJw82ZG2WAGSnG+mn5Q==;
From: Andreas Kemnade <andreas@kemnade.info>
Date: Mon, 14 Dec 2026 17:04:05 +0100
Subject: [PATCH RFC 2/7] wifi: rtl8xxxu: export symbols to be used in bus
 specific code
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-rtl8xxxu-sdio-v1-2-d3c2f1705eb1@kemnade.info>
References: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
In-Reply-To: <20261214-rtl8xxxu-sdio-v1-0-d3c2f1705eb1@kemnade.info>
To: Jes Sorensen <Jes.Sorensen@gmail.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 hns@goldelico.com, Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=6977; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=8EH7fEL13wO1zNaMOjp50KqxPAZxAZVu7zAwBZ9b8ZI=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrIBOUlVk4E961ksiPp6dcZtxdh2QT2Cww246tY
 g1oxa/xM/2JAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayATlAAKCRCEYUX6QCjc
 8UwXD/9G/1FQ6kSXl19800hb41vXgCayB9Sc6ojPesrZ30S6SfrgCqhZHIIbiCAyVwl4f1J8YB0
 akBg7Nl1pTXf1hCQRw+v7CSrZjx+ZiAVDCSymf3zmpRmWWk11CE+Qdu6LgITTlTJvBR4bw3xQuX
 u/2fEE9NOdgYjsfEkyAeKGN6a2o0d7Cev8tR5WsRsWkhrEMHt9CGdOAlExZElIw7yPSQ9AGo4XQ
 TxHlxjNxKHMWmqyGowUwCLp059q7MZPexbQan6Yn7CX1f7HNAfvZRkAJ5fZk8l3hHhluDoj/bqK
 4X7Eh7L6Tm06dmSsUHz0RyXDuAOO9nCb69XlThKIk4Qp4xWJRrlQK9Na5fxWfW18HtrXsSGWCEz
 XOZNnGalGOMEJYUHAHDBOW4sbROtTFnY2bnM1cn76CZA7fQ8/IJqKq6y1YPzSD+Y/i7g01X8rB2
 AOZkUn/lILfnmmyZWd7L9hjo8Jp5b1ui+9OHzdcn8YgzxMa3mL+GnfGPDLg9MMoazQtNnST4ImG
 +i7+lTR/7PKEywpmtIMgOb0ifkq/Snfx5TkrY/VUOpW8ycbJ/uOIq0nP1Xy+JM9vpwEL5cLFy0t
 d5JJK1kw07dSg3YVZuCjzaZid0SYg9ZCgkBHAoa2DEoMdeaqAaHV0U3IW6VSWLsj1akJpjOD2X3
 15ql/VDD9NnMllg==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

To prepare for splitting out bus specific code into separate modules,
export the needed symbols

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/net/wireless/realtek/rtl8xxxu/8188e.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8188f.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8192e.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8192f.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8710b.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8723a.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/8723b.c    | 1 +
 drivers/net/wireless/realtek/rtl8xxxu/core.c     | 8 ++++++--
 drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h | 2 ++
 9 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
index eedc28449c9a0..9db0343f16e1f 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188e.c
@@ -1884,3 +1884,4 @@ struct rtl8xxxu_fileops rtl8188eu_fops = {
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8188E,
 	.last_llt_entry = 175,
 };
+EXPORT_SYMBOL(rtl8188eu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
index b0ca100e39a81..1848b490d85fa 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8188f.c
@@ -1764,3 +1764,4 @@ struct rtl8xxxu_fileops rtl8188fu_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ_8188F,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8188F,
 };
+EXPORT_SYMBOL(rtl8188fu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192e.c b/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
index 956549432c304..1bece9a192fdb 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192e.c
@@ -1766,3 +1766,4 @@ struct rtl8xxxu_fileops rtl8192eu_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ_8192E,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8192E,
 };
+EXPORT_SYMBOL(rtl8192eu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8192f.c b/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
index 830bc9c211ae4..81b4c37eb9aa2 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8192f.c
@@ -2090,3 +2090,4 @@ struct rtl8xxxu_fileops rtl8192fu_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ_8192F,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8192F,
 };
+EXPORT_SYMBOL(rtl8192fu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8710b.c b/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
index b918887f66c9c..238aabc0ed0b1 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8710b.c
@@ -1874,3 +1874,4 @@ struct rtl8xxxu_fileops rtl8710bu_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ_8723B,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8723B,
 };
+EXPORT_SYMBOL(rtl8710bu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
index 2bf6d7d15a9db..a6b42cfa68fed 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8723a.c
@@ -647,3 +647,4 @@ struct rtl8xxxu_fileops rtl8723au_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ,
 };
+EXPORT_SYMBOL(rtl8723au_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/8723b.c b/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
index 12efd7c50d357..0a6040424fcf0 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/8723b.c
@@ -1757,3 +1757,4 @@ struct rtl8xxxu_fileops rtl8723bu_fops = {
 	.page_num_lo = TX_PAGE_NUM_LO_PQ_8723B,
 	.page_num_norm = TX_PAGE_NUM_NORM_PQ_8723B,
 };
+EXPORT_SYMBOL(rtl8723bu_fops);
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/core.c b/drivers/net/wireless/realtek/rtl8xxxu/core.c
index 9400ff1fe17ef..7b4482a27d105 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/core.c
+++ b/drivers/net/wireless/realtek/rtl8xxxu/core.c
@@ -21,6 +21,7 @@
 #define DRIVER_NAME "rtl8xxxu"
 
 int rtl8xxxu_debug;
+EXPORT_SYMBOL(rtl8xxxu_debug);
 static bool rtl8xxxu_dma_aggregation;
 static int rtl8xxxu_dma_agg_timeout = -1;
 static int rtl8xxxu_dma_agg_pages = -1;
@@ -811,6 +812,7 @@ int rtl8xxxu_write32_mask(struct rtl8xxxu_priv *priv, u16 addr,
 	new = (orig & ~mask) | ((val << shift) & mask);
 	return rtl8xxxu_write32(priv, addr, new);
 }
+EXPORT_SYMBOL(rtl8xxxu_write32_mask);
 
 int rtl8xxxu_write_rfreg_mask(struct rtl8xxxu_priv *priv,
 			      enum rtl8xxxu_rfpath path, u8 reg,
@@ -7608,7 +7610,7 @@ static int rtl8xxxu_sta_remove(struct ieee80211_hw *hw,
 	return 0;
 }
 
-static const struct ieee80211_ops rtl8xxxu_ops = {
+const struct ieee80211_ops rtl8xxxu_ops = {
 	.add_chanctx = ieee80211_emulate_add_chanctx,
 	.remove_chanctx = ieee80211_emulate_remove_chanctx,
 	.change_chanctx = ieee80211_emulate_change_chanctx,
@@ -7635,6 +7637,7 @@ static const struct ieee80211_ops rtl8xxxu_ops = {
 	.sta_add = rtl8xxxu_sta_add,
 	.sta_remove = rtl8xxxu_sta_remove,
 };
+EXPORT_SYMBOL(rtl8xxxu_ops);
 
 static int rtl8xxxu_parse_usb(struct rtl8xxxu_priv *priv,
 			      struct usb_interface *interface)
@@ -7735,7 +7738,7 @@ static void rtl8xxxu_init_led(struct rtl8xxxu_priv *priv)
 	priv->fops->led_classdev_brightness_set(led, led->brightness);
 }
 
-static void rtl8xxxu_deinit_led(struct rtl8xxxu_priv *priv)
+void rtl8xxxu_deinit_led(struct rtl8xxxu_priv *priv)
 {
 	struct led_classdev *led = &priv->led_cdev;
 
@@ -7745,6 +7748,7 @@ static void rtl8xxxu_deinit_led(struct rtl8xxxu_priv *priv)
 	priv->fops->led_classdev_brightness_set(led, LED_OFF);
 	led_classdev_unregister(led);
 }
+EXPORT_SYMBOL(rtl8xxxu_deinit_led);
 
 static const struct ieee80211_iface_limit rtl8xxxu_limits[] = {
 	{ .max = 2, .types = BIT(NL80211_IFTYPE_STATION), },
diff --git a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
index 1437c9aa8a073..af4aa2384388b 100644
--- a/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
+++ b/drivers/net/wireless/realtek/rtl8xxxu/rtl8xxxu.h
@@ -2171,6 +2171,7 @@ void rtl8xxxu_update_ra_report(struct rtl8xxxu_ra_report *rarpt,
 			       u8 rate, u8 sgi, u8 bw);
 void rtl8188e_ra_info_init_all(struct rtl8xxxu_ra_info *ra);
 void rtl8188e_handle_ra_tx_report2(struct rtl8xxxu_priv *priv, struct sk_buff *skb);
+void rtl8xxxu_deinit_led(struct rtl8xxxu_priv *priv);
 
 extern struct rtl8xxxu_fileops rtl8192fu_fops;
 extern struct rtl8xxxu_fileops rtl8710bu_fops;
@@ -2180,3 +2181,4 @@ extern struct rtl8xxxu_fileops rtl8192cu_fops;
 extern struct rtl8xxxu_fileops rtl8192eu_fops;
 extern struct rtl8xxxu_fileops rtl8723au_fops;
 extern struct rtl8xxxu_fileops rtl8723bu_fops;
+extern const struct ieee80211_ops rtl8xxxu_ops;

-- 
2.47.3

