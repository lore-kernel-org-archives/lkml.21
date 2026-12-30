Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669874;
	b=hnUUmIRyg/voWk6cv6Lfr2U06tivyuiEMaX1gY/wAgRRX4MSiyO293Xfg4NxExpu/Zt5
	 Bkn9krSVf4AkgLTs77/0s5QqZFkcOfJdPNGNfKkBnZq20coaTOjiReP21a42dzntZQAZg
	 8xJ/WvRMWvjyY3z5RIUHmY5cSDBtMq9by21BzmttJ0FGF/APq1D0Ggf1OFyu0MOYmp6AR
	 HC78vSkL1LH/BSz+S7deCdn+tR/Hys8YfhfuSgLb8WCEM8O1aCmlAZEE+vnaRY+qfMeAF
	 kFYk7gkKpMUhkbN/Q+eStV58QPuoAp4Mn1PV2uBRAMerGNHsSnkbqF/aXO+SWKAyVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
	b=NM3pElQ1w7Y4y2aN+qEGiMAmpNXvq/USik5mdutcgm49eqGttGlBlMRnWDpY83nFscU3
	 2O8Y9/mzPQwbYmrLmK6kJE80cVrcgRjmqfYJEhmoFGXnWtBfIf70zRTZs/Hb7L+3lMnlr
	 p1SorSq1VCrBwdw0KBjZNaUzXnMmvxnOsGMHUUnEzd+DpSzb2FI6pZ6yzi2vvRupMuL4w
	 IuRxeDWqsfPdH4srfFWgUIxihKyb+M63C5wCC3o7lswrdnp8Yail3F3FjvdHgd6G7o/zJ
	 JhvBA8k6tWH4XgZHnaXB++QFjo0zoinkzSFCmu3hdd0fT73lUKtoWIG9EtKM+llWJ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NB7bRWAY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5054606A6BF
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5054606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NB7bRWAY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so12291525e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669872; x=1799274672; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=NB7bRWAYjhAttnPeNSZc7aRPPeHCBTrx/J/UYR2P9uVudRbfA7H2Nzt93RXct4I73P
         mcsXZMl8iNjsMoJ3hs1N62NPqSKbaZlSpzWFi+ETXMFBzjp1Ti0oZIN0M1W+OQZAvcse
         jmoCsII4ohQommNF/6e8ZlMmi1HFbM19vx6H117VqjTiLbFFkTx0OF6nAPNteM/qJV2x
         zfVcSi6DmEjt+zKeiaapiCRKPM/9S+zxynlTeetN7yULg0e1h0ZRWlBTkFX7GvgKx2Bd
         q+ekE78LPOUp4p8w+gGIs1VUZwSOjRmMIZRJR/tlz/EXPsdbEGer7VMPzP/xzsfBHEdI
         EeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669872; x=1799274672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=OYEPVonQ0B67P4tp/iEJx9cw6tgsMxbstXDF51Gqp9ihz3PM3BL3vckJaCMAO9vGTI
         8L6LG8eeKJiML1LwNAMMFBsC3xS13RPyrj+jietl7LxpRUCLAlaLq6ssrXVSXTqbEtYw
         B6kQnFY/KcEtaPDmnTl9s8DHIgNi3KoEo4632IwXHWAlRWr4I61duPSraNLuwC01KWtb
         tdG14L/7mrPUG+jPfGzr7CPZPlYT1bawdhP2BVwNvLuBm7jBVPOlgoUhSNEqA5BhW0Wh
         fi+TUdXQR8uFQIoAVpAFafJAxEEALbhP/+XVRk9oo0Focc6/FxfShoCCL1Z5NLtTzkF2
         tj8Q==
X-Forwarded-Encrypted: i=1; AL+hErF0OtWDhogmrrk53F/sIFUXF/6ljHKFA/ZLrTrjvhfGfuf470bq5ua2VjlNMrakmChPQv4JODLA2jhwUr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNwilEk6OX0xiHUVbz2Pelah90cY89UkM8GGpZLnA5ZVk7E8KH
	rhOj7YGJICslCF4oyLQtgmb9s3mS2B8PdXw5jDhchlVj8ikc5jewvMUBmu9dezxg+PCa5O77oiA
	DngHrTPc=
X-Gm-Gg: AZFdTZdE7tbkZWmZ7f8wwJrpu82ItX8E/lQVPHNFbs3Q7YicQuNSL3IAyn04U4vU02R
	IjY2MGCukT860eeHOvrG4cFnT0dLQEuROgVF3dkRMiV27oh81chnhROGcsepElAgybqF/7f2vJM
	TWw2GTeEpB0Rl/mdpPIb+f1eToPM9nP5NB3PLGJfEkJEkIHSKQcsxS0QbWxTCZk0p86XBuPrSfH
	ypGwkDwUxk2n7cFraYPkf/tTcHJ/aYYf2hn3sTG78rddKjYkIMs1x4rPDUl660bhKHRBUn0H7EZ
	KK6ziChmWvW2hvxHjbTXmsFdVDOSlR0I4DNhVBYDtEUPC9y8s5VejR6bV/6GBP7dD1vFXLDZorW
	+b0Ytt9XrBgd9dgIXDDvDcUNkPUz5V1dPlOWKQZNRfvRYc47Jaeb/L/1i9thjx+u8z79/JrhSRB
	IQszapLhiP/BydqLGLOoeSeqpSbDL63iONbGDe925t7KsYwAS/4RTzuyrN+vHYvREl068azsIyJ
	2X6p0ovewwqkhgYL6saHT4dZhxfAGvPpKYSSOsMD6SlBo+g/3PNiBJg4/hMJB4bXjc4mT8Ipzpt
	1SlIb7Ui8JCUJTpunCJZCmvcattgAxlOUhJ696ZkmObcNhXkyq1vOO8ntmMvNLVJH4Fi3g==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr457433105e9.7.1798669872247;
        Wed, 30 Dec 2026 14:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm376564345e9.0.2026.12.30.14.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:11 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:45 +0100
Subject: [PATCH v2 10/15] clk: move the protection a clock carries when it
 is reparented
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3986; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VH17PqiRutKnOuBnn6A4d+SJJ0+fcIST0HX8W9IsdWw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVISL6+aRU3YuefHpS3hOn+F1ncGLV75PfrjSaFLX
 5g7ojdEdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAistUM/wN6+aNZz2QfPy3J
 qL450GHjckGPuAhpm9D/sVUvrurH7mb4X+wTKZT5XyNSLon1+qdlJ5vvTXwaultbklHkxsKkTQ4
 lfAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

A protected clock also protects its parents. When clk_hw_reparent() or
orphan adoption moves such a clock, the protection does not follow. Move
the protection along with the clock in clk_reparent().

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2372b53995b1..5751e9b6d1d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2147,6 +2147,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 91656f3d987b..186cc3bbce1d 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1624,6 +1624,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4171,6 +4228,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0

